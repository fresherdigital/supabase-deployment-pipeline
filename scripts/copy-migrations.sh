#!/bin/bash

# Copy migrations from source Supabase project
set -e

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# Load shared utilities and configuration
source "$SCRIPT_DIR/utils.sh"

# Usage function
show_usage() {
    echo "Usage: $0 [OPTIONS]"
    echo ""
    echo "Copy migrations from source Supabase project for analysis and processing."
    echo ""
    echo "Options:"
    echo "  -c, --config FILE    Configuration file (default: config/project.env)"
    echo "  -s, --source DIR     Source project directory (overrides config)"
    echo "  -m, --migrations DIR Migration subdirectory (default: supabase/migrations)"
    echo "  -d, --dest DIR       Destination directory (default: original-migrations)"
    echo "  -v, --verbose        Enable verbose logging"
    echo "  -h, --help           Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0                                    # Use default configuration"
    echo "  $0 -s /path/to/project                # Override source directory"
    echo "  $0 -c config/production.env          # Use specific config file"
    echo "  $0 -s /path/to/project -v             # Verbose output"
}

# Parse command line arguments
CONFIG_FILE="config/project.env"
SOURCE_OVERRIDE=""
MIGRATIONS_OVERRIDE=""
DEST_OVERRIDE=""
VERBOSE_OVERRIDE=""

while [[ $# -gt 0 ]]; do
    case $1 in
        -c|--config)
            CONFIG_FILE="$2"
            shift 2
            ;;
        -s|--source)
            SOURCE_OVERRIDE="$2"
            shift 2
            ;;
        -m|--migrations)
            MIGRATIONS_OVERRIDE="$2"
            shift 2
            ;;
        -d|--dest)
            DEST_OVERRIDE="$2"
            shift 2
            ;;
        -v|--verbose)
            VERBOSE_OVERRIDE="true"
            shift
            ;;
        -h|--help)
            show_usage
            exit 0
            ;;
        *)
            error "Unknown option: $1"
            show_usage
            exit 1
            ;;
    esac
done

# Load configuration
cd "$PROJECT_ROOT"
if ! load_config "$CONFIG_FILE"; then
    exit 1
fi

# Apply overrides
[[ -n "$SOURCE_OVERRIDE" ]] && SOURCE_PROJECT_DIR="$SOURCE_OVERRIDE"
[[ -n "$MIGRATIONS_OVERRIDE" ]] && MIGRATIONS_SUBDIR="$MIGRATIONS_OVERRIDE"
[[ -n "$VERBOSE_OVERRIDE" ]] && VERBOSE_LOGGING="$VERBOSE_OVERRIDE"

# Set paths based on configuration
SOURCE_MIGRATIONS="$SOURCE_PROJECT_DIR/$MIGRATIONS_SUBDIR"
DEST_DIR="${DEST_OVERRIDE:-$PROJECT_ROOT/original-migrations}"

log "Migration Copy Tool"
log "==================="
echo

info "Project: $PROJECT_NAME"
info "Source: $SOURCE_PROJECT_DIR"
info "Migrations: $SOURCE_MIGRATIONS"
info "Destination: $DEST_DIR"
echo

# Validate source directory exists
if [[ ! -d "$SOURCE_MIGRATIONS" ]]; then
    error "Source migration directory not found: $SOURCE_MIGRATIONS"
    error "Please check your configuration and ensure the source project exists"
    exit 1
fi

# Count source files
SOURCE_COUNT=$(ls "$SOURCE_MIGRATIONS"/*.sql 2>/dev/null | wc -l)
log "Found $SOURCE_COUNT migration files in source application"

if [[ $SOURCE_COUNT -eq 0 ]]; then
    error "No migration files found in source directory"
    exit 1
fi

# Clear destination directory
if [[ -d "$DEST_DIR" ]]; then
    log "Clearing destination directory..."
    rm -rf "$DEST_DIR"/*
fi

# Copy all migration files
log "Copying migration files..."
cp "$SOURCE_MIGRATIONS"/*.sql "$DEST_DIR/"

# Verify copy
DEST_COUNT=$(ls "$DEST_DIR"/*.sql 2>/dev/null | wc -l)
log "Copied $DEST_COUNT files to original-migrations/"

if [[ $SOURCE_COUNT -ne $DEST_COUNT ]]; then
    error "File count mismatch! Source: $SOURCE_COUNT, Destination: $DEST_COUNT"
    exit 1
fi

success "Migration files copied successfully!"
echo

# Analyze naming patterns
log "Analyzing file naming patterns..."
PROPER_NAMES=$(ls "$DEST_DIR"/*.sql | grep -E "_[^/]*\.sql$" | wc -l)
IMPROPER_NAMES=$(ls "$DEST_DIR"/*.sql | grep -E "-[^/]*\.sql$" | wc -l)

echo "📊 Analysis Results:"
echo "  - Total files: $DEST_COUNT"
echo "  - Proper naming (underscore): $PROPER_NAMES"
echo "  - Improper naming (hyphens): $IMPROPER_NAMES"
echo

if [[ $IMPROPER_NAMES -gt 0 ]]; then
    warn "$IMPROPER_NAMES files need naming fixes"
    echo "Run './scripts/fix-naming.sh' to fix naming issues"
else
    success "All files have proper naming!"
fi

# Show timeline analysis
log "Migration timeline analysis:"
if [[ $DEST_COUNT -gt 0 ]]; then
    OLDEST_FILE=$(ls "$DEST_DIR"/*.sql | head -1)
    NEWEST_FILE=$(ls "$DEST_DIR"/*.sql | tail -1)
    
    # Extract timestamps more safely
    OLDEST=$(basename "$OLDEST_FILE" | grep -o '^[0-9]\{14\}' || echo "unknown")
    NEWEST=$(basename "$NEWEST_FILE" | grep -o '^[0-9]\{14\}' || echo "unknown")
    
    if [[ "$OLDEST" != "unknown" && "$NEWEST" != "unknown" ]]; then
        # Format dates for display
        OLD_FORMATTED=$(echo "$OLDEST" | sed 's/\(20[0-9][0-9]\)\([0-9][0-9]\)\([0-9][0-9]\)\([0-9][0-9]\)\([0-9][0-9]\)\([0-9][0-9]\)/\1-\2-\3 \4:\5:\6/')
        NEW_FORMATTED=$(echo "$NEWEST" | sed 's/\(20[0-9][0-9]\)\([0-9][0-9]\)\([0-9][0-9]\)\([0-9][0-9]\)\([0-9][0-9]\)\([0-9][0-9]\)/\1-\2-\3 \4:\5:\6/')
        
        echo "  - Oldest: $OLD_FORMATTED"
        echo "  - Newest: $NEW_FORMATTED"
        
        # Calculate span in days
        if command -v date >/dev/null 2>&1; then
            OLD_EPOCH=$(date -j -f "%Y%m%d%H%M%S" "$OLDEST" "+%s" 2>/dev/null || echo "0")
            NEW_EPOCH=$(date -j -f "%Y%m%d%H%M%S" "$NEWEST" "+%s" 2>/dev/null || echo "0")
            if [[ "$OLD_EPOCH" != "0" && "$NEW_EPOCH" != "0" ]]; then
                SPAN_DAYS=$(( (NEW_EPOCH - OLD_EPOCH) / 86400 ))
                echo "  - Span: $SPAN_DAYS days"
            fi
        fi
    else
        warn "Could not parse migration timestamps for timeline analysis"
    fi
else
    warn "No migration files found for timeline analysis"
fi
echo

success "Copy operation completed!"
log "Next step: Run './scripts/fix-naming.sh' to fix file naming issues"