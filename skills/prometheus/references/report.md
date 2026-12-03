# Implementation report

Build one self-contained file, `implementation-report.html`, in the project root:
inline CSS, no external assets or scripts, readable in light and dark mode.

Sources: the Changes, Deviations and Decisions sections of
`implementation-notes.md`, checked against the actual diff. The notes can be
stale; the code wins. Every change in the diff gets a card.

Sections, in this order:

1. **What now works**: 1 to 3 lines, plus how to try it (a command or a click path).
2. **Changes**: one card per change, most critical first, grouped by area with at most 5 cards per group. Each card has:
   - A title and the files touched.
   - Before and After side by side: the behavior, plus only the lines of code that matter.
   - Why it's critical: what breaks, or what is missing, without it. One or two sentences.
3. **Deviations from the plan**: what the plan said, what was done, why.
4. **Decisions**: the interview decisions, each with its reason.
5. **Open and risky**: anything unverified or left for later.
6. **Next action**: one thing the reader can do now.

Write it per [adhd-writing.md](adhd-writing.md): plain words, short sentences,
nothing buried. Escape code shown in the HTML. When done, open the file for the
user (a preview pane, or their browser) and give them its path.
