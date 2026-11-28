# Exploratory testing and defect status

**SUT:** nopCommerce 4.90.8, local seeded installation on `http://localhost:8081/`.
**Scope:** Two real recorded exploratory runs in Chromium and Firefox; not a complete claim about all nopCommerce functionality.

## Completed executions

| Evidence run | Date | Browsers | Outcomes | Detailed index |
|---|---|---|---|---|
| Phase 1, EX-01 through EX-10 | 2026-11-03 | Chromium, Firefox | 18 PASS + 2 OBSERVED | [Evidence index](evidence-index.md) |
| Phase 2 final, EX-11 through EX-20 | 2026-11-05 | Chromium, Firefox | 18 PASS + 2 OBSERVED | [Evidence index](evidence-index.md) |

## What was actually explored

| Area | Scenario IDs | Recorded observed behavior | Evidence |
|---|---|---|---|
| Quantity boundaries | EX-01..EX-06 | Negative/zero/below-minimum/over-maximum values rejected as expected; quantity 2 accepted | [Phase 1](exploration-20261103-192630.md) |
| Search | EX-07..EX-09, EX-20 | Existing and missing products behaved as asserted; spaces and special symbols were observed without a confirmed defect | [Phase 1](exploration-20261103-192630.md), [Phase 2](exploration-phase2-20261105-162926.md) |
| Cart changes and totals | EX-10, EX-19 | Remove-to-empty and quantity/total change checks passed | [Phase 1](exploration-20261103-192630.md), [Phase 2](exploration-phase2-20261105-162926.md) |
| Registration | EX-11..EX-13 | Invalid email, mismatched passwords, missing fields were rejected as asserted | [Phase 2](exploration-phase2-20261105-162926.md) |
| Login | EX-14..EX-15 | Nonexistent account and blank credentials were rejected as asserted | [Phase 2](exploration-phase2-20261105-162926.md) |
| Categories | EX-16 | Computer and Notebooks pages loaded, products were present | [Phase 2](exploration-phase2-20261105-162926.md) |
| Price sorting | EX-17..EX-18 | Both directions passed after correcting automation synchronization | [Diagnostics](diagnostics/2026-11-05T15-07-37-514Z/summary.json) |
| Cross-browser comparison | EX-01..EX-20 | Recorded in Chromium and Firefox, results linked for each browser | [Evidence index](evidence-index.md) |

## Earlier unsuccessful automation and verification

On 2026-11-05 two earlier Phase 2 automation attempts had 4 REVIEW verdicts each for EX-17 and EX-18 (both browsers).
These outcomes were investigated rather than filed as nopCommerce bugs. Four independent sorting diagnostics showed correct ascending/descending prices, and a corrected synchronization step passed the final rerun. The earlier files have been preserved without relabeling.

## Confirmed defects

**0 confirmed reproducible nopCommerce product defects.** The assignment's target of five reports was not reached; creating fictitious bug reports would be invalid. Two observation-only scenarios per final run are not automatic PASS results or proven product defects.
See [defect summary](../docs/defect-reports/defect-summary.md) and [bug template](BUG-TEMPLATE.md).

## Manual-testing limits

- Fifteen historical manual cases have recorded PASS outcomes but their original execution dates were not documented.
- Four additional negative manual scenarios have a recorded 2026-11-03 execution date but no screenshots.
- For an independently dated new manual session, use [manual re-execution log](../docs/manual-retest/README.md); do not backdate old tests.

## Targeted follow-up (after 2026-11-10 manual retest)

Fifteen manual cases were newly recorded PASS on 2026-11-10, but they are regression checks, not five new defect findings. A focused list of additional functional hypotheses, reproducibility criteria and evidence rules is in [targeted-exploration-plan.md](targeted-exploration-plan.md). The status remains **0 confirmed nopCommerce product defects** until a candidate is reproduced and documented.
