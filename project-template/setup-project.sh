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
