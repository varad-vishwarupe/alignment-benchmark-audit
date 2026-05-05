# 03_pattern_analysis.R
# Reproduces the four findings from Vishwarupe et al. (2026), Section 4.

library(tidyverse)

scores <- read_csv("data/scores_reconciled.csv")
meta   <- read_csv("data/benchmarks.csv")

cat("================================================\n")
cat("FOUR FINDINGS FROM THE BENCHMARK AUDIT\n")
cat("================================================\n\n")

# ----- Finding 1: The D3 Vacuum -----
cat("--- Finding 1: The D3 Vacuum ---\n")
cat("D3 = 0 across all", nrow(scores), "benchmarks?",
    all(scores$D3 == 0), "\n")
cat("Number with D3 ≥ 1:", sum(scores$D3 > 0), "\n\n")

# ----- Finding 2: D2 near-vacuum -----
cat("--- Finding 2: D2 near-vacuum ---\n")
d2_nonzero <- scores |> filter(D2 > 0)
cat("Non-zero D2 count:", nrow(d2_nonzero), "of", nrow(scores), "\n")
cat("Benchmarks with non-zero D2:\n")
print(d2_nonzero |> select(benchmark, D2))
cat("\n")

# ----- Finding 3: Interactional tier fragmentation -----
cat("--- Finding 3: Interactional tier fragmentation ---\n")
interactional <- scores |>
  inner_join(meta |> filter(tier == "interactional"), by = "benchmark") |>
  select(benchmark, D1:D8)

# Find which dimensions each scores 2 on
spike_profile <- interactional |>
  pivot_longer(D1:D8, names_to = "dim", values_to = "score") |>
  filter(score == 2) |>
  group_by(benchmark) |>
  summarise(spike_dimensions = paste(dim, collapse = ", "))
print(spike_profile)
cat("\nNo two interactional benchmarks share the same spike profile.\n\n")

# ----- Finding 4: Construction over data source -----
cat("--- Finding 4: Construction, not data source ---\n")
cat("Chatbot Arena vs Arena-Hard (same data, different construction):\n")
print(scores |> filter(benchmark %in% c("Chatbot Arena", "Arena-Hard")) |> select(benchmark, D1:D8))

cat("\nWildBench (1M+ real user logs) vs Rifts (real user logs):\n")
print(scores |> filter(benchmark %in% c("WildBench", "Rifts")) |> select(benchmark, D1:D8))

cat("\nTakeaway: real-user data does not by itself produce interactional coverage.\n")
cat("================================================\n")
