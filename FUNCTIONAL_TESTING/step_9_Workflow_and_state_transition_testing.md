# PHASE 8: WORKFLOW AND STATE TRANSITION TESTING

Analyze all business workflows and their state transitions.

For each workflow identify:

1. Starting state.
2. Available actions.
3. Valid next states.
4. Invalid next states.
5. Required conditions.
6. User permissions.
7. Failure states.
8. Retry behavior.
9. Cancellation behavior.
10. Final state.

Generate test cases for:

- Normal workflow completion.
- Invalid transition attempts.
- Skipped steps.
- Repeated actions.
- Interrupted workflows.
- Concurrent state changes.
- Failed dependent operations.
- Retry after failure.
- Unauthorized state changes.
- Inconsistent workflow states.

Verify that each operation produces the documented final state.

Do not perform real transactions or destructive operations without explicit authorization.

Present a state transition matrix and wait for approval before executing.