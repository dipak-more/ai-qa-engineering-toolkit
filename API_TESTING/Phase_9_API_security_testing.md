# PROMPT 09 – OWASP API SECURITY TESTING

Act as a Senior API Security Tester.

Perform an authorized security assessment of the approved test APIs, using the OWASP API Security Top 10 as a reference.

## Test areas

1. Broken Object Level Authorization (BOLA).
2. Broken Authentication.
3. Broken Object Property Level Authorization.
4. Unrestricted Resource Consumption.
5. Broken Function Level Authorization.
6. Unrestricted Access to Sensitive Business Flows.
7. Server-Side Request Forgery (SSRF).
8. Security Misconfiguration.
9. Improper Inventory Management.
10. Unsafe Consumption of APIs.

Also evaluate:

- SQL injection.
- Cross-site scripting where relevant.
- Input validation.
- Sensitive data exposure.
- Excessive error details.
- Insecure CORS configuration.
- Weak security headers.
- Insecure file handling.
- Rate limiting.
- Mass assignment.
- Improper logging of secrets.

## Testing approach

For every risk:

1. Identify the affected endpoint.
2. Explain the potential vulnerability.
3. Define a safe test scenario.
4. Identify required test accounts and permissions.
5. Obtain authorization before active testing.
6. Execute only approved, non-destructive checks.
7. Record evidence.
8. Explain potential business impact.
9. Recommend remediation.

Do not perform denial-of-service attacks, destructive exploitation, real data extraction, external SSRF callbacks, or unauthorized scanning.

## Required output

A. OWASP risk coverage matrix.

B. Vulnerability findings.

C. Evidence and reproduction steps.

D. Severity and impact.

E. Recommended remediation.

F. Unverified risks and coverage limitations.

Clearly distinguish a confirmed vulnerability from a potential risk.