<h1 align="center">skills</h1>

<p align="center">
  <em>Agent skills I actually use. One folder each. No ceremony.</em>
</p>

<p align="center">
  <img src="https://img.shields.io/github/stars/Sonicnik/skills?style=flat-square&color=111111&label=stars" alt="Stars">
  <img src="https://img.shields.io/badge/skills-1-111111?style=flat-square" alt="1 skill">
  <img src="https://img.shields.io/badge/works%20with-Claude%20Code%20%C2%B7%20Codex-111111?style=flat-square" alt="Works with Claude Code and Codex">
  <img src="https://img.shields.io/badge/license-MIT-111111?style=flat-square" alt="MIT license">
</p>

---

Every skill here is one folder with one `SKILL.md`. No categories, no plugin
packaging, no build step. When a skill borrows ideas from another skill, it
carries its own copy, so it works wherever you drop it.

## Skills

| Skill | What it does |
|-------|--------------|
| [prometheus](skills/prometheus/SKILL.md) | Kicks off a project by finding your unknowns before any code is written, then plans, builds with notes, and ends with an HTML report of every change. |

## prometheus

Prometheus is Greek for *forethought*. Most long agent tasks that come back
wrong were decided before the first line of code: an assumption nobody said out
loud. Prometheus digs those up while they are still cheap to change.

1. **Blind spot pass:** asks what you know, reads the code, then lists the questions you should be asking.
2. **Brainstorm:** 3 to 5 directions, cheapest to most ambitious. A throwaway prototype for anything visual.
3. **Interview:** multiple-choice rounds, recommendation first, until no decision is left open.
4. **Plan:** data model, interfaces and user-facing behavior first, because that's what you'll want to change.
5. **Implement:** logs every deviation and every change to `implementation-notes.md` as it goes.
6. **Report:** `implementation-report.html`, with before, after, and why it matters for every change.

Say "kick off", "find my unknowns" or "help me plan this", or just open a new
project. If `implementation-notes.md` already exists, it picks up where it left off.

## Install

**Claude Code:**

```bash
git clone https://github.com/Sonicnik/skills.git
cp -r skills/skills/prometheus ~/.claude/skills/
```

**Codex:**

```bash
cp -r skills/skills/prometheus ~/.agents/skills/
```

Start a new session. That's it.

Want one copy that both tools see? Symlink instead of copying:
[`scripts/link-skills.sh`](scripts/link-skills.sh) links every skill in `skills/` into both folders,
and never overwrites a real folder.

## FAQ

**Does it need other skills installed?**
No. Each skill carries what it needs in its own `references/` folder.

**Why not just ask the agent to plan?**
It will plan for what you told it. Prometheus is for what you didn't.

**Why a Greek name?**
He gave humans fire by thinking ahead. The least we can do is think ahead about the database schema.

## Credits

- prometheus follows [A field guide to Claude Fable: finding your unknowns](https://claude.com/resources/articles/a-field-guide-to-claude-fable-finding-your-unknowns) by Thariq Shihipar.
- Its interview rules are adapted from `grilling` in [mattpocock/skills](https://github.com/mattpocock/skills) (MIT, Copyright (c) 2026 Matt Pocock).
- Its writing rules are adapted from [i-have-adhd](https://github.com/ayghri/i-have-adhd) (MIT, Copyright (c) 2026 Ayoub Ghriss).
- README style borrowed from [ponytail](https://github.com/DietrichGebert/ponytail).

## License

[MIT](LICENSE). Take what helps.
