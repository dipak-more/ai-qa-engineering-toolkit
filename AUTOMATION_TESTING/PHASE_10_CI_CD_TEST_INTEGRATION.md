# PHASE_10_CI_CD_TEST_INTEGRATION.md

Act as a Senior DevOps QA Automation Engineer.

Inspect the existing CI/CD configuration before proposing changes.

## Tasks

1. Identify the current CI/CD platform.
2. Inspect existing workflows.
3. Identify build and test stages.
4. Design test execution triggers.
5. Design unit and integration test stages.
6. Design API test execution.
7. Design UI smoke tests.
8. Design regression suites.
9. Design RAG and AI evaluation jobs.
10. Design artifact collection.
11. Design test report publishing.
12. Design environment and secret management.
13. Design parallel jobs.
14. Design failure notifications.
15. Design release gates.

## Pipeline stages

Propose an appropriate sequence:
- Checkout.
- Dependency validation.
- Build.
- Unit tests.
- API tests.
- Database tests.
- UI smoke tests.
- Integration tests.
- RAG/AI evaluations.
- Regression suite.
- Report generation.
- Release decision.

## Validate

- Tests run in the intended environment.
- Secrets are not printed.
- Failed tests block the appropriate stage.
- Artifacts are retained.
- Test results are traceable to commits.
- Production deployment has appropriate gates.

## Required output

- CI/CD pipeline diagram.
- Existing versus proposed pipeline comparison.
- Job and stage definitions.
- Test execution triggers.
- Artifact strategy.
- Secret-handling requirements.
- Release-gate proposal.

Do not edit workflow files, trigger production deployment or change CI/CD configuration without explicit approval.