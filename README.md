# Claude Skills Repository

Personal collection of Claude Code skills with enhanced framework supporting bundled resources, maturity tracking, and progressive disclosure.

## About

This repository contains custom skills for Claude Code that extend its capabilities through specialized workflows and best practices. Skills are version-controlled here and symlinked into `~/.claude/skills/` for use.

## 🚀 Enhanced Framework Features (v2.0)

### New Capabilities
- **Bundled Resources**: Skills can include scripts, templates, and reference materials
- **Maturity Tracking**: Skills marked as experimental/stable/mature with CHANGELOG
- **Progressive Disclosure**: Automatic token optimization (metadata → instructions → resources)
- **Enhanced Discovery**: Structured descriptions with WHAT/WHEN/WHY for better matching
- **Template Generator**: Quick scaffolding of new skills with proper structure

### Backward Compatible
All existing single-file skills continue to work without changes.

## Repository Structure

```
~/Code/claude-skills/              # Git repository
├── README.md                       # This file
├── .gitignore                      # Git ignore patterns
├── skills-toolkit/                 # Framework tools
│   └── generate-skill.sh           # Skill template generator
├── presentation-transformation/    # Simple skill (single file)
│   └── SKILL.md                    # Skill definition
├── example-bundled-skill/          # Bundled skill (new format)
│   ├── SKILL.md                    # Main skill file
│   ├── CHANGELOG.md                # Version history & maturity
│   ├── scripts/                    # Executable scripts
│   ├── templates/                  # File templates
│   └── reference/                  # Additional docs
└── [your-skills]/                  # Your custom skills

~/.claude/skills/                   # Claude's discovery location
├── presentation-transformation ->  # Symlink to repo
└── [other-skills] ->               # Additional symlinks
```

## Skills

### presentation-transformation

Transform presentations from basic to professional quality using parallel multi-agent execution, research-driven design, and McKinsey/BCG/Deloitte best practices.

**Use when:** Transforming PowerPoint presentations, creating executive-ready decks, or applying corporate design standards.

**Key features:**
- Parallel agent execution (3x faster)
- Research-backed content and case studies
- Professional typography and spacing
- McKinsey/BCG design principles
- Modular architecture
- Comprehensive iteration workflow

## Adding New Skills

### Quick Start with Generator

```bash
# Simple skill (single file)
./skills-toolkit/generate-skill.sh my-skill simple

# Bundled skill (with resource directories)
./skills-toolkit/generate-skill.sh my-skill bundled

# Full skill (with CHANGELOG and all features)
./skills-toolkit/generate-skill.sh my-skill full
```

### Manual Creation

1. **Create skill directory:**
   ```bash
   cd ~/Code/claude-skills
   mkdir my-new-skill
   ```

2. **Create SKILL.md with enhanced frontmatter:**
   ```yaml
   ---
   name: my-new-skill
   description: WHAT it does and WHEN to use it. Include specific triggers and keywords. Max 1024 chars.
   maturity: experimental  # experimental|stable|mature
   version: 1.0.0          # Semantic versioning
   ---

   # My New Skill

   [Skill content here]
   ```

3. **Optional: Add bundled resources:**
   ```bash
   mkdir -p my-new-skill/{scripts,templates,reference}
   # Add scripts, templates, and documentation
   ```

4. **Symlink to Claude:**
   ```bash
   cd ~/.claude/skills
   ln -s ~/Code/claude-skills/my-new-skill my-new-skill
   ```

5. **Commit to git:**
   ```bash
   cd ~/Code/claude-skills
   git add my-new-skill/
   git commit -m "Add my-new-skill"
   ```

## Skill Naming Conventions

- Use lowercase letters, numbers, and hyphens only
- Maximum 64 characters
- Use gerund form (verb + -ing) when appropriate
- Examples: `presentation-transformation`, `debugging-workflow`, `data-analysis`

## Enhanced Metadata

### Writing Effective Descriptions

Descriptions are critical for automatic skill discovery. Include:
- **WHAT**: Capabilities and features
- **WHEN**: Specific triggers and use cases
- **Keywords**: Terms users will likely use

**Good Example:**
```yaml
description: Use when creating REST API clients, SDK wrappers, or HTTP service integrations. Generates type-safe client code with retry logic, error handling, rate limiting. Triggered by requests to integrate external APIs.
```

**Bad Example:**
```yaml
description: Makes API clients
```

### Maturity Levels

Mark skill stability in frontmatter:
- `experimental`: May change significantly, use with caution
- `stable`: API settled, safe for production use
- `mature`: Battle-tested, unlikely to change

### Bundled Resources

Skills can include subdirectories:
- `scripts/`: Executable helper scripts
- `templates/`: File templates and boilerplate
- `reference/`: Additional documentation

Resources load only when needed, keeping token usage efficient.

## Best Practices

- **Progressive disclosure:** Skills load name/description first, full content only when invoked
- **Reusability:** Write skills that can be adapted for similar tasks
- **Documentation:** Include examples, anti-patterns, and common issues
- **Iteration:** Refine skills based on real usage
- **Version control:** Commit changes as skills mature
- **Maturity tracking:** Use CHANGELOG.md to document evolution
- **Resource bundling:** Keep complex logic in scripts, not inline

## Workflow

1. **Use skill** via Claude Code
2. **Identify improvements** during usage
3. **Edit in repo:** `~/Code/claude-skills/skill-name/SKILL.md`
4. **Test changes** (skill reloads automatically)
5. **Commit improvements:** `git add . && git commit -m "Improve skill"`
6. **Skill matures** over time with real-world usage

## Resources

- [Claude Code Skills Documentation](https://code.claude.com/docs/en/skills)
- [Official Skills Repository](https://github.com/anthropics/skills)
- [Skill Authoring Best Practices](https://docs.claude.com/en/docs/agents-and-tools/agent-skills/best-practices)

## License

Personal use. Skills may incorporate best practices and patterns from various sources.

---

**Repository Created:** 2025-01-14
**Last Updated:** 2024-11-14
**Framework Version:** 2.0.0
**Skills Count:** 2 (1 simple, 1 bundled example)
