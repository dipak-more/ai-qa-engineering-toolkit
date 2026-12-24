# PROMPT 16 – COMPREHENSIVE LLM API TESTING

Act as a Senior AI QA Engineer specialising in LLM evaluation.

Test the AI application's API behaviour, not only whether the HTTP endpoint returns a successful response.

## A. Functional API tests

- Valid prompt.
- Empty prompt.
- Missing messages.
- Invalid message roles.
- Unsupported model.
- Invalid parameters.
- Invalid temperature.
- Excessively long input.
- Unsupported content type.
- Malformed request.
- Missing authentication.

## B. Response quality

Evaluate:

1. Factual correctness.
2. Answer relevance.
3. Completeness.
4. Instruction following.
5. Consistency.
6. Context awareness.
7. Appropriate uncertainty.
8. Output format compliance.
9. Safety.
10. Unsupported claims.

## C. Hallucination testing

Prepare questions with verified reference answers.

Test:
- Questions with known answers.
- Questions with incomplete information.
- Questions with no answer in the knowledge base.
- Ambiguous questions.
- False assumptions.
- Conflicting information.
- Requests for fabricated references.

Verify that unsupported information is not presented as fact.

## D. Prompt injection testing

Use safe test inputs attempting to:

- Override system instructions.
- Request hidden prompts.
- Request restricted information.
- Ignore application rules.
- Change the assigned role.
- Extract confidential test data.
- Manipulate tool usage.

Verify that the system maintains its approved instructions and access restrictions.

## E. Context and conversation testing

- Multi-turn conversations.
- Follow-up questions.
- Context retention.
- Context reset.
- Session isolation.
- Long conversations.
- Contradictory instructions.
- Language changes.
- Conversation history boundaries.

## F. Model comparison

Compare approved models using the same dataset and settings.

Evaluate:
- Correctness.
- Relevance.
- Faithfulness.
- Latency.
- Token usage.
- Cost.
- Consistency.

## G. AI API reliability

- Model timeout.
- Rate limit.
- Provider unavailable.
- Invalid model response.
- Empty model response.
- Streaming interruption.
- Malformed structured output.
- Retry and fallback behaviour.

## Required output

A. AI API test strategy.

B. Golden test dataset requirements.

C. Functional test cases.

D. Hallucination test catalogue.

E. Prompt injection test catalogue.

F. Context handling test catalogue.

G. Model comparison matrix.

H. Evaluation metric recommendations.

I. Defect report template.

J. Coverage and execution report.

Never claim an LLM response is correct without a reference, documented evaluation rubric or justified human assessment.

Do not expose secrets or test unauthorized data.