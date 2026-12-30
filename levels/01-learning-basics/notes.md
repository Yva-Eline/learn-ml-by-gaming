# Level 1: How Do Models Learn?

*Audience: complete beginners. No math. No prior coding required.*

## The big idea, in one sentence

**A machine learning model is a player that gets better at a task purely from
experience — the only thing it "studies" is examples of the task.**

That's it. The bot in the game doesn't have tic-tac-toe rules hard-coded as
strategy. It just remembers which moves went well and which went badly, and it
adjusts. That loop — *do, observe outcome, adjust* — is machine learning.

## Game-to-concept dictionary

| In the game | In machine learning |
|---|---|
| The bot's `brain` (memory of past games) | The **model** (stored patterns) |
| Playing a game | **Training** on data |
| "I won from this position" / "I lost" | **Labels** (the correct answers the model learns from) |
| A brand-new game the bot hasn't seen | **Test data** (how we check the model actually learned, not just memorized) |
| Playing randomly sometimes | **Exploration** (deliberately trying new things to learn more) |
| Bot picks its best remembered move | **Exploitation** (using what it already knows) |
| Accuracy / win rate | **Evaluation metric** |

## The R side: classification

The R file does the *same thing* in a different costume:

- **The task:** sort flowers into 3 species from their measurements.
- **The "bot":** k-nearest-neighbours (knn). To classify a flower it hasn't
  seen, it finds the 5 closest flowers *it has studied* and takes a majority
  vote. That's memorization + averaging — the same instinct as the tic-tac-toe bot.
- **Train/test split:** studying 70% of flowers, getting examined on 30%.
  Why split? A model that just memorizes every flower it's ever seen would
  ace a test on the *same* flowers and fail on new ones. The split is how we
  catch that cheat.

## Key questions to ask yourself (the real test of understanding)

1. Why is the train/test split necessary? (Hint: what's the difference between
   memorizing and understanding?)
2. Why does the bot play *some* random moves forever instead of always its
   best remembered move? (If it never explores, can it ever learn a better strategy?)
3. In the R file, what could go wrong if k = 1 and one of your "neighbours"
   was mislabelled?

## Common beginner misconception

> "The model 'thinks' or 'understands'."

No. It pattern-matches from examples. It's closer to a very organized
note-taker than a brain. That's fine — note-takers solve amazing problems —
but it means garbage examples in → garbage model out. ("Garbage in, garbage out.")

## Next level

Level 2: classification, but with *grading* — you'll train a model, watch it
make mistakes, and learn why the mistakes happen.
