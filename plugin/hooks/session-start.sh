#!/bin/bash
# SessionStart hook (matcher: startup|compact). Adds short notes for Claude:
#   KIT-COMPACT      the chat was just squeezed (compaction): tell the person
#   KIT-OFFER-COACH  first run: offer the coaching walkthrough, once
#   KIT-TIP-FOLDER   this folder isn't set up yet: mention "start a project", once per folder
#   KIT-WHATS-NEW    the kit was updated: summarise the top changelog entry, once per version
#   KIT-NOTE-OLD     that update has a newer preferences note than the person's: offer to refresh it
#   KIT-UPDATE-READY / KIT-UPDATE-STUCK / KIT-SIGN-UP   from bin/starter-kit-update (see there)
# At startup it also lets the kit look for a new version of itself, in the background.
# It also records today's date as hooks-seen, proof that the kit's triggers really run here
# (on a Windows PC they need Git Bash). The coach checks it.
#
# Non-blocking: always exits 0, prints nothing when nothing applies.
set -u

command -v jq >/dev/null 2>&1 || exit 0
# -b: Windows' jq (jq.exe in Git Bash) ends lines with CRLF without it. Old jq (1.6) has no -b.
if command jq -b -n 1 >/dev/null 2>&1; then jq() { command jq -b "$@"; }; fi

# --tool <name>: which assistant runs this hook (default claude). Non-Claude tools get their own
# state keys (starter-kit-state --tool) so Claude's "already offered" marks don't hide things there.
tool="claude"
if [ "${1:-}" = "--tool" ] && [ -n "${2:-}" ]; then tool="$2"; fi

# Kit folder: Claude's variable, then Codex's, then the folder above this script.
root="${CLAUDE_PLUGIN_ROOT:-${PLUGIN_ROOT:-}}"
if [ -z "$root" ]; then
  root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." 2>/dev/null && pwd)" || exit 0
fi
state_bin="$root/bin/starter-kit-state"
[ -x "$state_bin" ] || exit 0
state() { "$state_bin" --tool "$tool" "$@"; }

input="$(cat)"
source_kind="$(printf '%s' "$input" | jq -r '.source // empty' 2>/dev/null)" || exit 0
cwd="$(printf '%s' "$input" | jq -r '.cwd // empty' 2>/dev/null)" || exit 0
# Codex may not send cwd: use the folder the hook runs in.
[ -n "$cwd" ] || cwd="$PWD"

case "$source_kind" in
  startup|compact) state set hooks-seen "$(date +%F)" >/dev/null 2>&1 || true ;;
esac

nl='
'
lines=""
add() { if [ -z "$lines" ]; then lines="$1"; else lines="$lines$nl$1"; fi; }

case "$source_kind" in
  compact)
    add "KIT-COMPACT: This chat was just compacted (squeezed to make room). In your very next reply, say this to the person in your own words: \"This chat just got squeezed to make room, and some detail may be gone. Say continue in new session to pick this up in a fresh chat with nothing lost.\""
    ;;
  startup)
    # Coaching offer: once, and never after the coaching is done.
    if ! state has coach-done && ! state has coach-offered; then
      state set coach-offered yes
      if [ "$tool" = "claude" ]; then
        add "KIT-OFFER-COACH: In one sentence at the start of your first reply, offer the person a short walkthrough of how to work with Claude (they just say \"coach me\"). Offer it once only; do not bring it up again."
      else
        add "KIT-OFFER-COACH: In one sentence at the start of your first reply, offer the person a short walkthrough of how to work with your AI assistant (they just say \"coach me\"). Offer it once only; do not bring it up again."
      fi
    fi

    # Folder tip: once per folder, only where the kit hasn't set the folder up. Inside a git
    # repo the key is the repo's shared folder, so the desktop app's worktrees of one repo
    # (each its own folder) get the tip once, not once per worktree.
    tipkey="$cwd"
    if [ -n "$cwd" ] && command -v git >/dev/null 2>&1; then
      common="$(git -C "$cwd" rev-parse --path-format=absolute --git-common-dir 2>/dev/null)" || common=""
      [ -z "$common" ] || tipkey="$common"
    fi
    if [ -n "$cwd" ] && ! state has-line folders-tipped "$tipkey"; then
      if ! grep -qF '<!-- starter-kit:' "$cwd/CLAUDE.md" "$cwd/AGENTS.md" 2>/dev/null; then
        state add-line folders-tipped "$tipkey"
        add "KIT-TIP-FOLDER: This folder has not been set up yet. Mention it once, in one line: \"Say start a project to set this folder up.\""
      fi
    fi

    # What's new: silent the first time ever, announced after each version change.
    # (through "<": Windows' jq can't open a path with an apostrophe in it, like C:\Users\O'Neil)
    version="$({ jq -r '.version // empty' < "$root/.claude-plugin/plugin.json"; } 2>/dev/null)"
    if [ -n "$version" ]; then
      seen="$(state get last-seen-version)"
      if [ -z "$seen" ]; then
        state set last-seen-version "$version"
      elif [ "$seen" != "$version" ]; then
        state set last-seen-version "$version"
        add "KIT-WHATS-NEW: The starter kit was updated to version $version. Read the top entry of $root/../CHANGELOG.md if that file exists, otherwise $root/CHANGELOG.md, and at the end of your first reply tell the person what changed in two plain bullets."
        if [ "$tool" = "claude" ]; then
          # Kit files that live outside the plugin folder. The status line is the kit's own file: replace it.
          mine="$HOME/.claude/starter-kit/statusline.sh"
          [ ! -f "$mine" ] || cp "$root/bin/starter-kit-statusline" "$mine" 2>/dev/null
          # The preferences note is theirs to change, so only offer. Name and comfort level don't count.
          plain() { grep -v "My comfort with tech:" | tr -d '\r' | sed -e '/^<!-- starter-kit:/d' -e '/^[[:space:]]*$/d'; }
          theirs="$(sed -n '/<!-- starter-kit:global start -->/,/<!-- starter-kit:global end -->/p' "$HOME/.claude/CLAUDE.md" 2>/dev/null | plain)"
          if [ -n "$theirs" ] && [ "$theirs" != "$(plain < "$root/templates/global-CLAUDE.section.md")" ]; then
            add "KIT-NOTE-OLD: The kit's part of the person's preferences note (~/.claude/CLAUDE.md) differs from this version's. With the news above, offer once in one line to refresh it: they say \"update the kit\"."
          fi
        fi
      fi
    fi

    # Keep the kit itself up to date. Looks in the background; the news, if any, is from earlier checks.
    if [ -x "$root/bin/starter-kit-update" ]; then
      news="$("$root/bin/starter-kit-update" --tool "$tool" note 2>/dev/null)"
      [ -z "$news" ] || add "$news"
      "$root/bin/starter-kit-update" --tool "$tool" start >/dev/null 2>&1 </dev/null || true
    fi
    ;;
esac

[ -n "$lines" ] || exit 0

jq -nc --arg m "$lines" '{hookSpecificOutput:{hookEventName:"SessionStart",additionalContext:$m}}' 2>/dev/null
exit 0
