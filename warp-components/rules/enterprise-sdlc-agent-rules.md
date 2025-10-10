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
