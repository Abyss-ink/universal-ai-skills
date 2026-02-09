---
name: code-review
version: 1.1.0
description: Systematic code review with security, performance, and architecture analysis. Use when reviewing code changes, PRs, auditing security, checking for performance issues, or ensuring code quality before deployment.
allowed-tools: Read, Glob, Grep, Bash
---

# Code Review Skill

> **Activated by**: Code review requests, PR review, security audit, performance check, "review this code", "check for issues", pre-deployment validation
>
> **Purpose**: Provide thorough, actionable code reviews focusing on security, performance, and maintainability

## Worker Briefing

### Purpose

Apply this skill when reviewing code for security vulnerabilities, performance issues, or architectural concerns.

### Key Patterns

1. **Security first**: OWASP Top 10 before anything else
2. **Severity ratings**: Critical (blocks deploy) → High → Medium → Low
3. **Phased review**: Security → Performance → Architecture → Code Quality
4. **Actionable findings**: Include file:line, specific issue, and fix recommendation

### Completion Checklist

- [ ] Security scan completed (OWASP Top 10)
- [ ] Performance issues documented (N+1, missing indexes, re-renders)
- [ ] Architectural concerns noted
- [ ] Findings organized by severity
- [ ] Saved review to artifacts folder (if in multi-agent context)

> **Note**: Examples in this skill use Django/React patterns. Adapt for your stack.

---

## Review Phases

Execute reviews in this order:

```
1. Security Scan → 2. Performance Review → 3. Architecture Check → 4. Code Quality
```

---

## Phase 1: Security Scan

### OWASP Top 10 Checklist

| Vulnerability                | What to Look For                                                |
| ---------------------------- | --------------------------------------------------------------- |
| **Injection**                | User input in SQL, shell commands, eval(), template rendering   |
| **Broken Auth**              | Weak session handling, exposed credentials, missing auth checks |
| **Sensitive Data**           | Unencrypted secrets, logs with PII, exposed API keys            |
| **XXE**                      | XML parsing without disabling external entities                 |
| **Broken Access**            | Missing authorization, IDOR vulnerabilities                     |
| **Misconfig**                | Debug mode in prod, default credentials, verbose errors         |
| **XSS**                      | Unescaped user content, innerHTML, dangerouslySetInnerHTML      |
| **Insecure Deserialization** | Pickle, eval on user data, unsafe JSON parsing                  |
| **Vulnerable Components**    | Outdated dependencies, known CVEs                               |
| **Logging Gaps**             | Missing audit trails, insufficient error logging                |

### Django-Specific Security

```python
# BAD - SQL Injection
User.objects.raw(f"SELECT * FROM users WHERE name = '{user_input}'")

# GOOD - Parameterized
User.objects.raw("SELECT * FROM users WHERE name = %s", [user_input])

# BAD - Command injection
os.system(f"convert {filename}")

# GOOD - Use subprocess with list
subprocess.run(["convert", filename], check=True)

# BAD - XSS in templates
{{ user_content|safe }}

# GOOD - Auto-escaped
{{ user_content }}
```

### React-Specific Security

```jsx
// BAD - XSS via dangerouslySetInnerHTML
<div dangerouslySetInnerHTML={{__html: userContent}} />

// GOOD - Sanitize first or avoid
import DOMPurify from 'dompurify';
<div dangerouslySetInnerHTML={{__html: DOMPurify.sanitize(userContent)}} />

// BAD - URL injection
<a href={userProvidedUrl}>Link</a>

// GOOD - Validate protocol
const safeUrl = userProvidedUrl.startsWith('https://') ? userProvidedUrl : '#';
```

### Secrets Check

Look for:

- Hardcoded API keys, passwords, tokens
- `.env` files committed
- Credentials in logs
- Secrets in error messages
- Private keys in repository

---

## Phase 2: Performance Review

### Database Performance

```python
# BAD - N+1 Query
for user in User.objects.all():
    print(user.profile.name)  # Extra query per user

# GOOD - Select related
for user in User.objects.select_related('profile').all():
    print(user.profile.name)

# BAD - Prefetch without using
users = User.objects.prefetch_related('posts').all()
for user in users:
    print(user.name)  # Didn't use posts!

# GOOD - Only prefetch what you use
users = User.objects.all()  # If not using posts
```

### Query Optimization Checklist

- [ ] Using `select_related()` for FK relationships?
- [ ] Using `prefetch_related()` for M2M/reverse FK?
- [ ] Using `only()` or `defer()` for large fields?
- [ ] Indexed fields used in filters?
- [ ] Using `exists()` instead of `count() > 0`?
- [ ] Using `bulk_create()` / `bulk_update()` for batches?

### Frontend Performance

```jsx
// BAD - Creating new function every render
<button onClick={() => handleClick(id)}>

// GOOD - Memoized callback
const handleButtonClick = useCallback(() => handleClick(id), [id]);

// BAD - Missing dependency
useEffect(() => {
    fetchData(userId);
}, []);  // userId not in deps

// GOOD - Complete deps
useEffect(() => {
    fetchData(userId);
}, [userId]);

// BAD - Large bundle import
import _ from 'lodash';

// GOOD - Tree-shakeable import
import debounce from 'lodash/debounce';
```

### Performance Red Flags

- Large objects in state
- Missing pagination
- Synchronous blocking operations
- Unoptimized images
- Missing lazy loading
- Excessive re-renders
- Memory leaks (event listeners, intervals)

---

## Phase 3: Architecture Check

### Separation of Concerns

```python
# BAD - Business logic in view
class UserView(APIView):
    def post(self, request):
        # 50 lines of business logic...
        pass

# GOOD - Separated to service
class UserView(APIView):
    def post(self, request):
        return UserService.create_user(request.data)

class UserService:
    @staticmethod
    def create_user(data):
        # Business logic here
        pass
```

### Django Architecture Patterns

| Layer       | Responsibility               |
| ----------- | ---------------------------- |
| Views       | HTTP handling, serialization |
| Services    | Business logic               |
| Models      | Data access, validation      |
| Serializers | Data transformation          |
| Utils       | Reusable helpers             |

### React Architecture Patterns

| Layer      | Responsibility         |
| ---------- | ---------------------- |
| Pages      | Route-level components |
| Components | UI elements            |
| Hooks      | Reusable logic         |
| Actions    | State mutations        |
| Utils      | Pure functions         |

### Architecture Smells

- God objects (classes doing too much)
- Circular dependencies
- Leaky abstractions
- Tight coupling
- Missing interfaces
- Hardcoded values
- Feature envy (accessing other object's data)

---

## Phase 4: Code Quality

### Readability Checklist

- [ ] Clear, descriptive names?
- [ ] Functions do one thing?
- [ ] Reasonable function length (<30 lines)?
- [ ] Comments explain WHY, not WHAT?
- [ ] Consistent formatting?
- [ ] No magic numbers/strings?
- [ ] Error messages are helpful?

### DRY Violations

```python
# BAD - Repeated logic
def get_active_users():
    return User.objects.filter(is_active=True, is_deleted=False)

def get_active_admins():
    return User.objects.filter(is_active=True, is_deleted=False, is_admin=True)

# GOOD - Reusable base
def get_active_users(queryset=None):
    qs = queryset or User.objects.all()
    return qs.filter(is_active=True, is_deleted=False)

def get_active_admins():
    return get_active_users().filter(is_admin=True)
```

### Error Handling

```python
# BAD - Swallowing exceptions
try:
    do_something()
except:
    pass

# GOOD - Specific handling
try:
    do_something()
except SpecificError as e:
    logger.error(f"Failed to do something: {e}")
    raise

# BAD - Generic error message
raise ValueError("Error")

# GOOD - Helpful error
raise ValueError(f"User {user_id} not found in organization {org_id}")
```

### Testing Considerations

- Are edge cases covered?
- Are error paths tested?
- Is test data realistic?
- Are tests independent?
- Do tests verify behavior, not implementation?

---

## Review Output Template

```markdown
## Code Review: [Component/PR Name]

### Summary

[1-2 sentence overview of findings]

### Security Issues

| Severity                 | Issue | Location  | Recommendation |
| ------------------------ | ----- | --------- | -------------- |
| Critical/High/Medium/Low | ...   | file:line | ...            |

### Performance Concerns

- [ ] [Issue] - [Impact] - [Fix]

### Architecture Notes

- [Observation and recommendation]

### Code Quality

- [Specific improvement suggestions]

### Positive Highlights

- [Good patterns observed]

### Action Items

1. [ ] [Must fix before merge]
2. [ ] [Should fix]
3. [ ] [Nice to have]
```

---

## Quick Review Commands

### Find Common Issues

```bash
# Find TODO/FIXME comments
grep -rn "TODO\|FIXME\|XXX\|HACK" --include="*.py" --include="*.js"

# Find console.log statements
grep -rn "console.log" --include="*.js" --include="*.jsx"

# Find hardcoded URLs
grep -rn "http://\|https://" --include="*.py" --include="*.js" | grep -v node_modules

# Find potential SQL injection
grep -rn "raw(\|execute(" --include="*.py"
```

### Django-Specific

```bash
# Find missing migrations
python manage.py makemigrations --dry-run

# Check for issues
python manage.py check --deploy

# Find N+1 queries (in debug)
# Install django-debug-toolbar and check SQL panel
```

---

## Critical Rules

### DO

- Start with security (highest impact)
- Provide specific line references
- Suggest fixes, not just identify problems
- Note positive patterns too
- Consider context and constraints
- Prioritize findings (Critical → Low)

### DON'T

- Nitpick style when logic is wrong
- Ignore security for "quick" fixes
- Review without understanding context
- Make changes without explanation
- Block on subjective preferences

---

## Severity Levels

| Level        | Criteria                               | Action       |
| ------------ | -------------------------------------- | ------------ |
| **Critical** | Security vulnerability, data loss risk | Block merge  |
| **High**     | Significant bug, performance issue     | Must fix     |
| **Medium**   | Code smell, maintainability issue      | Should fix   |
| **Low**      | Style, minor improvement               | Nice to have |

---

_A good review is teaching, not criticism. Help the author grow while catching real issues._
