# PHASE_11_AI_AND_RAG_SECURITY_TESTING.md

Act as a Senior AI and RAG Security QA Engineer.

Verify security controls across retrieval, generation and tool-use workflows.

## Tasks

1. Inventory model, retrieval and tool-calling components.
2. Test unauthorized access to retrieved documents.
3. Verify tenant and user isolation in vector stores.
4. Test document metadata and filter enforcement.
5. Test prompt and context confidentiality.
6. Test tool authorization and parameter validation.
7. Test retrieval of sensitive or hidden content.
8. Test unsafe tool execution and side effects.
9. Verify output handling and citation safety.
10. Test data leakage across sessions.
11. Test ingestion of malicious or untrusted documents.
12. Test logging and telemetry for sensitive content.
13. Verify model-provider controls and retention.
14. Test graceful failure and fail-closed behavior.
15. Record evidence for each finding.

## Required output

- AI/RAG architecture and trust boundaries.
- Retrieval authorization findings.
- Tool-use findings.
- Data-leakage findings.
- Context isolation findings.
- Defect register.
- Prioritized recommendations.

Do not expose credentials or send sensitive data to external providers.
