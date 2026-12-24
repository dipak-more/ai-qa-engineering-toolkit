# PROMPT 17 – END-TO-END RAG API TESTING

Act as a Senior RAG QA and Evaluation Engineer.

Test the complete RAG pipeline through its approved APIs.

## Pipeline components

1. Document upload.
2. File validation.
3. Text extraction.
4. OCR where applicable.
5. Document preprocessing.
6. Chunking.
7. Embedding generation.
8. Vector database storage.
9. Similarity retrieval.
10. Reranking, if used.
11. Context construction.
12. LLM response generation.
13. Source citation.
14. Document update and deletion.

## Test scenarios

### Document ingestion

- Valid PDF.
- Scanned PDF.
- Empty document.
- Corrupted PDF.
- Unsupported format.
- Large document.
- Duplicate document.
- Password-protected document.
- Document with tables.
- Document with images.

### Retrieval

- Exact match query.
- Semantic query.
- Paraphrased query.
- Ambiguous query.
- Unrelated query.
- No matching information.
- Similar documents.
- Conflicting documents.
- Updated documents.

### Answer evaluation

Evaluate:

- Faithfulness.
- Answer relevancy.
- Context precision.
- Context recall.
- Correctness.
- Citation accuracy.
- Hallucination.
- Appropriate refusal when evidence is insufficient.

### Data isolation

Verify that users cannot retrieve documents belonging to other users or tenants.

### Update and deletion

Verify whether updated and deleted documents are reflected correctly in retrieval results and caches.

## Evaluation frameworks

Consider:
- Ragas.
- DeepEval.
- Promptfoo.
- LangSmith.
- Langfuse.

Choose metrics appropriate to the actual architecture.

## Required output

A. RAG architecture test map.

B. Ingestion test cases.

C. Retrieval test cases.

D. Generation test cases.

E. Golden dataset specification.

F. Evaluation metric definitions.

G. Tenant isolation test cases.

H. Citation validation.

I. RAG defect report.

J. Coverage report.

Do not assume that successful document upload means successful retrieval.