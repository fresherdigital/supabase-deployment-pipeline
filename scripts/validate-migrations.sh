#!/bin/bash

# Validate migration SQL syntax and structure
set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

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

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
SOURCE_DIR="$PROJECT_ROOT/fixed-migrations"
REPORT_FILE="$PROJECT_ROOT/analysis/validation-report-$(date +%Y%m%d_%H%M%S).txt"

log "Migration Validation Tool"
log "========================="
echo

# Check if fixed-migrations directory exists
if [[ ! -d "$SOURCE_DIR" ]]; then
    error "Fixed migrations directory not found: $SOURCE_DIR"
    error "Run './scripts/fix-naming.sh' first"
    exit 1
fi

# Count files
MIGRATION_COUNT=$(ls "$SOURCE_DIR"/*.sql 2>/dev/null | wc -l)
if [[ $MIGRATION_COUNT -eq 0 ]]; then
    error "No migration files found in $SOURCE_DIR"
    exit 1
fi

log "Found $MIGRATION_COUNT migration files to validate"

# Prepare report file
mkdir -p "$(dirname "$REPORT_FILE")"
echo "Migration Validation Report" > "$REPORT_FILE"
echo "Generated: $(date)" >> "$REPORT_FILE"
echo "=========================================" >> "$REPORT_FILE"
echo >> "$REPORT_FILE"

# Validation counters
VALID_COUNT=0
INVALID_COUNT=0
WARNING_COUNT=0

# Check if psql is available for syntax validation
PSQL_AVAILABLE=false
if command -v psql >/dev/null 2>&1; then
    PSQL_AVAILABLE=true
    log "PostgreSQL client available - will perform syntax validation"
else
    warn "PostgreSQL client not available - skipping syntax validation"
fi

echo
log "Validating migration files..."

# Process each migration file
for file in "$SOURCE_DIR"/*.sql; do
    if [[ ! -f "$file" ]]; then
        continue
    fi
    
    filename=$(basename "$file")
    echo -n "  Validating: $filename ... "
    
    # Initialize validation results for this file
    file_valid=true
    file_warnings=()
    
    # Basic file checks
    if [[ ! -r "$file" ]]; then
        echo -e "${RED}FAILED - not readable${NC}"
        echo "FAILED: $filename - File not readable" >> "$REPORT_FILE"
        ((INVALID_COUNT++))
        continue
    fi
    
    # Check file size
    file_size=$(wc -c < "$file")
    if [[ $file_size -eq 0 ]]; then
        echo -e "${RED}FAILED - empty file${NC}"
        echo "FAILED: $filename - Empty file" >> "$REPORT_FILE"
        ((INVALID_COUNT++))
        continue
    fi
    
    # Check for basic SQL structure
    if ! grep -qi "CREATE\|ALTER\|INSERT\|UPDATE\|DELETE\|DROP" "$file"; then
        file_warnings+=("No SQL DDL/DML statements found")
    fi
    
    # Check for potentially dangerous operations
    if grep -qi "DROP TABLE\|DROP DATABASE\|TRUNCATE" "$file"; then
        file_warnings+=("Contains potentially dangerous DROP/TRUNCATE operations")
    fi
    
    # Check for transaction management
    if grep -qi "BEGIN\|COMMIT\|ROLLBACK" "$file"; then
        file_warnings+=("Contains explicit transaction management - migrations handle this automatically")
    fi
    
    # Syntax validation using psql (if available)
    syntax_valid=true
    if [[ "$PSQL_AVAILABLE" == "true" ]]; then
        # Create a temporary test to validate syntax
        if ! psql -d postgresql://postgres:postgres@localhost/postgres -f "$file" --single-transaction --dry-run >/dev/null 2>&1; then
            # Note: --dry-run isn't available in all psql versions, so we'll use a different approach
            # Try to parse the SQL using psql's \i command with error catching
            syntax_error=$(psql -d postgresql://postgres:postgres@localhost/postgres -c "\\i $file" 2>&1 | grep -i error | head -1 || true)
            if [[ -n "$syntax_error" ]]; then
                file_warnings+=("Potential syntax issue: $syntax_error")
            fi
        fi
    fi
    
    # Check naming convention compliance
    if [[ ! $filename =~ ^[0-9]{14}_[a-zA-Z0-9_]+\.sql$ ]]; then
        file_warnings+=("Filename doesn't follow strict naming convention")
    fi
    
    # Determine final status
    if [[ ${#file_warnings[@]} -eq 0 ]]; then
        echo -e "${GREEN}valid${NC}"
        echo "VALID: $filename" >> "$REPORT_FILE"
        ((VALID_COUNT++))
    else
        echo -e "${YELLOW}warnings (${#file_warnings[@]})${NC}"
        echo "WARNINGS: $filename" >> "$REPORT_FILE"
        for warning in "${file_warnings[@]}"; do
            echo "  - $warning" >> "$REPORT_FILE"
        done
        ((WARNING_COUNT++))
    fi
done

echo >> "$REPORT_FILE"
echo "Summary:" >> "$REPORT_FILE"
echo "  Valid: $VALID_COUNT" >> "$REPORT_FILE"
echo "  Warnings: $WARNING_COUNT" >> "$REPORT_FILE"
echo "  Invalid: $INVALID_COUNT" >> "$REPORT_FILE"
echo "  Total: $MIGRATION_COUNT" >> "$REPORT_FILE"

echo
success "Validation completed!"
echo "📊 Results:"
echo "  - Valid: $VALID_COUNT"
echo "  - Warnings: $WARNING_COUNT" 
echo "  - Invalid: $INVALID_COUNT"
echo "  - Total: $MIGRATION_COUNT"

if [[ $INVALID_COUNT -gt 0 ]]; then
    error "Found $INVALID_COUNT invalid migration files!"
    echo "Check the report: $REPORT_FILE"
    exit 1
fi

if [[ $WARNING_COUNT -gt 0 ]]; then
    warn "Found $WARNING_COUNT files with warnings"
    echo "Review the report: $REPORT_FILE"
fi

echo
success "All files passed basic validation!"
log "Report saved to: $REPORT_FILE"
echo

if [[ $WARNING_COUNT -eq 0 && $INVALID_COUNT -eq 0 ]]; then
    success "Ready for next step!"
    log "Run './scripts/test-sequence.sh' to test migration sequence"
fi