---
name: ferny-handoff
description: Transfer unfinished Codex work when the user says "continue in new session", "continue in a fresh chat", or "hand this off". Preserve the stopping point and produce a paste-ready kickoff for the next chat.
---

# Hand off unfinished work

1. Inspect the relevant files, Git status, and tool results. Identify what exists only in this chat, including user decisions, options rejected and why, partial changes, and what is still running. Record any checks already run and the results. Run a relevant safe check if needed to establish the baseline.
2. Update the project's session log with `ferny-session-log` before writing the kickoff. Follow the project's record locations and formats. Start the open-work section with the exact stopping point. Update existing status and backlog entries to reflect work in progress. Keep unrelated entries intact.
3. Leave the working files in the current folder or worktree, and give the user its exact path. A handoff alone does not authorize a commit, merge, or push. If the next chat will open somewhere else, explain what branch, worktree, or uncommitted changes it needs to access.
4. Save the kickoff as `docs/KICKOFF.md` or the project's designated handoff file. If that file holds another active handoff, save a separate named file and point the user to it. Include the goal, folder and branch if relevant, the first concrete action, files to check, what works or remains unfinished, test results, what to recheck, settled decisions, and any applicable limits. Describe pending approvals as pending. A prior approval is context, so obtain fresh approval for external or irreversible actions in the next chat.
5. Link the saved kickoff and give the user a paste-ready message with the goal, first action, and a request to read the saved kickoff before making changes. Tell them to start a new chat in the folder or worktree that contains the saved work.
