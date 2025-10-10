# Setting Up Warp AI Agent Rules

This guide will help you configure Warp to automatically apply the AI Agent Rules to all agents working in your development environment.

## 📋 **Quick Setup**

### 1. **Add as Warp Rule**

Access Warp Rules using any of these methods:
- **Command Palette**: `Cmd+Shift+P` → Search for "Open AI Rules"
- **Menu Bar**: `AI > Open Rules`
- **Settings**: `Settings > AI > Knowledge > Manage Rules`
- **Warp Drive**: Personal > Rules

### 2. **Create New Rule**

1. Click **"Create New Rule"**
2. **Title**: `Git & Supabase Deployment Pipeline Agent`
3. **Description**: `Critical safety and workflow rules for Git and Supabase operations`
4. **Rule Content**: Copy the entire content from `WARP_AI_AGENT_RULES.md`

### 3. **Rule Configuration**

**Scope Settings:**
- ✅ **Apply to all conversations** (recommended)
- ✅ **Active by default**
- 🎯 **Target directories**: `/Users/warlerou/PGA_SSD_Backup/BD_Dev/`

**Trigger Conditions:**
- Keywords: `git`, `supabase`, `branch`, `deploy`, `migration`, `commit`
- File patterns: `*.sh`, `*.sql`, `.gitignore`, `*.env.example`
- Commands: Any git or supabase CLI commands

## 🔧 **Agent Profile Setup**

### 1. **Create Development Profile**

Go to `Settings > AI > Agents`:

**Profile Name**: `Deployment Pipeline Agent`

**Permissions Configuration:**
```
Reading files: Always Allow
Creating plans: Let the agent decide
Executing commands: Always prompt for confirmation
Writing files: Always prompt for confirmation
MCP servers: Let the agent decide
```

**Command Allowlist:**
```bash
git status
git branch
git log
supabase branches list
supabase status
pwd
ls -la
cat
./scripts/*.sh --help
```

**Command Denylist:**
```bash
git push --force
git reset --hard
supabase branches delete main
supabase branches delete staging
rm -rf
sudo *
```

### 2. **Create Production Profile**

**Profile Name**: `Production Safe Agent`

**Permissions Configuration:**
```
Reading files: Always Allow
Creating plans: Always prompt for confirmation
Executing commands: Always prompt for confirmation
Writing files: Always prompt for confirmation
MCP servers: Always prompt for confirmation
```

**Additional Restrictions:**
- ❌ Never allow production branch operations
- ❌ Never allow force operations
- ❌ Never allow data deletion commands

## 🎯 **Usage Instructions**

### 1. **Activating Rules**

The rules will automatically activate when:
- Working in target directories
- Using git or supabase keywords
- Executing relevant commands

### 2. **Switching Profiles**

- Click the **profile icon** in Warp's input area
- Select appropriate profile based on environment:
  - **Deployment Pipeline Agent**: For development work
  - **Production Safe Agent**: For production environments

### 3. **Verifying Rule Application**

Look for **"References"** or **"Derived from"** section in AI responses to confirm rules are being applied.

## 🚨 **Rule Content Summary**

The rule includes:

### Critical Safety Rules:
- ✅ Dual-branch awareness (Git vs Supabase)
- ✅ Production environment protection
- ✅ Environment context awareness

### Workflow Enforcement:
- ✅ Commit message standards
- ✅ Branch naming conventions
- ✅ Pre-command validation checklists

### Prohibited Actions:
- ❌ Force pushes without confirmation
- ❌ Production branch operations
- ❌ Committing secrets or credentials

### Required Patterns:
- ✅ Feature workflow (Git + Supabase setup)
- ✅ Testing procedures
- ✅ Cleanup processes

## 🔄 **Rule Updates**

To update the rules:

1. **Edit** the rule in Warp Rules interface
2. **Copy updated content** from `WARP_AI_AGENT_RULES.md`
3. **Save changes**
4. **Test** with a simple git command to verify

## 📊 **Verification Commands**

Test that rules are working:

```bash
# This should trigger rule application
"Help me create a new feature branch"

# Should show validation warnings
"Deploy this to main branch"

# Should clarify branch types
"List all branches"
```

## ⚡ **Quick Reference**

### Rule Activation Keywords:
- `git`, `supabase`, `branch`, `deploy`, `commit`, `migration`
- `feature`, `hotfix`, `staging`, `production`, `main`
- `push`, `pull`, `merge`, `rebase`, `clone`

### Expected Behavior:
- **Pre-command validation** before any git/supabase operation
- **Branch type clarification** when ambiguous
- **Safety warnings** for risky operations
- **Workflow suggestions** following established patterns

---

> **💡 Pro Tip**: Start with the "Deployment Pipeline Agent" profile for regular work, and switch to "Production Safe Agent" when working on production systems.

> **🔒 Security**: These rules prevent common mistakes that could affect production environments or compromise code quality.