"""Adversarial boundary-hypothesis scan for Theorem 1 and Theorem 2."""
import math
import sys
sys.dont_write_bytecode = True
from pathlib import Path

import mpmath as mp
import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parent))
from common import green_H, mixed_dn_fem, sharp_bounds_mp, tent_density, trapz


def main():
    print("Boundary-hypothesis scan for Theorem 1 (Concave Sandwich) and Theorem 2 (Non-Concave Collapse/Blowup)")
    low_mp, upp_mp, *_ = sharp_bounds_mp(50)
    low_exact = float(low_mp)
    upp_exact = float(upp_mp)

    # 1. Endpoint-vanishing and near-boundary tent apexes
    for a in (1e-3, 5e-3, 1e-2, 0.25, 0.5, 0.75, 0.99, 0.995, 0.999):
        _, lam, vecs = mixed_dn_fem(lambda x, aa=a: tent_density(x, aa), N=1000)
        ratio = float(lam[1] / lam[0])
        assert low_exact - 1e-3 <= ratio <= upp_exact + 1e-3
    print("[PASS] Near-boundary and interior tent apexes a in [0.001, 0.999]: 9 cases within sharp sandwich (tolerance 1e-3)")

    # 2. Affine homotopy (1 - theta)*(1 - x) + theta*x across theta in [0, 1]
    thetas = np.linspace(0.0, 1.0, 21)
    aff_ratios = []
    for th in thetas:
        _, lam, vecs = mixed_dn_fem(lambda x, t=th: (1.0 - t) * (1.0 - x) + t * x, N=600)
        r = float(lam[1] / lam[0])
        aff_ratios.append(r)
        if 0.0 < th < 1.0:
            # Verify mixed endpoint energy identity rho(1)*d(1) = int_0^1 x*rho'*d along the interior affine path
            x = np.linspace(0.0, 1.0, 601)
            d = vecs[:, 0] ** 2 - vecs[:, 1] ** 2
            lhs = float((1.0 - th) * 0.0 + th * 1.0) * float(d[-1])
            rhs = (2.0 * th - 1.0) * trapz(x * d, x)
            assert abs(lhs - rhs) < 2e-5
    assert np.all(np.diff(aff_ratios) > 0.0)
    print(f"[PASS] Affine homotopy (21 steps theta in [0,1]): strictly monotone in [{aff_ratios[0]:.6f}, {aff_ratios[-1]:.6f}]")

    # 3. Sign-change count, weighted orthogonality int rho d = 0, and Green boundary values H(0)=H(1)=0
    for label, fn in [
        ("1-x", lambda x: 1.0 - x),
        ("x", lambda x: x),
        ("1", lambda x: np.ones_like(x)),
        ("tent_0.35", lambda x: tent_density(x, 0.35)),
        ("arch_x(1-x)", lambda x: 4.0 * x * (1.0 - x) + 1e-4),
    ]:
        x, _, vecs = mixed_dn_fem(fn, N=300)
        d = vecs[:, 0] ** 2 - vecs[:, 1] ** 2
        nz = d[1:-1]
        sgn = np.sign(nz[np.abs(nz) > 1e-10])
        changes = int(np.sum(sgn[1:] * sgn[:-1] < 0))
        assert 1 <= changes <= 2, f"{label} had {changes} sign changes in d"
        rho_v = fn(x)
        assert abs(trapz(rho_v * d, x)) < 1e-12
        H = green_H(x, d)
        assert abs(H[0]) < 1e-12 and abs(H[-1]) < 1e-12
    print("[PASS] Variational sign-change count (1 or 2), int rho d = 0, and H(0)=H(1)=0 across 5 densities")

    # Symmetric tent T_{1/2} ratio traceability (matches Figure 1 caption)
    _, lam_t05, _ = mixed_dn_fem(lambda x: tent_density(x, 0.5), N=400)
    r_t05 = float(lam_t05[1] / lam_t05[0])
    assert low_exact < r_t05 < upp_exact
    print(f"[PASS] Symmetric tent T_{{1/2}} (N=400): lambda_2/lambda_1 = {r_t05:.6f}")

    # 4. Hypothesis violation scan: step densities (non-concave) and two-mass compliance (non-concave)
    for b in (0.2, 0.1, 0.05, 0.01):
        rhs = mp.mpf(b) / (1 - mp.mpf(b))
        z1 = mp.findroot(lambda z: z * mp.tan(z) - rhs, mp.sqrt(rhs))
        z2 = mp.findroot(lambda z: z * mp.tan(z) - rhs, mp.pi + rhs / mp.pi)
        assert float((z2 / z1) ** 2) > upp_exact
    fem_two_bump = []
    for r0 in (0.02, 0.05, 0.1, 0.2, 0.35):
        w_b = 0.003
        def bump(x, r=float(r0), w=w_b):
            g1 = (1.0 / r) * np.exp(-0.5 * ((x - r) / w) ** 2) / (math.sqrt(2.0 * math.pi) * w)
            g2 = 2.0 * np.exp(-0.5 * ((x - 1.0) / w) ** 2) / (math.sqrt(2.0 * math.pi) * w)
            return 1e-5 + g1 + g2
        _, lam_b, _ = mixed_dn_fem(bump, N=1000)
        ratio_b = float(lam_b[1] / lam_b[0])
        assert 1.0 < ratio_b < low_exact
        fem_two_bump.append(f"r={r0}:{ratio_b:.4f}")
    for r in (0.25, 0.1, 0.04, 0.01, 1e-4):
        ratio_c = (1.0 + math.sqrt(r)) / (1.0 - math.sqrt(r))
        assert 1.0 < ratio_c < low_exact
    print("[PASS] Non-concave hypothesis boundary scan: 4 step blowups (> 12.6958), 5 exact two-mass collapses (< 7.1423), and 5 Figure 2 two-bump FEM samples (" + ", ".join(fem_two_bump) + ")")
    print("ALL BOUNDARY-HYPOTHESIS CHECKS PASSED: verify_boundary_scan.py")


if __name__ == "__main__":
    main()
