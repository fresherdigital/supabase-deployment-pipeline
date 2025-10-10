# Git Project Management Best Practices

## 📋 **Core Principles**

### 1. **Commit Philosophy**
- **Atomic Commits**: Each commit should represent a single, complete change
- **Logical Units**: Group related changes together, separate unrelated ones
- **Functional Commits**: Each commit should leave the codebase in a working state
- **Reversible Changes**: Each commit should be safely revertable without breaking functionality

### 2. **Quality Gates**
- **Test Before Commit**: Ensure code works before committing
- **Review Before Push**: Self-review changes before pushing to remote
- **Clean History**: Maintain a readable and logical git history
- **Documentation**: Keep documentation in sync with code changes

---

## 🏷️ **Commit Message Standards**

### Format
```
<type>(<scope>): <description>

[optional body]

[optional footer(s)]
```

### Types
- **feat**: New features or functionality
- **fix**: Bug fixes
- **docs**: Documentation changes only
- **style**: Code style changes (formatting, missing semi-colons, etc.)
- **refactor**: Code changes that neither fix bugs nor add features
- **test**: Adding or updating tests
- **chore**: Build process, dependency updates, tooling changes
- **perf**: Performance improvements
- **ci**: CI/CD configuration changes
- **config**: Configuration file changes

### Examples
```bash
feat(migration): add parameterized migration extraction
fix(validation): resolve SQL syntax validation edge case
docs(readme): update getting started documentation
refactor(utils): consolidate logging functions
test(deploy): add unit tests for deployment script
chore(deps): update Supabase CLI to v1.100.0
```

### Commit Message Rules
1. **Limit first line to 72 characters**
2. **Use imperative mood**: "Add feature" not "Added feature"
3. **Capitalize first letter** of description
4. **No period at end** of first line
5. **Include body for complex changes** explaining what and why
6. **Reference issues/PRs** in footer when relevant

---

## 🌿 **Git Branching Strategy**

### ⚠️ **Critical Distinction: Git Branches vs Supabase Branches**

**This project deals with TWO types of branches - DO NOT CONFUSE THEM:**

#### 🔧 **Git Branches** (Code Versioning)
- **Purpose**: Manage code changes and features in the deployment pipeline
- **Lifecycle**: Created, worked on, merged, deleted
- **Examples**: `feature/migration-validation`, `hotfix/sql-parsing`
- **Tools**: `git checkout`, `git merge`, `git rebase`

#### 🌿 **Supabase Branches** (Database Environments)
- **Purpose**: Manage database schema and environments
- **Lifecycle**: Created, deployed to, potentially long-lived
- **Examples**: `main`, `staging`, `preview/new-feature`
- **Tools**: `supabase branches create`, `supabase branches list`

### Git Branch Types
```
main                    # Production-ready pipeline code
develop                 # Integration branch for pipeline features  
feature/<name>          # New pipeline features
hotfix/<name>           # Urgent pipeline fixes
release/<version>       # Pipeline release preparation
docs/<name>             # Documentation updates
config/<name>           # Configuration template changes
supabase/<name>         # Supabase-specific integrations
```

### Naming Conventions
- **Use lowercase with hyphens**: `feature/migration-validation`
- **Be descriptive**: `feature/supabase-branch-integration`
- **Include issue number**: `fix/123-sql-validation-error`
- **Keep reasonable length**: < 50 characters when possible

### 🔄 **Git vs Supabase Branch Relationship**

#### **Mapping Strategy**

| Git Branch | Supabase Branch | Purpose | Lifecycle |
|------------|-----------------|---------|----------|
| `main` | `main` | Production pipeline → Production DB | Long-lived |
| `develop` | `staging` | Development pipeline → Staging DB | Long-lived |
| `feature/x` | `preview/x` | Feature pipeline → Preview DB | Short-lived |
| `hotfix/x` | `hotfix/x` | Hotfix pipeline → Hotfix DB | Short-lived |

#### **Workflow Integration**

```mermaid
graph TD
    A[Git: feature/new-migration] --> B[Supabase: preview/new-migration]
    C[Git: develop] --> D[Supabase: staging] 
    E[Git: main] --> F[Supabase: main]
    
    B --> G[Test migrations in preview]
    G --> H[Merge Git feature to develop]
    H --> I[Deploy to Supabase staging]
    I --> J[Merge Git develop to main]
    J --> K[Deploy to Supabase main]
```

### Git Branch Lifecycle
```bash
# 1. Create Git feature branch from develop
git checkout develop
git pull origin develop
git checkout -b feature/new-migration-system

# 2. Create corresponding Supabase branch (via our scripts)
./scripts/manage-branches.sh create --branch "preview/new-migration-system"

# 3. Work on pipeline feature with atomic commits
git add -A
git commit -m "feat(migration): implement batch processing support"

# 4. Test pipeline changes against Supabase preview branch
./scripts/deploy.sh --env dev --branch "preview/new-migration-system"

# 5. Keep Git branch updated with develop
git checkout develop
git pull origin develop
git checkout feature/new-migration-system
git rebase develop

# 6. Push Git branch to remote
git push origin feature/new-migration-system

# 7. Create Pull Request for pipeline code review
# 8. After approval, merge Git branch to develop
# 9. Deploy updated pipeline to Supabase staging
# 10. Clean up both Git and Supabase branches
git branch -d feature/new-migration-system
./scripts/manage-branches.sh delete --branch "preview/new-migration-system"
```

### 🚨 **Critical Rules for Dual-Branch Management**

1. **Naming Consistency**: Git branch `feature/x` → Supabase branch `preview/x`
2. **Lifecycle Sync**: Create/delete Git and Supabase branches together
3. **Testing Isolation**: Each Git feature branch tests against its own Supabase branch
4. **Environment Protection**: Never deploy Git feature branches to production Supabase environments
5. **Clean Up Both**: Always clean up both Git and Supabase branches after merge

---

## 📊 **Supabase Branch Management**

### Supabase Branch Types
```
main                    # Production database (matches production data)
staging                 # Staging database (production-like data)
preview/<git-feature>   # Feature preview (test data)
hotfix/<issue>          # Hotfix testing (production copy)
dev                     # General development (synthetic data)
```

### Supabase Branch Lifecycle
```bash
# List current Supabase branches
supabase branches list

# Create preview branch for feature development
supabase branches create preview/new-feature

# Deploy migrations to preview branch
supabase db push --branch preview/new-feature

# Sync data to preview branch (if needed)
./scripts/sync-data.sh --from staging --to preview/new-feature --mask-pii

# Test application against preview branch
export SUPABASE_BRANCH="preview/new-feature"
npm test

# Delete preview branch when feature is merged
supabase branches delete preview/new-feature
```

### 🔐 **Branch Permission Strategy**

| Supabase Branch | Write Access | Data Source | Purpose |
|-----------------|--------------|-------------|----------|
| `main` | Production only | Live data | Customer-facing |
| `staging` | Approved deploys | Prod copy (masked) | Pre-production testing |
| `preview/*` | Feature developers | Test data | Feature development |
| `hotfix/*` | Hotfix team | Prod copy | Emergency fixes |
| `dev` | All developers | Synthetic data | General development |

---

## 🔄 **Workflow Standards**

### Daily Workflow
1. **Start of day**: `git pull origin main && git pull origin develop`
2. **Before new work**: Create feature branch from latest develop
3. **During work**: Make atomic commits frequently
4. **End of day**: Push work to remote feature branch
5. **Before PR**: Rebase on latest develop, squash if needed

### Pre-Commit Checklist
- [ ] Code works and tests pass
- [ ] No debug code or temporary files
- [ ] Documentation updated if needed
- [ ] Commit message follows standards
- [ ] Related files included in commit
- [ ] No secrets or sensitive data

### Pre-Push Checklist
- [ ] All commits are atomic and logical
- [ ] Branch is up to date with base branch
- [ ] No merge conflicts
- [ ] CI/CD will pass (if applicable)
- [ ] Ready for code review

---

## 📁 **File Management**

### What to Commit
- ✅ Source code files
- ✅ Configuration templates (.example files)
- ✅ Documentation (README, guides)
- ✅ Scripts and automation
- ✅ Test files
- ✅ CI/CD configurations

### What NOT to Commit
- ❌ Actual configuration files (.env, secrets)
- ❌ Build artifacts and compiled files
- ❌ Temporary files and logs
- ❌ IDE-specific files (.vscode/, .idea/)
- ❌ OS-specific files (.DS_Store, Thumbs.db)
- ❌ Node modules or dependencies
- ❌ Personal notes or scratch files

### .gitignore Management
```bash
# Environment and secrets
*.env
!*.env.example
.env.local
secrets/

# Generated files
*.log
*.tmp
build/
dist/
output/

# IDE and OS
.vscode/
.idea/
*.swp
*.swo
.DS_Store
Thumbs.db

# Project-specific
original-migrations/
backups/
analysis/*.log
analysis/*.tmp
test-data/
```

---

## 🔍 **Code Review Standards**

### Before Creating PR
- [ ] Feature is complete and tested
- [ ] Code is self-documented
- [ ] No TODO comments for core functionality
- [ ] Performance implications considered
- [ ] Security implications reviewed

### PR Description Template
```markdown
## Description
Brief description of changes

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update

## Testing
- [ ] Unit tests pass
- [ ] Integration tests pass
- [ ] Manual testing completed

## Checklist
- [ ] Code follows project standards
- [ ] Self-review completed
- [ ] Documentation updated
- [ ] No secrets in code
```

### Review Guidelines
1. **Focus on logic and architecture** not style
2. **Be constructive** in feedback
3. **Test suggestions** when possible
4. **Consider maintainability** and future changes
5. **Approve only when confident** in changes

---

## 🚀 **Release Management**

### Version Numbering (Semantic Versioning)
```
MAJOR.MINOR.PATCH
```
- **MAJOR**: Breaking changes
- **MINOR**: New features (backward compatible)
- **PATCH**: Bug fixes (backward compatible)

### Release Process
```bash
# 1. Create release branch
git checkout develop
git pull origin develop
git checkout -b release/1.2.0

# 2. Update version numbers and changelog
# 3. Test release candidate
# 4. Fix any issues with hotfix commits
# 5. Merge to main and tag
git checkout main
git merge release/1.2.0
git tag -a v1.2.0 -m "Release version 1.2.0"
git push origin main --tags

# 6. Merge back to develop
git checkout develop
git merge main
git push origin develop

# 7. Delete release branch
git branch -d release/1.2.0
git push origin --delete release/1.2.0
```

---

## 🛡️ **Security Best Practices**

### Secrets Management
- **Never commit secrets** to git
- **Use .env.example** templates for configuration
- **Rotate secrets** if accidentally committed
- **Use git-secrets** or similar tools for prevention

### Sensitive Data
- **Review diffs** before committing
- **Use .gitignore** extensively
- **Be cautious** with database dumps
- **Sanitize logs** and debug output

### Emergency Response
```bash
# If secrets are committed:
# 1. Rotate the compromised secrets immediately
# 2. Remove from history (if possible)
git filter-branch --force --index-filter \
  'git rm --cached --ignore-unmatch path/to/secret/file' \
  --prune-empty --tag-name-filter cat -- --all

# 3. Force push (DANGEROUS - coordinate with team)
git push origin --force --all
git push origin --force --tags
```

---

## 📊 **Monitoring and Maintenance**

### Repository Health
- **Regular cleanup**: Remove merged branches
- **Monitor size**: Keep repository lean
- **Update dependencies**: Regular dependency updates
- **Archive old releases**: Remove outdated tags if needed

### Performance
```bash
# Check repository size
git count-objects -vH

# Cleanup repository
git gc --prune=now
git remote prune origin

# Remove local branches that are merged
git branch --merged | grep -v "\*\|main\|develop" | xargs -n 1 git branch -d
```

### Automation
- **Pre-commit hooks**: Enforce standards automatically
- **CI/CD integration**: Automated testing and deployment
- **Dependency scanning**: Security vulnerability checking
- **Code quality tools**: Linting, formatting, analysis

---

## 📊 **Practical Examples**

### ✅ **Correct Dual-Branch Workflow**

```bash
# Scenario: Adding new migration validation feature

# 1. Git: Create feature branch
git checkout develop
git checkout -b feature/migration-validation

# 2. Supabase: Create preview branch
./scripts/manage-branches.sh create --branch "preview/migration-validation"

# 3. Develop feature (Git commits)
git commit -m "feat(validation): add SQL syntax checking"
git commit -m "test(validation): add edge case tests"

# 4. Test feature (Supabase deployment)
./scripts/deploy.sh --env dev --branch "preview/migration-validation"
./scripts/test-sequence.sh --branch "preview/migration-validation"

# 5. Complete workflow
git push origin feature/migration-validation  # Git PR
# After review and merge:
git checkout develop && git branch -d feature/migration-validation
./scripts/manage-branches.sh delete --branch "preview/migration-validation"
```

### ❌ **Common Mistakes to Avoid**

```bash
# ❌ WRONG: Confusing Git and Supabase operations
git checkout preview/new-feature  # This is a Supabase branch name!

# ✅ CORRECT: Use Git branch, deploy to Supabase branch
git checkout feature/new-feature
./scripts/deploy.sh --branch "preview/new-feature"

# ❌ WRONG: Testing Git branch against wrong Supabase branch
git checkout feature/user-auth
./scripts/deploy.sh --branch "staging"  # Wrong environment!

# ✅ CORRECT: Test Git feature against matching Supabase preview
git checkout feature/user-auth  
./scripts/deploy.sh --branch "preview/user-auth"

# ❌ WRONG: Deleting only Git branch
git branch -d feature/completed-work
# Supabase branch still exists!

# ✅ CORRECT: Clean up both branches
git branch -d feature/completed-work
./scripts/manage-branches.sh delete --branch "preview/completed-work"
```

---

## 🎯 **Project-Specific Rules**

### Supabase Deployment Pipeline
1. **Dual-Branch Awareness**: Always consider both Git and Supabase branches
2. **Configuration First**: Always update config templates before code
3. **Branch Naming Consistency**: Git `feature/x` → Supabase `preview/x`
4. **Environment Safety**: Never deploy features to production Supabase branches
5. **Testing Isolation**: Each Git feature gets its own Supabase preview branch
6. **Clean Up Both**: Delete both Git and Supabase branches after merge
7. **Documentation**: Update README for any new parameters or features
8. **Backward Compatibility**: Maintain compatibility with existing configs

### Commit Scopes for This Project
- `config`: Configuration templates and examples
- `migration`: Migration-related scripts and functionality
- `deploy`: Deployment and environment management
- `validation`: Migration and configuration validation
- `docs`: Documentation and guides
- `ci`: CI/CD workflows and automation
- `utils`: Shared utilities and helper functions
- `supabase`: Supabase branch management and integration
- `workflow`: Dual-branch workflow improvements

---

## ⚡ **Quick Reference Commands**

### 🔧 **Git Commands**
```bash
# Setup new feature (Git side)
git checkout develop && git pull && git checkout -b feature/new-feature

# Commit with good message
git add -A && git commit -m "feat(migration): add batch processing support"

# Update branch with latest develop
git checkout develop && git pull && git checkout feature/new-feature && git rebase develop

# Clean merged Git branches
git branch --merged | grep -v "\*\|main\|develop" | xargs -n 1 git branch -d

# Undo last commit (keep changes)
git reset --soft HEAD~1

# Interactive rebase to clean up commits
git rebase -i HEAD~3
```

### 🌿 **Supabase Commands**
```bash
# List Supabase branches
supabase branches list

# Create Supabase preview branch for feature
supabase branches create preview/new-feature

# Deploy to specific Supabase branch
supabase db push --branch preview/new-feature

# Delete Supabase branch
supabase branches delete preview/new-feature

# Switch Supabase branch context
supabase branches switch preview/new-feature
```

### 🔄 **Dual-Branch Workflows**
```bash
# Complete feature setup (both Git and Supabase)
git checkout develop && git pull
git checkout -b feature/new-feature
./scripts/manage-branches.sh create --branch "preview/new-feature"

# Test feature against preview branch
./scripts/deploy.sh --env dev --branch "preview/new-feature"
./scripts/test-sequence.sh --branch "preview/new-feature"

# Complete cleanup (both Git and Supabase)
git checkout develop && git branch -d feature/new-feature
./scripts/manage-branches.sh delete --branch "preview/new-feature"

# Emergency: List and clean all preview branches
supabase branches list | grep "preview/" | awk '{print $1}' | xargs -I {} supabase branches delete {}
```

---

**Remember: Good git practices save time, prevent conflicts, and make collaboration smooth. When in doubt, commit more frequently with smaller, focused changes.**