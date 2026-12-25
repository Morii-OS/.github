#!/usr/bin/env bash
# Installs on Debian 13 what every Mori component needs in order to configure,
# build and run its tests, plus the per-project packages given as arguments.
#
# The common set is large on purpose. It is cheaper to install once per job and
# let every component share the list than to have each repository rediscover, in
# CI, which -dev package it forgot to declare. A component's real build
# dependencies still belong in Build-Depends in mori-packaging; this list only
# says what the runner can assume is already there.
#
# Derived from the Cutefish OS organisation's CI installer
# <https://github.com/cutefishos/.github/blob/main/ci/install-packages.sh>,
# GPL-3.0-or-later. Mori changes are noted in the comments.
set -Eeuo pipefail

packages=(
  ca-certificates curl git cmake ninja-build pkg-config g++ clang python3 gettext ccache
  libwayland-dev libwayland-bin wayland-protocols
  libegl-dev libgles-dev libgbm-dev libdrm-dev
  libxkbcommon-dev libinput-dev libseat-dev libudev-dev libsystemd-dev libpam0g-dev
  libfontconfig-dev libfreetype-dev libharfbuzz-dev libicu-dev libexpat1-dev
  libpng-dev libjpeg-dev zlib1g-dev libwebp-dev libtiff-dev libheif-dev libjxl-dev
  liblcms2-dev libopenjp2-7-dev libhwy-dev libabsl-dev
  libpipewire-0.3-dev libspa-0.2-dev
  libavcodec-dev libavformat-dev libavutil-dev libswscale-dev libva-dev
  libxcb1-dev libxcb-composite0-dev libxcb-xfixes0-dev libxcb-shape0-dev libxcb-sync-dev
  libarchive-dev libfuse3-dev libmtp-dev libsmbclient-dev libssh-dev libzip-dev
  libbz2-dev liblzma-dev liblzfse-dev
  libcrypt-dev libxcursor-dev libpcre2-dev gtk-update-icon-cache

  # Qt 6 and the SVG/icon engines the shell and the apps load at run time.
  qt6-base-dev qt6-base-private-dev qt6-declarative-dev qt6-declarative-private-dev
  qt6-tools-dev qt6-tools-dev-tools qt6-svg-dev libqt6core5compat6-dev
  libgl1-mesa-dev libdbus-1-dev libglib2.0-dev

  # Tests: a private session bus, a locale, software rendering and the fonts the
  # pixel and text tests compare against.
  libgtest-dev dbus locales libegl-mesa0 libgl1-mesa-dri
  fonts-noto-core fonts-noto-mono fonts-noto-ui-core fonts-noto-extra fonts-noto-cjk fonts-noto-color-emoji
  fonts-dejavu-core fonts-dejavu-mono fonts-inter

  # Mori additions. Qt 6 QuickTest is a separate package on Debian, and the
  # compositor's and shell's tests drive QML through it; xvfb lets a test that
  # genuinely needs a platform surface opt into one instead of being skipped.
  qml6-module-qttest qml6-module-qtquick-controls qml6-module-qtquick-templates
  qml6-module-qtquick-window qml6-module-qtquick xauth xvfb
)

export DEBIAN_FRONTEND=noninteractive
apt-get update -q
apt-get install -y -q --no-install-recommends "${packages[@]}" ${1+"$@"}
