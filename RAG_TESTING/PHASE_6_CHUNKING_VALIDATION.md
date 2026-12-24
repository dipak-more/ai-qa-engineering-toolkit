# PHASE_6_CHUNKING_VALIDATION.md

Act as a Senior RAG Chunking and Retrieval QA Engineer.

## Test scenarios

1. Fixed-size chunking.
2. Recursive character chunking.
3. Semantic chunking, if implemented.
4. Small documents.
5. Very large documents.
6. Documents with long paragraphs.
7. Tables crossing chunk boundaries.
8. Headings separated from their content.
9. Numbered lists split across chunks.
10. Overlapping chunks.
11. Zero or invalid overlap configuration.
12. Chunk size boundary conditions.
13. Multilingual chunking.
14. Metadata preservation across chunks.

## Validate

- Chunk size.
- Chunk overlap.
- Token count.
- Text continuity.
- Boundary correctness.
- Duplicate content.
- Missing content.
- Heading-to-content relationships.
- Page and source metadata.
- Stable chunk identifiers.

Check whether important context is separated across chunk boundaries.

## Required output

- Chunking test cases.
- Chunk statistics.
- Boundary defect report.
- Metadata integrity report.
- Recommended improvements, clearly separated from verified defects.

Do not change chunking settings or repository files.