# Context: decisions and why

Newest at the bottom. Add a dated entry whenever a decision is settled.

## 2026-12-01: setup

- **Simplified version of mattpocock/skills.** No categories, no plugin packaging, no user- vs model-invoked split; one flat folder per skill. Reason: less structure to maintain for a personal collection.
- **Two locations, one copy of each skill.** Public: this repo's `skills/`. Private: `~/Personal/Programs/PrivateSkills/` (local only, never pushed). Reason: share some skills without leaking the rest, and never keep duplicate copies.
- **Claude Code and Codex only hold symlinks** (`~/.claude/skills/`, `~/.agents/skills/`), made by `scripts/link-skills.sh`. Reason: editing a skill anywhere edits the one real file, and both tools see it at once.
- **The link script never overwrites a real folder** or a link that points somewhere other than the two skill locations; it skips and warns. If a name exists in both public and private, the public one is linked and the private one is skipped with a warning. Reason: installed skills from others live in those folders too, and must not be clobbered.
- **GitHub repo is the existing public `Sonicnik/skills`**, cloned history kept, local folder named `my-skills`. Reason: it already existed and is meant for public skills, so no separate private repo.
- **MIT license.** Reason: public skills, free for others to reuse.
- **Never commit or push unless asked; nothing is deleted without asking.** Reason: GitHub should only change when I decide.
- **Shared SKILL.md format only** (name + description frontmatter). Reason: skills must work in both Claude Code and Codex.
