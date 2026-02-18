# Example Goose AI Attribution Commits

This file shows examples of commits with proper Goose AI attribution.

## Example 1: Feature Addition

**Command:**
```bash
gc-goose "feat: Add user authentication with JWT tokens"
```

**Resulting commit message:**
```
feat: Add user authentication with JWT tokens

Co-authored-by: Goose <goose@block.xyz>
Ai-assisted: true
```

## Example 2: Bug Fix

**Command:**
```bash
gc-goose "fix: Resolve database connection timeout issue

- Increase connection timeout from 5s to 30s
- Add retry logic for failed connections
- Update error handling for connection failures"
```

**Resulting commit message:**
```
fix: Resolve database connection timeout issue

- Increase connection timeout from 5s to 30s
- Add retry logic for failed connections
- Update error handling for connection failures

Co-authored-by: Goose <goose@block.xyz>
Ai-assisted: true
```

## Example 3: Documentation Update

**Command:**
```bash
gc-goose "docs: Update API documentation with new endpoints

- Add authentication endpoint documentation
- Include request/response examples
- Update rate limiting information"
```

**Resulting commit message:**
```
docs: Update API documentation with new endpoints

- Add authentication endpoint documentation
- Include request/response examples
- Update rate limiting information

Co-authored-by: Goose <goose@block.xyz>
Ai-assisted: true
```

## Example 4: Refactoring

**Command:**
```bash
gc-goose "refactor: Extract user service into separate module

- Move user-related functions to user-service.js
- Update imports across the codebase
- Add comprehensive unit tests for user service
- Maintain backward compatibility"
```

**Resulting commit message:**
```
refactor: Extract user service into separate module

- Move user-related functions to user-service.js
- Update imports across the codebase
- Add comprehensive unit tests for user service
- Maintain backward compatibility

Co-authored-by: Goose <goose@block.xyz>
Ai-assisted: true
```

## Example 5: Amending a Commit

**Command:**
```bash
gca-goose "feat: Add user authentication with JWT tokens (updated)

- Implement JWT token generation and validation
- Add middleware for protected routes
- Include refresh token functionality
- Add comprehensive error handling"
```

**Resulting commit message:**
```
feat: Add user authentication with JWT tokens (updated)

- Implement JWT token generation and validation
- Add middleware for protected routes
- Include refresh token functionality
- Add comprehensive error handling

Co-authored-by: Goose <goose@block.xyz>
Ai-assisted: true
```

## Verification Commands

After making a commit, verify the attribution:

```bash
# Show the last commit message
git log -1 --pretty=format:"%B"

# Show last commit with Goose helper
show-goose-commit

# Check if attribution is present
git log -1 --pretty=format:"%B" | grep -E "(Co-authored-by: Goose|Ai-assisted: true)"
```

## Best Practices

1. **Use descriptive commit messages** - The AI attribution doesn't replace good commit hygiene
2. **Include bullet points** for complex changes
3. **Follow conventional commits** format when possible (feat:, fix:, docs:, etc.)
4. **Verify attribution** after committing to ensure it was added correctly
5. **Use gc-goose consistently** when working with Goose AI assistance
