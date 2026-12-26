---
name: qa-toolchain-setup
description: Discovers and prepares the project-specific tools and prerequisites needed across applicable QA testing methods, with approval before installation.
argument-hint: "[project path] [all or module names] [inventory or install]"
disable-model-invocation: true
---

# Prepare the QA testing toolchain

Audit every in-scope QA guide, identify its named and implied tools, services, and prerequisites, then map them to the actual project and produce a verified installation plan. Install only the explicitly approved items.

## Inputs

Take inputs from what the user typed after this command or from the conversation:

- **Project path:** target repository or workspace; default to the current workspace root only when unambiguous. Ask and stop if the project is unclear.
- **Scope:** module names or `all`; default to all applicable testing modules discovered in the project.
- **Mode:** `inventory` or `install`; default to `inventory`. Even in `install` mode, present the exact plan and obtain confirmation before changing anything.

## Guide-discovered candidate catalog

These are candidates found in this toolkit's current QA guides, not blanket requirements. Verify against the target project's actual stack, existing tools, and selected tests before recommending installation.

| QA area | Tools or methods named in the guides | Applicability notes | Guide evidence in this toolkit |
|---|---|---|---|
| UI / accessibility / visual | Playwright; Cypress or Selenium when already suitable; axe-core; Lighthouse; Chrome DevTools | Prefer the existing UI framework. Accessibility also requires manual keyboard/focus checks; visual comparison needs approved baselines. | `UI_TESTING/UI automation with Playwright.md`; `UI_TESTING/Accessibility testing.md`; `UI_TESTING/Visual regression testing.md`; `PERFORMANCE_TESTING/PHASE_11_FRONTEND_PERFORMANCE_TESTING.md` |
| Functional | Manual and exploratory testing, decision tables, boundary checks, workflow/state-transition tests | The guides do not require a specific downloadable framework. Use the existing product/test tooling where useful. | `FUNCTIONAL_TESTING/Master prompt.md`; `FUNCTIONAL_TESTING/Application and requirement discovery.md`; `FUNCTIONAL_TESTING/step_9_Workflow_and_state_transition_testing.md` |
| API | Postman collections; Newman; Python `requests` or `httpx`; `pytest`; Playwright `APIRequestContext`; JSON Schema validation | Select one appropriate automation path based on the actual language and existing test stack; do not install all alternatives. | `API_TESTING/Phase_14_API_automation_testing.md`; `API_TESTING/Master_instructions.md`; `AUTOMATION_TESTING/PHASE_5_API_AUTOMATION_TESTING.md` |
| Database | Existing database test framework, SQL validation, test database, migration and seed-data infrastructure | The guides do not prescribe a database vendor/client. Identify the actual engine and safe test database first. | `DATABASE_TESTING/PHASE_1_DATABASE_DISCOVERY.md` |
| AI / RAG evaluation | Promptfoo; DeepEval; Ragas; LangSmith; Langfuse; `pytest`; provider evaluation tooling | Optional alternatives, not universal requirements. Verify framework/model compatibility, data privacy, provider access, and cost before proposing. | `AUTOMATION_TESTING/PHASE_8_AI_TEST_AUTOMATION.md`; `API_TESTING/Phase_17_RAG_API_testing.md` |
| Automation / regression | Playwright, Cypress, Selenium; API/AI tools above where applicable; existing CI/reporting integration | Reuse the current runner and CI platform. Do not add a second framework without a documented reason. | `AUTOMATION_TESTING/PHASE_1_AUTOMATION_FRAMEWORK_DISCOVERY.md`; `AUTOMATION_TESTING/PHASE_3_AUTOMATION_FRAMEWORK_SETUP.md`; `AUTOMATION_TESTING/PHASE_10_CI_CD_TEST_INTEGRATION.md` |
| Performance | k6 or JMeter; Lighthouse or Chrome DevTools for frontend measurements | Choose based on protocol, workload, stack, and test environment. Load/stress execution needs explicit target, limits, window, and authorization. | `API_TESTING/Phase_13_Performance_and_load_testing.md`; `PERFORMANCE_TESTING/PHASE_11_FRONTEND_PERFORMANCE_TESTING.md` |
| Security | OWASP API Security Top 10 and security test methods; infrastructure/container/Kubernetes checks | The current guides do not mandate a specific downloadable security scanner. Do not invent one as a required dependency; any scanner recommendation must be separately justified and approved. | `API_TESTING/Phase_9_API_security_testing.md`; `SECURITY_TESTING/PHASE_13_DEPENDENCY_AND_SUPPLY_CHAIN_SECURITY.md`; `SECURITY_TESTING/PHASE_14_INFRASTRUCTURE_SECURITY_TESTING.md` |

The guides also describe architecture-dependent services and access needs: application/API endpoints and downstream integrations (`API_TESTING/Phase_2_ API_discovery_and_dependency_mapping.md`, `API_TESTING/Phase_11_Integration_and_end_to_end_API_testing.md`); database engine and test database (`DATABASE_TESTING/PHASE_1_DATABASE_DISCOVERY.md`); authentication/identity provider (`API_TESTING/Phase_8_Authentication_and_authorization_testing.md`); file/object storage, OCR/document processing, embedding model/provider, and vector database (`RAG_TESTING/PHASE_1_RAG_APPLICATION_DISCOVERY.md`); LLM/model provider (`AI_TESTING/PHASE_1_AI_APPLICATION_DISCOVERY.md`); CI/CD platform (`AUTOMATION_TESTING/PHASE_10_CI_CD_TEST_INTEGRATION.md`); message queues where present (`PERFORMANCE_TESTING/PHASE_12_RESOURCE_AND_CAPACITY_TESTING.md`); and container/Kubernetes infrastructure (`SECURITY_TESTING/PHASE_14_INFRASTRUCTURE_SECURITY_TESTING.md`). Treat each as an existing service to discover and validate, not software to download automatically. Manual techniques, test data, credentials, permissions, staging environments, and human review are prerequisites but are not necessarily downloadable tools.

## Steps

1. Confirm the target project and inspect its project context, manifests, lockfiles, existing test configuration, and all applicable QA guide directories. Enumerate and read every Markdown guide in scope, including master instructions and phase guides; do not stop after listing filenames or inspect only a sample. Record the exact guide filename and section as evidence for each candidate. Report unreadable, missing, or ambiguous guides instead of guessing.
2. Inspect project manifests/configuration and read-only local tool availability. Identify the OS, architecture, language/runtime versions, package managers, existing test frameworks, browser/database/service configuration, and test environments only when discoverable. Do not print secret values. Mark unknown facts as `UNKNOWN`; never infer an installed service or successful configuration from documentation alone.
3. Build a method-by-method inventory using the candidate catalog as search leads, not as requirements. For every candidate, record its evidence, purpose, required/optional/alternative status, project applicability, current availability, and compatibility. Include non-downloadable services, access, data, permissions, and human steps. Keep service provisioning separate from client/CLI/package installation.
4. De-duplicate overlapping tools, select the smallest compatible toolset, and explain why selected alternatives were rejected. Do not install every named option, generic methods, tools for absent product features, or components the project already provides.
5. For each proposed download, verify an official/trusted source and identify the exact tool/package, compatible version, checksum/signature verification if available, install scope, exact command, dependencies, expected file changes, rollback approach, administrator requirement, network access, credentials, external service, and cost.
6. Present the evidence-backed inventory and installation plan before installing. Use this table:

   | QA module and guide evidence | Test method / capability | Tool or service / prerequisite | Required / optional / alternative | Project fit and reason | Detected status/version | Proposed version and trusted source | Install scope, exact command, expected changes | Credentials, external service, cost, or approval |
   |---|---|---|---|---|---|---|---|---|

   Also list non-downloadable prerequisites, existing services that need owner/environment approval, rejected alternatives, unresolved questions, and blocked/not-applicable items. Cite guide evidence and distinguish guide requirements from recommendations.
7. In `inventory` mode, stop after the report. In `install` mode, ask the user to approve the exact listed items, versions, commands, install scope, and project files to change. A general request to install everything is not approval for unspecified downloads, paid services, global/admin installation, secrets, or external-service setup.
8. After approval, install only the approved items using the project's existing package manager or a platform-appropriate local installation. Do not elevate privileges or change unrelated dependencies/configuration. If an install fails, retry at most once using a safe alternative; then stop and report the blocker.
9. Verify each approved installation with its version or documented health command, and report actual changed files. Do not run the test suite, migrations, security scans against external targets, load tests, or start paid/shared services as part of tool installation.
10. Report installed, already available, skipped, blocked, and not-applicable items separately. Include guide evidence, verification commands/results, remaining prerequisites, and the next action. Do not claim a tool or service is ready without verification evidence.

## Guardrails

- Start read-only and preserve all pre-existing worktree changes.
- Never run destructive commands or use broad cleanup/overwrite operations.
- Never install packages, download executables, change manifests/lockfiles, or alter system configuration before approval of the exact plan.
- Do not expose secrets, request private credentials in chat, use real customer data, incur paid API/cloud costs, or connect to shared/production services without explicit authorization.
- Do not create reports or other project files unless the user explicitly requests them.
- Stop and report when the project, compatible version, trusted source, or required authorization cannot be established.

Next: review the inventory, then approve the exact installation plan if you want the tools installed.
