# Shorter arguments for Planar v2

The links refer to the [source](archive/20261213T142141Z/planar.tex) of the [129-page second draft](archive/20261213T142141Z/planar.pdf). The same proposals apply to [Planar v3](archive/20261213T145302Z/planar.pdf), whose only change is the removal of [four repeated lines](archive/20261213T142141Z/planar.tex#L4956-L4959). The manuscripts and formalization inputs remain unchanged.

A [single stopping argument](#stopping-at-marked-visits) controls the cost and transverse motion of several paths between arbitrarily marked visits. It replaces separate counting arguments in Sections 16, 17 and 20. In Theorem 20.1 it rules out large variation before we count any arrays.

Three further changes simplify the geometry at [a switch](#follow-the-second-path-in-lemma-113), the [prescribed crossings](#use-one-conditioning-event-per-box-in-proposition-291) and the [choice of radii](#choose-one-deterministic-list-in-section-31). The [balance estimate](#integrate-out-the-lag-in-proposition-83) works at finite length. Comparing [nearby tilts](#compare-the-centers-and-scales-together-in-section-23) improves the Hölder exponent obtained from the same approximation error.

These are proposed replacement arguments, conditional on the cited inputs. The hypotheses and fluctuation estimates of Theorem A stay the same.

## Stopping at marked visits

In Sections 14–20 one can use the stopping argument of [Proposition 18.4](archive/20261213T142141Z/planar.tex#L2391-L2439) even before the doubling theorem. Restarting at marked visits gives the variation estimate at the same time. This replaces the counting argument of Lemma 16.1 in both its uses and removes the large-variation case from Theorem 20.1.

### A bound for several paths

Work first in the [secant coordinates of Section 14](archive/20261213T142141Z/planar.tex#L1908-L1953) at large integer length $n$. For a path $\pi$ of displacement $z$ write

$$
r=z_1/n,\qquad x=P(z)/w,\qquad A_*=(T(\pi)-\widetilde\ell(z))/Q.
$$

Prescribe one unit square in these coordinates for each of $p$ starts. With probability at least $1-C\exp(-cv)$ for $v\ge1$, the following holds for every family of $p$ nonempty, simple, pairwise edge-disjoint paths from the respective squares. Mark any vertices in path order, including both endpoints. Let $k$ be the total number of nonempty segments between successive marks. Let $A$ and $R$ be the sums of $A_*$ and $r$ over all the paths. Then

$$
A\ge c\sum_{\text{segments }I}\big(|x(I)|+(-A_*(I))_+\big)-C_0 R-C(v+k).
$$

Here $C_0>0$ and the total time $R$ is signed. The constants are independent of $p$, the squares and the marks. At the later use in Section 18 the same bound holds in the tangent coordinates with $w=W_n$, $Q=Q_n$ and $\ell_t$.

### Proof

Fix $D$ large and $a=D^{4/5}$. Tile the scaled plane by squares of small fixed side. From any one tile, except with probability $C\exp(-c D^\omega)$, segments with $|r|\le1$, $|x|\le D+1$ cost at least $-a/2$ in reduced units and at least $20a$ if $|x|\ge D$ or $r=-1$.

Indeed, cover the possible ends by $O(D)$ tiles. Use Lemma 14.3 to extend both ends by **one** time unit, so anchor displacements are $(r+2+O(\theta),x+O(\theta))$ for small tile size $\theta$. Their time lies in $[1/2,4]$. The norm after the secant subtraction is at least $|x|-C$ by (14.8). Formula (14.9) and the two connections with tail parameter $D^{1/10}$ cost an error at most $C D^{1/5}(1+\sqrt D)=o(a)$. At $r=-1$, nonnegative weights give the lower bound $(ng(t)-C(D+1)w)/Q\to\infty$ at fixed $D$. This proves the test. For the tangent version used after Section 18.1, the change in each connection cost is bounded by (14.7). Now $ne_t(\pm u_n)/Q_n\ge c$ by (18.6). Convexity at zero gives a reduced norm at least $c|x|$ for $|x|\ge r>0$, and it is nonnegative elsewhere. Only this later application uses doubling.

On each path stop on reaching $|r|=1$, $|x|\ge D$, $A_*\le-a$, **or the next mark**, always measuring from the last stop. Include the endpoint as a mark. A step decreases $A_*$ by at most $C/Q$, so every stopped piece costs at least $-2a$ and has $|x|\le D+1$. Call it bad if it costs at most $-a$, or exits transversely or at $r=-1$ for less than $10a$.

Write $j$ for the number of stopped pieces over all paths, $b$ for the number of bad ones and $l$ for the number of good transverse or backward exits. Each piece outside these two classes advances by one unless it ends at a mark. There are at most $k$ such exceptions, and every piece advances by at least $-1$. Hence

$$
j\le R+2l+2b+2k,\qquad
A\ge 12al-2aj\ge4aj-6aR-12a(b+k).
$$

For fixed $j$, cutting the ordered list into $p$ paths gives at most $2^j$ compositions. There are boundedly many first tiles for each path, at most $CD$ possible next tiles per step and at most $2^j$ bad index sets. In each specified bad tile require only existence of the corresponding cheap piece with the indicated displacement bounds. Drop the stopping rule and any conditions on earlier costs. These decreasing events have edge-disjoint witnesses, even if a tile occurs repeatedly. By [Section 2.2](archive/20261213T142141Z/planar.tex#L323-L325) the probability of some list with $b>(j+v)/100$ is bounded by

$$
\sum_{j\ge p}(CD)^j\big(C\exp(-c D^\omega)\big)^{(j+v)/100}
\le C'\exp(-c'v).
$$

Choose $D$ once and then $n$ sufficiently large. The resulting lower bound is $A\ge3aj-6aR-Ca(v+k)$. Every marked segment is a union of stopped pieces. The sum in the claim is at most $(D+1+2a)j$, proving the estimate. In particular no count of possible locations for the marks is needed.

### Applications

* **[Lemma 14.4](archive/20261213T142141Z/planar.tex#L1955-L1977) and [Proposition 18.4](archive/20261213T142141Z/planar.tex#L2395-L2402).** For one segment erase loops first, retaining the displacement. This gives (14.11) with exponential tails for bounded time, and (18.9) in the tangent case, keeping the original treatment of nonintegral and bounded lengths. Reverse and rotate for a prescribed final square. For a subgraph take the actual shortfall there.
* **[Proposition 16.2](archive/20261213T142141Z/planar.tex#L2132-L2149).** Mark the first hits of consecutive faces on the discrete geodesic. With $v=k$, $R=k$ and $A\le C\sqrt k$, the sum of absolute transverse increments is at most $C'k$ except with probability $C\exp(-ck)$ on this cost event. The sum of the negative parts is at most $C'k$ as well, so each piece has cost in a fixed compact interval at fixed $k$. Use the strip comparison as at line 2139. The original costs plus $o(1)$ are admissible epigraph heights. Impose the closed variation bound before taking the limit. Rounding the transverse positions down then adds at most $k$ to the variation. This replaces the application of [Lemma 16.1](archive/20261213T142141Z/planar.tex#L2106-L2121) to the limit copies.
* **[Lemma 17.1](archive/20261213T142141Z/planar.tex#L2232-L2250).** Keep (17.4). Apply the same estimate to the free geodesic in the units at $N=Ln$ with $v=k$. The cost bound $C\sqrt k$ yields total variation plus total negative cost at most $C'k$. The constants are uniform in $L$ by (17.3) and (14.5). This gives (17.5) by counting, without a comparison to independent strip errors.
* **[Lemma 20.6](archive/20261213T142141Z/planar.tex#L2791-L2821).** Use the tangent estimate at $l=\lfloor s/m\rfloor$, marking the $m$ pieces. Take $v=m$. The time is at most $2m$ and the cost at most $C m^{3/4}$ in these units. There are at most $C m^{5/4}$ initial cells by (14.3), absorbed in the exponential bound. Rounding adds at most $m$. For $l$ below the cutoff $l_0$, work at $l_0$ with bounded scale ratios.
* **[Theorem 20.1](archive/20261213T142141Z/planar.tex#L2714-L2748).** Erase loops and mark the first visits at the cuts as in the paper. Use $k$ paths and $m=\lfloor\gamma k\rfloor$ segments per path, $l=\lfloor s/m\rfloor$ and $v=km$. Here the number of marked segments is $km$ and the total scaled time is at most $2km$. The starts allow at most $(Cm)^k$ choices of unit cells. Thus outside probability $C\exp(-ckm)$ every such family with total reduced cost at most $kmQ_l$ has $V(h)\le C_\delta km$, including rounding on the mesh $\delta W_l$. This constant is independent of $\gamma$. For a fixed array apply (20.3) and [Lemma 20.2](archive/20261213T142141Z/planar.tex#L2686-L2705) with $\eta=0$. The probability of total reduced cost at most $\min(1,b/(2\lambda))kmQ_l$ is at most $\exp(-bkm/2)$. The partition count for the ordered columns at [lines 2742–2747](archive/20261213T142141Z/planar.tex#L2742-L2747) costs at most $\exp(C_\delta(m+1)\sqrt{km})$. Choose $\gamma$ small, then $k$ large and $\epsilon$ small for $l$ large. This proves the theorem since $m\asymp k$ and $Q_l\ge Q_{s/k}$. The tilt term in Lemma 20.2 can be omitted for this use.

## Integrate out the lag in Proposition 8.3

[Pages 26–27, lines 1145–1207](archive/20261213T142141Z/planar.tex#L1145-L1207). Keeping the first offer fixed gives an estimate before taking any limit. Write $F=U_N$ and choose a minimizing pair $X,Y$ by a fixed enumeration of the finite paths. This makes the choice measurable jointly in the centers and the field. Set

$$
D_1=\varphi_1'(X-a),\qquad D_2=\varphi_2'(Y-b),\qquad D=D_1+D_2.
$$

Let $M_0$ bound $|D_i|$, $i=1,2$. For $0<h\le1$ compare centers $(a,b)$ and $(a+h,b)$. In physical units the offers before the lag are $p_v i+Q\varphi_1(i/w'-a)$ and $p_v i+Q\varphi_1(i/w'-a-h)$. Strict convexity and (8.9) allow Proposition 3.6. For $B=M_0+1$ the first offer wins on a subinterval of $[-BhQ,BhQ]$ of length exactly

$$
Q\big(Bh+F(a+h,b)-F(a,b)\big),
$$

since the difference of the minima before the lag is bounded by $M_0hQ$. On this whole subinterval use the same first minimizer. With the common terminal price of [line 1181](archive/20261213T142141Z/planar.tex#L1181), the linear terms cancel and its endpoint expense under a shift by $\pm1$ is $\pm QD/w'+O(Q/(w')^2)$.

Integrate (3.14) first with starts restricted to $[-L,L]$ and all starts allowed in the new field. The same length formula holds for the restricted minima. At fixed $N$ send $L$ to infinity. The expected difference tends to zero by equality of the unrestricted laws and monotone convergence using Lemma 8.2. The selected endpoints stabilize and (3.13) bounds the integrated loss uniformly. Using both signs and dividing by $Q^2/w'$ gives

$$
\left|\mathbb E[(Bh+F(a+h,b)-F(a,b))D]\right|\le C(h/w'+w'/Q^2).
$$

Rotate the strip by $\pi$, using the rotated tie rule. The height pair becomes $(j_0-j,j_0-i)$ for any fixed integer $j_0$. Thus $(-Y,-X)$ acquires the common translation $(j_0-tN/\Lambda)/w'$, which we include in both centers. Since $\varphi_2(s)=\varphi_1(-s)$, the rotated minimizer gives $-D$ and the new second center corresponds to $(a,b-h)$. Add the two comparisons to obtain the same bound on

$$
\left|\mathbb E[(F(a+h,b)-F(a,b-h))D]\right|.
$$

On any compact rectangle $K$ in the two centers, the difference in parentheses is $-hD$ up to $O_K(h^2)$ in $L^1(da\,db)$ for every realization. Indeed, testing the minimizer at both shifts gives

$$
\Delta_h^2 F-Ch^2\le F(a+h,b)-F(a,b)+hD_1\le Ch^2,
$$

where $\Delta_h^2 F=F(a+h,b)+F(a-h,b)-2F(a,b)$. The absolute error is at most $3Ch^2-\Delta_h^2 F$. The integral of the second difference over $K$ is $O_K(h^2)$ by cancellation and the Lipschitz bound at the two ends. Apply the same argument to the backward shift in $b$. Hence

$$
\int_K\mathbb E[D^2]\le C_K\left(h+\frac1{w'}+\frac{w'}{hQ^2}\right).
$$

Take $h=\sqrt{w'}/Q$, which tends to zero by (6.16). Split any fixed diagonal shift $s$ into $m$ equal steps. Testing the minimizers at both ends of each step and summing bounds the $L^2$ norm of $F(a+s,b+s)-F(a,b)$ over $K$ and the field by

$$
2|s|\left(\int_{K'}\mathbb E[D^2]\right)^{1/2}+C_K s^2/m,
$$

where $K'$ contains all intermediate translates. Let $n$ and then $m$ tend to infinity. The increments are uniformly bounded. Pass to any locally uniform limit in law, first for rational $s$ and a countable exhaustion by rectangles. Continuity gives (8.17) simultaneously everywhere. The proof of determinism and convexity is unchanged.

## Follow the second path in Lemma 11.3

[Pages 34–36, lines 1482–1566](archive/20261213T142141Z/planar.tex#L1482-L1566). At a switch the last part of the second prefix has strict type 2 throughout. Use it as the middle path. This removes the construction of the band and the crossing count.

Add to [the local tests at a contact](archive/20261213T142141Z/planar.tex#L1338-L1373) the lower bound $d^+(x,y)\ge\mu^+(y-x)-C\delta r$ for the increased weights of [Lemma 2.2](archive/20261213T142141Z/planar.tex#L307-L321). They are functions of the old weights, are independent across edges and still satisfy (U). The same local proof gives (10.4), hence (10.6) for the enlarged tests. This matters because the switch is random.

Fix a large integer $A$. Take $a$ on the first prefix and $b$ on the second at their last visits to the boundaries of the squares of radii $AS,S$ about $z',z$, respectively. Both prefixes start outside by [line 1484](archive/20261213T142141Z/planar.tex#L1484). Put $v=z'-a$ and $w=z-b$. At fixed $A$, for $S$ large and then $m,n$ as in Proposition 11.2,

$$
|\zeta(v)-\zeta(w)|=o(1).
$$

Indeed, if the common suffix reaches distance $S$ from $z'$ in the maximum norm, let $u$ be its displacement to the first such vertex. Each route is within three of optimal. Local tests at scale $O_A(S)$ give

$$
\mu(e)+\mu(u)-\mu(e+u)=o(S)\qquad(e=v,w),
$$

where moving the switch by one site costs $O(1)$ in the norms. In particular $|e+u|\ge cS$. The support at $e+u$ has defect $o(S)$ on each summand, so (10.1) compares both gradients with $\zeta(u)$. Otherwise the terminal point $y$ is within $S$ of $z'$. From each of $a,b$ compare the remaining route to the rounded exit of slope $t$ with $g'(t)=p$. Both exits are within $O_A(S)$ of the switch. The linear part of the price cancels the vertical part of $\ell_t$, and the remaining term $f_1$ varies by $o(S)$. The remaining cost before prices is at most $\ell_t$ of its displacement plus $o(S)$. Split at $z'$ or $z$ and use the lower tests. Since $\mu-\ell_t\ge0$, its value on each of $v,w$ is $o(S)$. Apply (10.1) again.

Join $a$ to $b$ by a minimizing strip path, follow $\pi_2[b,z]$, then use the switch edge to $z'$. Expand $\mu(v-w)$ at $v$ by Theorem 9.1. As $|w|/|v|\le\sqrt2/A$, the local tests and the preceding comparison give

$$
\begin{aligned}
d(a,b)&\le \mu(v)-\zeta(v)\cdot w+CA^{-1/4}S+o(S)\\
&\le d(a,z')-\mu(w)+CA^{-1/4}S+o(S).
\end{aligned}
$$

The middle path costs $d(b,z)$ in the old field. It contains at least $d^+(b,z)-d(b,z)\ge cS-o(S)$ heavy edges by (2.5). Charging $\tau_*$ per edge saves at least $(v_*-\tau_*)(cS-o(S))$ from the original cost $\mu(w)+o(S)$. The switch edge costs $O(\sqrt S)$ by the test on $H_z$. Choose $A$ so the Taylor error uses less than half the linear saving.

The connector stays in the square of radius $DS$ for a large fixed multiple $D$ of $A$, by testing at its first possible exit. With simple pieces the traversal count is $O_D(S^2)$. The ray argument at [line 1486](archive/20261213T142141Z/planar.tex#L1486) makes every translated middle edge fresh. As in Proposition 11.2, require all fresh weights there and on the two connectors to be at most $\tau_*+\eta_S$ with $C_D S^2\eta_S\le1$. This costs at most one unit in total even if a connector repeats a middle edge. Its probability is bounded below independently of $m$ above the cutoff.

## A linear bound for short intervals in Lemma 15.4

[Page 48, lines 2084–2098](archive/20261213T142141Z/planar.tex#L2084-L2098). Assume there is no deterministic zero pair. For compact intervals $I,Y$,

$$
\mathbb P(\mathcal Z_Y\cap[x,x+h]\ne\varnothing)\le C_{I,Y} h
\qquad (x\in I,\ 0<h\le1).
$$

Indeed, the probability $c$ of no zero in $(I+[0,2])\times(Y+[0,1])$ is positive. Each point has positive probability of positive cost, hence by lower semicontinuity the same holds throughout some deterministic closed neighborhood. Use a finite cover and positive association of misses.

Fix $x,h$. Translate $[x,x+h]$ by $2jh$ for integers $0\le j\le1/(2h)$. Count by $N$ the translated intervals hit by $\mathcal Z_{Y+[0,1]}$. Stationarity makes each hit probability at least the one in the display. The intervals are separated, so Lemma 15.3 gives

$$
c(\mathbb E[N])^2\le\operatorname{Var}[N]\le\mathbb E[N].
$$

The claimed bound follows with $2/c$. It excludes fixed atoms. Partitioning $I$ into equal closed intervals and applying Fatou to the hit counts gives finite expected cardinality, since any finite set of distinct hits eventually occupies distinct cells. Rotate to interchange the faces.

In [Proposition 16.2](archive/20261213T142141Z/planar.tex#L2147), restrict all three positions to compact intervals. Cover the middle one by $O(1/h)$ intervals of length $h$. Independence of the two strips bounds the probability of a shared zero position by $O(h^{-1}h^2)$. Send $h$ to zero and exhaust the faces.

## A fixed number of strips in Proposition 18.7

[Page 57, lines 2481–2492](archive/20261213T142141Z/planar.tex#L2481-L2492). Keep the moment estimates and the variance lower bound. The remaining mean bound follows directly from them.

Concatenate $k$ greedy crossings as in Lemma 18.2. Their total reduced cost $H$ is a sum of independent copies of $X_s$ and $H\ge X_{ks}$. For $S=H-k\mathbb E[X_s]$, independence gives $\mathbb E[S^2]\ge ck Q_s^2$ and $\mathbb E[S^4]\le C k^2 Q_s^4$. Thus

$$
\begin{aligned}
c\sqrt{k}\, Q_s &\le \frac{(\mathbb E[S^2])^{3/2}}{2(\mathbb E[S^4])^{1/2}}
\le \tfrac12\mathbb E[|S|]=\mathbb E[S_-]
\\
&\le k\mathbb E[X_s]+\mathbb E[(X_{ks})_-]
\\
&\le k\mathbb E[X_s]+C k^{\beta_+} Q_s.
\end{aligned}
$$

Here we used Hölder's inequality and $\mathbb E[S]=0$, then nonnegativity in (18.5), the negative-part moment bound at length $ks$ and (18.8). Since $\beta_+<1/2$, one sufficiently large fixed $k$ gives the claim, uniformly in $s$ and the slope. The last paragraph of the proposition is unchanged.

## Count shifts once in Corollary 21.7

[Page 69, lines 3000–3008](archive/20261213T142141Z/planar.tex#L3000-L3008). The difference of the two covers controls every shift at once.

For $r\le u$, average over integer translates $0\le j\le W$ of the second problem, subtracting $j$ from its observed heights. Each comparison has the original probability by stationarity and independence. On the same pair of environments, the translated endpoints are allowed at $D+1$, with slack still measured for their own endpoints. A hit requires

$$
j\in\mathcal Y_n^2(D+1,\lambda)-\mathcal Y_n^1(D+1,\lambda)+[-uW,uW].
$$

By Lemma 21.6, except with probability $2\delta$ this set lies in $K_0(D+1,\delta)^2$ intervals of length $4uW$. Counting the integers gives probability at most $2\delta+K_0(D+1,\delta)^2(4u+1/W)$. Take the upper limit as $n\to\infty$ and $r,\lambda\to0$, then let $u$ and finally $\delta$ decrease to zero.

This is uniform as required at [line 3047](archive/20261213T142141Z/planar.tex#L3047). No measurable choice of a cover is needed.

## Bound the cost of any subset of cuts

[Pages 75–76, lines 3295–3324](archive/20261213T142141Z/planar.tex#L3295-L3324). One extension of [Lemma 22.2](archive/20261213T142141Z/planar.tex#L3164-L3182) gives the full estimate (23.8), with no change to the averaging interval.

In the profile bound (22.13) allow $M\le m<3M$, keeping $q$ as in (22.3). This still gives $mL\le N_*$ for large $n$. Impose only a subset $\mathcal C$ of the internal layer cuts. Between successive retained cuts use an ordinary strip, omitting vertical edges at its two faces. Couple all these profiles $F^{\mathcal C}$ by common edge weights. For every fixed $B,r$ in the lemma,

$$
\left\|\max_{\mathcal C}\max_{|y|\le n^B}
\frac{F^{\mathcal C}(y)-F_{mL,q}(y)}{1+|\mathcal C|}\right\|_{L^r}
\le C_{B,r}L^{1/64}.
$$

Projection gives the lower bound zero. In the proof of (22.13) mark the first visits of an ordinary minimizer to **all** internal cuts, together with the actual endpoints. The same proof bounds the absolute slopes of consecutive chords by three. Every chord with intermediate marks omitted has slope a weighted average of these. Apply [Lemma 19.1](archive/20261213T142141Z/planar.tex#L2526-L2532) at allowance $L^{1/64}$ to all pairs of sites of bounded slope on distinct cuts in the prescribed balls. There are polynomially many pairs. For any choice of cuts, concatenate just $1+|\mathcal C|$ strip crossings. The tilt telescopes. On the common exceptional event, all profiles lie between the ordinary and fully layered values, so the same moment bounds apply.

Now $n=kL$, $N=mL$ with $M\le m<2M$ and $m+k<3M$. The profile in length $n+N$ with the single cut at $n$ has value $V_N^*$ at zero, since the two strips use disjoint edge sets. Its expected excess is at most $2CL^{1/64}\le C'n^{1/16}$. This proves Lemma 23.2. The response theorem is still used only on its original range.

## Compare the centers and scales together in Section 23

[Page 78, lines 3394–3432](archive/20261213T142141Z/planar.tex#L3394-L3432). The comparison that gives convergence also gives Hölder continuity. With an error of order $n^{-\chi}$ in (23.13) we obtain the exponent $\chi/(1+\chi)$ for the curvature. The fluctuation scale is unchanged.

At $p=g'(t)$ choose the least $n=k^{20}$ with $w:=Q_n\lambda\ge n^{-\chi/3}$. By (14.3) at consecutive twentieth powers,

$$
w\asymp n^{-\chi/3},\qquad w\le C\lambda\sqrt n,\qquad
w\le C\lambda^{2\chi/(3+2\chi)}.
$$

For a second center $p'$ in the same chart with $|p'-p|\le\lambda$, write $z=Q_n(p'-p)$. Keep $Q=Q_n$, $J$ and $\mathcal H_n$ based at $p$. For $1\le r\le2$ all three arguments below have absolute value at most $3w<1$ for small $\lambda$. The affine terms in (23.3) cancel. Taylor expansion at zero and (23.11), (23.13) give

$$
\frac n{Q^3}a_{r\lambda}(p')
=\frac{\mathcal H_n(z+rw)+\mathcal H_n(z-rw)-2\mathcal H_n(z)}{(rw)^2}
=J''(0)+O(w+n^{-\chi}/w^2)=J''(0)+O(w).
$$

Divide by the same estimate with $z=0,r=1$. Since $J''(0)\ge c$,

$$
\left|\log a_{r\lambda}(p')-\log a_\lambda(p)\right|\le Cw.
$$

With $p'=p$ the rough bound on $w$ is already summable over dyadic scales. Starting on a fixed small compact interval of scales, where $a_\lambda$ is positive and continuous, we obtain $a_\lambda(p)\asymp1$ uniformly. The second difference comparison at $p$ now gives $n\asymp Q^3$ at every chosen length. Hence

$$
n^{-\chi/3}\asymp w\asymp\lambda n^{1/3},
\qquad w\asymp\lambda^{\chi/(1+\chi)}.
$$

Sum the logarithmic bound with this rate over doublings and one last factor in $[1,2]$. It gives uniform convergence to a positive function $a_0$ with error $O(\lambda^{\chi/(1+\chi)})$. Take $r=1$ and $\lambda=|p'-p|$ to get the same modulus for $a_0$.

To identify the limit, let $f=-\psi$, $a<b$ and $h=(b-a)/m$. The identity

$$
h\sum_{j=1}^{m-1}a_h(a+jh)
=\frac{f(b)-f(b-h)}h-\frac{f(a+h)-f(a)}h
$$

gives $\int_a^b a_0=f'(b)-f'(a)$ on passing to the limit. Invert $f'=(g')^{-1}$ as in (23.16). Only the base point $p$ enters the strip comparison. No regularity of the approximating family in $p$ is required.

## Use one conditioning event per box in Proposition 29.1

[Pages 109–113, lines 4739–4955](archive/20261213T142141Z/planar.tex#L4739-L4955). Test what the cost would be if the next box were left alone. This allows a single strength of change and preserves both (P1) and (P2), including every visit.

Use tubes of radius $\epsilon/3$ instead of $\delta_0/10$. For fixed $\epsilon$ and large $K$, the boxes and the connecting walks fit since $P_K w/W_r\to0$. In Lemma 29.3 a short return from outside a tube then requires transverse motion of at least $\epsilon W_r/6$. The parameter $\epsilon$ is fixed before $K$, so the same divergence follows.

Write $P=P_K$. Use just one saving threshold $T$ in (29.7), with $T/P\to\infty$ a power of $\log K$. Choose $B\ge T$ also bounded by a power of $\log K$ so (29.9) is at most $K^{-20}$. Keep the input test and joint event as in [lines 4817–4820](archive/20261213T142141Z/planar.tex#L4817-L4820), listing all disjoint choices of up to two boxes per interval, including omissions. The density bound for a fixed entry is $\exp(2C_2KT^2)$. Call the boxes selected for conditioning active, even when conditioning leaves their weights unchanged.

For one tube let $u_j=U_j/Q_s$ be the minimum cost to anchor $j$ in units of $Q_s$, with the walk confined to that tube. Put

$$
S=\frac{TKQ_s}{2Q_r},\qquad d=\frac{(S-\omega_l)Q_r}{KQ_s}\in[T/3,2T/3]
$$

by (29.5). With the previous choices fixed, compute $u_j^0$ with interval $j$ unchanged. Activate box $j$ exactly when $u_j^0>-jd$. We claim

$$
-B-CP\le u_j+jd\le0.
$$

Start with $u_0=0$. The upper bound is immediate when inactive. When active, extending through the new crossing gives $u_j\le u_{j-1}+2P-T\le-jd$.

For the lower bound in an active step, the new minimizer must visit the box because $u_j<u_j^0$. Stop it at the first visit and complete to the anchor in the unchanged interval for cost at most $P$. The discarded part costs at least $-B-CP$ by (29.8) up to the last visit and (29.6) afterwards. Thus $u_j\ge u_j^0-B-C'P$.

In an inactive step, let $h<j$ be the interval of the last active box visit of a minimizer, using $h=0$ and the initial anchor if none. The walk up to this visit costs at least $u_h-P$, since it can be completed to anchor $h$ for at most $P$. The remainder has old weights, hence

$$
u_j+jd\ge u_h+hd+(j-h)d-P-CP\sqrt{j-h+1}\ge u_h+hd
$$

by (29.6) and $T/P\to\infty$. This proves the claim with a fixed constant.

Use active boxes for the runs in [lines 4890–4935](archive/20261213T142141Z/planar.tex#L4890-L4935). Replace $4B_1$ by $T/2$ and the error $C_6B_2$ by $CB$. As $BQ_s=o_K(Q_r)$ and $TK^{3/4}Q_s\gg Q_r$, the proof gives one run and (29.17). Between first and last active visits the walk stays in the narrower tube by definition. This already handles every segment used in [Section 30](archive/20261213T142141Z/planar.tex#L5168-L5189).

For the full (P2), each of the two remaining ends spans at most $K^{3/4}$ intervals and costs at most $C_{D,H}Q_r$ by (29.15)–(29.16) with one run. Put $h$ equal to the length of those intervals. From the box end, (29.6) bounds the transverse displacement by $C_{D,H}Q_r Q_h+CPQ_h^2=o_K(W_r)$. Thus both endpoints are in $|y|\le D+1$. Split at any visit and apply (29.6) from the two bounded ends to get the same motion bound there. The curve varies by $O_D(K^{-1/4})$, proving (P2). The minimizer for $u_K$ gives (P1) directly. The common event still precedes every choice of curves and offsets.

## Choose one deterministic list in Section 31

[Pages 127–128, lines 5521–5569](archive/20261213T142141Z/planar.tex#L5521-L5569). Keep the first-success involution and the proof through Lemma 31.6. Choose one radius per block using the total mass of successful pairs. This removes the count $a_j$, the separate exponential moment lemma for that count and the concentration estimate for a random list.

**Claim.** There is a deterministic decreasing list of $J\asymp\log n$ radii with consecutive ratios at least $2^B$ and $\mathfrak m(j_*=J+1)\le Cn^{-c}$.

**Proof.** Divide $\mathcal D$ in decreasing order into $J$ full blocks of $2B$ radii and discard the remainder. Let $R_j$ be the first $B$ radii of block $j$ and $\ell_j=B^{-1}\sum_{r\in R_j}\mathbf 1_{L_r}$. By (31.13), on $\mathcal U$,

$$
\sum_j\ell_j\ge J-0.1|\mathcal D|/B\ge J/2.
$$

Put $\Pi_0=1$. Fix $0<\alpha\le p_*/(2C_\Xi)$ so small that $(1+\alpha)^J\le n^{c_1/2}$ with $c_1$ from Proposition 31.5. Choose $r_j\in R_j$ maximizing $\mathfrak m(\Pi_{j-1}\mathbf 1_{G_r})$, and put

$$
\Pi_j=\Pi_{j-1}\mathbf 1_{G_{r_j}^c}(1+\alpha\ell_j).
$$

For every $r\in R_j$ we have

$$
\mathfrak m(\Pi_{j-1}\mathbf 1_{G_r})\ge
\frac{p_*}{2C_\Xi}\mathfrak m(\Pi_{j-1}\mathbf 1_{\mathcal U\cap L_r}).
$$

Indeed, for each fixed site pair apply (31.3) to $\Lambda_o\bar\Lambda_{\bar o}\Pi_{j-1}\mathbf 1_{G_r}$. On $\mathcal U\cap L_r$, with conditional probability at least $p_*/2$, the change in Lemma 31.6 makes $G_r$ hold and preserves both masses and $\Pi_{j-1}$. Every candidate in an earlier block is at least $2^B r$. Now sum over site pairs.

Average over $R_j$. The maximum is at least $\alpha\mathfrak m(\Pi_{j-1}\ell_j\mathbf 1_{\mathcal U})$. Since the contribution removed at the chosen radius is at least this large,

$$
\mathfrak m(\Pi_j)-\mathfrak m(\Pi_{j-1})
\le \alpha\mathfrak m(\Pi_{j-1}\ell_j\mathbf 1_{\mathcal U^c})
\le \alpha(1+\alpha)^{j-1}\mathfrak m(\mathcal U^c).
$$

Sum to get $\mathfrak m(\Pi_J)\le\mathfrak m(1)+Cn^{-c_1/2}$. On $\mathcal U$ with no success, concavity of the logarithm gives $\Pi_J\ge(1+\alpha)^{\sum_j\ell_j}\ge(1+\alpha)^{J/2}$. Apply (31.1) with a sufficiently small exponent and add $\mathfrak m(\mathcal U^c)$. $\square$

The maximizers depend only on integrals over all pairs. The list is fixed before sampling and $2^{-B}\le h$, as required by Lemma 31.3. Use it in [lines 5573–5591](archive/20261213T142141Z/planar.tex#L5573-L5591) and apply the claim directly to the last term. The argument requires no independence between the $L_r$ and no preservation of $\mathcal U$.

## Two preliminary results to use throughout

**Comparison with a free path.** Prove the tail bound of [Lemma 19.1](archive/20261213T142141Z/planar.tex#L2526-L2532) directly in [Lemma 10.1](archive/20261213T142141Z/planar.tex#L1351-L1360) under the earlier hypothesis $|g'(t)|\le\mu_\perp-\kappa$. This bounds $|t|$ in terms of $\kappa$ by [Section 10](archive/20261213T142141Z/planar.tex#L1325-L1330).

For large $v$ and $n\ge C_1v$, follow the full-plane argument of Lemma 10.1 at both ends starting at radius $v$. With $\delta=r^{-1/10}$, summing (10.4) over dyadic $r\ge cv$ costs at most $C\exp(-c v^{3/5})$. The errors of the supporting vectors sum to $O(v^{-1/50})$. If the geodesic reached the terminal ball and then returned to the initial one, the cost between visits to the initial ball would be at least $cn$ by the large-scale test, violating the local upper bound $O(v)$. The prescribed end connections cost $O(v)$ except with exponentially small probability by (2.2) over $O(v^2)$ possible vertices. For $n<C_1v$ prescribe the whole path. Thus $D-T$ has a uniform stretched exponential tail. Taking $v=(\log n)^C$ gives the earlier conclusion. Use [strict convexity](archive/20261213T142141Z/planar.tex#L1873) only later to cover all bounded slopes.

**Conditional sampling.** Move [Lemma 26.2](archive/20261213T142141Z/planar.tex#L4102-L4118) to [Section 2.2](archive/20261213T142141Z/planar.tex#L323-L325). Cite it for the [covariance estimate](archive/20261213T142141Z/planar.tex#L2277), the [sparse change](archive/20261213T142141Z/planar.tex#L2919) and the existing uses in Sections 26 and 29. This gives one proof of the coupling for atomic laws, including the measurable sampling map and the density for simultaneous changes.

## Reuse two comparisons in the proof of the response formula

**Sections 19 and 25.** Give the integral at [(19.14)](archive/20261213T142141Z/planar.tex#L2620-L2630) for unequal lengths once and cite it for [(25.12)](archive/20261213T142141Z/planar.tex#L3914-L3942). Take lengths $l\le l'\le3l$ and their physical slopes $a,a'$. Let $\bar a$ be the weighted average. Order the two slopes as $a_-\le a_+$, carrying their lengths $l_-,l_+$ with them. With $\varsigma=dg'$,

$$
l g(a)+l'g(a')-(l+l')g(\bar a)
=\int_{a_-}^{a_+}\min\{l_-(v-a_-),l_+(a_+-v)\}\,d\varsigma(v).
$$

This follows by integrating the remainders at $\bar a$ on either side. If $|a-t|=X u_l$ and $|\bar a-t|\le\kappa X u_l$ with $\kappa<1$, both slopes lie within $C X u_l$ of $t$ and differ by at least $(1-\kappa)X u_l$. For $X u_l$ small the middle third gives a lower bound $c E_l(X)$ by doubling and (18.6). All three reduced norms are at most $C E_l(X)$ by (18.7). Take $\kappa=\lambda\rho_1$ in Section 19, where the dyadic size $b$ satisfies $b<X\le2b$. Take $\kappa=\rho_1/\rho_2$ in Section 25 with equal lengths. Keep (25.13) and both orientations there. The shrinkage (19.2) needs $l+l'\ge2l$ when controlling the first piece.

**Sections 21 and 27.** Use the proof of [Lemma 21.5](archive/20261213T142141Z/planar.tex#L2936-L2954) again inside [Lemma 27.2](archive/20261213T142141Z/planar.tex#L4387-L4416). Keep the local verification of Proposition 21.4 in layers at line 4399. After loop erasure apply the band argument to the projected simple crossings with accuracy $W_s/J$, retaining the control event at $H$ and $M_1=\lceil J^{40}\rceil$, $J=H^{2G+3}$. There are three points to check.

* Round band endpoints to cuts. Their lengths $l\asymp s/M_1$ are much smaller than the margin $s/H$. Motion on one band is at most $CHM_1^{-\rho}W_s<W_s/(100J)$.
* Use $O(HJ)$ centers and $R W_l=W_s/(10J)$. The box fits by the margin $W_s/H$, and $R Q_l\ge cJ^3 Q_s$.
* Choose $m=\lceil J^{C_1}\rceil$ so $R\le m^\gamma$ and $CM_1 HJm^{-\gamma}\le H^{-1}$. Then choose $\Gamma_0$ so $l/L\ge C_0m$ and $v Q_s\le Q_l/(20\sqrt m)$. The second crossing supplies the exterior avoiding infimum exactly as in Lemma 21.5.

This gives separation at every column of the erased paths and hence at every cut of the original walks. Retain the last paragraph for the common edge.

## Which arguments to keep

Both reviews found that the two passes through Sections 10–13 serve different purposes. In the first pass the dyadic errors in the supporting vectors need only be summed above a growing cutoff. At fixed cutoff the proof sums $j^{-b_1/5}$, where $b_1=a/10$. The initial contact estimate supplies too small an exponent. The [improved contact estimate](archive/20261213T142141Z/planar.tex#L1839-L1858) makes this summable, allowing a fixed translation before the small parameters in [Section 15](archive/20261213T142141Z/planar.tex#L2042-L2055) and [Section 16](archive/20261213T142141Z/planar.tex#L2190-L2192) are chosen.

Keep the [fractional covers](archive/20261213T142141Z/planar.tex#L2750-L2787). Two paths can hit a representative path at different vertices. In [Lemma 21.6](archive/20261213T142141Z/planar.tex#L2990-L2998) one needs a common pair of vertices for the same minimization problem. The mass argument also controls exceptional pairs after conditioning on the exterior.

[Corollary 6.4](archive/20261213T142141Z/planar.tex#L867-L877) and [Theorem 21.1](archive/20261213T142141Z/planar.tex#L2834-L2849) are independent consequences worth retaining. Neither is required to deduce Theorem A.

### Scope of the review

Fable and Neon XHigh each reviewed the TeX source through Section 31. Both found the lag identity and identified results outside the direct proof of Theorem A. Fable suggested combining the estimates on cells and paths. The marked stopping argument above develops this suggestion for several paths. Neon proposed following the second prefix, using one strength of conditioning and exploiting the layered comparison at the join. The proofs above incorporate further changes, including the test of the unchanged interval in Section 29 and the deterministic selection in Section 31.

Neither reviewer reported a mathematical error. In particular, Fable described its review of Sections 27–30 as a consistency check. The [47-item guide](PLANAR.md) locates the detailed arguments in the current manuscript. These notes do not certify the full proof or its formalization.
