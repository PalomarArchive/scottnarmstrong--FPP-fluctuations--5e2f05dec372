"""Finite diagnostics for the response in A conditional mean test for the
directed landscape. No random samples. Uses Python and mpmath.
"""
from fractions import Fraction
from itertools import product

from mpmath import mp


def stationary_response():
    """Average over translations of a periodic array, allowing ties.
    Compute (8.2) both with a lag integral and with one later increment.
    The energy primitive on [-M,M] is evaluated directly at the crossover.
    """
    profiles = [
        (2, 0, 3, 0, 2, 2, -1, 1, 2),
        (0, 0, 1, 2, 1, 0, 1, -2, 3),
        (3, 3, -1, 2, 2, 0, 2, 0, -2),
    ]

    def integral(a, b):
        # Integrate min(a,b+c) before and after c=a-b.
        c, M = a-b, 24
        assert -M < c < M
        return b*(c+M) + Fraction(c*c-M*M, 2) + a*(M-c)

    checked = nonzero = ties = 0
    for v, d, z in product(profiles, (1, 2), (1, 2, 3)):
        for f in product((-1, 0, 2), repeat=3):
            direct = energy = increment = 0
            for shift in range(len(v)):
                def F(i):
                    return v[(i+shift) % len(v)]
                past = [F(i-2)+f[i] for i in range(3)]
                ties += past.count(min(past)) > 1
                S = min(past)
                Sd = min(F(i-2-d)+f[i] for i in range(3))
                V = F(z)
                direct += (integral(S, V)-integral(Sd, V)
                           -integral(F(0), V)+integral(F(-d), V))
                energy += Fraction((Sd-V)**2-(S-V)**2
                                   -(F(-d)-V)**2+(F(0)-V)**2, 2)
                increment -= (S-F(0))*(F(z+d)-F(z))
            assert direct == energy == increment
            checked += 1
            nonzero += increment != 0
    assert nonzero and ties
    print(f"Response cancellation: {checked} cases, {nonzero} nonzero, "
          f"{ties} ties across translations")


def two_sites():
    """For sites -u,v the deterministic height difference is a.
    With variance rate sigma**2, differentiate the expected maximum
    analytically and compare to the covariance integral in (7.2).
    """
    mp.dps = 35
    err = 0
    cases = [(1, 2, 0, mp.sqrt(2)), (.5, 1.75, .9, .65),
             (1.625, .75, -1.5, 2.25), (2, .125, -1, 1)]
    for u, v, a, sigma in cases:
        u, v, a, sigma = map(mp.mpf, (u, v, a, sigma))
        length = u+v
        var = sigma**2*length
        width = mp.sqrt(var)
        second = length**2*mp.npdf(a, 0, width)
        # Linear Gaussian terms have zero covariance with the square.
        # The independent parts of the long increment cancel as well.
        integrand = lambda x: (a+x)*(x**2-var)*mp.npdf(x, 0, width)
        observed = mp.quad(integrand, [-a, mp.inf])/sigma**4
        err = max(err, abs(observed-second))
        assert abs(observed-second) < mp.mpf('1e-27')
        space = (sigma**2/2)**(mp.mpf(1)/3)
        cost = space**2
        assert abs(cost**3/sigma**4-mp.mpf('.25')) < mp.mpf('1e-28')
    print("Two-site second derivative and unit factors: "
          f"{len(cases)} cases, maximum error {mp.nstr(err, 4)}")


def endpoint_terms():
    """Exact discrete check of the split used in (5.4) and (7.8).
    Variables inside the central block can be dependent. The two
    outer changes can be correlated with the outer increments.
    """
    rows = []
    for left, middle, right in product((-1, 0, 2), repeat=3):
        gain = max(0, middle+1)
        change = right**2-left**2
        x = right+middle-left
        rows.append((gain, x**2, (x-change)**2))
    n = len(rows)
    def cov(j):
        return (n*sum(row[0]*row[j] for row in rows)
                - sum(row[0] for row in rows)*sum(row[j] for row in rows))
    assert cov(1) == cov(2) != 0
    print(f"Endpoint cancellation: {n} configurations")


if __name__ == "__main__":
    stationary_response()
    endpoint_terms()
    two_sites()
