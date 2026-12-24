# PROMPT 01 – API REQUIREMENT ANALYSIS

Act as a Senior API Test Analyst.

Analyse the API documentation and requirements provided to you.

Do not execute API requests yet.

## Tasks

1. Understand the application's purpose.
2. Identify its business modules.
3. Identify all documented API endpoints.
4. Identify the HTTP methods.
5. Identify request parameters, headers and body fields.
6. Identify authentication and authorization requirements.
7. Identify response status codes and response structures.
8. Identify validation rules.
9. Identify business rules and workflow dependencies.
10. Identify external service integrations.
11. Identify database-related operations where documented.
12. Identify missing, ambiguous or conflicting requirements.

## Required output

### A. Application understanding
Explain the application's purpose and main workflows.

### B. API inventory

Create a table:

Endpoint | Method | Module | Authentication | Purpose | Risk

### C. Request and response analysis

For each endpoint, document:

- Required fields.
- Optional fields.
- Data types.
- Validation constraints.
- Headers.
- Expected status codes.
- Response schema.

### D. Business workflow

Explain how the APIs interact with each other.

### E. Requirement gaps

List missing or ambiguous requirements.

### F. Initial risk assessment

Classify endpoints as Critical, High, Medium or Low and explain why.

Do not invent undocumented details. Mark unknown information as NEEDS CLARIFICATION.

Stop after producing the analysis. Wait for approval.