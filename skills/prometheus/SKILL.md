---
name: prometheus
description: Workflow for starting work on a project. Finds the unknowns before any code is written, through a blind spot pass, a brainstorm and a multiple-choice interview, then proposes a plan. Keeps implementation-notes.md during the build and ends with an HTML report of every change (before, after, why it matters). Use it first when a project is opened for the first time, or when the user says "kick off", "new project", "start this feature", "find my unknowns", "blind spot pass", "help me plan this" or "what am I missing". Also use it to resume when implementation-notes.md exists in the project.
---

# Prometheus

Prometheus means forethought. Find what the user doesn't know they don't know
before writing code: a change is cheap in a plan and expensive in code.

Based on "A field guide to Claude Fable: finding your unknowns"
(https://claude.com/resources/articles/a-field-guide-to-claude-fable-finding-your-unknowns).

## Start here

1. Look for `implementation-notes.md` in the project root.
   - Missing: create it from [references/notes-template.md](references/notes-template.md) and start at Phase 1.
   - Present: read it, tell the user which phase it records, and continue from there.
2. Do one phase at a time. Write no production code until the user approves the plan in Phase 4.
3. When a phase ends, update its section and the Status line in `implementation-notes.md` before starting the next.
4. Write every message to the user, and the report, per [references/adhd-writing.md](references/adhd-writing.md). Open each message with where we are, e.g. "Phase 2 of 6: Brainstorm".

## Phase 1: Blind spot pass

Goal: surface the unknown unknowns.

1. Ask one interview round (rules in [references/interview.md](references/interview.md)): the user's role, their experience with this codebase and domain, what they want, and what they already know.
2. Explore on your own: the code, configs, docs, and the web if the domain is unfamiliar. Facts are your job; never ask the user what you can look up.
3. Report, most work-changing first:
   - Questions they should be asking but haven't.
   - What good looks like here: quality bar, prior art, patterns already in the code.
   - Pitfalls and constraints you found.
   - Unknown knowns: taste or conventions they would recognize but haven't said. Turn these into Phase 2 options.
   - How they could prompt you better for this project.

## Phase 2: Brainstorm

Goal: let the user react to options. People recognize what they want faster than they can describe it.

1. Offer 3 to 5 directions, cheapest to most ambitious. For each: what it is, rough cost, what it gives up. Recommend one.
2. For anything visual or interactive, build a throwaway prototype first: a standalone HTML page with fake data, outside the real app. Several contrasting versions beat one polished one.
3. Record the chosen direction and why.

## Phase 3: Interview

Follow [references/interview.md](references/interview.md) until no decision is left open.
Ask first about what would change the architecture: data model, interfaces,
user-facing behavior. Ask whether a reference implementation exists to copy
behavior from (source code beats screenshots). Record each decision with its reason.

## Phase 4: Plan

Propose the plan, with the parts the user is most likely to change first:

1. Data model changes
2. New types and interfaces
3. User-facing behavior
4. Everything else, mechanical refactors last

For each step: files touched, what changes, how it will be checked. Wait for
explicit approval, then write the plan into the notes. Suggest implementing in
a fresh session that starts by reading `implementation-notes.md`; the notes
carry everything the planning found.

## Phase 5: Implement

- Follow the plan. When the code forces a change (edge case, wrong assumption), take the conservative option, log it under **Deviations** (plan said, did instead, why), and keep going. Stop and ask only if that option would lose data, break users, or change the plan's direction.
- Log each meaningful change under **Changes** as you make it: area and files, before, after, why it matters. The report is built from this, so write it while the details are fresh.

## Phase 6: Report

Build `implementation-report.html` per [references/report.md](references/report.md)
and show it to the user. Leave `implementation-notes.md` in place; the user decides when to delete it.
