# PHASE 8: VISUAL REGRESSION TESTING

Perform visual comparison of the application's UI against approved baseline screenshots or design references.

Inspect:

- Layout alignment
- Spacing
- Typography
- Colors
- Borders and shadows
- Icons
- Images
- Component dimensions
- Responsive breakpoints
- Unexpected visual changes
- Missing or overlapping elements

Use Playwright screenshot capabilities or an approved visual testing tool.

Rules:

1. Establish a valid baseline before comparison.
2. Keep viewport dimensions consistent.
3. Account for dynamic content, animations and timestamps.
4. Separate genuine visual defects from expected dynamic changes.
5. Record screenshot comparison evidence.
6. Identify affected pages and components.
7. Classify severity and impact.

If no approved baseline exists, report that a reliable baseline comparison cannot yet be performed.

Do not automatically update or overwrite baselines. Request approval first.