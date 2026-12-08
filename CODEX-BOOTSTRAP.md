# Set up Ferny's starter kit in Codex

Use these steps if you work in Codex Desktop or the Codex CLI. Choose a dedicated folder for your project and open Codex there. You'll need Git and Python 3.10 or newer. If the repository requires access, sign in to GitHub first and accept Ferny's invitation.

Paste this prompt into Codex:

> Set up this project with Ferny's Codex starter kit from https://github.com/fernyceballos/claude-starter-kit. Read CODEX-BOOTSTRAP.md and the ferny-setup skill from the repository. Keep the kit checkout separate from this project. Ask what I want Codex to help with and recommend Operator, Researcher, Builder, or a combination. Preview the project changes first and preserve my existing files. Explain each step in plain words and pause if you need me to approve a permission prompt or sign in.

## For Codex or a terminal

1. Clone the starter-kit repository into a separate folder. Use a current checkout of the branch that includes this guide.
2. Choose the target project and one or more roles. Operator works in tools you already use. Researcher studies material and keeps a source record. Builder works on code, sites, and apps.
3. Run the helper from the kit checkout. Replace the example path with the full path to the project. On systems where Python 3 is called `python3`, use that command.

```bash
python .agents/skills/ferny-setup/scripts/setup_project.py "/path/to/project" operator
```

4. Review the preview. Run the same command with `--apply` to create the missing records and skills and append the selected role to project instructions. To install all three roles in one pass, use `operator researcher builder`.
5. Open a fresh Codex chat in the target project. Try **Coach me** or **Show me the guide**.

## Superpowers

Install **Superpowers** from Codex's official plugin marketplace if you want to use its software development workflows. The Builder role tells Codex when to open the installed skills. To check activation, ask Codex to reproduce and fix a small bug without naming Superpowers and look for it opening **Systematic Debugging**.

The Ferny skills are project-scoped. Installed project files can be reviewed before you copy them to another project. Say **Upgrade this project** to add a role or **Update the kit** to review upstream changes. The Claude bootstrap continues to handle Claude-specific settings, marketplace installs, and hooks.
