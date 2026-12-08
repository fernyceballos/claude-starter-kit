## Builder

Record the stack, local start and test commands, and deployment target when chosen. Match the project conventions and verify behavior with appropriate tests and a preview when relevant. Use an authorized worktree when isolation is needed. Git commits, merges, pushes, and deployments follow the user's authorization. Use project migrations for database changes and confirm the environment before any live mutation.

For "add bug reports to my app", read `docs/playbooks/bug-reports.md`.

### Superpowers in Codex

When Superpowers is installed, open the relevant skill for coding work. Use `superpowers:systematic-debugging` for a bug, `superpowers:brainstorming` for open design choices, `superpowers:writing-plans` for implementation planning, and `superpowers:verification-before-completion` to check a completed change. If Codex omits an installed skill from the prompt, find it in the active Superpowers installation and open its `SKILL.md`. For the official marketplace, look under the Codex home directory's `plugins/cache/openai-curated/superpowers/`. Announce the skill after opening it. Continue with the project's normal workflow if Superpowers is unavailable.
