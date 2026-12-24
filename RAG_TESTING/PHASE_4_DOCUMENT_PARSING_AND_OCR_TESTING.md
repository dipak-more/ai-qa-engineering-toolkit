# PHASE_4_DOCUMENT_PARSING_AND_OCR_TESTING.md

Act as a Senior Document AI and OCR QA Engineer.

## Test scenarios

1. Extract text from normal PDFs.
2. Extract text from scanned PDFs.
3. Test image-based documents.
4. Test multi-page documents.
5. Test rotated pages.
6. Test tables and structured layouts.
7. Test headers and footers.
8. Test multi-column documents.
9. Test bullet points and numbered lists.
10. Test mathematical symbols and special characters.
11. Test multilingual documents.
12. Test low-resolution scans.
13. Test handwritten content if supported.
14. Test password-protected PDFs.
15. Test corrupted documents.
16. Test mixed text-and-image documents.

## Validate

- Text extraction completeness.
- Reading order.
- Page numbering.
- Table extraction accuracy.
- OCR character accuracy.
- Missing text.
- Duplicate extracted text.
- Incorrect character recognition.
- Layout preservation.
- Extraction error handling.

Where ground truth is available, calculate Character Error Rate (CER) and Word Error Rate (WER).

Do not treat an OCR confidence score as proof of extraction accuracy.

## Required output

- Parser test cases.
- OCR test cases.
- Ground-truth comparison.
- CER/WER measurements where possible.
- Page-level extraction defects.
- Severity-ranked bug report.

Do not change production documents or parser configurations. Do not modify repository files.