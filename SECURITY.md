# Security Policy

## Supported Versions

We actively support the following versions of the Supabase Deployment Pipeline:

| Version | Supported          |
| ------- | ------------------ |
| 1.x.x   | :white_check_mark: |
| < 1.0   | :x:                |

## Reporting a Vulnerability

We take the security of our deployment pipeline seriously. If you discover a security vulnerability, please follow these steps:

### 🚨 **Critical Security Issues**
For critical security vulnerabilities that could affect production environments:

1. **DO NOT** create a public issue
2. Email us directly at: **security@busstech.com**
3. Include detailed information about the vulnerability
4. Allow us 48 hours to respond before any public disclosure

### 📧 **Contact Information**
- **Primary**: security@busstech.com
- **Secondary**: warren@busstech.com
- **Response Time**: Within 48 hours for critical issues

### 📋 **What to Include**
When reporting a vulnerability, please include:

- Description of the vulnerability
- Steps to reproduce the issue
- Potential impact assessment
- Any proof-of-concept code (if applicable)
- Suggested remediation (if known)

## Security Best Practices

### 🔐 **Environment Security**
- Always use environment-specific Supabase branches
- Never commit secrets or API keys to the repository
- Use `.env.example` templates for configuration
- Rotate credentials regularly

### 🌿 **Branch Protection**
- All changes must go through pull requests
- Require code review from maintainers
- Enforce status checks before merging
- Automatically delete feature branches after merge

### 🔍 **Code Scanning**
We use automated security scanning:
- **CodeQL**: Static analysis for code vulnerabilities
- **Dependabot**: Dependency vulnerability scanning
- **Secret Scanning**: Prevents credential commits
- **SAST**: Static Application Security Testing

### 📦 **Dependency Management**
- Keep all dependencies up to date
- Review dependency security advisories
- Use `npm audit` or `yarn audit` regularly
- Pin dependency versions in production

### 🚀 **Deployment Security**
- Use secure deployment pipelines
- Validate all migrations before deployment
- Implement rollback procedures
- Monitor deployment logs

## Security Checklist

Before deploying or contributing, ensure:

- [ ] No hardcoded secrets or credentials
- [ ] All dependencies are up to date
- [ ] Security tests pass
- [ ] Environment variables are properly configured
- [ ] Branch protection rules are followed
- [ ] Code has been reviewed by maintainers

## Incident Response

In case of a security incident:

1. **Immediate Response** (0-1 hour)
   - Assess the severity and impact
   - Contain the threat if possible
   - Notify the security team

2. **Investigation** (1-24 hours)
   - Investigate the root cause
   - Document findings
   - Implement temporary fixes

3. **Resolution** (24-72 hours)
   - Deploy permanent fixes
   - Update security measures
   - Communicate with stakeholders

4. **Post-Incident** (1 week)
   - Conduct post-mortem review
   - Update security policies
   - Implement preventive measures

## Compliance

This project adheres to:
- **OWASP Top 10** security guidelines
- **GitHub Security Best Practices**
- **Supabase Security Recommendations**
- **Enterprise Security Standards**

## Security Updates

Security updates will be communicated through:
- GitHub Security Advisories
- Email notifications to maintainers
- Release notes with security tags

## Contact

For non-security related questions about this policy:
- Create an issue in this repository
- Email: warren@busstech.com
- GitHub: @warrenleroux

---

**Last Updated**: October 10, 2025
**Policy Version**: 1.0