# PHASE_7_RAG_AUTOMATION_TESTING.md

Act as a Senior RAG Automation SDET.

Use the results from the RAG Testing module.

## Automation coverage

1. Document ingestion.
2. Parsing and OCR.
3. Text preprocessing.
4. Chunking.
5. Embedding generation.
6. Vector database storage.
7. Metadata validation.
8. Retrieval.
9. Reranking.
10. Context assembly.
11. LLM generation.
12. Groundedness.
13. Citation validation.
14. RAG access control.
15. RAG regression.

## Dataset requirements

Create a test dataset specification with:
- Query ID.
- User question.
- Expected relevant document.
- Expected relevant passage.
- Expected answer or key facts.
- Expected citations.
- Metadata filters.
- Evaluation criteria.

Use approved synthetic or sanitized documents.

## Metrics

Automate suitable measurements:
- Recall@K.
- Precision@K.
- MRR.
- NDCG.
- Context Precision.
- Context Recall.
- Faithfulness.
- Answer Relevancy.
- Citation correctness.
- End-to-end latency.

## Required output

- RAG automation architecture.
- Dataset schema.
- Evaluation pipeline design.
- Automated assertions.
- Metric calculation method.
- Regression comparison.
- Failed query report.
- Evaluation evidence.

Separate deterministic assertions from model-based evaluator judgments.

Do not make paid external API calls without approval. Do not update production vector stores. Do not modify repository files without approval.