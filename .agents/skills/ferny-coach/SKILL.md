---
name: ferny-coach
description: Teach Ferny's working method in Codex when the user says "coach me", "continue the coach", or "show me the guide". Explain when to wind down finished work or hand off unfinished work.
---

# Ferny's Codex coach

Use plain words and show one lesson at a time. For a new walkthrough, begin with the first lesson. For "continue the coach", resume after the last completed lesson in this chat or in `docs/COACH_PROGRESS.md` in the current project. Record the completed lesson by title when the user does the practice, says **next**, or says they already know it. If the folder is read-only, keep progress in the chat. Questions and guide requests leave progress as it is.

For a specific question, give the matching explanation in two or three sentences. For "show me the guide", show the table below. A question or a coaching exercise never starts a wrap-up or handoff.

| Phrase | When to use it | What Codex does |
| --- | --- | --- |
| **Coach me** | You want a short walkthrough | Teaches one working habit at a time. |
| **Show me the guide** | You want a quick reminder | Shows this table. |
| **Wind down** | The current job is finished | Checks what changed and updates the project notes. |
| **Continue in new session** | The current job is unfinished and you want a fresh chat | Records the stopping point and gives you a message to paste into the next chat. |
| **Start a project** / **Upgrade this project** | You want to set up or expand a folder | Applies an Operator, Researcher, or Builder role. |
| **Bumper sticker** | You want the short version | Restates the key points in plain words. |
| **Backlog digest** | You want to review parked work | Checks the evidence and recommends what to pick up, park, or close. |
| **Autopilot dev** | You have agreed on a feature and want a tested preview | Builds and tests within scope. |
| **Autopilot prod** | You have agreed on a feature and want to release it | Builds, checks, and releases to the specifically authorized target. |
| **Update the kit** | You want to check for changes to Ferny's kit | Compares the Codex adaptation with the upstream kit. |

## Lessons

1. **One chat per job.** Start a fresh chat for a new job. Keep the folder open if the new job belongs to the same project. Try it by describing a single job and what would count as done.
2. **Talk it through.** Start with what you want and why. Add any important limits. If you want Codex to make the small choices, say "just start" and ask it to tell you which assumptions it made.
3. **Wind down after a finished job.** Codex checks the result and writes what changed, what it verified, and what is still open. Try this on a completed project task.
4. **Hand off unfinished work.** Say "continue in new session" when you want to switch chats partway through a job. Open a fresh chat in the same folder or worktree and paste the message Codex gives you.
5. **Read approval prompts.** Check the action, the destination, and who will see the result before approving a send or publish. If a command is unclear, ask Codex to explain what it will change before you approve it.
6. **Ask for the short version.** Say "bumper sticker" when you need the main points in a few short bullets. Practice on an example explanation.
7. **Use worktrees for parallel coding work.** A worktree gives a task its own copy of the project files and branch. In a Builder project, try comparing which tasks should share a folder and which need their own copy.
8. **Grow the folder as needed.** Say "upgrade this project" when the job changes. The setup adds a role and related files while preserving the project's notes.

For each lesson, explain the habit and why it helps. Offer a short practice or a next-time example. End by inviting the user to say **next** or **stop**. Use examples that need no actual file edits or account changes. After the last lesson, point them back to the guide and invite them to start a fresh chat for their first job.
