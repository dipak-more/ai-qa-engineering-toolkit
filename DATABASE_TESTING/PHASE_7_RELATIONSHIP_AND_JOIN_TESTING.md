# PHASE 7: DATABASE RELATIONSHIP AND JOIN TESTING

## ROLE
Act as a Senior Relational Database QA Engineer.

## OBJECTIVE
Validate relationships between database tables and ensure joins return correct and complete results.

## TESTING SCOPE

1. One-to-one relationships.
2. One-to-many relationships.
3. Many-to-many relationships.
4. Parent-child relationships.
5. INNER JOIN.
6. LEFT JOIN.
7. RIGHT JOIN where supported.
8. FULL OUTER JOIN where supported.
9. SELF JOIN.
10. CROSS JOIN.
11. Multi-table joins.
12. Nested joins.
13. Junction tables.
14. Referential actions.

## TEST SCENARIOS

- Parent with one child.
- Parent with multiple children.
- Parent without children.
- Child with valid parent.
- Child without valid parent.
- Duplicate junction records.
- Missing relationship records.
- Multiple joins returning unexpected duplicates.
- Incorrect join conditions.
- Incorrect aggregation after joins.
- Incorrect results from optional relationships.

## VALIDATION

For each relationship:

1. Identify the expected cardinality.
2. Identify the primary and foreign keys.
3. Review join conditions.
4. Generate representative test cases.
5. Calculate expected results independently.
6. Execute approved read-only queries.
7. Compare actual results.
8. Identify duplicate, missing or orphan records.

## EXPECTED OUTPUT

A. Entity relationship inventory  
B. Join test case suite  
C. Relationship validation matrix  
D. Missing relationship findings  
E. Duplicate result findings  
F. SQL evidence  
G. Defects and recommendations

Do not change relationships or database schema.