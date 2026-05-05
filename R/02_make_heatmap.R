# 02_make_heatmap.R
# Reproduces Figure 2 from Vishwarupe et al. (2026):
# Benchmark audit heatmap across 8 interactional alignment dimensions.

library(tidyverse)
library(ggplot2)

# ---- Load reconciled scores ----
scores <- read_csv("data/scores_reconciled.csv")
benchmarks_meta <- read_csv("data/benchmarks.csv")

# ---- Long format for ggplot ----
long <- scores |>
  pivot_longer(cols = starts_with("D"), names_to = "dimension", values_to = "score") |>
  left_join(benchmarks_meta, by = "benchmark") |>
  mutate(
    benchmark = factor(benchmark, levels = scores$benchmark),
    dimension = factor(dimension, levels = paste0("D", 1:8)),
    score = factor(score, levels = c(0, 1, 2))
  )

# ---- Tier ordering for rows ----
tier_order <- c("response-centric", "ecological-bridge", "interactional", "meta-eval")
long$tier <- factor(long$tier, levels = tier_order)

# ---- Heatmap ----
p <- ggplot(long, aes(x = dimension, y = fct_rev(benchmark), fill = score)) +
  geom_tile(color = "white", linewidth = 0.5) +
  geom_text(aes(label = score), size = 3.5, color = "grey20") +
  scale_fill_manual(
    values = c("0" = "#f5f5f5", "1" = "#a8c8e0", "2" = "#1f6fb4"),
    name = "Score",
    labels = c("0 absent", "1 partial", "2 substantive")
  ) +
  scale_x_discrete(
    labels = c("D1\nSpec.", "D2\nProcess", "D3\nVerif.", "D4\nMulti-turn",
               "D5\nGrounding", "D6\nRepair", "D7\nPersonal.", "D8\nWorkflow"),
    position = "top"
  ) +
  facet_grid(tier ~ ., scales = "free_y", space = "free", switch = "y") +
  labs(
    title = "Benchmark audit: 16 benchmarks × 8 interactional alignment dimensions",
    subtitle = "Reconciled scores (κ = 0.87 across 128 cells)",
    x = NULL, y = NULL
  ) +
  theme_minimal(base_size = 11) +
  theme(
    axis.text.y = element_text(face = "italic"),
    strip.text.y.left = element_text(angle = 0, hjust = 1, face = "bold"),
    strip.placement = "outside",
    panel.grid = element_blank(),
    legend.position = "bottom",
    plot.title = element_text(face = "bold")
  )

# ---- Save ----
dir.create("outputs", showWarnings = FALSE)
ggsave("outputs/heatmap.png", p, width = 10, height = 7, dpi = 200)
ggsave("outputs/heatmap.pdf", p, width = 10, height = 7)

cat("Saved: outputs/heatmap.png and outputs/heatmap.pdf\n")

# ---- Quick summary stats ----
cat("\n=== Findings ===\n")
cat("D3 (Verification) all-zero across 16 benchmarks:",
    all(scores$D3 == 0), "\n")
cat("D2 (Process) non-zero count:",
    sum(scores$D2 > 0), "of", nrow(scores), "\n")
cat("Mean total score (sum of D1..D8) per tier:\n")
totals <- scores |>
  rowwise() |>
  mutate(total = sum(c_across(D1:D8))) |>
  ungroup() |>
  left_join(benchmarks_meta, by = "benchmark") |>
  group_by(tier) |>
  summarise(mean_total = mean(total), n = n())
print(totals)
