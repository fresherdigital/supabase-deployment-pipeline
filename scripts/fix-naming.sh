#!/bin/bash

# Fix migration file naming issues (hyphens → underscores)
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
SOURCE_DIR="$PROJECT_ROOT/original-migrations"
DEST_DIR="$PROJECT_ROOT/fixed-migrations"

log "Migration Naming Fix Tool"
log "========================="
echo

# Validate source directory exists
if [[ ! -d "$SOURCE_DIR" ]]; then
    error "Source directory not found: $SOURCE_DIR"
    error "Run './scripts/copy-migrations.sh' first"
    exit 1
fi

# Count files
SOURCE_COUNT=$(ls "$SOURCE_DIR"/*.sql 2>/dev/null | wc -l)
if [[ $SOURCE_COUNT -eq 0 ]]; then
    error "No migration files found in $SOURCE_DIR"
    exit 1
fi

log "Found $SOURCE_COUNT migration files to process"

# Clear and prepare destination directory
if [[ -d "$DEST_DIR" ]]; then
    log "Clearing destination directory..."
    rm -rf "$DEST_DIR"/*
else
    mkdir -p "$DEST_DIR"
fi

# Create backup before processing
BACKUP_DIR="$PROJECT_ROOT/backups/naming-fix-$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"
cp -r "$SOURCE_DIR"/* "$BACKUP_DIR/"
log "Created backup at: $BACKUP_DIR"

echo
log "Processing migration files..."

FIXED_COUNT=0
ALREADY_CORRECT=0

# Process each file
for file in "$SOURCE_DIR"/*.sql; do
    if [[ ! -f "$file" ]]; then
        continue
    fi
    
    filename=$(basename "$file")
    echo -n "  Processing: $filename ... "
    
    # Check if already properly named (has underscore after timestamp)
    if [[ $filename =~ ^[0-9]{14}_.*\.sql$ ]]; then
        # Already properly named, just copy
        cp "$file" "$DEST_DIR/"
        echo -e "${GREEN}already correct${NC}"
        ((ALREADY_CORRECT++))
    else
        # Need to fix naming
        # Extract timestamp and description parts
        if [[ $filename =~ ^([0-9]{14})([-_])(.*)\.sql$ ]]; then
            timestamp="${BASH_REMATCH[1]}"
            separator="${BASH_REMATCH[2]}"
            description="${BASH_REMATCH[3]}"
            
            # Replace all hyphens with underscores in the description part
            description_fixed=$(echo "$description" | sed 's/-/_/g')
            
            # Create new filename with underscore separator
            new_filename="${timestamp}_${description_fixed}.sql"
            
            # Copy with new name
            cp "$file" "$DEST_DIR/$new_filename"
            echo -e "${YELLOW}fixed → $new_filename${NC}"
            ((FIXED_COUNT++))
        else
            echo -e "${RED}FAILED - invalid format${NC}"
            warn "Skipping file with invalid format: $filename"
        fi
    fi
done

echo
success "Naming fix completed!"
echo "📊 Results:"
echo "  - Files processed: $SOURCE_COUNT"
echo "  - Already correct: $ALREADY_CORRECT"
echo "  - Fixed: $FIXED_COUNT"
echo "  - Total output: $((ALREADY_CORRECT + FIXED_COUNT))"

# Verify results
DEST_COUNT=$(ls "$DEST_DIR"/*.sql 2>/dev/null | wc -l)
if [[ $DEST_COUNT -ne $SOURCE_COUNT ]]; then
    error "Output count mismatch! Expected: $SOURCE_COUNT, Got: $DEST_COUNT"
    exit 1
fi

# Validate all files now have proper naming
PROPER_COUNT=$(ls "$DEST_DIR"/*.sql | grep -E "_[^/]*\.sql$" | wc -l)
if [[ $PROPER_COUNT -ne $DEST_COUNT ]]; then
    error "Some files still have improper naming!"
    exit 1
fi

echo
success "All $DEST_COUNT files now have proper naming!"
log "Files are ready in: fixed-migrations/"
echo

# Show some examples of the fixes made
if [[ $FIXED_COUNT -gt 0 ]]; then
    log "Examples of naming fixes:"
    # Show first few fixed files as examples
    for file in "$SOURCE_DIR"/*.sql; do
        filename=$(basename "$file")
        if [[ ! $filename =~ ^[0-9]{14}_.*\.sql$ ]]; then
            # This was a file that got fixed
            if [[ $filename =~ ^([0-9]{14})([-_])(.*)\.sql$ ]]; then
                timestamp="${BASH_REMATCH[1]}"
                description="${BASH_REMATCH[3]}"
                description_fixed=$(echo "$description" | sed 's/-/_/g')
                new_filename="${timestamp}_${description_fixed}.sql"
                echo "  - $filename → $new_filename"
                
                # Only show first 3 examples
                ((examples_shown++))
                if [[ $examples_shown -ge 3 ]]; then
                    if [[ $FIXED_COUNT -gt 3 ]]; then
                        echo "  - ... and $((FIXED_COUNT - 3)) more"
                    fi
                    break
                fi
            fi
        fi
    done
fi

echo
success "Ready for next step!"
log "Run './scripts/validate-migrations.sh' to validate SQL syntax"