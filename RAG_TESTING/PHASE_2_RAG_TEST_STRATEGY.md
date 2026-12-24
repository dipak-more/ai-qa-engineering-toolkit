# PHASE_2_RAG_TEST_STRATEGY.md

Act as a Senior QA Test Strategist specializing in production RAG systems.

Use the discovery results from PHASE_1_RAG_APPLICATION_DISCOVERY.md.

## Tasks

1. Define the complete RAG test scope.
2. Map every pipeline component to its test types.
3. Define positive, negative, boundary and edge-case scenarios.
4. Identify unit, integration, end-to-end and exploratory test opportunities.
5. Define test data requirements and a representative document corpus.
6. Define expected answers and ground-truth supporting passages.
7. Define acceptance criteria for each RAG component.
8. Identify dependencies that could block testing.
9. Define test environments and safe execution boundaries.
10. Separate deterministic tests from model-dependent evaluations.

## RAG quality metrics

Define suitable measurement methods for:
- Context Precision.
- Context Recall.
- Recall@K.
- Precision@K.
- Mean Reciprocal Rank (MRR).
- Normalized Discounted Cumulative Gain (NDCG).
- Answer Relevancy.
- Faithfulness.
- Groundedness.
- Citation correctness.
- Retrieval latency.
- End-to-end latency.
- Cost per query.

Do not invent target thresholds. Propose measurable thresholds and label them PROPOSED until approved.

## Required output

- RAG test strategy.
- Requirements-to-test traceability matrix.
- Test scenario inventory.
- Quality metric definitions.
- Acceptance criteria proposal.
- Test-data plan.
- Risk-based testing priority.
- Execution approval checklist.

Do not modify repository files or execute tests in this phase.