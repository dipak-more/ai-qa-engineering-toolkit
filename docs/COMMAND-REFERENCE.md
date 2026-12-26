# Command reference

## Claude Code

Use `/project-discovery [project path] [approved external output directory]` first to generate the evidence-backed 12-document project architecture pack outside the target repository. All QA planning, reporting, and test-execution commands require a complete, current pack.

Use `/qa` to list and route modules. Use specialist commands such as `/qa-ui` and `/qa-rag`. Pass `phase N`, `list`, `plan`, or `report` as arguments. Use `/qa-toolchain-setup [project path] [all or module names] [inventory or install]` to inspect test-tool requirements; it requires approval before installation.

Test attempts automatically produce the applicable `TEST_REPORT_TEMPLATE.md` files and a template-shaped summary/closure response in the conversation. No separate report request is needed.

If automatic reporting is missing or incomplete, use `/qa-template [module] [run ID] [evidence path]`. It reconstructs missing reports from existing run evidence only; it never reruns tests, invents results, or overwrites existing files.

## Codex

The `.agents/skills/<skill-name>/SKILL.md` copies make the skills discoverable to Codex. Codex's invocation syntax and UI are not guaranteed to be identical to Claude Code's slash commands. Use the skill selector/discovery supported by your installed Codex version.

Run `project-discovery` before QA commands using the Codex skill selector. Specialist skills require the complete, current external artifact pack. Test attempts automatically produce the applicable `TEST_REPORT_TEMPLATE.md` files and a template-shaped summary/closure response. The `qa-toolchain-setup` skill inventories tools and prerequisites for applicable testing methods, and asks approval before downloading or changing project files.

Use the `qa-template` skill from Codex's skill selector to recover missing or incomplete reports from existing run evidence. It does not execute tests or overwrite reports.

## Phase discovery

Each specialist skill dynamically discovers Markdown files in the corresponding existing guide folder. The package intentionally does not duplicate phase guides; this prevents divergence from the user's maintained source of truth.
