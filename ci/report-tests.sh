#!/usr/bin/env bash
# Writes the job summary: how many tests of this component actually ran, and
# what they did.
#
# Usage: report-tests.sh <project>
#
# A green job should not be readable as "tested" when nothing tested ran. ctest
# only writes results for a suite that started, so the absence of a results file
# - or a suite of zero tests - is reported here as compiled but not tested, which
# is the honest description of that build.
#
# This step never changes the outcome of the job: the build step already decided
# it. It only states what happened.
set -Eeuo pipefail

PROJECT="${1:?usage: report-tests.sh <project>}"

if [[ ! -f .mori-test-dirs ]]; then
  {
    echo "### Tests: $PROJECT"
    echo
    echo "No test run was reached - the build failed before CTest started."
  } >> "$GITHUB_STEP_SUMMARY"
  exit 0
fi

python3 - "$PROJECT" "${GITHUB_STEP_SUMMARY:-/dev/stdout}" <<'PY'
import glob
import os
import sys
import xml.etree.ElementTree as ET

project, summary = sys.argv[1], sys.argv[2]
files = sorted(glob.glob(os.path.join(os.getcwd(), ".mori-junit-*")))

total = {"tests": 0, "failures": 0, "errors": 0, "skipped": 0}
suites, missing = [], []

for name in files:
    path = open(name).read().strip()
    if not os.path.isfile(path):
        missing.append(os.path.basename(os.path.dirname(path)))
        continue
    root = ET.parse(path).getroot()
    cases = root.iter("testcase")
    n = fail = err = skip = 0
    for case in cases:
        n += 1
        if case.find("failure") is not None:
            fail += 1
        elif case.find("error") is not None:
            err += 1
        elif case.find("skipped") is not None:
            skip += 1
    suites.append((path, n, fail, err, skip))
    total["tests"] += n
    total["failures"] += fail
    total["errors"] += err
    total["skipped"] += skip

lines = [f"### Tests: {project}", ""]

if not suites:
    lines.append("`Compiled, not tested` - CTest wrote no results, so no test of "
                 "this component ran in this job.")
    lines.append("")
elif total["tests"] == 0:
    lines.append("`Compiled, not tested` - CTest ran but reported no test cases. "
                 "Either the component registers none, or its CTest exclusion "
                 "label hides them all.")
    lines.append("")
else:
    for path, n, fail, err, skip in suites:
        label = os.path.relpath(path, os.path.join(os.getcwd(), "build"))
        lines.append(f"- `{label}`: {n} tests, {fail} failed, {err} errored, "
                     f"{skip} skipped")
    lines.append("")
    lines.append(f"**{total['tests']} tests ran; {total['failures'] + total['errors']} "
                 f"did not pass; {total['skipped']} skipped.**")
    lines.append("")
    lines.append("Skipped tests are not counted as passing.")

if missing:
    lines.append("")
    lines.append(f"No results file for: {', '.join(missing)}")

if total["tests"] == 0 and suites:
    print("::warning title=Component compiled but not tested::"
          f"{project} built and no test case ran.", file=sys.stderr)

with open(summary, "a") as out:
    out.write("\n".join(lines) + "\n")
PY
