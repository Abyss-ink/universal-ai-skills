---
name: testing
version: 1.1.0
description: Test execution, validation, and preliminary debugging. Use when running tests, verifying implementations, validating fixes, or performing initial investigation of failures. Focuses 90% on testing and 10% on preliminary root cause analysis.
allowed-tools: Bash, Read, Glob, Grep
---

# Testing Skill

> **Activated by**: "run tests", "verify this works", "check if it's working", test failures, validation, "why is this failing", initial debugging
>
> **Purpose**: Systematically test solutions and provide preliminary investigation of failures

## Worker Briefing

### Purpose

Apply this skill when testing implementations, validating fixes, or performing initial failure investigation.

### Key Patterns

1. **Test before debug**: Run existing tests first; only investigate if tests fail
2. **Structured validation**: Define expected outcomes before running tests
3. **Preliminary analysis only**: Identify likely causes, but don't deep-dive into complex fixes
4. **Clear handoff**: Document findings for debugging/implementation workers

### Completion Checklist

- [ ] Ran relevant test suite(s)
- [ ] Documented pass/fail results
- [ ] For failures: Identified likely root cause
- [ ] Provided recommendations (fix simple issues, escalate complex ones)
- [ ] Saved findings to artifacts folder (if in multi-agent context)

---

## Philosophy

**Testing validates; debugging fixes.** This skill focuses on validation with just enough investigation to identify what needs fixing—not fixing it.

```
Testing Skill Scope:
├── 90% Testing & Validation
│   ├── Running test suites
│   ├── Manual verification
│   ├── Regression checks
│   └── Pass/fail documentation
│
└── 10% Preliminary Debugging
    ├── Reading error messages
    ├── Identifying likely causes
    ├── Recommending next steps
    └── Escalating complex issues
```

---

## Test Execution Protocol

### Step 1: Identify Test Scope

Before running tests, determine:

| Question                        | Answer                       |
| ------------------------------- | ---------------------------- |
| What was changed?               | [Files, functions, features] |
| What tests exist?               | [Unit, integration, E2E]     |
| What's the expected outcome?    | [Pass criteria]              |
| What environments need testing? | [Local, staging, etc.]       |

### Step 2: Run Tests

**Order of execution**:

1. **Unit tests** (fastest feedback)
2. **Integration tests** (if unit passes)
3. **E2E tests** (if integration passes)
4. **Manual verification** (for UI/UX changes)

### Step 3: Document Results

```markdown
## Test Results: [Feature/Fix Name]

### Summary

- **Status**: PASS | FAIL | PARTIAL
- **Tests Run**: X passed, Y failed, Z skipped
- **Duration**: [time]

### Passed Tests

- [test_name] - [brief description]

### Failed Tests

| Test      | Error           | Likely Cause           |
| --------- | --------------- | ---------------------- |
| test_name | [error summary] | [preliminary analysis] |

### Manual Verification

- [ ] [Check 1] - PASS/FAIL
- [ ] [Check 2] - PASS/FAIL

### Recommendations

- [Next steps based on results]
```

---

## Test Categories

### Unit Tests

**Purpose**: Test individual functions/methods in isolation

```bash
# Python/Django
pytest path/to/test_file.py -v
pytest -k "test_function_name" -v
python manage.py test app.tests.TestClass.test_method

# JavaScript/React
npm test -- --testPathPattern="component.test"
npm test -- --watch  # Interactive mode
```

**What to check**:

- Function returns expected output
- Edge cases handled
- Errors raised appropriately
- Mocks behaving correctly

### Integration Tests

**Purpose**: Test components working together

```bash
# Django with database
python manage.py test --keepdb  # Faster with existing test DB

# API endpoint testing
pytest tests/integration/ -v

# React with API mocking
npm test -- --testPathPattern="integration"
```

**What to check**:

- API endpoints return correct responses
- Database operations succeed
- Services communicate properly
- Auth/permissions enforced

### End-to-End Tests

**Purpose**: Test full user flows

```bash
# Playwright
npx playwright test

# Cypress
npx cypress run

# Manual browser testing
# Document steps and observations
```

**What to check**:

- Complete user journeys work
- UI elements render correctly
- Forms submit and validate
- Navigation flows properly

---

## Preliminary Debugging

> **Scope Limit**: This skill identifies likely causes and recommends fixes. For complex debugging requiring deep code analysis or architectural changes, escalate to implementation workers or debugging sessions.

### Reading Error Messages

**Error anatomy**:

```
1. Exception Type → What went wrong
2. Message → Why it happened
3. Traceback → Where it happened
4. Context → When/how it was triggered
```

**Quick diagnosis**:

| Error Pattern             | Likely Cause               | Quick Check                       |
| ------------------------- | -------------------------- | --------------------------------- |
| `ImportError`             | Missing dependency or path | Check imports, installed packages |
| `AttributeError`          | Wrong object type or typo  | Check variable types, spellings   |
| `TypeError`               | Wrong argument type/count  | Check function signature          |
| `KeyError` / `IndexError` | Missing data               | Check data structure contents     |
| `ConnectionError`         | Service unavailable        | Check service is running          |
| `ValidationError`         | Bad input data             | Check input format/values         |
| `PermissionError`         | Auth issue                 | Check permissions/credentials     |

### Investigation Scope

**DO investigate** (within skill scope):

- Read error message and traceback
- Check the specific line that failed
- Look at recent changes to that file
- Verify test data/fixtures are correct
- Check environment variables are set
- Confirm dependencies are installed

**DON'T investigate** (escalate these):

- Complex logic bugs requiring deep code analysis
- Architectural issues spanning multiple systems
- Race conditions or concurrency problems
- Memory leaks or performance issues
- Security vulnerabilities requiring audit

### Preliminary Analysis Template

```markdown
## Failure Analysis: [Test Name]

### Error Summary

- **Type**: [Exception type]
- **Message**: [Error message]
- **Location**: [file:line]

### Likely Cause

[1-2 sentence hypothesis based on error]

### Evidence

- [Observation 1 supporting hypothesis]
- [Observation 2]

### Recommended Action

- [ ] **Simple fix**: [If fixable in <5 minutes, describe it]
- [ ] **Escalate**: [If complex, describe what debugging is needed]

### Confidence Level

[High/Medium/Low] - [Why this confidence level]
```

---

## Validation Patterns

### Feature Validation

```markdown
## Feature Validation: [Feature Name]

### Acceptance Criteria

1. [ ] [Criterion from requirements]
2. [ ] [Criterion from requirements]
3. [ ] [Criterion from requirements]

### Test Evidence

| Criterion | Test         | Result    | Notes          |
| --------- | ------------ | --------- | -------------- |
| 1         | [how tested] | PASS/FAIL | [observations] |

### Edge Cases Tested

- [ ] Empty input
- [ ] Maximum limits
- [ ] Invalid data
- [ ] Concurrent access

### Verdict

**APPROVED** | **NEEDS FIXES** | **BLOCKED**

[Summary of validation outcome]
```

### Fix Validation

```markdown
## Fix Validation: [Issue/Bug Reference]

### Original Issue

[Brief description of the bug]

### Fix Applied

[What was changed to fix it]

### Validation Steps

1. [Step to reproduce original bug - should now pass]
2. [Additional verification step]
3. [Regression check - related features still work]

### Results

- Original issue: FIXED | NOT FIXED
- Regression: NONE | [describe any regressions]

### Recommendation

[Ready to merge | Needs additional work | Rollback recommended]
```

---

## Common Test Scenarios

### After Code Changes

```bash
# 1. Run affected tests
pytest tests/path/to/affected_tests.py -v

# 2. Run related tests (same module)
pytest tests/module_name/ -v

# 3. Run full suite before PR
pytest --tb=short
```

### After Dependency Updates

```bash
# 1. Full test suite
pytest -v

# 2. Check for deprecation warnings
pytest -W default -v

# 3. Verify build succeeds
npm run build
```

### After Database Migrations

```bash
# 1. Test migrations apply
python manage.py migrate --check

# 2. Run model tests
pytest tests/test_models.py -v

# 3. Check fixtures still work
python manage.py loaddata test_fixtures.json
```

### After API Changes

```bash
# 1. Run API tests
pytest tests/api/ -v

# 2. Check serializer tests
pytest -k "serializer" -v

# 3. Manual API verification
curl -X GET http://localhost:8000/api/endpoint/
```

---

## Test Output Templates

### Quick Status Report

```markdown
## Test Status: [Context]

| Suite       | Passed | Failed | Skipped |
| ----------- | ------ | ------ | ------- |
| Unit        | X      | Y      | Z       |
| Integration | X      | Y      | Z       |
| E2E         | X      | Y      | Z       |

**Overall**: PASS | FAIL

**Failures** (if any):

1. [test_name]: [1-line summary]
```

### Detailed Failure Report

```markdown
## Test Failure Report

### Failed Test: [test_name]

**Error**:
```

[Full error message/traceback]

```

**Analysis**:
- Likely cause: [hypothesis]
- Confidence: [High/Medium/Low]
- Complexity: [Simple fix / Needs investigation / Architectural issue]

**Recommendation**:
[Specific next steps]
```

---

## Critical Rules

### DO

- Run tests before reporting "it works"
- Document all test results (pass AND fail)
- Provide preliminary analysis for failures
- Know when to escalate vs. quick-fix
- Check for regressions after fixes
- Include steps to reproduce failures

### DON'T

- Spend more than 10 minutes on a single failure investigation
- Attempt complex fixes (that's implementation work)
- Skip tests because "it looks fine"
- Ignore flaky tests (document them)
- Assume tests are comprehensive (check coverage)
- Debug without first reading the error message

---

## Escalation Guidelines

**Escalate when**:

- Root cause is unclear after 10 minutes
- Fix requires changes to multiple files
- Issue involves complex business logic
- Performance or security concerns identified
- Architectural changes needed
- You're speculating rather than diagnosing

**Escalation format**:

```markdown
## Escalation: [Issue Summary]

### What I Found

[Observations and preliminary analysis]

### What I Tried

[Investigation steps taken]

### Why Escalating

[Reason this needs deeper investigation]

### Recommended Next Steps

[Suggestions for debugging approach]
```

---

## Companion Skills

- **Code Review**: Use before testing to catch issues early
- **Deep Research**: Use to understand unfamiliar test frameworks
- **Mothership**: Use to spawn implementation workers for fixes

---

_Good testing catches bugs. Great testing prevents them from reaching production._
