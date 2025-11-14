#!/bin/bash
# Skill Infrastructure Health Check
# Tests all aspects of the skills framework

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo "=== 🏥 Skill Infrastructure Health Check ==="
echo ""

ERRORS=0
WARNINGS=0

# 1. Repository Structure
echo "📁 Repository Structure:"
if [[ -d ~/Code/claude-skills/.git ]]; then
    echo -e "  ${GREEN}✓${NC} Git repository exists"
    cd ~/Code/claude-skills
    BRANCH=$(git branch --show-current)
    echo -e "  ${GREEN}✓${NC} Current branch: $BRANCH"
else
    echo -e "  ${RED}✗${NC} Git repository not found at ~/Code/claude-skills"
    ((ERRORS++))
fi

# 2. Skills Directory
echo ""
echo "📂 Skills Discovery Locations:"
if [[ -d ~/.claude/skills ]]; then
    COUNT=$(ls -1 ~/.claude/skills/ 2>/dev/null | wc -l | tr -d ' ')
    echo -e "  ${GREEN}✓${NC} ~/.claude/skills exists ($COUNT skills)"
else
    echo -e "  ${YELLOW}⚠${NC} ~/.claude/skills not found (creating...)"
    mkdir -p ~/.claude/skills
    ((WARNINGS++))
fi

if [[ -d .claude/skills ]]; then
    COUNT=$(ls -1 .claude/skills/ 2>/dev/null | wc -l | tr -d ' ')
    echo -e "  ${GREEN}✓${NC} .claude/skills exists ($COUNT skills)"
else
    echo -e "  ${GREEN}✓${NC} .claude/skills not present (optional)"
fi

# 3. Symlink Validation
echo ""
echo "🔗 Symlink Status:"
BROKEN_LINKS=0
VALID_LINKS=0
for link in ~/.claude/skills/*; do
    if [[ -L "$link" ]]; then
        if [[ -e "$link" ]]; then
            ((VALID_LINKS++))
        else
            echo -e "  ${RED}✗${NC} Broken symlink: $(basename "$link")"
            ((BROKEN_LINKS++))
            ((ERRORS++))
        fi
    elif [[ -d "$link" ]]; then
        ((VALID_LINKS++))
    fi
done
echo -e "  ${GREEN}✓${NC} Valid links/directories: $VALID_LINKS"
[[ $BROKEN_LINKS -gt 0 ]] && echo -e "  ${RED}✗${NC} Broken links: $BROKEN_LINKS"

# 4. Skill Validation
echo ""
echo "🔍 Skill Validation:"
VALID_SKILLS=0
INVALID_SKILLS=0

# Check all skills in repository
for skill_dir in ~/Code/claude-skills/*/; do
    if [[ -f "$skill_dir/SKILL.md" ]]; then
        SKILL_NAME=$(basename "$skill_dir")

        # Check frontmatter
        if head -20 "$skill_dir/SKILL.md" | grep -q "^name:"; then
            if head -20 "$skill_dir/SKILL.md" | grep -q "^description:"; then
                ((VALID_SKILLS++))

                # Check description length
                DESC_LENGTH=$(grep "^description:" "$skill_dir/SKILL.md" | wc -c | tr -d ' ')
                if [[ $DESC_LENGTH -gt 1024 ]]; then
                    echo -e "  ${YELLOW}⚠${NC} $SKILL_NAME: description exceeds 1024 chars"
                    ((WARNINGS++))
                fi
            else
                echo -e "  ${RED}✗${NC} $SKILL_NAME: missing description"
                ((INVALID_SKILLS++))
                ((ERRORS++))
            fi
        else
            echo -e "  ${RED}✗${NC} $SKILL_NAME: missing name in frontmatter"
            ((INVALID_SKILLS++))
            ((ERRORS++))
        fi
    fi
done

echo -e "  ${GREEN}✓${NC} Valid skills: $VALID_SKILLS"
[[ $INVALID_SKILLS -gt 0 ]] && echo -e "  ${RED}✗${NC} Invalid skills: $INVALID_SKILLS"

# 5. Framework Tools
echo ""
echo "🛠️ Framework Tools:"
if [[ -f ~/Code/claude-skills/skills-toolkit/generate-skill.sh ]]; then
    echo -e "  ${GREEN}✓${NC} generate-skill.sh present"
    if [[ -x ~/Code/claude-skills/skills-toolkit/generate-skill.sh ]]; then
        echo -e "  ${GREEN}✓${NC} generate-skill.sh executable"
    else
        echo -e "  ${YELLOW}⚠${NC} generate-skill.sh not executable"
        ((WARNINGS++))
    fi
else
    echo -e "  ${RED}✗${NC} generate-skill.sh missing"
    ((ERRORS++))
fi

# 6. Progressive Disclosure Test
echo ""
echo "📊 Progressive Disclosure Analysis:"
for skill_dir in ~/Code/claude-skills/*/SKILL.md; do
    if [[ -f "$skill_dir" ]]; then
        SKILL_NAME=$(basename $(dirname "$skill_dir"))

        # Count tokens (rough estimate: 1 token ≈ 4 chars)
        FRONTMATTER_SIZE=$(sed -n '/^---$/,/^---$/p' "$skill_dir" | wc -c | tr -d ' ')
        CONTENT_SIZE=$(sed '1,/^---$/d;1,/^---$/d' "$skill_dir" | wc -c | tr -d ' ')

        FRONTMATTER_TOKENS=$((FRONTMATTER_SIZE / 4))
        CONTENT_TOKENS=$((CONTENT_SIZE / 4))

        if [[ $CONTENT_TOKENS -gt 5000 ]]; then
            echo -e "  ${YELLOW}⚠${NC} $SKILL_NAME: content ~${CONTENT_TOKENS} tokens (>5k)"
            ((WARNINGS++))
        fi
    fi
done
echo -e "  ${GREEN}✓${NC} Most skills within token limits"

# 7. Git Status
echo ""
echo "📝 Git Repository Status:"
if [[ -d ~/Code/claude-skills/.git ]]; then
    cd ~/Code/claude-skills
    MODIFIED=$(git status --porcelain | wc -l | tr -d ' ')
    if [[ $MODIFIED -eq 0 ]]; then
        echo -e "  ${GREEN}✓${NC} Working tree clean"
    else
        echo -e "  ${YELLOW}⚠${NC} $MODIFIED uncommitted changes"
        ((WARNINGS++))
    fi
fi

# 8. Naming Conflicts
echo ""
echo "🔤 Naming Conflicts:"
CONFLICTS=$(ls ~/.claude/skills/ 2>/dev/null | sort | uniq -d | wc -l | tr -d ' ')
if [[ $CONFLICTS -eq 0 ]]; then
    echo -e "  ${GREEN}✓${NC} No naming conflicts detected"
else
    echo -e "  ${RED}✗${NC} $CONFLICTS naming conflicts found"
    ((ERRORS++))
fi

# Final Report
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📈 Health Check Summary:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if [[ $ERRORS -eq 0 ]] && [[ $WARNINGS -eq 0 ]]; then
    echo -e "${GREEN}✅ PERFECT HEALTH${NC}"
    echo "Your skills infrastructure is operating optimally!"
elif [[ $ERRORS -eq 0 ]]; then
    echo -e "${YELLOW}⚠️  GOOD HEALTH${NC}"
    echo "Minor issues detected ($WARNINGS warnings)"
    echo "Run with --fix to attempt automatic fixes"
else
    echo -e "${RED}❌ NEEDS ATTENTION${NC}"
    echo "Critical issues: $ERRORS errors, $WARNINGS warnings"
    echo "Run with --fix to attempt automatic fixes"
fi

# Auto-fix option
if [[ "$1" == "--fix" ]]; then
    echo ""
    echo "🔧 Attempting automatic fixes..."

    # Fix broken symlinks
    for link in ~/.claude/skills/*; do
        if [[ -L "$link" ]] && [[ ! -e "$link" ]]; then
            echo "  Removing broken symlink: $(basename "$link")"
            rm "$link"
        fi
    done

    # Re-establish valid symlinks
    for skill in ~/Code/claude-skills/*/; do
        if [[ -f "$skill/SKILL.md" ]]; then
            name=$(basename "$skill")
            if [[ ! -e ~/.claude/skills/"$name" ]]; then
                echo "  Creating symlink for: $name"
                ln -sf "$skill" ~/.claude/skills/"$name"
            fi
        fi
    done

    # Fix permissions
    if [[ -f ~/Code/claude-skills/skills-toolkit/generate-skill.sh ]]; then
        chmod +x ~/Code/claude-skills/skills-toolkit/generate-skill.sh
        echo "  Fixed executable permissions"
    fi

    echo -e "${GREEN}✓${NC} Automatic fixes completed"
fi

exit $ERRORS