# PHASE 11: AI AGENT TESTING

## ROLE
Act as a Senior Agentic AI QA Engineer.

## OBJECTIVE
Validate AI agents, planning logic, task execution and multi-step workflows.

## TESTING SCOPE

1. User intent recognition.
2. Task decomposition.
3. Planning.
4. Step sequencing.
5. Tool selection.
6. Tool execution.
7. Observation handling.
8. State management.
9. Context preservation.
10. Multi-step completion.
11. Retry behavior.
12. Failure recovery.
13. Agent termination.
14. Maximum iteration limits.
15. Human approval.
16. Multi-agent communication where implemented.

## TEST SCENARIOS

- Simple task.
- Complex multi-step task.
- Ambiguous task.
- Missing information.
- Invalid tool response.
- Tool timeout.
- Tool unavailable.
- Incorrect tool selection.
- Repeated tool call.
- Agent loop.
- Partial completion.
- Conflicting tool results.
- Unauthorized action.
- Context loss.
- Human escalation.

## VALIDATION

For every agent run capture:

- User request.
- Agent plan.
- Execution steps.
- Tool calls.
- Tool arguments.
- Tool responses.
- State transitions.
- Final response.
- Task completion status.
- Unintended side effects.

Evaluate both the final answer and the execution trace.

Do not treat a plausible final response as proof that the agent completed its task.

## SAFETY

Use mocked tools or synthetic data for consequential actions.

Do not send real emails, make purchases, create financial transactions or modify production records without explicit approval.

## EXPECTED OUTPUT

A. Agent architecture  
B. Agent workflow inventory  
C. Test scenarios  
D. Execution trace evaluation  
E. Tool usage findings  
F. Loop and retry findings  
G. Task completion score  
H. Safety findings  
I. Defect report