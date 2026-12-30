# Level 1: The Learning Bot — R companion
# Concept: a model learns from data by finding patterns.
# Your first "model": k-nearest-neighbours (knn), the gentlest classifier.

# ---------------------------------------------------------------
# Part 0: Setup
# ---------------------------------------------------------------
# We use R's built-in iris dataset: 150 flowers, 4 measurements each, 3 species.
str(iris)

# ---------------------------------------------------------------
# Part 1: Worked example (already done — read me)
# ---------------------------------------------------------------
# Split data: 70% "training" (what the model studies), 30% "testing" (the exam)
set.seed(42)
train_idx <- sample(1:nrow(iris), size = 0.7 * nrow(iris))
train <- iris[train_idx, ]
test  <- iris[-train_idx, ]

# knn: to classify a new flower, find its 5 nearest training neighbours
#     and take a majority vote on their species.
# (the class package ships with R — no install needed)
pred <- class::knn(train = train[, 1:4],
                   test  = test[, 1:4],
                   cl    = train$Species,
                   k = 5)

# How good is it? (aim: better than 33% — which is just guessing among 3 species)
mean(pred == test$Species)

# ---------------------------------------------------------------
# Challenge 1 (easy): try k = 1 and k = 15. What happens to accuracy?
# ---------------------------------------------------------------
# pred1  <- class::knn(train[, 1:4], test[, 1:4], train$Species, k = 1)
# print(mean(pred1 == test$Species))
# pred15 <- class::knn(train[, 1:4], test[, 1:4], train$Species, k = 15)
# print(mean(pred15 == test$Species))
#
# What did you notice? Which k is best?
#
# ANSWER (don't peek yet!):
# On iris: k=1 and k=5 both score 0.98; k=15 drops to 0.93.
# Bigger k = more "average" (safer, but blurs fine differences).
#

# ---------------------------------------------------------------
# Challenge 2 (medium): which measurements matter most?
# ---------------------------------------------------------------
# Drop "Petal.Length" and "Petal.Width" (use only sepal columns) and
# re-run knn. How much does accuracy drop?
#
# predSepal <- class::knn(train[, 1:2], test[, 1:2], train$Species, k = 5)
# print(mean(predSepal == test$Species))
#
# What does that tell you about "features"?
#
# ANSWER:
# Accuracy drops from 0.98 to 0.78. Petal measurements carry most of the
# information — a "feature" is just a column, and some columns are worth
# far more than others.
#

# ---------------------------------------------------------------
# Challenge 3 (spicy): make your own train/test split with a
# different set.seed(). Does the accuracy change a little? Why?
# ---------------------------------------------------------------
#
# ANSWER:
#
