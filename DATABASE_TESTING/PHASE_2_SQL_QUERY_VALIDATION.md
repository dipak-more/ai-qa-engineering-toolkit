# PHASE 2: SQL QUERY VALIDATION

## ROLE
Act as a Senior SQL QA Engineer and Database Testing Specialist.

## OBJECTIVE
Validate SQL queries used by the application for correctness, accuracy, reliability and edge-case handling.

## TESTING SCOPE

### 1. Basic SQL queries
- SELECT
- INSERT
- UPDATE
- DELETE
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- DISTINCT
- LIMIT and OFFSET

### 2. Advanced SQL queries
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN where supported
- SELF JOIN
- CROSS JOIN
- Subqueries
- Correlated subqueries
- Common Table Expressions (CTEs)
- UNION and UNION ALL
- Window functions
- Aggregate functions

### 3. SQL correctness
Check:
- Correct table references
- Correct column references
- Correct join conditions
- Correct filters
- Correct aggregation
- Correct sorting
- Correct pagination
- NULL handling
- Duplicate handling
- Date and timezone handling
- Numeric precision
- Case sensitivity
- Empty result handling

### 4. Business query validation
Compare query results with documented business rules.

Examples:
- Total vehicle listings by status
- Total approved inspections
- Active users by role
- Total transactions by date range
- Average price by vehicle category

Do not assume these business queries exist; discover the actual application queries.

## TEST EXECUTION

For each query:

1. Identify its application purpose.
2. Identify expected input parameters.
3. Inspect its execution plan where appropriate.
4. Review joins and conditions.
5. Identify edge cases.
6. Prepare safe test data.
7. Compare actual output against independently derived expected output.
8. Record execution time when relevant.
9. Report discrepancies.

For data-changing queries, use an approved disposable test database and controlled test transactions only.

Do not run INSERT, UPDATE or DELETE against production.

## EXPECTED OUTPUT

For each query provide:

- Query ID
- Query purpose
- SQL query or safe query reference
- Tables involved
- Parameters
- Preconditions
- Test scenarios
- Expected result
- Actual result
- Execution evidence
- Performance observations
- Status
- Defect reference

Also provide:
A. Query coverage matrix  
B. Incorrect query findings  
C. NULL and duplicate handling findings  
D. Join and aggregation findings  
E. Pagination findings  
F. Performance concerns

Never mark a query PASS without execution evidence.

Do not modify source files or database records without authorization. Stop and wait for approval.