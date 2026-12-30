---
title: "Continuous-Angle Spherical Lune Pólya Classification Through Dimension 15 and Universal Neumann Pólya"
author: "Michaël Perreault"
description: "Complete continuous-angle classification of Dirichlet Pólya's conjecture on azimuthal spherical lunes through dimension 15, exact proof of the failure of the first-mode threshold at k = d for every dimension d >= 16, and universal Neumann Pólya across all dimensions d >= 2 and opening angles alpha in (0, 2*pi], certified via exact rational polynomials and Lean 4."
date: "2026-12-30"
format: "article"
toc: false
mainfont: "Latin Modern Roman"
mainfontoptions: "SmallCapsFont=Latin Modern Roman Caps"
sansfont: "Latin Modern Sans"
monofont: "Latin Modern Mono"
greekfont: "cmunrm.otf"
greekfontoptions: "BoldFont=cmunbx.otf,ItalicFont=cmunti.otf,BoldItalicFont=cmunbi.otf"
header_footer_policy: "all"
footer: "© 2026 Michaël Perreault · CC BY 4.0"
pageof: true
date_footer: "YYYY-MM-DD"
header_title: "Spherical lune Pólya classification"
header-includes:
  - |
    ```{=latex}
    \usepackage{float}\floatplacement{figure}{H}
    \usepackage{needspace}
    \numberwithin{lemma}{section}
    \makeatletter\AtBeginDocument{\let\c@corollary\c@theorem\let\thecorollary\thetheorem}\makeatother
    ```
---

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

**Abstract.** On the unit $d$-sphere $\mathbb{S}^d$ ($d \ge 2$), let $L_\alpha = \{x \in \mathbb{S}^d : \phi \in (0, \alpha)\}$ be the azimuthal spherical lune of opening angle $\alpha \in (0, 2\pi]$ with $b = \pi/\alpha \ge 1/2$, and set $F(t) = [t(t+d-1)]^{d/2}/d!$ so that the Weyl eigenvalue counting function at energy $\Lambda = t(t+d-1)$ is $F(t)/b$, with inverse Weyl threshold $W_{L_\alpha}(x) = (b\,d!\,x)^{2/d}$. Let $b_0(d)$ be the unique positive root of $F(b_0) = b_0$ for $d \ge 3$ (with $b_0(2) = 1$), and define $\alpha_*(d) = \pi/b_0(d)$. We establish three sharp theorems. First, for every dimension $2 \le d \le 15$, the Dirichlet Pólya inequality $\lambda_k^D(L_\alpha) \ge W_{L_\alpha}(k)$ holds for all $k \ge 1$ if and only if $\alpha \le \alpha_*(d)$ ($b \ge b_0(d)$). Second, an exact dimensional phase transition occurs at $d = 16$: for every dimension $d \ge 16$, the first-mode threshold fails at the second eigenvalue cluster $k = d$ ($t = b_0(d) + 1$), where $D(b_0 + 1) = d > F(b_0 + 1)/b_0$ (with $F(b_0+1)/(d b_0) = 0.9967874119\ldots < 1$ at $d = 16$). Third, in sharp contrast to Dirichlet boundary conditions, the Neumann Pólya inequality $\mu_k^N(L_\alpha) \le W_{L_\alpha}(k-1)$ holds unconditionally for all $k \ge 2$, every dimension $d \ge 2$, and every opening angle $\alpha \in (0, 2\pi]$. The proof combines an exact shift recurrence and convexity of $F$ with finite rational polynomial nonnegativity certificates ($3 \le d \le 15$), exact rational enclosures ($16 \le d \le 31$) plus a uniform Robbins-Stirling and rational-logarithmic tail argument ($d \ge 32$), and an elementary factor-pairing lower bound for Neumann counts. All finite rational certificates, algebraic square-root eliminations, rational tail constants, and combinatorial Neumann factor-pairing identities are formalized in a standalone sorry-free Lean 4.36.0 library, while the analytic continuum steps (form-domain separation, convexity, and Robbins-Stirling tail bounds) are proved in prose, with finite spectral enumerations and root computations cross-checked in 60-digit arithmetic.

**Keywords.** Pólya's conjecture, spherical lune, Dirichlet Laplacian, Neumann Laplacian, Weyl law, dimensional phase transition, rational certificate, Lean 4.

**MSC 2020.** 35P15 (primary); 35P20, 58J50, 35J05 (secondary).

*Version 1.0.1, 2026-12-30. DOI: [10.5281/zenodo.25774930](https://doi.org/10.5281/zenodo.25774930). Preprint. CC BY 4.0.*

# Introduction {#sec.intro}

Pólya originally conjectured the planar eigenvalue inequalities in 1954 and proved them for plane-covering domains in 1961 [Pol54; Pol61] (see [FLPS23, p. 3, footnote 4 and Remark 1.1] for the historical distinction between the planar origin and the modern $d$-dimensional formulation). For a bounded domain $\Omega \subset \mathbb{R}^d$ with Dirichlet eigenvalues $0 < \lambda_1^D(\Omega) \le \lambda_2^D(\Omega) \le \cdots$ and Neumann eigenvalues $0 = \mu_1^N(\Omega) < \mu_2^N(\Omega) \le \cdots$, the inequalities read
$$\lambda_k^D(\Omega) \ge W_\Omega(k) \quad (k \ge 1), \qquad \mu_k^N(\Omega) \le W_\Omega(k - 1) \quad (k \ge 2),$$
where $W_\Omega(x) = (2\pi)^2 \bigl(x / (\omega_d \mathrm{Vol}(\Omega))\bigr)^{2/d}$ is the inverse of the leading Weyl counting term $N_{\mathrm{Weyl}}(\Omega; \Lambda) = \omega_d (2\pi)^{-d} \mathrm{Vol}(\Omega) \Lambda^{d/2}$, and $\omega_d = \pi^{d/2}/\Gamma(1 + d/2)$ is the unit-ball volume in $\mathbb{R}^d$. On Riemannian manifolds without boundary, even the two-sphere $\mathbb{S}^d$ fails the direct Weyl bound at low energies; on domains with boundary inside $\mathbb{S}^d$, however, Pólya-type eigenvalue inequalities remain natural and depend delicately on boundary geometry, dimension, and boundary conditions.

Recent published results have resolved Pólya's conjecture for Dirichlet Euclidean balls, the Neumann disk, and both boundary conditions on planar circular sectors through the radial slit [FLPS23, Theorems 1.2, 1.4, 1.12, Section 9] and Dirichlet planar Euclidean annuli [FLPS26, Theorems 1.1, 1.4]; recent preprints further address Dirichlet spherical shells and Dirichlet Aharonov-Bohm annuli (Li [Li26a, Theorems 1.1-1.2, Proposition 2.3, Lemma 3.1]), Neumann spherical shells (Li [Li26b, Theorem 1.1, Lemma 2.4, Proposition 2.5]), Euclidean solids stacked from round disks under Dirichlet conditions (Goel [Goe26, Theorems 1.1, 1.3]), and exact fractional-part Bessel and magnetic Landau-level counts on planar disks (Baur [Bau26, Theorems 1.1, 1.3]). On the unit $d$-sphere $\mathbb{S}^d$, geodesic spherical caps exhibit sharp radius thresholds and dimensional phase transitions [Per26a; Per26b]; in every dimension $d \ge 2$, the hemisphere lune $L_\pi$ coincides as a domain with the geodesic cap of radius $\pi/2$, whereas general lunes vary the dihedral opening $\alpha$ rather than cap radius (and the $\mathbb{S}^3$ cap thresholds in [Per26a; Per26b] lie on opposite sides of $\pi/2$). Earlier, Freitas, Mao, and Salavessa [FMS25, Theorems A, D, E and Lemma A.1, (A.2), pp. 1039ff.] proved Dirichlet and Neumann hemisphere bounds and two-dimensional Dirichlet wedge bounds, establishing integer-index Neumann lower bounds via factor pairing (citing earlier hemisphere results of Bérard and Besson), and Dowker [Dow11, equations (4)-(5)] recorded the arbitrary-angle nested spectrum on spherical lunes in a Casimir piston context (noting that the prose after (4) prints the reciprocal of the Dirichlet shift $\pi/\beta$ in (5)), without studying Pólya inequalities. For azimuthal spherical lunes $L_\alpha = \{\phi \in (0, \alpha)\} \subset \mathbb{S}^d$, Freitas and Salavessa [FS26] recently analyzed periodic geodesic billiard orbits, determined generating functions and exact spectra for dihedral openings $\alpha = \pi/p$ ($p \in \mathbb{Z}_{\ge 1}$) via reflection groups [FS26, Section 4, Appendix A, (A.9)], proved eventual Dirichlet bounds for irrational openings below $\pi$ and $\pi/p$ with integer $p \ge 2$ [FS26, Corollary C], introduced the polynomial test framework and first-mode obstruction [FS26, Section 5, Proposition 5.1, (5.5), Section 6.3, Appendix B], and identified integer thresholds through $d = 50$ (including $p = 3$ at $d = 16$ and $p = 5$ at $d = 24$) together with the $d = 24, p = 4$ second-cluster failure [FS26, Section 5, p. 27, Theorem 6.5, Tables 2-4, Appendix B].

The present paper establishes the continuous-angle Dirichlet classification through dimension $15$, the exact onset and persistence of first-mode failure starting at dimension $16$, and the universal Neumann Pólya inequality across all opening angles $\alpha \in (0, 2\pi]$ and all dimensions $d \ge 2$.

## Main theorems {#sec.theorems}

For $d \ge 2$ and $\alpha \in (0, 2\pi]$, set $b := \pi/\alpha \ge 1/2$ and define
$$F(t) := \frac{[t(t + d - 1)]^{d/2}}{d!} \qquad (t \ge 0).$$
As verified in Section \ref{sec.setup}, the Weyl counting function of $L_\alpha \subset \mathbb{S}^d$ at energy $\Lambda = t(t + d - 1)$ equals $F(t)/b$, and its inverse is $W_{L_\alpha}(x) = (b\,d!\,x)^{2/d}$. For $d = 2$, $F(b) = b(b+1)/2 = b$ holds at $b_0(2) = 1$; for every $d \ge 3$, the ratio $F(b)/b$ is strictly increasing from $0$ to $\infty$ on $(0, \infty)$ with $F(1) < 1$, yielding a unique root $b_0(d) > 1$ of $F(b_0(d)) = b_0(d)$. Define the critical opening angle $\alpha_*(d) := \pi / b_0(d)$.

```{=latex}
\begin{theorem}[Continuous-angle Dirichlet classification through dimension 15]\label{thm.dirichlet}
For every dimension $2 \le d \le 15$ and every opening angle $\alpha \in (0, 2\pi]$ (with $b = \pi/\alpha$), the Dirichlet Pólya inequality
\[\lambda_k^D(L_\alpha) \ge W_{L_\alpha}(k) \qquad \text{for all } k \ge 1\]
holds if and only if $\alpha \le \alpha_*(d)$, equivalently $b \ge b_0(d)$.
\end{theorem}
```

<!-- statement
id: thm-dirichlet
label: PROVED
certificate: [results/verify_lunes.txt, results/verify_sabotage.txt]
-->

At $d = 2$, $\alpha_*(2) = \pi$ is the hemisphere, and equality holds on every cluster boundary at $\alpha = \pi$. For $3 \le d \le 15$, $\alpha_*(d)/\pi$ decreases monotonically from $0.8689224\ldots$ at $d = 3$ to $0.3550116\ldots$ at $d = 15$, yet the first eigenvalue $\lambda_1^D(L_\alpha) \ge W_{L_\alpha}(1)$ still forces $\lambda_k^D(L_\alpha) \ge W_{L_\alpha}(k)$ for every $k \ge 1$. Remarkably, this first-mode equivalence breaks cleanly at $d = 16$ and never recovers in higher dimensions.

```{=latex}
\begin{theorem}[Exact dimensional break for all $d \ge 16$]\label{thm.break}
For every dimension $d \ge 16$, the first-mode threshold fails at the second eigenvalue cluster $k = d$ (corresponding to $t = b_0(d) + 1$). Specifically, at $\alpha = \alpha_*(d)$ ($b = b_0(d)$), the inclusive Dirichlet count is $D(b_0(d) + 1) = d$ while
\[\frac{F(b_0(d) + 1)}{b_0(d)} < d,\]
so $\lambda_1^D(L_{\alpha_*(d)}) = W_{L_{\alpha_*(d)}}(1)$ holds with equality whereas $\lambda_d^D(L_{\alpha_*(d)}) < W_{L_{\alpha_*(d)}}(d)$. By continuity in $\alpha$, there exists $\delta_d > 0$ such that Dirichlet Pólya holds at $k = 1$ yet fails at $k = d$ for every $\alpha \in (\alpha_*(d) - \delta_d, \alpha_*(d)]$.
\end{theorem}
```

<!-- statement
id: thm-break
label: PROVED
certificate: [results/verify_lunes.txt, results/verify_sabotage.txt]
-->

At $d = 15$, the second-cluster Weyl ratio is $F(b_0(15) + 1)/(15\,b_0(15)) = 1.0037580856\ldots > 1$; at $d = 16$, it drops below unity to $F(b_0(16) + 1)/(16\,b_0(16)) = 0.9967874119\ldots < 1$.

Under Neumann boundary conditions, the dimensional obstruction vanishes completely.

```{=latex}
\begin{theorem}[Universal Neumann Pólya for spherical lunes]\label{thm.neumann}
For every dimension $d \ge 2$ and every opening angle $\alpha \in (0, 2\pi]$ ($b = \pi/\alpha \ge 1/2$), the Neumann Pólya inequality
\[\mu_k^N(L_\alpha) \le W_{L_\alpha}(k - 1) \qquad \text{for all } k \ge 2\]
holds unconditionally.
\end{theorem}
```

<!-- statement
id: thm-neumann
label: PROVED
certificate: [results/verify_lunes.txt, results/verify_sabotage.txt]
-->

Here $\alpha = 2\pi$ ($b = 1/2$) denotes the slit sphere $\mathbb{S}^d \setminus \mathbb{S}_+^{d-1}$ with two-sided Neumann boundary conditions along the meridian cut. Theorem \ref{thm.neumann} includes all rational, irrational, and obtuse openings $\alpha \in (\pi, 2\pi]$ without any dimensional cap.

## Literature context and proof method {#sec.context}

Our proof builds directly on the spectral framework and algebraic mechanisms of Freitas and Salavessa [FS26] and Freitas, Mao, and Salavessa [FMS25]. For dihedral angles $\alpha = \pi/p$ ($p \in \mathbb{Z}_{\ge 1}$), [FS26, Eq. (A.9)] derives generating functions with denominator $(1 - X)^{d-1}(1 - X^p)$ and Dirichlet numerator $X^p$, while [FS26, Section 4, Corollary C] establishes hemisphere-tiling Neumann bounds and eventual Dirichlet bounds for irrational openings below $\pi$ and $\pi/p$ ($p \ge 2$). In the Dirichlet regime, [FS26, Section 6.3, (6.15), Lemma 6.2] introduces $\Phi$ (the $d!$-scaled telescoping secant difference $d!\,[F(R+p) - F(R) - p\binom{R+d-1}{d-1}]$) and its squared test $\Psi$, and [FS26, Lemma 6.3] differentiates in continuous $p$ to establish monotonicity before applying the test to integers $p \in \mathbb{Z}_{\ge 1}$; [FS26, Proposition 5.1, (5.5)] identifies the squared first-mode test and the linear obstruction root of $c(1+c) = e^{-2}$; and [FS26, Appendix B, pp. 41-43] defines the expressions $H, J, \Theta$ (which under $R = 1+x$ and $p = \mathrm{lo}_d$ coincide with our $P_d, 2C_d\sqrt{B_d}, T_d$) and notes an integer second-cluster failure at $d = 24, p = 4$ [FS26, Section 5, p. 27, Appendix B]. What [FS26] leaves open are the exact continuous-angle threshold $\alpha_*(d)$ across arbitrary $\alpha \in (0, 2\pi]$ for $2 \le d \le 15$, the earliest continuous onset at $d = 16$ ($b_0(16) \approx 2.949468918$, consistent with integer $p = 3$ passing at $d = 16$) and persistence of $k = d$ failure at $\alpha_*(d)$ for every $d \ge 16$, and the universal Neumann bound across all $d \ge 2$ and $\alpha \in (0, 2\pi]$.

![Critical Dirichlet opening angle ratio and dimensional phase transition. Panel (a) plots the critical opening angle ratio $\alpha_*(d)/\pi = 1/b_0(d)$ across $2 \le d \le 25$, separating dimensions $2 \le d \le 15$ where $\alpha \le \alpha_*(d)$ is necessary and sufficient for all $k \ge 1$ from $d \ge 16$ where the first-mode threshold fails at $k = d$. Panel (b) plots the second-cluster Weyl ratio $F(b_0(d)+1)/(d\,b_0(d))$, crossing unity strictly between $d = 15$ ($1.003758$) and $d = 16$ ($0.996787$).](figures/fig1_lune_phase_diagram.pdf){#fig.phase}

<!-- audio-description
Two-panel vector plot across sphere dimensions d from 2 to 25. Panel (a) shows the decreasing curve alpha_*(d)/pi = 1/b_0(d) with a vertical dashed phase boundary between d = 15 (0.3550) and d = 16 (0.3390), shading d in [2, 15] green (threshold exact) and d >= 16 vermilion (k = d breaks at alpha_*(d)). Panel (b) plots F(b_0+1)/(d b_0) against d = 3..25, crossing the horizontal dashed line 1.0 strictly between d = 15 (1.003758) and d = 16 (0.996787).
-->

Figure \ref{fig.phase} displays the critical opening curve $\alpha_*(d)/\pi$ and the sharp phase transition between dimensions $15$ and $16$. Our proof extends the integer-step and hemisphere methods to the continuum without floating-point grids. For Dirichlet conditions, an exact shift recurrence with real floor $\lfloor t - b\rfloor$ reduces the infinite spectrum to the normalized secant inequality $[F(k + b_0) - F(k)]/b_0 \ge \binom{k+d-1}{d-1}$ on integers $k \ge 0$. Convexity of $F$ lowers the step from $b_0(d)$ to a small dyadic rational $\mathrm{lo}_d < b_0(d)$, and algebraic square-root elimination reduces $k = 1 + x \ge 1$ ($3 \le d \le 15$) to verifying nonnegativity of all coefficients of $P_d(x)$ and $T_d(x) = P_d(x)^2 - 4 B_d(x) C_d(x)^2$ (with Python confirming strict positivity through trimmed degrees $2d - 1$ and $4d - 3$). For the dimension break ($d \ge 16$), we certify rational enclosures $(\mathrm{lo}_d, \mathrm{hi}_d)$ for $16 \le d \le 31$ and combine Robbins' Stirling inequality [Rob55] with a rational Taylor upper bound for $\exp$, the Padé-type upper bound $\ln(1+u) \le u/(1 + \frac{47}{100}u)$ on $[0, 25/121]$, and a strictly decreasing majorant $H(d)$ to close all $d \ge 32$ uniformly. For Neumann conditions, strict counting bounds $N_<^N$ from below by a piecewise-linear function $S(t)/b$ via the ceiling estimate $\lceil (t-K)/b\rceil \ge (t-K)/b$, extending the integer factor-pairing lower bound $S(n) = \binom{n+d-1}{d} \ge F(n)$ of [FMS25, Theorem D and Lemma A.1, (A.2), pp. 1039ff.] (with equality at $n = 0$ and for $d = 2$) to all real $t > 0$ and all $\alpha \in (0, 2\pi]$ by affine-convex interpolation.

# Spectral geometry and Weyl normalization of spherical lunes {#sec.setup}

Let $\mathbb{S}^d \subset \mathbb{R}^{d+1}$ be the unit sphere of dimension $d \ge 2$, and let $L_\alpha = \{x \in \mathbb{S}^d : \phi \in (0, \alpha)\}$ be the open azimuthal lune of opening angle $\alpha \in (0, 2\pi]$ ($b = \pi/\alpha \ge 1/2$), with its two meridian boundary faces $\partial_+ L_\alpha = \{\phi = 0\}$ and $\partial_- L_\alpha = \{\phi = \alpha\}$ and the codimension-two hinge $\Sigma := \mathbb{S}^{d-2}$ removed from the domain. Even at $\alpha = 2\pi$ (the slit sphere $\mathbb{S}^d \setminus \mathbb{S}_+^{d-1}$), we impose the boundary conditions independently on the two cut faces with no periodic identification across the slit: the Dirichlet form domain is $H_0^1(L_\alpha)$ (vanishing trace on both faces) and the Neumann form domain is $H^1(L_\alpha)$ (zero normal derivative on both faces in the weak sense). At $d = 2$, as $\alpha \to 2\pi$ ($b \to 1/2$), the cut has fixed meridian length $\pi$ and enforces vanishing on both slit faces, so the first Dirichlet eigenvalue $\lambda_{0,1}^D = b(b+1)$ tends to $3/4$, distinct from both $0$ and $2$ on the uncut two-sphere.

To establish the full arbitrary-angle spectral resolution (extending the integer-$p$ reflection-group generating functions [FS26, Eq. (A.9)] and matching the Casimir spectrum of [Dow11, Eqs. (4)-(5)]), work in iterated hyperspherical coordinates with polar angles $\theta_1, \dots, \theta_{d-1} \in (0, \pi)$ and azimuthal angle $\phi \in (0, \alpha)$, where the metric is $ds^2_{\mathbb{S}^d} = d\theta_1^2 + \sin^2\theta_1(d\theta_2^2 + \dots + \sin^2\theta_{d-1}\,d\phi^2)$. Separating $\phi \in (0, \alpha)$ as a standard Sturm-Liouville problem on $H_0^1(0, \alpha)$ (resp. $H^1(0, \alpha)$) gives the complete orthogonal basis $\sin(mb\phi)$ ($m \in \mathbb{Z}_{\ge 1}$, Dirichlet) and $\cos(mb\phi)$ ($m \in \mathbb{Z}_{\ge 0}$, Neumann), with azimuthal eigenvalue $l^2$ where $l = mb$.

Proceed inductively over the suspension steps $j = 2, \dots, d$: given a lower angular eigenvalue $l(l + j - 2)$ on the $(j-1)$-dimensional cross-section (starting at $l = mb$ when $j = 2$), the separated radial equation on $\theta \in (0, \pi)$ is
$$-v'' - (j - 1)\cot\theta\, v' + \frac{l(l + j - 2)}{\sin^2\theta}\,v = \Lambda\,v.$$
Substituting $v(\theta) = \sin^l\theta\, y(\cos\theta)$ maps this equation onto the ultraspherical (Gegenbauer) problem on $x = \cos\theta \in (-1, 1)$ with weight $(1 - x^2)^{l + (j - 2)/2}$ and Gegenbauer parameter $l + (j - 1)/2$; polynomial eigenfunctions $y$ of degree $r \in \mathbb{Z}_{\ge 0}$ yield eigenvalues $(l + r)(l + r + j - 1)$. By polynomial density in $L^2((-1, 1), (1 - x^2)^{l + (j - 2)/2}\,dx)$ for each $l$, orthogonal expansion across the suspension tower produces a complete orthogonal basis of bounded smooth eigenfunctions in $L^2(L_\alpha)$. To confirm membership in the form domains and exclude singular Frobenius solutions at the poles $\theta \in \{0, \pi\}$ (which is essential at reentrant openings $\alpha > \pi$, at $l = 0$, and along the slit $\alpha = 2\pi$): for $l > 0$, the regular branch $\sin^l\theta$ has singular energy density integrating near $\theta = 0$ as $\int_0 \theta^{2l + j - 3}\,d\theta < \infty$ (since $2l + j - 3 > -1$ for $j \ge 2$), while for $l = 0$ (Neumann $m = 0$) the regular branch is smooth and its angular energy $\int l(l + j - 2)\sin^{-2}\theta\,|v|^2\,dV$ vanishes identically; by contrast, the second Frobenius branch behaves like $\theta^{-(l + j - 2)}$ (or $\ln\theta$ when $j = 2, l = 0$), so its $H^1$ energy integral diverges near the poles and is excluded from both $H_0^1(L_\alpha)$ and $H^1(L_\alpha)$. Finally, because the regular modes are bounded on $L_\alpha$ and the codimension-two hinge $\Sigma = \mathbb{S}^{d-2}$ has zero $H^1$-capacity (taking smooth radial cutoffs $\chi_\varepsilon$ transitioning logarithmically from $0$ to $1$ on $[\varepsilon^2, \varepsilon]$ in distance to $\Sigma$ gives $\int_{L_\alpha}|\nabla\chi_\varepsilon|^2\,dV \to 0$ as $\varepsilon \to 0$), the weak eigenvalue equation extends from bounded test functions supported away from $\Sigma$ to all of $H_0^1(L_\alpha)$ and $H^1(L_\alpha)$ by truncation and density.

Writing $k_1, \dots, k_{d-1} \in \mathbb{Z}_{\ge 0}$ for the successive Gegenbauer degrees and $K := k_1 + \dots + k_{d-1} \in \mathbb{Z}_{\ge 0}$ yields the exact eigenvalue families
$$\lambda_{K, m}^D = (K + mb)(K + mb + d - 1) \qquad (K \in \mathbb{Z}_{\ge 0},\ m \in \mathbb{Z}_{\ge 1}),$$
$$\mu_{K, m}^N = (K + mb)(K + mb + d - 1) \qquad (K \in \mathbb{Z}_{\ge 0},\ m \in \mathbb{Z}_{\ge 0}),$$
where each pair $(K, m)$ occurs with multiplicity equal to the number of $(d-1)$-tuples $(k_1,\dots,k_{d-1}) \in \mathbb{Z}_{\ge 0}^{d-1}$ summing to $K$, namely
$$M_d(K) := \binom{K + d - 2}{d - 2}.$$
In particular, $M_2(K) = \binom{K}{0} = 1$ and $M_3(K) = \binom{K+1}{1} = K + 1$. For integer $b = p \in \mathbb{Z}_{\ge 1}$, this spectral parametrization agrees with [FS26, Eq. (A.9), Section 4]; for general real $b \ge 1/2$, it agrees with [Dow11, Eqs. (4)-(5)] and the form-domain separation above (while [FS26, Corollary C] gives eventual Dirichlet bounds for irrational multiples of $\pi$ below $\pi$ and for $\pi/p$ with integer $p \ge 2$).

```{=latex}
\begin{lemma}[Weyl normalization and counting equivalence]\label{lem.weyl}
For every $d \ge 2$ and $\alpha \in (0, 2\pi]$ ($b = \pi/\alpha$), the Riemannian volume of $L_\alpha \subset \mathbb{S}^d$ gives
\[\frac{\omega_d}{(2\pi)^d}\mathrm{Vol}(L_\alpha) = \frac{1}{b\,d!}.\]
Consequently, writing $\Lambda = t(t+d-1)$ for $t \ge 0$, the Weyl counting function at energy $\Lambda$ is $N_{\mathrm{Weyl}}(L_\alpha; \Lambda) = F(t)/b$, and its inverse is $W_{L_\alpha}(x) = (b\,d!\,x)^{2/d}$. Moreover:
\begin{enumerate}[label=(\alph*)]
\item $\lambda_k^D(L_\alpha) \ge W_{L_\alpha}(k)$ holds for all $k \ge 1$ if and only if $D(t) \le F(t)/b$ for all $t \ge 0$, where
\[D(t) := \sum_{\substack{K \ge 0,\, m \ge 1 \\ K + mb \le t}} \binom{K+d-2}{d-2}.\]
\item $\mu_k^N(L_\alpha) \le W_{L_\alpha}(k-1)$ holds for all $k \ge 2$ if and only if $N_<^N(t) \ge F(t)/b$ for all $t > 0$, where
\[N_<^N(t) := \sum_{\substack{K \ge 0,\, m \ge 0 \\ K + mb < t}} \binom{K+d-2}{d-2}.\]
\end{enumerate}
\end{lemma}
```

<!-- statement
id: lem-weyl
label: PROVED
-->

*Proof of Lemma \ref{lem.weyl}.* Since $L_\alpha$ occupies fraction $\alpha/(2\pi) = 1/(2b)$ of $\mathbb{S}^d$ and $\mathrm{Vol}(\mathbb{S}^d) = 2\pi^{(d+1)/2}/\Gamma((d+1)/2)$, we have
$$\frac{\omega_d}{(2\pi)^d}\mathrm{Vol}(L_\alpha) = \frac{\pi^{d/2}}{\Gamma(1 + d/2)} \cdot \frac{1}{2^d\pi^d} \cdot \frac{\pi^{(d+1)/2}}{b\,\Gamma((d+1)/2)} = \frac{\sqrt{\pi}}{2^d\,b\,\Gamma((d+1)/2)\Gamma(1 + d/2)}.$$
Applying Legendre's duplication formula $\Gamma(z)\Gamma(z + 1/2) = 2^{1-2z}\sqrt{\pi}\,\Gamma(2z)$ at $z = (d+1)/2$ gives $\Gamma((d+1)/2)\Gamma(1 + d/2) = 2^{-d}\sqrt{\pi}\,d!$, whence the Weyl prefactor reduces to $1/(b\,d!)$. Evaluating $\frac{1}{b\,d!}\Lambda^{d/2}$ at $\Lambda = t(t+d-1)$ yields $F(t)/b$, and inverting $x = \Lambda^{d/2}/(b\,d!)$ gives $W_{L_\alpha}(x) = (b\,d!\,x)^{2/d}$.

For (a), the map $t \mapsto t(t+d-1)$ is strictly increasing on $[0, \infty)$ onto $[0, \infty)$. At any $\Lambda = t(t+d-1)$ with $\lambda_k^D \le \Lambda < \lambda_{k+1}^D$ (choosing the maximal index $k$ in a tied cluster if $\Lambda = \lambda_k^D$), $D(t) = k$; hence $D(t) \le F(t)/b$ for all $t \ge 0$ implies $k \le D(t) \le F(t)/b$ at $\Lambda = \lambda_k^D$, i.e., $\lambda_k^D \ge W_{L_\alpha}(k)$. Conversely, if $\lambda_k^D \ge W_{L_\alpha}(k)$ for all $k \ge 1$, then for any $t \ge 0$ with $k = D(t) \ge 1$ we have $t(t+d-1) \ge \lambda_k^D \ge W_{L_\alpha}(k)$, so $F(t)/b \ge k = D(t)$ (while at $D(t) = 0$, $F(t)/b \ge 0$ is trivial).

For (b), fix $t > 0$ and set $\Lambda = t(t+d-1) > 0$. If $N_<^N(t) \ge F(t)/b$ for all $t > 0$, then for any $k \ge 2$, taking $\Lambda = \mu_k^N > 0$ gives at most $k - 1$ eigenvalues strictly less than $\mu_k^N$, so $k - 1 \ge N_<^N(t) \ge F(t)/b = (\mu_k^N)^{d/2}/(b\,d!)$, yielding $\mu_k^N \le W_{L_\alpha}(k-1)$. Conversely, if $\mu_k^N \le W_{L_\alpha}(k-1)$ for all $k \ge 2$, then for any $\Lambda = t(t+d-1) > 0$, setting $k := N_<^N(t) + 1 \ge 2$ (as $\mu_1^N = 0 < \Lambda$) gives $\Lambda \le \mu_k^N \le W_{L_\alpha}(k-1)$, so $F(t)/b \le k - 1 = N_<^N(t)$. $\square$

# Analytic properties of $F(t)$ and the Dirichlet shift recurrence {#sec.dirichlet-core}

```{=latex}
\begin{lemma}[Strict convexity and secant monotonicity of $F$]\label{lem.convex}
For every $d \ge 2$, the function $F(t) = [t(t+d-1)]^{d/2}/d!$ is strictly increasing and strictly convex on $[0, \infty)$. In particular:
\begin{enumerate}[label=(\alph*)]
\item For every fixed $h > 0$, the secant slope $\frac{F(u+h) - F(u)}{h}$ is strictly increasing in $u \ge 0$.
\item For every fixed $u \ge 0$, the secant slope $\frac{F(u+h) - F(u)}{h}$ is strictly increasing in $h > 0$.
\item For $d \ge 3$, $F(b)/b$ is strictly increasing on $(0, \infty)$ with $\lim_{b\to 0^+} F(b)/b = 0$, $F(1) < 1$, and $\lim_{b\to\infty} F(b)/b = \infty$, so $F(b) = b$ has a unique positive root $b_0(d) > 1$.
\end{enumerate}
\end{lemma}
```

<!-- statement
id: lem-convex
label: PROVED
-->

*Proof of Lemma \ref{lem.convex}.* For $d = 2$, $F(t) = t(t+1)/2$, so $F'(t) = t + 1/2 > 0$ and $F''(t) = 1 > 0$. For $d \ge 3$, write $g(t) := t(t+d-1)$, which satisfies $g(t) > 0$, $g'(t) = 2t + d - 1 > 0$, and $g''(t) = 2 > 0$ on $(0, \infty)$. Differentiating $F(t) = g(t)^{d/2}/d!$ on $(0, \infty)$ gives
$$F'(t) = \frac{d}{2\,d!}\,g(t)^{d/2 - 1} g'(t) > 0,$$
$$F''(t) = \frac{d}{2\,d!}\,g(t)^{d/2 - 2}\Bigl[\Bigl(\frac{d}{2} - 1\Bigr) g'(t)^2 + g(t)\,g''(t)\Bigr] > 0,$$
and since $F$ is continuous on $[0, \infty)$ with $F'(0) = 0$, $F$ is strictly increasing and strictly convex on $[0, \infty)$. Parts (a) and (b) are standard consequences of strict convexity on $[0, \infty)$.

For (c), $F(b)/b = b^{d/2 - 1}(b + d - 1)^{d/2}/d!$ is a product of positive strictly increasing powers on $(0, \infty)$ for $d \ge 3$, tending to $0$ as $b \to 0^+$ and $\infty$ as $b \to \infty$. At $b = 1$, $F(1) = d^{d/2}/d!$; at $d = 3$, $F(1) = \sqrt{27}/6 < 1$, and for $d \ge 3$,
$$\frac{F_{d+1}(1)}{F_d(1)} = \frac{(1 + 1/d)^{d/2}}{\sqrt{d+1}} < \frac{\sqrt{e}}{2} < 1,$$
so $F(1) < 1$ for all $d \ge 3$. By the Intermediate Value Theorem and strict monotonicity, $b_0(d) > 1$ is unique. $\square$

```{=latex}
\begin{lemma}[Exact Dirichlet shift recurrence and secant reduction]\label{lem.shift}
For every $d \ge 2$ and $b > 0$:
\begin{enumerate}[label=(\alph*)]
\item For $0 \le t < b$, $D(t) = 0$; for $t \ge b$,
\[D(t) = D(t - b) + \binom{\lfloor t - b \rfloor + d - 1}{d - 1}.\]
\item If $b \ge b_0(d)$ and the integer secant inequality
\[\frac{F(k + b_0(d)) - F(k)}{b_0(d)} \ge \binom{k + d - 1}{d - 1}\]
holds for every integer $k \ge 0$, then $D(t) \le F(t)/b$ for all $t \ge 0$.
\end{enumerate}
\end{lemma}
```

<!-- statement
id: lem-shift
label: PROVED
-->

*Proof of Lemma \ref{lem.shift}.* For $t < b$, no pair $(K, m) \in \mathbb{Z}_{\ge 0} \times \mathbb{Z}_{\ge 1}$ satisfies $K + mb \le t$, so $D(t) = 0 \le F(t)/b$. For $t \ge b$, partitioning the sum defining $D(t)$ into $m = 1$ ($0 \le K \le \lfloor t - b \rfloor$) and $m = m' + 1 \ge 2$ ($K + m'b \le t - b$) gives
$$D(t) = \sum_{K=0}^{\lfloor t - b \rfloor} \binom{K + d - 2}{d - 2} + D(t - b) = D(t - b) + \binom{\lfloor t - b \rfloor + d - 1}{d - 1},$$
by the hockey-stick identity (formalized in Lean 4 as `SphericalLunes.hockey_stick`).

For (b), we prove $D(t) \le F(t)/b$ for all $t \ge 0$ by induction on $n := \lfloor t/b \rfloor$. The base case $n = 0$ ($0 \le t < b$) is immediate since $D(t) = 0 \le F(t)/b$. Suppose the bound holds on $[0, nb)$ and let $t \in [nb, (n+1)b)$, so $t - b \in [(n-1)b, nb)$ satisfies $D(t - b) \le F(t - b)/b$. Putting $k := \lfloor t - b \rfloor \in \mathbb{Z}_{\ge 0}$, we have $t - b \ge k$ and $b \ge b_0(d)$. Applying Lemma \ref{lem.convex}(a) then Lemma \ref{lem.convex}(b) yields
$$\frac{F(t) - F(t - b)}{b} \ge \frac{F(k + b) - F(k)}{b} \ge \frac{F(k + b_0(d)) - F(k)}{b_0(d)} \ge \binom{k + d - 1}{d - 1}.$$
Adding this to $D(t - b) \le F(t - b)/b$ and applying part (a) gives $D(t) \le F(t)/b$, closing the induction. $\square$

# Proof of Theorem 1: Continuous-Angle Dirichlet Classification ($2 \le d \le 15$) {#sec.dirichlet-proof}

*Proof of Theorem \ref{thm.dirichlet}.* **Necessity.** Since $K = 0, m = 1$ gives the unique Dirichlet mode with $K + mb \le b$, we have $\lambda_1^D = b(b + d - 1)$ and $D(b) = 1$. If Dirichlet Pólya holds at $k = 1$, then $\lambda_1^D \ge W_{L_\alpha}(1) = (b\,d!)^{2/d}$, which raises to $F(b)/b \ge 1$. For $d = 2$, $F(b)/b = (b + 1)/2 \ge 1$ is equivalent to $b \ge 1 = b_0(2)$. For $d \ge 3$, Lemma \ref{lem.convex}(c) implies $F(b)/b \ge 1$ if and only if $b \ge b_0(d)$, i.e., $\alpha \le \alpha_*(d)$.

**Sufficiency for $d = 2$.** Here $b_0(2) = 1$, and at every integer $k \ge 0$,
$$\frac{F(k + 1) - F(k)}{1} = \frac{(k + 1)(k + 2) - k(k + 1)}{2} = k + 1 = \binom{k + 1}{1}$$
(verified in Lean 4 as `d2_exact_identity`). Lemma \ref{lem.shift}(b) yields $D(t) \le F(t)/b$ for all $t \ge 0$ and $b \ge 1$, and Lemma \ref{lem.weyl}(a) completes the case $d = 2$.

**Sufficiency for $3 \le d \le 15$.** Extending the integer-step telescoping secant reduction [FS26, Section 6.3, (6.15), Lemma 6.2] via Lemma \ref{lem.shift}(b) and Lemma \ref{lem.weyl}(a), it suffices to prove
$$\frac{F(k + b_0(d)) - F(k)}{b_0(d)} \ge \binom{k + d - 1}{d - 1}$$
for all integers $k \ge 0$. At $k = 0$, $F(0) = 0$ and $F(b_0(d)) = b_0(d)$, so the left-hand side equals $1 = \binom{d-1}{d-1}$.

For $k \ge 1$, write $k = 1 + x$ with $x \in \mathbb{Q}_{\ge 0}$, and let $\mathrm{lo}_d = p_d / q_d \in \mathbb{Q}$ be the explicit dyadic rational threshold listed in Table 1. Direct exact rational evaluation (verified in `code/verify_lunes.py` and in Lean 4 `lo_lt_b0_rat`) establishes
$$1 < \mathrm{lo}_d \qquad \text{and} \qquad \bigl[\mathrm{lo}_d(\mathrm{lo}_d + d - 1)\bigr]^d < (d!\,\mathrm{lo}_d)^2,$$
which proves $F(\mathrm{lo}_d) < \mathrm{lo}_d$ and hence $\mathrm{lo}_d < b_0(d)$ by Lemma \ref{lem.convex}(c). By Lemma \ref{lem.convex}(b),
$$\frac{F(k + b_0(d)) - F(k)}{b_0(d)} \ge \frac{F(k + \mathrm{lo}_d) - F(k)}{\mathrm{lo}_d},$$
so it suffices to prove $F(k + \mathrm{lo}_d) - F(k) \ge \mathrm{lo}_d \binom{k + d - 1}{d - 1}$ for all $k = 1 + x$, $x \ge 0$. Multiplying by $d! > 0$ and setting
$$A_d(x) := \bigl[(x + 1 + \mathrm{lo}_d)(x + \mathrm{lo}_d + d)\bigr]^d, \qquad B_d(x) := \bigl[(x + 1)(x + d)\bigr]^d,$$
$$C_d(x) := d\,\mathrm{lo}_d \prod_{j=1}^{d-1}(x + 1 + j),$$
the target inequality is $\sqrt{A_d(x)} - \sqrt{B_d(x)} \ge C_d(x)$. Following the polynomial squaring elimination of [FS26, Appendix B, pp. 41-43] (whose $H, J, \Theta$ at $R = 1 + x$ and $p = \mathrm{lo}_d$ correspond to $P_d, 2 C_d \sqrt{B_d}, T_d$), since $A_d(x), B_d(x), C_d(x) \ge 0$ for all $x \ge 0$, define the polynomials
$$P_d(x) := A_d(x) - B_d(x) - C_d(x)^2, \qquad T_d(x) := P_d(x)^2 - 4 B_d(x) C_d(x)^2.$$
If $P_d(x) \ge 0$ and $T_d(x) \ge 0$, then $(2 C_d(x) \sqrt{B_d(x)})^2 = 4 B_d(x) C_d(x)^2 \le P_d(x)^2$ gives $2 C_d(x) \sqrt{B_d(x)} \le P_d(x)$, whence $(\sqrt{B_d(x)} + C_d(x))^2 = B_d(x) + 2 C_d(x)\sqrt{B_d(x)} + C_d(x)^2 \le A_d(x)$ and $\sqrt{A_d(x)} - \sqrt{B_d(x)} \ge C_d(x)$ (formalized over ordered fields in Lean 4 as `sqrt_diff_ge_of_polys`).

Clearing the denominator $q_d$ converts $P_d(x)$ and $T_d(x)$ into integer polynomials $q_d^{2d} P_d(x)$ and $q_d^{4d} T_d(x)$ (`dirichletPolyPInt` and `dirichletPolyTInt`). Exhaustive exact rational verification in Lean 4 (`dirichlet_cert_all_d3_15`) certifies that every coefficient of $P_d(x)$ and $T_d(x)$ is nonnegative (`allNonnegInt`), while `code/verify_lunes.py` independently verifies that after trimming the cancelling leading $x^{2d}$ and $x^{4d}$ terms, $P_d(x)$ has exact degree $2d - 1$, $T_d(x)$ has exact degree $4d - 3$, and every coefficient through its actual degree is strictly positive for each $d \in \{3, \dots, 15\}$ (Table 1). Hence $P_d(x) \ge 0$ and $T_d(x) \ge 0$ for all $x \ge 0$, completing the proof of Theorem \ref{thm.dirichlet}. $\square$

| $d$ | $\mathrm{lo}_d$ | $b_0(d)$ | $\alpha_*(d)/\pi$ | $\deg P_d$ | $\min c(P_d)$ | $\min c(T_d)$ |
|---:|---:|---:|---:|---:|---:|---:|
| $2$ | n/a | $1.000000000$ | $1.000000000$ | n/a | exact secant equality | exact secant equality |
| $3$ | $9/8$ | $1.150850750$ | $0.868922404$ | $5$ | $6.750\times 10^{0}$ | $1.139\times 10^{1}$ |
| $4$ | $5/4$ | $1.298752430$ | $0.769969686$ | $7$ | $1.000\times 10^{1}$ | $7.500\times 10^{1}$ |
| $5$ | $11/8$ | $1.444054053$ | $0.692494854$ | $9$ | $1.375\times 10^{1}$ | $2.836\times 10^{2}$ |
| $6$ | $25/16$ | $1.587155221$ | $0.630058098$ | $11$ | $1.875\times 10^{1}$ | $9.888\times 10^{2}$ |
| $7$ | $27/16$ | $1.728407663$ | $0.578567210$ | $13$ | $2.362\times 10^{1}$ | $2.302\times 10^{3}$ |
| $8$ | $59/32$ | $1.868097577$ | $0.535303944$ | $15$ | $2.950\times 10^{1}$ | $5.140\times 10^{3}$ |
| $9$ | $2$ | $2.006453887$ | $0.498391718$ | $17$ | $3.600\times 10^{1}$ | $1.037\times 10^{4}$ |
| $10$ | $17/8$ | $2.143660150$ | $0.466491855$ | $19$ | $4.250\times 10^{1}$ | $1.829\times 10^{4}$ |
| $11$ | $145/64$ | $2.279864875$ | $0.438622486$ | $21$ | $4.984\times 10^{1}$ | $3.144\times 10^{4}$ |
| $12$ | $77/32$ | $2.415189531$ | $0.414046180$ | $23$ | $5.775\times 10^{1}$ | $5.159\times 10^{4}$ |
| $13$ | $163/64$ | $2.549734579$ | $0.392197685$ | $25$ | $6.622\times 10^{1}$ | $8.140\times 10^{4}$ |
| $14$ | $343/128$ | $2.683583990$ | $0.372635999$ | $27$ | $7.503\times 10^{1}$ | $1.229\times 10^{5}$ |
| $15$ | $721/256$ | $2.816808645$ | $0.355011691$ | $29$ | $8.449\times 10^{1}$ | $1.815\times 10^{5}$ |

: Exact dyadic lower bounds $\mathrm{lo}_d < b_0(d)$, rounded $b_0(d)$, critical angles $\alpha_*(d)/\pi$, and strictly positive minimum trimmed polynomial coefficients $\min c(P_d) > 0$ ($\deg = 2d-1$) and $\min c(T_d) > 0$ ($\deg = 4d-3$) for $3 \le d \le 15$, separated from the exact $d = 2$ secant identity (`results/verify_lunes.txt`, Lean 4 `d2_exact_identity` and `dirichlet_cert_all_d3_15`).

These certified polynomial lower bounds close the continuous-angle Dirichlet classification through dimension fifteen.

# Proof of Theorem 2: Exact Dimensional Break for All $d \ge 16$ {#sec.break-proof}

As observed in [FS26, Section 5, p. 27, Proposition 5.1, (5.5), Appendix B], the first-mode criterion does not always control higher eigenvalue clusters: in the integer dihedral family, $d = 24, p = 4$ satisfies the first-mode test yet fails at the second cluster, and the linear threshold $c(1+c) = e^{-2}$ already governs the first-mode obstruction. Theorem \ref{thm.break} determines the earliest continuous onset of this failure at $d = 16$ (consistent with integer $p = 3$ still passing at $d = 16$) and proves persistence at $\alpha_*(d)$ for every $d \ge 16$.

*Proof of Theorem \ref{thm.break}.* Fix $d \ge 16$ and set $b = b_0(d)$. By Lemma \ref{lem.convex}(c), $b_0(d) > 1$, so $b_0(d) + 1 < 2 b_0(d)$. Consequently, the pairs $(K, m) \in \mathbb{Z}_{\ge 0} \times \mathbb{Z}_{\ge 1}$ with $K + m b_0(d) \le b_0(d) + 1$ all have $m = 1$ and $K \in \{0, 1\}$, yielding the exact inclusive count
$$D(b_0(d) + 1) = \binom{d - 2}{d - 2} + \binom{1 + d - 2}{d - 2} = 1 + (d - 1) = d$$
(attained at the second cluster $k = d$, since $K=0, m=1$ gives $k=1$ and $K=1, m=1$ has multiplicity $d - 1$ spanning indices $k = 2, \dots, d$). Because $F(b_0(d)) = b_0(d)$, the Weyl ratio at $t = b_0(d) + 1$ is
$$R(d) := \frac{F(b_0(d) + 1)}{b_0(d)} = \frac{F(b_0(d) + 1)}{F(b_0(d))} = \left[\left(1 + \frac{1}{b_0(d)}\right)\left(1 + \frac{1}{b_0(d) + d - 1}\right)\right]^{d/2}.$$
We prove $R(d) < d$ for every $d \ge 16$ in two complementary regimes.

**Regime 1: Exact rational certificates for $16 \le d \le 31$.** For each integer $16 \le d \le 31$, let $(\mathrm{lo}_d, \mathrm{hi}_d) = (p_d/q_d, r_d/s_d)$ be the dyadic rational pair in Table 2. Exact integer and rational verification (`code/verify_lunes.py` and Lean 4 `break_cert_all_16_31`) certifies
$$1 < \mathrm{lo}_d < \mathrm{hi}_d, \qquad \bigl[\mathrm{lo}_d(\mathrm{lo}_d + d - 1)\bigr]^d < (d!\,\mathrm{lo}_d)^2, \qquad (d!\,\mathrm{hi}_d)^2 < \bigl[\mathrm{hi}_d(\mathrm{hi}_d + d - 1)\bigr]^d,$$
so $\mathrm{lo}_d < b_0(d) < \mathrm{hi}_d$ by Lemma \ref{lem.convex}(c), and simultaneously certifies
$$\bigl[(\mathrm{hi}_d + 1)(\mathrm{hi}_d + d)\bigr]^d < (d \cdot d!\,\mathrm{lo}_d)^2.$$
Taking positive square roots and dividing by $d! > 0$ gives $F(b_0(d) + 1) < F(\mathrm{hi}_d + 1) < d\,\mathrm{lo}_d < d\,b_0(d)$, hence $R(d) < d$. At $d = 16$, $12081/4096 < b_0(16) < 6043/2048$, giving the certified outward-rounded upper bound $R(16)/16 < 0.999757159 < 1$ (60-digit value $0.9967874119\ldots$).

**Regime 2: Uniform analytic proof for all $d \ge 32$.** Put $c := 3/25$ and $z(d) := c\,d + 1 = \frac{3}{25}d + 1$. Note the exact identities $z(d) + d - 1 = (1 + c)d = \frac{28}{25}d$ and $c(1 + c) = 84/625$. Using Robbins' lower bound $d! > \sqrt{2\pi d}\,(d/e)^d$ with strictly positive remainder [Rob55, Eqs. (1)-(2)] and $(1 + u)^{d/2} < \exp(d u / 2)$ for $u > 0$, we obtain for every $d \ge 32$:
$$\frac{F(z(d))}{z(d)} = \frac{z(d)^{d/2 - 1} [(1+c)d]^{d/2}}{d!} = \frac{(1 + \frac{1}{cd})^{d/2} [c(1+c)]^{d/2} d^d}{z(d)\,d!} < \frac{\exp(1/(2c))}{z(d)\sqrt{2\pi d}} \left(\frac{84\,e^2}{625}\right)^{d/2}.$$
To bound $\exp(x)$ by exact rationals without uncertified decimals, observe that for $0 < x < 17$ the Taylor tail after degree $15$ is bounded by the geometric series $\sum_{k=0}^{15} x^k/k! + x^{16}/\bigl(16!\,(1 - x/17)\bigr)$. Evaluating at $x = 2$ and $x = 1/(2c) = 25/6$ (verified in `code/verify_lunes.py` and Lean 4 `d32_exp2_bound`, `d32_exp25_6_bound`) yields
$$e^2 < \frac{37}{5} < \frac{625}{84} \qquad \text{and} \qquad e^{25/6} < 65 < \frac{121}{25}\sqrt{64 \cdot 3} < \frac{121}{25}\sqrt{64\pi} = z(32)\sqrt{64\pi}$$
(using $\pi > 3$). Since $84\,e^2/625 < 1$ and $z(d)\sqrt{2\pi d}$ increases with $d \ge 32$, we have $F(z(d))/z(d) < 1$ and therefore $b_0(d) > z(d) = \frac{3}{25} d + 1$ for every $d \ge 32$ by Lemma \ref{lem.convex}(c).

Consequently, for all $d \ge 32$, $1/b_0(d) < 1/z(d) \le 1/z(32) = 25/121$ and $b_0(d) + d - 1 > (1+c)d = \frac{28}{25} d$. Set $a := 47/100$. On the interval $0 \le u \le 25/121$, the derivative of $\frac{u}{1 + au} - \ln(1 + u)$ equals
$$\frac{1}{(1+au)^2} - \frac{1}{1+u} = \frac{u(1 - 2a - a^2 u)}{(1+au)^2(1+u)},$$
where $1 - 2a - a^2 u \ge 1 - \frac{94}{100} - \frac{2209}{10000}\cdot\frac{25}{121} = \frac{139}{9680} > 0$ (Lean 4 `d32_pade_deriv_pos`). Since the difference vanishes at $u = 0$, we obtain $\ln(1 + u) \le \frac{u}{1 + au}$ for all $u \in [0, 25/121]$. Applying this upper bound to $u = 1/b_0(d) < 1/z(d)$ (so $\frac{u}{1+au} = \frac{1}{b_0(d) + a} < \frac{1}{w(d)}$ with $w(d) := \frac{3}{25}d + \frac{147}{100}$) and applying $\ln(1 + v) < v$ to $v = 1/(b_0(d) + d - 1) < \frac{25}{28d}$ gives
$$\ln\frac{R(d)}{d} = \frac{d}{2}\Bigl[\ln\Bigl(1 + \frac{1}{b_0(d)}\Bigr) + \ln\Bigl(1 + \frac{1}{b_0(d) + d - 1}\Bigr)\Bigr] - \ln d < H(d) := \frac{d}{2 w(d)} + \frac{25}{56} - \ln d.$$
Differentiating $H(d)$ on $[32, \infty)$ yields
$$H'(d) = \frac{147/100}{2 w(d)^2} - \frac{1}{d} = -\frac{w(d)^2 - \frac{147}{200}d}{d\,w(d)^2}.$$
Writing $d = 32 + s$ with $s \ge 0$, direct expansion (Lean 4 `d32_H_deriv_pos`) gives
$$w(d)^2 - \frac{147}{200}d = \frac{46761}{10000} + \frac{2697}{5000}s + \frac{9}{625}s^2 > 0,$$
so $H'(d) < 0$ for all $d \ge 32$ and $H$ is strictly decreasing on $[32, \infty)$. At $d = 32$, $w(32) = 531/100$, and retaining the first three terms of $\ln 32 = 5\ln 2 = 10\,\mathrm{atanh}(1/3)$ gives (Lean 4 `d32_H_at32_bound`)
$$\frac{32}{2 w(32)} + \frac{25}{56} = \frac{102875}{29736} < \frac{842}{243} = 10\Bigl(\frac{1}{3} + \frac{1}{3\cdot 27} + \frac{1}{5\cdot 243}\Bigr) < \ln 32,$$
whence $H(32) < 0$. Thus $\ln(R(d)/d) < H(d) \le H(32) < 0$, so $R(d) < d$ for every integer $d \ge 32$.

In both regimes, $D(b_0(d) + 1) = d > F(b_0(d) + 1)/b_0(d)$ yields $\lambda_d^D(L_{\alpha_*(d)}) < W_{L_{\alpha_*(d)}}(d)$ by Lemma \ref{lem.weyl}(a), whereas $F(b_0(d)) = b_0(d)$ gives $\lambda_1^D(L_{\alpha_*(d)}) = W_{L_{\alpha_*(d)}}(1)$. For $b > b_0(d) > 1$, we still have $b + 1 < 2b$ and hence $D(b + 1) = d$. By continuity of $b \mapsto F(b + 1)/b$ at $b_0(d)$ and strict monotonicity of $b \mapsto F(b)/b$, there exists $\varepsilon_d > 0$ such that $F(b + 1)/b < d$ and $F(b)/b > 1$ for all $b \in (b_0(d), b_0(d) + \varepsilon_d)$, giving the stated interval $(\alpha_*(d) - \delta_d, \alpha_*(d)]$ with $\delta_d = \alpha_*(d) - \pi/(b_0(d) + \varepsilon_d) > 0$. $\square$

| $d$ | $\mathrm{lo}_d$ | $\mathrm{hi}_d$ | $b_0(d)$ | Bound $R_{\mathrm{hi}}/d$ | $R(d)/d$ |
|---:|---:|---:|---:|---:|---:|
| $16$ | $12081/4096$ | $6043/2048$ | $2.949468918$ | $0.999757159$ | $0.996787412$ |
| $17$ | $1577/512$ | $3159/1024$ | $3.081616657$ | $0.998668786$ | $0.989843379$ |
| $18$ | $821/256$ | $1647/512$ | $3.213296730$ | $0.993678246$ | $0.982895986$ |
| $19$ | $107/32$ | $1717/512$ | $3.344548228$ | $0.999273665$ | $0.975929001$ |
| $20$ | $443/128$ | $891/256$ | $3.475405424$ | $0.986174534$ | $0.968935271$ |
| $24$ | $127/32$ | $513/128$ | $3.995447201$ | $0.980745555$ | $0.940717191$ |
| $28$ | $71/16$ | $289/64$ | $4.511085475$ | $0.940109643$ | $0.912390438$ |
| $31$ | $19/4$ | $157/32$ | $4.895525944$ | $0.949274926$ | $0.891336636$ |

: Representative exact rational enclosures $(\mathrm{lo}_d, \mathrm{hi}_d)$, rounded $b_0(d)$, certified outward-rounded upper bounds $R_{\mathrm{hi}}/d < 1$, and $R(d)/d = F(b_0+1)/(d b_0)$ for $16 \le d \le 31$ (`results/verify_lunes.txt`, Lean 4 `break_cert_all_16_31`; all 16 dimensions $16 \le d \le 31$ are certified).

In contrast to this Dirichlet break above dimension $15$, the Neumann problem obeys Pólya's inequality across every dimension and angle.

# Proof of Theorem 3: Universal Neumann Pólya {#sec.neumann-proof}

*Proof of Theorem \ref{thm.neumann}.* Fix any integer $d \ge 2$ and any $\alpha \in (0, 2\pi]$, so $b = \pi/\alpha \ge 1/2$. By Lemma \ref{lem.weyl}(b), it suffices to show $N_<^N(t) \ge F(t)/b$ for every real $t > 0$.

For each integer $K$ with $0 \le K < t$, the integers $m \ge 0$ satisfying $K + mb < t$ are precisely $0 \le m < (t - K)/b$, of which there are $\lceil (t - K)/b \rceil$ in number. Since $\lceil u \rceil \ge u$ for every $u > 0$,
$$N_<^N(t) = \sum_{0 \le K < t} \binom{K + d - 2}{d - 2} \left\lceil \frac{t - K}{b} \right\rceil \ge \frac{S(t)}{b}, \qquad S(t) := \sum_{0 \le K < t} \binom{K + d - 2}{d - 2}(t - K).$$
Observe that $S(t)$ is continuous and piecewise linear on $[0, \infty)$, because on each open interval $(n, n+1)$ ($n \in \mathbb{Z}_{\ge 0}$) the index set $0 \le K < t$ is fixed as $\{0, \dots, n\}$ and the $K = n$ term vanishes at $t = n$.

At every integer $n \in \mathbb{Z}_{\ge 0}$, reversing the order of summation and applying the hockey-stick identity gives
$$S(n) = \sum_{K=0}^{n-1} \binom{K + d - 2}{d - 2} \sum_{j=K}^{n-1} 1 = \sum_{j=0}^{n-1} \sum_{K=0}^{j} \binom{K + d - 2}{d - 2} = \sum_{j=0}^{n-1} \binom{j + d - 1}{d - 1} = \binom{n + d - 1}{d}$$
(with $S(0) = 0 = \binom{d-1}{d}$; formalized in Lean 4 as `neumann_S_eq_binom`). Now compare $(d!\,S(n))^2$ with $(d!\,F(n))^2 = [n(n + d - 1)]^d$ by the factor-pairing argument of Freitas, Mao, and Salavessa [FMS25, Theorem D and Lemma A.1, (A.2), pp. 1039ff.] (which holds for positive real arguments with equality in dimension $2$, and cites earlier hemisphere cases of Bérard and Besson), pairing the $d$ descending factors of $d!\,\binom{n+d-1}{d} = \prod_{j=0}^{d-1}(n + d - 1 - j)$ with the $d$ ascending factors $\prod_{j=0}^{d-1}(n + j)$:
$$\Bigl[d!\,\binom{n + d - 1}{d}\Bigr]^2 = \prod_{j=0}^{d-1} (n + j)(n + d - 1 - j).$$
For every $0 \le j \le d - 1$,
$$(n + j)(n + d - 1 - j) - n(n + d - 1) = j(d - 1 - j) \ge 0,$$
so multiplying over $j = 0, \dots, d - 1$ yields
$$[d!\,S(n)]^2 \ge [n(n + d - 1)]^d = [d!\,F(n)]^2$$
(formalized in Lean 4 as `factor_pairing` and `neumann_factor_pairing_bound`). Taking nonnegative square roots proves $S(n) \ge F(n)$ for every integer $n \ge 0$.

Finally, for any real $t > 0$, let $n = \lfloor t \rfloor \in \mathbb{Z}_{\ge 0}$ and write $t = (1 - \theta) n + \theta (n + 1)$ with $\theta \in [0, 1)$. Since $S$ is affine on $[n, n+1]$ and $F$ is convex on $[0, \infty)$ by Lemma \ref{lem.convex},
$$S(t) = (1 - \theta) S(n) + \theta S(n+1) \ge (1 - \theta) F(n) + \theta F(n+1) \ge F(t).$$
Therefore $N_<^N(t) \ge S(t)/b \ge F(t)/b$ for all $t > 0$, and Lemma \ref{lem.weyl}(b) concludes the proof of Theorem \ref{thm.neumann}. $\square$

Explicit spectral enumerations confirm both Theorems \ref{thm.dirichlet}--\ref{thm.neumann} across representative dimensions and opening angles (Figure \ref{fig.ratios}).

![Normalized eigenvalue ratios for spherical lunes. Panel (a) displays Dirichlet ratios $\lambda_k^D/W_{L_{\alpha_*}}(k)$ at the first-mode threshold $\alpha = \alpha_*(d)$ for $d \in \{3, 8, 15, 16\}$: all remain $\ge 1$ for $d \le 15$, whereas $d = 16$ dips strictly below unity at $k = 16$ ($\lambda_{16}^D/W_{L_{\alpha_*}}(16) \approx 0.999598 < 1$). Panel (b) displays Neumann ratios $\mu_k^N/W_{L_\alpha}(k-1)$ for $k \ge 2$ across dimensions $d \in \{2, 4, 8, 16\}$ and angles including $\alpha = \pi/2, \pi, 2\pi$, confirming $\mu_k^N \le W_{L_\alpha}(k-1)$ universally.](figures/fig2_dirichlet_vs_neumann.pdf){#fig.ratios}

<!-- audio-description
Two-panel vector plot of normalized eigenvalue ratios. Panel (a) plots Dirichlet ratios lambda_k^D / W_{L_{alpha_*}}(k) against k = 1..60 for d = 3, 8, 15, 16: d = 3, 8, 15 stay at or above the dashed line 1.0 everywhere, while d = 16 drops strictly below 1.0 at k = 16 (0.999598 < 1). Panel (b) plots Neumann ratios mu_k^N / W_{L_alpha}(k-1) for k = 2..100 across (d=2, alpha=pi), (d=2, alpha=2pi), (d=4, alpha=2pi), (d=8, alpha=pi/2), and (d=16, alpha=2pi), all bounded at or below 1.0.
-->

As shown in Figure \ref{fig.ratios}, Dirichlet eigenvalue ratios at $\alpha = \alpha_*(d)$ remain $\ge 1$ for $d \le 15$ and dip below $1$ at $k = 16$ for $d = 16$, while Neumann eigenvalue ratios $\mu_k^N/W_{L_\alpha}(k-1)$ remain $\le 1$ across every tested dimension and opening angle including the slit sphere $\alpha = 2\pi$.

# Verification and scope {#sec.verify}

## Lean 4 formalization and exact Python cross-checks {#sec.lean}

All finite rational certificates, algebraic square-root eliminations over ordered fields, rational tail bounds, and combinatorial Neumann bounds are formalized in the standalone zero-`sorry` Lean 4.36.0 library `lean/SphericalLunes/` (zero Mathlib dependencies, zero `native_decide`), compiled and verified with `lake build`, `lake env lean AxiomsCheck.lean`, and `lake env leanchecker SphericalLunes` (`results/lean_check.txt`, exit code 0). Every audited declaration depends solely on the three standard Lean axioms `[propext, Classical.choice, Quot.sound]`:

- `Basic.lean`: ordered-field prelude, `sqrt_diff_ge_of_polys`, dense `List Int` polynomial algebra (`polyEvalInt_add`, `polyEvalInt_sub`, `polyEvalInt_mul`, `polyEvalInt_pow`), and nonnegativity transfer (`polyEvalInt_nonneg_of_allNonneg`).
- `Neumann.lean`: `hockey_stick`, `neumann_S_eq_binom`, `factor_pairing`, and `neumann_factor_pairing_bound` for all $d \ge 2$ and $n \ge 0$.
- `DirichletCertificates.lean`: `d2_exact_identity`, `lo_lt_b0_rat`, `dirichlet_cert_all_d3_15`, and `dirichlet_secant_certified_d3_15` certifying integer coefficient nonnegativity (`allNonnegInt`) of $P_d(x)$ and $T_d(x)$ for $3 \le d \le 15$, while `code/verify_lunes.py` checks strict positivity through the trimmed degrees $2d - 1$ and $4d - 3$. (Because the Lean secant-witness lemmas require rational square-root witnesses `yA, yB : Rat` whereas $B_d(x)$ need not be a rational square, for example $B_3(0) = 27$, the transfer from the unconditionally certified polynomials to real square roots $\sqrt{A_d} - \sqrt{B_d} \ge C_d$ is carried out over $\mathbb{R}$ in Section \ref{sec.dirichlet-proof}.)
- `DimensionBreak.lean`: `break_cert_all_16_31` certifying $(\mathrm{lo}_d, \mathrm{hi}_d)$ and $F(\mathrm{hi}_d + 1) < d\,\mathrm{lo}_d$ for $16 \le d \le 31$, plus `d32_c_bound`, `d32_exp2_bound`, `d32_exp25_6_bound`, `d32_pade_deriv_pos`, `d32_H_deriv_pos`, and `d32_H_at32_bound` for the rational tail constants in the $d \ge 32$ regime.
- `Assembly.lean`: `dirichlet_master_d2`, `dirichlet_master_d3_15`, `dimension_break_master`, and `neumann_master`.

The standalone script `code/verify_lunes.py` separates pure exact `fractions.Fraction` verification (`--exact`, `results/verify_lunes.txt`) from 60-digit `mpmath` numerical cross-checks (`--mpmath`, `results/verify_mpmath.txt`), while `--sabotage` runs the $d = 15$ and $d = 16$ positive controls together with six exact negative tests separately (`results/verify_sabotage.txt`). Exact mode verifies the $d = 2$ secant identity, all trimmed polynomial degrees and strict coefficient positivity ($3 \le d \le 15$), all rational enclosures ($16 \le d \le 31$), all rational tail constants ($d \ge 32$), and the Neumann identities ($2 \le d \le 30$, $0 \le n \le 40$). Numerical mode checks the $u = 1/10$ regression, $H(d) < 0$ at sample dimensions $d \in \{32, 50, 100, 1000\}$, 60-digit root finding (including the $d = 16, k = 16$ dip ratio $0.99959786\ldots < 1$), and direct eigenvalue enumerations (up to $4{,}788{,}918$ Dirichlet eigenvalues in $d = 15$ and $980{,}628$ Neumann eigenvalues in $d = 16$, zero violations). The analytic continuum bridges (form-domain separation of variables, convexity of $F$ via $F''(t) > 0$, real square-root transfer, Robbins' Stirling inequality, and the $H(d)$ derivative bound) are proved in full in Sections \ref{sec.setup}--\ref{sec.neumann-proof} and inventoried in `PROVENANCE.md`.

## Scope and boundaries {#sec.scope}

The theorems apply specifically to azimuthal spherical lunes $L_\alpha = \{\phi \in (0, \alpha)\} \subset \mathbb{S}^d$ ($d \ge 2$, $\alpha \in (0, 2\pi]$) with pure Dirichlet or pure Neumann boundary conditions on the two meridian boundary hemispheres (interpreted as two independent cut faces with zero value or zero normal derivative at $\alpha = 2\pi$). Robin boundary conditions, spherical triangles or higher-codimension dihedral sectors with multiple independent angle parameters, and the full structure of the Dirichlet Pólya admissible angle subset of $(0, \alpha_*(d))$ in dimensions $d \ge 16$ lie outside the scope of the present paper.

# Code and data availability {#sec.data}

The code and data are archived at https://github.com/mik-tf/spherical-lune-polya-dimension-15 (DOI: 10.5281/zenodo.25774930). All verification scripts (`code/verify_lunes.py`), figure generation scripts (`figures/make_figures.py`), standalone Lean 4.36.0 source files (`lean/`), archived check outputs (`results/verify_lunes.txt`, `results/verify_mpmath.txt`, `results/verify_sabotage.txt`, `results/lean_check.txt`, `results/boundary_scan.txt`, `results/SHA256SUMS`), and the plain-language companion introduction (`intro/intro.md`) accompany this manuscript in the repository.

# Acknowledgements {#sec.ack}

We are grateful to Pedro Freitas and Isabel Salavessa for their work *Spherical $n$-lunes: billiards and eigenvalues* [FS26] and their earlier factor-pairing work with Jing Mao [FMS25], to J. S. Dowker for [Dow11], and to George Pólya's foundational eigenvalue-counting inequalities [Pol54; Pol61], on which this classification builds.

# Use of AI {#sec.ai}

Gemini (Google), ChatGPT (OpenAI) and Qwen (Alibaba) were used in December 2026, under the author's direction, for drafting, Lean 4 formalization, figures and independent review.

# References {#sec.references}

- **[Bau26]** M. Baur, *Exact eigenvalue counts for the disk*, arXiv:2611.38739 (2026).
- **[Dow11]** J. S. Dowker, *Spherical Casimir pistons*, Class. Quantum Grav. **28** (2011), 155018, doi:10.1088/0264-9381/28/15/155018, arXiv:1102.1946.
- **[FLPS23]** N. Filonov, M. Levitin, I. Polterovich, D. A. Sher, *Pólya's conjecture for Euclidean balls*, Invent. Math. **234** (2023), no. 1, 129-169, doi:10.1007/s00222-023-01198-1, arXiv:2203.07696.
- **[FLPS26]** N. Filonov, M. Levitin, I. Polterovich, D. A. Sher, *Pólya's conjecture for Dirichlet eigenvalues of annuli*, J. London Math. Soc. (2026), doi:10.1112/jlms.70425.
- **[FMS25]** P. Freitas, J. Mao, I. Salavessa, *Pólya-type inequalities on spheres and hemispheres*, Ann. Inst. Fourier (Grenoble) **75** (2025), no. 3, 979-1051, doi:10.5802/aif.3657.
- **[FS26]** P. Freitas, I. Salavessa, *Spherical n-lunes: billiards and eigenvalues*, arXiv:2608.09557 (2026).
- **[Goe26]** D. Goel, *Pólya's (1954) Drum Conjecture Holds for Every Solid Stacked from Round Disks, Including Every 3D Ellipsoid*, doi:10.5281/zenodo.25678648 (2026).
- **[Li26a]** Y. Li, *Pólya's conjecture for Dirichlet eigenvalues of spherical shells and Aharonov-Bohm annuli*, arXiv:2610.27707 (2026).
- **[Li26b]** Y. Li, *Pólya's conjecture for Neumann eigenvalues of spherical shells*, arXiv:2610.31464 (2026).
- **[Per26a]** M. Perreault, *The Sharp Pólya Radius for Geodesic Caps: Dirichlet and Neumann on the Two-Sphere, Dirichlet on the Three-Sphere*, doi:10.5281/zenodo.25571429 (2026).
- **[Per26b]** M. Perreault, *Sharp Neumann Pólya Radii, Equatorial Trapping, and Dimensional Phase Transitions on Geodesic Spherical Caps*, doi:10.5281/zenodo.25645555 (2026).
- **[Pol54]** G. Pólya, *Mathematics and Plausible Reasoning*, Vol. I-II, Princeton University Press, 1954.
- **[Pol61]** G. Pólya, *On the eigenvalues of vibrating membranes*, Proc. London Math. Soc. (3) **11** (1961), 419-433, doi:10.1112/plms/s3-11.1.419.
- **[Rob55]** H. Robbins, *A remark on Stirling's formula*, Amer. Math. Monthly **62** (1955), no. 1, 26-29.
