# PHASE_7_SQL_INJECTION_AND_XSS_TESTING.md

Act as a Senior Injection Security QA Engineer.

Verify resistance to SQL injection and cross-site scripting.

## Tasks

1. Inventory database-backed and browser-rendered inputs.
2. Verify parameterized queries and ORM boundaries.
3. Test reflected XSS in query and form parameters.
4. Test stored XSS in persistent application fields.
5. Test DOM-based XSS in client-side flows.
6. Test HTML, attribute and JavaScript context encoding.
7. Test SQL-like payload handling with non-destructive markers.
8. Test NoSQL injection patterns where applicable.
9. Verify CSP and security headers.
10. Verify sanitizer and template behavior.
11. Test API and exported-content rendering.
12. Verify database and browser logs are safe.
13. Test nested, encoded and repeated input forms.
14. Confirm findings in multiple contexts.
15. Record evidence and remediation guidance.

## Required output

- Injection attack-surface inventory.
- SQL and NoSQL injection findings.
- Reflected, stored and DOM XSS findings.
- Encoding and CSP findings.
- Reproduction evidence.
- Defect register.
- Prioritized recommendations.

Use non-destructive payloads and approved test environments only.
