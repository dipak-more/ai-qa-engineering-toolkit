---
name: project-discovery
description: Analyzes a software repository and produces an evidence-backed business, application, data, integration, deployment, and QA-risk discovery pack. Use when asked to understand a project before testing or map its architecture; for module-specific testing, use `qa` and its specialist skills.
argument-hint: "[project path] [approved external output directory]"
disable-model-invocation: true
---

# Discover project architecture

Run the mandatory Phase 0 discovery workflow and create its complete 12-document pack outside the target project. The pack is the source of project context for every later QA skill.

## Inputs and approval

Take the project path and output directory from the user's command or conversation. Use the current workspace only when it is clearly the target project. Ask and stop if the target is ambiguous.

Before writing, obtain the exact output directory outside the target repository. A directory explicitly supplied for this run authorizes only the 12 discovery documents there; otherwise ask the user to choose and approve it. Resolve the path and verify it is not inside the target repository, including through a junction or symlink. Never overwrite existing files. If any required filename already exists, stop and ask whether to use a new run-specific child directory.

## Workflow

1. Read `resources/PHASE_0_PROJECT_DISCOVERY_AND_ARCHITECTURE.md` completely before investigating. Confirm the target root, output location, and static-only scope; do not execute application tests or change the target project.
2. Inventory the repository's relevant tracked and untracked source, documentation, configuration, test, migration, and deployment files. Exclude generated/vendor/dependency content and secret values, and record material exclusions. Use manifests as leads only; verify technologies and dependencies in active code/configuration.
3. Trace business capabilities and critical workflows across frontend, backend, persistence, APIs, authentication, and external services. Cite project-relative paths and line numbers or stable symbols/sections. Label each claim `STATIC VERIFIED`, `RUNTIME VERIFIED`, `INFERRED`, or `UNKNOWN`, with confidence and evidence; never turn a guess into a requirement.
4. Map business domain, UI and backend dependencies, data relationships, API integrations, security flows, deployment, end-to-end paths, failure handling, test coverage evidence, and risk. Draw only implementation-supported Mermaid diagrams and mark inferred/unknown components visibly.
5. If none of the 12 output filenames already exists, prepare all 12 named Markdown artifacts from the guide in the approved external directory. `PROJECT_OVERVIEW.md` is the pack index and records project identity, snapshot, scope, and links to the other 11 documents. Fill evidence gaps as `UNKNOWN`; do not omit a required document just because evidence is unavailable. If any output filename exists, write nothing: compare the existing pack's identity/snapshot and report whether it is current or incomplete; ask for approval of a new run-specific child directory before refreshing it.
6. For a new pack, verify all 12 required files were generated; for an existing pack, verify completeness and freshness without writing. Check links, evidence references, Mermaid blocks, and secret redaction, and confirm no target-repository files were written. Stop and report rather than claiming completion if a check fails.
7. Present the handover with the output directory, project identity/snapshot, verified summary, unknowns, high-priority risks, recommended QA sequence, and any limits. Identify which documents and QA modules need refresh if architecture changes.

## Output and safety

The output is exactly the 12 project-specific documents listed in the Phase 0 guide. Do not create them in the target repository, install tools, edit application/configuration files, run tests, apply migrations, start services, access production, or make paid/external calls. Runtime verification is out of scope unless the user separately approves a specific safe action.

If a complete pack already exists for this project, compare its recorded snapshot with the current source. Report whether it is current; do not overwrite it. For changed architecture, identify affected discovery documents and testing phases and ask before refreshing the pack.

## Related Skills

- `qa`: route to the appropriate testing module after discovery.
- `qa-toolchain-setup`: inspect project-specific testing tools; it is separate from architecture discovery.

## Definition of Done

- The approved output location is outside the target repository and contains all 12 required documents without overwriting prior work.
- Every architecture/business claim is evidence-backed or explicitly `INFERRED`/`UNKNOWN`; runtime verification is not implied by static inspection.
- The required diagrams, risk register, user journeys, unknowns, and QA handover are present and internally consistent.
- The target repository and its services remain unchanged.
