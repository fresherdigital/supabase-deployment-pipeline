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
