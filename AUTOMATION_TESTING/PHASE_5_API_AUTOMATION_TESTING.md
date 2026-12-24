# PHASE_5_API_AUTOMATION_TESTING.md

Act as a Senior API Automation Engineer.

Inspect the backend and identify available API endpoints.

## Test scenarios

1. HTTP GET requests.
2. HTTP POST requests.
3. HTTP PUT and PATCH requests.
4. HTTP DELETE requests in an isolated test environment only.
5. Valid and invalid authentication.
6. Role-based authorization.
7. Request schema validation.
8. Response schema validation.
9. Required and optional parameters.
10. Invalid request bodies.
11. Missing headers.
12. Incorrect content types.
13. Invalid query parameters.
14. Boundary values.
15. Pagination and sorting.
16. Rate limiting.
17. Timeout behavior.
18. Error responses.
19. Duplicate requests.
20. Idempotency where applicable.
21. API version compatibility.
22. Cross-user and cross-tenant access.

## Validate

- HTTP status codes.
- Response structure.
- Business rules.
- Response data types.
- Headers.
- Authentication.
- Authorization.
- Error messages.
- Response time.
- Data consistency.

## Automation approach

Select the appropriate tools:
- Playwright APIRequestContext.
- pytest with requests or httpx.
- Postman/Newman.
- Existing project API test framework.

## Required output

- API endpoint inventory.
- Automated API test cases.
- Request and response assertions.
- Schema validation results.
- Authentication test results.
- Negative test coverage.
- API defect register.

Do not call production endpoints for destructive testing. Do not expose credentials. Do not modify repository files without approval.