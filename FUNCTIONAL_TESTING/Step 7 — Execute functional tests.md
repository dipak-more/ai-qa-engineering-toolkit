# PHASE 6: FUNCTIONAL TEST EXECUTION

Execute only the approved functional test cases in the authorized test environment.

For every test case:

1. Verify the preconditions.
2. Use the approved test data.
3. Execute every step.
4. Observe actual behavior.
5. Compare with expected results.
6. Collect evidence.
7. Record execution status.
8. Identify deviations.

Record:

- Test case ID
- Module
- Feature
- Environment
- Input data reference
- Execution steps
- Expected result
- Actual result
- Status
- Evidence
- Defect reference

For failures, investigate whether the cause is:

- Application defect
- Incorrect requirement
- Invalid test data
- Environment problem
- Dependency failure
- Test execution issue

Do not fix application defects or modify source files.

Do not perform destructive or real-world business transactions without approval.

Stop after the approved test batch and report results.