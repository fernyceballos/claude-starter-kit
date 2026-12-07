# Making their walkthrough video

For people who'd rather watch than read. The coach offers this once, the first time they say
**coach me**. The result is one narrated video, "How to work well with Claude Code" (about 5
minutes, 1920x1080), of the lessons that apply to their folder, with real screenshots of Claude
Code. It's theirs to keep and rewatch:
saying **coach me** again later points them to it.

Work in `~/.claude/starter-kit/coach-video/` (make it). Keep everything there, so one lesson can be
redone later without starting over.

## 0. Say what it takes, and get a yes

- **The voice.** If a text-to-speech connector is connected (for example ElevenLabs), use it: it
  sounds best but spends their credits. Say roughly what it costs before you start (about 1 credit
  per character of script; a full walkthrough is about 6,000–7,000 characters) and wait for a yes.
  No connector, or they'd rather not spend: use the computer's own free voice (step 3).
- **Tools.** `ffmpeg` for building the video (Mac: `brew install ffmpeg`; PC:
  `winget install --id Gyan.FFmpeg -e`), and Google Chrome for turning slides into pictures.
- **One picture from them.** Claude can't take screenshots of Claude Code in the desktop app itself, so
  you'll ask them for one or two (step 2).

## 1. Write the script

One short segment per lesson that applies (see the coach skill's "Which lessons apply here"),
plus a welcome and a goodbye. Write it from each lesson's What and Why, in the coach's tone: short
sentences, everyday words, 25–45 seconds each. Say each phrase exactly as they'd type it. Save it as
`script.json`: a list of `{ "id": "01-one-chat", "text": "…" }`. Show them the script first if
they want to read it before you record.

## 2. Gather real screenshots

Each lesson shows a real screenshot of the Claude Code feature it talks about, not the same chat picture every
time. Crop away anything private: chat titles in the sidebar, other people's names, the text of
their conversations.

- **From claude.ai, in their own Chrome** (Claude in Chrome, where they're already signed in):
  the **Context** panel on the right of a claude.ai/code session (lessons 1 and 5; a nearly full
  chat shows "Auto-compacts soon"), the **New** button in the sidebar, and the mode menu under the
  chat box. When you show the mode menu, circle **Auto**, the default: never suggest switching it.
  Open menus only to look, then press Escape.
- **From their field guide** (`~/.claude/starter-kit/field-guide.html`): render it in a narrow
  window (about 700 px wide) so the text stays readable, then crop the matching section.
- **From them, for the desktop app** (lesson 7's **Worktree** tick box, under the chat box of a
  new session): ask them to start a new session without sending anything, press
  **Cmd + Shift + 4**, then **Space**, then click the Claude window (on a PC: **Win + Shift + S**),
  and paste the picture into the chat.

## 3. Record the narration

- **Connector voice:** list the voices, pick one clear voice (ask if they want a particular
  accent), and make one recording per segment. Never repeat a generation call to retry: it charges
  again. Save each as `audio/<id>.mp3`.
- **Free voice:** Mac: `say -v Daniel -o audio/<id>.aiff "<text>"` (British; `say -v '?'` lists
  others). PC: PowerShell's `System.Speech.Synthesis.SpeechSynthesizer` with `SetOutputToWaveFile`.

## 4. Build the slides

The title slide says "How to work well with Claude Code"; the narration says Claude Code too.

One HTML page, 1920x1080, one slide per segment chosen by the URL's `#id`. Make it look like
Claude Code: warm off-white background, a serif headline, the terracotta accent, real screenshots in
soft cards, and a circle around the part of each screenshot the narration points at. Left side:
lesson number, title, three or four short points. Right side: the pictures. A line of eight stops
across the top shows which lesson they're on.

Render each slide with headless Chrome:
`chrome --headless=new --hide-scrollbars --window-size=1920,1080 --screenshot=slides/<id>.png "file://…/slides.html#<id>"`

## 5. Put it together

For each segment: hold its slide for the length of its narration plus 1.6 seconds, start the voice
0.6 seconds in, and fade in and out. Join the segments, then bring the sound to a normal listening
level (`loudnorm=I=-16:TP=-1.5:LRA=11`) and save as
`~/.claude/starter-kit/coach-video/Starter-Kit-Walkthrough.mp4`.

## 6. Check it before you hand it over

Pull a frame from the middle of several lessons and look at it: right slide, nothing cut off,
nothing private. Check the sound level and that there are no long silent gaps. Say plainly what
you didn't check (for example, that you didn't listen to every word).

## 7. Hand it over

Send them the file (or `open` it), then run
`starter-kit-state set coach-video "<full path to the mp4>"`. One line: "It's yours to keep. Say
**coach me** any time and I'll point you back to it." Then carry on with the lessons in the chat
only if they want to.
