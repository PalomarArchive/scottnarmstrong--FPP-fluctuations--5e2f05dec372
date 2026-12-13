"""Independent finite checks for the formulas in landscape.tex.
Use Python, mpmath and NumPy. No external files or random samples are needed.
These checks concern signs, constants and special configurations only.
"""
import math
from itertools import product
import numpy as np
from mpmath import mp

mp.dps = 35

def close(x, y, tol=1e-10):
    assert abs(x-y) < tol * (1+abs(y)), (x,y,abs(x-y))

def airy_free(t, x, height, threshold):
    """Shift the Airy contour to remove x*w**2 analytically."""
    t, x, z = mp.mpf(t), mp.mpf(x), mp.mpf(height) - threshold
    a = mp.root(t, 3)
    return (mp.exp(2*x**3/(3*t**2)-z*x/t)
            * mp.airyai(x*x/a**4-z/a) / a)

def contour():
    u = np.arange(-8, 8.001, 1/32)
    q = np.sqrt(1+u*u)
    return q+1j*u, (u/q+1j) / (64j*math.pi)

def wedge(t, xi, xj, v, w, base, height):
    z, dz = contour()
    left = np.exp(t*z**3/3+(base-xi)*z**2+(height-v)*z)*dz
    right = np.exp(t*z**3/3+(xj-base)*z**2+(height-w)*z)*dz
    return (left[:, None] * right[None, :] / (z[:, None]+z[None, :])).sum()

def check_airy():
    for v in [-2.0, -0.5, 0.0, 0.3, 1.75, 4.25]:
        a = wedge(1, 0, 0, v, v, 0, 0)
        b = mp.airyai(v, 1)**2-v*mp.airyai(v)**2
        close(a, b, 5e-14)
    print("Ordinary Airy diagonal at six thresholds passed")
    for p in [(1.2,-0.43,0.7,-0.4,0.81,0.25,0.36),
              (0.75,0.83,-0.1,1.3,-1.2,-0.45,-0.25),
              (1,1.12,1.12,-1.3,-1.3,0.4,-0.8)]:
        t, xi, xj, v, w, base, height = p
        a = wedge(*p)
        fn = lambda y: (airy_free(t, base-xi, height-y, v)
                       *airy_free(t, xj-base, height-y, w))
        b = mp.quad(fn, [0,5,14,32])
        close(a,b,1e-12)
        print("Shifted wedge", abs(a-complex(b)))

# Barrier on the two sites l,r. Integrate over the two independent Brownian
# sides and a free initial height. Anchor at l and split on the increment D
# to r, according to which of the heights gives the larger allowed anchor.
l, r = mp.mpf('-0.8'), mp.mpf('1.3')
gap = r-l
def two(a,b,h,k):
    return (mp.exp(l*(a*a-b*b)+(a+b)*h)*mp.ncdf((h-k+2*b*gap)/mp.sqrt(2*gap))
          + mp.exp(r*(a*a-b*b)+(a+b)*k)*mp.ncdf((k-h+2*a*gap)/mp.sqrt(2*gap)))/(a+b)

def check_contact():
    h, k = mp.mpf('0.4'), mp.mpf('1.2')
    rows, cols = (mp.mpf('.3'),mp.mpf('.75')), (mp.mpf('.4'),mp.mpf('.95'))
    for a,b in product(rows,cols):
        # Direct integral with free Brownian increment of variance 2*gap
        f = lambda d: mp.exp(l*(a*a-b*b)+b*d-b*b*gap+(a+b)*max(h,k-d)) * mp.npdf(d,0,mp.sqrt(2*gap))/(a+b)
        close(two(a,b,h,k), mp.quad(f, [-mp.inf,k-h,mp.inf]),mp.mpf('1e-23'))
    mat = mp.matrix([[mp.diff(lambda z: two(a,b,z,k), h) for b in cols] for a in rows])
    close(mp.det(mat), 0, mp.mpf('1e-26'))
    print("Two-site anchor, derivative determinant passed")
    def ratio(delta):
        tests = list(product(rows,cols))+[(mp.mpf('.25'),)*2]
        U = [[two(a,b,h+delta*i,k+delta*j) for i,j in product([-1,1],repeat=2)] for a,b in tests]
        def cov(i,j):
            return sum(x*y for x,y in zip(U[i],U[j]))/4 - sum(U[i])*sum(U[j])/16
        return abs(cov(0,3)-cov(1,2))/cov(4,4)
    q = [float(ratio(10**(-j))) for j in range(1,6)]
    print("Two-site swapped covariance error divided by reference variance",q)
    assert q[-1]<1e-5 and all(x>20*y for x,y in zip(q, q[1:]))

def check_current():
    # Optimize -y^2/t-dy and compare against a quadratic physical norm.
    for c, sig in [(1.0,1.0),(1.2,0.6),(0.85,3.8)]:
        a = (2*sig**2/c**2)**(1/3)
        b = c*a*a/2
        close(a*sig**2/(b*b),2)
        close(a*a*c/(2*b),1)
        for t, d in [(1,-2.),(.13,-.7),(1.9,.45)]:
            y = -d*t/2
            close(-y*y/t-d*y, t*d*d/4)
            close(-t*d*d*b/(2*c*a*a), -t*d*d/4)
    print("Brownian variance, signs and current passed")

if __name__ == '__main__':
    check_current()
    check_contact()
    check_airy()
