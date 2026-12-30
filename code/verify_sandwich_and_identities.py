"""Verify Bessel bounds, FEM spectra, tent monotonicity, energy identity, and non-concave examples."""
import math
import sys
sys.dont_write_bytecode = True
from pathlib import Path

import mpmath as mp
import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parent))
from common import green_H, mixed_dn_fem, sharp_bounds_mp, tent_density, trapz

mp.mp.dps = 50


def check_bessel_endpoints():
    low, upp, jm13_1, jm13_2, jm23_1, jm23_2 = sharp_bounds_mp(50)
    lam1_fall = 9 * (jm13_1 ** 2) / 4
    lam2_fall = 9 * (jm13_2 ** 2) / 4
    lam1_rise = 9 * (jm23_1 ** 2) / 4
    lam2_rise = 9 * (jm23_2 ** 2) / 4
    assert mp.mpf("7.14234377349574925") < low < mp.mpf("7.14234377349574926")
    assert mp.mpf("12.69581088643417337") < upp < mp.mpf("12.69581088643417338")
    print(f"[PASS] 50-dps working precision lower bound (j_{{-1/3,2}}/j_{{-1/3,1}})^2 = {mp.nstr(low, 25)}")
    print(f"       falling 1-x exact: lam1={mp.nstr(lam1_fall, 12)}, lam2={mp.nstr(lam2_fall, 12)}")
    print(f"[PASS] 50-dps working precision upper bound (j_{{-2/3,2}}/j_{{-2/3,1}})^2 = {mp.nstr(upp, 25)}")
    print(f"       rising x exact:    lam1={mp.nstr(lam1_rise, 12)}, lam2={mp.nstr(lam2_rise, 12)}")
    return float(low), float(upp)


def check_fem_endpoints_and_tents(low_exact: float, upp_exact: float):
    # Mesh check at N=800 on 1-x, x, 1
    for label, fn, ref in [
        ("falling 1-x", lambda x: 1.0 - x, low_exact),
        ("rising x", lambda x: x, upp_exact),
        ("uniform 1", lambda x: np.ones_like(x), 9.0),
    ]:
        _, lam, _ = mixed_dn_fem(fn, N=800)
        ratio = float(lam[1] / lam[0])
        err = abs(ratio - ref)
        assert err < 1e-4, f"{label} FEM error too large: {err}"
        print(f"[PASS] FEM N=800 {label:12s}: lam1={lam[0]:.6f}, lam2={lam[1]:.6f}, ratio={ratio:.8f} (err={err:.3e})")

    # Tent apex monotonicity across 13 interior apexes plus 2 endpoints (15 points total)
    apexes = [0.0, 0.01, 0.05, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 0.95, 0.99, 1.0]
    ratios = []
    for a in apexes:
        _, lam, _ = mixed_dn_fem(lambda x, aa=a: tent_density(x, aa), N=600)
        ratios.append(float(lam[1] / lam[0]))
    diffs = np.diff(ratios)
    assert np.all(diffs > 0.0), f"Non-monotone tent ratios: {diffs}"
    print(f"[PASS] Tent apex monotonicity across {len(apexes)} apexes: min_diff={diffs.min():.6f}, range=[{ratios[0]:.6f}, {ratios[-1]:.6f}]")


def check_concave_mixtures(low_exact: float, upp_exact: float):
    rng = np.random.default_rng(20261230)
    # Test 30 random convex combinations of tents plus 4 concave arches
    max_ratio = -1.0
    min_ratio = 1e9
    cases = 0
    for _ in range(30):
        k = int(rng.integers(2, 7))
        weights = rng.dirichlet(np.ones(k))
        knots = rng.uniform(0.0, 1.0, size=k)
        def rho_mix(x, w=weights, ks=knots):
            out = np.zeros_like(x)
            for wi, ai in zip(w, ks):
                out += wi * tent_density(x, float(ai))
            return out
        _, lam, _ = mixed_dn_fem(rho_mix, N=400)
        r = float(lam[1] / lam[0])
        assert low_exact - 1e-3 < r < upp_exact + 1e-3
        min_ratio = min(min_ratio, r)
        max_ratio = max(max_ratio, r)
        cases += 1

    for fn in [
        lambda x: 4.0 * x * (1.0 - x),
        lambda x: 1.0 + 2.0 * x - 2.0 * (x ** 2),
        lambda x: np.sqrt(np.maximum(x * (1.0 - x), 0.0)),
        lambda x: np.minimum(1.0, np.minimum(4.0 * x, 4.0 * (1.0 - x))),
    ]:
        _, lam, _ = mixed_dn_fem(fn, N=600)
        r = float(lam[1] / lam[0])
        assert low_exact < r < upp_exact
        min_ratio = min(min_ratio, r)
        max_ratio = max(max_ratio, r)
        cases += 1

    print(f"[PASS] Concave mixture & arch check ({cases} densities): observed ratios in [{min_ratio:.8f}, {max_ratio:.8f}]")


def check_energy_identity_and_affine_derivative():
    # Mixed endpoint energy identity: rho(1) d(1) == int_0^1 x rho'(x) d(x) dx
    for label, fn, dfn in [
        ("1.2+0.6x-0.7x^2", lambda x: 1.2 + 0.6 * x - 0.7 * (x ** 2), lambda x: 0.6 - 1.4 * x),
        ("0.4+1.5x-0.9x^2", lambda x: 0.4 + 1.5 * x - 0.9 * (x ** 2), lambda x: 1.5 - 1.8 * x),
        ("2.0-0.5x-0.5x^2", lambda x: 2.0 - 0.5 * x - 0.5 * (x ** 2), lambda x: -0.5 - 1.0 * x),
    ]:
        x, _, vecs = mixed_dn_fem(fn, N=800)
        d = vecs[:, 0] ** 2 - vecs[:, 1] ** 2
        lhs = float(fn(np.array([1.0]))[0]) * float(d[-1])
        rhs = trapz(x * dfn(x) * d, x)
        diff = abs(lhs - rhs)
        assert diff < 1e-5, f"Energy identity mismatch on {label}: {diff}"
        print(f"[PASS] Endpoint energy identity ({label}): LHS={lhs:.8f}, RHS={rhs:.8f}, diff={diff:.2e}")

    # Analytical moment int_0^1 x d(x) dx = 16 / (9 * pi^2) (affine log-derivative at rho=1 is 4 times this)
    val_mp = mp.quad(lambda t: t * (mp.cos(3 * mp.pi * t) - mp.cos(mp.pi * t)), [0, 1])
    exact_mp = mp.mpf(16) / (9 * (mp.pi ** 2))
    assert abs(val_mp - exact_mp) < mp.mpf("1e-45")
    print(f"[PASS] 50-dps cosine moment: int_0^1 x d = {mp.nstr(val_mp, 20)} == 16/(9*pi^2)")

    # Green function H(a) checks on core [5/600, 595/600] and tolerance near endpoints
    for label, fn, sgn in [
        ("falling 1-x", lambda x: 1.0 - x, +1),
        ("rising x", lambda x: x, -1),
    ]:
        x, _, vecs = mixed_dn_fem(fn, N=600)
        d = vecs[:, 0] ** 2 - vecs[:, 1] ** 2
        H = green_H(x, d)
        interior = H[1:-1]
        core = H[5:-5]
        if sgn > 0:
            assert np.all(interior > -1e-10) and np.all(core > 0.0), f"Expected H > 0 on core for {label}"
            print(f"[PASS] Green response H(a) > 0 on core [5/600,595/600] for {label:12s}: core_min={core.min():.3e}, min_all > -1e-10, max={interior.max():.3e}")
        else:
            assert np.all(interior < 1e-8) and np.all(core < 0.0), f"Expected H < 0 on core for {label}"
            print(f"[PASS] Green response H(a) < 0 on core [5/600,595/600] for {label:12s}: min={interior.min():.3e}, core_max={core.max():.3e}, max_all={interior.max():.3e}")
    x_u, _, vecs_u = mixed_dn_fem(lambda x: np.ones_like(x), N=600)
    H_u = green_H(x_u, vecs_u[:, 0] ** 2 - vecs_u[:, 1] ** 2)
    assert np.all(H_u[5:295] < 0.0) and abs(H_u[300]) < 1e-12 and np.all(H_u[305:-5] > 0.0)
    print("[PASS] Green response H(a) at uniform 1: |H(0.5)| < 1e-12, H<0 on core (0,0.5), H>0 on core (0.5,1)")


def check_nonconcave_blowup_and_collapse():
    # 1. Terminal step densities near x = 1: exact z tan z = b / (1 - b) and FEM comparison
    for b in (0.1, 0.05, 0.02):
        rhs = mp.mpf(b) / (1 - mp.mpf(b))
        z1 = mp.findroot(lambda z: z * mp.tan(z) - rhs, mp.sqrt(rhs))
        z2 = mp.findroot(lambda z: z * mp.tan(z) - rhs, mp.pi + rhs / mp.pi)
        ratio_exact = float((z2 / z1) ** 2)
        _, lam, _ = mixed_dn_fem(lambda x, bb=b: np.where(x >= 1.0 - bb, 1.0, 1e-6), N=800)
        ratio_fem = float(lam[1] / lam[0])
        assert ratio_exact > 50.0 and ratio_fem > 50.0
        print(f"[PASS] Non-concave terminal step b={b:.2f}: exact ratio={ratio_exact:.4f}, FEM ratio={ratio_fem:.4f}")

    # 2. Two-bump collapse: masses 1/r at r and 1 at 1 -> compliance matrix [[r, r], [r, 1]] * diag(1/r, 1) has eigenvalues 1 +/- sqrt(r)
    for r0, w_b in ((0.05, 0.005), (0.02, 0.003), (0.01, 0.002)):
        mu1 = 1.0 + math.sqrt(r0)
        mu2 = 1.0 - math.sqrt(r0)
        asymp_ratio = mu1 / mu2
        def bump(x, r=r0, w=w_b):
            g1 = (1.0 / r) * np.exp(-0.5 * ((x - r) / w) ** 2) / (math.sqrt(2.0 * math.pi) * w)
            g2 = 2.0 * np.exp(-0.5 * ((x - 1.0) / w) ** 2) / (math.sqrt(2.0 * math.pi) * w)
            return 1e-5 + g1 + g2
        _, lam, _ = mixed_dn_fem(bump, N=1000)
        ratio_fem = float(lam[1] / lam[0])
        assert ratio_fem < 2.5
        print(f"[PASS] Non-concave two-bump r={r0:.2f}: exact compliance ratio={asymp_ratio:.6f}, FEM ratio={ratio_fem:.6f} (< 7.1423)")


def main():
    low_exact, upp_exact = check_bessel_endpoints()
    check_fem_endpoints_and_tents(low_exact, upp_exact)
    check_concave_mixtures(low_exact, upp_exact)
    check_energy_identity_and_affine_derivative()
    check_nonconcave_blowup_and_collapse()
    print("ALL VERIFICATION CHECKS PASSED: verify_sandwich_and_identities.py")


if __name__ == "__main__":
    main()
