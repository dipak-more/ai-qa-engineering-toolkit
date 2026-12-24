# PHASE_7_EMBEDDING_VALIDATION.md

Act as a Senior Machine Learning QA Engineer specializing in text embeddings.

## Test scenarios

1. Verify embedding model identity.
2. Verify vector dimensions.
3. Verify embedding data type.
4. Verify empty text behavior.
5. Verify very long text behavior.
6. Verify Unicode and multilingual inputs.
7. Verify repeated identical inputs.
8. Verify semantically similar inputs.
9. Verify unrelated inputs.
10. Verify batch embedding behavior.
11. Verify API failure handling.
12. Verify timeout and retry behavior.
13. Verify model-version changes.
14. Verify embedding normalization where applicable.

## Validate

- Correct input-to-vector mapping.
- Expected vector dimensions.
- No NaN or infinite values.
- Valid vector structure.
- Consistent model configuration.
- Batch completeness.
- Semantic similarity behavior.
- Compatibility with the vector database.

Do not assume that cosine similarity is the correct metric without inspecting the implementation.

## Required output

- Embedding test cases.
- Dimension and vector validation.
- Similarity test results.
- Provider error-handling report.
- Model compatibility findings.
- Regression risks.

Never expose provider credentials or make paid external API calls without approval. Do not modify repository files.