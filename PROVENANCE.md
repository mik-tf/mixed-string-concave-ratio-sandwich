# Provenance

Author model family: Gemini (Google)
Referee model family: ChatGPT (OpenAI), Grok (xAI), Qwen (Alibaba)
Priority auditor model family: ChatGPT (OpenAI)

This file records how the paper was made. The numerical checks and figures can be reproduced from `code/`, and the formal verification from `lean/`.

## Timeline

| Date | Step |
|:--|:--|
| 30 December 2026 | Proof of Theorem 1 (sharp two-sided concave ratio sandwich) via $L^1$-compact tent mixtures, Wronskian monotonicity, Green-contact exclusion, the mixed endpoint energy identity, Bessel endpoints, and analytical affine and tent-family ordering, plus Theorem 2 (non-concave blowup and collapse). |
| 30 December 2026 | Formalization of the algebraic, moment-obstruction, smooth and piecewise integration-by-parts, full Green-contact exclusion, and two-mass compliance-eigenpair kernels (13 public theorems across `Core.lean` and `EnergyAndGreen.lean` with zero `sorry`, standard axioms, `leanchecker` replay, and `Challenge.lean` verification), alongside `mpmath`, pure-NumPy FEM, and adversarial boundary-hypothesis checks (`code/`, `results/`). |
| 30 December 2026 | Independent cross-family adversarial priority audit and multi-family referee reviews; Round 1 and Round 2 revisions applied (Bessel series coefficient, piecewise tent energy identity and full maximizer contact formalization in Lean 4, $L^1$-differentiability in Corollary 2, compliance eigenvalue scaling in Theorem 2, and packaging checks). |

## Unformalized-Prose Lemma Inventory

| Lemma / Result | Status (new or cited) | Why not in Lean/C99 | Checked by independent referee family |
|---|---|---|---|
| Lemma 1 and Corollary 1 (Sobolev compactness, simplicity, Wronskian monotonicity, sign pattern) | new | Sobolev embedding and Sturm-Liouville ODE simplicity outside Mathlib scope | ChatGPT (OpenAI) |
| Lemma 2 ($L^1$-compact tent mixtures and operator-norm continuity) | new | weak-* measure compactness and compact-operator Weyl continuity outside Mathlib scope | ChatGPT (OpenAI) |
| Lemma 3 (analytic perturbation formula and $H(a)$ variational integral representation) | new | analytic eigenvalue perturbation and Fubini Green representation outside Mathlib scope | ChatGPT (OpenAI) |
| Lemma 5 (exact $J_{-1/3}$ and $J_{-2/3}$ Bessel solutions and affine derivative) | new (except classical Bessel ODE reduction) | Bessel zero ODE boundary reductions outside Mathlib scope | ChatGPT (OpenAI) |
| Theorem 1 and Theorem 2 global assembly (attainment and $L^1$ / narrow-bump smoothing) | new | global variational assembly over infinite-dimensional cone outside Mathlib scope | ChatGPT (OpenAI) |

## Cross-Family Adversarial Priority Audit

- Priority auditor model family: ChatGPT (OpenAI)
- Adjacent works audited: `Hua99` (doi:10.1090/S0002-9939-99-05015-7), `HL96` (doi:10.1090/S0002-9939-96-03396-5), `GS24` (doi:10.1002/mma.9663), `HK06` (doi:10.1090/S0002-9939-05-08100-1), `Kis06` (doi:10.1007/s10474-006-0020-1), `Lav94` (doi:10.2307/2160281), `AB92` (doi:10.2307/2946578), `Hed21` (arXiv:2111.07719), `Cho26` (https://zenodo.org/records/25588340).
- Scope note: Verified proof bodies, intermediate estimates, boundary-condition hypotheses, extremal constants, and reflection reductions of the cited adjacent works, not merely titles and abstracts or keyword searches (confirming that fixed-end concave reductions in `Hua99` and `Hed21`, free-end Neumann bounds in `HL96`, centered single-barrier hypotheses in `GS24`, and nonincreasing bounds in `Cho26` leave the general mixed concave two-sided sandwich open, as reflecting $1 - x$ across $x = 1$ gives the convex weight $|x - 1|$ and the rising ramp $x$ exceeds `Cho26`'s squared bound $9$).
- Verdict: CLEAR.

## Not done

- No human referee has examined the proof.
- The Python scripts in `code/` test finite-element discretizations, `mpmath` Bessel zeros, and boundary cases on finite grids and do not constitute formal proofs.
- The Lean 4 project (`lean/`) formalizes 13 public theorems across its compiled proof modules (`Core.lean` and `EnergyAndGreen.lean`), while Sobolev compactness, simple-eigenvalue perturbation, Bessel ODE reductions, and $L^1$ smoothing are proved analytically in `paper.md`.

## Authorship

- Idea and mathematical direction: Michaël Perreault.
- AI assistance: disclosed in the paper's `Use of AI` section using canonical product-family names (`Gemini (Google)`, `ChatGPT (OpenAI)`, `Grok (xAI)`, `Qwen (Alibaba)`), checked by independent cross-family referees.
