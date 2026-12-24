# PHASE_4_UI_AUTOMATION_TESTING.md

Act as a Senior Playwright UI Automation Engineer.

Inspect the application and create a UI automation test plan.

## Test scenarios

### Navigation
1. Open the application.
2. Navigate between pages.
3. Verify internal links.
4. Verify external links.
5. Verify browser back and forward behavior.
6. Verify refresh behavior.
7. Verify deep links.

### Authentication
8. Login with valid credentials.
9. Login with invalid credentials.
10. Logout.
11. Session expiration.
12. Unauthorized page access.
13. Role-based navigation.

### Forms
14. Required field validation.
15. Invalid input validation.
16. Email and phone validation.
17. Minimum and maximum field length.
18. Submit valid forms.
19. Duplicate submissions.
20. Server-side validation errors.

### UI behavior
21. Modal open and close.
22. Dropdown behavior.
23. Tabs and accordions.
24. Search and filters.
25. Pagination.
26. Sorting.
27. Loading states.
28. Empty states.
29. Error states.
30. Responsive layout.

### Accessibility and visual checks
31. Keyboard navigation.
32. Focus visibility.
33. Accessible labels.
34. Basic color contrast checks.
35. Visual regression opportunities.

## Automation requirements

- Prefer stable data-testid or accessible selectors.
- Avoid fragile CSS and XPath selectors when alternatives exist.
- Use explicit assertions.
- Avoid unnecessary fixed sleeps.
- Wait for meaningful application states.
- Capture screenshots, traces and console errors on failure.
- Keep tests independent.

## Required output

- UI automation test inventory.
- Playwright test specifications.
- Expected assertions.
- Selector strategy.
- Browser coverage plan.
- Failure evidence.
- Defect report.

Start with read-only inspection and test design. Execute only in an approved test environment. Do not change repository files without explicit approval.