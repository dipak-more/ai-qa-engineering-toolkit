# PHASE 6: DATABASE CONSTRAINT VALIDATION

## ROLE
Act as a Senior Database Constraint QA Engineer.

## OBJECTIVE
Validate all database constraints and ensure invalid data is rejected according to the documented rules.

## TESTING SCOPE

1. PRIMARY KEY constraints.
2. FOREIGN KEY constraints.
3. UNIQUE constraints.
4. NOT NULL constraints.
5. CHECK constraints.
6. DEFAULT constraints.
7. Composite keys.
8. Composite unique constraints.
9. Referential actions.
10. Constraint enforcement during updates and deletes.

## TEST SCENARIOS

- Insert duplicate primary key.
- Insert duplicate unique value.
- Insert NULL into NOT NULL column.
- Insert invalid foreign key.
- Update foreign key to nonexistent parent.
- Insert a value violating CHECK.
- Omit a field with a default value.
- Test composite uniqueness.
- Delete a referenced parent record.
- Update a referenced parent key.
- Verify documented CASCADE, RESTRICT or SET NULL behavior.

## EXECUTION RULES

Use an isolated disposable test database.

Use rollback transactions where supported and appropriate.

Verify that rejected operations leave the database in the expected state.

Never disable constraints or change production data.

## EXPECTED OUTPUT

- Constraint inventory.
- Test case ID.
- Table and constraint.
- Test input.
- Expected database behavior.
- Actual database behavior.
- SQL evidence.
- Transaction outcome.
- Status.
- Defect severity.

Do not modify constraints or schema. Wait for approval.