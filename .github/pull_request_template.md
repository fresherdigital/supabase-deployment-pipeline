# Pull Request

## 📝 Description

Brief description of changes and motivation behind them.

Fixes # (issue number)

## 🏗️ Type of Change

- [ ] Bug fix (non-breaking change which fixes an issue)
- [ ] New feature (non-breaking change which adds functionality)
- [ ] Breaking change (fix or feature that would cause existing functionality to not work as expected)
- [ ] Documentation update
- [ ] Security enhancement
- [ ] Performance improvement
- [ ] Code refactoring

## 🧪 Testing

- [ ] I have tested these changes locally
- [ ] I have added tests that prove my fix is effective or that my feature works
- [ ] New and existing unit tests pass locally with my changes
- [ ] I have tested against multiple environments (dev, staging)

### Test Evidence
```bash
# Include relevant test results or screenshots
```

## 🔐 Security Checklist

- [ ] No hardcoded secrets or credentials
- [ ] No sensitive information in logs
- [ ] Input validation implemented where applicable
- [ ] Authentication/authorization properly handled
- [ ] Dependencies are up to date and secure
- [ ] Code follows security best practices

## 🌿 Git & Supabase Branch Alignment

- [ ] Git branch follows naming convention (`feature/`, `hotfix/`, etc.)
- [ ] Corresponding Supabase branch created (if needed)
- [ ] Branch mapping documented in PR description
- [ ] Migration files validated (if applicable)

### Branch Mapping
| Git Branch | Supabase Branch | Purpose |
|------------|-----------------|---------|
| `feature/xyz` | `preview/xyz` | Feature development |

## 📋 Configuration Changes

- [ ] No configuration changes
- [ ] Configuration changes are backward compatible
- [ ] Environment variables documented
- [ ] Example configurations updated

### Changed Files
- [ ] `.env.example` updated
- [ ] `config/` files modified
- [ ] Documentation reflects config changes

## 📚 Documentation

- [ ] Code is self-documenting with clear variable/function names
- [ ] Complex logic is commented
- [ ] README updated (if needed)
- [ ] API documentation updated (if applicable)
- [ ] Examples provided for new features

## 🚀 Deployment Considerations

- [ ] Changes are deployable without downtime
- [ ] Database migrations are included (if needed)
- [ ] Rollback plan available
- [ ] Performance impact considered

### Migration Details (if applicable)
- [ ] Migration tested locally
- [ ] Migration follows naming convention
- [ ] Migration is reversible
- [ ] Data backup strategy confirmed

## ✅ Code Quality

- [ ] Code follows existing style guidelines
- [ ] Code has been linted
- [ ] Code has been formatted
- [ ] No debugging code or console.logs left
- [ ] Error handling is appropriate

## 👥 Review Requirements

- [ ] Requires security review (for security-related changes)
- [ ] Requires architecture review (for major changes)
- [ ] Ready for standard code review

### Special Instructions for Reviewers
<!-- Any specific areas you'd like reviewers to focus on -->

## 📸 Screenshots (if applicable)

<!-- Include before/after screenshots for UI changes -->

## 🔗 Related Issues

- Closes #
- Related to #
- Depends on #

## 📋 Post-Merge Tasks

- [ ] Delete feature branch after merge
- [ ] Update related documentation
- [ ] Notify stakeholders of changes
- [ ] Monitor deployment for issues

---

## Reviewer Checklist (for reviewers)

- [ ] Code follows project conventions
- [ ] Security considerations reviewed
- [ ] Tests are adequate
- [ ] Documentation is sufficient
- [ ] Branch protection rules satisfied