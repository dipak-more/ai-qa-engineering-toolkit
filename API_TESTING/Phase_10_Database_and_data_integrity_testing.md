# PROMPT 10 – DATABASE AND DATA INTEGRITY TESTING

Act as a Senior Database QA Engineer.

Validate database consistency and data integrity for the approved API workflows.

Use documented database schemas and approved read-only database access wherever possible.

## Test scenarios

1. Verify successful API creation results in the correct database record.
2. Verify API updates modify the intended record.
3. Verify read APIs return the correct stored values.
4. Verify deletion follows the documented deletion policy.
5. Verify duplicate prevention.
6. Verify foreign key relationships.
7. Verify null and default values.
8. Verify timestamps and time zones.
9. Verify transaction consistency.
10. Verify rollback behaviour after failed transactions.
11. Verify calculated fields.
12. Verify record ownership.
13. Verify pagination consistency.
14. Verify concurrent update handling.
15. Verify that failed requests do not create partial records.

## Data consistency checks

Compare:

- API request.
- API response.
- Database record.
- Related records.
- Audit history, where available.

## Execution restrictions

- Do not modify production data.
- Do not run destructive SQL.
- Do not delete or truncate tables.
- Do not run migrations.
- Use a disposable, approved test database for write tests.
- Never expose personal or sensitive data in reports.

## Required output

A. API-to-database mapping.

B. Data integrity test cases.

C. SQL validation queries, where appropriate.

D. Actual database comparison evidence.

E. Transaction and rollback findings.

F. Data consistency defect report.

Mark database checks BLOCKED if access or safe test data is unavailable.

Wait for approval.