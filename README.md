# AI QA Engineering Toolkit

A reusable, phase-driven QA skill toolkit for Claude Code and Codex.

## What this package contains

- One master `qa` skill.
- Ten specialist skills: UI, Functional, API, Database, AI, RAG, Automation, Performance, Security, Regression.
- One mandatory `project-discovery` skill that maps the application before QA work.
- Claude Code project skills in `.claude/skills/`.
- Codex project skills in `.agents/skills/`.
- A PowerShell installer for personal/global skill locations.
- A validation script for checking skill files and required guide directories.

## Important: existing QA phase guides

This package contains the skill controllers, not copies of your private or existing module phase-guide content. The one bundled phase guide is the toolkit-owned Phase 0 project-discovery procedure inside the `project-discovery` skill; its generated project documents stay outside the application repository. Keep your existing module folders at the repository root:

```text
AI_TESTING/
API_TESTING/
AUTOMATION_TESTING/
DATABASE_TESTING/
FUNCTIONAL_TESTING/
PERFORMANCE_TESTING/
RAG_TESTING/
REGRESSION_TESTING/
SECURITY_TESTING/
UI_TESTING/
```

The skills discover the actual Markdown phase files inside these folders at runtime. They do not assume phase counts or fabricate missing guides.

## Add to your existing QA folder

1. Back up your existing QA folder.
2. Extract this package into the root of your existing `QA` folder.
3. If Windows asks whether to merge `.claude` or `.agents`, inspect existing files first. Do not overwrite your own custom skills without reviewing them.
4. Open the QA folder itself as the workspace in Claude Code or Codex.
5. In Claude Code, use `/skills` to inspect discovered skills, then try `/qa`.
6. In Codex, inspect available skills using its skill interface; invoke a skill by its Codex-supported skill invocation syntax.

## Commands

Claude Code:

```text
/qa
/qa-ui
/qa-functional
/qa-api
/qa-database
/qa-ai
/qa-rag
/qa-automation
/qa-performance
/qa-security
/qa-regression
/project-discovery
/qa-toolchain-setup
/qa-template
```

Run `/project-discovery [project path] [approved external output directory]` before QA planning, reporting, or execution. It produces a 12-file evidence-backed architecture pack outside the target project; subsequent QA skills require that pack and cite its relevant documents.

After any test attempt, QA skills automatically generate the applicable files from `TEST_REPORT_TEMPLATE.md` and return a filled summary/closure report in the conversation. They do not ask whether you want a report.

If report generation is missing or incomplete, run `/qa-template [module] [run ID] [evidence path]` to reconstruct only missing reports from existing evidence. This recovery command does not run tests, invent results, or overwrite reports.

Use `/qa-toolchain-setup [project path] [all or module names] [inventory or install]` to discover the tools and prerequisites for applicable QA methods. It inventories by default and requires approval of the exact installation plan before downloading or changing project files.

Pass phase arguments after the skill name, for example:

```text
/qa-rag phase 9
/qa-security phase 8
/qa-regression phase 14
```

The exact phase number must exist in the relevant guide folder.

Codex uses the same skill directories and names, but its invocation UI/syntax may differ from Claude Code. Do not assume slash-command parity. Use Codex's skill discovery and invoke the named skill using the supported interface for your installed version. Run `project-discovery` before testing; subsequent skills require its complete, current external artifact pack. The `qa-toolchain-setup` skill inventories tools and prerequisites, and asks approval before downloading or changing project files.

## Global installation (optional)

Run PowerShell from the extracted toolkit directory:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\scripts\install-skills.ps1
```

The installer copies skills into user-level directories:
- Claude Code: `$HOME\.claude\skills`
- Codex: `$HOME\.agents\skills`

It does not change your QA project files or install packages. Existing destination skills are skipped by default. Use `-Force` only after backing up and reviewing the destination files.

## Validate

```powershell
.\scripts\validate-skills.ps1
```

Validation checks skill file structure and whether expected guide folders exist in the current directory. It does not execute tests.

## Safety

The skills default to read-only discovery. They must not modify repository files, install dependencies, alter CI/CD, mutate databases, run destructive production tests, expose secrets, or incur paid API/cloud costs without explicit approval for the specific action.

## License

MIT. Before publishing, ensure you own or have permission to distribute every included file and all separately maintained QA phase guides.
