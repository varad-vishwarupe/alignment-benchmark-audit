# Disclosure Tiers for the Benchmark Audit

This audit applies the three-tier disclosure framework from our companion position paper to itself. This document specifies what is in each tier and why.

## T1 — Public (this repository)

Released artefacts:

- **`data/scores_reconciled.csv`** — final reconciled score for each of the 16 × 8 = 128 cells
- **`data/rubric.yaml`** — eight-dimension rubric with anchored definitions
- **`data/benchmarks.csv`** — metadata for each audited benchmark (tier, year, venue, source data type)
- **`data/kappa_per_dimension.csv`** — per-dimension Cohen's κ values
- **`data/disagreement_log.csv`** — every reconciled disagreement with resolution rationale
- **`R/`** — full analysis code (κ computation, heatmap, four-findings analysis)
- **`outputs/heatmap.png`** — Figure 2 of the paper, reproducible from this repo

Why T1: these artefacts cannot harm anyone. The rubric and protocol are public; the reconciled scores are the headline of a peer-reviewed claim; the κ values support the validity of that claim. There is no reason to gate any of this.

## T2 — Controlled (released at paper acceptance)

Held back until paper acceptance, available to qualified researchers under a standard data-use agreement:

- **Per-coder raw ledger** — all 16 × 8 × 2 = 256 individual scores from coders A and B before reconciliation. This is what `R/01_compute_kappa.R` operates on to reproduce κ = 0.87.
- **Calibration-round transcripts** — the discussion log from the calibration call where three sources of disagreement were identified and anchors were tightened (D3 confidence-without-assumption boundary; D2 plan-vs-confirm boundary; D1 incidental-vs-measured-clarification boundary).
- **Senior adjudication notes** — for the two high-stakes disagreements (Common Ground D1 and WildBench D4) that required senior adjudication beyond standard reconciliation.

Why T2 rather than T1: per-coder ledgers in active research can leak information about coder identity through coding patterns. Calibration transcripts contain personal commentary not appropriate for unrestricted release. Senior adjudication notes name specific reasoning that benefits from being readable in context rather than out of context.

Why T2 rather than holding T2 indefinitely: the validity of the κ = 0.87 headline is improved, not weakened, by qualified-researcher access to the underlying ledger. The audit's epistemic strength is its dual-coded transparency, not coder anonymity.

## T3 — Restricted (none)

The audit contains no T3-restricted material. All claims are reviewable under T1 + T2.

## How to request T2 access

Contact the corresponding author. T2 access pre-acceptance is granted to:

- Researchers replicating or extending the audit methodology
- Authors of meta-analyses on inter-rater reliability practices in AI evaluation work
- Reviewers of the paper at any stage of peer review

Access is granted under a standard data-use agreement (no redistribution, citation required, no use that identifies individual coders).
