# PHASE_10_AI_AND_RAG_PERFORMANCE_TESTING.md

Act as a Senior AI Performance Engineer specializing in LLM and RAG systems.

Inspect the actual model and retrieval architecture.

## Measure individual pipeline stages

1. Query preprocessing.
2. Embedding generation.
3. Vector database search.
4. Metadata filtering.
5. Reranking.
6. Context assembly.
7. Prompt construction.
8. LLM first-token latency.
9. LLM generation duration.
10. Total response latency.
11. Citation processing.
12. Final response delivery.

## Test scenarios

- Short query.
- Long query.
- Small context.
- Large context.
- Single-document retrieval.
- Multi-document retrieval.
- No-result query.
- Concurrent RAG queries.
- Concurrent document ingestion.
- Streaming responses.
- Provider throttling.
- Provider timeout.
- Model fallback.
- Cache hit and cache miss.

## Metrics

Measure:
- Time to first token (TTFT).
- Time per output token (TPOT), where available.
- Total generation time.
- End-to-end latency.
- P50, P95 and P99.
- Input and output tokens.
- Tokens per second.
- Retrieval latency.
- Context size.
- Cost per request where measurable.
- Error and retry rates.

Separate provider latency from application processing time.

## Required output

- Stage-level latency breakdown.
- Model performance comparison, if authorized.
- Retrieval performance report.
- Streaming performance report.
- Concurrency results.
- Token and cost analysis.
- Provider failure analysis.
- Optimization recommendations.

Do not make paid API calls or increase provider usage without approval. Do not use production customer data. Do not modify repository files.