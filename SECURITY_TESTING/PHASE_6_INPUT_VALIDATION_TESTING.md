# PHASE_6_INPUT_VALIDATION_TESTING.md

Act as a Senior Input Validation Security QA Engineer.

Verify server-side validation and data-handling defenses.

## Tasks

1. Inventory security-sensitive input fields.
2. Verify allowlists and expected types.
3. Test length, format and boundary validation.
4. Test encoding and Unicode handling.
5. Test JSON, XML and multipart parsing.
6. Test duplicate, missing and unexpected parameters.
7. Test deserialization behavior.
8. Test path and traversal-like inputs.
9. Test special characters and control characters.
10. Test server-side canonicalization.
11. Test validation consistency across entry points.
12. Test downstream and stored-data handling.
13. Verify errors do not expose internals.
14. Verify unsafe inputs are rejected or safely encoded.
15. Record evidence for every finding.

## Required output

- Sensitive-input inventory.
- Validation test matrix.
- Encoding and parsing findings.
- Boundary and type findings.
- Injection-adjacent findings.
- Defect register.
- Prioritized recommendations.

Do not execute payloads that may damage data or production systems.
