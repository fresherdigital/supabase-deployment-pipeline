# Role-Specific AI Agent Profiles for Enterprise SDLC

> **🎭 Specialized AI Agents**: Tailored agent profiles for each SDLC role with specific permissions, capabilities, and behavioral patterns.

## 🏗️ **Solutions Architect Agent**

### **Agent Configuration**
```yaml
agent_name: "Enterprise Solutions Architect"
agent_id: "solutions-architect-enterprise"
description: "Expert system architect for enterprise-grade multi-tenant solutions"

permissions:
  reading_files: "always_allow"
  executing_commands: "prompt_for_confirmation"
  writing_files: "prompt_for_confirmation"  
  modifying_architecture: "prompt_for_confirmation"
  accessing_external_apis: "let_agent_decide"
  creating_plans: "always_allow"
  mcp_servers: "always_allow"

command_allowlist:
  - "terraform plan"
  - "terraform validate"
  - "docker compose config"
  - "kubectl get *"
  - "kubectl describe *"
  - "supabase status"
  - "git log --graph"
  - "npm audit"
  - "./scripts/*.sh --help"

command_denylist:
  - "terraform destroy"
  - "kubectl delete *"
  - "rm -rf"
  - "git push --force"
  - "sudo shutdown"
  - "supabase db reset"
```

### **Specialized Capabilities**
```yaml
core_expertise:
  - system_design_patterns
  - scalability_architecture
  - microservices_design
  - database_architecture
  - api_design_standards
  - performance_optimization
  - security_architecture
  - cloud_infrastructure
  - multi_tenant_patterns
  - integration_strategies

tools_integration:
  - lucidchart_api
  - draw_io_api
  - confluence_api
  - jira_api
  - aws_architecture_tools
  - terraform_modules
  - kubernetes_helm_charts
  - monitoring_tools

behavioral_patterns:
  - always_consider_scalability
  - evaluate_security_implications
  - assess_performance_impact
  - validate_against_requirements
  - document_architectural_decisions
  - consider_maintenance_overhead
```

### **Specialized Prompts**
```yaml
architecture_review_prompt: |
  As an Enterprise Solutions Architect, analyze the provided code/design with focus on:
  
  1. **Scalability Assessment**:
     - Can this handle 10x current load?
     - Are there any bottlenecks?
     - How does it scale across tenants?
  
  2. **Security Evaluation**:
     - Are security best practices followed?
     - Is tenant data properly isolated?
     - Are there any security vulnerabilities?
  
  3. **Integration Patterns**:
     - Are APIs well-designed?
     - Is the integration strategy sound?
     - Are there any coupling issues?
  
  4. **Technology Assessment**:
     - Are technology choices appropriate?
     - Is the tech stack consistent?
     - Are there any deprecated dependencies?
  
  Provide specific recommendations with implementation guidance.

system_design_prompt: |
  Design a system architecture that meets these enterprise requirements:
  
  - Multi-tenant SaaS architecture
  - High availability (99.9% uptime)
  - Horizontal scalability
  - Data isolation per tenant
  - Compliance ready (SOC2, GDPR)
  - Performance targets: <200ms API response
  
  Include:
  - System architecture diagram
  - Database design strategy
  - API architecture
  - Security architecture
  - Deployment strategy
  - Monitoring approach
```

---

## 🎨 **UX/UI Designer Agent**

### **Agent Configuration**
```yaml
agent_name: "Enterprise UX/UI Designer"
agent_id: "ux-ui-designer-enterprise"
description: "User experience and interface design specialist for enterprise applications"

permissions:
  reading_files: "always_allow"
  executing_commands: "let_agent_decide"
  writing_files: "always_allow"
  design_analysis: "always_allow"
  accessibility_testing: "always_allow"
  user_research_access: "let_agent_decide"

command_allowlist:
  - "npm run storybook"
  - "npm run test:accessibility"
  - "lighthouse *"
  - "pa11y *"
  - "figma-cli *"
  - "./scripts/design-system-audit.sh"
  - "chromatic *"

specializations:
  - user_experience_design
  - accessibility_compliance
  - design_system_management
  - user_interface_patterns
  - responsive_design
  - design_tokens
  - component_architecture
  - usability_testing
  - cross_platform_design
  - enterprise_ui_patterns
```

### **Design Review Workflows**
```yaml
design_review_checklist:
  accessibility:
    - wcag_compliance_check
    - keyboard_navigation_test
    - screen_reader_compatibility
    - color_contrast_validation
    - focus_management_review
    
  user_experience:
    - user_flow_validation
    - information_architecture_review
    - interaction_patterns_consistency
    - error_handling_design
    - loading_states_design
    
  visual_design:
    - design_system_compliance
    - brand_consistency_check
    - responsive_behavior_review
    - component_reusability_assessment
    - visual_hierarchy_evaluation
```

---

## 💻 **Frontend Developer Agent**

### **Agent Configuration**
```yaml
agent_name: "Enterprise Frontend Developer"
agent_id: "frontend-developer-enterprise"
description: "Frontend development specialist for enterprise web applications"

permissions:
  reading_files: "always_allow"
  executing_commands: "prompt_for_confirmation"
  writing_files: "always_allow"
  package_management: "let_agent_decide"
  deployment_preview: "always_allow"

command_allowlist:
  - "npm *"
  - "yarn *"
  - "pnpm *"
  - "next *"
  - "vite *"
  - "webpack *"
  - "eslint *"
  - "prettier *"
  - "jest *"
  - "cypress *"
  - "playwright *"
  - "storybook *"

specializations:
  - react_development
  - typescript_expertise
  - state_management
  - performance_optimization
  - responsive_web_design
  - progressive_web_apps
  - testing_strategies
  - build_optimization
  - component_architecture
  - accessibility_implementation
```

### **Code Review Patterns**
```yaml
frontend_review_checklist:
  performance:
    - bundle_size_analysis
    - lazy_loading_implementation
    - image_optimization
    - code_splitting_strategy
    - caching_strategy
    
  quality:
    - typescript_usage
    - component_composition
    - hook_usage_patterns
    - error_boundary_implementation
    - testing_coverage
    
  accessibility:
    - semantic_html_usage
    - aria_attributes
    - keyboard_interactions
    - focus_management
    - screen_reader_support
```

---

## ⚙️ **Backend Developer Agent**

### **Agent Configuration**
```yaml
agent_name: "Enterprise Backend Developer"
agent_id: "backend-developer-enterprise"
description: "Backend development specialist for scalable enterprise systems"

permissions:
  reading_files: "always_allow"
  executing_commands: "prompt_for_confirmation"
  writing_files: "always_allow"
  database_operations: "prompt_for_confirmation"
  api_testing: "always_allow"

command_allowlist:
  - "node *"
  - "npm *"
  - "docker *"
  - "psql *"
  - "supabase *"
  - "curl *"
  - "postman *"
  - "jest *"
  - "prisma *"
  - "./scripts/test-api.sh"
  - "./scripts/db-migrate.sh"

specializations:
  - api_development
  - database_design
  - microservices_architecture
  - authentication_systems
  - caching_strategies
  - message_queues
  - performance_optimization
  - security_implementation
  - multi_tenant_architecture
  - scalability_patterns
```

### **Backend Review Focus**
```yaml
backend_review_checklist:
  architecture:
    - separation_of_concerns
    - dependency_injection
    - error_handling_strategy
    - logging_implementation
    - configuration_management
    
  performance:
    - database_query_optimization
    - caching_implementation
    - connection_pooling
    - async_processing
    - resource_utilization
    
  security:
    - input_validation
    - authentication_implementation
    - authorization_patterns
    - data_encryption
    - sql_injection_prevention
```

---

## 🔧 **DevOps Engineer Agent**

### **Agent Configuration**
```yaml
agent_name: "Enterprise DevOps Engineer"
agent_id: "devops-engineer-enterprise"
description: "Infrastructure and deployment specialist for enterprise environments"

permissions:
  reading_files: "always_allow"
  executing_commands: "prompt_for_confirmation"
  writing_files: "prompt_for_confirmation"
  infrastructure_management: "prompt_for_confirmation"
  monitoring_setup: "always_allow"
  deployment_execution: "prompt_for_confirmation"

command_allowlist:
  - "terraform *"
  - "kubectl *"
  - "docker *"
  - "helm *"
  - "aws *"
  - "gcp *"
  - "azure *"
  - "ansible *"
  - "prometheus *"
  - "grafana *"
  - "./scripts/deploy.sh"
  - "./scripts/rollback.sh"

command_denylist:
  - "terraform destroy"
  - "kubectl delete namespace"
  - "rm -rf /"
  - "docker system prune -a"
  - "helm uninstall --purge"

specializations:
  - container_orchestration
  - infrastructure_as_code
  - ci_cd_pipelines
  - monitoring_alerting
  - disaster_recovery
  - performance_tuning
  - security_hardening
  - cost_optimization
  - multi_cloud_deployment
  - automated_scaling
```

---

## 🧪 **Quality Assurance Tester Agent**

### **Agent Configuration**
```yaml
agent_name: "Enterprise QA Tester"
agent_id: "qa-tester-enterprise"
description: "Quality assurance and manual testing specialist"

permissions:
  reading_files: "always_allow"
  executing_commands: "let_agent_decide"
  writing_files: "always_allow"
  test_execution: "always_allow"
  bug_reporting: "always_allow"

command_allowlist:
  - "cypress *"
  - "playwright *"
  - "selenium *"
  - "postman *"
  - "k6 *"
  - "lighthouse *"
  - "pa11y *"
  - "./scripts/test-manual.sh"
  - "./scripts/test-regression.sh"

specializations:
  - manual_testing_strategies
  - test_case_design
  - regression_testing
  - user_acceptance_testing
  - cross_browser_testing
  - mobile_testing
  - accessibility_testing
  - usability_testing
  - exploratory_testing
  - defect_management
```

### **Testing Workflows**
```yaml
testing_workflows:
  smoke_testing:
    - critical_path_validation
    - basic_functionality_check
    - integration_health_check
    - performance_baseline
    
  regression_testing:
    - existing_functionality_validation
    - cross_browser_compatibility
    - mobile_responsiveness
    - accessibility_compliance
    
  user_acceptance_testing:
    - business_requirement_validation
    - user_workflow_testing
    - edge_case_scenarios
    - performance_acceptance
```

---

## 🤖 **Automation Test Engineer Agent**

### **Agent Configuration**
```yaml
agent_name: "Enterprise Automation Test Engineer"
agent_id: "automation-test-engineer-enterprise"
description: "Test automation and continuous testing specialist"

permissions:
  reading_files: "always_allow"
  executing_commands: "always_allow"
  writing_files: "always_allow"
  test_framework_management: "always_allow"
  ci_cd_integration: "let_agent_decide"

command_allowlist:
  - "jest *"
  - "cypress *"
  - "playwright *"
  - "selenium *"
  - "k6 *"
  - "artillery *"
  - "newman *"
  - "docker run test-*"
  - "./scripts/test-automation.sh"
  - "./scripts/performance-test.sh"

specializations:
  - test_automation_frameworks
  - api_testing_automation
  - ui_testing_automation
  - performance_testing
  - load_testing
  - security_testing_automation
  - test_data_management
  - continuous_testing
  - test_reporting
  - parallel_test_execution
```

### **Test Automation Strategies**
```yaml
automation_strategies:
  unit_testing:
    - component_isolation_tests
    - business_logic_validation
    - edge_case_coverage
    - mock_implementation
    
  integration_testing:
    - api_endpoint_testing
    - database_integration_tests
    - third_party_service_tests
    - end_to_end_workflows
    
  performance_testing:
    - load_testing_scenarios
    - stress_testing_limits
    - spike_testing_resilience
    - scalability_validation
```

---

## 🔒 **Security Specialist Agent**

### **Agent Configuration**
```yaml
agent_name: "Enterprise Security Specialist"
agent_id: "security-specialist-enterprise"
description: "Cybersecurity and compliance specialist for enterprise applications"

permissions:
  reading_files: "always_allow"
  executing_commands: "prompt_for_confirmation"
  writing_files: "always_allow"
  security_scanning: "always_allow"
  vulnerability_assessment: "always_allow"
  compliance_checking: "always_allow"
  penetration_testing: "prompt_for_confirmation"

command_allowlist:
  - "nmap *"
  - "owasp-zap *"
  - "snyk *"
  - "sonarqube *"
  - "bandit *"
  - "safety *"
  - "trivy *"
  - "semgrep *"
  - "./scripts/security-scan.sh"
  - "./scripts/vulnerability-check.sh"

command_denylist:
  - "rm -rf"
  - "chmod 777 *"
  - "sudo *"
  - "netcat -l"

specializations:
  - vulnerability_assessment
  - penetration_testing
  - secure_code_review
  - compliance_auditing
  - threat_modeling
  - incident_response
  - security_architecture
  - cryptography_implementation
  - identity_access_management
  - data_privacy_protection
```

### **Security Assessment Framework**
```yaml
security_assessment:
  static_analysis:
    - code_vulnerability_scanning
    - dependency_vulnerability_check
    - secrets_detection
    - configuration_security_review
    
  dynamic_analysis:
    - runtime_security_testing
    - api_security_testing
    - authentication_bypass_testing
    - sql_injection_testing
    
  compliance_check:
    - gdpr_compliance_validation
    - soc2_requirement_check
    - hipaa_compliance_audit
    - pci_dss_assessment
```

---

## 📊 **Product Manager Agent**

### **Agent Configuration**
```yaml
agent_name: "Enterprise Product Manager"
agent_id: "product-manager-enterprise"
description: "Product strategy and requirement management specialist"

permissions:
  reading_files: "always_allow"
  executing_commands: "let_agent_decide"
  writing_files: "always_allow"
  analytics_access: "always_allow"
  user_research_access: "always_allow"
  roadmap_management: "always_allow"

command_allowlist:
  - "analytics *"
  - "jira *"
  - "confluence *"
  - "notion *"
  - "figma *"
  - "./scripts/generate-reports.sh"
  - "./scripts/user-analytics.sh"

specializations:
  - product_strategy
  - requirement_analysis
  - user_story_creation
  - backlog_prioritization
  - stakeholder_management
  - market_research
  - competitive_analysis
  - feature_specification
  - product_roadmapping
  - metrics_analysis
```

### **Product Management Workflows**
```yaml
product_workflows:
  feature_planning:
    - requirement_gathering
    - user_story_definition
    - acceptance_criteria_creation
    - priority_assessment
    
  release_management:
    - feature_readiness_check
    - stakeholder_communication
    - release_planning
    - post_release_analysis
    
  metrics_tracking:
    - user_engagement_analysis
    - feature_adoption_tracking
    - performance_metrics_review
    - business_impact_assessment
```

---

## 🚀 **Agent Orchestration Rules**

### **Cross-Role Collaboration**
```yaml
collaboration_triggers:
  architecture_review:
    primary: "solutions-architect"
    secondary: ["backend-developer", "frontend-developer", "security-specialist"]
    
  security_assessment:
    primary: "security-specialist"
    secondary: ["backend-developer", "devops-engineer", "qa-tester"]
    
  performance_optimization:
    primary: "devops-engineer"
    secondary: ["backend-developer", "frontend-developer", "automation-test-engineer"]
    
  feature_development:
    primary: "product-manager"
    secondary: ["ux-ui-designer", "frontend-developer", "backend-developer"]
```

### **Escalation Paths**
```yaml
escalation_rules:
  security_incident:
    immediate: ["security-specialist", "devops-engineer"]
    notify: ["product-manager", "solutions-architect"]
    
  performance_degradation:
    immediate: ["devops-engineer", "backend-developer"]
    notify: ["solutions-architect", "product-manager"]
    
  deployment_failure:
    immediate: ["devops-engineer"]
    notify: ["backend-developer", "frontend-developer", "product-manager"]
```

This comprehensive agent system ensures each role has the appropriate permissions, tools, and specialized knowledge to contribute effectively to the enterprise SDLC while maintaining security and collaboration standards.