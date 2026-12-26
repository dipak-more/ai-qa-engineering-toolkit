# PHASE_0_PROJECT_DISCOVERY_AND_ARCHITECTURE

## Objective

Build a defensible, end-to-end understanding of one software project before any QA planning or test execution. This phase is static and read-only by default. It uses repository evidence to describe business purpose, users, frontend, backend, persistence, APIs, integrations, authentication, deployment, workflows, risks, and unknowns without fabricating requirements or implementation.

## Entry criteria and authorization

- Confirm the target project root. Do not assume the toolkit repository is the application under test.
- Confirm an exact, approved output directory outside the target repository. Canonicalize the path and ensure it is not nested in the target, including through a symlink/junction. If no directory was supplied, ask and wait. The approved path authorizes only the 12 filenames below.
- Do not overwrite. If any named output already exists, stop and ask whether to use a new run-specific child directory. Do not merge or replace an existing discovery pack.
- Do not install packages, alter source/configuration, generate files in the target repository, run tests, execute migrations, start application services, query production data, contact external systems, or incur cost. Runtime validation requires separate explicit approval for the exact action and safe environment.
- Never expose secrets, credentials, tokens, private data, or environment-file values. Record that a secret/configuration exists without copying its value.

## Evidence and confidence rules

Use source code, tests, schemas/migrations, configuration, deployment files, and documentation together. Read the relevant repository tree comprehensively; exclude `.git`, dependency/vendor trees, generated/build/cache files, and binaries from code inspection, and disclose material exclusions and their reason. Do not mistake a package-manifest entry for an actively used dependency: corroborate it in imports, routes, configuration, tests, or runtime evidence.

Every material claim must carry an evidence label and a confidence rating, using a form such as `[STATIC VERIFIED; confidence=HIGH]` plus a nearby source citation:

- `STATIC VERIFIED`: directly supported by inspected source/config/schema/test/documentation. Cite repository-relative path and line number, symbol, or document heading. Use `HIGH` confidence only when the cited evidence explicitly supports the claim.
- `RUNTIME VERIFIED`: directly observed in a user-approved, identified environment; cite command/action, timestamp, environment, and sanitized evidence. Static inspection never qualifies.
- `INFERRED`: a reasoned relationship supported by cited evidence but not directly declared. State the inference and confidence (`HIGH`, `MEDIUM`, or `LOW`).
- `UNKNOWN`: not established from available evidence. State what is missing and the precise question/evidence needed; use `confidence=NONE` rather than inventing certainty.

Confidence is separate from verification status. Use `HIGH` only for explicit direct evidence, `MEDIUM` for corroborated but indirect evidence, and `LOW` for weak/partial evidence; weak claims should normally remain `INFERRED` or `UNKNOWN`. Never label a hypothesis as a business requirement. Cite relevant source locations, not only filenames, and do not fabricate line numbers. For diagrams, label nodes/edges with verification status and provide a nearby legend/table mapping them to evidence and confidence.

## Investigation workflow

### 1. Establish project identity and source snapshot

Record the project/repository name, canonical target root for internal use, detected repository/workspace boundaries, discovery date/time and timezone, scope, and source snapshot. When Git is available, record branch, commit, and clean/dirty state without exposing secret values. If relevant source/configuration files are dirty, record their repository-relative paths and SHA-256 digests (never their contents) so later QA runs can detect changes since discovery. Otherwise record snapshot limitations and identify representative analyzed files. Keep citations project-relative so the pack is portable. Use `UNKNOWN` if identity or snapshot cannot be established.

### 2. Inventory the repository

Inspect the complete relevant structure, including nested applications/services and relevant hidden configuration. Enumerate source, entry points, route definitions, components, services, data access, schemas, migrations, tests, API specs, docs/ADRs, deployment/IaC, and CI. Report excluded generated, vendor, dependency, binary, secret, or oversized content. For a large monorepo, partition by application/service and report every partition inspected and any incomplete scope; never imply exhaustive coverage when it was not achieved.

Build an evidence-based technology inventory. Distinguish:

1. declared dependency/tool;
2. actively referenced/initialized in code or config;
3. verified in a runtime (only with approved evidence);
4. unused, test-only, optional, or unknown.

### 3. Reconstruct the product and business domain

Use product docs, route/UI text, domain types, validation, permissions, workflows, tests, and APIs to establish purpose and objectives. Record target users and stakeholders only when evidenced. Map roles/permissions, business modules, rules, validations, critical journeys, revenue/business-critical functions when applicable, edge cases, and external business dependencies. For each unclear objective, role, rule, or dependency, write `UNKNOWN` and a focused clarification request rather than guessing.

### 4. Map frontend architecture

Identify the active framework/runtime, application entry points, pages/routes/layouts, reusable components, state management, form/validation approach, API clients, auth/session flow, navigation, error/loading/empty-state handling, and relevant dependencies. Trace representative routes/components to APIs and domain features. Create a component/dependency map; distinguish imported but unused packages from active dependencies.

### 5. Map backend architecture and APIs

Identify each service/runtime and entry point; route/endpoint definitions and HTTP methods; controllers/handlers, middleware, services/domain logic, validation, authn/authz, data-access boundaries, background jobs/queues, logging/error mapping, and external integrations. Trace caller → route → middleware → business logic → persistence/services → response. Identify API contracts from OpenAPI, schemas, types, route code, and tests; note discrepancies as risks, not assumed contracts.

### 6. Map database and data lifecycle

Identify database technologies only from actual configuration/code; map tables/collections and schemas, primary/foreign keys, relationships, constraints, indexes, migrations, procedures/triggers, row-level security/permissions when present, and creation/update/deletion/retention flows. Use `NOT APPLICABLE` only when evidence establishes the feature does not exist; otherwise use `UNKNOWN`. Generate the ER diagram from observed schema/relations. Never connect to, query, migrate, or mutate a database during this phase.

### 7. Trace critical workflows and failure behavior

For every critical journey, trace:

`User action → Frontend route/component → API client/request → endpoint → middleware/auth → business logic → database → external service(s) → response/error mapping → UI state`

For each step cite evidence and record the normal path plus validation, authentication, authorization, database, and external-service failures. Document retry, timeout, rollback/compensation, idempotency, and recovery only if implementation shows them; otherwise mark `UNKNOWN`. Identify data consistency risks, duplicate side effects, partial completion, stale state, and unhandled errors as evidence-backed risks or hypotheses with confidence.

### 8. Security, integrations, deployment, and test evidence

Identify auth/session/token mechanisms and authorization checks without disclosing secrets. Map internal/external API integrations, callers/callees, data exchanged at a high level, auth approach, error/retry behavior, and ownership unknowns. Inspect deployment/CI/container/IaC configuration for environments, hosting, network boundaries, scaling, secrets handling (names/locations only), health checks, rollout and rollback; do not infer production topology from a development file.

Inventory tests and test configuration by layer, requirement/workflow, and component. Report observed test gaps and flaky/disabled/skipped checks from evidence. Do not claim test coverage percentages unless an existing report directly supports them; do not run tests as part of discovery.

### 9. Prioritize the technical risk register

Explicitly assess business-critical workflows, single points of failure, missing/weak validations, security-sensitive flows, data integrity, integration dependencies, performance-bottleneck candidates, insufficient test evidence, and regression impact. A lack of evidence is `UNKNOWN`, not proof that a risk/control is absent. Static performance concerns are candidates/inferences, not measured bottlenecks.

For each risk, describe evidence, affected user/business outcome, likelihood, technical exposure, existing controls, and a test/mitigation recommendation. Score each dimension from 1 (low) to 5 (very high) and compute `Impact × Likelihood × Technical Exposure` (range 1–125): `75–125 CRITICAL`, `40–74 HIGH`, `15–39 MEDIUM`, `1–14 LOW`. Scores are qualitative prioritization, not measured probabilities; explain judgment and confidence. Separate verified defects from risks/hypotheses.

### 10. Produce and verify the discovery pack

Create exactly these 12 Markdown files in the approved external output directory. Keep documents concise but complete, link the pack internally with relative links, and put evidence citations close to each claim.

1. `PROJECT_OVERVIEW.md` — executive product/purpose summary; repository identity and source snapshot; scope and exclusions; verified stack and confidence; discovered application/service entry points; critical capabilities; pack index linking the other 11 artifacts; discovery status, limitations, and handover. Include hashes of relevant dirty source/configuration files when applicable.
2. `BUSINESS_DOMAIN_ANALYSIS.md` — business objectives and evidence; stakeholders/users; role/permission matrix; business modules and rules; critical/business-critical workflows; validations and edge cases; external business dependencies; unknowns and questions.
3. `SYSTEM_ARCHITECTURE.md` — system boundaries, applications/services, users, data stores and external systems; ownership/protocols when known; high-level Mermaid system architecture diagram.
4. `FRONTEND_ARCHITECTURE.md` — framework and entry points; routes/layouts/components; state/forms/API/auth/error handling; active dependencies; component and dependency map as Mermaid.
5. `BACKEND_ARCHITECTURE.md` — services/runtimes/entry points; routes/controllers/middleware/domain services; data access, jobs/queues, integrations, logging/errors; backend service dependency map as Mermaid.
6. `DATABASE_ARCHITECTURE.md` — database evidence; schemas/entities/columns where relevant; keys, relations, constraints, indexes, migrations, procedures/triggers, RLS/permissions, lifecycle; Mermaid ER diagram.
7. `API_INTEGRATION_MAP.md` — first-party endpoints/contracts/auth/error behavior; external integrations, callers/callees, data purpose, protocols and failure/retry evidence; Mermaid API integration architecture.
8. `DATA_FLOW_DIAGRAMS.md` — end-to-end data flow Mermaid diagram; authentication/authorization flow Mermaid diagram; data trust boundaries, transformations, persistence, errors, and consistency risks.
9. `USER_JOURNEY_MAP.md` — critical user/role journeys, preconditions, normal and failure paths, system response/UI outcome, evidence and testability; Mermaid workflow diagram(s) and Mermaid sequence diagram(s) for each critical journey where evidence permits.
10. `DEPLOYMENT_ARCHITECTURE.md` — observed environments, CI/CD, hosting, containers/orchestration, network/storage/secret-reference boundaries, health/rollout/rollback; Mermaid deployment diagram when evidence exists. If not discoverable, explicitly state `UNKNOWN` and do not draw an invented topology.
11. `TECHNICAL_RISK_REGISTER.md` — ranked risk table with ID, description, evidence, impact, likelihood, technical exposure, score/band, confidence, affected functionality, controls, recommendation, and targeted QA phases.
12. `UNKNOWN_AND_ASSUMPTIONS.md` — unknowns and clarification questions; assumptions stated as assumptions with source/reason, confidence and validation needed; unresolved evidence gaps, scope limits, and items not assessed. Do not bury unknowns only in prose elsewhere.

`PROJECT_OVERVIEW.md` is the pack manifest. Include all 12 exact filenames, their relative links, project identity, discovery timestamp, source snapshot/commit (or `UNKNOWN`), relevant dirty-file hashes when applicable, and a clear freshness note. Downstream QA skills use this manifest to check that the pack belongs to the same project and whether architecture-relevant sources changed after discovery. If snapshot verification is incomplete, require user confirmation or rediscovery before later testing.

### 11. Required Mermaid diagram inventory

Place editable fenced `mermaid` diagrams in the artifacts above. Include all diagram kinds supported by evidence:

| Required view | Output artifact |
|---|---|
| High-level system architecture | `SYSTEM_ARCHITECTURE.md` |
| Frontend component/dependency map | `FRONTEND_ARCHITECTURE.md` |
| Backend service dependency map | `BACKEND_ARCHITECTURE.md` |
| Database ER diagram | `DATABASE_ARCHITECTURE.md` |
| End-to-end data flow | `DATA_FLOW_DIAGRAMS.md` |
| Authentication/authorization flow | `DATA_FLOW_DIAGRAMS.md` |
| Critical business workflow | `USER_JOURNEY_MAP.md` |
| API integration architecture | `API_INTEGRATION_MAP.md` |
| Deployment architecture (only when evidenced) | `DEPLOYMENT_ARCHITECTURE.md` |
| Sequence diagram(s) for critical user journeys | `USER_JOURNEY_MAP.md` |

Every diagram has a legend. Mark nodes/edges `STATIC VERIFIED`, `RUNTIME VERIFIED`, `INFERRED`, or `UNKNOWN`; use explicit labels and visually distinguish inferred/unknown relations (for example, dashed edges plus labels). Do not connect unknown nodes as established facts. If evidence does not support a required view, include a short `UNKNOWN — diagram not safely derivable` explanation instead of inventing it; deployment is omitted only when no evidence is available and the limitation is stated. Mermaid must remain editable and parseable; do not substitute screenshots.

### 12. Final consistency and handover

Check all 12 files and relative links, diagram inventory, references, snapshot metadata consistency, and secret redaction. Check each critical workflow is represented across the business, frontend/backend, API, data, journey, and risk documents. Explicitly separate static evidence from runtime evidence. Do not claim the pack is complete if material repository scope was not inspected; list the gap and mark completion partial.

The handover states what the product does (or what is unknown), how its layers fit together, the highest-ranked risks, critical journeys, recommended QA order based on risk, necessary environments/access that are not yet verified, discovery limitations, and which documents/test modules must be revisited after relevant architecture changes.

## Quality bar

- No invented product purpose, requirements, roles, implementation, runtime result, deployment, or data relationship.
- No secrets, private values, or unauthorized external/runtime interaction.
- No target-project writes; exactly 12 artifacts only in the approved external path.
- Claims have path/line or stable-symbol evidence and confidence; unresolved facts are explicit.
- Mermaid views reflect inspected code/config/schema. An elegant but unsupported diagram is a failure.
- Risks distinguish confirmed defects from possible failure modes and testing gaps.
