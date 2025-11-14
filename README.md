# Claude Skills Repository

Personal collection of Claude Code skills for reuse, iteration, and maturation over time.

## About

This repository contains custom skills for Claude Code that extend its capabilities through specialized workflows and best practices. Skills are version-controlled here and symlinked into `~/.claude/skills/` for use.

## Repository Structure

```
~/Code/claude-skills/              # Git repository (this location)
├── README.md                       # This file
├── .gitignore                      # Git ignore patterns
├── presentation-transformation/    # Skills organized as directories
│   └── SKILL.md                    # Skill definition
└── [future-skills]/                # Additional skills added over time

~/.claude/skills/                   # Claude's skill discovery location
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

1. **Create skill directory:**
   ```bash
   cd ~/Code/claude-skills
   mkdir my-new-skill
   ```

2. **Create SKILL.md with proper frontmatter:**
   ```yaml
   ---
   name: my-new-skill
   description: Brief description of what this skill does and when to use it
   ---

   # My New Skill

   [Skill content here]
   ```

3. **Symlink to Claude:**
   ```bash
   cd ~/.claude/skills
   ln -s ~/Code/claude-skills/my-new-skill my-new-skill
   ```

4. **Commit to git:**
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

## Best Practices

- **Progressive disclosure:** Skills load name/description first, full content only when invoked
- **Reusability:** Write skills that can be adapted for similar tasks
- **Documentation:** Include examples, anti-patterns, and common issues
- **Iteration:** Refine skills based on real usage
- **Version control:** Commit changes as skills mature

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
**Last Updated:** 2025-01-14
**Skills Count:** 1
