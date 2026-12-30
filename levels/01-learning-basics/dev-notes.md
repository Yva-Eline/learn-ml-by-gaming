# Level 1: Developer Notes (living document)

*This page tracks the story of Level 1 as we build it. Students can read the
top section; the changelog below is the "how this level evolved" story that
makes it a teaching artifact.*

## For students: what this level teaches

- **Game:** Tic-tac-toe vs. a bot. You're X.
- **Concept:** a model "learns" by changing behavior based on experience.
- **R companion:** `knn` on the iris dataset — classification with a train/test split.

### The bot's decision rules (what it actually does)

1. If it can win right now (complete 3-in-a-row) → do it
2. If you're about to win → block you
3. Otherwise: center → corner → edge (with a tiny random shuffle)

### Known limitations (honest notes, great discussion prompts)

- The bot only looks **one move ahead** (greedy). A double-threat beats it.
- It can still lose to skilled play — that's a *feature*, not a bug: it shows
  the ceiling of rule-based "learning."
- The status message *"The bot will remember this loss..."* is **a joke** —
  the original version stored memory but never used it correctly (a classic
  ML bug: the model stores the wrong thing and never consults it). We left
  the line as an easter egg. Ask your students: is the bot telling the truth?

## Changelog

| Date | Change | Why |
|------|--------|-----|
| 2026-12-29 | v1: bot "learns" from memory of board positions | Original scaffold — intended to show learn-from-experience |
| 2026-12-29 | **v2: found the bug — bot stores keys it never looks up, so it learned nothing; replaced with pattern rules (win/block/position)** | Course author played the game and kept winning; the "learning" was fake. Fixed by Eline (the course author) — this is now part of the lesson: *test your model by playing it.* |
| 2026-12-29 | Teacher Mode now explains the bot's actual reasoning | Original text described the old (broken) memory approach |

## Open questions / future ideas

- Could we make the bot *actually* learn (e.g., Q-learning)? That's Level 7 material.
- Add a "share your score" feature (localStorage) so students' progress persists.
- The R side: could students *build* the bot's rules as an R function too, mirroring the JS?
