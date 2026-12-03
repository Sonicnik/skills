# skills

My agent skills for Claude Code and Codex. One folder per skill in `skills/`,
each with a `SKILL.md` (name + description frontmatter).

## Skills

- [prometheus](skills/prometheus/SKILL.md): kick off a project by finding your unknowns (blind spot pass, brainstorm, multiple-choice interview), plan, keep implementation notes, and finish with an HTML before/after report of every change.

## Use one

Copy or symlink a skill folder into `~/.claude/skills/` (Claude Code) or
`~/.agents/skills/` (Codex). `scripts/link-skills.sh` symlinks every skill in
`skills/` into both.

## Credits

- prometheus follows "A field guide to Claude Fable: finding your unknowns" by Thariq Shihipar (https://claude.com/resources/articles/a-field-guide-to-claude-fable-finding-your-unknowns).
- prometheus's interview rules are adapted from `grilling` in [mattpocock/skills](https://github.com/mattpocock/skills) (MIT, Copyright (c) 2026 Matt Pocock).
- prometheus's writing rules are adapted from [i-have-adhd](https://github.com/ayghri/i-have-adhd) by Ayoub Ghriss (MIT, Copyright (c) 2026 Ayoub Ghriss).

## License

MIT
