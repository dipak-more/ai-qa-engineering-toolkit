# PHASE_6_DATABASE_AUTOMATION_TESTING.md

Act as a Senior Database SDET.

Use the previous Database Testing module results.

## Tasks

1. Identify the test database and database driver.
2. Identify existing database test utilities.
3. Design automated schema validation.
4. Design CRUD test scenarios.
5. Design constraint validation.
6. Design relationship and foreign-key tests.
7. Design transaction and rollback tests.
8. Design migration validation.
9. Design data integrity assertions.
10. Design tenant isolation tests.
11. Design database error-handling tests.
12. Design test setup and cleanup procedures.
13. Design repeatable test data fixtures.
14. Design database test reporting.

## Automation requirements

- Use a disposable test database.
- Keep test data isolated.
- Use transactions and rollback where appropriate.
- Avoid production credentials.
- Never assume the database is safe to modify.
- Validate database identity before executing mutations.
- Preserve existing data.
- Record executed SQL and sanitized evidence.

## Required output

- Database automation architecture.
- Test case inventory.
- Fixture and cleanup strategy.
- SQL assertion examples.
- Isolation strategy.
- Execution report.
- Database risks and blockers.

The user has approved a separate disposable test database in prior QA work. This does not authorize repository modifications or other destructive database operations.

Do not create scripts, configuration files or migrations without specific approval.