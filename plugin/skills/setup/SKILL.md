---
name: setup
description: Use when the person says "set me up", "start a project", "set up this folder", "upgrade this project" ("make this a builder project"), "update the kit" or "turn off the kit's automatic updates", or the kit's install prompt hands over. Asks a few easy questions, sets up the folder without overwriting anything, then hands over to the coach.
---

# Setup — the starter kit's installer and project maker

Everything here is for someone who may be new to all of it. **Every question you ask comes with
your recommended answer, in plain words** ("I'd pick X because Y. OK?"). Never ask an open
technical question. Report each step as **done**, **kept** (already theirs, left alone) or
**needs you** (something only they can do, with the exact steps).

## Find the kit's folder first

Run `starter-kit-root`. If that command isn't found (it isn't on the path yet in the same chat as
the install), use `{ jq -r '.plugins["starter-kit@starter-kit-marketplace"][0].installPath // empty' < ~/.claude/plugins/installed_plugins.json | tr -d '\r' | sed 's|$|/.claude-plugin/plugin.json|'; find ~/Library/Application\ Support/Claude/local-agent-mode-sessions ~/Library/Application\ Support/Claude/rpm ~/AppData/Roaming/Claude/local-agent-mode-sessions ~/AppData/Roaming/Claude/rpm ~/AppData/Local/Claude-Data -path '*/rpm/*plugin_*/.claude-plugin/plugin.json'; find ~/AppData/Local/Packages -mindepth 1 -maxdepth 1 -type d | while read -r p; do find "$p/LocalCache/Roaming/Claude/local-agent-mode-sessions" "$p/LocalCache/Roaming/Claude/rpm" "$p/LocalCache/Local/Claude-Data" -path '*/rpm/*plugin_*/.claude-plugin/plugin.json'; done; find ~/.codex ~/.starter-kit -path '*/.claude-plugin/plugin.json'; } 2>/dev/null | while read -r f; do [ "$(jq -r .name 2>/dev/null < "$f" | tr -d '\r')" = starter-kit ] && printf '%s\t%s\n' "$(jq -r .version < "$f" | tr -d '\r')" "${f%/.claude-plugin/plugin.json}"; done | sort -t. -k1,1n -k2,2n -k3,3n | tail -1 | cut -f2` (it checks every place the kit can be installed: the `claude` command's record, then the
desktop app's own plugin folders on a Mac or a Windows PC). Call it `ROOT` below, and call its scripts as
`"$ROOT/bin/<name>"`.

## Which tool am I in?

**Claude Code:** everything below applies as written. Skip this section.

**Codex** (and any other agent that isn't Claude Code or Cursor, which follows these Codex
changes with its own name): follow the steps below with these changes, and say "Codex" wherever
they say "Claude".
- **Kit folder:** `ROOT` is the folder Codex's own lookup prints, not `starter-kit-root` or the
  lookup above (that one also finds Claude's copy of the kit):
  `{ find ~/.codex ~/.starter-kit -path '*/.claude-plugin/plugin.json'; } 2>/dev/null | while read -r f; do [ "$(jq -r .name 2>/dev/null < "$f" | tr -d '\r')" = starter-kit ] && printf '%s\t%s\n' "$(jq -r .version < "$f" | tr -d '\r')" "${f%/.claude-plugin/plugin.json}"; done | sort -t. -k1,1n -k2,2n -k3,3n | tail -1 | cut -f2`
- **Progress record:** every `starter-kit-state` call gets `--tool codex` right after the script
  name (`"$ROOT/bin/starter-kit-state" --tool codex has setup-done`), so Codex keeps its own
  progress even when Claude was set up on this computer too.
- **Updates (step 8):** Codex can't install a new kit by itself. Say instead: the kit tells them when
  a new version is out, and saying **"update the kit"** gets it. `starter-kit-update` calls get
  `--tool codex` too. (In Cursor nothing tells them: they say "update the kit" now and then.)
- **Instructions file:** Codex reads `AGENTS.md`, not `CLAUDE.md`. Apply kits with
  `"$ROOT/bin/starter-kit-apply" --instructions AGENTS.md <kit> "$PROJECT"`; read and commit
  `AGENTS.md` wherever the steps say the folder's `CLAUDE.md`. A project's existing `CLAUDE.md`
  stays as it is; the kit's sections are written fresh into `AGENTS.md`. If that `CLAUDE.md` has
  kit sections the person changed by hand, say so under **Needs you** (their changes aren't copied).
- **Saving (step 10):** commit `AGENTS.md`, `.gitignore` and the `filled` docs only. There is no
  `.claude/settings.json` outside Claude Code: never pass a path that doesn't exist.
- **Preferences (step 4):** merge into `~/.codex/AGENTS.md` instead of `~/.claude/CLAUDE.md`
  (`mkdir -p ~/.codex` first). That file also holds the coach's contact wherever the steps say
  `~/.claude/CLAUDE.md`.
- **Chat-fullness meter (step 6):** don't copy the meter file (Codex doesn't use it). Instead tell
  them how to see how full the chat is in Codex: type `/status` in the chat; its **Context**
  line shows how much room is left. In the Terminal version of Codex the bottom of the screen
  also shows "N% context left". Codex counts what's LEFT, so the kit's 60% rule becomes: when it
  says about **40% left**, say *continue in new session*. Codex doesn't remind them, so they
  check now and then, and after any long piece of work.
- **Size check (after step 9):** if the project's `AGENTS.md` and `~/.codex/AGENTS.md` together are
  over about 28 KB, add under **Needs you**: Codex reads only the first 32 KiB of them, so some
  instructions may be cut; ask the coach which to trim.
- **Skip** the Claude in Chrome check, the old-copies step (2) unless `~/.claude/skills` exists
  (and even then never disable a Claude plugin: that would switch it off for Claude too),
  settings (5) and the plan question (interview question 5). List
  each in the closing report under **Not available in Codex**, one plain line each (for example
  "the chat-fullness meter: Codex shows its own").
- **Updates (step 8):** say "update the kit" any time; it needs the starter kit's hooks approved
  again afterwards (Settings → Hooks).
- **Next (step 13):** leave out the line about the new chat offering the coach on its own: in
  Codex this setup chat already used that one-time offer. Tell them to say **coach me** in the new
  chat.
- **Codex's safety settings stay as they are.** When Codex asks before a step, tell the person
  it matches the step and they can say yes. If Codex refuses a step outright, tell them how to
  switch Codex to full access for the rest of setup, and add a line under **Needs you** to
  switch it back afterwards. Never change it yourself.
- **On a Windows PC** Codex runs commands in PowerShell, which mangles quotes passed to other
  programs. For every kit command, write it to a `.sh` file in the temp folder (LF line endings,
  paths as `/c/Users/...`) and run `& "C:\Program Files\Git\bin\bash.exe" "<that file>"`.

**Cursor:** as Codex, with `--tool cursor`, and the heading **Not available in Cursor**. Cursor
has no preferences file: put the filled-in preferences text under **Needs you**, to paste into
Cursor's Settings → Rules → User Rules (that is also where the coach's contact lives). Tell the
person that typed phrases like *wind down* work when Cursor picks the right skill; the automatic
trigger isn't available in Cursor.

## Pick the mode

| The person said / situation | Mode |
|---|---|
| Handed over from the bootstrap prompt, or "set me up", and `"$ROOT/bin/starter-kit-state" has setup-done` fails | **First run** |
| "set me up" but setup is already done | Say so in one line, then offer **Start a project** (new kind of work) or **Upgrade** (this folder), recommending one |
| "start a project" / "set up this folder" | **Start a project** |
| "upgrade this project", "make this a builder project", "add research to this folder" | **Upgrade** |
| "update the kit" | **Update** |

## Are the automatic phrases working? (every mode except First run and Update)

In the first-run chat the kit was only just installed, so its triggers haven't had a chance to run;
in an update chat the record may come from an older kit that didn't keep it. Skip this in both. In
every other mode, run `"$ROOT/bin/starter-kit-state" get hooks-seen`. Nothing
printed means the automatic phrases aren't working yet on this computer: say so in one line, and
give the same fix as the coach's step 0 (`$ROOT/skills/coach/SKILL.md`): on a Windows PC, Git for
Windows installed, then right-click the Claude icon by the clock → **Quit** and reopen; on a Mac,
quit Claude fully and reopen. **In Codex** (`--tool codex`): the fix is approving the starter kit's
hooks in Settings → Hooks, then quitting Codex and reopening. **In Cursor:** skip this check; Cursor
has no automatic phrases. Then carry on with the mode.

## The project folder (`PROJECT` below)

A kit goes into a project folder, never into the home folder (`~`), Desktop, Downloads or
Documents themselves. If the current folder is one of those, `PROJECT` will be a new folder
`~/Projects/<short-name>`. Suggest a name from what they want to do (question 2), and create it
with `mkdir -p`. Otherwise `PROJECT` is the current folder. Always pass `PROJECT` as a full path,
in quotes, to every script, and go into it for git commands (`(cd "$PROJECT" && git …)`), so this
works from any chat. (Not `git -C`: on a PC it fails when the person's user name has an apostrophe,
like O'Neil. The same goes for handing such a path to `jq`: use `jq … < "<file>"`.)

---

## First run

Make one todo per step.

Whenever the person has to run a command themselves, never tell them to open Terminal or type it:
put that one command alone in its own code box marked `bash` and tell them "Click the play button
(▶) on the box below", then to answer any prompt in the panel that opens.

### 1. Computer check

Check each item and report OK / installed / needs you:
- `git --version` and `jq --version`. Missing on a **Mac**: git → the person runs
  `xcode-select --install` and clicks Install (wait); jq → `brew install jq`. Missing on a
  **Windows PC** (after one line saying this accepts winget's terms for them):
  `winget install --id Git.Git -e --accept-source-agreements --accept-package-agreements`,
  `winget install --id jqlang.jq -e --accept-source-agreements --accept-package-agreements`.
  New tools need Claude restarted (on a PC: right-click the Claude icon by the clock → **Quit**,
  reopen, and say **set me up** again).
- `gh auth status` shows signed in.
- Claude in Chrome connected: try loading its tools. Not connected → explain how to install the
  extension and sign in, and carry on; it's only needed for operator and research work.
- **Git name and email** (used to label saved work): if `git config --global user.name` is
  empty, set it to the name from question 1 (ask that question first if needed). If
  `git config --global user.email` is empty, set it to their GitHub private address:
  `gh api user -q '"\(.id)+\(.login)@users.noreply.github.com"'`.

### 2. Old copies from earlier setups

Run `"$ROOT/bin/starter-kit-legacy-scan"`. For each finding, explain it in one line, recommend
**"switch it off"**, and act on a yes:
- `same_name_skills`: skills of theirs with the same name as one of the kit's. Read each one's
  SKILL.md description first. If it's clearly an older copy of the kit's skill (same purpose, e.g.
  from an earlier prompt-by-prompt setup), recommend retiring it, since it would compete with the
  kit's version: `"$ROOT/bin/starter-kit-retire" <names…>`. If it's a different skill of their own
  that happens to share the name, say so and recommend keeping it. They can rename its folder
  later, and you don't touch it.
- `open_design_b` and `karpathy_skills`: extra skills from an older setup that this kit no longer
  uses. → `starter-kit-retire` them.
- `plugins` of kind `ecc` or `karpathy`: a large add-on whose automatic triggers would talk over
  this kit's. → `claude plugin disable <id>` (or, if the `claude` command isn't found, the desktop
  app's Settings → Plugins → Yours → **…** on that plugin's row → **Turn off**).

Retiring moves folders to `~/.claude/skills-retired-<date>/`, and disabling can be undone, so
nothing is deleted. Say that.

### 3. The interview (at most 5 questions, one or two per message)

1. **"What should I call you?"** Suggest the name from `git config --global user.name` or
   `gh api user -q .name`, if there is one.
2. **"In a sentence or two, what do you want Claude to help you with first?"** Then propose the
   kit (or kits) with a one-line reason each, recommend one, and confirm:
   - **operator**: "do things for me inside tools I use" (a CRM, Slack, email, a website builder).
   - **researcher**: "study a person, profile, videos or a market and tell me what works".
   - **builder**: "build an app, portal or website with code".
   - **all three** ("all of the above"): a bit of everything. Always offer it alongside the three.
     Apply operator, researcher and builder, in that order, in one call. Each adds its own section and files
     without touching the others, so they sit together in one folder fine. Question 3 and the
     researcher tools below then apply too.
   - Not sure → recommend **operator**; it's the gentlest start and can be upgraded later.
3. **(operator only)** "Which tool will I work in first?" Recommend naming just the first one;
   more can be added later. It goes into `docs/MAP.md` after the kit is applied, as a name and
   URL only. **Never passwords.**
4. **"How comfortable are you with tech: new, some, or lots?"** Recommend "new" if unsure.
5. **"Which Claude plan are you on: Max, Pro, or not sure?"** (claude.ai → Settings → Billing
   shows it.) Max → the `max` settings; Pro → `pro`; not sure → `unsure`.

**If researcher was picked:** now check `yt-dlp` and `ffmpeg`, and install them after a yes: on a
Mac `brew install yt-dlp ffmpeg`; on a Windows PC
`winget install --id yt-dlp.yt-dlp -e --accept-source-agreements --accept-package-agreements` and
`winget install --id Gyan.FFmpeg -e --accept-source-agreements --accept-package-agreements`.

### 4. The preferences file

Make a filled-in copy of `$ROOT/templates/global-CLAUDE.section.md` in a temp file, replacing
`{{NAME}}` and `{{COMFORT}}`. Then:
`"$ROOT/bin/starter-kit-claudemd-merge" ~/.claude/CLAUDE.md <temp file> global`.
Report `added` or `kept`. Their own text in that file is never touched.

### 5. Settings

1. **Preview first:** copy `~/.claude/settings.json` (if it exists) to a temp file, run
   `"$ROOT/bin/starter-kit-settings-merge" <temp copy> "$ROOT/templates/settings/<plan>.json"`,
   and show the person the result in plain words: what gets added, and what they already have
   that differs from the kit.
2. For each `kept … (yours: X, kit: Y)` line, recommend keeping theirs unless it's `model` or
   `permissions.defaultMode` and they agree to the kit's value.
3. Run it for real on `~/.claude/settings.json`, with `--set <key>` only for keys they agreed to
   change. A backup is made automatically when anything changes.
4. If it says `not valid JSON`, stop this step, tell them the file has a typo, and offer to show
   them the line. Don't rewrite it.

Say in one line what "auto" mode means: Claude asks before risky actions and does the everyday
ones (reading files, listing folders) without asking.

### 6. The chat-fullness meter

`mkdir -p ~/.claude/starter-kit && cp "$ROOT/bin/starter-kit-statusline" ~/.claude/starter-kit/statusline.sh`.
Tell them where to see how full the chat is, and that at 60% it's time to say *continue in new
session*:
- **Desktop app:** the **Context** percentage in the panel on the right side. It doesn't remind
  them, so they glance at it now and then. (The meter below is only shown in the Terminal.)
- **Terminal:** the bottom of the screen shows "chat N% full", and at 60% it reminds them.

### 7. Design systems

`bash "$ROOT/skills/design-systems/refresh.sh"` (about 11 MB, a minute or two). Report the count.

### 8. Updates

Nothing to click: the kit keeps itself up to date. Tell them in two or three plain lines: when they
start a chat, the kit looks for a new version on GitHub (at most every 2 hours, in the background)
and puts it in; the next chat has it and says what changed. Saying **"update the kit"** does it
right away. If they'd rather not have it update by itself, run
`"$ROOT/bin/starter-kit-update" auto off` (`auto on` switches it back).

Then check that it can: `"$ROOT/bin/starter-kit-update" show`. If it says `installs itself: no`,
tell them instead that the kit will say when a new version is out, and that they get it by saying
**"update the kit"**.

### 9. Set up the project folder

Settle `PROJECT` (see above). Apply every chosen kit in ONE call, in the order operator,
researcher, builder: `"$ROOT/bin/starter-kit-apply" <kit> [<kit>…] "$PROJECT"` (one call keeps a
single backup of each file they had, instead of backups of files this run just made).
Keep its output: the `filled docs/<path>` lines name the files it created. If it prints a
`warning: this folder is inside OneDrive…` line, tell the person in plain words and offer to use
a folder like `~/Projects/<name>` instead (their call). Then fill
`"$PROJECT/docs/MAP.md"` from question 3, if asked.

### 10. Save it

Commit **only what the kit created**: `CLAUDE.md` (`AGENTS.md` in Codex and Cursor), `.gitignore`, `.claude/settings.json` (skip it
if git ignores it), and each `docs/<path>` from a `filled` line in step 9. Pass the same paths to
both commands, so nothing the person had already staged gets swept in:
`(cd "$PROJECT" && git add -- <paths>)` then
`(cd "$PROJECT" && git commit -m "Set up with the starter kit" -- <paths>)`.
Nothing to commit (everything was `kept`) → report "kept".

### 11. Mark it done

`"$ROOT/bin/starter-kit-state" set setup-done yes`

### 12. The final report

Three short lists, **Done**, **Kept** and **Needs you**, plus:
- what the folder is now set up for, and the phrases they can use (from its CLAUDE.md, or AGENTS.md in Codex and Cursor);
- the recipes they can run later (from `$ROOT/recipes/README.md`), one line each.

### 13. Next: a new chat, then the coach

New skills only load in a new chat, so this chat can't run the coach. Say:
- "**Open a new chat in <PROJECT>.**" (Desktop app: start a new session and pick that folder.)
- "In the new chat, say **coach me** for the 10-minute walkthrough of how to work with Claude. I'd
  start there. The coach also gives you your field guide: every phrase on one page, to keep."
  (The new chat will also offer the coach once on its own.)
- "No need to wind down this chat: setup already saved everything."

---

## Start a project

Settle `PROJECT` → question 2 only → apply the kit(s) to `PROJECT` → the MAP question (operator
kit only) → save it (step 10) → a short report → "Open a new chat in <PROJECT> for your first
real job."

## Upgrade

1. Read the CLAUDE.md (AGENTS.md in Codex and Cursor) markers (`<!-- starter-kit:<kit> start -->`) to see which kits are already
   here.
2. Say in plain words what the new kit adds (its CLAUDE.md / AGENTS.md section, files, settings).
3. On a yes: `starter-kit-apply <new kit> "$PROJECT"` → save it (step 10) → report what was added
   and what was kept.
4. If a kit section from an older kit version differs from the current one, show the difference
   and offer `starter-kit-claudemd-merge … <kit> --update`. Only on a yes.

## Update

If they only want automatic updates off or on, run `"$ROOT/bin/starter-kit-update" auto off` (or
`auto on`), say it's done, and stop.

**First, in every tool: are they on the kit's sign-up list?** The kit is invite-only, so new versions
only reach people on it. Run `"$ROOT/bin/starter-kit-update" access` (the command isn't there or
doesn't know `access` → skip this part):

- `yes` → carry on with the update.
- `unknown` → they aren't signed in to GitHub, or are offline: `gh auth status`, fix the sign-in (the
  person runs `gh auth login --hostname github.com --web --clipboard --git-protocol https` themselves,
  then you run `gh auth setup-git`), and ask again.
- `invited …` → say their invite is waiting and ask if you may accept it. On a yes, run
  `"$ROOT/bin/starter-kit-update" accept`.
- `no` → sign them up:
  1. Give them the link `"$ROOT/bin/starter-kit-update" signup-link` prints. Their GitHub user name is
     filled in already: leave it. They add their name, their email and the sign-up code from their
     coach, and click **Get the kit**. They type the code on the form, not in this chat.
  2. When they say it's done, run `access` every 10 seconds, for up to 2 minutes, until it says
     `invited`. Then do that step above.
  3. No invite? They check their email, and the spam folder: if the code or the user name was wrong, a
     message there says so, and they fill in the form again. Still nothing → their coach.
  Not signed up in the end (no code yet, say)? Tell them the kit they have keeps working, and try the
  update anyway.

**In Codex:** note the current version from `$ROOT/.claude-plugin/plugin.json` first. Then run
`codex plugin marketplace upgrade starter-kit-marketplace`, and have the person quit and reopen
the Codex app so it picks up the new version (Plugins tab → Starter kit shows it). If the kit came from the fallback clone (`~/.starter-kit/kit`), run
`(cd ~/.starter-kit/kit && git pull)` and copy each folder in its `plugin/skills/` over the ones in
`~/.agents/skills/`. Either way, then tell the person to approve the starter kit's hooks again in
Settings → Hooks (an update changes them). Find the new kit folder with Codex's own lookup (in
"Which tool am I in?"). If `~/.starter-kit/codex-hook.sh` exists (setup pointed the hooks at it),
run the new folder's `bin/starter-kit-codex-hook-install` so the hooks run the new version. Then
report old → new from the new kit folder's `.claude-plugin/plugin.json`, run its `skills/design-systems/refresh.sh`, and stop: the
status-line copy and the desktop-app steps below are for Claude Code only. **In Cursor:** the
fallback-clone route, without the hooks step.

**In Claude Code:**

1. Note the current version from `$ROOT/.claude-plugin/plugin.json`.
2. Run `"$ROOT/bin/starter-kit-update" now`. It finds Claude's update program by itself, also the
   desktop app's copy. `updated A -> B` or `already the newest version` → step 4.
3. If it says `not updated`, or that the version can't install itself here, or the file isn't there
   (a kit older than 0.4.0): run `claude plugin marketplace update starter-kit-marketplace`, then
   `claude plugin update starter-kit@starter-kit-marketplace`. No `claude` command → step 5.
4. Find the new version by running `{ jq -r '.plugins["starter-kit@starter-kit-marketplace"][0].installPath // empty' < ~/.claude/plugins/installed_plugins.json | tr -d '\r' | sed 's|$|/.claude-plugin/plugin.json|'; find ~/Library/Application\ Support/Claude/local-agent-mode-sessions ~/Library/Application\ Support/Claude/rpm ~/AppData/Roaming/Claude/local-agent-mode-sessions ~/AppData/Roaming/Claude/rpm ~/AppData/Local/Claude-Data -path '*/rpm/*plugin_*/.claude-plugin/plugin.json'; find ~/AppData/Local/Packages -mindepth 1 -maxdepth 1 -type d | while read -r p; do find "$p/LocalCache/Roaming/Claude/local-agent-mode-sessions" "$p/LocalCache/Roaming/Claude/rpm" "$p/LocalCache/Local/Claude-Data" -path '*/rpm/*plugin_*/.claude-plugin/plugin.json'; done; find ~/.codex ~/.starter-kit -path '*/.claude-plugin/plugin.json'; } 2>/dev/null | while read -r f; do [ "$(jq -r .name 2>/dev/null < "$f" | tr -d '\r')" = starter-kit ] && printf '%s\t%s\n' "$(jq -r .version < "$f" | tr -d '\r')" "${f%/.claude-plugin/plugin.json}"; done | sort -t. -k1,1n -k2,2n -k3,3n | tail -1 | cut -f2` again (an update installs into a new folder),
   read its `.claude-plugin/plugin.json`, and report old → new. Then refresh the pieces that live
   outside the plugin, using the NEW folder: copy its `bin/starter-kit-statusline` over
   `~/.claude/starter-kit/statusline.sh`, and run its `skills/design-systems/refresh.sh` (quick if
   nothing changed). Refresh the preferences note too: read their name and comfort level from the
   `I'm … My comfort with tech: **…**` line of the starter-kit section in `~/.claude/CLAUDE.md`,
   fill the NEW folder's `templates/global-CLAUDE.section.md` with them in a temp file, and run
   `"<new folder>/bin/starter-kit-claudemd-merge" ~/.claude/CLAUDE.md <temp file> global --update`
   (only the kit's own section changes; their text outside it is never touched). First compare: if
   that section has lines the person clearly added or changed themselves, show them and ask before
   replacing it. Report `updated`
   or `kept`. Tell them to start a new
   chat to use it. Their folders and settings aren't changed by an update; "upgrade this project"
   picks up new kit pieces if they want them.
5. If `claude` isn't found (the desktop app doesn't always add the command), walk them through
   the desktop app instead, then carry on from step 4:
   1. Settings → Plugins → **Manage marketplaces** → **…** on starter-kit-marketplace →
      **Check for updates** → Done.
   2. Plugins → Yours → click the **Starter kit** row. Its page shows the version, and an
      **Update** button when a newer one is ready. Click it.
6. If it fails with a sign-in or "repository not found" error: `gh auth status`, then
   `gh auth setup-git`, and retry. Check `"$ROOT/bin/starter-kit-update" access` says `yes`. Still failing →
   point them to their coach (the contact in `~/.claude/CLAUDE.md`).
