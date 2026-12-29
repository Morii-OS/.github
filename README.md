# Mori OS — organisation defaults

Repository-wide defaults for [Morii-OS](https://github.com/Morii-OS): the community health
files GitHub shows for every repository in the organisation, the organisation profile, and the
reusable workflow every Mori component builds through.

| Path | What it is |
|---|---|
| [profile/README.md](profile/README.md) | The page shown on the organisation profile |
| [CONTRIBUTING.md](CONTRIBUTING.md) | How to send a change, and the identity rules a reviewer applies |
| [SECURITY.md](SECURITY.md) | How to report a vulnerability privately, and what is worth reporting |
| [SUPPORT.md](SUPPORT.md) | Where to ask, and what is not supported yet |
| [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) | Expected conduct, and what enforcement actually looks like here |
| [PULL_REQUEST_TEMPLATE.md](PULL_REQUEST_TEMPLATE.md) | Prefilled for every pull request in the organisation |
| [ISSUE_TEMPLATE/](ISSUE_TEMPLATE/) | Bug report, enhancement, build or packaging problem |
| [.github/workflows/build-component.yml](.github/workflows/build-component.yml) | The shared component build |
| [ci/](ci/) | The scripts that workflow runs — a container step invokes a script by path, never an inlined command |
| [NOTICE.md](NOTICE.md) | Where the content of this repository came from |

## Status

Live: the files here are what GitHub shows for every repository in the organisation, and
[`ci/`](ci/) is what every Mori component build runs. There is nothing to install from this
repository and no release is made from it.

## Editing rules

**A change here changes CI for the whole organisation.** `build-component.yml` is what every
component repository delegates to; the repositories themselves hold no build logic. Before
opening a pull request, dispatch the workflow from a scratch branch in one small component and
report what actually ran.

Keep a container step calling a script by path (`ci/build.sh …`) rather than pasting a shell
command into `run:`. An inlined command in a container step is unreadable in a log and cannot
be tested locally; `ci/build.sh` is runnable from any checkout.

`dependency-ref` exists for release trains: a component whose dependency changes are still on a
release branch clones them from that branch instead of from the default one, so its pull request
builds against the code it actually depends on. A dependency without that branch falls back to its
own default branch, and the revision used is printed in the log. Leave it empty on `main` — the
default branches are what a released component must build against.

The dependency lists here must point at Morii-OS repositories only. Nothing in this organisation
may fall back to an upstream organisation's sources or an unpublished download host: a build that
silently pulls from somewhere else is not a Mori build, and its artifacts must not be presented
as one.

## Licensing

See [NOTICE.md](NOTICE.md) for the provenance of `ci/`. The whole repository is offered under
GPL-3.0-or-later, in [LICENSE](LICENSE).
