#!/usr/bin/env bash
# Builds and installs the packages that mori-packaging builds from pinned
# upstream release tarballs rather than from a Morii-OS source repository -
# cutefish-ghostty-vt being the one a component currently needs - using the same
# scripts the package builds use. Tests of those packages are left to the
# package builds.
#
# Usage: build-released.sh <package>...
#
# Derived from the Cutefish OS organisation's CI helper
# <https://github.com/cutefishos/.github/blob/main/ci/build-released.sh>,
# GPL-3.0-or-later. The packaging tree here is Mori's own.
set -Eeuo pipefail

(( $# >= 1 )) || { echo "Usage: $0 <package>..." >&2; exit 2; }

PACKAGING_ORG="${PACKAGING_ORG:-Morii-OS}"
PACKAGING_REPO="${PACKAGING_REPO:-mori-packaging}"
PACKAGING_REF="${PACKAGING_REF:-main}"

export DEBIAN_FRONTEND=noninteractive
apt-get install -y -q --no-install-recommends build-essential devscripts equivs minisign xz-utils dpkg-dev

git clone --quiet --depth 1 --branch "$PACKAGING_REF" \
  "https://github.com/$PACKAGING_ORG/$PACKAGING_REPO.git" packaging
git config --global --add safe.directory "*"

for package in "$@"; do
  # Zig is not packaged in Debian; the package pins the release it builds with.
  if [[ -x "packaging/debian/$package/fetch-zig.sh" ]]; then
    PATH="$("packaging/debian/$package/fetch-zig.sh" /opt):$PATH"
  fi
done

DEB_BUILD_OPTIONS=nocheck packaging/debian/build.sh --install "$@"
