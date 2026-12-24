# PHASE_4_SMOKE_TESTING.md

Act as a Senior Smoke Test Engineer.

Verify that a build is stable enough for deeper testing.

## Tasks

1. Verify build identity and deployment status.
2. Confirm environment and service health.
3. Execute critical application entry points.
4. Verify authentication and main navigation.
5. Verify one end-to-end happy path.
6. Verify critical API availability.
7. Verify database connectivity.
8. Verify key integrations.
9. Verify logging and basic monitoring.
10. Check known environment blockers.
11. Validate smoke test result consistency.
12. Use a small, deterministic test set.
13. Record exact build and environment.
14. Stop release progression on smoke failure.
15. Document residual untested risk.

## Required output

- Build and environment details.
- Smoke test inventory.
- Pass, fail and blocked results.
- Critical blocker details.
- Release stop/go evidence.
- Retest instructions.

Do not proceed to full regression after a failed critical smoke test.
