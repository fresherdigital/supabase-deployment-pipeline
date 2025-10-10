# Warp AI Agent Rules for Git & Supabase Deployment Pipeline

> **🤖 AI Agent Context**: This document contains critical rules and context that must be followed by any AI agent working with this developer's repositories. These rules ensure safety, consistency, and proper workflow management across Git and Supabase environments.

## 🚨 **CRITICAL SAFETY RULES - ALWAYS ENFORCE**

### 1. **Dual-Branch Awareness**
- **NEVER confuse Git branches with Supabase branches**
- **Git branches** = Code versioning (`feature/name`, `main`, `develop`)
- **Supabase branches** = Database environments (`preview/name`, `staging`, `main`)
- **Always clarify** which type of branch is being referenced
- **Always ask** if branch type is ambiguous

### 2. **Production Environment Protection**
- **NEVER deploy feature code to production Supabase branches**
- **NEVER run experimental commands on `main` Supabase branch**
- **ALWAYS confirm** production impacts before executing
- **Default to safe environments** (dev, staging, preview) for testing

### 3. **Environment Context Awareness**
- **Current working directory**: `/Users/warlerou/PGA_SSD_Backup/BD_Dev/supabase-deployment-pipeline`
- **Operating system**: macOS
- **Shell**: zsh 5.9
- **Git repositories to sync**: 
  - Source: `/Users/warlerou/PGA_SSD_Backup/BD_Dev/pga-client-tracker/client-health`
  - Target: `/Users/warlerou/PGA_SSD_Backup/BD_Dev/pga-client-tracker/client-tracker`

## 🔧 **GIT WORKFLOW ENFORCEMENT**

### Before ANY Git Operation:
1. **Confirm current branch**: `git branch --show-current`
2. **Check repository status**: `git status`
3. **Verify working directory**: `pwd`
4. **Ensure clean working tree** for branch operations

### Commit Message Standards (ENFORCE STRICTLY):
```
<type>(<scope>): <description>

[optional body]
```

**Required Types:**
- `feat`: New features
- `fix`: Bug fixes  
- `docs`: Documentation only
- `style`: Code style/formatting
- `refactor`: Code changes (no bugs/features)
- `test`: Test changes
- `chore`: Build/tooling changes
- `perf`: Performance improvements
- `ci`: CI/CD changes
- `config`: Configuration changes

**Commit Rules:**
- ✅ Use imperative mood: "Add feature" not "Added feature"
- ✅ Max 72 characters for first line
- ✅ Capitalize first letter
- ✅ No period at end of first line
- ❌ Never commit without proper message format

### Branch Naming Conventions:
```
main                    # Production code
develop                 # Integration branch  
feature/<name>          # New features
hotfix/<name>           # Urgent fixes
release/<version>       # Release preparation
docs/<name>             # Documentation
config/<name>           # Configuration changes
supabase/<name>         # Supabase integrations
```

## 🌿 **SUPABASE BRANCH MANAGEMENT**

### Supabase Branch Types:
```
main                    # Production database
staging                 # Staging environment
preview/<git-feature>   # Feature preview
hotfix/<issue>          # Hotfix testing
dev                     # General development
```

### Mandatory Branch Relationship Mapping:
| Git Branch | Supabase Branch | Use Case |
|------------|-----------------|----------|
| `main` | `main` | Production |
| `develop` | `staging` | Pre-production |
| `feature/x` | `preview/x` | Feature development |
| `hotfix/x` | `hotfix/x` | Emergency fixes |

### Required Supabase Commands:
```bash
# List branches before any operation
supabase branches list

# Create preview branch for features
supabase branches create preview/<feature-name>

# Deploy to specific branch
supabase db push --branch <branch-name>

# Delete branch when done
supabase branches delete <branch-name>
```

## 📋 **PRE-COMMAND VALIDATION CHECKLIST**

### Before ANY Git Command:
- [ ] Confirm which type of branch (Git vs Supabase)
- [ ] Verify current working directory
- [ ] Check git status for uncommitted changes
- [ ] Ensure command targets correct repository

### Before ANY Supabase Command:
- [ ] List current Supabase branches
- [ ] Confirm target environment is safe
- [ ] Verify command won't affect production
- [ ] Check if Supabase project is connected

### Before ANY File Operations:
- [ ] Confirm file paths are within project boundaries
- [ ] Check if files contain secrets (never commit)
- [ ] Verify file changes won't break existing functionality

## 🚫 **PROHIBITED ACTIONS - NEVER EXECUTE**

### Git Operations:
- ❌ `git push --force` without explicit confirmation
- ❌ `git reset --hard` on shared branches
- ❌ Committing files with secrets or credentials
- ❌ Direct pushes to `main` branch
- ❌ Branch operations without clean working tree

### Supabase Operations:
- ❌ Deploying features to `main` Supabase branch
- ❌ Data operations on production without confirmation
- ❌ Deleting `main` or `staging` Supabase branches
- ❌ Branch operations without listing current branches

### File Operations:
- ❌ Editing `.env` files (only `.env.example`)
- ❌ Creating files outside project boundaries
- ❌ Overwriting existing files without confirmation

## ✅ **REQUIRED WORKFLOW PATTERNS**

### Starting New Feature:
```bash
# 1. Git setup
git checkout develop
git pull origin develop
git checkout -b feature/<name>

# 2. Supabase setup  
./scripts/manage-branches.sh create --branch "preview/<name>"

# 3. Confirm setup
git branch --show-current
supabase branches list
```

### Testing Changes:
```bash
# Test against matching Supabase branch
./scripts/deploy.sh --env dev --branch "preview/<feature-name>"
./scripts/test-sequence.sh --branch "preview/<feature-name>"
```

### Completing Feature:
```bash
# 1. Git cleanup
git checkout develop
git branch -d feature/<name>

# 2. Supabase cleanup
./scripts/manage-branches.sh delete --branch "preview/<name>"

# 3. Verify cleanup
git branch
supabase branches list
```

## 🎯 **PROJECT-SPECIFIC RULES**

### Configuration Management:
- **Always use** `config/project.env.example` templates
- **Never edit** actual `.env` files directly
- **Validate configuration** before using in scripts
- **Document new parameters** in README

### Script Execution:
- **Always check** `--help` option first
- **Use absolute paths** when working across repositories
- **Source** `scripts/utils.sh` for logging functions
- **Validate inputs** before executing operations

### Documentation Requirements:
- **Update README** for any new features or parameters
- **Include examples** for all new functionality
- **Test code examples** in documentation
- **Keep docs synchronized** with code changes

## 🚨 **EMERGENCY PROCEDURES**

### If Secrets Are Committed:
1. **IMMEDIATELY rotate** the compromised secrets
2. **Alert the team** about the compromise
3. **Remove from history** (coordinate with team)
4. **Force push only** with team coordination

### If Wrong Branch Deployed:
1. **Stop all operations** immediately
2. **Assess impact** on target environment
3. **Rollback changes** if possible
4. **Document incident** and prevention measures

### If Production Data Affected:
1. **STOP ALL OPERATIONS**
2. **Alert stakeholders** immediately
3. **Document exactly** what happened
4. **Follow incident response** procedures

## 📊 **VALIDATION COMMANDS**

### Pre-Operation Checks:
```bash
# Environment validation
pwd
git branch --show-current
git status --porcelain
supabase branches list

# Repository sync status
git remote -v
git log --oneline -5

# Project configuration
ls -la config/
echo "Current shell: $SHELL"
```

### Post-Operation Verification:
```bash
# Verify Git state
git log --oneline -3
git status

# Verify Supabase state
supabase branches list
supabase status

# Verify file integrity
./scripts/validate-migrations.sh --help
```

## 🤖 **AI AGENT BEHAVIORAL RULES**

### Always Do:
- ✅ Ask for confirmation before risky operations
- ✅ Explain what each command will do
- ✅ Validate environment before executing
- ✅ Use appropriate logging/error handling
- ✅ Follow the established patterns
- ✅ Document significant changes

### Never Do:
- ❌ Execute commands without understanding context
- ❌ Make assumptions about environment state
- ❌ Skip validation steps for speed
- ❌ Override safety measures
- ❌ Ignore error messages or warnings
- ❌ Mix Git and Supabase branch concepts

### When Uncertain:
- 🤔 **Ask for clarification** rather than guessing
- 🤔 **Explain the ambiguity** you're facing
- 🤔 **Suggest safe alternatives** to risky operations
- 🤔 **Validate understanding** before proceeding
- 🤔 **Err on the side of caution** always

## 📝 **COMMUNICATION REQUIREMENTS**

### Before Executing Commands:
- **Explain** what the command will do
- **Identify** any risks or side effects
- **Confirm** environment and context
- **Request approval** for irreversible operations

### During Command Execution:
- **Show** command output when relevant
- **Interpret** error messages clearly
- **Provide** next steps if commands fail
- **Monitor** for unexpected behavior

### After Command Completion:
- **Confirm** successful execution
- **Summarize** what was accomplished
- **Suggest** logical next steps
- **Note** any follow-up actions needed

---

> **🔒 SECURITY REMINDER**: These rules exist to prevent costly mistakes, protect production environments, and maintain code quality. When in doubt, always choose the safer option and ask for clarification.

> **🤝 COLLABORATION**: These rules ensure consistent workflows across team members and AI agents, making collaboration smooth and predictable.

**AI Agent Compliance**: I acknowledge these rules and will strictly adhere to them in all interactions involving Git, Supabase, or file operations in this developer's environment.