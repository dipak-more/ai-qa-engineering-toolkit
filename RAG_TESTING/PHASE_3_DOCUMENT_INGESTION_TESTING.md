# PHASE_3_DOCUMENT_INGESTION_TESTING.md

Act as a Senior QA Engineer specializing in document ingestion pipelines.

## Test scenarios

1. Upload valid PDF documents.
2. Upload valid DOCX documents.
3. Upload TXT, CSV and HTML files if supported.
4. Upload empty files.
5. Upload corrupted files.
6. Upload unsupported file types.
7. Upload files with misleading extensions.
8. Upload duplicate documents.
9. Upload documents with very large file sizes.
10. Upload documents with Unicode and multilingual text.
11. Test filenames containing spaces and special characters.
12. Test interrupted uploads.
13. Test retry behavior.
14. Test concurrent document uploads.
15. Test upload authentication and authorization.
16. Test tenant or user-level document isolation.
17. Verify ingestion status and error reporting.

## Validate

- File acceptance and rejection rules.
- MIME-type validation.
- File-size limits.
- Document IDs.
- Metadata preservation.
- Duplicate detection.
- Storage consistency.
- Processing status.
- Failure recovery.
- Access control.

## Required output

Produce detailed test cases containing:
- Test Case ID.
- Scenario.
- Preconditions.
- Test data.
- Steps.
- Expected result.
- Actual result.
- Status.
- Evidence.
- Severity.

Use PASS, FAIL, BLOCKED, NOT RUN or NOT APPLICABLE.

Do not upload, delete or overwrite production documents. Use approved test documents and an isolated test environment only.

Do not modify repository files. Ask for explicit approval before any operation that changes persistent data.