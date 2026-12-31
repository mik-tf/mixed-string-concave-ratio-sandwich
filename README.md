# Sharp Two-Sided Concave Eigenvalue Ratio Sandwich and Non-Concave Extremal Collapse for the Mixed Dirichlet-Neumann Vibrating String

Michaël Perreault, ORCID [0009-0003-0017-7658](https://orcid.org/0009-0003-0017-7658), Independent researcher.

Version 1.0.1, 2026-12-31.

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25822283.svg)](https://doi.org/10.5281/zenodo.25822283)

Archived at [doi:10.5281/zenodo.25822283](https://doi.org/10.5281/zenodo.25822283).

For the inhomogeneous vibrating string $-u'' = \lambda\rho(x)u$ on $[0, 1]$ with mixed Dirichlet-Neumann boundary conditions $u(0) = 0$ and $u'(1) = 0$ and continuous nonnegative concave density $\rho$ (positive on $(0, 1)$, with no symmetry or monotonicity assumptions), this research paper proves the sharp two-sided eigenvalue ratio sandwich and demonstrates that both bounds collapse completely outside concavity.

## Main results

- **Sharp concave ratio sandwich (Theorem 1).** Across all concave densities $\rho \in C([0, 1])$ with $\rho \ge 0$ and $\rho > 0$ on $(0, 1)$, the ratio $\lambda_2(\rho)/\lambda_1(\rho)$ satisfies
  $$(j_{-1/3, 2}/j_{-1/3, 1})^2 = 7.14234377349574925\dots \le \lambda_2(\rho)/\lambda_1(\rho) \le (j_{-2/3, 2}/j_{-2/3, 1})^2 = 12.69581088643417337\dots$$
  with equality uniquely (up to positive constant scale) at $\rho(x) = c(1 - x)$ on the left and $\rho(x) = c x$ on the right, placing the uniform string $\rho \equiv 1$ (ratio $9$) strictly in the interior.
- **Non-concave extremal blowup and collapse (Theorem 2).** Over positive continuous densities $\rho \in C([0, 1])$ without concavity, smoothed terminal step densities drive $\lambda_2/\lambda_1 \to +\infty$, while smoothed two-bump mass concentrations collapse $\lambda_2/\lambda_1 \to 1$.

General Sturm-Liouville operators with nonconstant tension, Robin boundary conditions, and higher eigenvalue ratios $\lambda_k/\lambda_1$ ($k \ge 3$) lie outside the scope of this research paper.

## Contents

| Path | What it is |
|:--|:--|
| `paper.md`, `mixed-string-concave-ratio-sandwich.pdf` | the research paper |
| `intro/intro.md`, `intro/intro.pdf` | an introduction for non-specialists |
| `lean/` | Lean 4 project on Mathlib v4.36.0 (`Challenge.lean` + proof modules) |
| `code/` | pure-NumPy/mpmath verification, boundary-scan, and figure scripts |
| `figures/` | the two figures, as PDF and PNG |
| `results/` | archived check outputs, Lean build log, and file checksums |
| `PROVENANCE.md` | how the paper was made and what has not been done |

## Verification

```
pip install -r code/requirements.txt
make check      # 50-digit Bessel, FEM, energy-identity, and boundary-scan checks
make figures    # redraws both figures
make pdf        # builds paper and intro PDFs via mdtexpdf
make lean       # needs elan; downloads the Mathlib cache and builds Lean 4
```

The compiled Lean 4 proof modules (`Core.lean` and `EnergyAndGreen.lean` under `lean/`) build cleanly (`lake build`, exit 0) with zero `sorry`, zero `native_decide`, and standard axioms (`[propext, Classical.choice, Quot.sound]`) across all 13 public theorems audited in `lean/AxiomsCheck.lean` and replayed with `leanchecker`, while `lean/Challenge.lean` (statement-only `sorry` placeholders) passes `lean-challenge-check`. Functional-analytic Sobolev embeddings, simple-eigenvalue perturbation formulas, and Bessel ODE reductions are proved analytically in the research paper. The Python scripts test finite-grid FEM approximations, `mpmath` Bessel zeros (50-digit working precision), and boundary cases, and are not part of any proof.

## Cite as

Michaël Perreault, *Sharp Two-Sided Concave Eigenvalue Ratio Sandwich and Non-Concave Extremal Collapse for the Mixed Dirichlet-Neumann Vibrating String*, research paper, version 1.0.1, 2026. See `CITATION.cff`.

## Licenses

The text and figures are licensed under CC BY 4.0 (`LICENSE-paper.md`). The accompanying code and Lean project are licensed under the MIT License (`LICENSE`).
