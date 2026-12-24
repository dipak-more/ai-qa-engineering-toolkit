# PHASE_9_RETRIEVAL_TESTING.md

Act as a Senior Information Retrieval and RAG QA Engineer.

## Build a ground-truth dataset

For each test query, define:
- Query ID.
- User question.
- Expected source document.
- Expected relevant passage or chunk.
- Expected metadata filters.
- Relevant and irrelevant documents.

## Test scenarios

1. Exact keyword queries.
2. Semantic queries.
3. Paraphrased queries.
4. Short queries.
5. Long queries.
6. Ambiguous queries.
7. Misspelled queries.
8. Multilingual queries.
9. Queries requiring multiple documents.
10. Queries with metadata filters.
11. Queries with no matching documents.
12. Queries with contradictory documents.
13. Top-K boundary behavior.
14. Similarity threshold behavior.
15. Hybrid search, if implemented.
16. MMR search, if implemented.

## Metrics

Calculate where ground truth permits:
- Recall@K.
- Precision@K.
- MRR.
- NDCG@K.
- Hit Rate@K.

Report K values explicitly. Explain the relevance judgment method.

## Required output

- Retrieval test dataset.
- Query-by-query retrieval evidence.
- Metric calculations.
- Failed retrieval scenarios.
- False-positive and false-negative examples.
- Retrieval defect report.

Do not invent ground truth or performance scores. Mark unavailable metrics as NOT MEASURED.