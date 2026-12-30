"""Publication-grade vector PDF figures for:
Continuous-Angle Spherical Lune Polya Classification Through Dimension 15
and Universal Neumann Polya.
"""
from math import comb, factorial
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.patches as patches
import mpmath as mp
import numpy as np

mp.mp.dps = 50

plt.rcParams.update({
    "pdf.fonttype": 42,
    "ps.fonttype": 42,
    "font.family": "serif",
    "font.serif": ["DejaVu Serif", "Latin Modern Roman", "Times New Roman"],
    "mathtext.fontset": "cm",
    "font.size": 10.5,
    "axes.titlesize": 11.5,
    "axes.labelsize": 10.5,
    "xtick.labelsize": 10.0,
    "ytick.labelsize": 10.0,
    "legend.fontsize": 9.5,
    "axes.linewidth": 0.9,
    "lines.linewidth": 1.8,
})

BLUE = "#0072B2"
VERMILION = "#D55E00"
GREEN = "#009E73"
ORANGE = "#E69F00"
PURPLE = "#CC79A7"
DARK = "#222222"
GRAY = "#777777"


def F_mp(t, d):
    return (t * (t + d - 1)) ** (mp.mpf(d) / 2) / mp.factorial(d)


def compute_b0(d):
    if d == 2:
        return mp.mpf(1)
    return mp.findroot(lambda b: F_mp(b, d) - b, mp.mpf(d) * mp.mpf("0.15") + 1)


def make_fig1(out_path):
    dims = list(range(2, 26))
    b0s = [float(compute_b0(d)) for d in dims]
    alphas = [1.0 / b for b in b0s]
    ratios = [1.0 if d == 2 else float(F_mp(compute_b0(d) + 1, d) / (d * compute_b0(d))) for d in dims]

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.2, 4.4), dpi=300)
    fig.subplots_adjust(wspace=0.28, left=0.075, right=0.97, top=0.88, bottom=0.14)

    # Panel (a): Critical opening angle alpha_*(d)/pi vs dimension d
    ax1.axvspan(1.5, 15.5, color=GREEN, alpha=0.08)
    ax1.axvspan(15.5, 25.5, color=VERMILION, alpha=0.08)
    ax1.axvline(15.5, color=DARK, linestyle="--", linewidth=1.2)

    d_pass = [d for d in dims if d <= 15]
    a_pass = [a for d, a in zip(dims, alphas) if d <= 15]
    d_fail = [d for d in dims if d >= 16]
    a_fail = [a for d, a in zip(dims, alphas) if d >= 16]

    ax1.plot(dims, alphas, color=GRAY, linewidth=1.1, zorder=1)
    ax1.fill_between(d_pass, 0, a_pass, color=GREEN, alpha=0.14, label=r"Dirichlet Pólya holds ($\forall k \geq 1$)")
    ax1.scatter(d_pass, a_pass, color=BLUE, s=42, zorder=3, label=r"$d \in [2, 15]$: $\alpha_*(d)$ sharp")
    ax1.scatter(d_fail, a_fail, color=VERMILION, marker="s", s=40, zorder=3, label=r"$d \geq 16$: $k=d$ breaks at $\alpha_*(d)$")

    ax1.annotate(
        f"$d=15$\n$\\alpha_*/\\pi = {alphas[13]:.4f}$",
        xy=(15, alphas[13]),
        xytext=(9.4, 0.54),
        fontsize=9.5,
        color=BLUE,
        arrowprops=dict(arrowstyle="->", color=BLUE, lw=1.1, shrinkA=2, shrinkB=4),
    )
    ax1.annotate(
        f"$d=16$ break\n$\\alpha_*/\\pi = {alphas[14]:.4f}$",
        xy=(16, alphas[14]),
        xytext=(16.5, 0.54),
        fontsize=9.5,
        color=VERMILION,
        arrowprops=dict(arrowstyle="->", color=VERMILION, lw=1.1, shrinkA=2, shrinkB=4),
    )
    ax1.text(8.5, 0.92, "Threshold exact\n($2 \\leq d \\leq 15$)", ha="center", fontsize=9.5, color=GREEN, fontweight="bold")
    ax1.text(20.5, 0.92, "Break at $k=d$\n($d \\geq 16$)", ha="center", fontsize=9.5, color=VERMILION, fontweight="bold")

    ax1.set_xlim(1.5, 25.5)
    ax1.set_ylim(0.0, 1.08)
    ax1.set_xticks([2, 5, 10, 15, 20, 25])
    ax1.set_xlabel("Dimension $d$")
    ax1.set_ylabel(r"Critical opening ratio $\alpha_*(d)/\pi = 1/b_0(d)$")
    ax1.set_title("(a) Critical Dirichlet angle threshold")
    ax1.grid(True, linestyle=":", alpha=0.4)
    ax1.legend(loc="lower left", frameon=True, facecolor="white", framealpha=0.92, edgecolor="#cccccc")

    # Panel (b): Second-cluster ratio F(b0+1)/(d*b0) for d = 3..25
    dims_b = dims[1:]
    rats_b = ratios[1:]
    ax2.axhline(1.0, color=DARK, linestyle="--", linewidth=1.2)
    ax2.axvline(15.5, color=DARK, linestyle=":", linewidth=1.1)
    ax2.axhspan(1.0, 1.32, color=GREEN, alpha=0.07)
    ax2.axhspan(0.92, 1.0, color=VERMILION, alpha=0.07)

    ax2.plot(dims_b, rats_b, color=GRAY, linewidth=1.2, zorder=1)
    ax2.scatter([d for d in dims_b if d <= 15], [r for d, r in zip(dims_b, rats_b) if d <= 15],
                color=BLUE, s=42, zorder=3, label=r"$d \leq 15$: ratio $> 1$")
    ax2.scatter([d for d in dims_b if d >= 16], [r for d, r in zip(dims_b, rats_b) if d >= 16],
                color=VERMILION, marker="s", s=40, zorder=3, label=r"$d \geq 16$: ratio $< 1$")

    ax2.annotate(
        f"$d=15$: ${rats_b[12]:.6f} > 1$",
        xy=(15, rats_b[12]),
        xytext=(8.8, 1.135),
        fontsize=9.5,
        color=BLUE,
        arrowprops=dict(arrowstyle="->", color=BLUE, lw=1.1, shrinkA=2, shrinkB=4),
    )
    ax2.annotate(
        f"$d=16$: ${rats_b[13]:.6f} < 1$",
        xy=(16, rats_b[13]),
        xytext=(7.2, 0.946),
        fontsize=9.5,
        color=VERMILION,
        arrowprops=dict(arrowstyle="->", color=VERMILION, lw=1.1, shrinkA=2, shrinkB=4),
    )

    ax2.set_xlim(2.5, 25.5)
    ax2.set_ylim(0.92, 1.32)
    ax2.set_xticks([3, 5, 10, 15, 20, 25])
    ax2.set_xlabel("Dimension $d$")
    ax2.set_ylabel(r"Cluster-$d$ Weyl ratio $F(b_0+1)/(d\,b_0)$")
    ax2.set_title("(b) Exact phase transition between $d=15$ and $d=16$")
    ax2.grid(True, linestyle=":", alpha=0.4)
    ax2.legend(loc="upper right", frameon=True, facecolor="white", framealpha=0.92, edgecolor="#cccccc")

    fig.savefig(out_path)
    plt.close(fig)


def dirichlet_ratios(d, k_max=200):
    b0 = compute_b0(d)
    events = {}
    T_max = mp.mpf(12)
    m = 1
    while m * b0 <= T_max:
        K = 0
        while K + m * b0 <= T_max:
            t = K + m * b0
            key = mp.nstr(t, 40)
            mult = comb(K + d - 2, d - 2)
            if key not in events:
                events[key] = [t, 0]
            events[key][1] += mult
            K += 1
        m += 1
    ks, rats = [], []
    cum = 0
    for key in sorted(events.keys(), key=lambda s: events[s][0]):
        t, mult = events[key]
        lam = float(t * (t + d - 1))
        for idx in range(cum + 1, min(cum + mult, k_max) + 1):
            W_k = float((b0 * factorial(d) * idx) ** (mp.mpf(2) / d))
            ks.append(idx)
            rats.append(lam / W_k)
        cum += mult
        if cum >= k_max:
            break
    return ks, rats


def neumann_ratios(d, alpha_val, k_max=200):
    b = mp.pi / mp.mpf(alpha_val)
    events = {}
    T_max = mp.mpf(16) if d <= 3 else mp.mpf(10)
    m = 0
    while m * b <= T_max:
        K = 0
        while K + m * b <= T_max:
            t = K + m * b
            key = mp.nstr(t, 40)
            mult = comb(K + d - 2, d - 2)
            if key not in events:
                events[key] = [t, 0]
            events[key][1] += mult
            K += 1
        m += 1
    ks, rats = [], []
    cum = 0
    for key in sorted(events.keys(), key=lambda s: events[s][0]):
        t, mult = events[key]
        lam = float(t * (t + d - 1))
        for idx in range(max(2, cum + 1), min(cum + mult, k_max) + 1):
            W_km1 = float((b * factorial(d) * (idx - 1)) ** (mp.mpf(2) / d))
            ks.append(idx)
            rats.append(lam / W_km1)
        cum += mult
        if cum >= k_max:
            break
    return ks, rats


def make_fig2(out_path):
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.2, 4.4), dpi=300)
    fig.subplots_adjust(wspace=0.27, left=0.075, right=0.97, top=0.88, bottom=0.14)

    # Panel (a): Dirichlet eigenvalue ratios at alpha = alpha_*(d)
    ax1.axhline(1.0, color=DARK, linestyle="--", linewidth=1.2)
    configs_d = [
        (3, BLUE, "-", r"$d=3$ ($\alpha_*/\pi \approx 0.8689$)"),
        (8, GREEN, "-.", r"$d=8$ ($\alpha_*/\pi \approx 0.5353$)"),
        (15, ORANGE, "--", r"$d=15$ ($\alpha_*/\pi \approx 0.3550$)"),
        (16, VERMILION, "-", r"$d=16$ (violates at $k=16$)"),
    ]
    for d, col, ls, lbl in configs_d:
        ks, rats = dirichlet_ratios(d, k_max=60)
        ax1.plot(ks, rats, color=col, linestyle=ls, label=lbl, linewidth=1.7)

    # Highlight k=16 dip for d=16
    ks16, rats16 = dirichlet_ratios(16, k_max=20)
    idx16 = ks16.index(16)
    ax1.scatter([16], [rats16[idx16]], color=VERMILION, s=55, zorder=5)
    ax1.annotate(
        f"$k=16$ dip\n$({rats16[idx16]:.6f} < 1)$",
        xy=(16, rats16[idx16]),
        xytext=(24, 0.962),
        fontsize=9.5,
        color=VERMILION,
        arrowprops=dict(arrowstyle="->", color=VERMILION, lw=1.1, shrinkA=2, shrinkB=4),
    )

    ax1.set_xlim(1, 60)
    ax1.set_ylim(0.952, 1.29)
    ax1.set_xlabel("Eigenvalue index $k$")
    ax1.set_ylabel(r"Dirichlet ratio $\lambda_k^D / W_{L_{\alpha_*}}(k)$")
    ax1.set_title(r"(a) Dirichlet ratios at $\alpha = \alpha_*(d)$")
    ax1.grid(True, linestyle=":", alpha=0.4)
    ax1.legend(loc="upper right", frameon=True, facecolor="white", framealpha=0.92, edgecolor="#cccccc")

    # Panel (b): Universal Neumann Pólya across dimensions and opening angles
    ax2.axhline(1.0, color=DARK, linestyle="--", linewidth=1.2)
    configs_n = [
        (2, mp.pi, BLUE, "-", r"$d=2,\ \alpha=\pi$ (hemisphere)"),
        (2, 2 * mp.pi, PURPLE, ":", r"$d=2,\ \alpha=2\pi$ (slit sphere)"),
        (4, 2 * mp.pi, GREEN, "-.", r"$d=4,\ \alpha=2\pi$"),
        (8, mp.pi / 2, ORANGE, "--", r"$d=8,\ \alpha=\pi/2$"),
        (16, 2 * mp.pi, VERMILION, "-", r"$d=16,\ \alpha=2\pi$"),
    ]
    for d, aval, col, ls, lbl in configs_n:
        ks, rats = neumann_ratios(d, aval, k_max=100)
        ax2.plot(ks, rats, color=col, linestyle=ls, label=lbl, linewidth=1.6)

    ax2.set_xlim(2, 100)
    ax2.set_ylim(0.30, 1.04)
    ax2.set_xlabel("Eigenvalue index $k \\geq 2$")
    ax2.set_ylabel(r"Neumann ratio $\mu_k^N / W_{L_\alpha}(k-1)$")
    ax2.set_title(r"(b) Universal Neumann upper bound ($\leq 1$)")
    ax2.grid(True, linestyle=":", alpha=0.4)
    ax2.legend(loc="lower right", frameon=True, facecolor="white", framealpha=0.92, edgecolor="#cccccc")

    fig.savefig(out_path)
    plt.close(fig)


def make_intro_fig(out_path):
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.0, 4.3), dpi=300)
    fig.subplots_adjust(wspace=0.26, left=0.06, right=0.97, top=0.88, bottom=0.14)

    # Panel (a): Geometric schematic of a spherical lune on S^2
    ax1.set_aspect("equal")
    ax1.axis("off")
    circle = patches.Circle((0, 0), 1.0, facecolor="#f4f6f8", edgecolor=DARK, linewidth=1.5)
    ax1.add_patch(circle)

    # Lune region between phi = -0.38 and phi = +0.58 in orthographic projection (x = sin(theta)*sin(phi), y = cos(theta))
    thetas = np.linspace(0, np.pi, 200)
    x_left = np.sin(thetas) * np.sin(-0.35)
    x_right = np.sin(thetas) * np.sin(0.65)
    y_vals = np.cos(thetas)
    ax1.fill_betweenx(y_vals, x_left, x_right, color=BLUE, alpha=0.22)
    ax1.plot(x_left, y_vals, color=BLUE, linewidth=2.0)
    ax1.plot(x_right, y_vals, color=VERMILION, linewidth=2.0)

    # Equator arc (dashed)
    xs_eq = np.linspace(-1, 1, 200)
    ys_eq = -0.22 * np.sqrt(np.maximum(0.0, 1.0 - xs_eq ** 2))
    ax1.plot(xs_eq, ys_eq, color=GRAY, linestyle="--", linewidth=1.0)

    ax1.scatter([0, 0], [1, -1], color=DARK, s=28, zorder=5)
    ax1.text(0, 1.09, "North pole", ha="center", va="bottom", fontsize=10.0)
    ax1.text(0, -1.09, "South pole", ha="center", va="top", fontsize=10.0)
    ax1.text(0.14, 0.05, r"$L_\alpha$", ha="center", va="center", fontsize=13.0, color=DARK, fontweight="bold")
    th_arc = 0.42
    phis_arc = np.linspace(-0.35, 0.65, 60)
    ax1.plot(np.sin(th_arc) * np.sin(phis_arc), np.cos(th_arc) * np.ones_like(phis_arc), color=DARK, linewidth=1.2)
    ax1.text(0.06, np.cos(th_arc) - 0.11, r"$\alpha$", ha="center", va="top", fontsize=10.5, color=DARK, fontweight="bold")
    ax1.annotate(r"Opening angle $\alpha$", xy=(0.18, 0.85), xytext=(0.68, 0.82),
                 fontsize=9.8, color=DARK,
                 arrowprops=dict(arrowstyle="->", color=DARK, lw=1.0))
    ax1.annotate("Two meridian\nboundaries", xy=(-0.34, 0.05), xytext=(-1.08, -0.82),
                 ha="right", va="center", fontsize=9.5, color=BLUE,
                 arrowprops=dict(arrowstyle="->", color=BLUE, lw=1.0))
    ax1.set_xlim(-1.82, 1.32)
    ax1.set_ylim(-1.28, 1.28)
    ax1.set_title(r"(a) Azimuthal spherical lune $L_\alpha \subset \mathbb{S}^d$")

    # Panel (b): Summary phase diagram (Dirichlet threshold vs Universal Neumann)
    dims = list(range(2, 21))
    alphas = [1.0 / float(compute_b0(d)) for d in dims]
    ax2.axvspan(1.5, 15.5, color=GREEN, alpha=0.08)
    ax2.axvspan(15.5, 20.5, color=VERMILION, alpha=0.08)
    ax2.axvline(15.5, color=DARK, linestyle="--", linewidth=1.2)
    ax2.plot(dims, alphas, color=BLUE, marker="o", markersize=5, label=r"Dirichlet first-mode threshold $\alpha_*(d)/\pi$")
    ax2.axhline(2.0, color=GREEN, linestyle="-.", linewidth=1.6, label=r"Neumann holds for all $\alpha \leq 2\pi$")

    ax2.annotate(
        "$d=15 \\to 16$\nfirst-mode break",
        xy=(15.5, 0.35),
        xytext=(7.2, 0.88),
        fontsize=9.5,
        color=VERMILION,
        arrowprops=dict(arrowstyle="->", color=VERMILION, lw=1.1),
    )
    ax2.text(8.5, 1.72, "Neumann Pólya holds everywhere\n($d \\geq 2$, $0 < \\alpha \\leq 2\\pi$)",
             ha="center", fontsize=9.5, color=GREEN, fontweight="bold")

    ax2.set_xlim(1.5, 20.5)
    ax2.set_ylim(0.0, 2.15)
    ax2.set_xticks([2, 5, 10, 15, 20])
    ax2.set_xlabel("Sphere dimension $d$")
    ax2.set_ylabel(r"Opening angle ratio $\alpha / \pi$")
    ax2.set_title("(b) Dirichlet threshold vs. universal Neumann")
    ax2.grid(True, linestyle=":", alpha=0.4)
    ax2.legend(loc="upper right", bbox_to_anchor=(0.98, 0.72), frameon=True, facecolor="white", framealpha=0.94, edgecolor="#cccccc")

    fig.savefig(out_path)
    plt.close(fig)


def main():
    base = Path(__file__).resolve().parent.parent
    make_fig1(base / "figures" / "fig1_lune_phase_diagram.pdf")
    make_fig2(base / "figures" / "fig2_dirichlet_vs_neumann.pdf")
    make_intro_fig(base / "intro" / "figures" / "fig1_lune_geometry_and_threshold.pdf")
    print("Generated all 3 vector PDF figures.")


if __name__ == "__main__":
    main()
