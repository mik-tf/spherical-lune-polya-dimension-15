---
title: "Wedges on High-Dimensional Spheres: Why Pólya's Rule Breaks at Dimension 16"
author: "Michaël Perreault"
description: "A plain-English introduction to the continuous-angle Pólya classification on spherical lunes: why the lowest vibration governs all Dirichlet frequencies through dimension 15, why that rule snaps at dimension 16, and why Neumann vibrations obey Pólya's bound in every dimension and angle."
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
header_title: "Wedges on high-dimensional spheres"
header-includes:
  - |
    ```{=latex}
    \usepackage{float}\floatplacement{figure}{H}
    ```
---

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

**Abstract.** Cut an orange-slice wedge of opening angle $\alpha$ out of a round sphere in $d$ dimensions. In 1954 George Pólya conjectured a clean rule in the plane connecting the vibrational tones of a shape to its area, later studied in all dimensions using volume: at each tone index, clamped (Dirichlet) frequencies should sit at or above a smooth volume benchmark, while free-edge (Neumann) frequencies should sit at or below it. This plain-English companion introduces a sharp classification on clamped spherical wedges in dimensions $2$ through $15$, an exact dimensional break starting at dimension $16$, and a universal theorem for free-edge wedges. With clamped edges, the lowest tone alone decides the entire infinite list of frequencies in dimensions $2$ through $15$, giving an exact critical angle $\alpha_*(d)$. Yet in dimension $16$ and every higher dimension, that first-tone rule breaks at the $d$-th tone. With free edges, by contrast, Pólya's rule holds universally for every dimension $d \ge 2$ and every angle from a thin sliver all the way to a sphere slit open along a meridian ($\alpha = 2\pi$).

**Keywords.** Pólya's conjecture, spherical lune, vibrating spheres, dimensional phase transition, Weyl law.

**MSC 2020.** 35P15 (primary); 35P20, 58J50, 35J05 (secondary).

*Version 1.0.1, 2026-12-30. DOI: [10.5281/zenodo.25774930](https://doi.org/10.5281/zenodo.25774930). Preprint. CC BY 4.0.*

# Slices of a sphere {#sec.slices}

Picture a beach ball in three-dimensional space (its surface is the two-dimensional sphere $\mathbb{S}^2$). Draw two semicircles from the North Pole to the South Pole meeting at an angle $\alpha$, like the skin of an orange wedge. That region is a *spherical lune*, denoted $L_\alpha$. The same construction works on a higher-dimensional sphere $\mathbb{S}^d$ for any $d \ge 2$: two flat meridian boundaries meet at opening angle $\alpha \in (0, 2\pi]$.

Imagine this spherical wedge as a curved drumhead. How does it vibrate? Depending on what happens along its two meridian edges, there are two classic choices:

- **Clamped edges (Dirichlet):** the skin is pinned at zero along both edges, so waves must vanish there.
- **Free edges (Neumann):** the skin slides freely with zero normal slope along both edges, including the extreme case $\alpha = 2\pi$ where the sphere is cut open along a single meridian seam with independent conditions on each face.

In 1911 Hermann Weyl proved that at very high pitches, the number of tones up to energy $\Lambda$ grows at a rate proportional to the volume of the shape. In 1954 George Pólya formulated the planar conjecture and in 1961 proved it for plane-covering shapes [Pol54; Pol61]; in higher dimensions the natural analogue requires clamped tones to sit at or above Weyl's curve ($\lambda_k^D \ge W(k)$) and free-edge tones to sit at or below it ($\mu_k^N \le W(k-1)$). Pólya's rule is notoriously subtle on curved spaces and has recently been resolved on Dirichlet Euclidean balls and the Neumann disk (as well as planar sectors) [FLPS23], Dirichlet planar annuli [FLPS26], and dihedral spherical wedges $\pi/p$ for integers $p$ above dimension-dependent thresholds through dimension $50$ (together with high-energy irrational openings below $\pi$) [FS26].

![Geometry of an azimuthal spherical lune and its spectral phase diagram. Panel (a) sketches a lune $L_\alpha$ bounded by two meridian arcs meeting at opening angle $\alpha$ between the poles. Panel (b) contrasts the universal Neumann regime (holding across every dimension $d \ge 2$ and every opening angle $0 < \alpha \le 2\pi$) with the Dirichlet first-mode threshold $\alpha_*(d)/\pi$, where the lowest-tone criterion holds through dimension $15$ and breaks at dimension $16$.](figures/fig1_lune_geometry_and_threshold.pdf){#fig.intro}

The phase diagram in Figure \ref{fig.intro} previews both regimes before we turn to the clamped spectrum.

<!-- audio-description
Two-panel figure. Panel (a) shows a sphere with North and South poles, a dashed equator, and a shaded blue spherical lune L_alpha between two meridian curves meeting at opening angle alpha. Panel (b) plots opening angle ratio alpha/pi versus sphere dimension d from 2 to 20, showing a horizontal green dash-dot line at 2.0 indicating Neumann Polya holds everywhere, and a descending blue curve alpha_*(d)/pi crossing a vertical dashed boundary between d = 15 and d = 16 labeled first-mode break.
-->

# When the lowest tone rules everything {#sec.first}

On a curved sphere, a very wide clamped lune cannot satisfy Dirichlet Pólya: along a two-sphere slit open from pole to pole ($\alpha$ near $2\pi$), clamping along the fixed meridian seam forces the lowest tone down toward $3/4$, strictly below Weyl's benchmark $1$ (and distinct from both $0$ and $2$ on the uncut sphere), which violates Pólya's rule. As you narrow the wedge $\alpha$, the clamped walls squeeze the lowest vibration higher until, at a unique critical angle $\alpha_*(d)$, the very first tone $\lambda_1^D$ matches Weyl's threshold $W(1)$ with exact equality.

On the two-sphere ($d = 2$), that critical angle is the hemisphere $\alpha_*(2) = \pi$. In three dimensions ($d = 3$), it shrinks to $\alpha_*(3) \approx 0.8689\,\pi$; by dimension $15$, it is $\alpha_*(15) \approx 0.3550\,\pi$. Because a lune's tones form a clean shifted ladder governed by $b = \pi/\alpha$, one might hope that once the first tone clears Weyl's curve ($\alpha \le \alpha_*(d)$), every higher tone clears it automatically.

# Why dimension 16 breaks {#sec.break}

Our first two main theorems show that this hope is true all the way through dimension $15$, and false starting right at dimension $16$:

- **Dimensions $2$ through $15$:** Dirichlet Pólya holds for every single eigenvalue $k \ge 1$ if and only if $\alpha \le \alpha_*(d)$.
- **Dimension $16$ and every higher dimension:** At the exact first-tone angle $\alpha = \alpha_*(d)$, the very first tone sits right on Weyl's line, yet the second cluster of tones (index $k = d$) drops strictly below it!

Why does this happen? When $b_0(d) = \pi/\alpha_*(d) > 1$, the second-lowest energy level comes not from doubling the azimuthal frequency ($2b_0$), which sits higher, but from keeping the lowest azimuthal slice ($1 \cdot b_0$) and adding one unit of polar oscillation along the codimension-$2$ hinge. That second cluster carries $d - 1$ degenerate modes, jumping the cumulative count from $1$ straight to $d$. In dimensions $3$ to $15$, Weyl's volume curve grows fast enough between $b_0$ and $b_0 + 1$ to stay above $d$. Between $d = 15$ and $d = 16$, the ratio drops from $1.003758$ to $0.996787$, and the $(d-1)$-fold degenerate second cluster brings the cumulative count to $d$ and overtakes Weyl's count forever.

# Why free edges always win {#sec.neumann}

For free (Neumann) edges, the opposite happens: every dimension $d \ge 2$ and every opening angle $\alpha \in (0, 2\pi]$ satisfies Pólya's bound $\mu_k^N \le W(k-1)$ for all $k \ge 2$, with no dimensional transition at all. Even a sphere slit open along a single meridian ($\alpha = 2\pi$, where $b = 1/2$ introduces half-integer azimuthal modes) obeys the inequality at every pitch.

The proof needs no heavy machinery. Counting tones strictly below energy $t(t+d-1)$ and replacing integer ceilings $\lceil (t-K)/b \rceil$ by $(t-K)/b$ bounds the spectral count from below by a continuous piecewise-linear function $S(t)/b$. At integer steps $t = n$, $S(n)$ collapses via a telescoping sum to the binomial coefficient $\binom{n+d-1}{d}$. Pairing opposite factors $(n+j)(n+d-1-j) \ge n(n+d-1)$ following Freitas, Mao, and Salavessa [FMS25] shows $S(n) \ge F(n)$, and convexity of $F$ fills in all real energies between integers.

# How the proof is checked {#sec.checked}

Rather than scanning floating-point grids, the finite core of the proof rests on exact algebra while the analytic continuum bridges are proved in prose in the main manuscript. For dimensions $3$ through $15$, verifying that every coefficient of two explicit polynomials $P_d(x)$ and $T_d(x) = P_d(x)^2 - 4 B_d(x) C_d(x)^2$ in $x = k - 1$ is nonnegative (and strictly positive in Python through the trimmed degrees $2d-1$ and $4d-3$) certifies all infinitely many eigenvalues at once. These polynomial coefficient checks, the exact rational enclosures for dimensions $16$ through $31$, the rational tail constants for $d \ge 32$, and the universal Neumann factor-pairing identities are checked without gaps in a standalone Lean 4 library (`lean/SphericalLunes/`), alongside an independent exact-rational and 60-digit `mpmath` verification script (`code/verify_lunes.py`).

# Scope {#sec.scope}

These results cover azimuthal spherical lunes $L_\alpha \subset \mathbb{S}^d$ ($d \ge 2$, $\alpha \in (0, 2\pi]$) with pure Dirichlet or pure Neumann boundary conditions. Mixed or Robin conditions, general spherical triangles, and determining the full Dirichlet Pólya admissible angle subset below $\alpha_*(d)$ in dimensions $d \ge 16$ remain outside the scope of this work.

# Acknowledgements {#sec.ack}

We are grateful to Pedro Freitas and Isabel Salavessa, whose study of spherical $n$-lunes [FS26] and earlier work with Jing Mao [FMS25], along with George Pólya's foundational eigenvalue inequalities [Pol54; Pol61], laid the groundwork for this study.

# Use of AI {#sec.ai}

Gemini (Google), ChatGPT (OpenAI) and Qwen (Alibaba) were used in December 2026, under the author's direction, for drafting, figures and checks.

# Read the research paper {#sec.read}

The full proofs, exact polynomial certificates, rational enclosures, and Lean 4 formalization appear in the accompanying research paper *Continuous-Angle Spherical Lune Pólya Classification Through Dimension 15 and Universal Neumann Pólya* (`paper.md`).

# References {#sec.references}

- **[FLPS23]** N. Filonov, M. Levitin, I. Polterovich, D. A. Sher, *Pólya's conjecture for Euclidean balls*, Invent. Math. **234** (2023), no. 1, 129-169, doi:10.1007/s00222-023-01198-1, arXiv:2203.07696.
- **[FLPS26]** N. Filonov, M. Levitin, I. Polterovich, D. A. Sher, *Pólya's conjecture for Dirichlet eigenvalues of annuli*, J. London Math. Soc. (2026), doi:10.1112/jlms.70425.
- **[FMS25]** P. Freitas, J. Mao, I. Salavessa, *Pólya-type inequalities on spheres and hemispheres*, Ann. Inst. Fourier (Grenoble) **75** (2025), no. 3, 979-1051, doi:10.5802/aif.3657.
- **[FS26]** P. Freitas, I. Salavessa, *Spherical n-lunes: billiards and eigenvalues*, arXiv:2608.09557 (2026).
- **[Pol54]** G. Pólya, *Mathematics and Plausible Reasoning*, Vol. I-II, Princeton University Press, 1954.
- **[Pol61]** G. Pólya, *On the eigenvalues of vibrating membranes*, Proc. London Math. Soc. (3) **11** (1961), 419-433, doi:10.1112/plms/s3-11.1.419.
