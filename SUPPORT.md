# Support

Mori OS is a personal project in migration. There is no support team, no SLA, and no promise
that anyone will answer. What follows is where to go depending on what you need.

## Something is broken

Search [issues across the organisation](https://github.com/orgs/Morii-OS/issues) before filing —
that link collects every repository's open and closed issues in one place. If it is new, file it
against the repository that owns the code, using its **Issues** tab. If you genuinely do not know
which repository it belongs to, use
[mori-os](https://github.com/Morii-OS/mori-os) and say what happened.

Include:

- What you ran and what you expected instead.
- `cat /etc/os-release`, and the package version from `dpkg -l | grep -E 'mori|cutefish'`.
- The exact error text, not a paraphrase of it.
- Whether it reproduces on a fresh user account.

## You want a feature

File it as an enhancement issue in the owning repository. Read the
[contributing guide](CONTRIBUTING.md) first — the section on settings in particular, because a
proposal that amounts to "add a toggle" will be asked why a better default is not the answer.

## You are building it

Start with [DEVELOPMENT_SETUP.md](https://github.com/Morii-OS/mori-os/blob/main/DEVELOPMENT_SETUP.md),
then the [packaging tree](https://github.com/Morii-OS/mori-packaging), whose `debian/build.sh`
resolves dependency order from the control files and can build a single component.

If a component fails to build, the CI run for that repository usually contains the same failure
with more context than your terminal does.

## You found a security problem

See [SECURITY.md](SECURITY.md). Do not use this channel for it.

## What is *not* supported yet

| | |
|---|---|
| Discussion board | Disabled across the organisation until a moderation arrangement exists |
| Chat / matrix / forum | None exists |
| An email address | None is configured for the organisation |
| Help with an installed system | There is no released installer image to install from |
| Upstream Cutefish problems | Ask the [Cutefish project](https://github.com/cutefishos) — Mori has no ability to fix their releases |

## Where the name came from

The organisation is `Morii-OS` on GitHub because the shorter names were already taken. The
product, the packages and the documentation all say **Mori OS**.
