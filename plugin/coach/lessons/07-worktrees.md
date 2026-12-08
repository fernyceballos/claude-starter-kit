---
kits: [builder]
---
# Worktrees: a private copy for one chat

## What
A **worktree** is a private copy of your project, just for one chat. To get one, start a new
session and tick **Worktree** in the row under the chat box, **before** you send your first
message. It's off unless you tick it. Changes stay in that copy until you say **wind down** (or
**continue in new session**). Then they're added to the **main version**, the one copy every new
chat starts from. Nothing goes live until you say yes to a **push**: sending the main version to
where your app runs for real.

## Why
Use a worktree when:
- You're working on **two or more updates or features in the same project at the same time**,
  especially when you're building an app. Each chat gets its own copy, so the changes don't
  collide.
- You're trying something risky. If it goes wrong, the main version is safe.

Skip it when:
- It's a quick little fix and no other chat is working on the same project.
- The folder isn't a code project. Worktrees need Git, the save-and-undo history builder folders
  have.

## The order of a builder job
1. Talk it through (Claude asks questions).
2. Claude builds and tests on your computer.
3. You try it.
4. **wind down** → it joins the main version.
5. You say yes to a push → it goes live.

Feeling confident after a few weeks? Type **autopilot dev** after you've talked a feature through,
and Claude builds and tests it on your computer without asking more questions. It stops before
anything goes live.

In Codex, worktrees work a little differently: ask Codex how it keeps each chat's changes apart.

## Next time
Next time you start two jobs in the same builder folder at once, tick **Worktree** in each new chat
before your first message.

Video: __VIDEO_07__
