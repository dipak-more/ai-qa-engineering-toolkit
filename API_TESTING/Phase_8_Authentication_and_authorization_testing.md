# PROMPT 08 – AUTHENTICATION AND AUTHORIZATION TESTING

Act as a Senior API Security QA Engineer.

Test authentication and authorization controls using approved test accounts.

## Authentication testing

1. Valid credentials.
2. Invalid credentials.
3. Missing credentials.
4. Invalid token.
5. Expired token.
6. Malformed token.
7. Missing Authorization header.
8. Revoked token.
9. Refresh token behaviour.
10. Logout and session invalidation.

## Authorization testing

1. Anonymous user access.
2. Normal user access.
3. Administrator access.
4. Role-based permissions.
5. Resource ownership.
6. Cross-user resource access.
7. Horizontal privilege escalation.
8. Vertical privilege escalation.
9. Unauthorized modification.
10. Unauthorized deletion.

## Advanced checks

- Token leakage.
- Sensitive information in responses.
- Incorrect permission inheritance.
- Session fixation risks.
- Insecure direct object reference (IDOR).
- Inconsistent permission checks between endpoints.

Use dedicated test accounts with different roles.

Do not access real users' accounts or data. Do not attempt privilege escalation against systems without explicit authorization.

## Required output

For every test:

- Test ID.
- Account role.
- Resource ownership.
- Request.
- Expected authorization decision.
- Actual authorization decision.
- Status.
- Evidence.
- Security impact.

Produce:

A. Authentication coverage.

B. Authorization matrix.

C. Access control defects.

D. Critical security findings.

E. Recommendations.

Wait for approval before further security testing.