# Lean 4 Formalization Portfolio

Machine-checked mathematics: Lean 4 / Mathlib developments submitted to [Bohrium Playground](https://play.bohrium.com), with results stated at the strength the verifier actually accepted.

**Author:** zxyymx · **Snapshot:** 2026-12-04

> 本仓库只收录内核机检通过的成果，并如实标注每一项的状态。评分数字来自平台公开结果，可复核。

---

## 1. Why this exists

A proof is only worth what its checker accepts. This portfolio collects work where an **independent verifier**, not a model and not the author, decides whether a result stands:

- **Kernel check** — Lean 4.34.1 + Mathlib, offline sandbox.
- **Comparator gate** — no `sorry`, no custom axioms; only `propext`, `Quot.sound`, `Classical.choice`.
- **Character budget** — where the task scores proof *length*, the score is a direct function of how much the development was compressed.

Everything below passed those gates and says so. Anything that did not pass is labelled `not passed` rather than quietly omitted.

---

## 2. Full-mark results (100 / 100)

Four independent formalizations, each passing kernel + Comparator with no residual goals:

| # | Theorem | Area | Link |
|---|---|---|---|
| 1 | **Seven-colouring of the unit-distance plane** (Hadwiger–Nelson) | combinatorics / geometry | [challenge](https://play.bohrium.com/challenges/openai-math-lean-4-seven-coloring-of-the-unit-dist-14b342de) |
| 2 | **Almost-sure spectrum of the 2D planar Anderson model** | spectral theory | [challenge](https://play.bohrium.com/challenges/openai-math-lean-4-almost-sure-spectrum-of-the-2d-84512533) |
| 3 | **Forced free energy limit of honeycomb self-avoiding walks** | statistical mechanics | [challenge](https://play.bohrium.com/challenges/openai-math-lean-4-forced-free-energy-limit-of-hon-c0766050) |
| 4 | **Robust four-row matrix permanent inequality** | matrix analysis | [challenge](https://play.bohrium.com/challenges/openai-math-lean-4-robust-four-row-matrix-permanen-2e65fe3d) |

These are the results I would stand behind in front of a reviewer: the statement is fixed by the challenge, the proof is checked by the kernel, and the score is binary.

---

## 3. Riemann Hypothesis formalization

**This section is about formalization engineering, not about proving RH.** The Riemann Hypothesis remains open; nothing here changes that.

The task family is built on Levent Alpöge's public Lean 4 formalization (~175k files, ~980M characters). The scoring rule is unusual and important to read correctly:

> A submission that passes the Comparator scores a **50-point baseline**, and the score rises only as the total character count falls below the reference development. So **50 means "verified, but no shorter than the original"**, while a higher score means genuine compression.

### Results

| Work | What was submitted | Score | Status |
|---|---|---|---|
| **Season 2 — 76k compact proof** (`grh-compact`) | A compact development of ~76,000 characters | **70.33** | passed |
| Core Pillar 7 — connectedness of Zariski basic opens | single pillar, kernel-checked | 69.90 | passed |
| Core Pillar 9 — Gelfand–Graev Whittaker multiplicity one | single pillar, kernel-checked | 64.63 | passed |
| Warm-up 5/5 — Dirichlet nonvanishing ⇒ full-plane ζ theorem | main-theorem reduction | 61.66 | passed |
| Warm-up 1/5 — right-half-plane nonvanishing ⇒ RH | main-theorem reduction | 61.06 | passed |
| Warm-up 4/5 — ⇒ critical-strip GRH | main-theorem reduction | 57.68 | passed |
| Warm-up 2/5, 3/5 — primitive / all-character reductions | main-theorem reductions | 55.91 / 54.79 | passed |
| Core Pillars 1, 3, 4, 8, 10, 12, 13 | individual pillars | 50.8–54.8 | passed |
| Fast Sub-Pillars 26–52 | 20+ micro-lemmas | ~50 | passed |
| Full RH (`AlpogeRH.riemannHypothesis`) | full development | 0 | **not passed** |

The honest reading: **the reductions and the compression work are verified; the full development did not pass.** Anyone claiming otherwise from this data would be misreading it.

### The five warm-up reductions

[`rh-warmup/`](rh-warmup/) contains five self-contained Lean 4 files, one per top-level reduction in Alpöge's chain. The same reductions were submitted to Bohrium and passed kernel + Comparator verification; the files here are the compact versions:

| File | Reduction | Size |
|---|---|---|
| `Sub1.lean` | right-half-plane nonvanishing ⇒ RH | 643 chars |
| `Sub2.lean` | ⇒ primitive Dirichlet GRH | 956 chars |
| `Sub3.lean` | primitive ⇒ all-character nonvanishing | 1,037 chars |
| `Sub4.lean` | ⇒ critical-strip GRH | 1,604 chars |
| `Sub5.lean` | Dirichlet ⇒ full-plane ζ | 786 chars |

These are **reductions, not the full proof**: each file proves one top-level implication whose hypotheses are then discharged elsewhere in the development. They are short because the reduction chain is what they formalize — not because RH was compressed into five files.

---

## 4. Method

The workflow matters more than any single score, because it is the part that generalizes:

```
statement ──► decompose into pillars ──► agent drafts Lean ──► kernel check
                    ▲                                            │
                    └──────────── reject / re-decompose ◄─────────┘
                                      │
                              pass ──► compress under character budget ──► re-check
```

Three rules I hold to:

1. **The verifier has veto power.** A model's claim that a proof is done is worth nothing until the kernel agrees.
2. **Compression is a proof obligation, not a style preference.** Shrinking a development can silently change the statement; every compression round is re-checked from scratch.
3. **Failed attempts are recorded.** The `not passed` rows above are part of the record, not an embarrassment to hide.

---

## 5. Beyond formal verification

I also work on optimization, signal processing, waveguide/EM problems and quantitative finance on the same platform. Those tasks are listed with their real status in [`RESULTS.md`](RESULTS.md) — many are still unscored or did not pass, and they are marked that way.

I list them because breadth is part of how I work, not because every one of them is a result.

---

## 6. Reproducing

- `rh-warmup/*.lean` — self-contained; check against Lean 4.34.1 + Mathlib.
- `RESULTS.md` — full table with status per challenge.
- `data/bohrium-results.csv` — machine-readable summary of the table.

Platform scores are snapshots and may move; the verification status of a submission does not.

---

## 7. Contact

Open an issue, or reach me through the contact listed on my GitHub profile.
