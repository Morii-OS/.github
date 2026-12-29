# Mori OS

*Bloom into your world.*

<img src="https://raw.githubusercontent.com/Morii-OS/mori-toolkit/main/data/brand/mori-bloom-light.svg#gh-light-mode-only" alt="The Mori Bloom: four rounded petals in a two-by-two arrangement, the upper-right and lower-left carrying more ink than the other two" width="180">
<img src="https://raw.githubusercontent.com/Morii-OS/mori-toolkit/main/data/brand/mori-bloom-dark.svg#gh-dark-mode-only" alt="The Mori Bloom: four rounded petals in a two-by-two arrangement, the upper-right and lower-left carrying more ink than the other two" width="180">

Mori OS is an independent desktop operating system project built on Debian: a personal Linux
desktop with a Wayland compositor and a Qt-free C++20 toolkit that draws itself. It is currently built from the
work of the [Cutefish OS](https://github.com/cutefishos) project, to whom the underlying
engineering belongs; Mori's contribution is the packaging, the identity, the direction.

The organisation name is `Morii-OS` because `Mori` and `mori-os` were taken on GitHub. Every
repository, package and product is **Mori OS**.

**What exists and what does not.** The source is migrated, and the Bloom mark above is Mori's
own artwork. The masters live in [mori-toolkit](https://github.com/Morii-OS/mori-toolkit) at
`data/brand`, which is what the menu bar, the About page, the login screen and the boot splash
all draw - one set of eleven files, not a copy per component - and they are measured from the
reference sheet the developer approved. The rules they follow are in the
[identity specification](https://github.com/Morii-OS/mori-boot-theme/blob/main/docs/IDENTITY.md),
which fixes the symbol, the palette and every surface that carries them. What is not yet true is the
part people usually ask about first: there is nothing to install.
Every component repository now builds on its default branch with this
organisation's recipe rather than the upstream organisation's; `mori-computer-use` and
`mori-webkit` are the two that sit outside the shared recipe, because they are a Rust service and a
WebKit fork. Mori publishes no download: no APT repository, no signing key of Mori's own, no ISO,
no website. `mori-documentation` and `mori-screenshot` hold no code yet.

## Where the thinking lives

Design and architecture are not in this profile — they are versioned next to the code they
describe, in [mori-os](https://github.com/Morii-OS/mori-os):

| Document | What it answers |
|---|---|
| [mori-os](https://github.com/Morii-OS/mori-os) | The hub repository; its `docs/` holds the architecture, the build guide, the design rules and the translation guide |
| [Architecture](https://github.com/Morii-OS/mori-os/blob/main/docs/architecture.md) | How the pieces fit, and why they are cut where they are |
| [Building](https://github.com/Morii-OS/mori-os/blob/main/docs/building.md) | How to get a build running |
| [Design rules](https://github.com/Morii-OS/mori-os/blob/main/docs/design-rules.md) | What the desktop has to obey |
| [Translating](https://github.com/Morii-OS/mori-os/blob/main/docs/translating.md) | How the catalogues are kept |
| [Contributing](https://github.com/Morii-OS/mori-os/blob/main/CONTRIBUTING.md) | How to send a change |

Six more documents sit beside them on the default branch of
[mori-os](https://github.com/Morii-OS/mori-os):
[project vision](https://github.com/Morii-OS/mori-os/blob/main/PROJECT_VISION.md),
[repository map](https://github.com/Morii-OS/mori-os/blob/main/REPOSITORY_MAP.md),
[upstream attribution](https://github.com/Morii-OS/mori-os/blob/main/UPSTREAM_ATTRIBUTION.md),
[development setup](https://github.com/Morii-OS/mori-os/blob/main/DEVELOPMENT_SETUP.md),
[migration status](https://github.com/Morii-OS/mori-os/blob/main/MIGRATION_STATUS.md) and
[roadmap](https://github.com/Morii-OS/mori-os/blob/main/ROADMAP.md), plus the
[Phase 4 blueprint](https://github.com/Morii-OS/mori-os/blob/main/docs/PHASE4-BLUEPRINT.md) and
the [licence inventory](https://github.com/Morii-OS/mori-os/blob/main/docs/LICENCES.md).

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
| [mori-screenshot](https://github.com/Morii-OS/mori-screenshot) | Screenshot tool; capture currently lives in mori-compositor |
| [mori-documentation](https://github.com/Morii-OS/mori-documentation) | Documentation site; source currently lives in mori-os/docs |

## How a component builds

No repository carries its own copy of the build recipe. Each one delegates to
[`.github/workflows/build-component.yml`](https://github.com/Morii-OS/.github/blob/main/.github/workflows/build-component.yml),
so the toolchain, the dependency order, the test environment and the reporting are the same
everywhere and change in one place.

That is what now runs. Each component's `build.yml` on its default branch calls this
organisation's recipe, so a green check on a Mori repository is a statement about Mori's code and
Mori's sources: the dependencies named in the call are built from this organisation first, and a
fix to how Mori compiles, tests and reports a component lands once and reaches every repository.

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
