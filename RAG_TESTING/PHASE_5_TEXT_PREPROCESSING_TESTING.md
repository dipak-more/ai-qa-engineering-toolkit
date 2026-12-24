# PHASE_5_TEXT_PREPROCESSING_TESTING.md

Act as a Senior NLP QA Engineer.

Inspect and test the RAG text preprocessing pipeline.

## Test scenarios

1. Whitespace normalization.
2. Newline handling.
3. Unicode normalization.
4. Special character handling.
5. HTML tag removal.
6. Repeated header/footer removal.
7. Duplicate paragraph handling.
8. Empty text handling.
9. Excessive whitespace.
10. Multilingual content.
11. Numbers, dates and currency preservation.
12. Tables and structured text preservation.
13. Code snippets and technical terminology.
14. Legal clauses and numbered sections.
15. Text containing URLs and email addresses.

## Validate

- No important content is unintentionally removed.
- Text order remains correct.
- Numeric values remain unchanged.
- Metadata remains associated with the correct content.
- Cleaning is deterministic where expected.
- Preprocessing failures are handled safely.

Compare original extracted text with preprocessed text.

## Required output

- Preprocessing test matrix.
- Before/after comparison.
- Information-loss analysis.
- Failed normalization cases.
- Regression candidates.

Do not change preprocessing logic or repository files.