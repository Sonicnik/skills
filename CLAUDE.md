# Working in this repo

This is my PUBLIC skills repo (github.com/Sonicnik/skills). Read CONTEXT.md
first: it records decisions already made. Don't revisit them unless I ask.

## Layout
- `skills/<skill-name>/SKILL.md` (+ `scripts/`, `references/` if needed). One flat folder per skill, no categories.
- `scripts/link-skills.sh` symlinks every skill from this repo and from my private folder `~/Personal/Programs/PrivateSkills/` into `~/.claude/skills/` and `~/.agents/skills/`.

## Rules
1. Never create a skill in `~/.claude/skills` or `~/.agents/skills`; they only hold links.
2. If I haven't said whether a new skill is public or private, ask: "Do you want to create this as private or public?"
3. Before creating a skill, check for the same name here, in the private folder, and in `~/.claude/skills` and `~/.agents/skills` (including skills installed from others). If one exists, stop, tell me where, and ask. Never rename, overwrite or merge on your own.
4. After creating a skill, run `scripts/link-skills.sh`.
5. Never commit or push unless I ask. Never delete anything without asking.
6. Before any push, check public skills for API keys, personal file paths, names and private notes.
7. If something differs from what I described, stop and ask. On significant decisions, give me options and let me choose.

## Writing skills
- The description decides when a skill triggers: say what it does and when to use it, in phrases I'd actually say.
- Keep SKILL.md short; long reference material goes in `references/`, exact or repeatable steps in `scripts/`.
- Spend words on my conventions and preferences, not general knowledge.
- Use only the shared SKILL.md format (name + description frontmatter) so it works in Claude Code and Codex.

## Keep up to date
- When we settle a decision, add it to CONTEXT.md with the date and the reason.
- When a public skill is added, renamed or removed, update README.md: the Skills table (one row each), the `skills-N` badge count, its own short section, Install and Credits.
