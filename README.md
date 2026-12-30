# Continuous-Angle Spherical Lune Pólya Classification Through Dimension 15 and Universal Neumann Pólya

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25774930.svg)](https://doi.org/10.5281/zenodo.25774930)

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

*Version 1.0.1, 2026-12-30. DOI: [10.5281/zenodo.25774930](https://doi.org/10.5281/zenodo.25774930). Preprint. CC BY 4.0.*

Dirichlet Pólya classification on azimuthal spherical lunes $L_\alpha = \{\phi \in (0, \alpha)\} \subset \mathbb{S}^d$ ($d \ge 2$, $\alpha \in (0, 2\pi]$) through dimension 15, exact onset and persistence of the first-mode break at $k = d$ for every $d \ge 16$, and universal Neumann Pólya across all dimensions and opening angles.

## Main results

- **Continuous-angle Dirichlet classification (Theorem 1):** For every $2 \le d \le 15$ and $\alpha \in (0, 2\pi]$, $\lambda_k^D(L_\alpha) \ge W_{L_\alpha}(k)$ holds for all $k \ge 1$ if and only if $\alpha \le \alpha_*(d) = \pi/b_0(d)$, where $b_0(2) = 1$ and $F(b_0(d)) = b_0(d)$ for $d \ge 3$.
- **Exact dimensional break (Theorem 2):** For every $d \ge 16$, the first-mode threshold fails at the second eigenvalue cluster $k = d$ ($t = b_0(d) + 1$), where $D(b_0(d)+1) = d > F(b_0(d)+1)/b_0(d)$ (with $F(b_0(16)+1)/(16\,b_0(16)) \approx 0.9967874119 < 1$ at $d = 16$).
- **Universal Neumann Pólya (Theorem 3):** For every $d \ge 2$ and every $\alpha \in (0, 2\pi]$ (including the slit sphere $\alpha = 2\pi$), $\mu_k^N(L_\alpha) \le W_{L_\alpha}(k-1)$ holds unconditionally for all $k \ge 2$.

## Contents

- `spherical-lune-polya-dimension-15.pdf` and `paper.md`: the research paper.
- `intro/`: plain-language companion introduction (`intro.md`, `intro.pdf`) and figure (`intro/figures/fig1_lune_geometry_and_threshold.pdf`).
- `figures/`: manuscript figures and `figures/make_figures.py`.
- `code/`: pure-Python exact rational and 60-digit `mpmath` verification script (`code/verify_lunes.py`) with paired 6-target sabotage suite.
- `lean/`: standalone zero-`sorry` Lean 4.36.0 library (`lean/SphericalLunes/`, `lean/AxiomsCheck.lean`, 26 audited declarations).
- `results/`: verification outputs (`verify_lunes.txt`, `verify_mpmath.txt`, `verify_sabotage.txt`, `lean_check.txt`, `boundary_scan.txt`) and `results/SHA256SUMS`.
- `PROVENANCE.md`: timeline, model-family provenance, unformalized-prose inventory, and authorship record.

## Verification

```bash
make check      # exact rational certificates (--exact -> results/verify_lunes.txt)
make mpmath     # 60-digit mpmath cross-checks and enumerations (--mpmath -> results/verify_mpmath.txt)
make sabotage   # paired controls and 6/6 exact sabotage suite (--sabotage -> results/verify_sabotage.txt)
make figures    # redraws vector PDF figures
make pdf        # builds both PDFs via mdtexpdf
make lean       # runs lake build, AxiomsCheck.lean, and leanchecker
```

## Licenses

The manuscripts and figures are under CC BY 4.0 (`LICENSE-paper.md`). The code and Lean formalization are under the MIT License (`LICENSE`).
