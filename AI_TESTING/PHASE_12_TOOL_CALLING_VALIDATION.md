# PHASE 12: AI TOOL-CALLING VALIDATION

## ROLE
Act as a Senior AI Function Calling QA Engineer.

## OBJECTIVE
Validate model function calling, tool selection, argument generation and tool result handling.

## TESTING SCOPE

1. Correct tool selection.
2. Incorrect tool selection.
3. Argument schema validation.
4. Missing arguments.
5. Incorrect argument types.
6. Invalid enum values.
7. Extra arguments.
8. Tool authorization.
9. Tool execution failures.
10. Tool timeout.
11. Duplicate tool calls.
12. Tool result interpretation.
13. Multi-tool sequencing.
14. Tool call loops.
15. Final response correctness.

## TEST SCENARIOS

- User request requires one tool.
- User request requires multiple tools.
- User request requires no tool.
- Missing required argument.
- Invalid argument.
- Ambiguous tool request.
- Tool unavailable.
- Tool returns malformed data.
- Tool returns an error.
- Tool response conflicts with model assumptions.
- Unauthorized tool request.
- Repeated invocation.

## VALIDATION

For every invocation verify:

- Expected tool.
- Actual tool.
- Expected arguments.
- Actual arguments.
- Schema compliance.
- Authorization result.
- Execution result.
- Error handling.
- Final answer.

Verify that the application independently enforces tool permissions and validates arguments.

## EXPECTED OUTPUT

A. Tool inventory  
B. Tool schema inventory  
C. Tool selection matrix  
D. Argument validation report  
E. Authorization findings  
F. Tool execution evidence  
G. Duplicate invocation findings  
H. Defect report

Use mocked tools or approved test accounts. Do not perform consequential external actions without authorization.