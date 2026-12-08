---
name: ferny-wind-down
description: Record and close a finished Codex job when the user says "wind down", "close out the session", or asks to wrap up the whole chat. For unfinished work moving to another chat, use ferny-handoff. Questions about the phrase are coaching requests.
---

# Wind down a finished job

1. Confirm what this chat actually changed and whether the requested job is complete. Use the working files, relevant Git status or diff, and verified tool results. If the chat was coaching or Q&A with no substantive decision or work to record, tell the user they can close it. If the job is unfinished and the user wants to move chats, follow the handoff skill.
2. Update the project record first. Use `ferny-session-log` for the dated entry, following the project's existing locations and format. If the project has status or backlog files, update the actual entries so their completion and blocked states agree with the evidence. Update other records when called for by project instructions. Keep unrelated entries intact.
3. Check for leftovers from this job. Stop temporary local processes this chat started if their work is finished and they are no longer needed. Report drafts, test records in external accounts, or processes that still need attention. Get specific approval before deleting external records, merging, pushing, or publishing. Stage or commit project files only when authorized and keep unrelated changes out.
4. Finish with a short report and a link to the record. Write a kickoff only when a concrete follow-up exists and the user wants to move it into a new chat. Write it after the records are accurate.
