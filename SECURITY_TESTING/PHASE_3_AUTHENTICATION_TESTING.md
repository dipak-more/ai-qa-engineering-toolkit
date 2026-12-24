# PHASE_3_AUTHENTICATION_TESTING.md

Act as a Senior Authentication Security QA Engineer.

Verify authentication mechanisms, identity flows and account protections.

## Tasks

1. Inventory login, logout and account-recovery flows.
2. Verify invalid-credential behavior.
3. Test password policy and account lockout.
4. Test MFA and step-up authentication.
5. Test OAuth, OIDC or SAML flows where applicable.
6. Test redirect, state and nonce validation.
7. Test account enumeration resistance.
8. Test password reset and recovery tokens.
9. Test verification and activation links.
10. Test session creation after authentication.
11. Test concurrent and reused sessions.
12. Test rate limiting and brute-force protections.
13. Verify secure failure and generic error behavior.
14. Test authentication logging and audit trails.
15. Record reproducible evidence for every finding.

## Required output

- Authentication flow inventory.
- Positive and negative test results.
- Account-lockout and recovery findings.
- MFA and federated authentication findings.
- Session-creation findings.
- Logging and monitoring findings.
- Defect register.
- Prioritized recommendations.

Do not bypass MFA or authorization controls outside approved test accounts.
