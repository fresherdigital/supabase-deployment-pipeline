# 🚀 Quick Start Guide: Enterprise SDLC in Warp

> **Get up and running with the enterprise SDLC system in 15 minutes!**

## 🎯 **What You Just Created**

You now have a complete enterprise-grade SDLC system that includes:
- **Intelligent AI agents** for each role (architect, developer, security, etc.)
- **Automated workflows** that trigger based on code changes
- **Multi-tenant deployment pipelines** with proper isolation
- **External tool integrations** (Jira, Slack, DataDog, etc.)
- **Comprehensive training materials** for your team

## ⚡ **Step 1: Upload to Warp Drive (5 minutes)**

### 1.1 Access Warp Drive
```bash
# Open Warp and access Warp Drive
# Method 1: Use Command Palette
# Press Cmd+Shift+P → Search "Open Warp Drive"

# Method 2: Click the Warp Drive icon (top-right corner)
```

### 1.2 Upload Components
Follow the instructions in `warp-components/UPLOAD_TO_WARP_DRIVE.md`:

1. **Upload Rules** (Most Important First)
   - Go to **Personal > Rules**
   - Click **"Create New Rule"**
   - Title: `Enterprise SDLC Agent Rules`
   - Copy content from `warp-components/rules/enterprise-sdlc-agent-rules.md`
   - Save the rule

2. **Upload Environment Variables**
   - Go to **Personal > Environment Variables**
   - Click **"New Personal Environment Variables"**
   - Copy content from `warp-components/environment-variables/global-enterprise-config.yaml`
   - Save as `Global Enterprise Config`

3. **Upload Notebooks**
   - Go to **Personal > Notebooks**
   - Click **"New Personal Notebook"**
   - Copy content from `warp-components/notebooks/getting-started-enterprise-sdlc.md`
   - Save as `Enterprise SDLC Getting Started`

4. **Upload Workflows**
   - Go to **Personal > Workflows**
   - Click **"New Personal Workflow"**
   - Copy content from `warp-components/workflows/enterprise-sdlc-orchestrator.yaml`
   - Save as `Enterprise SDLC Orchestrator`

5. **Upload Prompts**
   - Go to **Personal > Prompts**
   - Create prompts from files in `warp-components/prompts/`

## ⚙️ **Step 2: Configure Agent Profiles (3 minutes)**

### 2.1 Access Agent Settings
```bash
# Go to Settings > AI > Agents
# Or use Cmd+, then navigate to AI > Agents
```

### 2.2 Create Role-Based Profiles

Create these agent profiles based on your role:

#### **Solutions Architect Profile**
```
Profile Name: "Enterprise Solutions Architect"
Permissions:
  - Reading files: Always Allow
  - Executing commands: Prompt for confirmation
  - Writing files: Prompt for confirmation
  - Creating plans: Always Allow
  - MCP servers: Always Allow

Command Allowlist:
  - terraform plan
  - terraform validate
  - kubectl get *
  - supabase status
  - git log --graph
```

#### **Security Specialist Profile**
```
Profile Name: "Enterprise Security Specialist"  
Permissions:
  - Reading files: Always Allow
  - Security scanning: Always Allow
  - Executing commands: Prompt for confirmation
  - Vulnerability assessment: Always Allow

Command Allowlist:
  - snyk *
  - sonarqube *
  - owasp-zap *
  - ./scripts/security-scan.sh
```

#### **Developer Profile**
```
Profile Name: "Enterprise Developer"
Permissions:
  - Reading files: Always Allow
  - Writing files: Always Allow
  - Executing commands: Let agent decide
  - Package management: Let agent decide

Command Allowlist:
  - npm *
  - git *
  - supabase *
  - ./scripts/*.sh --help
```

## 🧪 **Step 3: Test the System (5 minutes)**

### 3.1 Test Agent Rules
```bash
# Ask your agent about Git vs Supabase branches
# This should trigger the dual-branch awareness rules
```

Try this prompt in Warp:
> "I want to deploy my feature branch to the main database"

**Expected Response**: The agent should clarify the difference between Git branches and Supabase branches and warn about production safety.

### 3.2 Run the Getting Started Notebook
1. Open the "Enterprise SDLC Getting Started" notebook in Warp Drive
2. Run the executable commands in the notebook
3. Verify system validation passes

### 3.3 Test Workflow Triggers
```bash
# Make a test code change
echo "// Test change for SDLC workflow" >> test-file.js
git add test-file.js
git commit -m "feat(test): trigger enterprise SDLC workflow"

# The system should analyze the change and suggest appropriate workflows
```

## 🔧 **Step 4: Customize for Your Project (2 minutes)**

### 4.1 Update Environment Variables
Edit the Global Enterprise Config in Warp Drive:
```yaml
variables:
  ENTERPRISE_NAME: "Your Company Name"
  ENTERPRISE_ID: "your-company-id"
  DEPLOYMENT_REGION: "us-west-2"  # Your preferred region
```

### 4.2 Configure Your Tenants
Create tenant-specific environment variables:
```yaml
# Example: Client Health Tenant
TENANT_ID: "client-health"
TENANT_NAME: "Client Health Platform"
TENANT_TIER: "premium"
```

## 🌟 **Step 5: Start Using Enterprise Workflows**

### 5.1 Daily Development Workflow
```bash
# 1. Start new feature
git checkout -b feature/user-dashboard

# 2. Agent automatically:
#    - Creates Supabase preview branch
#    - Sets up isolated environment
#    - Assigns appropriate specialists

# 3. Make your changes
# 4. Commit with proper message format
git commit -m "feat(dashboard): add user analytics widget"

# 5. System automatically triggers:
#    - Code analysis
#    - Security scanning
#    - Appropriate specialist reviews
```

### 5.2 Common Agent Interactions
```bash
# Ask for architecture review
> "Review this code change for scalability across multiple tenants"

# Request security assessment
> "Scan this authentication code for security vulnerabilities"

# Get deployment guidance
> "Help me deploy this feature safely to staging environment"

# Request performance analysis
> "Analyze the performance impact of this database query"
```

## 📁 **Using in Other Projects**

### Option 1: Copy Project Template
```bash
# Navigate to your new project
cd /path/to/new-project

# Copy the template
cp -r /path/to/supabase-deployment-pipeline/project-template/* ./

# Run setup
./setup-project.sh
```

### Option 2: Manual Setup
```bash
# Copy Warp components to new project
cp -r /path/to/supabase-deployment-pipeline/warp-components ./

# Upload to Warp Drive (same process as Step 1)
# Configure for your project-specific needs
```

### Option 3: Create Shared Warp Drive Team
1. Go to Warp Drive → Team
2. Create "Enterprise SDLC" team
3. Upload all components to team space
4. Share with all projects and team members

## 🎓 **Next Steps**

### For Team Leaders
1. **Set up MCP integrations** with your existing tools (Jira, Slack, etc.)
2. **Configure CI/CD integration** with your existing pipelines
3. **Train your team** using the comprehensive training materials
4. **Customize workflows** for your specific requirements

### For Developers
1. **Complete role-specific training** (see Training Materials)
2. **Practice with the getting started notebook**
3. **Join your team's Slack channels** for workflow notifications
4. **Start using enterprise workflows** in your daily development

### For DevOps Teams
1. **Set up environment provisioning** automation
2. **Configure monitoring integrations** (DataDog, New Relic, etc.)
3. **Implement secrets management** with your Vault/AWS Secrets Manager
4. **Set up automated testing** pipelines

## 🔍 **Troubleshooting**

### Common Issues

**Issue**: "Agent not following enterprise rules"
```bash
# Solution: Verify rules are uploaded and active
# Go to Settings > AI > Knowledge > Manage Rules
# Ensure "Enterprise SDLC Agent Rules" is active
```

**Issue**: "Workflows not triggering automatically"
```bash
# Solution: Check environment variables are set
# Verify Global Enterprise Config is uploaded to Warp Drive
# Check agent profile permissions
```

**Issue**: "Multi-tenant context not working"
```bash
# Solution: Ensure tenant environment variables are configured
# Verify tenant-specific configuration files exist
# Check database connection strings include tenant context
```

### Getting Help

**Support Channels**:
- **Documentation**: All `.md` files in `warp-enterprise/`
- **Training Materials**: `warp-enterprise/TRAINING_MATERIALS.md`
- **Architecture Guide**: `warp-enterprise/ENTERPRISE_WORKFLOW_ARCHITECTURE.md`
- **Warp Documentation**: https://docs.warp.dev

## ✅ **Success Checklist**

- [ ] Enterprise SDLC rules uploaded and active in Warp Drive
- [ ] Agent profiles configured for your role
- [ ] Getting started notebook running successfully
- [ ] Test workflow triggered by code change
- [ ] Agent demonstrates dual-branch awareness
- [ ] Environment variables configured for your project
- [ ] Team members have access to shared Warp Drive components

## 🎉 **Congratulations!**

You now have a fully functional enterprise-grade SDLC system powered by Warp Drive! 

**Your development workflow is now:**
- **Automated**: Intelligent routing based on code changes
- **Secure**: Built-in security scanning and compliance
- **Scalable**: Multi-tenant architecture ready
- **Collaborative**: Role-based specialist coordination
- **Observable**: Comprehensive monitoring and reporting

**Start developing with enterprise-grade confidence!** 🚀