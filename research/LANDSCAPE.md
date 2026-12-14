# From planar first-passage percolation to the directed landscape

[Landscape v4, 30 pages](archive/20261214T084954Z/landscape.pdf) · [TeX](archive/20261214T084954Z/landscape.tex) · [Hashes and receipts](README.md#the-kpz-scaling-limit) · [Planar v6](archive/20261214T084953Z/planar.pdf)

## Status and scope

This is a proposed proof, checked by its drafter. It has no independent referee report or Lean certification. The [literature revision](SOURCES.md) preserves the statements and numbering of [Landscape v1](archive/20261213T175129Z/landscape.pdf). The companion Planar paper is frozen. Its estimates are **hypotheses** in this paper. The dependence on the long-strip Brownian comparison is particularly important. The one-third exponent by itself does not give the transition law.

| Result | Scope | Location |
|---|---|---|
| Theorem A | Conditional convergence of the four-variable reward to the directed landscape, locally uniformly in law away from equal times, along every deterministic sequence of slopes in the chart | [Statement and consequences](archive/20261214T084954Z/landscape.tex#L125-L159) · [Proof](archive/20261214T084954Z/landscape.tex#L1089-L1091) |
| Theorem B | A characterization of the continuum metric under composition, independence of time intervals, stationarity, bounds, local approximation and two Brownian identities | [Assumptions](archive/20261214T084954Z/landscape.tex#L180-L235) · [Conclusion](archive/20261214T084954Z/landscape.tex#L716-L748) |
| Corollary 6.3 | Determinant martingales for the KPZ fixed point, recovering the exponential moment identity of Rains for a single wedge. This uses no lattice input | [Statement and proof](archive/20261214T084954Z/landscape.tex#L750-L775) |
| Corollaries 10.1–10.3 | Conditional limits of evolutions from profiles, all walks within a vanishing fraction of the fluctuation scale of the optimum, and two angular regimes | [Section 10](archive/20261214T084954Z/landscape.tex#L1092-L1196) |

The lattice time coordinate is a spatial coordinate along the direction of travel. Paths can return to columns they have already visited. The height is the supporting linear functional **minus** the first-passage cost. At a fixed endpoint the opposite convention, passage time minus time constant, gives the reflected GUE Tracy–Widom law. Centering at the mean also subtracts the mean of that law. The limiting process at fixed weight law is the KPZ fixed point. There is no claim of a finite-time KPZ stochastic PDE limit.

## Inputs from Planar v6

All references in this table are to the [133-page version](archive/20261214T084953Z/planar.pdf). The target statements are collected in [Section 7.1 of Landscape](archive/20261214T084954Z/landscape.tex#L789-L844).

| Lattice input | Where it enters |
|---|---|
| [Theorem A](archive/20261214T084953Z/planar.tex#L128-L144) and [(23.16)–(23.17)](archive/20261214T084953Z/planar.tex#L3458-L3478) | Shape expansion, fixed-point moment bounds, uniform conversion from the intrinsic scales to powers of the distance |
| [Proposition 18.4](archive/20261214T084953Z/planar.tex#L2419-L2427) for walks starting or ending in a cell | Uniform bounds on rewards. The one-sided estimate is optimized over the cell size before passing to the parabolic limit |
| [Lemmas 19.1–19.2](archive/20261214T084953Z/planar.tex#L2552-L2574) | Independent strips in the limit, simultaneous bounds in a window, and a competitor inside the tube |
| [Proposition 19.3](archive/20261214T084953Z/planar.tex#L2604-L2623) and [Theorem 19.4](archive/20261214T084953Z/planar.tex#L2661-L2677) | Movement of a geodesic endpoint, localization at a cut, and tightness and moment control of free-terminal costs |
| [Lengths and tilts](archive/20261214T084953Z/planar.tex#L3089-L3104), [Theorem 22.1](archive/20261214T084953Z/planar.tex#L3138-L3144), [Proposition 22.4](archive/20261214T084953Z/planar.tex#L3235-L3246) and [Proposition 23.3](archive/20261214T084953Z/planar.tex#L3358-L3369) | A common positive Gaussian coefficient for arbitrary prices, many starting points, nearby tilts and a range of strip lengths. The argument uses the ordinary strip clause of (22.15) |
| [Lemma 22.2, (22.13)](archive/20261214T084953Z/planar.tex#L3192-L3208) | Comparing the ordinary minimum to one with a single cut. In the same weights its cost lies between the ordinary and fully layered costs |

The two-site comparison determines a common variance across scales by coupling nearby long horizons. The derivative of the expected minimum against an extra price at the origin recovers joint tail probabilities, giving the functional Brownian limit in [Lemma 7.1 and Corollary 7.2](archive/20261214T084954Z/landscape.tex#L845-L898). [Section 8](archive/20261214T084954Z/landscape.tex#L899-L983) treats compactness, composition and spatial localization. [Section 9](archive/20261214T084954Z/landscape.tex#L984-L1091) inserts a short strip. A length average telescopes the unknown endpoint corrections in its mean. Brownian variance two and a parabolic coefficient of one then give the current $td^2/4$ at slope $d$.

## Points to check in the identification

1. **The two ends of a Brownian path.** [Lemmas 3.2 and 3.3](archive/20261214T084954Z/landscape.tex#L282-L371) localize the backward change of height, including its negative tail. In each fixed cumulant order an unused macroscopic interval separates the endpoint from the central barrier. Analytic convergence of the logarithm is proved before computing the derivative at opposite tilts in [Section 3.3](archive/20261214T084954Z/landscape.tex#L372-L397).
2. **Vanishing survival at contact.** [Proposition 4.1](archive/20261214T084954Z/landscape.tex#L398-L508) works first with lifted starting heights. The logarithm of the ratio of two survival weights has a bound independent of the mesh. The reference parameter is strictly smaller than every other parameter, giving decay at distant contacts.
3. **Summing the errors.** [Section 5](archive/20261214T084954Z/landscape.tex#L509-L625) clips the entire approximate output before revealing any variables. For two possible values of one variable the comparison uses the same later variables and a coefficient fixed by the past profile. The errors sum against the reference variance. Exceptional probabilities are paid once per time step. The proof takes the grid limit at fixed step size before refining the time partition.
4. **Inversion.** [Section 6](archive/20261214T084954Z/landscape.tex#L626-L749) uses the left and right first-hit decomposition in [Matetski, Quastel and Remenik, (4.5) and (4.7)](https://arxiv.org/abs/1701.00018v3). On the chosen contour the real part of each squared parameter equals one. Stopping gives the bounds needed to integrate all minors. The series is summed while stopped, and the stop is removed using the bound by one on the resulting probability.
5. **The coupling.** The final step uses the version of [Dauvergne and Zhang, Theorem 1.3](https://arxiv.org/abs/2412.13032v3) with one-time profile laws for all finite rational maxima of narrow wedges. This requires more information than the one-point Tracy–Widom distribution. The variational normalization is the one in [Dauvergne and Virág, Theorem 1.19](https://arxiv.org/abs/2104.08210v4). The check for the landscape itself uses the joint Brownian passage and geodesic coupling in [Dauvergne, Ortmann and Virág, Theorems 1.5–1.8](https://arxiv.org/abs/1812.00309v7).

## One boundary profile

[Boundary v1, 13 pages](archive/20261213T182331Z/boundary.pdf) · [TeX](archive/20261213T182331Z/boundary.tex) · [Hashes and receipts](README.md#the-kpz-scaling-limit)

This supplement gives a second derivation of the lattice implication. It shares the continuum identification in Landscape v1. The two derivations therefore rely on the same proof of the determinant martingales and the same Fredholm inversion. The supplement has also received self-review only.

* **[Theorem A](archive/20261213T182331Z/boundary.tex#L107-L149)** assumes a norm time constant, the pointwise tail bound (1.1) and two quadratic bounds (1.2) about a single tangent for i.i.d. nonnegative edge weights of finite exponential moment. Under these assumptions the four-variable limit is equivalent to a Brownian limit for a single profile. Choose one deterministic horizon much longer than the observation scale, fix its destination and move the start along the transverse line. The Brownian statement concerns the joint law of the whole profile. Normality at a single site is insufficient for this argument.
* **[Theorem B](archive/20261213T182331Z/boundary.tex#L150-L211)** uses the continuum assumptions of Landscape through (2.8). The endpoint calculation in Lemmas 3.2 and 3.3 there applies to a bounded Lipschitz test of the centered output. It transfers Brownian invariance to other drifts. Additivity and a uniform third derivative estimate on short slabs force the current to be quadratic. A fixed change of time then supplies (2.9) in the normalization of Landscape.
* **[Section 3](archive/20261213T182331Z/boundary.tex#L212-L359)** gives the geometric estimates at one tangent. It uses a large ratio of successive distances to compare slopes, allowing intervening directions where no curvature is prescribed. Corollary 3.4 applies the compactness and localization arguments of Landscape Section 8.
* **[Section 4](archive/20261213T182331Z/boundary.tex#L360-L447)** compares different lengths in the same weights. The continuation after a first visit is free to return across the cut. Two tilted exit heights bracket the centered increments simultaneously throughout a starting interval. This gives a bound in total variation of the difference of two profiles on the interval and a common infinite-horizon limit in every finite moment norm.
* **[Section 5](archive/20261213T182331Z/boundary.tex#L448-L519)** takes the lattice limit at a fixed horizon ratio first. Only then does the horizon ratio tend to infinity. The converse uses the local Brownian property in [Matetski, Quastel and Remenik, Theorem 4.14](https://arxiv.org/abs/1701.00018v3). The time normalization uses the error above the tangent at one offset of size $n^{-1/3}$. The resulting quadratic ratio limit allows a slowly varying factor. Planar v3 gives the stronger claim of a fixed curvature.
* **[Corollary 6.1](archive/20261213T182331Z/boundary.tex#L520-L555)** explains how to use [Planar (22.15)](archive/20261213T145302Z/planar.tex#L3205-L3216) for just one length and the exact tangent tilt, using Planar (1.1) to exclude a vanishing coefficient. Only the two-site comparison needs a power rate for this route to fixed units. The multisite comparison still supplies the distributional input. Neither the supplement nor the 28-page paper independently proves it from the weight law.

## One conditional mean

[Mean v1, 21 pages](archive/20261213T190401Z/mean.pdf) · [TeX](archive/20261213T190401Z/mean.tex) · [Hashes and receipts](README.md#the-kpz-scaling-limit)

This is a third route to the same scaling limit, with self-review only. It begins with the [intrinsic estimates through Planar Section 19](archive/20261213T190401Z/mean.tex#L199-L243). It uses the continuum identification in Landscape and the zero-slope argument in Boundary. It does not need the final curvature theorem of Planar or its multisite Gaussian approximation (22.15).

* **[Theorem A](archive/20261213T190401Z/mean.tex#L114-L168)** uses a long strip with the exact terminal tilt. The conditional mean test (M) pairs one later increment with the saving from having an arbitrary finite list of earlier offers. The test is equivalent to convergence in intrinsic units, under the stated estimates. It gives quadratic ratios of the tangent errors and the time exponent $1/3$, allowing a slowly varying factor.
* **[Sections 3 and 4](archive/20261213T190401Z/mean.tex#L294-L456)** turn the test into a spatial martingale. To rule out random quadratic variation, shorten the strip separately at two pairs of starts. For pairs of size $h$ at separation $d$, choose a short strip of typical width comparable to $\sqrt{hd}$. The resulting increments can be approximated in disjoint tubes. This gives a power bound for the covariance of their squares. The converse uses [Matetski, Quastel and Remenik, Theorem 4.14](https://arxiv.org/abs/1701.00018v3).
* **[Proposition 5.1](archive/20261213T190401Z/mean.tex#L457-L570)** concerns the covariance of the gain with a squared Brownian increment across a long interval. At cost scale $q$ its size is comparable to $q^3$. The lower bound forces a competition between maxima on opposite sides of a Brownian increment. The endpoint changes cancel when two independent time intervals are joined. Additivity forces $q(t)^3$ to be comparable to time, giving the geometry needed for the continuum theorem.
* **[Theorem B](archive/20261213T190401Z/mean.tex#L169-L185)** requires a quantitative version at one fixed direction, one horizon and a single displacement at each scale. Prices must still be arbitrary. [Section 6](archive/20261213T190401Z/mean.tex#L571-L690) obtains a rate for expected minima by replacing increments one at a time and summing squared increments over short intervals before estimating the errors. [Section 7](archive/20261213T190401Z/mean.tex#L691-L830) proves approximate additivity on the lattice. Three observations of the profile suffice for the covariance. Summation over doublings gives fixed normalization and a positive classical second derivative at the chosen direction. Uniform assumptions on an interval give Hölder continuity.
* **[Section 8](archive/20261213T190401Z/mean.tex#L831-L872)** derives the quantitative hypothesis from the difference of two instances of [Planar Theorem 22.1](archive/20261213T145302Z/planar.tex#L3086-L3114) and the [cut estimate (22.13)](archive/20261213T145302Z/planar.tex#L3162-L3183). In both responses the test is constant and the upper group is a singleton. The unknown coefficient cancels exactly in (8.2). This still relies on the comparison argument in Planar Sections 24–31 when starting from the weight law alone. The three scaling-limit manuscripts are not independent verifications of that argument.

## The boundary at infinity

[Martin v1, 17 pages](archive/20261213T194449Z/martin.pdf) · [TeX](archive/20261213T194449Z/martin.tex) · [Hashes and receipts](README.md#the-kpz-scaling-limit)

This note treats the limit at infinity, conditional on the convergence on bounded windows in Landscape Theorem A. It also assumes a pointwise tail bound and positive curvature in a neighborhood of the direction. It does not supply independent evidence for the bulk limit.

* **[Theorems A and B](archive/20261213T194449Z/martin.tex#L116-L210)** give a joint limit of the bulk field and normalized differences of passage times to distant vertices. A single column at distance $m_n$ with $m_n/n\to\infty$ suffices for the whole limiting graph. At exceptional directions the graph includes the intermediate profiles as well as both Busemann functions. Convergence of the ordered profiles uses Fréchet distance after filling jumps by normalized maxima.
* **[Section 2](archive/20261213T194449Z/martin.tex#L211-L294)** uses the directional process of [Busani, Seppäläinen and Sorensen](https://arxiv.org/abs/2203.13242v8) and the classification of eternal solutions by [Rassoul-Agha and Sweeney](https://arxiv.org/abs/2605.21366v3). A single real coordinate orders all the limiting profiles, including those at a common direction.
* **[Section 3](archive/20261213T194449Z/martin.tex#L295-L393)** follows successive first visits to bound the change of slope uniformly over the distance of the destination. **[Section 4](archive/20261213T194449Z/martin.tex#L394-L560)** constructs the lattice directional limits at prescribed directions under the curvature and tail assumptions alone. This comparison allows ties. For earlier results on directional limits see [Damron and Hanson](https://arxiv.org/abs/1512.00804v2).
* **[Proposition 5.1](archive/20261213T194449Z/martin.tex#L561-L654)** bounds both downward excursions and upward steps between adjacent sites for a difference of two passage times on a distant column. A threshold on an earlier column locates the possible destinations using weights disjoint from the local test. This avoids paying for the length of the column. The bound is uniform in the chosen distance. It is not a simultaneous assertion over all distances.
* **[Sections 6 and 7](archive/20261213T194449Z/martin.tex#L655-L743)** prove the graph and order assertions. The graph at infinity uses limits of actual vertex profiles at fixed lattice scale. Only the ordered process requires a convention for traversing jumps. Corollary 7.1 gives convergence of all finite joint moments of a selected profile at fixed points in a shrinking window about a deterministic direction.

## Reproducible checks

The [normalization checks](checks/landscape_normalizations.py) require Python with NumPy and mpmath. From the research directory run

~~~sh
OPENBLAS_NUM_THREADS=1 python3 checks/landscape_normalizations.py
~~~

These finite examples check the Airy contour against the diagonal Airy kernel and three shifted wedges, the free-height integral for two barrier sites, the derivative determinant, a two-variable covariance cancellation, and the constants in the Brownian current. They are diagnostics. They do not prove the limiting estimates or validate the assumptions about the lattice.

The [Fredholm checks](checks/landscape_duality.py) compare joint probabilities in five configurations ranging from one source and one destination to three sources and four destinations. Run `OPENBLAS_NUM_THREADS=1 python3 checks/landscape_duality.py` with the same dependencies. For initial heights $h_i$ at $x_i$ and thresholds $b_j$ at $y_j$ the event is

$
h_i+\mathcal L(x_i,0;y_j,t)\le b_j\quad\text{for all }i,j.
$

By [Dauvergne, Ortmann and Virág, Lemma 10.2](https://arxiv.org/abs/1812.00309v7), flipping exchanges the two lists and negates coordinates and heights. A shear of speed $c$ also preserves the probability when we replace $(x_i,h_i)$ by $(x_i,h_i-2cx_i)$ and $(y_j,b_j)$ by $(y_j+ct,b_j-2cy_j-c^2t)$.

There is a direct check on the kernel of [Section 6](archive/20261213T175129Z/landscape.tex#L620-L743). Suppose the $x_i$ are strictly increasing. On the disjoint union of the half-lines $z\le h_i$, take

$
U_\lambda(i,z)=\exp(x_i\lambda^2+\lambda z),\qquad
V_\mu(i,z)=\exp(-x_i\mu^2+\mu z),\qquad
P(i,z;j,w)=\mathbf 1_{i<j}\,p_{x_j-x_i}(z,w),
$

where the last kernel is zero for $i\ge j$. Regard $U$ as a row and $V$ as a column. Then $Z_{\lambda,\mu}=U_\lambda(I+P)^{-1}V_\mu$. Indeed, expand the hit event in (4.2) by inclusion and exclusion. A term with $k$ specified hits integrates the two exterior Brownian segments into $U$ and $V$ and connects the hits by $k-1$ heat kernels. Its sign is $(-1)^{k-1}$. Since $P$ is strictly upper block triangular, the inverse is a finite sum. For one or two sources the script also uses a separate expression obtained by integrating the single Gaussian increment explicitly.

The script compares the two evaluations, the flip and shear, and two quadrature resolutions. In the recorded run the largest discrepancy was $2.7\times 10^{-14}$. As a control, suppressing the subtracted heat kernel on the two-destination side of one flip increased the discrepancy to $0.093189$. These comparisons test signs, factors and indices in an integral formula. They supply no bound on a lattice approximation.

The [ordering checks](checks/boundary_order.py) use only the Python standard library. Run `python3 checks/boundary_order.py` from this directory. They cover all 8,192 zero-one environments on a three-column crossing with three heights, including 5,888 environments with ties at a short-strip exit. A separate example shows why the continuation in (4.3) may need to return across the cut.

The [response checks](checks/mean_response.py) require mpmath. Run `python3 checks/mean_response.py`. Exact arithmetic checks (8.2) on 486 translated-array tests, including 441 with nonzero response difference, and the endpoint cancellation with dependent variables within each region. A separate Gaussian integral at two sites checks the drift derivative and its normalization for four parameter choices.

The [competition checks](checks/martin_threshold.py) use only the Python standard library. Run `python3 checks/martin_threshold.py`. They test 7,703 strict threshold comparisons in 17,408 finite environments, including downward excursions and ties at the cutoff. These tests concern the deterministic comparison in Section 5.

All four PDFs were rebuilt in clean directories and matched their SHA-256 digests. The [archive verification instructions](README.md#verification) include the creation epoch and tool versions.
