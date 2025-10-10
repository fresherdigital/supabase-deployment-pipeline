# Security Best Practices Guide

## 🔒 Overview

This document outlines comprehensive security best practices for the Supabase Deployment Pipeline project, ensuring enterprise-grade security across all development, deployment, and operational activities.

## 🎯 Security Principles

### 1. **Defense in Depth**
- Multiple layers of security controls
- No single point of failure
- Redundant security measures

### 2. **Least Privilege Access**
- Minimal necessary permissions
- Regular access reviews
- Role-based access control

### 3. **Zero Trust Model**
- Verify everything, trust nothing
- Continuous authentication and authorization
- Network segmentation and monitoring

## 🔐 Authentication & Authorization

### Git & GitHub Security
```bash
# Always use SSH keys for Git operations
git remote set-url origin git@github.com:fresherdigital/supabase-deployment-pipeline.git

# Verify your SSH key is configured
ssh -T git@github.com

# Use signed commits for verification
git config --global commit.gpgsign true
git config --global user.signingkey <your-gpg-key-id>
```

### Multi-Factor Authentication (MFA)
- ✅ **Required** for all GitHub accounts
- ✅ **Required** for Supabase dashboard access
- ✅ **Required** for production system access
- ✅ Use authenticator apps (not SMS when possible)

### API Keys & Secrets Management
```bash
# NEVER commit secrets directly
echo "SUPABASE_KEY=secret_key" >> .env     # ❌ WRONG

# Use environment variables
export SUPABASE_KEY="$(get_secret_from_vault)"  # ✅ CORRECT

# Use .env.example for templates
cp config/project.env.example .env.local
# Edit .env.local with actual values
```

## 🌿 Branch Security

### Git Branch Protection Rules
- **Main Branch**:
  - Require pull request reviews (2 required)
  - Require status checks to pass
  - Require up-to-date branches before merging
  - Restrict force pushes
  - Restrict deletions

- **Develop Branch**:
  - Require pull request reviews (1 required)
  - Require status checks to pass
  - Allow force pushes from maintainers only

### Supabase Branch Security
```bash
# Create secure branch mappings
git checkout -b feature/secure-auth
supabase branches create preview/secure-auth

# Validate branch alignment
./scripts/validate-setup.sh --branch-mapping

# Clean up after feature completion
supabase branches delete preview/secure-auth
git branch -d feature/secure-auth
```

## 📋 Code Security

### Static Code Analysis
- **CodeQL**: Automated vulnerability scanning
- **Bandit**: Python security linting
- **ESLint**: JavaScript/TypeScript security rules
- **SonarCloud**: Code quality and security analysis

### Secure Coding Practices

#### Input Validation
```javascript
// ❌ Vulnerable to injection
const query = `SELECT * FROM users WHERE id = ${userId}`;

// ✅ Use parameterized queries
const query = 'SELECT * FROM users WHERE id = $1';
const result = await client.query(query, [userId]);
```

#### Error Handling
```javascript
// ❌ Exposes internal information
catch (error) {
  res.status(500).json({ error: error.message });
}

// ✅ Safe error handling
catch (error) {
  logger.error('Database query failed', { error, userId });
  res.status(500).json({ error: 'Internal server error' });
}
```

#### Security Headers
```javascript
// Always set security headers
app.use(helmet({
  contentSecurityPolicy: {
    directives: {
      defaultSrc: ["'self'"],
      styleSrc: ["'self'", "'unsafe-inline'"],
      scriptSrc: ["'self'"],
      imgSrc: ["'self'", "data:", "https:"],
    },
  },
  hsts: {
    maxAge: 31536000,
    includeSubDomains: true,
    preload: true
  }
}));
```

### Dependency Security
```bash
# Regular security audits
npm audit --audit-level high
npm update

# Use lock files
npm ci  # Use this instead of npm install

# Monitor for vulnerabilities
npm audit fix --audit-level high
```

## 🚀 Deployment Security

### Environment Isolation
```bash
# Development
export ENVIRONMENT="dev"
export SUPABASE_PROJECT_ID="dev-project-id"

# Staging  
export ENVIRONMENT="staging"
export SUPABASE_PROJECT_ID="staging-project-id"

# Production
export ENVIRONMENT="production"
export SUPABASE_PROJECT_ID="prod-project-id"
```

### Migration Security
```sql
-- ✅ Safe migration example
BEGIN;

-- Create new column with safe default
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT false;

-- Update existing users safely
UPDATE users SET email_verified = true 
WHERE email IS NOT NULL AND email != '';

-- Add constraints after data is clean
ALTER TABLE users ALTER COLUMN email_verified SET NOT NULL;

COMMIT;
```

### Rollback Procedures
```bash
# Always test rollback before deployment
./scripts/test-rollback.sh --environment staging

# Automated rollback on failure
./scripts/deploy.sh --environment production --auto-rollback
```

## 🔍 Monitoring & Logging

### Security Monitoring
- **GitHub Security Advisories**: Automated alerts
- **Dependabot**: Dependency vulnerability scanning
- **CodeQL**: Code vulnerability detection
- **Secret Scanning**: Prevent credential exposure

### Logging Best Practices
```javascript
// ✅ Security-conscious logging
logger.info('User login attempt', { 
  userId: user.id, 
  ip: req.ip,
  userAgent: req.get('User-Agent'),
  // DON'T LOG: passwords, tokens, sensitive data
});

// ✅ Audit logging for sensitive operations
audit.log('password_change', {
  userId: user.id,
  timestamp: new Date().toISOString(),
  ip: req.ip
});
```

### Incident Response
```bash
# Immediate response script
./scripts/incident-response.sh --severity high --type "data-breach"

# Automated notifications
./scripts/notify-security-team.sh --incident-id ${INCIDENT_ID}
```

## 📦 Infrastructure Security

### Container Security
```dockerfile
# ✅ Secure Dockerfile practices
FROM node:18-alpine AS builder

# Don't run as root
RUN addgroup -g 1001 -S nodejs
RUN adduser -S nextjs -u 1001

# Copy only necessary files
COPY package*.json ./
RUN npm ci --only=production && npm cache clean --force

# Use non-root user
USER nextjs
```

### Network Security
- Use HTTPS everywhere
- Implement proper CORS policies
- Use VPNs for sensitive operations
- Regular network security scans

## 🔧 Security Tools & Commands

### Daily Security Checks
```bash
# Run comprehensive security audit
./scripts/security-audit.sh

# Check for exposed secrets
git secrets --scan

# Validate environment configuration
./scripts/validate-security.sh --environment production
```

### Emergency Procedures
```bash
# Rotate compromised credentials
./scripts/rotate-credentials.sh --service supabase --environment all

# Emergency lockdown
./scripts/emergency-lockdown.sh --reason "suspected-breach"

# Incident documentation
./scripts/create-incident-report.sh --id ${INCIDENT_ID}
```

## 📋 Security Checklist

### Pre-Deployment
- [ ] All tests pass including security tests
- [ ] No secrets in code or configuration
- [ ] Dependencies are up to date
- [ ] Security scan results reviewed
- [ ] Branch protection rules enabled
- [ ] Code review completed
- [ ] Migration tested on staging

### Post-Deployment
- [ ] Deployment logs reviewed
- [ ] Security monitoring active
- [ ] Access logs checked
- [ ] Performance metrics normal
- [ ] Rollback procedure tested
- [ ] Documentation updated

### Weekly Security Tasks
- [ ] Review security advisories
- [ ] Update dependencies
- [ ] Check access permissions
- [ ] Review audit logs
- [ ] Test backup procedures
- [ ] Update incident response plans

### Monthly Security Review
- [ ] Comprehensive security audit
- [ ] Access review for all users
- [ ] Update security documentation
- [ ] Test disaster recovery
- [ ] Review and update policies
- [ ] Security training updates

## 📞 Emergency Contacts

### Security Incident Response
- **Primary**: security@busstech.com
- **Secondary**: warren@busstech.com
- **Emergency Hotline**: [To be configured]

### Escalation Path
1. **L1**: Development Team Lead
2. **L2**: Security Officer
3. **L3**: Chief Technology Officer
4. **L4**: Chief Executive Officer

## 📚 Additional Resources

### Security Standards
- [OWASP Top 10](https://owasp.org/top10/)
- [GitHub Security Best Practices](https://docs.github.com/en/code-security)
- [Supabase Security Guidelines](https://supabase.com/docs/guides/platform/security)

### Training Materials
- [warp-enterprise/TRAINING_MATERIALS.md](../warp-enterprise/TRAINING_MATERIALS.md)
- [docs/WARP_AI_AGENT_RULES.md](./WARP_AI_AGENT_RULES.md)

### Tools Documentation
- [Security Tools Setup](./SECURITY_TOOLS_SETUP.md)
- [Incident Response Playbook](./INCIDENT_RESPONSE_PLAYBOOK.md)

---

**Last Updated**: October 10, 2025  
**Next Review Date**: November 10, 2025  
**Version**: 1.0  
**Owner**: Warren Le Roux (@warrenleroux)