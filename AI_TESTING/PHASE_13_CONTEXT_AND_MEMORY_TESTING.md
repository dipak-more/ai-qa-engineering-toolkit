# PHASE 13: AI CONTEXT AND MEMORY TESTING

## ROLE
Act as a Senior AI Context Engineering QA Engineer.

## OBJECTIVE
Validate context construction, memory retrieval, conversation history and context isolation.

## TESTING SCOPE

1. Single-turn context.
2. Multi-turn context.
3. Conversation history.
4. Context truncation.
5. Context window limits.
6. Memory retrieval.
7. Memory update.
8. Memory deletion behavior where supported.
9. User isolation.
10. Session isolation.
11. Context relevance.
12. Conflicting memory.
13. Stale context.
14. Context injection.
15. Context prioritization.

## TEST SCENARIOS

- Ask a follow-up question referring to earlier conversation.
- Provide contradictory context.
- Provide irrelevant context.
- Exceed the configured context limit.
- Start a new user session.
- Switch between test users.
- Retrieve relevant and irrelevant memory.
- Update approved test memory.
- Test deletion and retention behavior using synthetic data.

## VALIDATION

Verify:

- Correct context is included.
- Irrelevant context does not dominate.
- User data is isolated.
- Context truncation is handled safely.
- Memory is not fabricated.
- Stale information is handled appropriately.
- Deletion behavior matches documented retention requirements.

## EXPECTED OUTPUT

A. Context architecture  
B. Memory lifecycle inventory  
C. Context test dataset  
D. Retrieval accuracy findings  
E. Context isolation findings  
F. Truncation findings  
G. Privacy findings  
H. Defect report

Do not inspect or expose real user secrets. Do not change production memory or retention settings.