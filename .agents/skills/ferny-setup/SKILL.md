---
name: ferny-setup
description: Set up or upgrade a Codex project with Ferny's Operator, Researcher, or Builder kit when the user says "start a project", "set up this folder", or "upgrade this project". Handle "update the kit" by reviewing upstream changes.
---

# Set up a project in Codex

1. Resolve the intended project folder. Use the current project if the user says "this folder". If they are in a broad folder such as Documents, Desktop, or their home directory, help them pick a dedicated folder. Preserve any existing project instructions and records.
2. For first setup, ask what they want Codex to help with, unless they already told you. Recommend one mode and explain it in plain words. Operator works in existing tools, Researcher studies content and markets, and Builder makes apps and sites with code. Offer any combination, including all three. Ask for confirmation when the mode is unclear. If they want beginner-friendly help, use plain language and explain what will happen before asking for a necessary click.
3. For an upgrade, inspect the managed sections in the target `AGENTS.md`. Explain what the new mode adds. Setup is additive. Use the same role names for the script and reuse existing project notes.
4. Run `python <skill-folder>/scripts/setup_project.py <project-folder> <role> [<role>...]` for a preview. For all three, pass `operator researcher builder`. Review the create, keep, and append report. When the folder and roles are authorized, rerun with `--apply`. If the project is outside the current writable workspace, use the ordinary permission flow for that target. Verify the files and report what was added or kept. A setup request does not authorize global configuration, package installs, or Git commits.
5. In an Operator project, ask which tool comes first if it matters now. With the user's answer, record only its authorized name and URL in `docs/MAP.md`. For Researcher work, check media tools when a task needs them, and ask before installing any missing dependency. For Builder work, record stack, test command, and preview or deployment location as they are decided.
6. Tell the user to open a Codex chat in that folder. Suggest **Coach me** or **Show me the guide**.

## Update the kit

The Codex adaptation is project-local. Read [the source note](references/upstream.md) and compare the pinned revision with the current upstream repository using the user's existing GitHub access. Report relevant changes and which Codex workflows need modifying. Apply an update when the user authorizes it, preserving project notes and custom skills. Verify updated files and record the new upstream revision once the changes have actually been ported. An upstream update does not replace local files or reset project roles.
