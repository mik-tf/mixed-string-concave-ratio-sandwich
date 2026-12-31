---
title: "Sharp Two-Sided Concave Eigenvalue Ratio Sandwich and Non-Concave Extremal Collapse for the Mixed Dirichlet-Neumann Vibrating String"
description: "For the mixed Dirichlet-Neumann vibrating string with nonnegative concave density, we prove the sharp two-sided eigenvalue ratio sandwich between the falling and rising ramp Bessel ratios and show that non-concave densities violate both bounds to infinity and unity."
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
header_title: "Mixed string concave ratio sandwich"
---

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

**Abstract.** Consider the inhomogeneous vibrating string $-u'' = \lambda\rho(x)u$ on $[0,1]$ subject to mixed Dirichlet-Neumann boundary conditions $u(0) = 0$ and $u'(1) = 0$, where $\rho \in C([0,1])$ is concave, nonnegative, and positive on $(0,1)$, with no symmetry or monotonicity assumptions. We prove the sharp two-sided sandwich
$$\left(\frac{j_{-1/3,2}}{j_{-1/3,1}}\right)^2 = 7.14234377349574925\dots \le \frac{\lambda_2(\rho)}{\lambda_1(\rho)} \le \left(\frac{j_{-2/3,2}}{j_{-2/3,1}}\right)^2 = 12.69581088643417337\dots,$$
where $j_{\nu,k}$ is the $k$-th positive zero of the Bessel function $J_\nu$. Equality holds on the left if and only if $\rho(x) = c(1-x)$ and on the right if and only if $\rho(x) = cx$ ($c > 0$), placing the uniform string $\rho \equiv 1$ (ratio $9$) strictly inside the interval. Our proof avoids Prüfer angles and mass-coordinate transforms, combining $L^1$-compact tent mixtures, Wronskian quotient monotonicity, Green-function contact exclusion, a mixed endpoint energy identity $\rho(1)d(1) = \int_0^1 x\rho' d$ for $d = u_1^2 - u_2^2$, and an analytical affine derivative at constant density. Outside concavity, terminal step densities drive $\lambda_2/\lambda_1 \to \infty$ while two-bump concentrations collapse $\lambda_2/\lambda_1 \to 1$.

**Keywords.** vibrating string, eigenvalue ratio, concave density, mixed boundary conditions, Bessel zeros, Green function.

**MSC 2020.** 34L15 (primary); 34B24, 49R05 (secondary).

*Version 1.0.1, 2026-12-31. DOI: [10.5281/zenodo.25822283](https://doi.org/10.5281/zenodo.25822283). Research paper. The text is licensed under CC BY 4.0; the accompanying code is MIT-licensed.*

```{=latex}
\newtheorem{proposition}[theorem]{Proposition}
\theoremstyle{remark}
\newtheorem{remark}[theorem]{Remark}
```

# Introduction {#sec.intro}

## Motivation and main results {#sec.motivation}

Eigenvalue ratios $\lambda_2 / \lambda_1$ of vibrating strings $-u'' = \lambda \rho(x) u$ on $[0, 1]$ depend sensitively on both the shape class of the mass density $\rho$ and the boundary conditions. For fixed-end Dirichlet boundary conditions $u(0) = u(1) = 0$ with nonnegative concave $\rho$, Min-Jei Huang [Hua99] proved the sharp lower bound $\lambda_2 / \lambda_1 \ge 4$ via an affine-reduction argument (and Hedhly [Hed21] extended the lower bound $\lambda_n / \lambda_m \ge (n/m)^2$ by the same restriction method). For general regular Sturm-Liouville problems, Yu-Ling Huang and Law [HL96] obtained upper bounds sharp for free-end Neumann conditions, while Lavine [Lav94] bounded the eigenvalue gap for one-dimensional convex potentials, Horváth and Kiss [HK06] analyzed single-well Schrödinger potentials, and Kiss [Kis06] studied symmetric shape classes on strings (compare also Ashbaugh and Benguria [AB92] in higher dimensions). For mixed Dirichlet-Neumann strings $u(0) = 0$, $u'(1) = 0$, Gu and Sun [GS24] derived ratio bounds under a single-barrier hypothesis transitioning at zero on a centered interval, and Choi [Cho26] determined sharp frequency-ratio upper bounds $2\lceil n/m\rceil - 1$ (squared-frequency-ratio bound $(2\lceil n/m\rceil - 1)^2$, i.e. $9$ for $\lambda_2/\lambda_1$) for nonincreasing densities with a free right end.

When $\rho$ is assumed merely concave and nonnegative on $[0, 1]$ (with no symmetry and no monotonicity), the mixed problem behaves quite differently from both the Dirichlet string and the nonincreasing mixed string: the uniform ratio $\lambda_2(1)/\lambda_1(1) = 9$ is neither a minimum nor a maximum. Instead, the falling ramp $1 - x$ minimizes $\lambda_2/\lambda_1$ strictly below $9$, while the rising ramp $x$ maximizes $\lambda_2/\lambda_1$ strictly above $9$ (and violates the nonincreasing upper bound $9$). Odd reflection across $x = 0$ maps $1 - x$ to the concave Neumann tent $1 - |x|$, selecting the first and third positive Neumann modes, while even reflection across $x = 1$ maps $x$ to the concave Dirichlet tent $1 - |x - 1|$ (selecting the first and third Dirichlet modes) but maps $1 - x$ to the convex function $|x - 1|$. Consequently, neither the Dirichlet concave theorem nor the Neumann concave theorem yields the two-sided mixed bounds. A prior-art search conducted on 30 December 2026 across arXiv, Crossref, OpenAlex, Zenodo, GitHub, and Hexagon confirmed that none of these works establishes the two-sided mixed concave sandwich or its non-concave extremal collapse.

Our main results determine the exact two-sided extremal sandwich over all concave densities and demonstrate that both bounds fail completely once concavity is dropped.

```{=latex}
\begin{theorem}[Sharp two-sided concave ratio sandwich]\label{thm:sandwich}
```

Let $\rho \in C([0, 1])$ be concave with $\rho \ge 0$ on $[0, 1]$ and $\rho > 0$ on $(0, 1)$. Let $0 < \lambda_1(\rho) < \lambda_2(\rho) < \dots$ be the ordered eigenvalues of
$$-u'' = \lambda \rho(x) u \quad \text{on } (0, 1), \qquad u(0) = 0, \quad u'(1) = 0.$$
Then
$$\left(\frac{j_{-1/3, 2}}{j_{-1/3, 1}}\right)^2 \le \frac{\lambda_2(\rho)}{\lambda_1(\rho)} \le \left(\frac{j_{-2/3, 2}}{j_{-2/3, 1}}\right)^2, \tag{1}$$
where $j_{\nu, k}$ denotes the $k$-th positive zero of the Bessel function $J_\nu$; numerically, $(j_{-1/3, 2}/j_{-1/3, 1})^2 = 7.14234377349574925\dots$ and $(j_{-2/3, 2}/j_{-2/3, 1})^2 = 12.69581088643417337\dots$ to $17$ decimal places. Equality holds on the left if and only if $\rho(x) = c(1 - x)$ for some $c > 0$, and equality holds on the right if and only if $\rho(x) = c x$ for some $c > 0$. In particular, the uniform density $\rho \equiv 1$ satisfies $\lambda_2(1)/\lambda_1(1) = 9$ strictly in the interior of the interval.

```{=latex}
\end{theorem}
```

<!-- statement
id: thm.sandwich
label: PROVED
-->

To test the necessity of concavity in Theorem \ref{thm:sandwich}, we examine continuous positive densities outside the concave cone. Both extremal directions collapse completely.

```{=latex}
\begin{theorem}[Non-concave extremal blowup and collapse]\label{thm:nonconcave}
```

Let $\mathcal{C}_+ = \{\rho \in C([0, 1]) : \rho(x) > 0 \text{ on } [0, 1]\}$. Then:
$$\sup_{\rho \in \mathcal{C}_+} \frac{\lambda_2(\rho)}{\lambda_1(\rho)} = +\infty \qquad \text{and} \qquad \inf_{\rho \in \mathcal{C}_+} \frac{\lambda_2(\rho)}{\lambda_1(\rho)} = 1.$$
Specifically, terminal step densities of width $b \to 0^+$ with a suitably small positive background yield $\lambda_2/\lambda_1 \sim \pi^2(1 - b)/b \to \infty$, while smoothed two-bump approximations to point masses $1/r$ at $x = r$ and $1$ at $x = 1$ (taken first as bump width $w \to 0^+$ at fixed $r$ and then $r \to 0^+$) drive $\lambda_2/\lambda_1 \to (1 + \sqrt{r})/(1 - \sqrt{r}) \to 1$.

```{=latex}
\end{theorem}
```

<!-- statement
id: thm.nonconcave
label: PROVED
-->

Figure \ref{fig:sandwich} illustrates Theorem \ref{thm:sandwich} along the normalized affine family $2(1 - p)(1 - x) + 2p x$ and the unit-height tent family $T_p(x)$ peaking at $p$, together with the Dirichlet Green-function response $H(a)$ of $d = u_1^2 - u_2^2$ that drives the variational proof.

![Left: eigenvalue ratio $\lambda_2(\rho)/\lambda_1(\rho)$ along the normalized affine family $2(1 - p)(1 - x) + 2p x$ (proved strictly increasing) and the tent family $T_p(x)$ (strictly increasing by Corollary \ref{cor:tentmono}) for $p \in [0, 1]$, between the sharp Bessel bounds $7.14234\dots$ and $12.69581\dots$; the green dot marks uniform density $\rho \equiv 1$ ($9$) at $p = 1/2$, whereas $T_{1/2}$ has ratio $\approx 10.4913$. Right: Green-function variational response $H(a)$ for $\rho = 1 - x$ ($H > 0$ on $(0, 1)$), $\rho = x$ ($H < 0$ on $(0, 1)$), and $\rho \equiv 1$ ($H(1/2) = 0$, $H'(0) = -16/(9\pi^2)$), all vanishing at $a = 0, 1$.\label{fig:sandwich}](figures/fig1_concave_sandwich.png){width=92%}

<!-- audio-description
Figure 1 has two panels. Left panel: eigenvalue ratio lambda_2/lambda_1 versus family parameter p from 0 to 1. The shaded band lies between horizontal dotted lines at 7.142 and 12.696. Both the solid blue affine curve and the dashed orange tent curve rise monotonically from (0, 7.142) to (1, 12.696), with a green dot marking uniform density at (0.5, 9). Right panel: Green response H(a) versus tent apex a from 0 to 1. The solid green curve for rho = 1 - x lies strictly above 0 on (0, 1), peaking near 0.12; the solid orange curve for rho = x lies strictly below 0 on (0, 1), dipping near -0.17; the dashed blue curve for uniform density crosses 0 from below to above at a = 0.5 with negative initial slope -16/(9 pi^2).
-->

## Proof overview {#sec.overview}

The proof of Theorem \ref{thm:sandwich} proceeds in four self-contained steps without invoking Liouville mass transforms or Prüfer-angle comparisons:

1. **Tent mixtures and compactness:** After normalizing $\int_0^1 \rho = 1$, the concave cone is parameterized by Borel probability measures $\mu \in \mathcal{P}([0, 1])$ mixing normalized tents $2T_a$ ($a \in [0, 1]$). Compact embedding $H^1_L(0, 1) \hookrightarrow C([0, 1])$ yields operator-norm continuity in $L^1$ and attainment of both extrema.
2. **Wronskian monotonicity and Green-contact reduction:** Using the variational derivative $d = u_1^2 - u_2^2$, Wronskian monotonicity forces $u_2/u_1$ to decrease strictly, giving $d$ a positive middle and at most two negative outer flanks. Integrating against the Dirichlet Green function $H(a) = \int_0^1 G_D(a, x) d(x)\,dx$ forces $H \ge 0$ at a minimizer (admitting no interior contact, hence an affine extremum) and $H \le 0$ at a maximizer (admitting at most one interior contact in the strictly concave middle, hence either an affine extremum or a single tent $T_a$).
3. **Mixed endpoint energy identity:** Exploiting $u_i'(1) = 0$, the energy functions $E_i = (u_i')^2/\lambda_i + \rho u_i^2$ satisfy $\rho(1) d(1) = \int_0^1 x \rho' d$. At an interior affine extremum this forces $d(1) = 0$, leaving at most one interior sign change of $d$ and contradicting two vanishing moments; at an interior stationary tent $T_a$ ($0 < a < 1$), $H(a) = H'(a) = 0$ together with the energy identity forces $\int_a^1 d = 0$, contradicting the sign pattern of $d$.
4. **Exact Bessel endpoints and analytical ordering:** The two boundary ramps $1 - x$ and $x$ solve explicitly in terms of $J_{-1/3}$ and $J_{-2/3}$, and evaluating the affine derivative at $\rho \equiv 1$ gives $\int_0^1 x(\cos 3\pi x - \cos \pi x)\,dx = 16/(9\pi^2) > 0$, ordering the endpoints analytically.

Let us now develop each step in full detail.

# Spectral preliminaries, tent mixtures, and Green-contact reduction {#sec.tent}

## Spectrum and variational derivative {#sec.spectrum}

Let $V = \{u \in H^1(0, 1) : u(0) = 0\}$ equipped with the Hilbert norm $\|u\|_V^2 = \int_0^1 u'(x)^2\,dx$. For any $u \in V$ and $0 \le y \le x \le 1$, Cauchy-Schwarz gives $|u(x) - u(y)| \le |x - y|^{1/2}\|u\|_V$ and $|u(x)| \le \|u\|_V$, so $V$ embeds compactly into $C([0, 1])$. Given any nonnegative $\rho \in L^1(0, 1)$ that is not identically zero (in particular, any concave $\rho \in C([0, 1])$ with $\rho \ge 0$ and $\rho > 0$ on $(0, 1)$), the compliance operator $K_\rho : V \to V$ defined by
$$\langle K_\rho u, v \rangle_V = \int_0^1 \rho(x)\,u(x)\,v(x)\,dx \qquad (u, v \in V)$$
is bounded, self-adjoint, compact, and strictly positive on $V$ when $\rho > 0$ a.e. Its eigenvalues $\mu_1(\rho) \ge \mu_2(\rho) \ge \dots > 0$ give the variational eigenvalues $\lambda_k(\rho) = 1/\mu_k(\rho)$ of $-u'' = \lambda \rho u$ with $u(0) = 0$, $u'(1) = 0$.

```{=latex}
\begin{lemma}[Simplicity, regularity, and nodal structure]\label{lem:nodal}
```

Let $\rho \in C([0, 1])$ satisfy $\rho \ge 0$ and $\rho > 0$ on $(0, 1)$. Then every eigenvalue $\lambda_k(\rho)$ is simple, and the associated eigenfunctions belong to $C^2([0, 1])$ with $u_k(0) = u_k'(1) = 0$. Under the normalization $\int_0^1 \rho(x) u_i(x)^2\,dx = 1$, we may choose $u_1 > 0$ on $(0, 1]$ and $u_2$ with a unique zero $z_0 \in (0, 1)$, oriented so that $u_2 > 0$ on $(0, z_0)$ and $u_2 < 0$ on $(z_0, 1]$. Moreover, the quotient $u_2(x)/u_1(x)$ is strictly decreasing on $(0, 1)$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.nodal
label: PROVED
-->

*Proof.* By the weak equation $\int_0^1 u_k' \varphi'\,dx = \lambda_k \int_0^1 \rho u_k \varphi\,dx$ for all $\varphi \in V$, the distributional second derivative of $u_k$ is $-\lambda_k \rho u_k \in C([0, 1])$, so $u_k \in C^2([0, 1])$ and testing against $\varphi(x) = x$ yields $u_k'(1) = 0$. If $u, v$ are two eigenfunctions at the same $\lambda$, their Wronskian $W = u v' - u' v$ satisfies $W' = 0$ and $W(0) = 0$, so $u, v$ are linearly dependent; hence every eigenvalue is simple.

Replacing $u_1$ by $|u_1| \in V$ leaves the Rayleigh quotient unchanged, so $|u_1|$ is also a first eigenfunction and belongs to $C^2([0, 1])$. Since a nontrivial $C^2$ solution of $-u'' = \lambda \rho u$ cannot vanish with zero derivative at any point, $u_1$ has no zeros in $(0, 1]$ (noting $u_1'(1) = 0$ excludes $u_1(1) = 0$). We fix $u_1 > 0$ on $(0, 1]$ and note $u_1'(0) > 0$. By Sturm oscillation and orthogonality $\int_0^1 \rho u_1 u_2 = 0$, $u_2$ has a unique zero $z_0 \in (0, 1)$ (again $u_2'(0) \neq 0$ and $u_2(1) \neq 0$), and we orient $u_2'(0) > 0$ so that $u_2 > 0$ on $(0, z_0)$ and $u_2 < 0$ on $(z_0, 1]$.

Let $W(x) = u_1(x) u_2'(x) - u_1'(x) u_2(x)$. Then
$$W'(x) = u_1(x) u_2''(x) - u_1''(x) u_2(x) = -(\lambda_2 - \lambda_1)\,\rho(x)\,u_1(x)\,u_2(x).$$
On $(0, z_0)$ we have $\rho u_1 u_2 > 0$, so $W' < 0$; since $W(0) = 0$, it follows that $W < 0$ on $(0, z_0]$. On $(z_0, 1)$ we have $\rho u_1 u_2 < 0$, so $W' > 0$; since $W(1) = u_1(1)u_2'(1) - u_1'(1)u_2(1) = 0$, we obtain $W < 0$ on $[z_0, 1)$ as well. Thus $W < 0$ on all of $(0, 1)$, so $(u_2 / u_1)' = W / u_1^2 < 0$ on $(0, 1)$ and $u_2 / u_1$ is strictly decreasing. $\square$

Next we record the sign pattern of the variational derivative $d(x) := u_1(x)^2 - u_2(x)^2$.

```{=latex}
\begin{corollary}[Sign pattern of the variational derivative]\label{cor:sign}
```

Under the hypotheses and normalizations of Lemma \ref{lem:nodal}, set $d(x) = u_1(x)^2 - u_2(x)^2$. Then there exist $0 \le p < z_0 < q \le 1$ such that
$$d(x) < 0 \text{ on } (0, p), \qquad d(x) > 0 \text{ on } (p, q), \qquad d(x) < 0 \text{ on } (q, 1),$$
with at least one of the outer intervals $(0, p)$ or $(q, 1)$ nonempty. Here $p = 0$ if $u_2'(0)/u_1'(0) \le 1$ and $q = 1$ if $u_2(1)/u_1(1) \ge -1$.

```{=latex}
\end{corollary}
```

<!-- statement
id: cor.sign
label: PROVED
-->

*Proof.* Put $r(x) = u_2(x)/u_1(x)$ on $(0, 1]$, extended continuously to $r(0) = u_2'(0)/u_1'(0) > 0$ by L'Hôpital's rule. By Lemma \ref{lem:nodal}, $r$ is strictly decreasing on $[0, 1]$ with $r(z_0) = 0$ and $r(1) < 0$. Since $d = u_1^2(1 - r^2)$ and $u_1 > 0$ on $(0, 1]$, the preimage $\{x \in (0, 1) : r(x) \in (-1, 1)\}$ is a nonempty open interval $(p, q)$ containing $z_0$, with $p = 0$ if $r(0) \le 1$ and $q = 1$ if $r(1) \ge -1$. Because $\int_0^1 \rho(x)\,d(x)\,dx = \int_0^1 \rho u_1^2\,dx - \int_0^1 \rho u_2^2\,dx = 0$ and $\rho > 0$ on $(0, 1)$, $d$ cannot be strictly positive on all of $(0, 1)$, so either $p > 0$ or $q < 1$ (or both). $\square$

## Compactness of tent mixtures {#sec.tents}

Because $\lambda_2(c\rho)/\lambda_1(c\rho) = \lambda_2(\rho)/\lambda_1(\rho)$ for all $c > 0$, we restrict to the normalized concave cone
$$\mathcal{K}_1 = \left\{\rho \in C([0, 1]) : \rho \text{ concave},\ \rho \ge 0,\ \int_0^1 \rho(x)\,dx = 1\right\}.$$
Note that every $\rho \in \mathcal{K}_1$ automatically satisfies $\rho > 0$ on $(0, 1)$: if $\rho(x_0) = 0$ for some $x_0 \in (0, 1)$, concavity and nonnegativity force $\rho \equiv 0$, contradicting $\int_0^1 \rho = 1$. Define the unit-height tents on $[0, 1]$ by
$$T_0(x) = 1 - x, \qquad T_1(x) = x, \qquad T_a(x) = \begin{cases} x/a, & 0 \le x \le a, \\ (1 - x)/(1 - a), & a \le x \le 1, \end{cases} \quad (0 < a < 1).$$
Each $2T_a$ has integral $1$ on $[0, 1]$.

```{=latex}
\begin{lemma}[Tent mixture representation and attainment]\label{lem:compact}
```

For every $\rho \in \mathcal{K}_1$, there exists a Borel probability measure $\mu \in \mathcal{P}([0, 1])$ such that
$$\rho(x) = \int_{[0, 1]} 2T_a(x)\,d\mu(a) \qquad \text{for all } x \in (0, 1). \tag{2}$$
Conversely, for every $\mu \in \mathcal{P}([0, 1])$, the integral in (2) admits a unique continuous extension to $[0, 1]$ lying in $\mathcal{K}_1$. Moreover, the functional $\mu \mapsto \lambda_2(\rho_\mu)/\lambda_1(\rho_\mu)$ is continuous on $\mathcal{P}([0, 1])$ equipped with the weak-* topology, so both the minimum and the maximum of $\lambda_2(\rho)/\lambda_1(\rho)$ over $\mathcal{K}_1$ are attained.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.compact
label: PROVED
-->

*Proof.* Let $\rho \in \mathcal{K}_1$ and let $\rho_N$ be its piecewise-linear interpolant at the uniform grid $x_k = k/N$ for $N \ge 2$ ($k = 0, \dots, N$). Since $\rho > 0$ on $(0, 1)$, we have $\rho_N(1/N) = \rho(1/N) > 0$ and hence $I_N := \int_0^1 \rho_N > 0$. Then $\rho_N$ is concave and nonnegative on $[0, 1]$, and converges uniformly to $\rho$ on $[0, 1]$. Writing $\Delta_k = (\rho_N)'_-(x_k) - (\rho_N)'_+(x_k) \ge 0$ for the downward slope jumps at the interior knots $x_1, \dots, x_{N-1}$, the piecewise-linear identity
$$\rho_N(x) = \rho_N(0)(1 - x) + \rho_N(1) x + \sum_{k=1}^{N-1} x_k(1 - x_k)\Delta_k\,T_{x_k}(x)$$
holds identically on $[0, 1]$, because both sides are piecewise-linear with the same values at $0, 1$ and the same slope jumps $-\Delta_k$ at each $x_k$. Dividing by $I_N = \int_0^1 \rho_N \to 1$ represents $\rho_N / I_N$ in the form (2) for a discrete probability measure $\mu_N \in \mathcal{P}([0, 1])$. By weak-* compactness of $\mathcal{P}([0, 1])$, a subsequence $\mu_{N_j}$ converges weakly-* to some $\mu \in \mathcal{P}([0, 1])$. For each fixed $x \in (0, 1)$, the map $a \mapsto 2T_a(x)$ is continuous on $[0, 1]$ (noting $\lim_{a \to 0^+} T_a(x) = 1 - x = T_0(x)$ and $\lim_{a \to 1^-} T_a(x) = x = T_1(x)$), so $(\rho_{N_j}/I_{N_j})(x) \to \int_{[0, 1]} 2T_a(x)\,d\mu(a)$, proving (2).

Conversely, for any $\mu \in \mathcal{P}([0, 1])$, $\rho_\mu(x) := \int_{[0, 1]} 2T_a(x)\,d\mu(a)$ is concave, nonnegative, and bounded by $2$ on $(0, 1)$, so the one-sided limits $\rho_\mu(0^+)$ and $\rho_\mu(1^-)$ exist and extend $\rho_\mu$ uniquely to an element of $\mathcal{K}_1$. If $\mu_n \rightharpoonup \mu$ weakly-* in $\mathcal{P}([0, 1])$, then $\rho_{\mu_n}(x) \to \rho_\mu(x)$ pointwise on $(0, 1)$, and since $0 \le \rho_{\mu_n} \le 2$, Lebesgue's dominated convergence theorem yields $\|\rho_{\mu_n} - \rho_\mu\|_{L^1(0, 1)} \to 0$. For any $u, v \in V$ with $\|u\|_V, \|v\|_V \le 1$, we have $\|u\|_{L^\infty}, \|v\|_{L^\infty} \le 1$, whence
$$\|K_{\rho_{\mu_n}} - K_{\rho_\mu}\|_{\mathcal{B}(V)} \le \|\rho_{\mu_n} - \rho_\mu\|_{L^1(0, 1)} \to 0.$$
By Weyl's inequality for compact self-adjoint operators, $\mu_k(\rho_{\mu_n}) \to \mu_k(\rho_\mu)$ and therefore $\lambda_k(\rho_{\mu_n}) \to \lambda_k(\rho_\mu)$ for each $k \ge 1$. Compactness of $\mathcal{P}([0, 1])$ thus guarantees that both extrema are attained. $\square$

## Green-contact reduction {#sec.green}

For any $\rho \in \mathcal{K}_1$ and any $\tilde{\rho} \in \mathcal{K}_1$, set $h = \tilde{\rho} - \rho$ and $\rho_t = \rho + t h$ ($t \in [0, 1]$). Because $\lambda_i(\rho)$ ($i = 1, 2$) is simple, standard analytic perturbation theory for simple eigenvalues of $K_{\rho_t}$ gives
$$\left.\frac{d}{dt}\lambda_i(\rho_t)\right|_{t=0} = -\lambda_i(\rho)\int_0^1 h(x)\,u_i(x)^2\,dx,$$
where $\int_0^1 \rho u_i^2\,dx = 1$. Hence the directional derivative of $\log(\lambda_2/\lambda_1)$ along $h$ is
$$\left.\frac{d}{dt}\log\frac{\lambda_2(\rho_t)}{\lambda_1(\rho_t)}\right|_{t=0} = \int_0^1 h(x)\,d(x)\,dx, \qquad d(x) = u_1(x)^2 - u_2(x)^2. \tag{3}$$

To evaluate (3) on tent perturbations $\tilde{\rho} = 2T_a$, introduce the Dirichlet Green-function transform of $d$:
$$H(a) := \int_0^1 G_D(a, x)\,d(x)\,dx, \qquad G_D(a, x) = \min(a, x)\bigl(1 - \max(a, x)\bigr). \tag{4}$$
Since $d \in C([0, 1])$, we have $H \in C^2([0, 1])$ with $H(0) = H(1) = 0$ and $H''(a) = -d(a)$ for all $a \in [0, 1]$. Moreover, for $a \in (0, 1)$, $G_D(a, x) = a(1 - a) T_a(x)$, so
$$\phi(a) := \int_0^1 2T_a(x)\,d(x)\,dx = \begin{cases} 2H'(0), & a = 0, \\ \dfrac{2H(a)}{a(1 - a)}, & 0 < a < 1, \\ -2H'(1), & a = 1. \end{cases} \tag{5}$$
In particular, $\phi$ is continuous on $[0, 1]$. Because $\int_0^1 \rho d = 0$ and $\rho$ has tent representation (2), Fubini's theorem gives $\int_{[0, 1]} \phi(a)\,d\mu(a) = 0$.

```{=latex}
\begin{lemma}[Green-contact reduction]\label{lem:green}
```

Let $\rho \in \mathcal{K}_1$ have mixing measure $\mu \in \mathcal{P}([0, 1])$.

1. If $\rho$ minimizes $\lambda_2 / \lambda_1$ over $\mathcal{K}_1$, then $H(a) \ge 0$ on $[0, 1]$ and $\mathrm{supp}(\mu) \subseteq \{0, 1\}$; hence $\rho$ is affine.
2. If $\rho$ maximizes $\lambda_2 / \lambda_1$ over $\mathcal{K}_1$, then $H(a) \le 0$ on $[0, 1]$ and $\mathrm{supp}(\mu)$ is either a subset of $\{0, 1\}$ (so $\rho$ is affine) or a singleton $\{a\} \subset (0, 1)$ (so $\rho = 2T_a$).

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.green
label: PROVED
-->

*Proof.* By Corollary \ref{cor:sign}, $H'' = -d$ satisfies $H'' > 0$ on $(0, p)$, $H'' < 0$ on $(p, q)$, and $H'' > 0$ on $(q, 1)$, with $0 \le p < z_0 < q \le 1$. Thus $H$ is strictly convex on $[0, p]$, strictly concave on $[p, q]$, and strictly convex on $[q, 1]$. Because $\int_0^1 \rho d = 0$, testing $\tilde{\rho} = 2T_a$ in (3) shows $\phi(a) \ge 0$ for all $a \in [0, 1]$ at a minimizer and $\phi(a) \le 0$ for all $a \in [0, 1]$ at a maximizer; since $\int_{[0, 1]} \phi\,d\mu = 0$, we have $\mathrm{supp}(\mu) \subseteq \{a \in [0, 1] : \phi(a) = 0\}$.

*Case 1 (minimizer).* Here $H \ge 0$ on $[0, 1]$ with $H(0) = H(1) = 0$. Suppose $H(a) = 0$ for some $a \in (0, 1)$. If $a \le p$, strict convexity of $H$ on $[0, p]$ gives $H(a/2) < \frac{1}{2}H(0) + \frac{1}{2}H(a) = 0$, contradicting $H \ge 0$. Symmetrically, if $q \le a$, strict convexity on $[q, 1]$ gives $H((a+1)/2) < \frac{1}{2}H(a) + \frac{1}{2}H(1) = 0$. If $p < a < q$, strict concavity on $[p, q]$ with $H(p) \ge 0$ and $H(q) \ge 0$ forces $H(a) > 0$. Thus $H$ has no zeros in $(0, 1)$, so $\mathrm{supp}(\mu) \subseteq \{0, 1\}$ and $\rho$ is affine.

*Case 2 (maximizer).* Here $H \le 0$ on $[0, 1]$ with $H(0) = H(1) = 0$. Let $a \in (0, 1)$ satisfy $H(a) = 0$. Because $a$ is an interior maximum of $H$, we have $H'(a) = 0$. If $a \le p$, then by Rolle's theorem on $[0, a]$ there exists $\xi \in (0, a)$ with $H'(\xi) = 0$, contradicting strict monotonicity of $H'$ on $[0, p]$. Symmetrically, $q \le a < 1$ implies $\xi \in (a, 1)$ with $H'(\xi) = 0$, contradicting strict monotonicity of $H'$ on $[q, 1]$. Hence every interior zero of $H$ lies in $(p, q)$. Strict concavity on $[p, q]$ forbids two distinct zeros $p < a_1 < a_2 < q$, since then $H((a_1+a_2)/2) > 0$.

It remains to show that an endpoint contact $\phi(0) = 2H'(0) = 0$ or $\phi(1) = -2H'(1) = 0$ excludes any interior zero $a \in (0, 1)$. Suppose $H'(0) = 0$. If $p > 0$, then $H'' > 0$ on $(0, p)$ yields $H'(x) > H'(0) = 0$ on $(0, p]$, so $H(p) > H(0) = 0$, contradicting $H \le 0$. Thus $p = 0$, making $H$ strictly concave on $[0, q]$. Since $H(0) = 0$ and $H \le 0$, no $a \in (0, q)$ can satisfy $H(a) = 0$ (otherwise $H(a/2) > 0$), so $H$ has no interior zeros. By the symmetric argument at $x = 1$, $H'(1) = 0$ forces $q = 1$ and excludes interior zeros. Therefore $\mathrm{supp}(\mu)$ either lies in $\{0, 1\}$ or consists of a single interior point $a \in (p, q) \subset (0, 1)$. $\square$

# Mixed endpoint energy identity and elimination of interior extrema {#sec.energy}

To eliminate both interior affine densities and interior single tents $T_a$ ($0 < a < 1$), we introduce a conserved-integral energy identity tailored to the mixed boundary condition $u'(1) = 0$.

```{=latex}
\begin{lemma}[Mixed endpoint energy identity]\label{lem:energy}
```

Let $\rho \in C([0, 1])$ be piecewise $C^1$ on $[0, 1]$ with $\rho > 0$ on $(0, 1)$, and let $u_1, u_2$ be the first two normalized eigenfunctions ($\int_0^1 \rho u_i^2 = 1$). Then
$$\rho(1)\,d(1) = \int_0^1 x\,\rho'(x)\,d(x)\,dx, \tag{6}$$
where $\rho'$ is understood piecewise on intervals of $C^1$ regularity.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.energy
label: PROVED
-->

*Proof.* Define the mode energy functions
$$E_i(x) := \frac{u_i'(x)^2}{\lambda_i} + \rho(x)\,u_i(x)^2 \qquad (i = 1, 2).$$
Because $u_i \in C^2([0, 1])$ and $\rho$ is continuous and piecewise $C^1$, each $E_i$ is continuous on $[0, 1]$ and piecewise $C^1$. Integrating by parts with $u_i(0) = 0$ and $u_i'(1) = 0$ gives
$$\int_0^1 \frac{u_i'(x)^2}{\lambda_i}\,dx = \left[\frac{u_i(x) u_i'(x)}{\lambda_i}\right]_0^1 - \int_0^1 \frac{u_i(x) u_i''(x)}{\lambda_i}\,dx = \int_0^1 \rho(x)\,u_i(x)^2\,dx = 1,$$
so $\int_0^1 E_i(x)\,dx = 2$ for $i = 1, 2$. On each $C^1$ subinterval of $\rho$, differentiating $E_i$ and substituting $u_i'' = -\lambda_i \rho u_i$ yields
$$E_i'(x) = \frac{2 u_i'(x) u_i''(x)}{\lambda_i} + \rho'(x) u_i(x)^2 + 2\rho(x) u_i(x) u_i'(x) = \rho'(x)\,u_i(x)^2.$$
Put $F(x) = E_1(x) - E_2(x)$. Then $F \in C([0, 1])$ is piecewise $C^1$ with $\int_0^1 F(x)\,dx = 0$ and $F'(x) = \rho'(x) d(x)$ off the finite set of slope discontinuities. At $x = 1$, the Neumann condition $u_1'(1) = u_2'(1) = 0$ cancels the kinetic terms, leaving $F(1) = \rho(1) d(1)$. Integrating $x F'(x)$ by parts over the piecewise $C^1$ partition gives
$$\int_0^1 x\,\rho'(x)\,d(x)\,dx = \int_0^1 x\,F'(x)\,dx = \bigl[x\,F(x)\bigr]_0^1 - \int_0^1 F(x)\,dx = F(1) = \rho(1)\,d(1),$$
which is (6). $\square$

Lemma \ref{lem:energy} immediately rules out every interior affine candidate and every interior tent candidate.

```{=latex}
\begin{proposition}[Elimination of interior affine extrema and interior tents]\label{prop:elim}
```

1. No strictly positive affine density $\rho(x) = c_0(1 - x) + c_1 x$ with $c_0 > 0$ and $c_1 > 0$ is stationary for $\lambda_2 / \lambda_1$ along the affine family.
2. No interior tent $\rho(x) = 2T_a(x)$ with $0 < a < 1$ maximizes $\lambda_2 / \lambda_1$ over $\mathcal{K}_1$.

```{=latex}
\end{proposition}
```

<!-- statement
id: prop.elim
label: PROVED
-->

*Proof.* (1) Suppose $\rho(x) = c_0(1 - x) + c_1 x$ ($c_0, c_1 > 0$) is stationary along the affine family. Then $\int_0^1 (1 - x) d(x)\,dx = 0$ and $\int_0^1 x d(x)\,dx = 0$, so $\int_0^1 d(x)\,dx = 0$ and $\int_0^1 x d(x)\,dx = 0$. Since $\rho'(x) = c_1 - c_0$ is constant, Lemma \ref{lem:energy} gives
$$c_1 d(1) = \rho(1) d(1) = (c_1 - c_0)\int_0^1 x d(x)\,dx = 0.$$
Because $c_1 > 0$, we obtain $d(1) = 0$. By Corollary \ref{cor:sign}, $d(1) = 0$ means $|u_2(1)/u_1(1)| = 1$, so by strict monotonicity of $u_2 / u_1$ we have $q = 1$; thus $d < 0$ on $(0, p)$ and $d > 0$ on $(p, 1)$ for some $p \in [0, 1]$. Integrating $(x - p) d(x)$ over $[0, 1]$ gives
$$0 = \int_0^1 (x - p)\,d(x)\,dx = \int_0^p (x - p)\,d(x)\,dx + \int_p^1 (x - p)\,d(x)\,dx > 0,$$
since the integrand is strictly positive on $(0, p)$ and on $(p, 1)$ (at least one of which is nonempty). This contradiction proves (1).

(2) Suppose $\rho = 2T_a$ ($0 < a < 1$) maximizes $\lambda_2 / \lambda_1$ over $\mathcal{K}_1$. By Lemma \ref{lem:green}, $H \le 0$ on $[0, 1]$ and $H(a) = 0$, so $H'(a) = 0$ as well. Define the weighted moments
$$L := \int_0^a x\,d(x)\,dx, \qquad R := \int_a^1 (1 - x)\,d(x)\,dx, \qquad M := \int_a^1 d(x)\,dx.$$
Differentiating $H(a) = (1 - a) L + a R$ directly using (4) yields $H'(a) = -L + R$. Since $H(a) = 0$ and $H'(a) = 0$, we have $(1 - a)L + aR = 0$ and $-L + R = 0$, hence $L = 0$ and $R = 0$. On the other hand, $\rho(1) = 0$, $\rho'(x) = 2/a$ on $(0, a)$, and $\rho'(x) = -2/(1 - a)$ on $(a, 1)$, so Lemma \ref{lem:energy} gives
$$0 = \frac{2}{a}\int_0^a x\,d(x)\,dx - \frac{2}{1 - a}\int_a^1 x\,d(x)\,dx = \frac{2 L}{a} - \frac{2(M - R)}{1 - a}.$$
Multiplying by $a(1 - a)/2$ yields $(1 - a)L + a(R - M) = 0$. With $L = R = 0$ and $0 < a < 1$, this forces $M = 0$.

Now apply the sign pattern $0 \le p < z_0 < q \le 1$ of Corollary \ref{cor:sign}.

- If $a \le p$, then $(0, a) \subseteq (0, p)$, so $x d(x) < 0$ on $(0, a)$, contradicting $L = \int_0^a x d = 0$.
- If $q \le a$, then $(a, 1) \subseteq (q, 1)$, so $d(x) < 0$ on $(a, 1)$, contradicting $M = \int_a^1 d = 0$.
- If $p < a < q$, then $M = \int_a^1 d = 0$ and $R = \int_a^1 (1 - x) d = 0$ imply
  $$0 = \int_a^1 (x - q)\,d(x)\,dx = \int_a^q (x - q)\,d(x)\,dx + \int_q^1 (x - q)\,d(x)\,dx < 0,$$
  because $(x - q) d(x) < 0$ on $(a, q)$ (since $x < q$ and $d > 0$) and $(x - q) d(x) \le 0$ on $[q, 1]$ (since $x > q$ and $d < 0$ on $(q, 1)$).

Every case yields a contradiction, completing the proof. $\square$

Notice that the same energy-moment argument excludes stationary points along the tent curve $a \mapsto 2T_a$, establishing strict monotonicity of the tent family analytically once the endpoints are ordered.

```{=latex}
\begin{corollary}[Strict tent-family monotonicity]\label{cor:tentmono}
```

The map $a \mapsto \lambda_2(2T_a)/\lambda_1(2T_a)$ is strictly increasing on $[0, 1]$.

```{=latex}
\end{corollary}
```

<!-- statement
id: cor.tentmono
label: PROVED
-->

*Proof of Corollary \ref{cor:tentmono}.* Fix $a \in (0, 1)$. For $|b - a| < \frac{1}{2}\min(a, 1 - a)$, the difference quotients $(2T_b(x) - 2T_a(x))/(b - a)$ are uniformly bounded on $[0, 1]$ and converge pointwise off $\{a\}$ to $g_a(x) = -\frac{2x}{a^2}\mathbf{1}_{[0, a)}(x) + \frac{2(1 - x)}{(1 - a)^2}\mathbf{1}_{(a, 1]}(x)$. By Lebesgue's dominated convergence theorem, $b \mapsto 2T_b$ is differentiable in $L^1(0, 1)$ at $b = a$ with derivative $g_a$, whence $b \mapsto K_{2T_b} \in \mathcal{B}(V)$ is norm-differentiable at $b = a$. Simple-eigenvalue perturbation as in (3) (with $d$ frozen at $\rho = 2T_a$) together with differentiating (5) under the integral sign gives
$$\left.\frac{d}{db}\log\frac{\lambda_2(2T_b)}{\lambda_1(2T_b)}\right|_{b=a} = \int_0^1 g_a(x)\,d(x)\,dx = \left.\frac{d}{db}\left(\frac{2H(b)}{b(1 - b)}\right)\right|_{b=a} = \frac{2H'(a)}{a(1 - a)},$$
since $\int_0^1 2T_a d = 0$ gives $H(a) = 0$ by (5). If this derivative vanishes, then $H(a) = H'(a) = 0$, so $L = R = 0$ and Lemma \ref{lem:energy} yields $M = 0$, contradicting Corollary \ref{cor:sign} exactly as in Proposition \ref{prop:elim}(2). Since $\lambda_2(2T_0)/\lambda_1(2T_0) < \lambda_2(2T_1)/\lambda_1(2T_1)$ by Lemma \ref{lem:bessel}, the continuous ratio $a \mapsto \lambda_2(2T_a)/\lambda_1(2T_a)$ has no critical points in $(0, 1)$ and is strictly increasing on $[0, 1]$. $\square$

# Exact Bessel endpoints and proof of Theorem 1 {#sec.endpoints}

Combining Lemma \ref{lem:compact}, Lemma \ref{lem:green}, and Proposition \ref{prop:elim} shows that the minimum and maximum of $\lambda_2(\rho)/\lambda_1(\rho)$ over $\mathcal{K}_1$ can only occur at the two extreme affine densities $\rho_0(x) = 2(1 - x)$ and $\rho_1(x) = 2x$ (up to positive constant scale). It remains to compute their spectra explicitly and order them analytically.

```{=latex}
\begin{lemma}[Exact ramp spectra and analytical ordering]\label{lem:bessel}
```

1. For $\rho(x) = 1 - x$, the eigenvalues are $\lambda_k(1 - x) = \frac{9}{4} j_{-1/3, k}^2$ ($k \ge 1$), so
   $$\frac{\lambda_2(1 - x)}{\lambda_1(1 - x)} = \left(\frac{j_{-1/3, 2}}{j_{-1/3, 1}}\right)^2 = 7.14234377349574925\dots$$
2. For $\rho(x) = x$, the eigenvalues are $\lambda_k(x) = \frac{9}{4} j_{-2/3, k}^2$ ($k \ge 1$), so
   $$\frac{\lambda_2(x)}{\lambda_1(x)} = \left(\frac{j_{-2/3, 2}}{j_{-2/3, 1}}\right)^2 = 12.69581088643417337\dots$$
3. Along the normalized affine family $\rho_\theta(x) = 2(1 - \theta)(1 - x) + 2\theta x$ ($\theta \in [0, 1]$), the ratio $\theta \mapsto \lambda_2(\rho_\theta)/\lambda_1(\rho_\theta)$ is strictly increasing, with $\rho_{1/2} \equiv 1$ giving $\lambda_2(1)/\lambda_1(1) = 9$ and logarithmic derivative $64/(9\pi^2) > 0$ at $\theta = 1/2$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.bessel
label: PROVED
-->

*Proof.* (1) Let $-u'' = \lambda (1 - x) u$ with $u(0) = 0, u'(1) = 0$. Setting $s = 1 - x$ gives $-u_{ss} = \lambda s u$ with $u_s(0) = 0$ and $u(1) = 0$. Under the change of variables $u(s) = \sqrt{s}\,w\bigl(\frac{2}{3}\sqrt{\lambda}\,s^{3/2}\bigr)$, $w(z)$ solves Bessel's equation $z^2 w'' + z w' + (z^2 - \frac{1}{9}) w = 0$ (compare Watson [Wat44]). Near $s = 0$, writing $c = \frac{2}{3}\sqrt{\lambda}$, $\sqrt{s}\,J_{1/3}(c s^{3/2}) \sim c_1 s$ has nonzero derivative at $s = 0$, whereas $\sqrt{s}\,J_{-1/3}(c s^{3/2}) \sim c_2 \bigl(1 - \frac{3}{8}c^2 s^3 + O(s^6)\bigr)$ satisfies $u_s(0) = 0$. Applying $u(s=1) = 0$ gives $J_{-1/3}\bigl(\frac{2}{3}\sqrt{\lambda}\bigr) = 0$, yielding $\lambda_k(1 - x) = \frac{9}{4} j_{-1/3, k}^2$.

(2) Let $-u'' = \lambda x u$ with $u(0) = 0, u'(1) = 0$. Setting $u(x) = \sqrt{x}\,w\bigl(\frac{2}{3}\sqrt{\lambda}\,x^{3/2}\bigr)$ again reduces to Bessel's equation of order $1/3$. Here $u(0) = 0$ selects $w(z) = J_{1/3}(z)$, so $u(x) = \sqrt{x}\,J_{1/3}(z(x))$ with $z(x) = \frac{2}{3}\sqrt{\lambda}\,x^{3/2}$. Writing $u(x) = (\frac{3}{2\sqrt{\lambda}})^{1/3} z^{1/3} J_{1/3}(z)$ and applying the Bessel identity $\frac{d}{dz}(z^\nu J_\nu(z)) = z^\nu J_{\nu - 1}(z)$ for $\nu = 1/3$ gives
$$u'(x) = \left(\frac{3}{2\sqrt{\lambda}}\right)^{1/3} z'(x)\,z(x)^{1/3}\,J_{-2/3}(z(x)) = \sqrt{\lambda}\,x\,J_{-2/3}\!\left(\frac{2}{3}\sqrt{\lambda}\,x^{3/2}\right).$$
The condition $u'(1) = 0$ is therefore $J_{-2/3}\bigl(\frac{2}{3}\sqrt{\lambda}\bigr) = 0$, yielding $\lambda_k(x) = \frac{9}{4} j_{-2/3, k}^2$.

(3) By Proposition \ref{prop:elim}(1), the derivative $\frac{d}{d\theta}\log(\lambda_2(\rho_\theta)/\lambda_1(\rho_\theta))$ never vanishes on $(0, 1)$, so the continuous function $\theta \mapsto \lambda_2(\rho_\theta)/\lambda_1(\rho_\theta)$ is strictly monotone on $[0, 1]$. At $\theta = 1/2$, $\rho_{1/2} \equiv 1$ has eigenvalues $\lambda_k(1) = ((2k - 1)\pi/2)^2$, so $\lambda_2(1)/\lambda_1(1) = 9$, and normalized eigenfunctions $u_1(x) = \sqrt{2}\sin(\pi x/2)$, $u_2(x) = \sqrt{2}\sin(3\pi x/2)$. Hence
$$d(x) = 2\bigl(\sin^2(\tfrac{\pi x}{2}) - \sin^2(\tfrac{3\pi x}{2})\bigr) = \cos(3\pi x) - \cos(\pi x).$$
Since $\frac{d}{d\theta}\rho_\theta(x) = 4x - 2$ and $\int_0^1 d(x)\,dx = 0$, equation (3) gives
$$\left.\frac{d}{d\theta}\log\frac{\lambda_2(\rho_\theta)}{\lambda_1(\rho_\theta)}\right|_{\theta = 1/2} = 4\int_0^1 x\bigl(\cos(3\pi x) - \cos(\pi x)\bigr)\,dx = 4\left(-\frac{2}{9\pi^2} + \frac{2}{\pi^2}\right) = \frac{64}{9\pi^2} > 0.$$
Thus $\theta \mapsto \lambda_2(\rho_\theta)/\lambda_1(\rho_\theta)$ is strictly increasing on $[0, 1]$. $\square$

*Proof of Theorem \ref{thm:sandwich}.* By scale invariance we may assume $\rho \in \mathcal{K}_1$. By Lemma \ref{lem:compact}, the minimum and maximum of $\lambda_2/\lambda_1$ over $\mathcal{K}_1$ are attained. By Lemma \ref{lem:green} and Proposition \ref{prop:elim}, only $\rho_0(x) = 2(1 - x)$ and $\rho_1(x) = 2x$ can realize an extremum. By Lemma \ref{lem:bessel}(3), $\lambda_2(\rho_0)/\lambda_1(\rho_0) < 9 < \lambda_2(\rho_1)/\lambda_1(\rho_1)$, so $\rho_0$ is the unique minimizer in $\mathcal{K}_1$ and $\rho_1$ is the unique maximizer in $\mathcal{K}_1$. Lemma \ref{lem:bessel}(1)-(2) supplies the exact Bessel values in (1). $\square$

# Non-concave extremal blowup and collapse {#sec.nonconcave}

When concavity is dropped, both the upper bound $12.6958\dots$ and the lower bound $7.1423\dots$ break down completely.

*Proof of Theorem \ref{thm:nonconcave}.* **(a) Upper blowup ($\lambda_2/\lambda_1 \to +\infty$).** For $0 < b < 1$, consider the discontinuous terminal step $\sigma_b(x) = \mathbf{1}_{[1-b, 1]}(x)$. A nonzero eigenfunction of $-u'' = \lambda \sigma_b u$ with $u(0) = 0, u'(1) = 0$ is linear on $[0, 1 - b]$, namely $u(x) = u(1 - b) x / (1 - b)$, and equals $A\cos(\sqrt{\lambda}(1 - x))$ on $[1 - b, 1]$. Continuity of $u$ and $u'$ at $x = 1 - b$ yields $u(1-b)/(1-b) = A\sqrt{\lambda}\sin(\sqrt{\lambda}b)$ and $u(1-b) = A\cos(\sqrt{\lambda}b)$, i.e.
$$z \tan z = \frac{b}{1 - b}, \qquad z := b\sqrt{\lambda} > 0.$$
As $b \to 0^+$, the first positive root satisfies $z_1^2 = \frac{b}{1 - b} + O(b^2)$, whereas the second positive root lies in $(\pi, 3\pi/2)$ and satisfies $z_2 \to \pi$. Hence
$$\frac{\lambda_2(\sigma_b)}{\lambda_1(\sigma_b)} = \left(\frac{z_2}{z_1}\right)^2 = \frac{\pi^2(1 - b)}{b}\bigl(1 + O(b)\bigr) \xrightarrow{b \to 0^+} +\infty.$$
For each fixed $b \in (0, 1)$, choosing positive continuous approximations $\rho_{b, \varepsilon} \in \mathcal{C}_+$ (for example, adding a small positive floor $\delta_b = o(b^2)$ and smoothing the step edge over width $\varepsilon = o(b^2)$) gives $\|\rho_{b, \varepsilon} - \sigma_b\|_{L^1(0, 1)} = o(b^2)$ and hence $\|K_{\rho_{b, \varepsilon}} - K_{\sigma_b}\|_{\mathcal{B}(V)} = o(b^2)$. Because $z_1^2 \sim b/(1 - b)$ and $z_2 \to \pi$ with $\lambda_i = z_i^2/b^2$, we have $\mu_1(\sigma_b) = b^2/z_1^2 \sim b(1 - b)$ and $\mu_2(\sigma_b) = b^2/z_2^2 \sim b^2/\pi^2$. Choosing $\varepsilon, \delta_b = o(b^2)$ along a diagonal sequence $b \to 0^+$ preserves $\mu_1(\rho_{b, \varepsilon}) \sim b(1 - b)$ and $\mu_2(\rho_{b, \varepsilon}) \sim b^2/\pi^2$, so $\lambda_2(\rho_{b, \varepsilon})/\lambda_1(\rho_{b, \varepsilon}) = \mu_1(\rho_{b, \varepsilon})/\mu_2(\rho_{b, \varepsilon}) \sim \pi^2(1 - b)/b \to +\infty$. Thus $\sup_{\rho \in \mathcal{C}_+} \lambda_2(\rho)/\lambda_1(\rho) = +\infty$.

**(b) Lower collapse ($\lambda_2/\lambda_1 \to 1$).** Because $0 < \lambda_1(\rho) < \lambda_2(\rho)$ for every $\rho \in \mathcal{C}_+$, we always have $\lambda_2/\lambda_1 > 1$. To approach $1$, fix $r \in (0, 1)$ and consider the two-point mass measure $\nu_r = \frac{1}{r}\delta_r + \delta_1$ on $(0, 1]$. For the mixed boundary problem $u(0) = 0, u'(1) = 0$, the Green kernel of $-d^2/dx^2$ is $G_M(x, y) = \min(x, y)$, so the compact compliance operator $K_{\nu_r}$ on $V$ has rank two and is represented in the evaluation coordinates $(u(r), u(1))$ by the matrix
$$C_r = \begin{pmatrix} G_M(r, r) & G_M(r, 1) \\ G_M(1, r) & G_M(1, 1) \end{pmatrix} \begin{pmatrix} 1/r & 0 \\ 0 & 1 \end{pmatrix} = \begin{pmatrix} r & r \\ r & 1 \end{pmatrix} \begin{pmatrix} 1/r & 0 \\ 0 & 1 \end{pmatrix} = \begin{pmatrix} 1 & r \\ 1 & 1 \end{pmatrix}.$$
Its characteristic polynomial is $\mu^2 - 2\mu + (1 - r) = 0$, giving positive compliance eigenvalues $\mu_\pm = 1 \pm \sqrt{r}$ and exact eigenvalue ratio
$$\frac{\lambda_2(\nu_r)}{\lambda_1(\nu_r)} = \frac{\mu_+}{\mu_-} = \frac{1 + \sqrt{r}}{1 - \sqrt{r}} \xrightarrow{r \to 0^+} 1.$$
Now let $\rho_{r, w} \in \mathcal{C}_+$ be a smooth positive approximation to $\nu_r$ obtained by adding a uniform floor $\delta > 0$ to narrow bumps of mass $1/r$ supported in $(r - w, r + w)$ and mass $1$ supported in $(1 - w, 1]$ ($0 < w < r/2$). For $u, v \in V$ with $\|u\|_V, \|v\|_V \le 1$, the bound $|u(x) - u(y)| \le |x - y|^{1/2}$ gives
$$\left|\langle (K_{\rho_{r, w}} - K_{\nu_r})u, v \rangle_V\right| \le \delta + 2\left(\frac{1}{r} + 1\right) w^{1/2}.$$
Sending $\delta, w \to 0^+$ at fixed $r$ yields $\lambda_2(\rho_{r, w})/\lambda_1(\rho_{r, w}) \to (1 + \sqrt{r})/(1 - \sqrt{r})$, and then sending $r \to 0^+$ gives $\inf_{\rho \in \mathcal{C}_+} \lambda_2(\rho)/\lambda_1(\rho) = 1$. $\square$

Figure \ref{fig:nonconcave} displays both non-concave regimes alongside piecewise-linear finite-element approximations.

![Left: upper blowup $\lambda_2/\lambda_1 \sim \pi^2(1-b)/b \to \infty$ for terminal step densities of width $b \to 0^+$ on a log-log scale. Right: lower collapse $\lambda_2/\lambda_1 \to 1$ for two-mass concentrations at $r$ and $1$ with weights $1/r$ and $1$, compared against smooth two-bump finite-element spectra.\label{fig:nonconcave}](figures/fig2_nonconcave_collapse.png){width=92%}

<!-- audio-description
Figure 2 has two panels. Left panel: log-log plot of eigenvalue ratio lambda_2/lambda_1 versus terminal step width b from 0.02 to 0.5. The solid orange curve of exact step ratios climbs from near 16 at b = 0.5 to nearly 490 at b = 0.02, closely tracked by the dashed blue asymptotic curve pi^2(1-b)/b, well above the dotted horizontal reference line at the concave maximum 12.696. Right panel: semi-log plot of eigenvalue ratio versus bump position r from 10^{-4} to 0.5. The solid blue curve (1+sqrt(r))/(1-sqrt(r)) drops monotonically toward the collapse limit 1 as r decreases, closely matched by green dots from smooth two-bump finite-element runs, all well below the dotted concave minimum 7.142.
-->

Both finite-element runs and exact asymptotic curves confirm that violations of concavity drive the eigenvalue ratio arbitrarily far outside the concave sandwich in either direction.

# Formal verification and numerical checks {#sec.checks}

## Lean 4 formalization {#sec.lean}

The directory `lean/` contains a Lean 4 formalization built against Mathlib `v4.36.0` (`leanprover/lean4:v4.36.0`). All compiled proof modules build cleanly (`lake build`, exit 0) with zero `sorry`, zero `native_decide`, and standard axioms `[propext, Classical.choice, Quot.sound]` verified across all 13 public theorem declarations in `lean/AxiomsCheck.lean` and replayed independently by `leanchecker`. A compact, human-auditable statement interface `lean/Challenge.lean` (30 lines) declares the three core kernels (`tent_energy_forces_M_zero`, `mixed_tent_moment_obstruction`, and `affine_endpoint_order`) with intentional `sorry` placeholders and passes `lean-challenge-check` signature and axiom verification against `Core.lean`.

- `lean/MixedStringConcaveRatioSandwich/Core.lean` (4 public theorems, zero `sorry`): proves `tent_energy_forces_M_zero` (eliminating $M$ from $(1 - a)L + a(R - M) = 0$ and $L = R = 0$), `mixed_tent_moment_obstruction` (the full `(-, +, -)` moment contradiction across all orderings of $a$, $p$, and $q$), `affine_endpoint_order_eq` (exact Fundamental-Theorem-of-Calculus value $16/(9\pi^2)$), and `affine_endpoint_order`.
- `lean/MixedStringConcaveRatioSandwich/EnergyAndGreen.lean` (9 public theorems, zero `sorry`): proves smooth and piecewise integration by parts across an interior tent apex (`mixed_endpoint_energy_identity` and its piecewise extension canceling $a F(a)$), interior affine elimination (`affine_moment_contradiction`), minimizer contact exclusion (`green_contact_none_nonneg`), the four maximizer Green-contact localization and endpoint-slope exclusion theorems audited in `lean/AxiomsCheck.lean`, and two-mass compliance eigenpairs (`two_mass_compliance_eigenpairs`).

The functional-analytic framework (compactness of $K_\rho$, simple-eigenvalue perturbation formulas, and Bessel ODE reductions) is proved analytically in Sections \ref{sec.tent}-\ref{sec.nonconcave}.

## Numerical verification {#sec.numerical}

The pure-NumPy and `mpmath` (working precision `dps = 50`) scripts in `code/` cross-check the Bessel bounds, piecewise-linear Cholesky finite-element spectra ($N = 400, 600, 800, 1000$), tent-apex monotonicity, random concave tent mixtures and arches, the mixed endpoint energy identity, the Green-function response signs, and the non-concave blowup and collapse examples. Table \ref{tab:checks} summarizes the archived outputs in `results/`.

| Check | Scope tested | Outcome |
|:---------------------------|:----------------------------------------------|:-----------------------------------------|
| Bessel endpoints | $J_{-1/3}$ and $J_{-2/3}$ zeros, $k = 1, 2$ | $7.1423437735\dots$, $12.6958108864\dots$ |
| FEM spectra | $\rho \in \{1 - x, x, 1\}$, $N = 800$ | errors $\le 4.04 \times 10^{-5}$ |
| Tent monotonicity | $15$ apexes $a \in [0, 1]$, $N = 600$ | strictly increasing, $\min\Delta \ge 1.2 \times 10^{-5}$ |
| Concave mixtures and arches | $30$ random tent mixtures, $4$ arches | all in $[7.729406, 12.153303]$ |
| Endpoint energy identity | smooth concave quadratics, $N = 800$ | max discrepancy $2.63 \times 10^{-6}$ |
| Affine derivative | cosine moment on $[0, 1]$, `dps = 50` | matches $16/(9\pi^2)$ to $< 10^{-45}$ |
| Green response $H(a)$ | $\rho \in \{1 - x, x, 1\}$, $N = 600$ | core signs verified; opposite-sign excursions $< 2.4 \times 10^{-11}$ |
| Boundary scan | $9$ tents, $21$ affines, $14$ non-concaves | all sandwich and violation checks pass |

: Summary of `mpmath` (`dps = 50`), finite-element, and boundary-hypothesis verification checks.\label{tab:checks}

All numerical runs match the analytic theorems cleanly and serve only as finite-grid corroboration; no step of the mathematical proofs relies on floating-point computation.

# Concluding remarks {#sec.concluding}

Theorem \ref{thm:sandwich} establishes the sharp two-sided eigenvalue ratio sandwich for the mixed Dirichlet-Neumann vibrating string across all continuous nonnegative concave densities without symmetry or monotonicity hypotheses, proving uniqueness up to scale at the falling and rising linear ramps via tent mixtures, Green-contact exclusion, and the mixed endpoint energy identity. Theorem \ref{thm:nonconcave} shows that concavity is essential in both directions, as continuous positive non-concave densities achieve ratios arbitrarily close to $1$ and arbitrarily large. General Sturm-Liouville operators with nonconstant tension, Robin boundary conditions, and higher-order ratios $\lambda_k/\lambda_1$ ($k \ge 3$) lie outside the scope of this work.

# Code and data {#sec.code}

This archive holds the Lean 4 project (`lean/`), verification and plotting scripts (`code/`), archived outputs (`results/`), figures (`figures/`), and the companion introduction under `intro/`. Scripts use Python 3 with `numpy`, `mpmath`, and `matplotlib`: `make check` runs all verification scripts, `make figures` regenerates the figures, `make pdf` compiles both PDFs via `mdtexpdf`, and `make lean` builds the Lean 4 formalization. The code and data are archived at https://github.com/mik-tf/mixed-string-concave-ratio-sandwich (DOI: 10.5281/zenodo.25822283).

# Acknowledgements {#sec.ack .unnumbered}

We are grateful to Min-Jei Huang, whose affine-reduction method for fixed-end vibrating strings in *Proceedings of the American Mathematical Society*, Vol. 127 [Hua99], led us to the Green-contact analysis developed here.

# Use of AI {#sec.ai .unnumbered}

Gemini (Google), ChatGPT (OpenAI), Grok (xAI) and Qwen (Alibaba) were used in December 2026, under the author's direction, for exploratory computation, derivations, code, checks, literature search and drafting.

# References {#sec.refs .unnumbered}

- **[AB92]** M. S. Ashbaugh, R. D. Benguria, *A sharp bound for the ratio of the first two eigenvalues of Dirichlet Laplacians and extensions*, Ann. of Math. **135** (1992), no. 3, 601-628, doi:10.2307/2946578.
- **[Cho26]** J. Choi, *Sharp frequency ratios for single-well strings and uniform approximation of the extremal spectrum*, Zenodo preprint (2026), https://zenodo.org/records/25588340.
- **[GS24]** M. Gu, H. Sun, *The eigenvalue ratio of the vibrating strings with mixed boundary condition*, Math. Methods Appl. Sci. **47** (2024), no. 1, 409-418, doi:10.1002/mma.9663.
- **[Hed21]** J. Hedhly, *Eigenvalue ratios for vibrating String equations with concave densities*, arXiv:2111.07719 (2021).
- **[HK06]** M. Horváth, M. Kiss, *A bound for ratios of eigenvalues of Schrödinger operators with single-well potentials*, Proc. Amer. Math. Soc. **134** (2006), no. 5, 1425-1434, doi:10.1090/S0002-9939-05-08100-1.
- **[HL96]** Y.-L. Huang, C. K. Law, *Eigenvalue ratios for the regular Sturm-Liouville system*, Proc. Amer. Math. Soc. **124** (1996), no. 5, 1427-1436, doi:10.1090/S0002-9939-96-03396-5.
- **[Hua99]** M.-J. Huang, *On the eigenvalue ratio for vibrating strings*, Proc. Amer. Math. Soc. **127** (1999), no. 6, 1805-1813, doi:10.1090/S0002-9939-99-05015-7.
- **[Kis06]** M. Kiss, *Eigenvalue ratios of vibrating strings*, Acta Math. Hungar. **110** (2006), no. 3, 253-259, doi:10.1007/s10474-006-0020-1.
- **[Lav94]** R. Lavine, *The eigenvalue gap for one-dimensional convex potentials*, Proc. Amer. Math. Soc. **121** (1994), no. 3, 815-821, doi:10.2307/2160281.
- **[Wat44]** G. N. Watson, *A Treatise on the Theory of Bessel Functions*, 2nd ed., Cambridge University Press (1944).
