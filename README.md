# alignment-benchmark-audit

> **Structured audit of 16 leading LLM alignment benchmarks against an eight-dimension rubric for deployment-relevant interactional alignment.** Cohen's κ = 0.87 across 128 dual-coded cells.

This is the data-and-code companion to *Vishwarupe et al. (2026), "Position: Deployment-Relevant Alignment Cannot Be Inferred from Model-Level Audits"* (preprint).

---

## What the audit found

Four findings emerged from the 16-benchmark audit (full discussion in the paper, §4):

1. **The D3 vacuum.** *Verification support* — whether a benchmark evaluates if the system helps the user verify, critique, or understand the output — receives a non-zero score in **zero out of sixteen** benchmarks audited.

2. **D2 near-vacuum.** *Process steerability* — whether the user can influence, inspect, or redirect the process by which the model reaches an outcome — receives a non-zero score in **one out of sixteen** (tau-bench, score = 1).

3. **The interactional tier is fragmented.** The four benchmarks plausibly intended as interactional (Rifts, CURATe, tau-bench, Common Ground) score 2 on **non-overlapping** dimension subsets. There is no unified evaluation target for interactional alignment in the current benchmark ecosystem.

4. **Construction, not data source, determines coverage.** Chatbot Arena and Arena-Hard share data; their audit profiles diverge. WildBench draws from over a million real user logs; it scores zero on five of eight dimensions. *The structure of evaluation, not the structure of the source data, determines what a benchmark measures.*

![Heatmap of the 16-benchmark audit](outputs/heatmap.png)

---

## What's in this repo

```
alignment-benchmark-audit/
├── data/
│   ├── benchmarks.csv            # 16 benchmarks with metadata (tier, year, venue)
│   ├── rubric.yaml               # 8-dimension rubric with locked anchors
│   ├── scores_reconciled.csv     # final scores after dual-coding + reconciliation (T1)
│   ├── kappa_per_dimension.csv   # per-dimension Cohen's κ values (T1)
│   └── disagreement_log.csv      # reconciled disagreements with rationale (T1)
├── R/
│   ├── 01_compute_kappa.R        # κ computation (operates on per-coder ledger)
│   ├── 02_make_heatmap.R         # reproduces Figure 2 from the paper
│   └── 03_pattern_analysis.R     # reproduces the four findings (Section 4)
├── notebooks/
│   └── audit_walkthrough.qmd     # Quarto rendering of the full analysis
├── outputs/
│   └── heatmap.png               # rendered Figure 2
├── docs/
│   ├── disclosure_tiers.md       # what's in T1 (this repo) vs T2 vs T3
│   └── methodology.md            # full coding protocol, calibration, IRR
└── README.md
```

---

## Disclosure tiers

This repository deliberately walks the talk of [the framework proposed in our companion position paper](https://example.com/reproducibility-tiers-paper) on tiered disclosure for frontier-AI claims. The audit's artefacts are split across three tiers:

| Tier | What it contains | Where it lives |
|------|------------------|----------------|
| **T1 (public)** | Reconciled scores; rubric with anchors; per-dimension κ values; reconciled disagreement log with rationale; coding protocol; methodological appendix | This repo |
| **T2 (controlled)** | Per-coder raw ledger (16 × 8 × 2 = 256 cells); calibration-round transcripts; senior-adjudication notes for the two high-stakes disagreements (Common Ground D1, WildBench D4) | Released under qualified-researcher access at paper acceptance |
| **T3 (restricted)** | None — the audit is fully reviewable under T1 + T2 | n/a |

If you are a researcher who would benefit from the per-coder ledger before paper acceptance (e.g., for a meta-analysis of inter-rater reliability practices in AI evaluation work), please contact the authors.

---

## Reproducing the published numbers

The headline results in the paper that you can verify directly from this repository:

```bash
# clone
git clone https://github.com/varad-vishwarupe/alignment-benchmark-audit
cd alignment-benchmark-audit

# render the heatmap (Figure 2)
Rscript R/02_make_heatmap.R

# run the four findings analysis (Section 4)
Rscript R/03_pattern_analysis.R
```

Expected output of `03_pattern_analysis.R`:

```
--- Finding 1: The D3 Vacuum ---
D3 = 0 across all 16 benchmarks? TRUE
Number with D3 ≥ 1: 0

--- Finding 2: D2 near-vacuum ---
Non-zero D2 count: 1 of 16
```

For the κ = 0.87 headline, the per-coder ledger is required. `R/01_compute_kappa.R` contains the function that produces this value when supplied with the T2 ledger.

Required R packages: `tidyverse`, `irr`, `ggplot2`, `yaml`. Tested on R 4.4.

---

## What this audit does not claim

Three honest scope notes:

1. **The rubric is not neutral.** It derives from a particular literature (Terry et al. 2024 on the specification/process/evaluation triad; Shen et al. 2024 on bidirectional alignment; our own work on grounding-and-repair conditions). A rubric derived from ML-safety-internal vocabulary (reward hacking, mechanistic interpretability, scalable oversight) would produce a complementary audit. We map our dimensions to ML safety analogues in Appendix H of the paper.

2. **Sixteen benchmarks is a sample, not a census.** Major families absent from the corpus include AlpacaEval, the AlignBench family, and the Anthropic-internal red-teaming suites. The dual-coded extension (HELM, RewardBench, MMLU-Pro, BIG-Bench Hard, SafetyBench) was selected to test whether the four findings are robust to a broader sample; the consolidated 16-benchmark corpus yields the same pattern as the original 11.

3. **The audit codes what each benchmark *operationalises as a scored property*, not how well any model performs on it.** We code benchmark papers and official documentation; we do not run new model evaluations.

---

## Citation

If you use the rubric, the ledger, or the audit findings in your own work, please cite:

```bibtex
@article{vishwarupe2026deployment,
  title  = {Position: Deployment-Relevant Alignment Cannot Be Inferred from Model-Level Audits},
  author = {Vishwarupe, Varad and Flechais, Ivan and Jirotka, Marina and Shadbolt, Nigel},
  journal = {arXiv preprint},
  year   = {2026}
}
```

---

## License

- Code: MIT (see `LICENSE`)
- Data and rubric: CC BY 4.0
- Coding protocol and methodological appendix: CC BY 4.0

---

## Status

This is a **preview release** alongside the preprint. The T2 release (per-coder ledger, calibration transcripts) follows acceptance.

For questions, suggestions, or replication-support requests: open an issue or reach out via the contact link on [varadvishwarupe.com](https://www.varadvishwarupe.com).

*Shree Swami Samarth.*
