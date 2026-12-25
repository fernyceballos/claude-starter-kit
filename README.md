# Ferny's Claude Code starter kit

A one-paste setup for the people Ferny coaches. It gives your Claude Code the same working setup
Ferny uses, tuned to what you want to do:

- **Operator**: Claude works inside your tools for you (a CRM, Slack, email, a website builder),
  in your own browser.
- **Researcher**: Claude studies a profile, videos or a market and tells you what works.
- **Builder**: Claude builds an app, portal or website with code.
- **All three**: a bit of everything, in one folder.

It's made for Claude Code, and it also works in Codex (in the ChatGPT desktop app) and,
untested, in Cursor: paste the same prompt there.

It also teaches you the way of working that keeps Claude sharp: one chat per job, **wind down**
at the end, **continue in new session** when a chat gets full, and nothing goes live without
your yes.

## Getting started

Works on a Mac or a Windows PC. On a Windows PC, use the Claude desktop app (or Codex, in the ChatGPT desktop app).

1. Have your sign-up code ready (Ferny or your coach gives it to you). The kit is invite-only: during setup you fill in a short form, and the invite comes by itself within a minute or so. No GitHub account yet? The setup walks you through making a free one.
2. Make a folder for your first project and open it in Claude Code.
3. Paste the prompt in [BOOTSTRAP.md](BOOTSTRAP.md).

Your setup takes about 20–30 minutes, most of it waiting for installs.

## Later

- **New kind of work?** Make a new folder, open it in Claude Code, and say **start a project**.
- **Grow this folder?** Say **upgrade this project**.
- **Get the newest version:** in Claude Code the kit updates itself. When you start a chat, it looks
  here for a new version and puts it in, and the next chat tells you what changed. Want it right now?
  Say **update the kit**. Rather not have it update by itself? Say **turn off the kit's automatic
  updates**. In Codex the kit tells you when a new version is out; in
  Cursor, say **update the kit** now and then.
- **On a Mac, and Claude can't reach your Chrome?** (No Claude in Chrome extension, or it won't
  connect.) Ask Claude to use your Chrome anyway. It works in its own labelled window and asks you to
  turn on one Chrome setting first. Turn that setting off when you're done: while it's on, any app on
  your Mac can run scripts in your web pages.
- **Forgot how something works?** Say **coach me**, or **show me the guide** for the field guide:
  every phrase, when to say it, and where things are in the app, on one page you keep.
- **Stuck?** Contact ferny@attractionmarketing.com.

## What's inside (for the curious)

`plugin/` is what gets installed: the skills, the automatic triggers, the starter kits, the coach
lessons, and small helper scripts. What changed in each version:
[plugin/CHANGELOG.md](plugin/CHANGELOG.md).
