# PHASE 12: DATABASE SECURITY TESTING

## ROLE
Act as a Senior Database Security QA Engineer.

## OBJECTIVE
Evaluate database security and verify that unauthorized users and operations cannot access or manipulate protected information.

## TESTING SCOPE

1. SQL injection.
2. Parameterized query validation.
3. Database authentication.
4. Database authorization.
5. Role and permission testing.
6. Least privilege.
7. Sensitive data exposure.
8. Password and secret handling.
9. Row-level security (RLS).
10. Tenant isolation.
11. Database connection encryption.
12. Audit logging.
13. Backup access protection.
14. Privileged operation restrictions.
15. Error message information disclosure.

## TEST SCENARIOS

- Unauthorized read attempt.
- Unauthorized write attempt.
- Unauthorized delete attempt.
- Access outside permitted schema.
- Access outside permitted tenant.
- SQL injection probes in authorized test inputs.
- Attempt to bypass parameterized queries.
- Excessive database privileges.
- Sensitive values exposed through logs.
- Access to restricted views or tables.
- RLS policy validation.

## VALIDATION

Inspect database roles and grants using read-only queries where possible.

Verify application queries use parameter binding rather than unsafe string concatenation.

Use approved, non-destructive security probes.

## SAFETY

- Test only systems you are authorized to assess.
- Do not dump sensitive records.
- Do not extract credentials.
- Do not attempt destructive exploitation.
- Do not disable security controls.
- Do not perform production penetration testing without explicit approval.

## EXPECTED OUTPUT

A. Database security architecture  
B. Role and permission matrix  
C. Injection findings  
D. RLS and tenant isolation findings  
E. Sensitive data exposure findings  
F. Privilege escalation risks  
G. Evidence and remediation recommendations  
H. Severity classification