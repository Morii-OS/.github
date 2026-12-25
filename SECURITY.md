# Security policy

## Reporting a vulnerability

Please do not open a public issue for anything that can be used to break a running system,
read another user's data, escape a sandbox, or bypass the lock screen.

Use GitHub's private reporting instead:

1. On the repository's **Security** tab, choose **Report a vulnerability**. That opens a
   private advisory thread visible only to you and the maintainers.
2. If that button is not present, private vulnerability reporting has not been switched on for
   the repository yet. Send a one-line description through the
   [contact form on the owner's GitHub profile](https://github.com/mockifylab) and ask for it to
   be enabled — do not post the details in an ordinary issue while you wait.

There is **no security mailing address for Mori OS at present.** No mail domain is configured
for the organisation, so an address that looks official in a documentation file would be a
route for impersonation rather than a way to reach anyone.

## What makes a report useful

- The component and the commit or package version.
- What you did, what happened, what you expected.
- A reproduction. A reproducer on a live image settles the argument faster than any analysis.
- Whether it needs a local user, a malicious file, a malicious network, or nothing at all.

## Scope

Mori OS is not released. Anything reported today is very likely to be unfixed in a published
image, because there is no published image — that is worth knowing before you weigh severity.

The parts most worth looking at, because they take untrusted input or hold privilege:

| Surface | Repository | Why it matters |
|---|---|---|
| Wayland compositor and extensions | mori-compositor | Any client can talk to it; the protocol extensions are bespoke |
| D-Bus session services | mori-core | Exposed to every app in the session, including sandboxed ones |
| Portal backend | mori-xdg-desktop-portal | Decides what a sandboxed app is allowed to see and do |
| File manager previews | mori-files, mori-preview | Parse directories, images and PDFs chosen by an attacker |
| Web engine | mori-webkit | A WebKit port; inherits that attack surface |
| Display manager | mori-display-manager | Runs before login, handles PAM and credentials |
| Installer | mori-installer | Writes partitions and installs a boot loader |
| Boot splash and boot loader | mori-boot-theme | Renders before any user exists |

## After you report

Expect an acknowledgement in the advisory thread. If the report is valid, the fix lands as an
ordinary pull request once the advisory is scheduled for disclosure — Mori has no embargo
process to coordinate with yet, because it has no releases to embargo.

## Hardening already in the tree

Screen capture and the privacy service sit behind explicit consent prompts in the session.
The paths that decide this are covered by CTest suites in
[mori-core](https://github.com/Morii-OS/mori-core) — `tests/permissions` and
`tests/screenrecorder` — which the component build runs and reports as part of its job. A
change that weakens a consent prompt needs a reason in its description.

The agent-facing desktop bridge
([mori-computer-use](https://github.com/Morii-OS/mori-computer-use)) is newer than the rest of
the tree and has no equivalent coverage yet. Treat it as the least reviewed way for a program
to touch the desktop.
