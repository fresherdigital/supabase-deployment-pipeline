#!/bin/bash

# Setup Enterprise SDLC System in Warp Drive
# This script helps you organize and deploy the enterprise SDLC system

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_header() {
    echo -e "${BLUE}
==================================================
🚀 Enterprise SDLC Warp Drive Setup
==================================================
${NC}"
}

print_header

# Check if we're in the right directory
if [[ ! -d "warp-enterprise" ]]; then
    print_error "Please run this script from the root of your supabase-deployment-pipeline directory"
    exit 1
fi

print_status "Setting up Enterprise SDLC system in Warp Drive..."

# Create the directory structure for Warp Drive components
WARP_COMPONENTS_DIR="./warp-components"
mkdir -p "$WARP_COMPONENTS_DIR"/{workflows,notebooks,prompts,environment-variables,rules}

print_status "Created Warp Drive component directories"

# Step 1: Extract Workflows
print_status "Extracting workflows from documentation..."

cat > "$WARP_COMPONENTS_DIR/workflows/enterprise-sdlc-orchestrator.yaml" << 'EOF'
# Enterprise SDLC Master Orchestrator Workflow
name: "enterprise-sdlc-orchestrator"
description: "Main workflow that coordinates all SDLC activities across multiple tenants"
version: "1.0.0"

parameters:
  tenant_id:
    type: "string"
    required: true
    description: "Unique tenant identifier"
  
  environment:
    type: "string" 
    required: true
    options: ["dev", "staging", "prod", "preview"]
    description: "Target environment"
  
  trigger_type:
    type: "string"
    required: true
    options: ["git_push", "manual", "scheduled", "incident"]
    description: "What triggered this workflow"

steps:
  - name: "Initialize Context"
    description: "Set up tenant and environment context"
    commands:
      - "export TENANT_ID={{tenant_id}}"
      - "export ENVIRONMENT={{environment}}"
      - "source ./config/tenant-{{tenant_id}}.env"
      - "./scripts/validate-tenant-config.sh"
  
  - name: "Analyze Changes"
    description: "Determine what changed and scope of impact"
    agents: ["solutions-architect"]
    commands:
      - "git diff --name-only HEAD~1 HEAD"
      - "./scripts/analyze-change-impact.sh --tenant {{tenant_id}}"
  
  - name: "Trigger Specialist Workflows"
    description: "Execute specialist workflows in parallel"
    parallel:
      - workflow: "architecture-review-workflow"
        condition: "major_changes || new_features"
      - workflow: "security-assessment-workflow" 
        condition: "always"
      - workflow: "testing-orchestration-workflow"
        condition: "code_changes"

error_handling:
  - step_failure:
      action: "trigger_incident_response"
      notify: ["devops-engineer", "solutions-architect"]
  - security_failure:
      action: "halt_deployment"
      notify: ["security-specialist", "product-manager"]

notifications:
  success:
    - slack: "#deployments"
    - email: "devops@company.com"
  failure:
    - slack: "#alerts"
    - pagerduty: "deployment-failures"
EOF

# Step 2: Create Environment Variables
print_status "Creating environment variable templates..."

cat > "$WARP_COMPONENTS_DIR/environment-variables/global-enterprise-config.yaml" << 'EOF'
# Global Enterprise Configuration
name: "Global Enterprise Configuration"
description: "Global configuration for multi-tenant enterprise deployment"

variables:
  ENTERPRISE_NAME: "Enterprise SaaS Platform"
  ENTERPRISE_ID: "{{ENTERPRISE_ID}}"
  DEPLOYMENT_REGION: "{{PRIMARY_REGION}}"
  
  # Environment Tiers
  ENVIRONMENT_TIERS: |
    development:
      tier: "development"
      isolation_level: "shared"
      resource_limits:
        cpu: "2 cores"
        memory: "4GB"
        storage: "50GB"
    staging:
      tier: "staging" 
      isolation_level: "tenant_isolated"
      resource_limits:
        cpu: "4 cores"
        memory: "8GB"
        storage: "100GB"
    production:
      tier: "production"
      isolation_level: "fully_isolated"
      resource_limits:
        cpu: "8 cores"
        memory: "16GB"
        storage: "500GB"
EOF

# Step 3: Create Agent Rules
print_status "Creating AI agent rules..."

cat > "$WARP_COMPONENTS_DIR/rules/enterprise-sdlc-agent-rules.md" << 'EOF'
# Enterprise SDLC AI Agent Rules

## Critical Safety Rules - ALWAYS ENFORCE

### 1. Dual-Branch Awareness
- NEVER confuse Git branches with Supabase branches
- Git branches = Code versioning (feature/name, main, develop)
- Supabase branches = Database environments (preview/name, staging, main)
- Always clarify which type of branch is being referenced

### 2. Production Environment Protection
- NEVER deploy feature code to production Supabase branches
- NEVER run experimental commands on main Supabase branch
- ALWAYS confirm production impacts before executing
- Default to safe environments (dev, staging, preview) for testing

### 3. Multi-Tenant Context Awareness
- Always validate tenant context in code changes
- Ensure proper tenant isolation in database queries
- Verify cross-tenant access prevention
- Validate resource isolation compliance

## Workflow Enforcement

### Before ANY Git Operation:
1. Confirm current branch: git branch --show-current
2. Check repository status: git status
3. Verify working directory: pwd
4. Ensure clean working tree for branch operations

### Before ANY Supabase Operation:
1. List current Supabase branches: supabase branches list
2. Confirm target environment is safe
3. Verify command won't affect production
4. Check if Supabase project is connected

## Quality Gates by Role

### Solutions Architect Gates
- Architecture review completed
- Scalability assessment passed
- Technology choices approved
- Performance requirements validated
- Integration patterns reviewed

### Security Specialist Gates
- Vulnerability scan clean
- Compliance requirements met
- Access controls validated
- Data encryption verified
- Threat model updated

### Developer Gates
- Code review approved
- Unit tests passing (>80% coverage)
- Integration tests passing
- Performance tests within limits
- Security scan clean
EOF

# Step 4: Create Notebooks
print_status "Creating training notebooks..."

cat > "$WARP_COMPONENTS_DIR/notebooks/getting-started-enterprise-sdlc.md" << 'EOF'
# Enterprise SDLC with Warp Drive - Getting Started

> 🚀 Welcome to Enterprise-Grade Development: This notebook will guide you through the comprehensive SDLC system powered by Warp Drive.

## Quick Start Commands

### Check System Status
```warp-runnable-command
# Verify your environment setup
./scripts/validate-environment.sh --role {{YOUR_ROLE}}
```

```warp-runnable-command
# Check available workflows
echo "Available workflows for your role:"
ls -la warp-components/workflows/
```

### Your First Workflow

Let's run a simple validation to familiarize yourself with the system:

```warp-runnable-command
# Validate the enterprise SDLC setup
./warp-enterprise/scripts/validate-setup.sh --verbose
```

## System Architecture Overview

Our enterprise SDLC system consists of several integrated components:

1. **Warp Drive Orchestration**: The central nervous system
2. **Role-Based AI Agents**: Specialized assistants for each discipline
3. **Multi-Tenant Workflows**: Environment-specific deployment pipelines
4. **External Tool Integration**: Seamless MCP server connections
5. **Automated Trigger System**: Intelligent work routing
6. **Environment Management**: Secure multi-tenant infrastructure

## Your Role in the System

Every team member has a specific role with:
- **Dedicated AI Agent**: Your specialized AI assistant
- **Custom Workflows**: Tailored processes for your discipline
- **Quality Gates**: Checkpoints to ensure excellence
- **Collaboration Points**: Handoffs with other specialists

## Next Steps

1. Complete role-specific training
2. Set up your development environment
3. Join team Slack channels
4. Practice with sample workflows
EOF

# Step 5: Create Prompts
print_status "Creating specialized prompts..."

cat > "$WARP_COMPONENTS_DIR/prompts/solutions-architect-review.md" << 'EOF'
# Solutions Architect Review Prompt

You are an Enterprise Solutions Architect reviewing changes for a multi-tenant SaaS platform. Analyze the provided code/design with focus on:

## 1. Scalability Assessment
- Can this handle 10x current load?
- Are there any bottlenecks?
- How does it scale across tenants?

## 2. Security Evaluation
- Are security best practices followed?
- Is tenant data properly isolated?
- Are there any security vulnerabilities?

## 3. Integration Patterns
- Are APIs well-designed?
- Is the integration strategy sound?
- Are there any coupling issues?

## 4. Technology Assessment
- Are technology choices appropriate?
- Is the tech stack consistent?
- Are there any deprecated dependencies?

Provide specific recommendations with implementation guidance.
EOF

cat > "$WARP_COMPONENTS_DIR/prompts/security-specialist-scan.md" << 'EOF'
# Security Specialist Scanning Prompt

You are an Enterprise Security Specialist conducting a comprehensive security assessment. Focus on:

## 1. Vulnerability Assessment
- Static code analysis for security issues
- Dependency vulnerability scanning
- Configuration security review
- Secrets detection

## 2. Multi-Tenant Security
- Tenant data isolation verification
- Cross-tenant access prevention
- Authentication and authorization review
- Encryption at rest and in transit

## 3. Compliance Validation
- SOC2 compliance requirements
- GDPR data privacy requirements
- Security control effectiveness
- Audit trail completeness

Provide actionable security recommendations with remediation steps.
EOF

# Step 6: Create setup validation script
print_status "Creating validation script..."

cat > "$WARP_COMPONENTS_DIR/../scripts/validate-setup.sh" << 'EOF'
#!/bin/bash

# Validate Enterprise SDLC Setup
set -e

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

print_status() {
    echo -e "${GREEN}[✓]${NC} $1"
}

print_error() {
    echo -e "${RED}[✗]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[!]${NC} $1"
}

echo "🔍 Validating Enterprise SDLC Setup..."

# Check required directories
if [[ -d "warp-components" ]]; then
    print_status "Warp components directory found"
else
    print_error "Warp components directory missing"
    exit 1
fi

# Check workflows
if [[ -f "warp-components/workflows/enterprise-sdlc-orchestrator.yaml" ]]; then
    print_status "Enterprise orchestrator workflow found"
else
    print_error "Enterprise orchestrator workflow missing"
fi

# Check environment variables
if [[ -f "warp-components/environment-variables/global-enterprise-config.yaml" ]]; then
    print_status "Global enterprise configuration found"
else
    print_error "Global enterprise configuration missing"
fi

# Check rules
if [[ -f "warp-components/rules/enterprise-sdlc-agent-rules.md" ]]; then
    print_status "Enterprise SDLC agent rules found"
else
    print_error "Enterprise SDLC agent rules missing"
fi

# Check notebooks
if [[ -f "warp-components/notebooks/getting-started-enterprise-sdlc.md" ]]; then
    print_status "Getting started notebook found"
else
    print_error "Getting started notebook missing"
fi

echo ""
echo "🎉 Setup validation complete!"
echo ""
echo "Next steps:"
echo "1. Upload components to Warp Drive"
echo "2. Configure your agent profiles"
echo "3. Set up environment variables"
echo "4. Create your first workflow"
EOF

chmod +x "$WARP_COMPONENTS_DIR/../scripts/validate-setup.sh"

# Step 7: Create upload instructions
cat > "$WARP_COMPONENTS_DIR/UPLOAD_TO_WARP_DRIVE.md" << 'EOF'
# How to Upload Components to Warp Drive

## 1. Access Warp Drive
- Open Warp terminal
- Use Cmd+Shift+P and search for "Open Warp Drive"
- Or click on the Warp Drive icon in the top-right corner

## 2. Upload Workflows
1. Go to **Personal > Workflows**
2. Click **"New Personal Workflow"**
3. Copy content from `warp-components/workflows/enterprise-sdlc-orchestrator.yaml`
4. Paste and save as "Enterprise SDLC Orchestrator"

## 3. Upload Environment Variables
1. Go to **Personal > Environment Variables**
2. Click **"New Personal Environment Variables"**
3. Copy content from `warp-components/environment-variables/global-enterprise-config.yaml`
4. Save as "Global Enterprise Config"

## 4. Upload Rules
1. Go to **Personal > Rules**
2. Click **"Create New Rule"**
3. Title: "Enterprise SDLC Agent Rules"
4. Copy content from `warp-components/rules/enterprise-sdlc-agent-rules.md`
5. Save the rule

## 5. Upload Notebooks
1. Go to **Personal > Notebooks**
2. Click **"New Personal Notebook"**
3. Copy content from `warp-components/notebooks/getting-started-enterprise-sdlc.md`
4. Save as "Enterprise SDLC Getting Started"

## 6. Upload Prompts
1. Go to **Personal > Prompts**
2. Create prompts from the files in `warp-components/prompts/`
3. Save each as a separate prompt

## 7. Configure Agent Profiles
1. Go to **Settings > AI > Agents**
2. Create profiles based on the role configurations in the documentation
3. Set appropriate permissions for each role
EOF

print_status "Created Warp Drive upload instructions"

# Create project template structure
print_status "Creating project template structure..."

mkdir -p "./project-template"/{config,scripts,docs}

cat > "./project-template/README.md" << 'EOF'
# Enterprise SDLC Project Template

This template provides the foundation for implementing the Enterprise SDLC system in any project.

## Quick Setup

1. Copy this template to your project root
2. Run `./setup-project.sh` to initialize
3. Configure your tenant and environment settings
4. Upload Warp Drive components
5. Start using the enterprise workflows

## Directory Structure

- `config/`: Project-specific configuration files
- `scripts/`: Automation scripts for SDLC workflows
- `docs/`: Project documentation and guides
- `warp-components/`: Warp Drive components for this project

## Getting Started

See the "Enterprise SDLC Getting Started" notebook in your Warp Drive.
EOF

cat > "./project-template/setup-project.sh" << 'EOF'
#!/bin/bash

# Setup Enterprise SDLC for a new project
echo "🚀 Setting up Enterprise SDLC for this project..."

# Create necessary directories
mkdir -p {config,scripts,tests,docs}

# Copy base configurations
cp -r ../warp-enterprise/warp-components ./

echo "✅ Project setup complete!"
echo ""
echo "Next steps:"
echo "1. Configure your project-specific settings in config/"
echo "2. Upload warp-components to your Warp Drive"
echo "3. Set up your tenant and environment configurations"
echo "4. Run your first enterprise workflow"
EOF

chmod +x "./project-template/setup-project.sh"

print_status "All components created successfully!"

echo ""
print_status "🎉 Enterprise SDLC Warp Drive setup complete!"
echo ""
echo "📁 Created components:"
echo "  • Workflows in warp-components/workflows/"
echo "  • Environment Variables in warp-components/environment-variables/"
echo "  • Rules in warp-components/rules/"
echo "  • Notebooks in warp-components/notebooks/"
echo "  • Prompts in warp-components/prompts/"
echo "  • Project template in project-template/"
echo ""
echo "🔄 Next steps:"
echo "  1. Run: ./warp-components/../scripts/validate-setup.sh"
echo "  2. Follow instructions in: warp-components/UPLOAD_TO_WARP_DRIVE.md"
echo "  3. Configure your agent profiles in Warp Settings"
echo "  4. Test with the getting started notebook"
echo ""
echo "💡 To use in other projects:"
echo "  1. Copy the project-template/ directory to your new project"
echo "  2. Run setup-project.sh in the new project"
echo "  3. Upload the warp-components to your Warp Drive"