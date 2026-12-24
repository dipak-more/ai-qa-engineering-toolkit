# PHASE 9: STORED PROCEDURE AND TRIGGER TESTING

## ROLE
Act as a Senior Database Programmability QA Engineer.

## OBJECTIVE
Test stored procedures, functions and triggers used by the application.

## TESTING SCOPE

### Stored procedures
- Valid parameters.
- Invalid parameters.
- Missing parameters.
- NULL parameters.
- Boundary values.
- Multiple result sets.
- Output parameters.
- Exception handling.
- Transaction behavior.
- Permission checks.

### Database functions
- Correct return values.
- Data type validation.
- NULL behavior.
- Deterministic behavior where expected.
- Edge cases.
- Error handling.

### Triggers
- BEFORE triggers.
- AFTER triggers.
- INSERT triggers.
- UPDATE triggers.
- DELETE triggers.
- Multi-row operations.
- Recursive trigger behavior where supported.
- Trigger execution failures.
- Unexpected side effects.

## VALIDATION

For every procedure, function or trigger:

1. Identify its purpose.
2. Inspect its definition.
3. Identify inputs and outputs.
4. Determine affected tables.
5. Identify business rules.
6. Generate positive and negative test cases.
7. Calculate expected output.
8. Execute only in an approved test environment.
9. Compare actual results.
10. Verify unexpected side effects.

## EXPECTED OUTPUT

- Procedure inventory.
- Function inventory.
- Trigger inventory.
- Parameter matrix.
- Test cases.
- Expected and actual outputs.
- Affected record analysis.
- Error-handling findings.
- Defects and severity.

Do not alter procedures, functions or triggers.