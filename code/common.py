"""Pure NumPy + mpmath helpers for the mixed Dirichlet-Neumann vibrating string."""
import math
import mpmath as mp
import numpy as np


def trapz(y: np.ndarray, x: np.ndarray) -> float:
    """Version-independent trapezoidal integral (works on NumPy 1.x and 2.x)."""
    return float(np.sum(0.5 * (y[:-1] + y[1:]) * np.diff(x)))


def besselj_root(nu: mp.mpf, k: int) -> mp.mpf:
    """Compute the k-th positive zero j_{nu, k} of J_nu to current mpmath precision."""
    guess = (k + 0.5 * nu - 0.25) * mp.pi
    return mp.findroot(lambda z: mp.besselj(nu, z), guess)


def sharp_bounds_mp(dps: int = 50):
    """Return (lower_bound, upper_bound, j_{-1/3,1}, j_{-1/3,2}, j_{-2/3,1}, j_{-2/3,2}) at dps digits."""
    with mp.workdps(dps):
        jm13_1 = besselj_root(-mp.mpf(1) / 3, 1)
        jm13_2 = besselj_root(-mp.mpf(1) / 3, 2)
        jm23_1 = besselj_root(-mp.mpf(2) / 3, 1)
        jm23_2 = besselj_root(-mp.mpf(2) / 3, 2)
        low = (jm13_2 / jm13_1) ** 2
        upp = (jm23_2 / jm23_1) ** 2
        return low, upp, jm13_1, jm13_2, jm23_1, jm23_2


def mixed_dn_fem(rho_fn, N: int = 600, k_modes: int = 2):
    """Pure-NumPy piecewise-linear FEM solver for -u'' = lam * rho(x) * u on [0,1], u(0)=0, u'(1)=0.

    Uses exact P1 stiffness K (tridiagonal) and trapezoid-lumped positive diagonal mass M
    via lower Cholesky factorization K = L L^T and symmetric inverse reduction.
    Returns (x_grid, lam[:k_modes], vecs_with_u0) where vecs are normalized by int rho u_i^2 = 1.
    """
    x = np.linspace(0.0, 1.0, N + 1)
    h = 1.0 / N
    K = np.zeros((N, N), dtype=np.float64)
    idx = np.arange(N)
    K[idx[:-1], idx[:-1]] = 2.0 / h
    K[N - 1, N - 1] = 1.0 / h
    K[idx[:-1], idx[1:]] = -1.0 / h
    K[idx[1:], idx[:-1]] = -1.0 / h

    wt = np.full(N, h, dtype=np.float64)
    wt[-1] *= 0.5
    rho_vals = np.maximum(np.asarray(rho_fn(x[1:]), dtype=np.float64), 0.0)
    m_diag = wt * rho_vals

    # K = L @ L.T => K^{-1} = L^{-T} @ L^{-1}. Put z = L.T @ u, then (L^{-1} M L^{-T}) z = (1/lam) z.
    L = np.linalg.cholesky(K)
    Linv = np.linalg.solve(L, np.eye(N, dtype=np.float64))
    A = (Linv * m_diag[None, :]) @ Linv.T
    A = 0.5 * (A + A.T)
    mu, Y = np.linalg.eigh(A)
    order = np.argsort(mu)[::-1][:k_modes]
    lam = 1.0 / mu[order]
    vecs_int = Linv.T @ Y[:, order]
    vecs = np.vstack([np.zeros((1, k_modes), dtype=np.float64), vecs_int])
    for i in range(k_modes):
        norm = math.sqrt(float(np.sum(m_diag * (vecs[1:, i] ** 2))))
        vecs[:, i] /= norm
        # Fix sign convention: u_i'(0) > 0
        if vecs[1, i] < 0.0:
            vecs[:, i] *= -1.0
    return x, lam, vecs


def tent_density(x: np.ndarray, a: float) -> np.ndarray:
    """Unit-height tent T_a(x) on [0, 1], with T_0(x) = 1 - x and T_1(x) = x."""
    if a <= 0.0:
        return 1.0 - x
    if a >= 1.0:
        return x
    return np.where(x <= a, x / a, (1.0 - x) / (1.0 - a))


def green_H(x: np.ndarray, d: np.ndarray) -> np.ndarray:
    """Compute H(a) = int_0^1 min(a, x) (1 - max(a, x)) d(x) dx on grid x."""
    G = np.minimum(x[:, None], x[None, :]) * (1.0 - np.maximum(x[:, None], x[None, :]))
    w = np.empty_like(x)
    dx = np.diff(x)
    w[0] = 0.5 * dx[0]
    w[-1] = 0.5 * dx[-1]
    w[1:-1] = 0.5 * (dx[:-1] + dx[1:])
    return G @ (w * d)
