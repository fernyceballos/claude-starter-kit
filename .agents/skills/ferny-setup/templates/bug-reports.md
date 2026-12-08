# Add bug reporting to an app

Inspect the current app and propose how to add intake, private triage, and follow-up using its existing stack. Agree on who can submit and who can see each report. Support separate bug and feature-request types with a stable reference ID and status.

Ask for symptoms, steps to reproduce, expected behavior, and actual behavior. Include app version, frequency, and impact when useful. Let users review any diagnostics and screenshots before attaching them. Keep internal notes and personal data private. Follow the project's policy for member-visible status, replies, and notifications.

Create a project-local `bug-digest` skill under `.agents/skills/` if the user requests the full recipe. It reads the authorized queue, groups duplicates with evidence, distinguishes confirmed and unverified bugs, and recommends a prioritized triage list. A digest does not modify the queue or contact reporters without authorization.

Verify submission, validation, attachment limits, access across accounts, triage, and member visibility with sample data before publishing. If notifications are in scope, test their exact audience and content in a safe environment.
