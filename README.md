# Personal Agent Skills

A collection of small, reusable skills for my personal AI agents, including
Claude Code and OpenAI Codex. Skills capture workflows and domain knowledge I
want to reuse across projects. They should be focused, composable, and easy to
adapt.

## Repository layout

Each skill lives in its own directory under `skills/` and has a `SKILL.md` file:

```text
skills/
  skill-name/
    SKILL.md
```

Use a lowercase, hyphen-separated directory name. Start each `SKILL.md` with
YAML frontmatter containing a matching `name` and a concise `description` of
what the skill does and when an agent should use it:

```markdown
---
name: skill-name
description: Briefly describe what this skill does and when to use it.
---

# Skill Name

Instructions for the agent go here.
```

Keep instructions actionable and specific. Include supporting files in the
skill's directory when they are needed, and link to them from `SKILL.md`.

## Install a skill

Install selected skills into a project for Claude Code:

```sh
npx skills@latest add Sonicnik/skills --skill skill-name -a claude-code
```

Or for Codex:

```sh
npx skills@latest add Sonicnik/skills --skill skill-name -a codex
```

Omit `--skill skill-name` to choose from the skills available in the repository.
Add `-g` to install for your user account instead of the current project.
