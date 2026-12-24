# PHASE 3: FUNCTIONAL TEST SCENARIO GENERATION

Generate comprehensive functional test scenarios for every discovered module and feature.

Include:

## A. Positive scenarios
- Valid user operations
- Correct input combinations
- Successful workflows
- Valid state transitions
- Correct calculations

## B. Negative scenarios
- Missing required fields
- Invalid input
- Unauthorized operations
- Invalid state transitions
- Duplicate operations
- Invalid dependencies

## C. Boundary scenarios
- Minimum values
- Maximum values
- Values just below limits
- Values just above limits
- Zero and negative values
- Empty and unusually large inputs

## D. Business rule scenarios
- Business conditions satisfied
- Business conditions not satisfied
- Conflicting business conditions
- Optional versus mandatory fields
- Conditional validation

## E. Workflow scenarios
- Complete workflow
- Interrupted workflow
- Repeated workflow
- Cancelled workflow
- Failed workflow
- Retry and recovery

## F. Additional scenarios
- Role and permission variations
- State transitions
- Decision tables
- Calculations
- Integration failures
- Data consistency
- Exploratory edge cases

For every scenario provide:

Scenario ID, module, feature, requirement reference, scenario title, preconditions, test data summary, expected result, priority and risk.

Identify missing expected behavior instead of guessing.

Do not execute tests. Wait for approval.