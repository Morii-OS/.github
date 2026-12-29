# Notice — provenance of this repository

Mori OS is built on the work of the [Cutefish OS](https://github.com/cutefishos) project. This
file records what in `Morii-OS/.github` came from there, so that the boundary between inherited
and original material is written down rather than remembered.

The per-repository record — every migrated component, its upstream, its licence and its commit
range — is
`UPSTREAM_ATTRIBUTION.md` in the [mori-os](https://github.com/Morii-OS/mori-os)
repository, where it lands with [pull request #9](https://github.com/Morii-OS/mori-os/pull/9); until then the same record is on that
pull request's head branch. This file covers only the
organisation repository.

## Adapted from upstream CI

Cutefish OS keeps its own organisation-wide build in
[cutefishos/.github](https://github.com/cutefishos/.github). Five files here are derived from it
and say so in their own headers:

| Here | Upstream | What changed |
|---|---|---|
| [.github/workflows/build-component.yml](.github/workflows/build-component.yml) | `.github/workflows/build.yml` | Renamed input `released` description; dependencies cloned from `Morii-OS` instead of `cutefishos` through `ci/clone-dependencies.sh`; scripts checked out from `Morii-OS/.github`; a Debian release matrix; per-job test reporting; a build timeout; caches keyed by release |
| [ci/build.sh](ci/build.sh) | `ci/build.sh` | Test user renamed; the font settings file renamed; the Mori zone; Skia and PDFium fetched from the Mori toolkit and framework paths; a missing dependency now fails with an explicit message instead of a CMake error; CTest asked to write machine-readable results |
| [ci/install-packages.sh](ci/install-packages.sh) | `ci/install-packages.sh` | Added the Qt 6 development packages, the QML modules the shell and compositor tests load, and `xvfb` |
| [ci/99-mori.conf](ci/99-mori.conf) | `ci/99-cutefish.conf` | Renamed and given a header. **The rules themselves are unchanged**, because reference images committed to the component repositories were rendered under them; editing a rule silently changes what the text tests assert |
| [ci/build-released.sh](ci/build-released.sh) | `ci/build-released.sh` | Clones `Morii-OS/mori-packaging`; the packaging branch is overridable |

Those upstream files carry the licence of the Cutefish project, GPL-3.0-or-later. This repository
is offered under GPL-3.0-or-later as well — see [LICENSE](LICENSE) — so the derivation needs no
relicensing.

## Original to Mori OS

- Everything in [profile/](profile/) and the community health files: `CONTRIBUTING.md`,
  `SECURITY.md`, `SUPPORT.md`, `CODE_OF_CONDUCT.md`, `PULL_REQUEST_TEMPLATE.md`,
  `ISSUE_TEMPLATE/`.
- [ci/report-tests.sh](ci/report-tests.sh), which states in the job summary how many tests ran
  and refuses to let a component that tested nothing read as a component that passed.
- [ci/clone-dependencies.sh](ci/clone-dependencies.sh), which replaces the clone loop that used to
  sit inline in the workflow: a release branch is now usable for dependencies, a dependency
  without that branch falls back to its own default branch, and the revision built is printed.
- The `Morii-OS` dependency sources in `build-component.yml`.

`CODE_OF_CONDUCT.md` is an original reduction of the
[Contributor Covenant 2.1](https://www.contributor-covenant.org/version/2/1/code_of_conduct/),
© the Contributor Covenant contributors, CC-BY-4.0.

## What is deliberately absent

No secrets, no deployment keys, no download host, and no publishing target live in this
repository. The organisation has no package repository published and no release made; any
workflow added here must fail rather than fall back when a Mori source is missing.

## Corrections welcome

If something here carries more of Cutefish's work than this notice admits, that is a defect. Open
an issue, or a pull request against this file.
