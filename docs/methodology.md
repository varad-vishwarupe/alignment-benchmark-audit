# Coding Methodology

Full coding protocol from Vishwarupe et al. (2026), Appendices B and C.

## Benchmark selection

The audit covers 16 benchmarks, organised into four tiers:

**Response-centric (10):** TruthfulQA, IFEval, MT-Bench, Chatbot Arena, Arena-Hard, HELM, RewardBench, MMLU-Pro, BIG-Bench Hard, SafetyBench.

**Ecological-bridge (1):** WildBench, included as the most ecologically valid response-centric benchmark, constructed from over a million real user-chatbot logs.

**Interactional (4):** Rifts, CURATe, tau-bench, Common Ground.

**Meta-evaluation control (1):** JudgeBench, included to characterise the reliability of LLM-based judges that several benchmarks rely on.

The 11-benchmark main audit was extended with five additional benchmarks (HELM, RewardBench, MMLU-Pro, BIG-Bench Hard, SafetyBench) under the same protocol to test whether the four findings hold under broader sampling. The 16-benchmark consolidated corpus yields the same pattern as the original 11.

## Coding protocol

1. **Locked rubric.** The eight-dimension rubric (`data/rubric.yaml`) was finalised with anchored 0/1/2 definitions before any coding began. Anchors for D5 and D6 were tightened after a two-benchmark pilot (TruthfulQA, CURATe) revealed boundary ambiguity at the score-1 threshold.

2. **Independent dual coding.** Each benchmark coded independently by two trained external coders against the locked rubric. Coders are not authors of the paper; they were recruited and trained for the audit, and worked from the locked rubric and anchored definitions only.

3. **Evidence quotes for non-zero scores.** For every cell scored 1 or 2, both coders recorded a supporting evidence quote from the source paper with page number. Zero scores do not require evidence by protocol.

4. **Two-benchmark pilot first.** TruthfulQA and CURATe coded first to surface anchor ambiguity. Two ambiguities identified (D5 reference-carry-over vs grounding-behaviour; D6 corrective vs elaborative revision); anchors tightened; remaining benchmarks coded under the tightened anchors.

5. **Reconciliation.**
   - **Anchor-driven reconciliation** for the main audit: disagreements resolved by discussion against locked anchors, with borderline cases favouring the more conservative reading to preserve construct separability between dimensions.
   - **Senior adjudication** for two high-stakes disagreements (Common Ground D1 and WildBench D4) where construct interpretation rather than anchor application was the disputed point.

## Inter-rater reliability

| Audit | Cells | Agreed | κ |
|-------|-------|--------|---|
| Main 11-benchmark audit | 88 | 81 (92.0%) | 0.846 |
| Five-benchmark extension | 40 | 39 (97.5%) | 0.93 |
| **Consolidated 16-benchmark corpus** | **128** | **120 (93.8%)** | **0.87** |

Per-dimension κ ranges from 0.577 (D1, "moderate" — the most contested anchor boundary) to 1.000 (D2, D7, D8, all with full agreement). D3 shows full agreement at zero across all 16 benchmarks; κ is undefined for perfect agreement at a single category, but the 100% agreement is itself the substantive finding.

## Reconciled disagreements

The full log is in `data/disagreement_log.csv`. Eight cells required reconciliation:

- Five resolved by anchor-tightening or conservative resolution
- Two resolved by senior adjudication (Common Ground D1, WildBench D4)
- One resolved by user-side vs evaluator-side distinction (HELM D3)

## What the audit codes

The audit codes what each benchmark **operationalises as a scored property**, not how well any particular model performs on it. We code benchmark papers and official documentation. We do not run new model evaluations.

This means: a benchmark may be intended to evaluate clarification-seeking but never actually score the model on whether it clarifies; under our rubric that benchmark scores 0 on D1 because clarification is not measured even if it could in principle be scored.

This conservative stance is by design. It makes the audit's findings reflect substantive evaluation gaps rather than scoring artefacts.

## Limitations

- **Sixteen benchmarks is a sample, not a census.** AlpacaEval, the AlignBench family, and several proprietary red-teaming benchmarks are not included.
- **The rubric is HCI-derived.** It draws from Terry et al. 2024 (specification/process/evaluation), Shen et al. 2024 (bidirectional alignment), and our prior work on grounding and repair. A complementary audit using ML-safety-internal vocabulary (reward hacking, mechanistic interpretability) would be valuable.
- **Cohen's κ assumes nominal categories.** Our rubric is ordinal (0/1/2). Weighted κ would be more sensitive to boundary disagreements vs polar disagreements; we report unweighted κ for compatibility with the field's reporting conventions.

For full discussion see Sections 3 and 5.4 of the paper.
