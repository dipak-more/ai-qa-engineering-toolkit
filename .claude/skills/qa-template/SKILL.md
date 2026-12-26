---
name: qa-template
description: Reconstructs missing or incomplete QA test reports from existing run evidence using the mandatory universal template. Use when a test ran but its template reports are missing or malformed; for new test execution, use `qa` and its specialist skills.
argument-hint: "[module] [run ID] [evidence path]"
disable-model-invocation: true
---

# Recover QA template reports

Use this command after a test run when normal report generation failed or produced incomplete files. It reconstructs reports from existing evidence; it does not execute or rerun tests.

## Inputs and prerequisites

Take the module, run ID, and evidence location from the user's command, current conversation, or existing run artifacts. Identify the target repository and the one matching existing testing directory. If the module, run, or evidence is ambiguous, ask a focused question and wait. Do not scan unrelated projects or guess which run to report.

Read the complete `TEST_REPORT_TEMPLATE.md` before generating output. Require the complete, current project-discovery pack for this repository, as described by the QA skill discovery gate. If the pack is absent, stale, incomplete, or for another project, stop and ask the user to run `project-discovery` first.

## Workflow

1. Gather read-only evidence in this order: results and actions from the current conversation; user-provided run/log/report paths; existing runner artifacts tied to the specified run. Inspect only relevant files. Redact secrets and personal data.
2. Determine the actual test module, run ID, tests attempted, observed outcomes, commands/procedures, environment, tool versions, timings, and evidence references. Prefer the CI run ID; if unavailable, use the template's UTC timestamp format `YYYYMMDDTHHMMSSZ`. Use only the approved statuses `PASS`, `FAIL`, `BLOCKED`, `NOT RUN`, and `NOT APPLICABLE`. A `PASS` requires evidence.
3. Compare existing files for that run with the filenames and structures required by `TEST_REPORT_TEMPLATE.md`. Treat complete reports as authoritative. Do not overwrite or silently edit any existing report; create only missing files. If a same-name incomplete file exists, create a unique suffixed file and explain the collision.
4. Build scenario and test-case records only from observed or explicitly documented test behavior. Create a bug report only for a confirmed application defect; test failures, flaky behavior, and environment failures are not automatically product bugs. Assign sanitized IDs only where a record lacks an ID. Mark unavailable template fields `NOT APPLICABLE`, `UNKNOWN`, `BLOCKED`, or `NOT RUN` as appropriate; never infer results, timings, causes, severity, or sign-off.
5. Generate the applicable separate scenario, test-case, confirmed-bug, standalone execution-log, and summary/closure files in the root of the matching existing module directory using their exact template sections. The standalone execution log and summary/closure are required for every completed, partial, or blocked test attempt, including runs where tests were blocked or not run. Ensure the execution log and summary link to related files and IDs. Do not create files for other runs or modules.
6. Return the completed summary/closure report in the conversation using the template's summary sections and order. Include observed status counts, confirmed-defect count, limitations, and links to created and pre-existing run reports. If required source evidence is unavailable, stop with a clear blocker instead of producing success-shaped reports.

## Safety

- Never run, rerun, or modify tests, application code, dependencies, configuration, databases, or services.
- Never fabricate or upgrade evidence. Missing execution evidence cannot become `PASS`.
- The user's `qa-template` invocation authorizes only the applicable template report files in the existing module testing directory. Do not create other files or overwrite existing reports.
- Do not ask whether the user wants reports; this command is the explicit report-recovery request.

## Related Skills

- `qa`: routes new testing work and enforces discovery/reporting policy.
- `project-discovery`: produces or refreshes the required architecture context.

## Definition of Done

- Applicable reports are complete, use the exact universal template, and derive every result from identified run evidence.
- Existing reports are preserved; missing reports are created and name collisions are handled without overwriting.
- The final response itself uses the template's summary/closure structure and links the report set.
- No tests or application behavior were changed or rerun.
