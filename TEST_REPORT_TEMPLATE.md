# Universal QA Test Report

Use this template for reports from UI, functional, API, database, AI, RAG, automation, performance, security, and regression testing. Keep the common sections, complete the applicable domain sections, and mark irrelevant sections `NOT APPLICABLE`. Do not report results that were not observed.

## Generating separate report files

After an actual test execution, generate separate Markdown files in the root of the matching existing testing directory (for example, `UI_TESTING/` or `API_TESTING/`). Use only the corresponding sections and fields in this template:

1. One `TEST_SCENARIO_<SCENARIO_ID>_<RUN_ID>.md` file per scenario, containing report information and that scenario's test scenario template.
2. One `TEST_CASE_<TEST_CASE_ID>_<RUN_ID>.md` file per test case, containing report information and that test case's test case template.
3. One `BUG_REPORT_<BUG_ID>_<RUN_ID>.md` file per confirmed defect, containing report information and that defect's bug report detail. If no defects are confirmed, do not create a bug report file; report zero confirmed defects in the summary.
4. One `TEST_EXECUTION_SUMMARY_<RUN_ID>.md` file per run, containing report information, executive summary, scope and coverage, approach and environment, execution results, applicable domain-specific results, limitations, recommendations, and sign-off.

Prefer the CI run ID; otherwise use a UTC timestamp in `YYYYMMDDTHHMMSSZ` format. Sanitize IDs for filenames by replacing characters that are invalid in filenames with hyphens. If a filename already exists, append a unique numeric suffix rather than overwriting it. Keep the summary linked to each scenario, test case, and bug report by filename and related IDs.

Generate these files only after test execution, not for planning or discovery alone. Do not add report sections or fields outside this template.

## 1. Report information

| Field | Value |
|---|---|
| Report ID | `[ID]` |
| Product / service | `[Name]` |
| Test area(s) | `[UI / Functional / API / Database / AI / RAG / Automation / Performance / Security / Regression]` |
| Build / version / commit | `[Value]` |
| Environment | `[Local / QA / Staging / other authorized environment]` |
| Execution dates | `[Start - end, timezone]` |
| Report owner | `[Name or team]` |
| Requirements / change under test | `[Links or IDs]` |
| Test run / CI job | `[Link or identifier]` |

## 2. Executive summary

**Overall status:** `[PASS / FAIL / BLOCKED / NOT RUN]`

**Release recommendation:** `[GO / GO WITH RISKS / NO-GO / NOT ASSESSED]`

**Summary:** `[What was tested and the most important outcome.]`

| Status | Count |
|---|---:|
| PASS | `[0]` |
| FAIL | `[0]` |
| BLOCKED | `[0]` |
| NOT RUN | `[0]` |
| NOT APPLICABLE | `[0]` |
| **Total** | `[0]` |

**Exit criteria:** `[Met / Not met / Not defined; explain.]`

## 3. Scope and coverage

### In scope

- `[Features, requirements, components, endpoints, data flows, models, or risks]`

### Out of scope

- `[Explicit exclusions and reasons]`

### Coverage

| Requirement / risk ID | Description | Scenario / test IDs | Coverage status | Notes |
|---|---|---|---|---|
| `[ID]` | `[Description]` | `[IDs]` | `[Covered / Partial / Not covered]` | `[Notes]` |

## 4. Test approach and environment

| Item | Details |
|---|---|
| Test types and techniques | `[Types, levels, and methods used]` |
| Environment / configuration | `[URL or environment name; configuration, without secrets]` |
| Platform / browser / device | `[Applicable versions and viewport/device details]` |
| Tools and versions | `[Test runner, libraries, scanners, model or service versions]` |
| Test data | `[Synthetic / approved source; setup and cleanup approach]` |
| Commands / procedures | `[Exact commands or manual procedure references]` |
| Run identifier / duration | `[ID and elapsed time]` |
| Constraints | `[Unavailable dependencies, access, environment limitations]` |

Do not include credentials, tokens, private data, or other secrets in this report. Use authorized environments and approved test data only.

## 5. Test execution results

| Test ID | Type | Scenario / objective | Expected result | Actual result | Status | Defect ID | Evidence |
|---|---|---|---|---|---|---|---|
| `[ID]` | `[Type]` | `[Objective]` | `[Expected]` | `[Observed, or not executed]` | `[Status]` | `[ID / N/A]` | `[Link or reference]` |

### Detailed test record

Copy this section for each test that needs step-level detail.

#### `[Test ID] — [Test title]`

- **Objective:** `[What requirement or risk this verifies]`
- **Preconditions:** `[Required state, permissions, setup]`
- **Test data:** `[Synthetic or approved data; redact sensitive values]`
- **Steps and expected results:**

  | Step | Action | Expected result | Actual result |
  |---:|---|---|---|
  | 1 | `[Action]` | `[Expected]` | `[Observed]` |
  | 2 | `[Action]` | `[Expected]` | `[Observed]` |

- **Status:** `[PASS / FAIL / BLOCKED / NOT RUN / NOT APPLICABLE]`
- **Environment:** `[Environment and relevant versions]`
- **Evidence:** `[Screenshot, trace, log, query result, report, or other reference]`
- **Defect:** `[Linked defect ID or N/A]`
- **Notes:** `[Flakiness, test issue, limitation, or other context]`

## 6. Test scenario template

Use this when documenting a high-level behavior or risk to verify.

| Field | Value |
|---|---|
| Scenario ID | `[ID]` |
| Title | `[Behavior or risk]` |
| Feature / system area | `[Area]` |
| Requirement / user story | `[ID or link]` |
| Objective | `[Why this scenario matters]` |
| User / role / system actor | `[Actor]` |
| Risk / business impact | `[Impact if it fails]` |
| Priority | `[High / Medium / Low]` |
| Preconditions | `[Starting conditions]` |
| Test data | `[Synthetic or approved data]` |
| Expected outcome | `[Observable result]` |
| Related test cases | `[IDs]` |

## 7. Test case template

| Field | Value |
|---|---|
| Test case ID | `[ID]` |
| Related scenario ID | `[ID]` |
| Requirement / risk | `[ID or link]` |
| Title | `[Concise test objective]` |
| Type | `[Positive / Negative / Boundary / Integration / Accessibility / Security / other]` |
| Priority | `[High / Medium / Low]` |
| Preconditions | `[Starting conditions]` |
| Test data | `[Synthetic or approved data]` |
| Environment | `[Environment and relevant versions]` |

| Step | Action | Expected result |
|---:|---|---|
| 1 | `[Action]` | `[Observable expected result]` |
| 2 | `[Action]` | `[Observable expected result]` |

- **Actual result:** `[Observed result]`
- **Status:** `[PASS / FAIL / BLOCKED / NOT RUN / NOT APPLICABLE]`
- **Evidence:** `[Reference]`
- **Automation notes (if applicable):** `[Stable locator/assertion strategy, meaningful waits, isolation]`
- **Cleanup:** `[Required cleanup or N/A]`

## 8. Defects and bug reports

| Defect ID | Title | Severity | Priority | Status | Related test ID | Evidence |
|---|---|---|---|---|---|---|
| `[ID]` | `[Area] - [observed problem]` | `[Critical / High / Medium / Low]` | `[Urgent / High / Normal / Low]` | `[Open / In progress / Resolved / Deferred]` | `[ID]` | `[Reference]` |

### Bug report detail

#### `[Defect ID] — [Area] - [Concise observed problem]`

- **Environment / build:** `[Where and on which version it occurred]`
- **Related test / requirement:** `[IDs or links]`
- **Severity:** `[Critical / High / Medium / Low]`
- **Priority:** `[Urgent / High / Normal / Low]`
- **Reproducibility:** `[Always / Intermittent / Once; include observed frequency]`
- **Impact:** `[User, business, data, or operational impact]`
- **Preconditions:** `[Required state]`
- **Steps to reproduce:**
  1. `[Action]`
  2. `[Action]`
- **Expected result:** `[Correct behavior]`
- **Actual result:** `[Observed behavior]`
- **Evidence:** `[Screenshot, trace, sanitized logs, or other reference]`
- **Workaround:** `[Known workaround or None]`
- **Investigation:** `[Verified cause, or clearly label as a hypothesis]`

## 9. Domain-specific results

Complete the applicable subsection(s); mark others `NOT APPLICABLE`.

### UI and frontend

- Pages / components and user journeys covered: `[Details]`
- Browsers, devices, viewports, responsive states: `[Details]`
- Accessibility and keyboard checks: `[Checks and findings]`
- Visual checks / baselines: `[Method and findings]`
- Console or client-side errors: `[Findings or none observed]`

### Functional

- Business rules / workflows / state transitions covered: `[Details]`
- Boundary and negative behavior: `[Details]`
- Requirement-to-test coverage gaps: `[Details]`

### API

- Services / endpoints / methods covered: `[Details]`
- Contract, schema, status, headers, and error behavior: `[Findings]`
- Authentication / authorization coverage: `[Findings]`
- Integration and retry/idempotency behavior, if applicable: `[Findings]`

### Database and data integrity

- Schemas / tables / queries / migrations covered: `[Details]`
- CRUD, constraints, relationships, and transaction behavior: `[Findings]`
- Data integrity, rollback, backup, or recovery checks: `[Findings]`
- Data cleanup / retention considerations: `[Details]`

### AI and LLM

- Model / version, prompts, dataset, and evaluation method: `[Details; do not expose private prompts or sensitive data]`
- Quality measures and thresholds: `[Metric, measured value, threshold]`
- Groundedness, hallucination, consistency, safety, and refusal findings: `[Findings]`
- Latency / token use / cost, when measured and authorized: `[Findings]`

### RAG

- Corpus / ingestion / parsing / chunking / embedding configuration: `[Details]`
- Retrieval and ranking measures: `[Metric, measured value, threshold]`
- Groundedness, citations, freshness, and access-control findings: `[Findings]`

### Test automation

- Framework / runner / browser / configuration: `[Details]`
- Automated tests, isolation, parallelism, and reliability: `[Findings]`
- Flaky or skipped tests and diagnostic evidence: `[IDs and details]`
- CI job / artifacts / reports: `[References]`

### Performance

- Workload model, concurrency, duration, and test environment: `[Details]`
- Thresholds and measured values: `[Throughput, latency percentiles, errors, resources]`
- Bottlenecks and capacity limits: `[Evidence-backed findings]`

### Security

- Authorized scope and environment: `[Details]`
- Areas / controls assessed and methods: `[Details]`
- Findings by severity and remediation status: `[Summary and defect IDs]`
- Limitations: `[Uncovered areas; do not include secrets or unnecessary exploit details]`

### Regression

- Baseline / previous build: `[Reference]`
- Changed areas and impact assessment: `[Details]`
- Smoke, targeted, and full regression coverage: `[IDs and results]`
- Known behavior changes and residual risk: `[Details]`

## 10. Risks, limitations, and untested areas

- `[Risk, limitation, or untested area]`
- `[Why it was not tested and potential impact]`

## 11. Recommendations and next steps

| Action | Owner | Priority | Due date / target | Related defect or risk |
|---|---|---|---|---|
| `[Action]` | `[Owner]` | `[Priority]` | `[Date / target]` | `[ID or N/A]` |

## 12. Sign-off

| Role | Name | Decision | Date | Notes |
|---|---|---|---|---|
| QA | `[Name]` | `[Approved / Not approved / Pending]` | `[Date]` | `[Notes]` |
| Engineering / product | `[Name]` | `[Approved / Not approved / Pending]` | `[Date]` | `[Notes]` |

## Reporting rules

- Use only these test statuses: `PASS`, `FAIL`, `BLOCKED`, `NOT RUN`, and `NOT APPLICABLE`.
- Mark a test `PASS` only when execution evidence supports the expected result.
- Separate product defects from test defects, flaky behavior, environment problems, and hypotheses.
- State commands and exit codes for automated runs; identify manual checks as manual.
- Redact secrets and personal data from every report and evidence reference.
- Do not imply full coverage when tests were skipped, blocked, or out of scope.
