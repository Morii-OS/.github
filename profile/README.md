# Mori OS

Mori OS is a personal Linux operating system: a desktop built on Debian, with a Wayland
compositor and a Qt-free C++20 toolkit that draws itself. It is currently built from the
work of the [Cutefish OS](https://github.com/cutefishos) project, to whom the underlying
engineering belongs; Mori's contribution is the packaging, the identity, the direction.

The organisation name is `Morii-OS` because `Mori` and `mori-os` were taken on GitHub. Every
repository, package and product is **Mori OS**.

## Where the thinking lives

Design and architecture are not in this profile — they are versioned next to the code they
describe, in [mori-os](https://github.com/Morii-OS/mori-os):

| Document | What it answers |
|---|---|
| [Project vision](https://github.com/Morii-OS/mori-os/blob/main/PROJECT_VISION.md) | What Mori OS is for, and what it will not become |
| [Architecture](https://github.com/Morii-OS/mori-os/blob/main/ARCHITECTURE.md) | How the pieces fit, and why they are cut where they are |
| [Repository map](https://github.com/Morii-OS/mori-os/blob/main/REPOSITORY_MAP.md) | Which repository owns what |
| [Upstream attribution](https://github.com/Morii-OS/mori-os/blob/main/UPSTREAM_ATTRIBUTION.md) | Where each line came from, and under what licence |
| [Development setup](https://github.com/Morii-OS/mori-os/blob/main/DEVELOPMENT_SETUP.md) | How to get a build running |
| [Migration status](https://github.com/Morii-OS/mori-os/blob/main/MIGRATION_STATUS.md) | How far the identity work has actually got |
| [Roadmap](https://github.com/Morii-OS/mori-os/blob/main/ROADMAP.md) | What happens next, and what "done" means for it |
| [Contributing](https://github.com/Morii-OS/mori-os/blob/main/CONTRIBUTING.md) | How to send a change |

## The repositories

**Foundation**

| Repository | Role |
|---|---|
| [mori-os](https://github.com/Morii-OS/mori-os) | Vision, architecture, documentation, roadmap |
| [mori-packaging](https://github.com/Morii-OS/mori-packaging) | Debian packaging, the APT repository, the live ISO |
| [.github](https://github.com/Morii-OS/.github) | This profile, community files, the shared component build |

**The system**

| Repository | Role |
|---|---|
| [mori-compositor](https://github.com/Morii-OS/mori-compositor) | Wayland compositor, window manager, shell, lock and login screens |
| [mori-core](https://github.com/Morii-OS/mori-core) | Session, application runtime, system services, privacy, screen recording |
| [mori-toolkit](https://github.com/Morii-OS/mori-toolkit) | The UI toolkit: Wayland client library, rendering with Skia |
| [mori-framework](https://github.com/Morii-OS/mori-framework) | Shared system API clients, file library, PDF |
| [mori-qt-plugins](https://github.com/Morii-OS/mori-qt-plugins) | Platform theme and image formats for third-party Qt 6 apps |
| [mori-webkit](https://github.com/Morii-OS/mori-webkit) | Web engine: WebKit rendering with Skia into DMA-BUFs |
| [mori-display-manager](https://github.com/Morii-OS/mori-display-manager) | Login screen, PAM sessions, VT switching |
| [mori-xdg-desktop-portal](https://github.com/Morii-OS/mori-xdg-desktop-portal) | Portal backend for sandboxed apps |
| [mori-installer](https://github.com/Morii-OS/mori-installer) | Installer: copies the live system onto a disk |
| [mori-computer-use](https://github.com/Morii-OS/mori-computer-use) | MCP server letting agent apps see and use the desktop, with consent |

**Applications**

| Repository | Role |
|---|---|
| [mori-settings](https://github.com/Morii-OS/mori-settings) | System settings |
| [mori-files](https://github.com/Morii-OS/mori-files) | File manager, desktop icons, file dialogs |
| [mori-terminal](https://github.com/Morii-OS/mori-terminal) | Terminal emulator |
| [mori-text-editor](https://github.com/Morii-OS/mori-text-editor) | Plain-text editor |
| [mori-preview](https://github.com/Morii-OS/mori-preview) | Image and PDF viewer |
| [mori-video-player](https://github.com/Morii-OS/mori-video-player) | Video player, on libmpv |
| [mori-clock](https://github.com/Morii-OS/mori-clock) | Clock and world times |
| [mori-calendar](https://github.com/Morii-OS/mori-calendar) | Calendar |
| [mori-calculator](https://github.com/Morii-OS/mori-calculator) | Calculator |
| [mori-disk-utility](https://github.com/Morii-OS/mori-disk-utility) | Disk utility |
| [mori-system-monitor](https://github.com/Morii-OS/mori-system-monitor) | System monitor |

**Artwork**

| Repository | Role |
|---|---|
| [mori-icon-theme](https://github.com/Morii-OS/mori-icon-theme) | System icons |
| [mori-wallpapers](https://github.com/Morii-OS/mori-wallpapers) | Wallpapers |
| [mori-boot-theme](https://github.com/Morii-OS/mori-boot-theme) | Plymouth boot splash and GRUB theme |

**Reserved**

| Repository | Role |
|---|---|
| [mori-screenshot](https://github.com/Morii-OS/mori-screenshot) | Screenshot tool; capture currently lives in mori-core |
| [mori-documentation](https://github.com/Morii-OS/mori-documentation) | Documentation site; source currently lives in mori-os/docs |

## How a component builds

No repository carries its own copy of the build recipe. Each one delegates to
[`.github/workflows/build-component.yml`](https://github.com/Morii-OS/.github/blob/main/.github/workflows/build-component.yml),
so the toolchain, the dependency order, the test environment and the reporting are the same
everywhere and change in one place.

Tests run as an unprivileged user with a private `XDG_RUNTIME_DIR` and a private D-Bus
session. A component whose tests cannot run is reported as **compiled, not tested** — a
skipped test is never counted as a passing one.

## Working here

- [Contributing](https://github.com/Morii-OS/.github/blob/main/CONTRIBUTING.md) — what a reviewable change looks like.
- [Security](https://github.com/Morii-OS/.github/blob/main/SECURITY.md) — how to report a problem privately.
- [Support](https://github.com/Morii-OS/.github/blob/main/SUPPORT.md) — where to ask a question.
- [Code of conduct](https://github.com/Morii-OS/.github/blob/main/CODE_OF_CONDUCT.md).

## Attribution

Mori OS derives from Cutefish OS, © the Cutefish authors, under the licences each repository
records. Where a file here was adapted from upstream CI, that is stated in the file. Nothing
in this organisation is a claim that the underlying work is ours.
