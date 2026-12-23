#!/bin/bash
# Drive the person's real, signed-in Google Chrome on a Mac, in Claude's OWN window only.
# Usage: bash chrome.sh <command> [args]
#   check | open <url> | front | point <css> [text] | click <css> [text] | type <css> <text>
#   js '<expression>' | text [chars] | url | close
# Exit codes: 0 ok, 1 something to fix (the message says what), 2 the person must allow something.
set -uo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"

# One window per chat, so two chats never share one: keyed by the chat's id (its subagents share
# it), or by the working folder in a tool that gives no chat id.
OWNER="${CLAUDE_CODE_SESSION_ID:-$PWD}"
STATE="${HOME:-}/.claude/starter-kit/state/chrome-window-$(printf %s "$OWNER" | cksum | tr -cd '0-9')"

BLOCKED='BLOCKED: stop and ask the person to turn on, in the menu bar at the top of the screen with Chrome in front: View > Developer > Allow JavaScript from Apple Events. Then run this again.'
NOT_ALLOWED='NOT ALLOWED: macOS is not letting this app control Chrome. Stop and ask the person to open System Settings > Privacy & Security > Automation, find the app this chat runs in, and switch on Google Chrome under it.'
NO_WINDOW='NO WINDOW: Claude has no Chrome window in this chat. Run: bash chrome.sh open <url>'

# osa <AppleScript line>... [-- value...]: the values arrive as "argv", never as part of the
# script, so a quote mark in an address or a page's text can't become a command.
osa() {
  local lines=() out rc
  while [ $# -gt 0 ] && [ "$1" != "--" ]; do lines+=(-e "$1"); shift; done
  [ $# -eq 0 ] && set -- --
  out="$(osascript -e 'on run argv' "${lines[@]}" -e 'end run' "$@" 2>&1)"; rc=$?
  case "$out" in
    *"JavaScript through AppleScript is turned off"*) echo "$BLOCKED"; return 2 ;;
    *"(-1743)"*) echo "$NOT_ALLOWED"; return 2 ;;
  esac
  printf '%s\n' "$out"; return "$rc"
}
chrome() { osa 'tell application "Google Chrome"' "$1" 'end tell' "${@:2}"; }

win_id() { [ -f "$STATE" ] && tr -cd '0-9' < "$STATE"; }

# Stops the script with a message unless this chat's window is open.
need_window() {
  local id out rc; id="$(win_id)"
  [ -n "$id" ] || { echo "$NO_WINDOW"; exit 1; }
  out="$(chrome "return exists window id $id")"; rc=$?
  [ "$rc" -ne 2 ] || { echo "$out"; exit 2; }
  [ "$out" = "true" ] || { echo "$NO_WINDOW"; exit 1; }
}

# Runs cursor.js, then the expression $1, in the page; prints the expression's value.
run_js() {
  need_window
  local out rc js
  js="$(cat "$DIR/cursor.js")
;(function(){ try { var r = ($1
); return (r === undefined ? \"ok\" : (typeof r === \"string\" ? r : JSON.stringify(r))); } catch (e) { return \"JS ERROR: \" + e; } })()"
  out="$(chrome "return execute active tab of window id $(win_id) javascript (item 1 of argv)" -- "$js")"; rc=$?
  if [ "$rc" -eq 0 ] && [ "$out" = "missing value" ]; then
    out="JS ERROR: nothing came back. Usually a typo in the expression."; rc=1
  fi
  printf '%s\n' "$out"; [ "$rc" -eq 0 ] || exit "$rc"
}

wait_loaded() {
  local _
  for _ in $(seq 1 40); do
    [ "$(chrome "return loading of active tab of window id $(win_id)")" = "true" ] || return 0
    sleep 0.5
  done
}
settle() { sleep "$1"; wait_loaded; ( run_js 1 ) >/dev/null 2>&1; return 0; } # label the page we landed on

js_str() { osascript -l JavaScript -e 'function run(a) { return JSON.stringify(a[0]) }' -- "$1"; }
need_arg() { [ -n "$1" ] || { echo "MISSING: $2"; exit 1; }; }

[ "$(uname)" = "Darwin" ] || { echo "This only works on a Mac."; exit 1; }
cmd="${1:-help}"; [ $# -eq 0 ] || shift
case "$cmd" in
  check|open)
    osascript -e 'id of application "Google Chrome"' >/dev/null 2>&1 || { echo "Google Chrome isn't installed on this Mac."; exit 1; } ;;
esac

case "$cmd" in
  check)
    [ "$(osa 'return application "Google Chrome" is running')" = "true" ] || { echo "Chrome isn't running. 'open <url>' starts it."; exit 0; }
    n="$(chrome 'return count (every window whose title of active tab starts with (item 1 of argv))' -- "🤖 Claude ·")" || { echo "$n"; exit 2; }
    mine="$( ( need_window ) >/dev/null && echo "open" || echo "none yet ('open <url>' makes one)")"
    echo "Chrome is running. This chat's Claude window: $mine. Claude windows from all chats: $n"
    ;;
  open) # goes to the page in Claude's window, or makes the window; never touches the person's own
    need_arg "${1:-}" "the address to open"
    if ( need_window ) >/dev/null; then
      out="$(chrome "set URL of active tab of window id $(win_id) to (item 1 of argv)" -- "$1")" || { echo "$out"; exit 1; }
    else
      id="$(osa 'tell application "Google Chrome"' 'set w to make new window' \
        'set URL of active tab of w to (item 1 of argv)' 'return id of w' 'end tell' -- "$1")"; rc=$?
      case "$id" in ''|*[!0-9]*) echo "$id"; [ "$rc" -eq 2 ] && exit 2; exit 1 ;; esac
      mkdir -p "$(dirname "$STATE")" && printf '%s\n' "$id" > "$STATE"
    fi
    sleep 0.5; wait_loaded; sleep 1; run_js '"opened: " + location.href' ;;
  front)
    need_window
    osa 'tell application "Google Chrome"' "set index of window id $(win_id) to 1" 'activate' 'end tell' >/dev/null; echo "front" ;;
  click) run_js "window.__claude.click($(js_str "${1:-}"), $(js_str "${2:-}"))"; settle 1.6 ;;
  type)
    need_arg "${1:-}" "the CSS selector of the box to type in"
    run_js "window.__claude.type($(js_str "$1"), $(js_str "${2:-}"))"; sleep 1.4 ;;
  point) run_js "window.__claude.point($(js_str "${1:-}"), $(js_str "${2:-}"))"; sleep 1.2 ;;
  js)   need_arg "${1:-}" "the JavaScript expression"; run_js "$1" ;;
  text)
    n="$(printf %s "${1:-}" | tr -cd '0-9')"
    run_js 'document.title.split("🤖 Claude · ").join("") + "\n" + location.href + "\n\n" + (document.body ? document.body.innerText : "").slice(0, '"${n:-4000}"')' ;;
  url)  need_window; chrome "return URL of active tab of window id $(win_id)" ;;
  close)
    if ( need_window ) >/dev/null; then
      chrome "close window id $(win_id)" >/dev/null; sleep 0.5
      if ( need_window ) >/dev/null; then echo "STILL OPEN: the page may be asking \"Leave site?\". Ask the person to answer it, then close again."; exit 1; fi
    fi
    rm -f "$STATE"; echo "closed Claude's window" ;;
  *) sed -n '3,5s/^# *//p' "$0" ;;
esac
