---
name: ferny-backlog-digest
description: Review shelved work or run a backlog digest. Check evidence, recommend which items to promote, park, or close, and record the user's decisions.
---

# Backlog digest

1. Read the backlog, status, recent session notes, and archive if available. Check completed entries against the record. Archive older dated completions without changing their text and confirm open and in-progress counts agree before and after. Flag contradictory entries for review.
2. Report open, in-progress, and due counts. Compare the last digest when recorded. Review up to ten items, prioritizing due dates, high-value candidates, and those least recently shown. Show concrete proof for work already done and surface unresolved dependencies first.
3. For each candidate, explain the value and recommend **Build soon**, **Keep sleeping** with a date, or **Close** with a reason. Include significant pending decisions. Wait for the user's choices before applying those verdicts. A digest reviews work, it does not start implementation.
4. Apply the user's decisions in the backlog, and archive closed items with their date and reason. Record answered decisions in the decision log and update dependent status. Keep a local `docs/backlog-digest.json` when useful with last-run date, counts, and each reviewed item's stable identifier, last-shown date, verdict, and wake date. Keep the human-readable backlog authoritative. A Git commit requires authorization.
