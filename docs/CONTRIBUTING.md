# Contributing to Supabase Deployment Pipeline

Thank you for your interest in contributing! This document outlines the process and standards for contributing to this project.

## 🚀 **Getting Started**

### Prerequisites
1. Read the [Git Best Practices](./GIT_BEST_PRACTICES.md) document
2. Ensure you have all [prerequisites](../README.md#prerequisites) installed
3. Fork the repository and clone your fork
4. Set up your development environment

### First-Time Setup
```bash
# Clone your fork
git clone git@github.com:YOUR_USERNAME/supabase-deployment-pipeline.git
cd supabase-deployment-pipeline

# Add upstream remote
git remote add upstream git@github.com:ORIGINAL_OWNER/supabase-deployment-pipeline.git

# Install dependencies and setup
cp config/project.env.example config/project.env
# Edit config/project.env with test project details

# Verify setup
./scripts/copy-migrations.sh --help
```

## 📋 **Contribution Workflow**

### 1. **Before Starting Work**
- Check existing issues and PRs to avoid duplication
- Create or comment on an issue to discuss your changes
- Get approval for major changes before starting

### 2. **Development Process**
```bash
# Start from develop branch (not main for features)
git checkout develop
git pull upstream develop

# Create Git feature branch
git checkout -b feature/your-feature-name

# Create corresponding Supabase preview branch
./scripts/manage-branches.sh create --branch "preview/your-feature-name"

# Make your changes with atomic commits
git add -A
git commit -m "feat(scope): add new feature"

# Test your changes against Supabase preview branch
./scripts/deploy.sh --env dev --branch "preview/your-feature-name"
./scripts/test-sequence.sh --branch "preview/your-feature-name"

# Keep your Git branch updated
git pull upstream develop
git rebase develop

# Push your Git branch
git push origin feature/your-feature-name
```

### ⚠️ **Critical: Dual-Branch Management**

**This project manages TWO types of branches:**
- **Git Branches**: For code versioning (`feature/your-feature`)
- **Supabase Branches**: For database environments (`preview/your-feature`)

**Always:**
1. Create both Git and Supabase branches for features
2. Test Git code changes against matching Supabase branches
3. Clean up both branches after merge
4. Never deploy features to production Supabase branches

### 3. **Before Creating PR**
- [ ] All tests pass
- [ ] Code follows project standards
- [ ] Documentation is updated
- [ ] Commit messages follow [conventional format](./GIT_BEST_PRACTICES.md#commit-message-standards)
- [ ] No secrets or sensitive data
- [ ] Changes are backward compatible (unless breaking change)

## 🎯 **Types of Contributions**

### 🐛 **Bug Fixes**
- Create issue describing the bug
- Include steps to reproduce
- Reference issue in commit message: `fix(validation): resolve SQL parsing error (#123)`

### ✨ **New Features**
- Discuss feature in issue first
- Ensure feature aligns with project goals
- Include tests and documentation
- Update configuration templates if needed

### 📚 **Documentation**
- Keep documentation current with code changes
- Use clear, concise language
- Include examples where helpful
- Test all code examples

### 🧹 **Refactoring**
- Explain the motivation for refactoring
- Ensure no functional changes
- Update tests if structure changes
- Performance improvements should include benchmarks

## 🛠️ **Development Standards**

### Code Quality
- **Shell Scripts**: Follow [ShellCheck](https://www.shellcheck.net/) guidelines
- **Configuration**: Always provide `.example` templates
- **Error Handling**: Use proper error handling and exit codes
- **Logging**: Use the shared logging functions from `utils.sh`

### Testing
- **Manual Testing**: Test scripts with different parameters
- **Integration Testing**: Test against real Supabase projects (test instances only)
- **Edge Cases**: Consider error conditions and edge cases
- **Documentation**: Test all examples in documentation

### Security
- **Never commit secrets**: Use templates and validation
- **Input validation**: Validate all user inputs
- **Safe defaults**: Choose secure defaults for configuration
- **Permissions**: Follow principle of least privilege

## 📝 **Pull Request Guidelines**

### PR Title Format
Use the same format as commit messages:
```
<type>(<scope>): <description>
```

### PR Description Template
```markdown
## 🎯 Description
Brief description of what this PR does

## 📋 Type of Change
- [ ] 🐛 Bug fix (non-breaking change which fixes an issue)
- [ ] ✨ New feature (non-breaking change which adds functionality)
- [ ] 💥 Breaking change (fix or feature that would cause existing functionality to not work as expected)
- [ ] 📚 Documentation update
- [ ] 🧹 Code refactoring
- [ ] ⚡ Performance improvement

## 🧪 Testing
- [ ] Manual testing completed
- [ ] Edge cases considered
- [ ] Documentation examples verified
- [ ] No breaking changes (or breaking changes documented)

## 📋 Checklist
- [ ] Code follows project standards
- [ ] Self-review completed
- [ ] Documentation updated
- [ ] No secrets in code
- [ ] Commit messages follow standards
- [ ] Ready for review

## 📸 Screenshots (if applicable)
<!-- Include screenshots for UI changes or terminal output -->

## 🔗 Related Issues
<!-- Link related issues: Fixes #123, Closes #456, Related to #789 -->
```

### Review Process
1. **Automated Checks**: All CI checks must pass
2. **Code Review**: At least one maintainer review required
3. **Testing**: Reviewer will test functionality
4. **Approval**: Approved PRs will be merged by maintainers

## 🎯 **Specific Guidelines by Area**

### 🔧 **Scripts**
- Use `#!/bin/bash` and `set -e`
- Source `scripts/utils.sh` for shared functions
- Support `--help` option with usage information
- Accept configuration file parameter
- Use proper logging (log, info, warn, error, success)
- Validate inputs and provide clear error messages

### ⚙️ **Configuration**
- Always create `.example` templates
- Document all options with comments
- Use sensible defaults where possible
- Group related settings together
- Include validation in scripts

### 📚 **Documentation**
- Use clear headings and structure
- Include practical examples
- Keep README.md up to date with changes
- Use emoji for visual organization (consistently)
- Test all code examples

### 🚀 **CI/CD**
- Keep workflows simple and focused
- Use official GitHub actions where possible
- Include proper error handling
- Document any special requirements

## 🚫 **What We Don't Accept**

- **Security vulnerabilities**: Never commit secrets or credentials
- **Breaking changes without discussion**: Major changes need prior approval
- **Untested code**: All changes should be tested
- **Poor commit messages**: Follow the established format
- **Hardcoded values**: Use configuration parameters
- **Platform-specific code**: Keep scripts portable (Mac/Linux)

## 🤝 **Code of Conduct**

### Be Respectful
- Use welcoming and inclusive language
- Respect different viewpoints and experiences
- Accept constructive criticism gracefully
- Focus on what's best for the project and community

### Be Professional
- Keep discussions focused on technical aspects
- Provide constructive feedback
- Help others learn and grow
- Maintain project quality standards

## ❓ **Getting Help**

### Documentation
- [README.md](../README.md) - Project overview and usage
- [Git Best Practices](./GIT_BEST_PRACTICES.md) - Detailed git guidelines
- Code comments and examples

### Support
- Create an issue for bugs or feature requests
- Use discussions for general questions
- Check existing issues before creating new ones

### Maintainers
- Review PRs in a timely manner
- Provide constructive feedback
- Help contributors understand project standards
- Keep project documentation current

---

## 🎉 **Recognition**

Contributors will be recognized in:
- GitHub contributor graphs
- Release notes for significant contributions  
- Special recognition for major features or fixes

Thank you for contributing to making Supabase deployment pipelines better for everyone! 🚀