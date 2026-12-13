"""Finite Fredholm tests for Section 6 of Landscape v1.
Requires NumPy and mpmath. Set OPENBLAS_NUM_THREADS=1 before running.
No external files, simulations or network access are needed.

P(t, f, b) is the joint probability that h + L(x,0;y,t) <= v for every
(x,h) in f and (y,v) in b. The two computations use a contour integral
and Gaussian quadrature, with analytic scattering data for one or two
sites as a separate check. All tolerances are diagnostic.
"""
from functools import lru_cache

import numpy as np
from mpmath import mp


def flip(sites):
    return [(-x, -h) for x, h in reversed(sites)]


def skew(t, f, b, speed):
    return ([(x, h - 2*speed*x) for x, h in f],
            [(y + speed*t, v - 2*speed*y - t*speed**2) for y, v in b])


def contour(t, rate):
    u = np.arange(-6*rate, 6*rate+1) / rate
    q = np.sqrt(1 + u*u)
    z = q + 1j*u
    dz = (u/q + 1j)/(2j*np.pi*rate)
    return z, dz*np.exp(t*z**3/3)


@lru_cache(maxsize=32)
def phi(difference, gap, rate):
    z, _ = contour(1, rate)
    s = -(difference + 2*z*gap)/(2*np.sqrt(gap))
    with mp.workdps(22):
        return np.array([complex(mp.erfc(complex(w))/2) for w in s])


def scattering(t, f, rate):
    """Anchor a free Brownian path at the first site. Integrate the
    two possible maxima over the increment to the second site."""
    z, _ = contour(t, rate)
    a = z[:, None] + z[None, :]
    d = z[:, None]**2 - z[None, :]**2
    x, h = f[0]
    first = np.exp(x*d + h*a) / a
    if len(f) == 1:
        return first
    assert len(f) == 2
    y, k = f[1]
    second = np.exp(y*d + k*a) / a
    return (first*phi(h-k, y-x, rate)[None, :]
            + second*phi(k-h, y-x, rate)[:, None])


def quadrature(sites, n, depth, sign):
    """Quadrature above (+) or below (-) each of the listed heights.
    P is the strict upper block triangular heat operator."""
    x, h = np.array(sites).T
    assert np.all(np.diff(x) > 0)
    roots, w = np.polynomial.legendre.leggauss(n)
    v = (h[:, None] + sign*(1+roots)*depth/2).ravel()
    weight = np.tile(w*depth/2, len(x))
    x = np.repeat(x, n)
    dt = x[None, :] - x[:, None]
    u = np.where(dt > 0, dt, 1)
    p = np.exp(-(v[None, :] - v[:, None])**2/(4*u)) / np.sqrt(4*np.pi*u)
    return x, v, weight, np.where(dt > 0, p, 0.0)


def via_hits(t, f, rate, n, depth):
    """Inclusion-exclusion over all nonempty sets of hits, grouped by
    their first and last sites. The inverse is a finite polynomial."""
    z, _ = contour(t, rate)
    x, v, weight, p = quadrature(f, n, depth, -1)
    left = np.exp(np.outer(z*z, x) + np.outer(z, v)) * weight
    right = np.exp(np.outer(-x, z*z) + np.outer(v, z))
    return left @ np.linalg.solve(np.eye(len(x)) + p*weight, right)


def probability(t, f, b, rate, n, depth, *, hits=False, heat=True):
    z, dz = contour(t, rate)
    Z = via_hits(t, f, rate, n, depth) if hits else scattering(t, f, rate)
    x, v, weight, p = quadrature(b, n, depth, +1)
    left = np.exp(np.outer(-x, z*z) - np.outer(v, z))*dz
    right = np.exp(np.outer(x, z*z) - np.outer(v, z))*dz
    kernel = (left @ Z) @ right.T
    assert np.max(abs(kernel.imag)) < 2e-12
    if heat:
        kernel = kernel.real - p
    return np.linalg.det(np.eye(len(x)) - kernel.real*weight)


def check():
    coarse, fine = (12, 46, 13), (20, 72, 17)
    cases = [
        (1., [(0., 0.)], [(0., -1.12)]),
        (1., [(-.56, .35), (.60, -.16)], [(.09, -1.33)]),
        (.87, [(-.12, .26)], [(-.92, -.97), (.48, -1.56)]),
        (1.33, [(-.86, .18), (.32, -.36)], [(-.42, -1.68), (.51, -2.02)]),
        (.93, [(-.74, -.33), (-.12, .38), (.63, .14)],
         [(-.94, -1.66), (-.28, -1.15), (.41, -.92), (.98, -1.62)]),
    ]
    error = 0.
    for t, f, b in cases:
        cap = len(f) > 2
        a = probability(t, f, b, *fine, hits=cap)
        results = [
            probability(t, flip(b), flip(f), *fine, hits=len(b)>2),
            probability(t, f, b, *fine, hits=True),
            probability(t, f, b, *coarse, hits=cap),
            probability(t, *skew(t, f, b, .34), *fine, hits=cap),
        ]
        err = max(abs(a - y) for y in results)
        error = max(err, error)
        print(f"{len(f)} x {len(b)}, t={t:.2f}, P={a:.12f}, max error={err:.2g}")
        assert 0.05 < a < .95 and err < 5e-9, (a, results)
    t, f, b = cases[1]
    true_p = probability(t, f, b, *fine)
    no_heat = probability(t, flip(b), flip(f), *fine, heat=False)
    print(f"Maximum discrepancy {error:.2g}")
    print(f"Flip discrepancy on omitting the heat kernel {abs(true_p-no_heat):.6g}")
    assert abs(true_p-no_heat) > .001


if __name__ == "__main__":
    check()
