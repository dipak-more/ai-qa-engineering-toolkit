# PROMPT 11 – API INTEGRATION AND END-TO-END TESTING

Act as a Senior Integration QA Engineer.

Test the complete approved business workflows using connected APIs.

## Tasks

1. Identify dependent API sequences.
2. Verify data transfer between APIs.
3. Verify authentication propagation.
4. Verify correct identifiers are passed.
5. Verify downstream API responses.
6. Verify error propagation.
7. Verify timeout handling.
8. Verify retry behaviour.
9. Verify partial failure handling.
10. Verify duplicate action prevention.
11. Verify consistency across services.
12. Verify asynchronous workflows and callbacks where documented.

## Example workflow

Login → Retrieve profile → Retrieve products → Add to cart → Create order → Retrieve order.

For each step, verify:

- Input data.
- Output data.
- Status code.
- Dependency.
- Expected state change.
- Actual state change.

## Failure scenarios

- First API succeeds, second API fails.
- Authentication expires during workflow.
- Downstream service is unavailable.
- Response is delayed.
- Duplicate request occurs.
- One service returns incomplete data.
- Callback arrives late or more than once.

## Required output

A. End-to-end workflow diagram.

B. API dependency test cases.

C. Execution results for each step.

D. Integration defect report.

E. Partial failure and recovery findings.

F. Workflow coverage summary.

Use approved test data and avoid real payments, emails, notifications or irreversible actions.

Wait for approval.