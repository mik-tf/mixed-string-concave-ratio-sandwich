"""Generate the two publication figures in ../figures as PDF and PNG."""
import math
from pathlib import Path
import sys
sys.dont_write_bytecode = True

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.ticker as mticker
import mpmath as mp
import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parent))
from common import green_H, mixed_dn_fem, sharp_bounds_mp, tent_density

OUT = Path(__file__).resolve().parent.parent / "figures"
OUT.mkdir(parents=True, exist_ok=True)

BLUE, ORANGE, GREEN, GREY = "#0072B2", "#D55E00", "#009E73", "#555555"
plt.rcParams.update({
    "font.family": "serif",
    "mathtext.fontset": "cm",
    "font.size": 9.5,
    "axes.spines.top": False,
    "axes.spines.right": False,
    "legend.frameon": False,
    "pdf.fonttype": 42,
})


def save(fig, name: str):
    for ext in ("pdf", "png"):
        meta = {"CreationDate": None} if ext == "pdf" else None
        fig.savefig(OUT / f"{name}.{ext}", dpi=220, bbox_inches="tight", metadata=meta)
    plt.close(fig)


def fig1_concave_sandwich():
    """Left: ratio along affine and tent families. Right: Green response H(a) at 1-x, 1, and x."""
    low_mp, upp_mp, *_ = sharp_bounds_mp(30)
    low_val = float(low_mp)
    upp_val = float(upp_mp)

    fig, (ax, bx) = plt.subplots(1, 2, figsize=(7.2, 3.15))

    params = np.linspace(0.0, 1.0, 29)
    aff_r = []
    tent_r = []
    for p in params:
        _, lam_a, _ = mixed_dn_fem(lambda x, t=float(p): (1.0 - t) * (1.0 - x) + t * x, N=400)
        _, lam_t, _ = mixed_dn_fem(lambda x, a=float(p): tent_density(x, a), N=400)
        aff_r.append(float(lam_a[1] / lam_a[0]))
        tent_r.append(float(lam_t[1] / lam_t[0]))

    ax.axhspan(low_val, upp_val, color=BLUE, alpha=0.10, lw=0)
    ax.axhline(low_val, color=GREY, lw=0.95, ls=":")
    ax.axhline(upp_val, color=GREY, lw=0.95, ls=":")
    ax.plot(params, aff_r, color=BLUE, lw=1.6, label=r"affine $2(1-p)(1-x)+2px$")
    ax.plot(params, tent_r, color=ORANGE, lw=1.5, ls="--", label=r"tent $T_p(x)$")
    ax.plot([0.5], [9.0], marker="o", ms=4.5, color=GREEN, zorder=5)
    ax.annotate(
        r"$\rho \equiv 1$ ($9$)",
        xy=(0.5, 9.0),
        xytext=(0.56, 7.85),
        fontsize=8.2,
        arrowprops={"arrowstyle": "->", "color": GREY, "lw": 0.85},
    )
    ax.text(0.50, low_val - 0.55, r"$(j_{-1/3,2}/j_{-1/3,1})^2 \approx 7.142$", fontsize=7.9, color=GREY, ha="center")
    ax.text(0.50, upp_val + 0.22, r"$(j_{-2/3,2}/j_{-2/3,1})^2 \approx 12.696$", fontsize=7.9, color=GREY, ha="center")
    ax.set(
        xlim=(0.0, 1.0),
        ylim=(6.2, 13.7),
        xlabel=r"family parameter $p \in [0, 1]$",
        ylabel=r"eigenvalue ratio $\lambda_2(\rho) / \lambda_1(\rho)$",
    )
    ax.legend(loc="upper left", bbox_to_anchor=(0.01, 0.90), fontsize=8.0)

    # Right panel: Green response H(a) at falling 1-x (H>0), rising x (H<0), and uniform 1 (crosses 0 at 0.5)
    x_f, _, v_f = mixed_dn_fem(lambda t: 1.0 - t, N=400)
    H_f = green_H(x_f, v_f[:, 0] ** 2 - v_f[:, 1] ** 2)
    x_r, _, v_r = mixed_dn_fem(lambda t: t, N=400)
    H_r = green_H(x_r, v_r[:, 0] ** 2 - v_r[:, 1] ** 2)
    x_u = np.linspace(0.0, 1.0, 401)
    d_u = np.cos(3.0 * np.pi * x_u) - np.cos(np.pi * x_u)
    H_u = green_H(x_u, d_u)

    bx.axhline(0.0, color=GREY, lw=0.85, ls=":")
    bx.fill_between(x_f, 0.0, H_f, color=GREEN, alpha=0.14, lw=0)
    bx.fill_between(x_r, 0.0, H_r, color=ORANGE, alpha=0.14, lw=0)
    bx.plot(x_f, H_f, color=GREEN, lw=1.55, label=r"$\rho=1-x$ ($H > 0$ on $(0,1)$)")
    bx.plot(x_u, H_u, color=BLUE, lw=1.50, ls="--", label=r"$\rho \equiv 1$ ($H(1/2)=0$)")
    bx.plot(x_r, H_r, color=ORANGE, lw=1.55, label=r"$\rho=x$ ($H < 0$ on $(0,1)$)")
    bx.annotate(
        r"$H'(0) = -16/(9\pi^2)$",
        xy=(0.06, float(H_u[24])),
        xytext=(0.38, -0.082),
        ha="center",
        va="center",
        fontsize=7.9,
        arrowprops={"arrowstyle": "->", "color": GREY, "lw": 0.8},
    )
    bx.set(
        xlim=(0.0, 1.0),
        ylim=(-0.18, 0.22),
        xlabel=r"tent apex $a \in [0, 1]$",
        ylabel=r"Green response $H(a)$",
    )
    bx.legend(loc="upper left", bbox_to_anchor=(0.01, 0.99), fontsize=7.5)

    fig.tight_layout(w_pad=2.2)
    save(fig, "fig1_concave_sandwich")


def fig2_nonconcave_collapse():
    """Left: terminal step upper blowup. Right: two-bump lower collapse."""
    low_mp, upp_mp, *_ = sharp_bounds_mp(30)
    low_val = float(low_mp)
    upp_val = float(upp_mp)

    fig, (ax, bx) = plt.subplots(1, 2, figsize=(7.2, 3.1))

    # Left: terminal step width b in [0.02, 0.5]
    bs = np.logspace(math.log10(0.02), math.log10(0.5), 25)
    exact_step = []
    for b in bs:
        rhs = mp.mpf(float(b)) / (1 - mp.mpf(float(b)))
        z1 = mp.findroot(lambda z: z * mp.tan(z) - rhs, mp.sqrt(rhs))
        z2 = mp.findroot(lambda z: z * mp.tan(z) - rhs, mp.pi + rhs / mp.pi)
        exact_step.append(float((z2 / z1) ** 2))
    asymp_step = (np.pi ** 2) * (1.0 - bs) / bs

    ax.plot(bs, exact_step, color=ORANGE, lw=1.6, label=r"exact step $\lambda_2/\lambda_1$")
    ax.plot(bs, asymp_step, color=BLUE, lw=1.25, ls="--", label=r"asymptote $\pi^2(1-b)/b$")
    ax.axhline(upp_val, color=GREY, lw=0.95, ls=":")
    ax.text(0.023, upp_val * 1.18, r"concave max $\approx 12.696$", fontsize=8.0, color=GREY)
    ax.set(
        xscale="log",
        yscale="log",
        xlim=(0.02, 0.5),
        ylim=(5.0, 800.0),
        xlabel=r"terminal step width $b$",
        ylabel=r"eigenvalue ratio $\lambda_2 / \lambda_1$",
    )
    ax.xaxis.set_major_locator(mticker.FixedLocator([0.02, 0.05, 0.1, 0.2, 0.5]))
    ax.xaxis.set_major_formatter(mticker.FixedFormatter(["0.02", "0.05", "0.1", "0.2", "0.5"]))
    ax.xaxis.set_minor_formatter(mticker.NullFormatter())
    ax.legend(loc="upper right", fontsize=8.1)

    # Right: two-bump lower collapse (compliance matrix [[r, r], [r, 1]] with weights 1/r, 1)
    rs = np.logspace(-4.0, -0.3, 40)
    comp_ratio = (1.0 + np.sqrt(rs)) / (1.0 - np.sqrt(rs))
    fem_rs = np.array([0.02, 0.05, 0.1, 0.2, 0.35])
    fem_ratios = []
    for r0 in fem_rs:
        w_b = 0.003
        def bump(x, r=float(r0), w=w_b):
            g1 = (1.0 / r) * np.exp(-0.5 * ((x - r) / w) ** 2) / (math.sqrt(2.0 * math.pi) * w)
            g2 = 2.0 * np.exp(-0.5 * ((x - 1.0) / w) ** 2) / (math.sqrt(2.0 * math.pi) * w)
            return 1e-5 + g1 + g2
        _, lam, _ = mixed_dn_fem(bump, N=1000)
        fem_ratios.append(float(lam[1] / lam[0]))

    bx.plot(rs, comp_ratio, color=BLUE, lw=1.6, label=r"two-mass $(1+\sqrt{r})/(1-\sqrt{r})$")
    bx.plot(fem_rs, fem_ratios, "o", ms=4.2, color=GREEN, label=r"smooth two-bump FEM")
    bx.axhline(low_val, color=GREY, lw=0.95, ls=":")
    bx.axhline(1.0, color=GREY, lw=0.85, ls="-.")
    bx.annotate(
        r"concave min $\approx 7.142$",
        xy=(3e-3, low_val),
        xytext=(3.5e-4, 8.15),
        fontsize=8.0,
        color=GREY,
        arrowprops={"arrowstyle": "->", "color": GREY, "lw": 0.8, "shrinkA": 0, "shrinkB": 0},
    )
    bx.text(2.5e-4, 1.35, r"collapse limit $1$", fontsize=8.0, color=GREY)
    bx.set(
        xscale="log",
        xlim=(1e-4, 0.5),
        ylim=(0.6, 10.8),
        xlabel=r"bump position $r \in (0, 1/2]$",
        ylabel=r"eigenvalue ratio $\lambda_2 / \lambda_1$",
    )
    bx.xaxis.set_minor_formatter(mticker.NullFormatter())
    bx.legend(loc="upper left", fontsize=8.1)

    fig.tight_layout(w_pad=2.2)
    save(fig, "fig2_nonconcave_collapse")


def main():
    fig1_concave_sandwich()
    fig2_nonconcave_collapse()
    print("wrote", ", ".join(sorted(p.name for p in OUT.glob("fig*"))))


if __name__ == "__main__":
    main()
