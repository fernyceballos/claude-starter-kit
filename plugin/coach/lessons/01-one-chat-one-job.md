---
kits: [operator, researcher, builder]
---
# One chat = one job

## What
Start a **new chat for each new job.** Finish one job, wrap it up, then open a fresh chat for
the next one.

## Why
A chat can only hold so much. When it gets full, Claude squeezes the older parts to make room.
Details get lost in the squeeze, and Claude starts to forget things you told it.

A new chat doesn't remember the old chat's words. But it isn't starting over: Claude reads this
project's notes (the files in its `docs` folder) at the start of every chat. "Wind down" (lesson 4)
is how the notes get written.

## Try it now
Find out how full this chat is:
- **In the desktop app:** look at the panel on the right side, under **Context**. You'll see a
  number like **20%**. Click it to see what's using the space. (Panel hidden? Open it with the
  panel button at the top right of the window.)
- **In the Terminal:** look at the bottom of your screen for something like **"chat 3% full"**.
- **In Codex:** type **/status** in the chat. The **Context** line says how much room is **left**,
  like **"91% left"**. It counts down instead of up.

That number goes up as you talk (in Codex, the "left" number goes down). When it gets near 60%
(about 40% left in Codex), type **continue in new session** (lesson 5
shows how). Don't just open a new chat then, or the half-done work won't be in the notes yet.

Video: __VIDEO_01__
