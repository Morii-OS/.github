# Contributing to Mori OS

Thanks for taking the time. This page is the organisation-wide version; a repository may add
its own `CONTRIBUTING.md`, and that one wins inside its own tree.

## What Mori OS is trying to be

Mori is a personal operating system: the desktop should get out of the way and stay quiet
until you ask it something. When choosing a default, Mori gives priority to what people are
already used to. Menus, shortcuts and gestures should feel familiar without any setup.

**Mori does not accept a new setting as a way of avoiding a design decision.**

If a menu closes before you can click an item, fix the menu. Nobody should have to adjust a
timer to use it.

If you propose a setting, say who needs it and why a better default would not solve the
problem.

For layout, see the [design rules](https://github.com/Morii-OS/mori-os/blob/main/docs/design-rules.md).
For where the project is going, read the vision and the roadmap in `mori-os` - `PROJECT_VISION.md` and `ROADMAP.md`,
which reach the default branch with [mori-os pull request #9](https://github.com/Morii-OS/mori-os/pull/9).

This philosophy is inherited from the [Cutefish OS project](https://github.com/cutefishos),
whose contributors wrote most of the code Mori is built on. Attribution is not a formality
here — see `UPSTREAM_ATTRIBUTION.md` in [mori-os](https://github.com/Morii-OS/mori-os), which reaches
the default branch with [pull request #9](https://github.com/Morii-OS/mori-os/pull/9).

## Before you send anything

Build it. `cmake -S . -B build -G Ninja && cmake --build build` in the component, with its
dependencies installed; [docs/building.md](https://github.com/Morii-OS/mori-os/blob/main/docs/building.md)
covers the packages. If a change touches packaging, run `debian/build.sh <project>` in
[mori-packaging](https://github.com/Morii-OS/mori-packaging) and install the result in a
throwaway VM or container.

A change is reviewable when it:

- builds, and CI says so with a real run rather than a skipped job;
- states what it fixes and how that was checked — "the tests pass" is only useful if you say
  which tests ran and how many were skipped;
- keeps its scope to one thing. An identity change and a behaviour change are two pull requests.

## Identity rules

These are the ones a reviewer will send you back on:

**Keep.** Legal attribution, licence files and headers, SPDX identifiers, the
`org.cutefish.*` D-Bus names, the `cutefish_*` Wayland extension names, CMake target names,
binary names and any Debian identifier that installed systems depend on. Renaming one of
those is a compatibility break, not a branding change, and needs its own plan.

**Change, with a documented reason.** User-visible product naming: `os-release`, the About
page, the session entry, window titles, notifications, the boot splash.

**Never.** A blind find-and-replace across a tree. Upstream commit history is not rewritten.
A released package name is not reused for different code.

## Code

- C++20, Qt 6 where a component already uses it. The toolkit deliberately avoids Qt Widgets.
- Match the surrounding style; there is no clang-format file to argue with, so read the file
  you are editing.
- Comments explain why. A comment restating the line below it gets removed.
- Every behaviour fix gets a test if the test can run in CI. If it cannot, say so in the pull
  request rather than leaving the impression that it is covered.

## Commits and pull requests

Conventional Commits, small and self-contained: `fix(compositor): drop the frame on unlock`.
Rebase rather than merge upstream. One branch per change; a branch stacked on another says so
in its base.

Write the pull request for the person who has to decide whether to merge it at 2 a.m.: what
was broken, why this fix, what you ran, what you did not run and why.

## Licences

Submitting a change means you offer it under the licence that file already carries. If a
change brings in third-party code, say where it came from and under what terms, and add it to
the attribution document — including artwork, which is where this goes wrong most often.
