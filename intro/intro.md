---
title: "Tilting a vibrating string: sharp eigenvalue ratio bounds for pinned-free strings with concave weight"
description: "A plain-language introduction to the paper: when a vibrating string is pinned at one end and free at the other, any concave weight distribution locks its squared second-to-first frequency ratio between 7.142 and 12.696, while non-concave weights shatter both bounds."
author: "Michaël Perreault"
date: "2026-12-31"
format: "article"
mainfont: "Latin Modern Roman"
mainfontoptions: "SmallCapsFont=Latin Modern Roman Caps"
sansfont: "Latin Modern Sans"
monofont: "Latin Modern Mono"
greekfont: "cmunrm.otf"
greekfontoptions: "BoldFont=cmunbx.otf,ItalicFont=cmunti.otf,BoldItalicFont=cmunbi.otf"
toc: false
header_footer_policy: "all"
footer: "© 2026 Michaël Perreault · CC BY 4.0"
pageof: true
date_footer: "YYYY-MM-DD"
header-includes:
  - \usepackage{float}
  - \floatplacement{figure}{H}
header_title: "Tilting a vibrating string"
---

**Abstract.** A stretched string pinned at one end and free to slide sideways at the other vibrates at a sequence of pure tones whose frequencies depend on how its mass is distributed along its length. When the mass density is uniform, the squared frequency ratio $\lambda_2 / \lambda_1$ between the second tone and the first is exactly $9$. What happens when the density varies? If the density profile is concave (arching upward or tilting linearly without any dips or troughs), we show that the squared frequency ratio $\lambda_2 / \lambda_1$ is tightly trapped between approximately $7.1423$ and $12.6958$ (so the frequency ratio itself lies between $\sqrt{7.1423\dots} \approx 2.6725$ and $\sqrt{12.6958\dots} \approx 3.5631$), achieved uniquely (up to positive scaling) by the falling ramp $1 - x$ (heaviest at the pinned end) and the rising ramp $x$ (heaviest at the free end). If concavity is relaxed, concentrated weights can push $\lambda_2 / \lambda_1$ as close to $1$ or as high toward infinity as desired. It accompanies a research paper that contains the complete proofs.

**Keywords.** vibrating string; eigenvalue ratio; concave density; mixed boundary conditions; Bessel functions.

*Version 1.0.1, 2026-12-31. DOI: [10.5281/zenodo.25822283](https://doi.org/10.5281/zenodo.25822283). This text is licensed under CC BY 4.0.*

# Pinned-free strings versus fixed strings {#sec.pinned}

Imagine a taut guitar string of unit length. When both ends are pinned down (Dirichlet boundary conditions), a uniform string vibrates in half-wavelengths, so its squared frequencies grow as $1^2, 2^2, 3^2, \dots$, giving a squared frequency ratio of $\lambda_2 / \lambda_1 = 4$. If we vary the mass density along the string while keeping its profile concave (never dipping inward), Min-Jei Huang [Hua99] proved in 1999 that $\lambda_2 / \lambda_1$ can never drop below $4$, attaining $4$ only for the uniform string.

Now release the right end so that it slides without friction on a vertical rod (mixed Dirichlet-Neumann boundary conditions: $u(0) = 0$ and $u'(1) = 0$). Only odd quarter-wavelengths fit on the interval, so for a uniform string the squared frequencies become $(1\cdot\pi/2)^2, (3\cdot\pi/2)^2, \dots$, raising the baseline ratio from $4$ to $9$. Earlier mixed-string bounds treated centered single-barrier profiles [GS24] or nonincreasing densities with a free right end, where Choi [Cho26] proved the sharp squared-frequency upper bound $9$. Over general concave densities with no monotonicity restriction, $9$ is neither a minimum nor a maximum.

# Tilting the weight shifts the ratio on both sides {#sec.tilting}

Because the two ends are no longer symmetric, moving mass toward the pinned left end affects the first two modes differently from moving mass toward the free right end. The first mode $u_1$ bends steadily outward and carries most of its amplitude near the free end $x = 1$, whereas the second mode $u_2$ has an interior node and oscillates strongly near the pinned end $x = 0$ as well.

- **Weight toward the pinned end:** If the density tilts as the falling ramp $\rho(x) = 1 - x$, mass near $x = 0$ slows the second mode relative to the first and pulls the eigenvalue ratio down to $(j_{-1/3, 2} / j_{-1/3, 1})^2 \approx 7.1423$.
- **Weight toward the free end:** If the density tilts as the rising ramp $\rho(x) = x$, mass concentrated near the free end slows the fundamental mode strongly and pushes the eigenvalue ratio up to $(j_{-2/3, 2} / j_{-2/3, 1})^2 \approx 12.6958$.

Here $j_{\nu, k}$ denotes the $k$-th positive zero of the Bessel function $J_\nu$, which governs linearly weighted strings [Wat44]. Figure 1 shows how both the linear tilt family and the triangular tent family move smoothly and monotonically between these two Bessel limits, with uniform density ($\lambda_2/\lambda_1 = 9$) lying on the linear tilt path.

![Left: eigenvalue ratio $\lambda_2/\lambda_1$ along normalized linear tilts $2(1-p)(1-x)+2px$ and triangular tents $T_p(x)$ between the falling ramp ($7.142$) and the rising ramp ($12.696$); the green dot marks uniform density $\rho \equiv 1$ ($9$) at $p = 1/2$, while the symmetric tent has ratio $\approx 10.4913$. Right: the Green-function variational response $H(a)$, which vanishes at $a = 0, 1$ and stays strictly positive on $(0, 1)$ at the minimizer $1 - x$ and strictly negative on $(0, 1)$ at the maximizer $x$.](../figures/fig1_concave_sandwich.png){width=92%}

<!-- audio-description
Figure 1 has two panels. Left panel: eigenvalue ratio lambda_2/lambda_1 versus family parameter p from 0 to 1, rising monotonically between dotted horizontal bounds at 7.142 and 12.696 along both the affine curve and tent curve, with uniform density marked at (0.5, 9). Right panel: Green response H(a) versus tent apex a from 0 to 1, strictly positive for rho = 1 - x, strictly negative for rho = x, and crossing zero at a = 0.5 for uniform density.
-->

The accompanying paper proves that no concave density can escape this interval, even without assuming symmetry or monotonicity. Every normalized concave density is a blend of triangular tents $T_a$, and measuring how a tent perturbation shifts $\log(\lambda_2/\lambda_1)$ leads to a smooth Green-function response $H(a)$ whose convexity and concavity forbid interior tent mixtures from realizing either extremum. An exact endpoint energy identity specific to the free right end $u'(1) = 0$ then rules out both intermediate tilts and single interior tents, leaving only the two linear ramps.

# What happens outside concavity {#sec.outside}

If we drop concavity and allow sharp steps or separated lumps of mass, both barriers collapse immediately:

1. **Pushing the ratio toward infinity:** A thin heavy step of width $b$ placed at the free end $x = 1$, smoothed with a positive background floor and transition width shrinking faster than $b^2$ ($o(b^2)$) as $b \to 0^+$, lets the string swing almost rigidly to the step and compress the second mode inside width $b$, driving $\lambda_2 / \lambda_1 \sim \pi^2(1 - b)/b \to \infty$.
2. **Collapsing the ratio toward unity:** Placing a large mass $1/r$ very close to the pinned wall at $x = r$ alongside a unit mass at the free end $x = 1$ yields two compliance eigenvalues $1 \pm \sqrt{r}$ (corresponding to angular frequencies $(1 \pm \sqrt{r})^{-1/2}$), collapsing the squared frequency ratio $\lambda_2 / \lambda_1$ to $(1 + \sqrt{r})/(1 - \sqrt{r}) \to 1$.

Concavity prevents mass from either hiding in a thin terminal strip or splitting into two isolated lumps, locking the eigenvalue ratio tightly between $7.1423\dots$ and $12.6958\dots$ (computed at fifty-digit working precision).

# Scope {#sec.scope}

The theorem covers continuous nonnegative concave densities on $[0, 1]$ (positive on $(0, 1)$) for the second-order mixed Dirichlet-Neumann string $-u'' = \lambda\rho u$ with $u(0) = 0$ and $u'(1) = 0$. Higher eigenvalue ratios $\lambda_k/\lambda_1$ ($k \ge 3$), Robin boundary conditions, and variable-tension operators lie outside the scope of this work.

# How the work is checked {#sec.check}

All analytical proofs are presented in full in the accompanying research paper. Thirteen public theorems across the compiled Lean 4 proof modules (`lean/`, Mathlib `v4.36.0`) prove the algebraic, moment-obstruction, smooth and piecewise integration-by-parts, Green-contact exclusion, and two-mass compliance-eigenpair kernels with zero `sorry` in the proof modules, standard axioms only, `leanchecker` replay, and statement matching against `lean/Challenge.lean`. Pure-NumPy and `mpmath` scripts in `code/` independently check the Bessel bounds (at fifty-digit working precision), finite-element spectra, tent monotonicity, energy identities, and non-concave counterexamples.

# Acknowledgements {#sec.ack .unnumbered}

We are grateful to Min-Jei Huang, whose affine-reduction method for fixed-end vibrating strings in *Proceedings of the American Mathematical Society*, Vol. 127 [Hua99], led us to the Green-contact analysis on which the paper is built.

# Use of AI {#sec.ai .unnumbered}

Gemini (Google), ChatGPT (OpenAI), Grok (xAI) and Qwen (Alibaba) were used in December 2026, under the author's direction, for drafting, figures and checks.

# Read the research paper {#sec.read .unnumbered}

*Sharp Two-Sided Concave Eigenvalue Ratio Sandwich and Non-Concave Extremal Collapse for the Mixed Dirichlet-Neumann Vibrating String*, Michaël Perreault. Research paper, version 1.0, 2026-12-30 (in the same archive as this text). It contains the full statements, proofs, Lean 4 formalization, verification scripts, and figures.

# References {#sec.refs .unnumbered}

- **[Cho26]** J. Choi, *Sharp frequency ratios for single-well strings and uniform approximation of the extremal spectrum*, Zenodo preprint (2026), https://zenodo.org/records/25588340.
- **[GS24]** M. Gu, H. Sun, *The eigenvalue ratio of the vibrating strings with mixed boundary condition*, Math. Methods Appl. Sci. **47** (2024), no. 1, 409-418, doi:10.1002/mma.9663.
- **[Hua99]** M.-J. Huang, *On the eigenvalue ratio for vibrating strings*, Proc. Amer. Math. Soc. **127** (1999), no. 6, 1805-1813, doi:10.1090/S0002-9939-99-05015-7.
- **[Wat44]** G. N. Watson, *A Treatise on the Theory of Bessel Functions*, 2nd ed., Cambridge University Press (1944).
