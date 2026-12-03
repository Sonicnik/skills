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

## 2026-12-03: first skill, prometheus

- **prometheus** (public): project kickoff workflow from the "finding your unknowns" field guide. Phases: blind spot pass, brainstorm, interview, plan, implement with `implementation-notes.md`, HTML before/after report. Named after the Greek titan of forethought.
- **Triggered by its description plus a notes-file check**: no `implementation-notes.md` means start at Phase 1; if it exists, resume. Reason: skills can't run themselves on project open, and the notes file tells a new session where things stand.
- **Skills don't depend on other people's skills.** Rules a skill needs from another skill are adapted, in my own words, into its `references/`, with a credit line there and in the README Credits. Reason: Codex and other users may not have those skills installed. prometheus does this for `grilling` (made multiple choice) and `i-have-adhd`.
- **README styled after ponytail's** (centered title and tagline, flat black badges, skills table, short section per skill, Install, FAQ, Credits). Reason: my choice; it reads well on GitHub. Credited in the README.
