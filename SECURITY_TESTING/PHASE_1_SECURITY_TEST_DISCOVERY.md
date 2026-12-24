# PHASE_1_SECURITY_TEST_DISCOVERY.md

Act as a Senior Security QA Engineer.

Perform a complete READ-ONLY discovery of the application's security-relevant architecture and testing environment.

## Tasks

1. Identify application architecture and trust boundaries.
2. Inventory frontend, backend, database and external services.
3. Identify authentication and authorization mechanisms.
4. Identify API endpoints and exposed administrative interfaces.
5. Identify secrets, tokens and credential-handling practices.
6. Identify session management and cookie configuration.
7. Identify data classification and sensitive-data flows.
8. Identify file-upload, import and export capabilities.
9. Identify AI, RAG and tool-calling components.
10. Inventory dependencies and supply-chain inputs.
11. Identify infrastructure, cloud and deployment configuration.
12. Identify existing security tests and reports.
13. Identify logging, monitoring and audit controls.
14. Identify security requirements and compliance constraints.
15. Record unknowns and approval dependencies.

## Required output

- Security architecture overview.
- Trust-boundary map.
- Authentication and authorization inventory.
- Attack surface inventory.
- Sensitive-data inventory.
- Dependency and infrastructure inventory.
- Existing security controls and tests.
- Security gaps and unknowns.
- Recommended security test scope.

For every finding, provide file paths and line references where possible.

## Safety

- READ-ONLY inspection.
- Do not modify repository files or configurations.
- Do not execute destructive, intrusive or unapproved security tests.
- Do not reveal credentials or environment secrets.
- Preserve all tracked and untracked changes.
