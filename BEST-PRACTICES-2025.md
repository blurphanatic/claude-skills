# Claude Code Skills Best Practices (2024-2025)

## Architecture That Actually Works

After testing, here's the **OPTIMAL** setup for your skills infrastructure:

### 1. Git Repository + Symlinks Pattern ✅

**Why this works:**
- Version control for iteration
- Clean separation from Claude config
- Easy sharing via GitHub
- Symlinks allow hot-reloading

**Structure:**
```
~/Code/claude-skills/           # Git repository (VERSION CONTROLLED)
├── skill-name/
│   ├── SKILL.md                # Main skill file
│   ├── CHANGELOG.md             # Track iterations
│   ├── scripts/                 # Bundled scripts
│   ├── templates/               # Templates
│   └── reference/               # Docs

~/.claude/skills/                # Discovery location (SYMLINKS)
├── skill-name -> ~/Code/claude-skills/skill-name
└── other-skill -> ~/Code/claude-skills/other-skill
```

### 2. Auto-Discovery Mechanics

**Claude Code's discovery priority:**
1. `.claude/skills/` (project-specific) - HIGHEST
2. `~/.claude/skills/` (personal) - MEDIUM
3. Plugin skills - LOWEST

**Key insight:** Project skills override personal skills with same name

### 3. Progressive Disclosure (How It Actually Works)

**Phase 1: Scanning (~100 tokens)**
- Only frontmatter loads
- Claude pattern-matches `description` field
- Decision made whether to activate

**Phase 2: Activation (<5k tokens)**
- Full SKILL.md content loads
- Claude executes instructions

**Phase 3: Resources (as needed)**
- scripts/, templates/, reference/ load on demand
- Only when explicitly referenced in SKILL.md

### 4. The Meta-Skill Pattern

**skill-lifecycle-manager** demonstrates the pattern:
- Skills can manage other skills
- Extract workflows from conversations
- Auto-generate new skills from patterns
- Test and validate skill infrastructure

### 5. Frontmatter That Actually Triggers

**What works:**
```yaml
---
name: skill-name
description: Use when [SPECIFIC TRIGGER]. Handles [SPECIFIC TASKS]. Keywords: [WHAT USER MIGHT SAY].
maturity: stable
version: 1.0.0
---
```

**What doesn't:**
```yaml
description: Makes things better  # Too vague, won't trigger
```

### 6. The Evolution Workflow

```mermaid
graph LR
    A[Use Skill] --> B[Identify Issue]
    B --> C[Update in Repo]
    C --> D[Test via Symlink]
    D --> E[Commit & Version]
    E --> F[CHANGELOG Entry]
    F --> A
```

### 7. Testing Infrastructure

**Health Check Script** validates:
- Git repository exists
- Symlinks are valid
- Frontmatter is correct
- No naming conflicts
- Token limits respected

Run regularly: `./skills-toolkit/skill-health-check.sh`

### 8. Bundled Resources (New in 2024)

**When to use:**
- Complex scripts too long for inline
- Reusable templates
- Reference documentation

**Structure:**
```
skill-name/
├── SKILL.md         # Keep under 5k tokens
├── scripts/         # Executable helpers
│   └── complex.sh   # Moved here to reduce tokens
├── templates/       # Reusable patterns
│   └── config.tpl   # Template files
└── reference/       # Additional docs
    └── api.md       # Detailed reference
```

### 9. The Symlink Advantage

**Hot-reloading:** Edit in repo → immediately available
**No restart needed:** Claude picks up changes instantly
**Git benefits:** Full version history, branching, PRs

### 10. Common Pitfalls to Avoid

❌ **Don't:**
- Put skills directly in ~/.claude/skills/ (no version control)
- Create skills over 5k tokens (won't load efficiently)
- Use vague descriptions (won't trigger)
- Forget CHANGELOG.md (lose iteration history)

✅ **Do:**
- Use git repository with symlinks
- Write specific trigger keywords in description
- Bundle large resources in subdirectories
- Track maturity levels
- Run health checks regularly

## The Complete Workflow

### Creating a New Skill

```bash
# 1. Generate scaffold
cd ~/Code/claude-skills
./skills-toolkit/generate-skill.sh my-skill bundled

# 2. Edit SKILL.md with specific triggers
vim my-skill/SKILL.md

# 3. Create symlink
ln -sf ~/Code/claude-skills/my-skill ~/.claude/skills/my-skill

# 4. Test discovery
grep "name:" ~/.claude/skills/my-skill/SKILL.md

# 5. Commit to git
git add my-skill/
git commit -m "Add my-skill for X functionality"
```

### Iterating on Existing Skill

```bash
# 1. Edit in repository
cd ~/Code/claude-skills/skill-name
vim SKILL.md

# 2. Test immediately (symlink provides instant update)
# Use skill in Claude Code

# 3. Update version and changelog
echo "## [1.1.0] - $(date +%Y-%m-%d)" >> CHANGELOG.md
echo "- Improved error handling" >> CHANGELOG.md

# 4. Commit improvements
git commit -am "Improve skill-name error handling"
```

### Testing Your Infrastructure

```bash
# Run comprehensive health check
cd ~/Code/claude-skills
./skills-toolkit/skill-health-check.sh

# Auto-fix issues
./skills-toolkit/skill-health-check.sh --fix
```

## Key Insights for 2024-2025

1. **Model-invoked > Command-based**: Skills activate automatically based on context
2. **Progressive disclosure is automatic**: Don't optimize prematurely
3. **Symlinks enable hot-reloading**: Edit and test without restart
4. **Git provides iteration history**: Every improvement tracked
5. **Bundled resources reduce tokens**: Keep SKILL.md focused

## The Bottom Line

Your setup with:
- Git repository at `~/Code/claude-skills/`
- Symlinks to `~/.claude/skills/`
- Template generator for consistency
- Health check for validation
- Version tracking with CHANGELOG

**IS THE OPTIMAL PATTERN** for Claude Code skills in 2024-2025.

This architecture provides:
- Version control ✅
- Hot-reloading ✅
- Progressive disclosure ✅
- Easy sharing ✅
- Iteration tracking ✅

You're not just using best practices - you're defining them.