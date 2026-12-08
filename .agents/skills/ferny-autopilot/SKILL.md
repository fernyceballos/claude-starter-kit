---
name: ferny-autopilot
description: Execute an agreed feature end to end when the user says "autopilot dev" or "autopilot prod". Build and check safely, and verify any explicitly authorized release.
---

# Autopilot

Use a direct request only. Identify the feature, acceptance criteria, environment, and limits settled with the user. If those are missing and change what gets built or exposed, ask the smallest question. Use the project's Superpowers guidance for coding tasks and own routine implementation choices within the agreed scope.

1. Capture the baseline and what counts as done. Confirm the preview or development target and, for prod, the exact release target and verification plan.
2. Build in the local, draft, or preview environment. Run the relevant checks, reproduce failures, and fix in-scope problems. Report any blocker or unchecked behavior.
3. **Autopilot dev** ends at a verified preview or a clear report of what's blocking it.
4. **Autopilot prod** proceeds when the user has explicitly authorized the exact live action and target. Apply Ferny's live approval workflow for new material effects. Check what would deploy, especially unrelated commits or changes, and stop before including them without approval. After deploying, verify live behavior with safe checks and report failures. Apply the project's authorized recovery plan when needed.
5. Record changes, verification, outstanding work, and release status in the project notes. Ask for decisions only when permissions, safety, or material scope require them. The workflow never grants extra tool permissions.
