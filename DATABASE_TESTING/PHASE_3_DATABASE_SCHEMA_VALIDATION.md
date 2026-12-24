# PHASE 3: DATABASE SCHEMA VALIDATION

## ROLE
Act as a Senior Database Schema QA Engineer.

## OBJECTIVE
Validate the database schema against approved requirements, migrations and ORM models.

## TESTING SCOPE

1. Schema and namespace validation.
2. Table existence.
3. Column existence.
4. Column names.
5. Data types.
6. Column lengths and precision.
7. NULL and NOT NULL definitions.
8. Default values.
9. Primary keys.
10. Foreign keys.
11. Unique constraints.
12. Check constraints.
13. Index definitions.
14. Sequences and identity columns.
15. Views and materialized views.
16. Schema compatibility with ORM models.

## VALIDATION METHOD

For each table:

1. Inspect the expected schema.
2. Inspect the actual schema using read-only metadata queries.
3. Compare columns and data types.
4. Compare constraints.
5. Compare indexes.
6. Identify missing or unexpected objects.
7. Compare migration definitions with the resulting schema where safely possible.

Identify:

- Missing tables
- Unexpected tables
- Missing columns
- Incorrect data types
- Incorrect nullable settings
- Missing defaults
- Missing constraints
- Incorrect indexes
- Schema drift
- ORM/schema mismatches

Do not modify schema or execute migrations.

## EXPECTED OUTPUT

A. Schema comparison report  
B. Table validation matrix  
C. Column validation matrix  
D. Constraint validation matrix  
E. Index validation matrix  
F. ORM/schema consistency findings  
G. Migration/schema differences  
H. Defects and blockers

For every discrepancy provide expected definition, actual definition, evidence and severity.

Classify results as PASS, FAIL, BLOCKED or NOT RUN.

Wait for approval.