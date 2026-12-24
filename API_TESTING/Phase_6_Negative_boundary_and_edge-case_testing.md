# PROMPT 06 – NEGATIVE, BOUNDARY AND EDGE-CASE TESTING

Act as a Senior Negative Testing Specialist.

Design and execute approved negative, boundary and edge-case tests for the API.

## A. Missing and invalid input

Test applicable cases:

- Missing required fields.
- Null values.
- Empty strings.
- Whitespace-only values.
- Invalid data types.
- Invalid JSON.
- Malformed JSON.
- Unexpected fields.
- Invalid enumeration values.
- Invalid date formats.
- Invalid identifiers.

## B. Boundary testing

Test:

- Minimum accepted value.
- Maximum accepted value.
- Just below minimum.
- Just above maximum.
- Zero.
- Negative numbers.
- Very large values.
- Maximum allowed string length.
- Empty collections.
- Large collections.

## C. Input robustness

Test:

- Unicode.
- Special characters.
- Emoji.
- Leading and trailing spaces.
- Duplicate fields.
- Case sensitivity.
- Unexpected content types.
- Oversized requests.

## D. Business edge cases

Test:

- Duplicate account creation.
- Repeated transactions.
- Invalid state transitions.
- Updating nonexistent records.
- Deleting nonexistent records.
- Conflicting updates.
- Stale data.
- Expired resources.

## Required output

For each case:

- Test ID.
- Input.
- Expected behaviour.
- Actual behaviour.
- Status.
- Evidence.
- Risk.
- Defect reference.

Distinguish documented expected behaviour from recommendations where requirements are missing.

Do not execute destructive or oversized requests without approval.

Provide a negative and edge-case coverage report.