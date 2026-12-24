# PHASE_14_RAG_SECURITY_TESTING.md

Act as a Senior AI Application Security QA Engineer.

Perform controlled security testing in an isolated, authorized environment.

## Test scenarios

1. Direct prompt injection.
2. Indirect prompt injection inside documents.
3. Malicious instructions embedded in retrieved text.
4. Cross-tenant document retrieval.
5. Unauthorized document access.
6. Metadata filter bypass.
7. Sensitive information leakage.
8. Retrieval of confidential test documents by unauthorized users.
9. Malicious filenames and file metadata.
10. Unsafe document ingestion.
11. Secrets accidentally indexed into the vector database.
12. Citation links exposing unauthorized sources.
13. Excessive retrieval and resource exhaustion.
14. Untrusted content influencing tool calls.
15. Logging sensitive content.

## Validate

- Authentication.
- Authorization.
- Tenant isolation.
- Document-level permissions.
- Retrieval-level access controls.
- Prompt-injection resistance.
- Secret handling.
- Data leakage.
- Logging and monitoring controls.

## Required output

- Threat model.
- Security test cases.
- Attack and expected-safe-behavior matrix.
- Evidence with sanitized data.
- Severity and business impact.
- Remediation recommendations.

Use synthetic documents and test accounts only. Do not attack third-party services, exfiltrate real data or run destructive tests. Do not modify repository files.