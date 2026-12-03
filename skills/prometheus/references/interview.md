# Interview rules

Adapted from the `grilling` skill in mattpocock/skills
(https://github.com/mattpocock/skills, MIT License, Copyright (c) 2026 Matt Pocock).
Rewritten to use multiple-choice questions.

Interview the user until no decision is left open or silently assumed.

1. Map the decisions as a tree: each decision unlocks the ones that depend on it.
2. Each round, ask only the frontier: questions whose prerequisites are already settled. A question that depends on another open question waits for a later round.
3. Ask what would change the architecture before details.
4. Make every question multiple choice: 2 to 4 options, your recommendation first and marked "(Recommended)", with a one-line trade-off for each. The user can always answer in their own words.
   - If the harness has a multiple-choice question tool (such as AskUserQuestion in Claude Code), use it, up to 4 questions per call.
   - Otherwise write the round as text, and say the user can reply like "1A 2C", or "yes" to accept every recommendation:

     ```
     **Q1. <title>**: <question>
     A) <option> (Recommended): <trade-off>
     B) <option>: <trade-off>
     ```
5. Facts are your job, decisions are the user's. Look up anything the code, docs or web can answer (in a subagent if it is slow) and ask only for decisions. Don't hold the whole round for a lookup: ask the questions that don't depend on it now.
6. After each round, recompute the frontier from the answers and ask the next round.
7. Done when the frontier is empty. Summarize the decisions, confirm with the user, then move on.
