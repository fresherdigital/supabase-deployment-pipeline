#!/bin/bash

# Shared utility functions for Supabase Deployment Pipeline
# This file is sourced by other scripts to provide common functionality

# Colors for output
export RED='\033[0;31m'
export GREEN='\033[0;32m'
export YELLOW='\033[1;33m'
export BLUE='\033[0;34m'
export PURPLE='\033[0;35m'
export CYAN='\033[0;36m'
export NC='\033[0m' # No Color

# Logging functions
log() {
    echo -e "${BLUE}[$(date +'%H:%M:%S')]${NC} $1"
}

error() {
    echo -e "${RED}[$(date +'%H:%M:%S')] ERROR:${NC} $1" >&2
}

success() {
    echo -e "${GREEN}[$(date +'%H:%M:%S')] SUCCESS:${NC} $1"
}

warn() {
    echo -e "${YELLOW}[$(date +'%H:%M:%S')] WARNING:${NC} $1"
}

info() {
    echo -e "${CYAN}[$(date +'%H:%M:%S')] INFO:${NC} $1"
}

debug() {
    if [[ "${VERBOSE_LOGGING}" == "true" ]]; then
        echo -e "${PURPLE}[$(date +'%H:%M:%S')] DEBUG:${NC} $1"
    fi
}

# Configuration loading
load_config() {
    local config_file="${1:-config/project.env}"
    
    if [[ ! -f "$config_file" ]]; then
        error "Configuration file not found: $config_file"
        error "Please copy config/project.env.example to $config_file and customize it"
        return 1
    fi
    
    # Load configuration
    source "$config_file"
    debug "Configuration loaded from $config_file"
    
    # Validate required settings
    validate_config
}

# Configuration validation
validate_config() {
    local errors=0
    
    # Required settings
    local required_vars=(
        "PROJECT_NAME"
        "SOURCE_PROJECT_DIR" 
        "MIGRATIONS_SUBDIR"
    )
    
    for var in "${required_vars[@]}"; do
        if [[ -z "${!var}" ]]; then
            error "Required configuration variable not set: $var"
            ((errors++))
        fi
    done
    
    # Validate source project directory
    if [[ -n "$SOURCE_PROJECT_DIR" && ! -d "$SOURCE_PROJECT_DIR" ]]; then
        error "Source project directory does not exist: $SOURCE_PROJECT_DIR"
        ((errors++))
    fi
    
    # Validate migrations directory
    local migrations_dir="$SOURCE_PROJECT_DIR/$MIGRATIONS_SUBDIR"
    if [[ -n "$SOURCE_PROJECT_DIR" && -n "$MIGRATIONS_SUBDIR" && ! -d "$migrations_dir" ]]; then
        error "Migrations directory does not exist: $migrations_dir"
        ((errors++))
    fi
    
    if [[ $errors -gt 0 ]]; then
        error "Configuration validation failed with $errors error(s)"
        return 1
    fi
    
    success "Configuration validation passed"
    return 0
}

# Environment detection
get_environment() {
    local env="${1:-}"
    
    # If no environment specified, try to detect from branch or default to dev
    if [[ -z "$env" ]]; then
        if command -v supabase >/dev/null 2>&1; then
            # Try to get current Supabase branch
            local current_branch=$(supabase branches list 2>/dev/null | grep "^*" | awk '{print $2}' || echo "")
            if [[ -n "$current_branch" ]]; then
                case "$current_branch" in
                    "$PROD_BRANCH"|main|production)
                        env="prod"
                        ;;
                    "$STAGING_BRANCH"|staging|stage)
                        env="staging"
                        ;;
                    "$DEV_BRANCH"|dev|development)
                        env="dev"
                        ;;
                    *)
                        env="dev"
                        ;;
                esac
            else
                env="dev"
            fi
        else
            env="dev"
        fi
    fi
    
    echo "$env"
}

# Get environment-specific configuration
get_env_config() {
    local env="$1"
    local config_type="$2"
    
    case "$env" in
        prod|production)
            case "$config_type" in
                project_ref) echo "$PROD_PROJECT_REF" ;;
                db_url) echo "$PROD_DB_URL" ;;
                service_role_key) echo "$PROD_SERVICE_ROLE_KEY" ;;
                anon_key) echo "$PROD_ANON_KEY" ;;
                branch) echo "$PROD_BRANCH" ;;
                *) echo "" ;;
            esac
            ;;
        staging|stage)
            case "$config_type" in
                project_ref) echo "$STAGING_PROJECT_REF" ;;
                db_url) echo "$STAGING_DB_URL" ;;
                service_role_key) echo "$STAGING_SERVICE_ROLE_KEY" ;;
                anon_key) echo "$STAGING_ANON_KEY" ;;
                branch) echo "$STAGING_BRANCH" ;;
                *) echo "" ;;
            esac
            ;;
        dev|development)
            case "$config_type" in
                project_ref) echo "$DEV_PROJECT_REF" ;;
                db_url) echo "$DEV_DB_URL" ;;
                service_role_key) echo "$DEV_SERVICE_ROLE_KEY" ;;
                anon_key) echo "$DEV_ANON_KEY" ;;
                branch) echo "$DEV_BRANCH" ;;
                *) echo "" ;;
            esac
            ;;
        *)
            echo ""
            ;;
    esac
}

# Check if Supabase CLI is available and authenticated
check_supabase_cli() {
    if ! command -v supabase >/dev/null 2>&1; then
        error "Supabase CLI is not installed or not in PATH"
        error "Install it from: https://supabase.com/docs/guides/cli"
        return 1
    fi
    
    # Check if logged in (this will fail silently if not logged in)
    if ! supabase projects list >/dev/null 2>&1; then
        warn "Supabase CLI might not be authenticated"
        warn "Run 'supabase login' to authenticate"
        return 1
    fi
    
    debug "Supabase CLI is available and authenticated"
    return 0
}

# Create timestamped backup directory
create_backup_dir() {
    local backup_base="${1:-backups}"
    local timestamp=$(date +%Y%m%d_%H%M%S)
    local backup_dir="$backup_base/${PROJECT_NAME}_${timestamp}"
    
    mkdir -p "$backup_dir"
    echo "$backup_dir"
}

# Validate migration file naming
validate_migration_filename() {
    local filename="$1"
    local pattern="${MIGRATION_FILE_PATTERN:-^[0-9]{14}_.*\.sql$}"
    
    if [[ $filename =~ $pattern ]]; then
        return 0
    else
        return 1
    fi
}

# Send notification (if webhook configured)
send_notification() {
    local message="$1"
    local level="${2:-info}"
    
    if [[ -n "$NOTIFICATION_WEBHOOK_URL" ]]; then
        # Basic webhook notification (customize based on your service)
        curl -X POST "$NOTIFICATION_WEBHOOK_URL" \
            -H "Content-Type: application/json" \
            -d "{\"text\":\"[$PROJECT_NAME] $message\", \"level\":\"$level\"}" \
            >/dev/null 2>&1 || true
    fi
    
    # Also log the message
    case "$level" in
        error) error "$message" ;;
        warning) warn "$message" ;;
        success) success "$message" ;;
        *) info "$message" ;;
    esac
}

# Progress indicator for long operations
show_progress() {
    local pid=$1
    local message="$2"
    local spin='-\|/'
    local i=0
    
    printf "%s " "$message"
    while kill -0 $pid 2>/dev/null; do
        printf "\b${spin:$i:1}"
        i=$(((i+1)%4))
        sleep 0.1
    done
    printf "\b✓\n"
}

# Check if running in CI environment
is_ci_environment() {
    [[ -n "$CI" || -n "$GITHUB_ACTIONS" || -n "$GITLAB_CI" || -n "$JENKINS_URL" ]]
}

# Require approval for sensitive operations
require_approval() {
    local operation="$1"
    local environment="$2"
    
    # Skip approval in CI or if not required
    if is_ci_environment || [[ "$REQUIRE_PROD_APPROVAL" != "true" ]]; then
        return 0
    fi
    
    # Always require approval for production
    if [[ "$environment" == "prod" || "$environment" == "production" ]]; then
        warn "This operation will affect PRODUCTION environment: $operation"
        echo -n "Type 'YES' to confirm: "
        read -r confirmation
        if [[ "$confirmation" != "YES" ]]; then
            error "Operation cancelled by user"
            return 1
        fi
    fi
    
    return 0
}