#!/usr/bin/env bash
# Builds and installs the dependencies, then builds the project and runs its
# tests, leaving out those labelled timing.
#
# Usage: build.sh [--test-project <path>]... <project> [dependency...]
#
# Every repository is checked out under src/ of the current directory and built
# under build/; dependencies are built in the order given. A test project is a
# directory of the project holding a CMake project of its own, built and run
# after the project. Tests run as an unprivileged user on a private session bus.
#
# Derived from the Cutefish OS organisation's CI builder
# <https://github.com/cutefishos/.github/blob/main/ci/build.sh>,
# GPL-3.0-or-later. The dependency repositories are the Mori ones, so nothing
# here reaches back to the upstream organisation.
set -Eeuo pipefail

usage() {
  echo "Usage: $0 [--test-project <path>]... <project> [dependency...]" >&2
  exit 2
}

TEST_PROJECTS=()
while (( $# > 0 )) && [[ "$1" == --* ]]; do
  case "$1" in
    --test-project)
      (( $# >= 2 )) || usage
      TEST_PROJECTS+=("$2")
      shift 2
      ;;
    *)
      usage
      ;;
  esac
done
(( $# >= 1 )) || usage

PROJECT=$1
shift
DEPENDENCIES=("$@")
ROOT=$PWD
JOBS=$(nproc)
TEST_USER=mori-ci

# Each test runs in user namespaces of its own with a fresh /run/user, and the
# build itself lists tests too. The runner's AppArmor otherwise leaves an
# unprivileged user's namespace without the rights to map its IDs.
restrict=/proc/sys/kernel/apparmor_restrict_unprivileged_userns
if [[ -e "$restrict" ]]; then
  echo 0 > "$restrict"
fi
install -d -m 755 /run/user

launcher_options=()
if command -v ccache >/dev/null; then
  launcher_options=(-DCMAKE_C_COMPILER_LAUNCHER=ccache -DCMAKE_CXX_COMPILER_LAUNCHER=ccache)
fi

build_project() {
  local project=$1
  local testing=$2
  local src=$ROOT/src/$project
  local build=$ROOT/build/$project

  echo "::group::$project"

  if [[ ! -d "$src" ]]; then
    echo "Error: $src does not exist. Is '$project' listed in the workflow's" >&2
    echo "       dependencies input, and is it a Morii-OS repository?" >&2
    exit 1
  fi

  # Skia (mori-toolkit) and PDFium (mori-framework), at their pinned revisions.
  for fetch in "$src"/scripts/fetch-skia.sh "$src"/scripts/fetch-pdfium.sh; do
    if [[ -x "$fetch" ]]; then
      "$fetch"
    fi
  done

  cmake -S "$src" -B "$build" -G Ninja \
    -DCMAKE_INSTALL_PREFIX=/usr \
    -DCMAKE_BUILD_TYPE=Release \
    -DBUILD_TESTING="$testing" \
    "${launcher_options[@]}"
  cmake --build "$build" --parallel "$JOBS"
  cmake --install "$build"

  echo "::endgroup::"
}

for dependency in "${DEPENDENCIES[@]}"; do
  build_project "$dependency" OFF
done

build_project "$PROJECT" ON

test_dirs=("$ROOT/build/$PROJECT")
for test_project in "${TEST_PROJECTS[@]}"; do
  echo "::group::$PROJECT/$test_project"
  build=$ROOT/build/$PROJECT-tests/$test_project
  cmake -S "$ROOT/src/$PROJECT/$test_project" -B "$build" -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    "${launcher_options[@]}"
  cmake --build "$build" --parallel "$JOBS"
  test_dirs+=("$build")
  echo "::endgroup::"
done

if ! id "$TEST_USER" >/dev/null 2>&1; then
  useradd --create-home "$TEST_USER"
fi
uid=$(id -u "$TEST_USER")
runtime_dir=/run/user/$uid
install -d -m 700 -o "$TEST_USER" -g "$TEST_USER" "$runtime_dir"
chown -R "$TEST_USER:" "${test_dirs[@]}"

# The locale a desktop session has; the bare C locale is not what the tests
# expect.
sed -i 's/^# *\(en_US.UTF-8 UTF-8\)/\1/' /etc/locale.gen
locale-gen >/dev/null
echo "LANG=en_US.UTF-8" > /etc/default/locale

# A city's time zone, as a desktop has, rather than the container's UTC. The
# clock and settings tests resolve local times against it.
ln -sf /usr/share/zoneinfo/Asia/Kolkata /etc/localtime
echo "Asia/Kolkata" > /etc/timezone

# The font settings a Mori session writes, which the text tests measure against.
# Reference images committed to the repositories were rendered with these, so a
# change here is a change to what the tests assert.
fontconfig_dir=/home/$TEST_USER/.config/fontconfig/conf.d
install -d -o "$TEST_USER" -g "$TEST_USER" "/home/$TEST_USER/.config" \
  "/home/$TEST_USER/.config/fontconfig" "$fontconfig_dir"
install -m 644 -o "$TEST_USER" -g "$TEST_USER" "$(dirname "$0")/99-mori.conf" "$fontconfig_dir"

status=0
index=0
for dir in "${test_dirs[@]}"; do
  index=$((index + 1))
  # The machine-readable results are written beside the build tree so the job can
  # report how many tests actually ran, rather than a green tick standing in for
  # a suite that never started. A test that fails must fail the job.
  junit="$dir/mori-tests-$index.xml"
  runuser -u "$TEST_USER" -- env HOME="/home/$TEST_USER" XDG_RUNTIME_DIR="$runtime_dir" LANG=en_US.UTF-8 \
    dbus-run-session -- \
    ctest --test-dir "$dir" --label-exclude timing --output-on-failure --parallel "$JOBS" \
      --output-junit "$junit" || status=1
  echo "$junit" > "$ROOT/.mori-junit-$index"
done
echo "${#test_dirs[@]}" > "$ROOT/.mori-test-dirs"
exit "$status"
