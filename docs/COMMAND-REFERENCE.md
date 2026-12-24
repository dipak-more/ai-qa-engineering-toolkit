# Command reference

## Claude Code

Use `/qa` to list and route modules. Use specialist commands such as `/qa-ui` and `/qa-rag`. Pass `phase N`, `list`, `plan`, or `report` as arguments.

## Codex

The `.agents/skills/<skill-name>/SKILL.md` copies make the skills discoverable to Codex. Codex's invocation syntax and UI are not guaranteed to be identical to Claude Code's slash commands. Use the skill selector/discovery supported by your installed Codex version.

## Phase discovery

Each specialist skill dynamically discovers Markdown files in the corresponding existing guide folder. The package intentionally does not duplicate phase guides; this prevents divergence from the user's maintained source of truth.
