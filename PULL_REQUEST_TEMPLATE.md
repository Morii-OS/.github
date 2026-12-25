<!--
Fill in what you actually did. An unfilled heading is fine; a heading that
claims something you did not check is not.
-->

### What was wrong

<!-- The behaviour before this change, stated as a fact someone could falsify.
For a crash or a failure, quote the error rather than describing it.

Link the issue if there is one. If there is not, say what made you touch this. -->

Fixes #

### What this does about it

<!-- Why this fix rather than the obvious other one. If you chose the less
obvious path, that is the part that needs arguing. -->

### What I ran

<!-- Mark what is true. The point is not ceremony: "CI is green" means nothing
until you know what CI executed. -->

- [ ] Built locally — component: `________`, Debian release: `________`
- [ ] Ran the component's tests — **N passed, N failed, N skipped**
- [ ] Built the Debian package via `debian/build.sh <project>`
- [ ] Installed the built package and reproduced the fix on a running system
- [ ] CI ran on this branch: <!-- paste the run URL once the check appears -->

If a box above is not ticked, say here why it could not be:

<!-- e.g. "the boot splash cannot be rendered without a kernel-owned VT, so the
Plymouth theme is validated by script lint and package contents only."

A test that was skipped counts as not run. Please do not describe it as passing. -->

### Identity and attribution

<!-- Only needed if the change touches naming, artwork, licensing or packaging. -->

- [ ] No identifier a running system depends on changed: D-Bus names (`org.cutefish.*`),
      Wayland names (`cutefish_*`), CMake targets, binary names, released package names
- [ ] Third-party or AI-generated content: **none** / described below
- [ ] `UPSTREAM_ATTRIBUTION.md` updated, or no attribution is affected

### Screenshots

<!-- For anything visual, including a boot splash or an installer page. A
before/after pair settles most design arguments faster than text. -->

### Notes for the reviewer

<!-- Stack this on its prerequisite rather than main if it depends on an
unmerged branch, and name the branch and the pull request it needs first. -->
