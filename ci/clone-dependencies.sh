#!/usr/bin/env bash
# Checks out the dependency repositories a component builds against, under the
# given source directory.
#
# Usage: clone-dependencies.sh [--ref <branch>] <src-dir> <repository>...
#
# A component that declares no dependencies passes no repository, and that is a
# successful no-op: the step is there so the dependency order is one list in the
# component's own workflow rather than something spread across two files.
#
# Dependencies normally come from each repository's own default branch. During a
# release train they come from the release branch instead, so that a component
# can build against a toolkit API that has not merged yet.
#
# A branch a dependency does not have falls back to that dependency's default
# branch rather than failing the job: a release branch lands in the repositories
# it touches first, and it is deleted once the release is out - after which every
# clone returns to the default branch on its own. The revision actually used is
# printed, so a log says which code was built rather than leaving it inferred.
#
# Derived from the Cutefish OS organisation's reusable build
# <https://github.com/cutefishos/.github/blob/main/.github/workflows/build.yml>,
# GPL-3.0-or-later. The dependency repositories are the Mori ones, so nothing
# here reaches back to the upstream organisation.
set -Eeuo pipefail

usage() {
  echo "Usage: $0 [--ref <branch>] <src-dir> <repository>..." >&2
  exit 2
}

ref=""
while (( $# > 0 )) && [[ "$1" == --* ]]; do
  case "$1" in
    --ref)
      (( $# >= 2 )) || usage
      ref=$2
      shift 2
      ;;
    *)
      usage
      ;;
  esac
done
(( $# >= 1 )) || usage

src_dir=$1
shift
(( $# >= 1 )) || exit 0

for repository in "$@"; do
  url="https://github.com/Morii-OS/$repository.git"
  dest="$src_dir/$repository"

  branch=""
  if [[ -n "$ref" ]] && git ls-remote --exit-code --heads "$url" "$ref" >/dev/null 2>&1; then
    branch=$ref
  fi

  echo "::group::$repository"
  mkdir -p "$src_dir"
  if [[ -n "$branch" ]]; then
    git clone --quiet --depth 1 --branch "$branch" "$url" "$dest"
  else
    # Either no branch was asked for, or this repository has no such branch.
    git clone --quiet --depth 1 "$url" "$dest"
    if [[ -n "$ref" ]]; then
      echo "note: $repository has no branch $ref; building from its default branch"
    fi
  fi
  echo "$repository $(git -C "$dest" rev-parse HEAD) $(git -C "$dest" rev-parse --abbrev-ref HEAD)"
  echo "::endgroup::"
done
