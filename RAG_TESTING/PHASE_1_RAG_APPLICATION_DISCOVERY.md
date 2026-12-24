# PHASE_1_RAG_APPLICATION_DISCOVERY.md

Act as a Senior RAG QA Architect.

Perform a complete read-only discovery of the RAG application.

## Tasks

1. Identify the application's architecture and entry points.
2. Find document upload and ingestion components.
3. Identify PDF, DOCX, TXT, CSV, HTML and other supported file parsers.
4. Identify OCR services and scanned-document processing.
5. Identify text-cleaning and preprocessing logic.
6. Identify chunking strategy, chunk size, overlap and metadata handling.
7. Identify embedding model, dimensions and embedding provider.
8. Identify vector database and index configuration.
9. Identify retrieval strategy: similarity, MMR, hybrid search or other methods.
10. Identify reranking implementation.
11. Identify context construction and prompt templates.
12. Identify the LLM and answer-generation pipeline.
13. Identify citation and source-reference handling.
14. Identify APIs, background workers, queues and external dependencies.
15. Identify logging, tracing, caching and error-handling mechanisms.

## Required output

Produce:
- RAG architecture overview.
- End-to-end data-flow diagram.
- Component inventory.
- API and service inventory.
- Model and provider inventory.
- External dependency list.
- Identified testable components.
- Missing observability and testability gaps.
- Initial risk register.

For each finding, provide file paths and line references where possible.

## Safety restrictions

- Read-only inspection only.
- Do not edit, create, delete, rename or format repository files.
- Do not install packages or run migrations.
- Do not expose API keys, tokens or secrets.
- Do not send documents or prompts to external providers.
- Do not execute destructive database or storage operations.

Classify every finding as VERIFIED, PARTIALLY VERIFIED, UNKNOWN or NOT APPLICABLE.

Finish with a list of questions that must be resolved before testing.