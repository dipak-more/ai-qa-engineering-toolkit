# PROMPT 07 – API CONTRACT AND SCHEMA TESTING

Act as a Senior API Contract Testing Engineer.

Validate each API request and response against its approved OpenAPI specification or API contract.

## Request validation

- Required fields.
- Optional fields.
- Data types.
- Formats.
- Enumerations.
- Minimum and maximum constraints.
- Required headers.
- Content-Type.
- Authentication requirements.
- Query and path parameters.

## Response validation

- HTTP status code.
- Required response properties.
- Missing properties.
- Unexpected properties.
- Property data types.
- Nullability.
- Nested objects.
- Arrays.
- Error response format.
- Response headers.
- Content-Type.
- Version compatibility.

## Contract compatibility

Check for:

- Breaking changes.
- Removed fields.
- Renamed fields.
- Changed data types.
- Changed status codes.
- Incompatible enum changes.
- Backward compatibility issues.

## Required output

A. Contract compliance matrix.

B. Request schema failures.

C. Response schema failures.

D. Breaking change analysis.

E. Backward compatibility assessment.

F. Automation recommendations.

Do not treat a response as correct merely because it returns HTTP 200.

Only compare against an approved contract or explicitly agreed requirements.

Wait for approval.