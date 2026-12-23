# Other tools

This file is for the AI agent, not the person. The setup prompt sends you here when you are not
Claude Code. Steps 1–3 of the prompt (free tools, GitHub sign-in) are already done. "The kit repo"
below means the repository named in step 3 of the prompt.

The person is new to all of this. Before each step, say in one plain line what it is for. When
something needs them (a click, an approval, a restart), tell them exactly what to do and wait.

**On a Windows PC**, your commands run in PowerShell, but every kit script is a bash script, and
Windows PowerShell mangles quotes passed to other programs. So for every kit command: write it to a
`.sh` file in the temp folder (Unix LF line endings), then run
`& "C:\Program Files\Git\bin\bash.exe" "<that file>"`. Inside the file, write Windows paths as
`/c/Users/...` (forward slashes). Don't use `bash -c '...'` or `-lc`. If that `bash.exe` isn't
there (another app's Git doesn't put it there), install Git for Windows with
`winget install --id Git.Git -e --accept-source-agreements --accept-package-agreements`, have the
person quit and reopen this app, and carry on. Still missing → tell them to contact their coach
and stop.

## Codex

**The Codex lookup** finds Codex's own copy of the kit. Never use the prompt's kit lookup (step 6)
here: it also finds Claude's copy, and a student who has the Claude kit would skip the Codex
install. In this section, `<kit>` is the folder this prints:
`{ find ~/.codex ~/.starter-kit -path '*/.claude-plugin/plugin.json'; } 2>/dev/null | while read -r f; do [ "$(jq -r .name 2>/dev/null < "$f" | tr -d '\r')" = starter-kit ] && printf '%s\t%s\n' "$(jq -r .version < "$f" | tr -d '\r')" "${f%/.claude-plugin/plugin.json}"; done | sort -t. -k1,1n -k2,2n -k3,3n | tail -1 | cut -f2`

**First, every time:** run the Codex lookup. If it prints a folder, the kit may already be
installed (Codex can also keep a copy of the marketplace before anything is installed), so ask the
person: "In Codex's Plugins tab, does Starter kit show as installed?" Yes → this is the second run
after the restart: skip to step 5. No → do the install clicks in step 2, then carry on from step 3.
If the folder it printed is `~/.starter-kit/kit/plugin`, the kit came from **Codex fallback**: don't
ask, skip straight to step 5.

**In the second run** (the setup chat), the kit's start-of-chat hook may add a KIT-OFFER-COACH or
KIT-TIP-FOLDER note. Ignore both in this chat: setup covers them.

1. **Superpowers** (good working habits the kit builds on). It's in Codex's own official plugin
   list, so no marketplace needs adding. Give the person numbered steps, one click per line:
   **Codex app:** open the **Plugins** tab → stay on Codex's official list (not
   starter-kit-marketplace) → search `superpowers` → open **Superpowers** → click **+** to install.
   **Codex in a terminal:** type `/plugins`, stay on the official tab, select Superpowers and
   install it. Check it with `ls -d ~/.codex/plugins/cache/openai-curated/superpowers 2>/dev/null`
   (prints a folder when installed). If it isn't listed, or the install fails, skip it and add a
   line under **Needs you** in setup's closing report. The kit works without it. (Learned from a
   student's Windows Codex setup, 2026-12.)
2. **Install the kit.** Run `codex plugin marketplace add <the kit repo>`. If it fails with a
   sign-in or "not found" error, run `gh auth setup-git` and retry once. If Codex rejects the
   marketplace, or you have no `codex` command, use **Codex fallback** below instead of this step.
   Codex has no command to install the plugin itself; the person does it:
   - **Codex app:** quit the app fully and reopen it (it only sees a new marketplace after a
     restart). Open the **Plugins** tab, choose **starter-kit-marketplace**, open **Starter kit**
     and click the **+** button to install it.
   - **Codex in a terminal:** type `/plugins`, switch to the starter-kit-marketplace tab, select
     Starter kit and install it.
3. **Approve the hooks.** Tell the person: "Open Settings → Hooks in the Codex app (or type
   `/hooks`) and approve the starter kit's two hooks. They are what make typed phrases like *wind
   down* work." Wait until they say it's done.
4. **Restart.** Tell them to quit Codex completely, open it again in this same project folder, and
   paste the same setup prompt again. Stop here. The second time, the Codex lookup finds the kit
   and you go straight on to step 5.
5. **Check the hooks ran.** Run `"<kit>/bin/starter-kit-state" --tool codex get hooks-seen`. A
   date means the hooks work. (Only Codex running the hooks writes that date; never write it
   yourself.)
   - **Empty, and the hooks were never approved:** do step 3 once more, then restart. Only once:
     if it's still empty after that, carry on as below.
   - **Empty after approving (most likely on a Windows PC):** the plugin's hook command may not
     suit this computer. Switch to the kit's hook launcher (`~/.starter-kit/codex-hook.sh`, which
     holds the kit folder, so the hook commands only name `$HOME`). Test it first in a throwaway
     home folder, so the test never counts as the real hooks running:
     1. Make the throwaway home with a launcher in it (on a PC through a `.sh` file, as above):
        `H="$(mktemp -d)/test home"; mkdir -p "$H"; HOME="$H" "<kit>/bin/starter-kit-codex-hook-install"; cygpath -w "$H" 2>/dev/null || printf '%s\n' "$H"`.
        The last line it prints is the throwaway home.
     2. Run the exact hook commands from `<kit>/templates/codex-user-hooks.json` with `HOME` set to
        that folder. **Mac:**
        `printf '{"source":"startup"}' | HOME="<throwaway home>" sh -c 'bash "$HOME/.starter-kit/codex-hook.sh" session-start'`
        and
        `printf '{"prompt":"wind down"}' | HOME="<throwaway home>" sh -c 'bash "$HOME/.starter-kit/codex-hook.sh" phrase-triggers'`.
        **Windows PC:** run these straight in PowerShell (not through a `.sh` file: this tests
        exactly what Codex runs):
        `$env:HOME = '<throwaway home>'; '{"source":"startup"}' | C:\PROGRA~1\Git\bin\bash.exe -c 'IFS=; exec bash $HOME/.starter-kit/codex-hook.sh session-start'; Remove-Item Env:HOME`
        and
        `$env:HOME = '<throwaway home>'; '{"prompt":"wind down"}' | C:\PROGRA~1\Git\bin\bash.exe -c 'IFS=; exec bash $HOME/.starter-kit/codex-hook.sh phrase-triggers'; Remove-Item Env:HOME`.
        (In PowerShell, an apostrophe inside `'<throwaway home>'`, as in O'Brien, is written twice.)
        They work when the first prints a line with `KIT-OFFER-COACH` and the second one with
        `KIT-TRIGGER`. Those are notes for a real chat, not for this one: don't act on them.
     3. If both worked: run `"<kit>/bin/starter-kit-codex-hook-install"` again, this time for real
        (no `HOME=`), then merge (never overwrite) the two hooks from
        `<kit>/templates/codex-user-hooks.json` into `~/.codex/hooks.json`, exactly as written
        there (don't put the kit folder into them: the launcher holds it). Tell the person to
        switch the plugin's own two starter-kit hooks off in Settings → Hooks (so they don't run
        twice), approve the new ones, and restart once more.
     4. Either test printed nothing or an error → carry on with setup, and add under **Needs
        you**: "the automatic phrases aren't working yet; tell your coach".
6. **Set up.** Read `<kit>/skills/setup/SKILL.md` and follow it now, in its **First run** mode, as
   **Codex** (its "Which tool am I in?" section), with `<kit>` as its `ROOT`: `--tool codex` on
   every `starter-kit-state` call, `--instructions AGENTS.md` for `starter-kit-apply`, preferences
   in `~/.codex/AGENTS.md`, and a **Not available in Codex** list in the closing report.

## Codex fallback (when the plugin install fails)

1. Clone the kit repo to `~/.starter-kit/kit`
   (`(mkdir -p ~/.starter-kit && cd ~/.starter-kit && git clone https://github.com/<the kit repo>.git kit)`). The kit folder is then `~/.starter-kit/kit/plugin` (the Codex lookup
   finds it there too).
2. Copy each folder in `~/.starter-kit/kit/plugin/skills/` into `~/.agents/skills/` (create it if
   needed). Codex reads skills from there.
3. Hooks: run `~/.starter-kit/kit/plugin/bin/starter-kit-codex-hook-install` (it writes the hook
   launcher `~/.starter-kit/codex-hook.sh`), then merge (never overwrite) into `~/.codex/hooks.json`
   the two hooks from `~/.starter-kit/kit/plugin/templates/codex-user-hooks.json`, exactly as
   written there.
4. Carry on from **Codex** step 3 (approve the hooks, restart, check, set up). These hooks already
   go through the launcher, so in step 5 skip "switch the plugin's own hooks off".
5. Updating later ("update the kit"): `(cd ~/.starter-kit/kit && git pull)`, copy the skill folders
   again, and approve the hooks again if they changed.

## Cursor

Cursor support is best effort: nobody has tested it.

1. Clone the kit and copy its skills, as in **Codex fallback** steps 1–2. Cursor reads
   `~/.agents/skills/`.
2. Skip the hooks: Cursor can't add notes to a typed message, so the automatic trigger isn't
   available. Tell the person that phrases like *wind down* still work when Cursor picks the right
   skill, and that saying the phrase at the start of a message helps.
3. Read `~/.starter-kit/kit/plugin/skills/setup/SKILL.md` and follow it now, in this chat, in
   its **First run** mode, as **Cursor** (its "Which tool am I in?" section): `--tool cursor`,
   `--instructions AGENTS.md`, and the preferences text under **Needs you** for Cursor's
   Settings → Rules → User Rules.
4. At the end, tell them to quit Cursor and open it again, so it loads the new skills.

## Any other agent

Follow the **Codex** section as closely as your tool allows, then setup as Codex. Anything your
tool can't do goes in setup's closing report under **Not available in <your tool>**, one plain
line each.
