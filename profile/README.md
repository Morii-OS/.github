# Mori OS

*Bloom into your world.*

<img src="https://raw.githubusercontent.com/Morii-OS/mori-boot-theme/main/artwork/svg/mori-bloom-lockup.svg" alt="The Mori OS wordmark beside the Mori Bloom symbol, four rounded petals in teal and sage on a cream ground" width="400">

Mori OS is a personal Linux operating system: a desktop built on Debian, with a Wayland
compositor and a Qt-free C++20 toolkit that draws itself. It is currently built from the
work of the [Cutefish OS](https://github.com/cutefishos) project, to whom the underlying
engineering belongs; Mori's contribution is the packaging, the identity, the direction.

The organisation name is `Morii-OS` because `Mori` and `mori-os` were taken on GitHub. Every
repository, package and product is **Mori OS**.

**What exists and what does not.** The source is migrated, and the Bloom mark above is Mori's
own artwork: it lives in [mori-boot-theme](https://github.com/Morii-OS/mori-boot-theme), whose
[identity specification](https://github.com/Morii-OS/mori-boot-theme/blob/main/docs/IDENTITY.md)
fixes the symbol, the palette and every surface that carries them. Two things are not yet true.
Twenty-two component repositories still point their default-branch CI at the upstream
organisation's reusable workflow, `cutefishos/.github`, rather than at the one in this
organisation; each has an open pull request to change that, and until those land a Mori CI run is
upstream's recipe building Mori's sources. And Mori publishes no download: no APT repository, no
signing key of Mori's own, no ISO, no website. `mori-computer-use` and `mori-webkit` sit outside
the shared build recipe, and `mori-documentation` and `mori-screenshot` hold no code.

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

Six more documents — `PROJECT_VISION.md`, `REPOSITORY_MAP.md`, `UPSTREAM_ATTRIBUTION.md`,
`DEVELOPMENT_SETUP.md`, `MIGRATION_STATUS.md` and `ROADMAP.md` — are written and are waiting on
[mori-os pull request #9](https://github.com/Morii-OS/mori-os/pull/9) to reach the default
branch. They are named rather than linked because a link on this page that 404s is worse than a
path that is not clickable yet.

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

That is what the recipe is for, and it is not yet what runs. On the default branch of
twenty-two component repositories, `build.yml` still calls the upstream organisation's workflow,
`cutefishos/.github/.github/workflows/build.yml@main`. The pull requests titled *"build
&lt;repository&gt; with Mori's recipe, not cutefishos/.github's"* replace that call with this
organisation's recipe; they are the first link of each repository's chain, so nothing above them
reaches a default branch until they merge.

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
