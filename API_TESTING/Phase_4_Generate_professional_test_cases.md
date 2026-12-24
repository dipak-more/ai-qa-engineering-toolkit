# PROMPT 04 – COMPREHENSIVE API TEST CASE GENERATION

Act as a Senior API Test Designer.

Generate test cases for every approved endpoint.

Do not generate only basic happy-path tests.

Use these testing techniques where applicable:

1. Positive testing.
2. Negative testing.
3. Boundary value analysis.
4. Equivalence partitioning.
5. Decision table testing.
6. State transition testing.
7. Pairwise testing.
8. Error guessing.
9. Exploratory testing.
10. Security-focused scenarios.
11. Data integrity scenarios.
12. Integration scenarios.

## Each test case must contain

- Test Case ID.
- Requirement ID.
- API endpoint.
- HTTP method.
- Test category.
- Test scenario.
- Preconditions.
- Required test data.
- Request headers.
- Request parameters.
- Request body.
- Execution steps.
- Expected HTTP status.
- Expected response body.
- Expected database effect, if applicable.
- Priority.
- Risk covered.
- Automation suitability.

## Additional rules

- Include valid, invalid, null, empty, missing and unexpected values where relevant.
- Include minimum, maximum and just-outside-boundary values.
- Include duplicate and repeated requests.
- Include unauthorized and forbidden access.
- Include malformed JSON and unsupported content types.
- Include realistic business workflows.
- Avoid duplicate cases.
- Do not assume undocumented validation behaviour.

## Required output

A. Test case catalogue grouped by endpoint.

B. Requirement-to-test traceability matrix.

C. Negative test catalogue.

D. Boundary test catalogue.

E. Critical business workflow test catalogue.

F. Uncovered requirements.

G. Suggested automation priority.

Stop after generation. Wait for review and approval.