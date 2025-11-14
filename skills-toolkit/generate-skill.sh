#!/bin/bash
# Skills Framework Generator
# Creates new skills with proper structure and conventions

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Arguments
SKILL_NAME="$1"
SKILL_TYPE="${2:-simple}"  # simple|bundled|full

# Validation
if [ -z "$SKILL_NAME" ]; then
    echo "Usage: $0 <skill-name> [simple|bundled|full]"
    echo "  simple  - Single SKILL.md file (default)"
    echo "  bundled - Includes resource directories"
    echo "  full    - All features including CHANGELOG"
    exit 1
fi

# Ensure we're in the skills directory
if [[ ! -d ~/.claude/skills ]] && [[ ! -d .claude/skills ]]; then
    echo -e "${YELLOW}No skills directory found. Creating ~/.claude/skills/${NC}"
    mkdir -p ~/.claude/skills
    cd ~/.claude/skills
elif [[ -d .claude/skills ]]; then
    cd .claude/skills
else
    cd ~/.claude/skills
fi

# Check if skill already exists
if [ -d "$SKILL_NAME" ]; then
    echo "Error: Skill '$SKILL_NAME' already exists"
    exit 1
fi

echo -e "${GREEN}Creating skill: $SKILL_NAME (type: $SKILL_TYPE)${NC}"

# Create skill directory
mkdir -p "$SKILL_NAME"
cd "$SKILL_NAME"

# Generate SKILL.md with proper frontmatter
cat > SKILL.md << EOF
---
name: $SKILL_NAME
description: WHAT it does and WHEN to use it. Be specific about triggers and use cases. Include concrete keywords Claude will match. Max 1024 chars.
maturity: experimental
version: 1.0.0
---

# ${SKILL_NAME//-/ }

## Overview

Brief description of what this skill accomplishes and why it exists.

**When to use:**
- Specific trigger condition 1 (e.g., "when user asks to...")
- Specific trigger condition 2 (e.g., "when implementing...")
- Specific trigger condition 3 (e.g., "when debugging...")

**Announce:** "I'm using the $SKILL_NAME skill to [specific action]"

## Process

### Step 1: [Action Name]

Description of first step.

\`\`\`bash
# Example command or code
\`\`\`

### Step 2: [Action Name]

Description of second step.

### Step 3: [Action Name]

Description of final step.

## Validation

How to verify the skill worked correctly:

- [ ] Check that [specific outcome 1]
- [ ] Verify [specific outcome 2]
- [ ] Ensure [specific outcome 3]

## Common Issues

**Issue 1:** [Problem description]
- **Solution:** [How to fix]

**Issue 2:** [Problem description]
- **Solution:** [How to fix]

## Examples

### Example 1: [Scenario]

\`\`\`bash
# Commands or code for this scenario
\`\`\`

### Example 2: [Scenario]

\`\`\`bash
# Commands or code for this scenario
\`\`\`
EOF

# Add structure based on type
if [[ "$SKILL_TYPE" == "bundled" ]] || [[ "$SKILL_TYPE" == "full" ]]; then
    echo -e "${GREEN}Adding resource directories...${NC}"

    # Create resource directories
    mkdir -p scripts templates reference

    # Add example script
    cat > scripts/example.sh << 'EOF'
#!/bin/bash
# Example script for skill
echo "This is an example script"
EOF
    chmod +x scripts/example.sh

    # Add example template
    cat > templates/example.tpl << 'EOF'
# Example Template
This is a template file for {{VARIABLE}}
EOF

    # Add reference doc
    cat > reference/README.md << 'EOF'
# Reference Documentation

Additional reference materials for this skill.
EOF
fi

# Add CHANGELOG for full type
if [[ "$SKILL_TYPE" == "full" ]]; then
    echo -e "${GREEN}Adding CHANGELOG...${NC}"

    cat > CHANGELOG.md << EOF
# Changelog

All notable changes to this skill will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - $(date +%Y-%m-%d) - EXPERIMENTAL

### Added
- Initial implementation of $SKILL_NAME skill
- Basic process documentation
- Validation checklist

### Notes
- This skill is experimental and may change significantly
EOF
fi

# Success message
echo -e "${GREEN}✓ Skill created successfully!${NC}"
echo ""
echo "Structure created:"
echo "  $SKILL_NAME/"
echo "  ├── SKILL.md"

if [[ "$SKILL_TYPE" == "bundled" ]] || [[ "$SKILL_TYPE" == "full" ]]; then
    echo "  ├── scripts/"
    echo "  │   └── example.sh"
    echo "  ├── templates/"
    echo "  │   └── example.tpl"
    echo "  └── reference/"
    echo "      └── README.md"
fi

if [[ "$SKILL_TYPE" == "full" ]]; then
    echo "  └── CHANGELOG.md"
fi

echo ""
echo "Next steps:"
echo "1. Edit SKILL.md to define the skill's behavior"
echo "2. Update the description with specific triggers"
echo "3. Add concrete examples and validation steps"
if [[ "$SKILL_TYPE" != "simple" ]]; then
    echo "4. Add resources to scripts/, templates/, and reference/ directories"
fi

echo ""
echo "Location: $(pwd)"