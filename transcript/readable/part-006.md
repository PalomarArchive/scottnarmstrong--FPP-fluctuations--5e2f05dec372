# Astra session, part 6 of 15 (2026-12-13 04:47:53 – 2026-12-13 07:07:50 UTC)

[index](README.md) · [previous](part-005.md) · [next](part-007.md)
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{One fast crossing and two disjoint crossings}\label{crossings}

For an integer vector~$z$ with~$|z|=\ell$, put~$v=z/\ell$. For~$h\ge1$ define the tube
\[
 \cR(z,h)=\{w\in\Z^2:\ \operatorname{dist}_\infty(w,[0,z])\le h\}.
\]
We give a finite-size lower bound with confinement, with quantitative parameters. In the following proof, the rate~$I_v$ refers to the unrestricted distance.

\begin{lemma}\label{finitelower}
For~$0<\delta<1/10$, $0<a<c_3/4$, $h\ge C\delta^{-C}$ and~$\ell\ge h$, with probability at least~$\exp(-\ell(I_v(a)+\delta))$ there is a path in~$\cR(z,h)$ from zero to~$z$ of cost at most
\[
 \mu(z)-a\ell+\delta\ell .
\]
This holds whenever~$I_v(a)$ is less than a fixed positive constant.
\end{lemma}

\begin{proof}
Take~$m=\lceil C_1\delta^{-3}\rceil$ with~$C_1$ large. Let~$n=k\ell$ with~$k$ arbitrarily large. By the definition of~$I_v$, the event of cost at most~$n(\mu(v)-a)$ from zero to~$nv$ has probability at least~$\exp(-n(I_v(a)+\delta/10))$ for large~$k$. We can require a self-avoiding witnessing path of length at most~$C_0 n$, at cost of at most a factor two in probability. Indeed Kesten's bound excludes longer such paths with exponentially small probability of larger rate, taking~$C_0$ large.

Cut this path successively at first distance~$m$ from the previous cut, allowing a shorter last piece. There are at most~$C_0 n/m+1$ pieces. For each piece record its displacement~$u$ and its cost rounded up to an integer~$t$. There are at most~$\exp(C (n/m)\log(2m))$ lists for~$n$ large. There are at most~$(2m+1)^2$ possible displacements per piece, and the sum of the recorded costs is at most~$n(\mu(v)-a)+C_0n/m+1$, so ordinary composition counting gives the bound. Let
\[
 r(u,t)=-\log\PP\big(\text{a path from zero to }u\text{ in }[-m,m]^2
                      \text{ of cost at most }t\big).
\]
For a given list the cuts have specified positions. All the indicated events must have disjoint witnesses. By the disjoint occurrence inequality and the count, some list satisfies
\[
 \sum u=nv,\qquad
 \sum t\le n(\mu(v)-a+\delta/4),\qquad
 \sum r(u,t)\le n(I_v(a)+\delta/3).
\]
We used~$C\log(2m)/m\le\delta/10$ and large~$k$.

Apply the convex hull theorem of Carathéodory to the average of these vectors~$(u,t,r(u,t))\in\R^4$. After multiplying by the number of pieces divided by~$n$, we have at most five triples~$(u_i,t_i,r_i)$ and nonnegative numbers~$\lambda_i$ satisfying
\[
 \sum\lambda_i\le C/m,\quad \sum\lambda_i u_i=v,\quad
 \sum\lambda_i t_i\le\mu(v)-a+\delta/4,\quad
 \sum\lambda_i r_i\le I_v(a)+\delta/3.
\]
At parameter values~$s=0,m,2m,\ldots$ up to~$\ell$, including~$\ell$ as the final value, require a cumulative number~$\lfloor s\lambda_i\rfloor$ of occurrences of piece~$i$. Concatenate the new pieces between parameter values in a fixed order. The endpoint at~$s$ differs from~$sv$ by at most~$5m$, and each batch has bounded size. All piece boxes stay within~$C m$ of~$[0,z]$. Finis
… [14876 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:47:54</summary>

````text
<current_time_reminder>It is 2026-12-13 04:47:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:48:03*

````text
exec
await eval(load("ep"))("sed -n '405,575p' corridors.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Making a given contact one of the last}\label{activate}

Use~\eqref{lengths} and let~$R$ be a large dyadic radius with~$R/\ell$ sufficiently large. Suppose in the old field that
\begin{equation}\label{old}
 E_p(h,c)\text{ holds},\quad p\text{ is regular above }R,\quad N-p_1\ge4R,
 \quad\text{and the event of Lemma~\ref{find} fails}.
\end{equation}
Choose a minimizing tail from~$p$ to the terminal face for~$V(p)$. Before it first reaches radius~$2R$ from~$p$ it has a good vertex~$x$ of radius between~$R$ and~$2R$. Indeed consider the portion from its last visit to radius~$R$ before then. Let~$y$ be the first subsequent vertex at distance~$\ell$ from~$x$ and put~$z=y-x$. Translate the chord~$[x,y]$ horizontally by an integer of absolute value at most~$2h+3$ so that the translate of~$\cR(z,h)$ stays strictly inside the strip. This is possible since~$N\ge4R$. Denote the translated endpoints by~$\bar x,\bar y$, the translated tube by~$\mathcal H$, and its internal edges by~$A$. They are contained in~$B_x$. In this section redraw the weights internal to~$B_x$, with primes denoting the new field. Let~$S$ be as in Proposition~\ref{onevstwo}. We choose~$K$ and then~$M$ sufficiently large, independently of~$b,h,R$.

\begin{lemma}\label{activation}
Given the old field in~\eqref{old}, with probability at least~$e^{-1.2b h}$ the following hold in the new field.
\begin{enumerate}
\item All distances differ from their old values by at most~$C\ell$. We have~$D'(p)=D(p)$ and both strict witnesses at~$p$ remain within new distance~$h$ with the same strict types.
\item With a fixed~$C_7$,
\begin{equation}\label{gained}
 D'(p)+V'(p)\le U-S+C_7 h .
\end{equation}
\item If two strict minimizing prefixes of opposite types can each be continued from its witness vertex to give a route of adjusted cost at most
\begin{equation}\label{threshold}
 U-S+(C_7+5)h ,
\end{equation}
then at least one of the two witness vertices has arrival time at most~$D'(p)+C_8 R$.
\end{enumerate}
All the costs in the last assertion include the offers, lag and terminal costs.
\end{lemma}

\begin{proof}
Require the first crossing of Proposition~\ref{onevstwo} on~$A$ and the new events~$\mathcal U_x$ and~$\mathcal D_x^{\setminus A}$. The first two are decreasing, so their intersection costs at most a factor~$1/0.99$ in probability relative to the crossing alone, by positive association and~\eqref{rare}. The last event is independent of the crossing and conditionally has probability at least~$0.99$ by goodness. Thus the intersection of all three has probability at least~$0.98e^{-1.1b h}$. Exclude also the event that there are two disjoint crossings as in the second assertion of Proposition~\ref{onevstwo}, \emph{with both paths entirely in~$B_x$}. Its conditional probability is at most~$e^{-1.7b h}$, since these weights have been fully redrawn. This leaves at least the probability asserted.

The old and new upper tests give the first distance 
… [14076 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:48:03</summary>

````text
<current_time_reminder>It is 2026-12-13 04:48:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:48:11*

````text
exec
await eval(load("ep"))("sed -n '665,761p' power.tex; grep -n -E 'Theorem|proposition|vBK|strict comparison' lattice.tex | head -8")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\end{equation}
By~\eqref{dual}, the support vectors differ by at most~$C s^{-\gamma/5}$. Map~$e'$ by lattice symmetries to the slope chart with slope~$s_0$ of absolute value at most one. By strict convexity~$e$ is close enough to be in the same chart with slope of absolute value below~$3/2$. Their derivatives~$g'$ differ by at most~$C s^{-\gamma/5}$. Use~\eqref{initial} with~$l=(\gamma/6)\log s$, noting that~$\exp(c_1(\log l)^\sigma)$ grows faster than any constant times~$\log\log s$.


\section{Improving the estimate for contacts}\label{improve}

We show how~\eqref{elog} reduces the cost of producing a fast crossing. We use the lower large-deviation rate of~\cite[Section~3]{cor}. For rational~$v$ with~$\mx{v}=1$, take~$D v$ integral with~$D$ a positive integer and let
\[
 I_v(a)=\lim_{k\to\infty}
 -\frac{1}{kD}\log\PP\big(T(0,kD v)\le kD(\mu(v)-a)\big).
\]
On a common interval about zero this function is convex, nondecreasing and continuous, with~$I_v(0)=0$ and~$I_v(a)\ge c_1 a^2$ for~$a\ge0$. These follow from~\eqref{gap}, \eqref{basic}, positive association and concatenation.

\begin{lemma}\label{rate}
For every~$K>0$ and all sufficiently large integers~$s$, uniformly in those directions,
\begin{equation}\label{newrate}
 I_v(t)-I_v(r)\le (\log s)^{-K}(t-r)
 \qquad(0\le r\le t\le 1/s).
\end{equation}
\end{lemma}

\begin{proof}
Put~$N=s^5$ and take~$z$ nearest to~$Nv$. Consider a self-avoiding geodesic from zero to~$z$. With probability at least~$1/2$ it has all the following properties, uniformly for large~$s$.
\begin{enumerate}
\item Its length in edges is at most~$C N$, it uses at least~$c_1 N$ edges of weight at least~$v_*$, and its cost is at most~$\mu(z)+N^{3/5}$.
\item On the entire ball of radius~$C N$ about the origin, distances between vertices at Euclidean distance at most~$4s$ differ from the norm by at most~$s^{3/4}$.
\end{enumerate}
Use~\eqref{basic}, the length bound and strict comparison, including~\eqref{basic} for the increased weights. The second assertion follows by a polynomial union bound.

Cut this geodesic successively at first distance~$s$ from the last cut, up to rounding, retaining the last possibly shorter piece. Each nonfinal piece before its last step is in the ball of radius~$s$ about its initial vertex. We claim that every nonfinal piece stays within distance~$s/(\log s)^M$ of its chord, for any fixed~$M>0$ and all sufficiently large~$s$. Indeed at any intermediate vertex the triangle of displacements has norm excess at most~$3s^{3/4}$. Subtract the supporting plane of the full chord. For the first displacement of length at least~$s^{9/10}$ the hypothesis of~\eqref{elog} holds with~$\gamma=1/10$, and we can take~$K$ there larger than~$M+2$. Shorter displacements already satisfy the claim. The first-exit property ensures the projection along the chord is no farther than the far endpoint up to rounding. This proves the claim.

The list of cuts has at most~$C N/s+1$ ent
… [8481 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:48:11</summary>

````text
<current_time_reminder>It is 2026-12-13 04:48:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:48:25*

````text
exec
await eval(load("ep"))("sed -n '220,415p' lattice.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Use Lemma~\ref{directions} at both ends with~$l=(\log n)^B$ for large~$B$. Outside the endpoint balls the path stays strictly between the faces. Connect the endpoints to the first vertices just outside the balls, taking the last exit from the first ball and the first entrance to the final one. The order follows from the free bounds on geodesic lengths between points of either ball, ruling out a return after traveling a distance comparable with~$n$. The connecting vertices are inside the strip by the angle bounds at both ends, and the strip upper tests give the stated expense.
\end{proof}

\section{Competition and the cost of a shift}

Fix~$n,t,\zeta$ as in Theorem~\ref{increments} and~$i<j$. Give the first source~$s_i$ starting time~$\zeta_2 i$ and the second~$s_j$ starting time~$\zeta_2 j+c$, where~$c\in\R$. Put
\begin{equation}\label{two}
 \begin{split}
 A(x)&=\zeta_2 i+d(s_i,x),\qquad B(x)=\zeta_2 j+c+d(s_j,x),\\
 D(x)&=\min(A(x),B(x)),\qquad U=\min(F(i),F(j)+c).
 \end{split}
\end{equation}
Thus~$D(x)+V(x)\ge U$. The strict type of a vertex is~$A$ if~$A(x)<B(x)$, and~$B$ in the opposite case. All vertices on a minimizing prefix from the preferred source to a vertex of strict type have that same strict type. This follows by replacing the prefix up to any vertex with a better or equally good one from the other source. For almost every~$c$, almost surely all vertices and the terminal minimum have strict types, since for fixed weights the exceptional set is countable. We will integrate in~$c$.

For~$h\ge1$ a contact at~$p$ is the event~$E_p(h,c)$ that
\begin{equation}\label{event}
 D(p)+V(p)\le U+h,\qquad
 \{x:d(p,x)\le h\}\ \text{contains vertices of both strict types}.
\end{equation}
The latter vertices are called witnesses. Define
\begin{equation}\label{J}
 J(h)=\int_\R \E\sum_p\one_{E_p(h,c)}\,\diff c .
\end{equation}
Each witness gives a route via that witness costing at most~$U+3h$ from its preferred source, by the Lipschitz bounds for~$D,V$ in~$d$. In particular
\begin{equation}\label{ctimes}
 |F(i)-F(j)-c|\le 3h.
\end{equation}
A route from the first source through~$p$ costs at most~$F(i)+3h$ with the adjustment in~\eqref{stripflat}, using the corresponding witness to approach~$p$. Hence~\eqref{crude} gives
\begin{equation}\label{crudeJ}
 J(h)\le C h(n+h)^2 .
\end{equation}

\begin{lemma}\label{planar}
Two contacts satisfy
\begin{equation}\label{planbd}
 d(p,q)\le |D(p)-D(q)|+10h .
\end{equation}
\end{lemma}

\begin{proof}
Take from each source minimizing prefixes to its strict witnesses at both contacts, and take minimizing terminal paths from~$p,q$ in~\eqref{V}. The two families of prefixes are disjoint by strict types. On a prefix to a witness at~$p$, one has~$D(x)\le D(p)+2h-d(p,x)$. On a tail from~$q$ one has~$D(x)\ge D(q)+d(q,x)-h$, by testing~$U$ at~$x$. Thus a prefix and a tail for distinct contacts cannot intersect if~\eqref{planbd} fails. For the same contact all such intersections 
… [16335 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:48:26</summary>

````text
<current_time_reminder>It is 2026-12-13 04:48:26 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:48:41</summary>

**Setting up thin-box resampling**

</details>

*Tool call — 2026-12-13 04:48:47*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Audit corridors fine. NEW natural-scale contact bound needed to construct branch Palm local weights and IIC. Enlarge definition contact at columnized x, window L longitudinal, w_L=Q_L² transverse, cost Q_L. Use requirement ∃ strict A and B optimizers reaching near-spacetime points with remaining good tails U+H Q_L, and central path U+Q_L. J normalized by L W_L Q_L should be bounded uniformly by fresh rare fast crossing via BK and intrinsic lower+upper. Need erasure preserving candidate privilege near tube up to enlarged allowance ~(Q_R,R,W_R) vs earlier C R. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:48:47</summary>

````text
<current_time_reminder>It is 2026-12-13 04:48:47 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:49:04</summary>

**Analyzing conditional coalescence bounds**

</details>

*Tool call — 2026-12-13 04:49:11*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`New promising tractable theorem! Sharp linear coalescence probability via uniform disjoint geodesic count from interval of size W_s. If k disjoint paths with endpoints in fixed compact box, d_s all costs ~Q, use disjoint occurrence for cheap crossings. p=P(cheap at threshold C Q) maybe near one but need exponential in k for adaptive rare high costs. Trick: split into m slabs such that each independent path has total excess ≤C Q_s, below mean of typical restricted rounded central crossing chain c m Q_{s/m}; entropy choices kill? OR use BKR at *actual minimum over tiny endpoint boxes* plus quantile triangular. Seek uniform tail via pigeonhole crowd many disjoint close geodesics along common corridor and BK little entropy. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:49:12</summary>

````text
<current_time_reminder>It is 2026-12-13 04:49:12 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:49:26</summary>

**Setting up slab counts**

</details>

*Tool call — 2026-12-13 04:49:34*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`BREAKTHROUGH! k disjoint geodesics with starts in W_s, confined R W_s, time m=k^c cuts (W_l≥W_s/m). At every cut heights ordered ⇒ entropy binom(k+M,M) per cut M=O(R m/δ) ≪ k, since monotone labels. For fixed arrays, disjoint occurrence of k×m events of *low passage time from small δ W_l start cell to free tilted terminal* each distribution positive mean c Q_l by regularity soft start! Total ≤C R^P k Q_s ≪ k m Q_l. BK for deficit thresholds via partition function (decreasing nonnegative e^{-λd} product) gives e^-ckm. Geometry first hits ordered for disjoint from ordered face; consider prefixes to column s (first hits) or cuts. Thus expectation maximal disjoint count O(1), sharp coalescence probability ≤C d/W_s (tie issues). Need handle event existence of huge k by R=k^a, tube tail or uniform cell estimates, direction. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:49:34</summary>

````text
<current_time_reminder>It is 2026-12-13 04:49:34 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:49:59</summary>

**Checking extremal path ordering**

**Checking first-hit Bellman decomposition**

**Bounding chord slopes**

</details>

*Tool call — 2026-12-13 04:50:01*

````text
exec
await eval(load("ep"))("sed -n '245,382p' regularity.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


\section{An exponential lower tail across a strip}\label{tails}

In the rest of the proof~$|t|\le1$. Write
\[
 P(z)=z_2-t z_1,\qquad
 A(\pi)=\text{cost of }\pi-\ell_t(\text{displacement of }\pi).
\]
In this section allow paths in the full plane. The following uniform estimate, including the possibility of starting anywhere in a cell, will be useful.
\begin{prop}\label{low}
Let~$s\ge1$ be integral. For an integer~$1\le k\le s$, outside probability~$C e^{-c_1 k}$ every path~$\pi$ from column zero with initial height in an interval of length~$W_s$ to column~$s$ satisfies, for its displacement~$z$,
\begin{equation}\label{amplified}
 A(\pi)\ \ge\ c_2 |P(z)|/Q_s-C k Q_{s/k}.
\end{equation}
The interval is fixed arbitrarily before sampling. In particular for every~$v\ge1$,
\begin{equation}\label{exp}
 \PP\big(\exists\,\pi:\ A(\pi)< c_2 |P(z)|/Q_s-C v Q_s\big)
       \le C e^{-c_1 v}.
\end{equation}
The same holds for a fixed interval on the terminal face with arbitrary starting height.
\end{prop}

We first describe uniform local tests. At length~$m$ use~$m,W_m,Q_m$ for the time, transverse and cost units respectively, that is, coordinates~$(r,x)$ give the physical site~$(mr,tmr+W_m x)$. In these units subtract~$\ell_t$ and divide by~$Q_m$. A chord of time~$r>0$ has reduced norm
\begin{equation}\label{shapecost}
 \frac{mr}{Q_m} e_t\big(W_m x/(mr)\big).
\end{equation}
For~$|x|\le r$ this is at most~$C r$ by convexity. For~$1\le r\le 10$, $|x|\ge10$, and physical slope within~$u_0$ of~$t$, the reduced norm is at least~$c_1|x|^{p_0}$ by~\eqref{both}--\eqref{powers}. At either sign of displacement on the transverse axis we use the same bounds.

For a prescribed pair with~$0<r\le10$ and physical slope of absolute value at most two, the absolute error of the free cost from the norm, in the chosen units, is at most
\begin{equation}\label{pointtest}
 C v^2(r^{1/10}+\sqrt{|x|})
\end{equation}
outside probability~$e^{-v}$, by~\eqref{prior}, \eqref{shift}, \eqref{time}. We use also the connection bound of~\cite[Section~2]{int}. From an anchor to every vertex in a square of side~$\theta_0 a$ directly ahead at time~$a$, $0<a\le1$, the reduced costs are at most
\begin{equation}\label{connection}
 C a^{1/10} v^2
\end{equation}
outside probability~$C e^{-v}$ for~$v\ge1$, for~$m$ sufficiently large depending on~$a$. The same holds for connections to a later anchor. Here~$\theta_0>0$ is a fixed small constant. The change to~$\ell_t$ from the central secant used in that estimate costs at most~$C a+O(1/Q_m)$ on these connections. Recall that~\eqref{connection} follows by using the nested dyadic squares and~\eqref{pointtest} at parameter~$v+C_1(j+1)$ for the~$O(4^{j+1})$ pairs at depth~$j$. For strip costs between two faces use also~\eqref{free}, at an extra failure probability tending to zero. For any fixed bounded positive~$a>1$ the same conclusion with a changed constant follows either by subdivision or by taking length~$[a
… [10327 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:50:01</summary>

````text
<current_time_reminder>It is 2026-12-13 04:50:01 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:50:22</summary>

**Checking weighted BKR bound**

**Justifying weighted BK expansion**

</details>

*Tool call — 2026-12-13 04:50:45*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Sharp theorem proof plan. Use canonical additive lex tie resolving with iid continuous positive second weight, unique geodesics, no repeated vertices even zero. d_N strip [0,N] omit vertical face edges, tilted terminal. First hit Y_s(i) for start i. Monotone by prefix composition or paths: if intersection merge forever, distinct hits imply disjoint in [0,s], order by planar. E #distinct in W_s interval bounded via disjoint occurrence. Lower P(Y_s(i)≠Y_s(j)) ≥c min(1,d/W_s) by stationarity union bound for larger separation C W_s via tube. Upper via E #. Works all s≤N/2 or s=N, extend via interpolation monotonicity. 
Entropy: #distinct k from I of diameter W_s ⇒ k vertex-disjoint first s prefixes. For m=⌈k^.25⌉ pieces of length l≈s/m, cut at first hits, all positions ordered, for each height family at cuts within R W_s of central by monotonicity + rootloc at each extreme, R=k^ε. Need rootloc at cuts s_j≤N/2: assume s≤N/2; s>N/2 use event monotonicity s≥N/2 gives upper. Lower via N terminal any s. Cost bound total: d_s from starts window to chosen endpoints via profiles Lemma cells ≤K R^P Q_s except stretched exp, tilted. d_s comparator valid for actual prefixes. m≫R^{2P}, for k≤1+W_s≤Cs^{1−η}, l→∞ uniformly. Monotone arrays binom(k+M,M) per cut M≤C R m cells width δ W_l ⇒ exp(o(km)). Segment may backtrack, use free times. Free minimum Z=inf over starts in cell and arbitrary terminal at length l of T−ℓ has positive mean ≥c Q_l via reg soft-start lemma and simultaneous strip-free s^1/64 + terminal localization regularity Prop3.1, exp negative tail and bounded positive second. Hence E exp(−λZ/Q_l)≤e^−cλ. Disjoint paths imply product exp(−λ costs/Q_l) ≥exp(−.5cλ k m), integrate rectangular thresholds z_i≥0, indicators certified by disjoint edges ⇒ BK ≤ product moments. Strong exponential e^-ckm. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:50:45</summary>

````text
<current_time_reminder>It is 2026-12-13 04:50:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:51:02</summary>

**Checking entropy-weight bounds**

</details>

*Tool call — 2026-12-13 04:51:10*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`IMPROVED universal crowding theorem! For every k≥C m, m pieces l≈s/m large, chance k disjoint (ordered) paths within strip from W_s interval to s with *total* tilted excess ≤c k m Q_l is ≤e^-ckm. No endpoint confinement assumption. Uniform exp E exp[−λ(Z−δ |P|/Q_l)/Q_l]≤e^-cλ for small δ via continuity + regularity Prop3.1. Thus probability per cell array ≤exp(-c km−ρ∑|h_{ji+1}−h_{ji}|) via BK, absorb cell tolerance ≤δ'W_l. If total variation larger than B k m, crude unconstrained sum over increments e^-ρ/2 paid by large B. If small, k/2 paths stay in range B m cells, but high variation outliers possible and their cost may negative. Better: partition into many good paths using cost individually ≤threshold per path directly (needed case), intersection ≥k/2; for total case count full arrays by *sorting at each cut with sum bounded* ≤ exp(o(k)) via partitions area, even for outliers. At each cut, sum absolute heights ≤CB k m by total variation and initial, #ordered integer lists ≤exp(C√(km)), no dependence on k. m≤c k gives e^−ckm. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:51:10</summary>

````text
<current_time_reminder>It is 2026-12-13 04:51:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:51:34</summary>

**Constructing disjoint path families**

**Setting disjoint corridor widths**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:51:52</summary>

**Choosing initial root scale**

**Choosing spaced fan starts**

</details>

*Tool call — 2026-12-13 04:52:05*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`ADDITIONAL matching construction many disjoint paths. Fan out k ordered deterministic sites spacing D at both ends (total width Dk≤W_s). At dyadic distances x≈k r from nearest end height offsets y_j−t x ≈ D0 j W_r. Slope perturbation through dyadic region ≤D0 u_r, kinetic norm O(Q_r); for each path ~k pieces of duration ≍r, cost mean ≤C k Q_r. Prevent overlap via deterministic disjoint tubes, width constant multiple W_r. Sum over dyadic r gives k Q_{s/k} per path, sharp. Need uniform tube crossing bound with positive prob optimal and stretched moments via cell estimates at multiple scales and geodesic localization. Use thinner time steps r/M for direction shift and tube constants depending D0 via R shift; can force confined *negative* cost steps with constant prob by subdividing fixed J, then exp(-C k²) joint matches rare bound (sum dyadic m -> log k might avoid near ends by typical first, force decreases in center). Thus sharp mean two-sided for total excess and e^-Θ(k²) probability of above average (cheaper) deviation in lattice, and sharp linear coalescence. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:52:05</summary>

````text
<current_time_reminder>It is 2026-12-13 04:52:05 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 04:52:15 UTC

I found a way to control how many disjoint low-cost paths can cross a strip. At each cut their heights are ordered, which sharply reduces the number of possibilities to count. This looks strong enough to give a two-sided estimate for when paths from nearby starts merge. I’ll check the argument for backtracking and ties, including laws with atoms.

*Tool call — 2026-12-13 04:52:17*

````text
exec
await eval(load("websearch"))("wateres",["disjoint geodesics watermelon first passage percolation geometry k nonintersecting paths Ganguly Hegde last-passage KPZ lower bound k^2","geodesic coalescence optimal exponent general first passage percolation planar probability coalescence Alexander 2025 2026"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.1 seconds
Output:

INTERLACING AND SCALING EXPONENTS FOR THE GEODESIC (https://math.berkeley.edu/~alanmh/papers/GeodesicWatermelon.pdf#page=1)
Interlacing and scaling exponents for the geodesic watermelon in last passage percolation (https://arxiv.org/abs/2006.11448)
THE GEODESIC WATERMELON IN LAST PASSAGE PERCOLATION — 17 (https://milindhegde.github.io/papers/watermelon.pdf#page=17)
Coalescence of Geodesics and the BKS Midpoint Problem in Planar First-Passage Percolation (https://link.springer.com/article/10.1007/s00039-024-00672-z)
# GEODESICS, BIGEODESICS, AND COALESCENCE IN FIRST PASSAGE PERCOLATION IN GENERAL DIMENSION (https://projecteuclid.org/journals/electronic-journal-of-probability/volume-28/issue-none/Geodesics-bigeode
Probabilistic and geometric methods in last passage percolation (https://math.berkeley.edu/~mhegde/thesis.pdf#page=142)
Optimal tail exponents in general last passage percolation via bootstrapping & geodesic geometry (https://arxiv.org/abs/2007.03594)
# COALESCENCE OF GEODESICS AND THE BKS MIDPOINT PROBLEM IN PLANAR FIRST-PASSAGE PERCOLATION (https://link.springer.com/content/pdf/10.1007/s00039-024-00672-z.pdf#page=1)
THE GEODESIC WATERMELON IN LAST PASSAGE PERCOLATION 11 (https://math.berkeley.edu/~alanmh/papers/GeodesicWatermelon.pdf#page=11)
Coalescence of finite and infinite geodesics in general last passage percolation | Maths Seminars (https://mathsseminars.leeds.ac.uk/seminars/2026-11-12-malte-hassler-university-of-edinburgh/)
Geodesic trees and exceptional directions in FPP on hyperbolic groups (https://www.sciencedirect.com/science/article/pii/S0001870826002525)
Probabilistic and geometric methods in last passage percolation (https://escholarship.org/uc/item/6z03d405)
Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://www.sciencedirect.com/science/article/abs/pii/S0304414924002047
Geodesics, bigeodesics, and coalescence in first passage percolation in general dimension (https://arxiv.org/abs/2001.08736)
Probability and statistical mechanics — OpenAI Math index (https://kisonecat.github.io/openai-math/probability-and-statistical-mechanics.html)
Coalescence of geodesics and the BKS midpoint problem in planar first-passage percolation (https://arxiv.org/abs/2204.02332)
Geodesics and the limit shape in planar first-passage percolation (https://delphi.science/r/palomar/PALOMAR-2026-12-05-000015)
Optimal tail exponents in general last passage percolation via bootstrapping & geodesic geometry (https://www.researchgate.net/publication/370260767_Optimal_tail_exponents_in_general_last_passage_perc
GitHub - nitromannitol/FPP-Geodesics: First-passage percolation on Z^2: geodesics and limit-shape regularity, with Lean formalization · GitHub (https://github.com/nitromannitol/FPP-Geodesics)
Interlacing and Scaling Exponents for the Geodesic Watermelon in Last Passage Percolation (https://www.researchgate.net/publ
… [599 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:52:19</summary>

````text
<current_time_reminder>It is 2026-12-13 04:52:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:52:23*

````text
exec
let r=await tools.web__run({open:[{ref_id:"https://arxiv.org/abs/2006.11448"},{ref_id:"https://arxiv.org/abs/2204.02332"},{ref_id:"https://arxiv.org/abs/2001.08736"}],response_length:"long"});store('watco',r);text(String(r).split('\n').filter(l=>/^L(9|11|16):/.test(l)).map(l=>l.slice(0,820)).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

L9: # Title:Interlacing and scaling exponents for the geodesic watermelon in last passage percolation
L11: Authors:【5†Riddhipratim Basu】, 【6†Shirshendu Ganguly】, 【7†Alan Hammond】, 【8†Milind Hegde】
L16: > Abstract:In discrete planar last passage percolation (LPP), random values are assigned independently to each vertex in $\mathbb Z^2$, and each finite upright path in $\mathbb Z^2$ is ascribed the weight given by the sum of values of its vertices. The weight of a collection of disjoint paths is the sum of its members' weights.
L9: # Title:Coalescence of geodesics and the BKS midpoint problem in planar first-passage percolation
L11: Authors:【6†Barbara Dembin】, 【7†Dor Elboim】, 【8†Ron Peled】
L16: > Abstract:We consider first-passage percolation on $\mathbb Z^2$ with independent and identically distributed weights whose common distribution is absolutely continuous with a finite exponential moment. Under the assumption that the limit shape has more than 32 extreme points, we prove that geodesics with nearby starting and ending points have significant overlap, coalescing on all but small portions near their endpoints.
L9: # Title:Geodesics, bigeodesics, and coalescence in first passage percolation in general dimension
L11: Authors:【6†Kenneth S. Alexander】
L16: > Abstract:We consider geodesics for first passage percolation (FPP) on $\mathbb{Z}^d$ with iid passage times. As has been common in the literature, we assume that the FPP system satisfies certain basic properties conjectured to be true, and derive consequences from these properties.
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:52:25</summary>

````text
<current_time_reminder>It is 2026-12-13 04:52:25 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:52:47</summary>

**Developing coalescence proof**

**Analyzing tilted-ray coalescence**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:52:53</summary>

**Constructing canonical forest limits**

</details>

*Tool call — 2026-12-13 04:52:57*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Coalescence v1 aim U: canonical lex (secondary iid U[1,2], distinct all finite paths), any tilted s≤N; upper via s'=min(s,floor N/2) for interval W_s', lower via s or N. subseq half-plane common direction coalescing rays via texture first-hit monotonic and tube tightness, any vertical-stationary subseq, existence, local convergence. Might extend all tilt intervals ±1/Q_s by Monge extremes and rootloc in p. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:52:57</summary>

````text
<current_time_reminder>It is 2026-12-13 04:52:57 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:53:17</summary>

**Checking path convergence**

</details>

*Tool call — 2026-12-13 04:53:24*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`NEW quantitative mixing: common env F_N^p(x)−F_N^p(0), N≥2s, x∈[−r,r], r≪W_s. Via Bellman Monge bracket F_N spatial increments by F_s^{p±} uncentered where t_±=t±A u_s so tilted strip endpoints straddle Y_s^N with high probability (rootloc and W_s(t±)≤C√? via doubling, choose A). E sup difference ≤C A^P r/Q_s + e^-A^c√r. Ratio Q_r/Q_s power. Thus long selected Busemann increments exist L^p and decorrelate polynomially in spatial distance. Also coalescence probability *stability of selected first hits* for different tilts via finite number channels + anti-concentration near tie. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:53:24</summary>

````text
<current_time_reminder>It is 2026-12-13 04:53:24 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:53:34</summary>

**Checking conditional centering**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:53:43</summary>

**Analyzing F_T-F_S variation**

**Establishing uniform BV drift**

</details>

*Tool call — 2026-12-13 04:53:46*

````text
exec
await eval(load("ep"))(`curl -fsS --max-time 10 https://mempool.space/api/blocks/tip/height;echo; python - <<'PY'
from pathlib import Path
for nm in ['regularity','profiles','directions']:
 print(nm,[l[:100] for l in Path(nm+'.tex').read_text().splitlines() if '\\\\begin{lemma}' in l or '\\\\begin{prop}' in l])
PY`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

979918
regularity ['\\begin{lemma}\\label{short}', '\\begin{prop}\\label{low}', '\\begin{lemma}\\label{local}', '\\begin{prop}\\label{mean}', '\\begin{lemma}\\label{soft}']
profiles ['\\begin{lemma}\\label{cells}', '\\begin{prop}\\label{rootloc}', '\\begin{lemma}\\label{local}', '\\begin{prop}\\label{press}', '\\begin{prop}\\label{CM}']
directions ['\\begin{lemma}\\label{windows}', '\\begin{lemma}\\label{treelemma}']

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:53:47</summary>

````text
<current_time_reminder>It is 2026-12-13 04:53:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:53:53*

````text
exec
let s=String(load("watco"));text(s.split("\n").filter(l=>/^L(17|18|19)\:/.test(l)).map(l=>l.slice(0,720)).join("\n"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

L17: The notion of a geodesic, a maximum weight path between two vertices, has a natural generalization concerning several disjoint paths: a $k$-geodesic watermelon in $[1,n]^2\cap\mathbb Z^2$ is a collection of $k$ disjoint paths contained in this square that has maximum weight among all such collections. While the weights of such collections are known to be important objects, the maximizing paths have been largely unexplored beyond the $k=1$ case.
L18: For exactly solvable models, such as exponential and geometric LPP, it is well known that for $k=1$ the exponents that govern fluctuation in weight and transversal distance are $1/3$ and $2/3$; that is, typically, the weight of the geodesic on the route $(1,1) \to (n,n)$ fluctuates around a dominant linear growth of the form $\mu n$ by the order of $n^{1/3}$; and the maximum Euclidean distance of the geodesic from the diagonal has order $n^{2/3}$.
L19: Assuming a strong but local form of convexity and one-point moderate deviation bounds for the geodesic weight profile---which are available in all known exactly solvable models---we establish that, typically, the $k$-geodesic watermelon's weight falls below $\mu nk$ by order $k^{5/3}n^{1/3}$, and its transversal fluctuation is of order $k^{1/3}n^{2/3}$. Our arguments crucially rely on, and develop, a remarkable deterministic interlacing property that the watermelons admit.
L17: The statement is quantified, with power-law dependence of the involved quantities on the length of the geodesics.
L18: > The result leads to a quantitative resolution of the Benjamini--Kalai--Schramm midpoint problem. It is shown that the probability that the geodesic between two given points passes through a given edge is smaller than a power of the distance between the points and the edge.
L19: > We further prove that the limit shape assumption is satisfied for a specific family of distributions.
L17: The assumptions are roughly as follows: (i) the fluctuation scale $\sigma(r)$ of the passage time on scale $r$ grows approximately as a positive power $r^\chi$, in the sense that two natural definitions of $\sigma(r)$ and $\chi$ yield the same value $\chi$, and (ii) the limit shape boundary has curvature uniformly bounded away from 0 and $\infty$ (a requirement we can sometimes limit to a neighborhood of some fixed direction.) The main a.s.
L18: consequences derived are the following, with $\nu$ denoting a subpolynomial function and $\xi=(1+\chi)/2$ the transverse wandering exponent: (a) for one-ended geodesic rays with a given asymptotic direction $\theta$, starting in a natural halfspace $H$, for the hyperplane at distance $r$ from $H$, the density of "entry points" where some geodesic ray first crosses the hyperplane is at most $\nu(r)/r^{(d-1)\xi}$, (b) the system has no bigeodesics, i.e.
L19: two-ended infinite geodesics, (c) given two sites $x,y$, and a third site $z$ at distance at least $\ell$ from $x$ and $y$, the proba
… [287 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:53:53</summary>

````text
<current_time_reminder>It is 2026-12-13 04:53:53 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:54:10</summary>

**Estimating boundary intensity**

**Combining tilt and Busemann**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:54:23</summary>

**Testing a \(k^2\) decomposition**

**Seeking a planar bound**

</details>

*Tool call — 2026-12-13 04:54:28*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Corollary intensity of first hits in stationary half-plane sharp via mass transport. Potential midpoint estimate: for equal-displacement geodesics shifted vertically, number M distinct first hits at middle limited by max cardinality k of disjoint prefixes/suffixes (low-cost constrained). Pair with different hits cannot intersect on both prefixes and suffixes under lex uniqueness. Ramsey M≤4^k gives integrability via e^-ck² crowd if high-cost exceptional thresholds controlled. Better deterministic polynomial via counting *bottleneck sets* of early and late cross-sections hitting all geodesics (Menger) or decompose family into endpoints discretization. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:54:28</summary>

````text
<current_time_reminder>It is 2026-12-13 04:54:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:54:42*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`BREAKTHROUGH! For monotone family of strip geodesics (0,y_i)→(n,z_i=y_i+d), Monge assignment ⇒ simultaneous calibrating vertex potential D via Kantorovich dual start lags. Every directed path in union has total cost D(end)−D(start), on concatenating original prefix/suffix forms geodesic for cross endpoints. Use directed Menger on union of early slab segments to obtain cut of size bounded by max disjoint count. Same late slab; any geodesic passes one ordered pair of bottlenecks, subpath unique ⇒ at most product distinct middle hits. Gives SHARP midpoint O(W_n^-1) strip via vertical shifts and uniform endpoint estimates. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:54:42</summary>

````text
<current_time_reminder>It is 2026-12-13 04:54:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:54:53*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Idea free plane: divide start shift families into groups spaced ≥polylog to ensure outside direction. Better use simultaneous small-cost calibrated lags with slack O(polylog) per switch? Menger paths may switch arbitrarily. For any geodesics with nearby endpoints in plane, can compare costs T vs D strip up to polylog uniform, hence approximate potential calibrating every subpath up to O(polylog). Network flow alternative: use Menger on *low-cost disjoint flow LP with length penalty*. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:54:54</summary>

````text
<current_time_reminder>It is 2026-12-13 04:54:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:55:16*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`BREAKTHROUGH ALL FREE MIDPOINT! Fractional hitting λ on vertices of strip early crossings of total cost ≤C Q. Max fractional packing ≥k ⇒ min-cost integer flow k paths with total ≤k C Q via LP integrality (signed adjusted edge cost τ−ℓ, cycles nonnegative). Impossible by disjoint theorem, hence LP dual cover λ total ≤K. Similarly late. Products λ⊗λ' mass≥1 on pair sets for each distinct central subpath, disjoint supports by lex uniqueness. M≤KK', no Monge or stationarity needed at all. Handles any paths with endpoints free, any family whose total reduced cost small; interior rooted subpaths costs low via regularity Prop3.1 lower on outer pieces, root localization via inequalities. Gives sharp O(W_n^-1) midpoint upper via shift. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:55:16</summary>

````text
<current_time_reminder>It is 2026-12-13 04:55:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:55:31*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`SITE event remove overhang: average by translation over rectangle of longitudinal size ~n and transverse W_n. Families endpoints vary in n×W narrow tubes around central ray near initial and terminal. Simultaneous all T≈shape upper via anchor caps using intrinsic Lemma2.1 or cover and point. Lower outer segments for arbitrary start cells via cap from fixed earlier anchor to starts + regularity Prop3.1 exp, gives all crossings central in W tight and costs low. Fractional hitting λ on early/late, total expected sites of union central ≤Cn K² by geodesic length uniformly (Kesten + simultaneous). Divide n W by translation to get P(any prescribed bulk vertex)≤C/W. Matching sup lower via fixed transverse tube. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:55:31</summary>

````text
<current_time_reminder>It is 2026-12-13 04:55:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:55:55</summary>

**Checking geodesic tie handling**

**Checking Monge decomposition**

</details>

*Tool call — 2026-12-13 04:56:00*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Corollary sharp strip fixed point coalescence shifted endpoints: if paths (a,b) and (a',b') a≤a',b≤b' share v, then all intermediate paths through v via Monge cross property and sector uniqueness for fixed target (ordered subtree leaves). Thus central core labels contiguous along monotone pairs. For endpoint shifts r≤W, P(no common segment crossing central half)≤C r/W by stationarity counting bounded M central classes. Lower? may use supremum shifts larger than W, chaining requires label equivalence relation for central crossings. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:56:00</summary>

````text
<current_time_reminder>It is 2026-12-13 04:56:00 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 04:56:07 UTC

The disjoint-path bound led to a new midpoint argument. A fractional cover of cheap crossings on either side of the midpoint bounds the number of possible central path segments. Averaging over translations then gives a proposed \(C/R(n,t)^2\) upper bound for visiting a specified bulk vertex, including for undirected paths that backtrack. I’ll write out the proof with the tie-breaking rule explicit.

*Tool call — 2026-12-13 04:56:07*

````text
exec
await eval(load("ep"))(`curl -fsS --max-time 10 https://mempool.space/api/blocks/tip/height;echo; sed -n '220,262p' intrinsic.tex; head -30 directions.tex`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

979918
Write~$\COST^n_h(x,y)$ for the reduced strip cost from the vertex at transverse coordinate~$x$ on the first face to that at~$y$ on the last face of the strip of length~$[hn]$, $h>0$. The vertices have heights~$wx$ and~$t[hn]+wy$, required to be integers. Other arguments are assigned value~$+\infty$. We can use different rounding of the longitudinal length within a bounded distance for fixed~$h$. This does not affect the limits on bounded transverse windows, since~\eqref{strip}, the triangle inequality for free costs and the maximum of polynomially many bounded-length prescribed costs give a difference~$o_{\PP}(1)$ after rounding to the corresponding nearest vertices. The same applies to a common change of grid phase by~$O(1/w)$. In consecutive strips we center on the same line of slope~$t$, subtracting the first-face phase by integer translation when comparing laws. The omitted face edges give independence of the strip fields.

\subsection{Uniform estimates}
The following are useful forms of the cell estimates of~\cite[Sections~4 and~6]{sc}. We include details to specify the uniformity at scales without an expansion of the shape. For a fixed forward displacement~$(r,x)$, with~$nr$ integral and physical slope of absolute value at most two, the absolute error of the free cost from the norm, divided by~$Q$, is at most
\begin{equation}\label{pair}
 C v^2\big(P_0(r)+\sqrt{|x|}\big),\qquad
 P_0(r)=\begin{cases}r^\rho&0<r\le1,\\ \sqrt r&r\ge1,\end{cases}
\end{equation}
outside probability~$e^{-v}$ for~$v\ge1$. Indeed the term for changing slope by~$ux/r$ in~\eqref{shift} is~$C\sqrt{w|x|}\le C Q\sqrt{|x|}$. Use~\eqref{prior}, \eqref{time}. For a rounding error of bounded size in the physical heights, the additional term before dividing by~$Q$ is bounded by~$C v^2$, even at the last scales.

\begin{lemma}\label{cell}
In the coordinates above the following hold.
\begin{enumerate}
\item From an anchor to a square of side~$\theta a$ centered directly ahead of it at time~$a$, $0<a\le1$, the free reduced costs to \emph{all} lattice vertices of that square are at most
\begin{equation}\label{connect}
 C a^\rho v^2
\end{equation}
outside probability~$C e^{-v}$, for~$v\ge1$. Here~$\theta>0$ is a fixed small constant and~$n$ is sufficiently large depending on~$a$. The same holds for connections from the square to a later anchor. For endpoints on a fixed face and anchors on another face with longitudinal distance~$[an]$, the upper bound applies to strip costs as well, allowing another error event of probability tending to zero.
\item Fix~$h>0$. For any~$i,j\in\Z$, for all endpoints with~$x\in[i,i+1]$, $y\in[j,j+1]$, the free reduced costs across this strip satisfy
\begin{equation}\label{celllower}
 \text{cost}\ge c_1 |i-j|-Z_i
\end{equation}
where the same~$Z_i\ge1$ works for every~$j$ and
\begin{equation}\label{Z}
 \PP(Z_i>v)\le C_h e^{-c_h v^\omega}\qquad(v\ge1)
\end{equation}
for some~$\omega>0$. The constant
… [4440 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:56:08</summary>

````text
<current_time_reminder>It is 2026-12-13 04:56:08 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:56:33</summary>

**Choosing first-hit cuts**

**Proving fixed-vertex convexity**

**Grouping central signatures**

</details>

*Tool call — 2026-12-13 04:56:41*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Core cut choices early [a,b] with last a before first b, late [c,d] first d after last c. Thus all middle visits sandwiched for each path. For free midpoint no overhang tests needed. For strip shifted endpoints coalescence interval property via Monge dual outer + fixed-target tree. Intermediate endpoints through p,q might differ by early/late returns; exclude macros overhang uniformly by ordinary estimates + directional non-negativity of raw and support deficit O(n) away from t. Thus signatures (ordered lists of visits to central slab) constant throughout intervals sharing such pair, changes count ≤λ⊗λ'. Lower horizontal shift via stationarity and endpoint spread at middle using tight paths. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:56:41</summary>

````text
<current_time_reminder>It is 2026-12-13 04:56:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:57:20*

````text
exec
store("crdn",`async(s,mode)=>await eval(load("epfile"))('crowding.tex',s,mode)`)
let h=(await eval(load("readEP"))("directions.tex")).split("\\newcommand{\\Hd}")[0].replaceAll("Directions with one-third fluctuations","Disjoint paths, midpoints and coalescence")
await eval(load("crdn"))(h+String.raw`
\newcommand{\one}{\mathbf 1}
\newcommand{\YY}{\mathcal Y}
\newcommand{\CC}{\mathcal C}
\newcommand{\HH}{\mathcal H}
\newcommand{\FF}{\mathcal F}
\newcommand{\EE}{\mathcal E}
\newcommand{\LL}{\mathcal L}
\newcommand{\TT}{\mathcal T}
\newcommand{\ZZ}{\mathcal Z}
\newcommand{\nep}{\varepsilon}
\title{Disjoint paths, midpoints and coalescence\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent We use the proposed passage-time estimates in the companion papers to study several paths at once. If many vertex-disjoint paths start in a window of the natural transverse width, the probability of a small total cost decays exponentially in the square of their number. The key is to count their ordered heights at successive cuts. We then cover all cheap paths by nonnegative vertex weights of small total mass, using a flow argument. Two such covers control the collection of central segments of geodesics. We obtain a midpoint upper bound at the reciprocal transverse scale and two-sided estimates for coalescence in strips. The argument allows atoms in the weight law with a specified choice of paths.

\section{Setting and results}

On the unoriented edges of the square lattice take independent nonnegative weights of common law~$\nu$ with~$\tau_*=\inf\operatorname{supp}\nu$. Assume
\begin{equation}\label{U}\tag{U}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\tau_*=0,\\
  \nu(\{\tau_*\})<\vec p_c &\text{if }\tau_*>0.
 \end{cases}
\end{equation}
The thresholds are for ordinary and oriented bond percolation. Write~$T$ for unrestricted passage time and~$\mu$ for the time constant. Set~$g(t)=\mu(1,t)$, fix~$|t|\le1$, and use
\[
 p=g'(t),\qquad \ell(z)=z_1 g(t)+p(z_2-tz_1),\qquad P(z)=z_2-tz_1 .
\]
For a path~$\pi$ from~$x$ to~$y$ define its reduced cost by
\[
 A(\pi)=\sum_{e\in\pi}\tau_e-\ell(y-x)
\]
with multiplicities in the sum. This cost is additive under concatenation. For~$s\ge1$ put
\begin{equation}\label{scales}
 d_t(u)=\tfrac12(g(t+u)+g(t-u)-2g(t)),\qquad
 s d_t(Q_s^2/s)=Q_s>0,\qquad W_s=Q_s^2.
\end{equation}
The companion estimates identify~$Q_s$ as the scale of standard deviation and~$W_s$ as the transverse scale. Section~\ref{inputs} lists the inputs. All statements using these estimates are subject to checking the proofs of those papers.

A strip of length~$s$ is the part of the lattice between two columns at integer distance~$s$, with the vertical edges on its faces omitted. We write~$d_s(i,j)$ for the strip distance between the sites at heights~$i,j$ on its initial and terminal faces. We take~$s\ge2$ when using these distances. A crossing goes from the initial face to the terminal face. The paths in this paper may backtrack in the longitudinal coordinate. Constants are uniform in~$t$ and can depend on the law. Brackets~$[\,\cdot\,]$ mean nearest integer rounding with a fixed rule for ties.

\subsection{The cost of disjoint crossings}

\begin{thm}\label{crowd}
Under~\eqref{U} there are~$c,\epsilon>0$ and an integer~$k_0$ such that the following holds for integers~$k_0\le k\le\epsilon s$. Let~$I$ be an arbitrary specified interval of heights of length~$W_s$. Then
\begin{equation}\label{crowdest}
 \PP\left(
 \begin{array}{c}
 \text{there exist~$k$ vertex-disjoint strip crossings~$\pi_i$ from~$I$}\\
 \text{with }\sum_{i=1}^k A(\pi_i)\le c k^2 Q_{s/k}
 \end{array}\right)\le e^{-c k^2}.
\end{equation}
There is no restriction on the terminal heights.
\end{thm}

For instance, on a ray with~$Q_s\asymp s^{1/3}$ for all large~$s$, the threshold for total excess is of order~$k^{5/3}s^{1/3}$. Compare the scale in the work of Basu, Ganguly, Hammond and Hegde~\cite{BGHH} on disjoint upright paths in last-passage percolation. Our proof uses a positive expected cost for a small interval of possible starts, disjoint occurrence, and the number of ordered lists with prescribed total size.

\subsection{Midpoints in the full plane}

When choosing geodesics, use an independent family of secondary edge weights, uniform on~$[1,2]$, and minimize the pair of total costs in lexicographic order, giving priority to the original cost. Use the same secondary weights in all choices. Thus a pair of vertices has a unique selected simple geodesic almost surely, simultaneously for all pairs. Indeed the primary minimum exists, there are finitely many candidate simple paths of cost below any fixed bound from a fixed vertex almost surely by the usual length estimate, and distinct simple paths with a common starting point have distinct edge sets. Secondary costs of cycles are strictly positive. Every subpath is selected between its endpoints. This convention is used also in strips and for tilted costs, with the tilt applied to the primary cost only. Only Theorem~\ref{crowd} and the covering argument below concern arbitrary crossing paths.

Let~$\pi_{n,t}$ be the selected full-plane geodesic from zero to~$(n,[nt])$.
\begin{thm}\label{bks}
Assume~\eqref{U}. For each~$0<\alpha<1/2$ there exist~$c_\alpha,C_\alpha>0$ such that, uniformly for large~$n$ and integers~$\alpha n\le i\le(1-\alpha)n$,
\begin{equation}\label{mid}
 \frac{c_\alpha}{W_n}\le
 \sup_{j\in\Z}\PP\big((i,j)\in\pi_{n,t}\big)
       \le\frac{C_\alpha}{W_n}.
\end{equation}
The same inequalities hold for the event that the first hit of column~$i$ is at height~$j$.
\end{thm}

In particular the upper bound applies at a specified midpoint, with the lower bound here for the most probable height. The upper bound for visits counts even those after backtracking. We will average over both longitudinal and tr
… [195 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:57:20</summary>

````text
<current_time_reminder>It is 2026-12-13 04:57:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:57:58*

````text
exec
await eval(load("crdn"))(String.raw`
\subsection{Coalescence in strips}

For the strip~$[0,N]\times\R$, choose for each~$i$ the path minimizing
\begin{equation}\label{tilt}
 F_{N,p}(i)=\min_{y\in\Z}\{d_N(i,y)-p(y-i)\}.
\end{equation}
The strict gap between~$|p|$ and~$\mu(0,1)$ ensures existence and finiteness of candidate endpoints by the ordinary passage-time estimates. Let~$Y_s(i)$ be the height of its first visit to column~$s$. If two of the paths meet, they have the same continuation, by the choice rule. Thus~$Y_s(i)=Y_s(j)$ means they have joined by their first visits to that column.

For a second choice of boundary conditions let~$\gamma_i$ be the selected strip geodesic from~$(0,i)$ to~$(N,i+[Nt])$. Fix~$0<\alpha<1/2$. Let~$L_i$ denote the ordered list, in path order, of all vertices on this path with first coordinate in~$[\alpha N,(1-\alpha)N]$.

\begin{thm}\label{coal}
Assume~\eqref{U}. Uniformly for~$i\in\Z$, $r\ge1$ integral and~$1\le s\le N$,
\begin{equation}\label{coalfree}
 \PP(Y_s(i)\ne Y_s(i+r))\asymp \min(1,r/W_s).
\end{equation}
For~$N$ sufficiently large depending on~$\alpha$,
\begin{equation}\label{coalpin}
 \PP(L_i\ne L_{i+r})\asymp_\alpha\min(1,r/W_N).
\end{equation}
The estimate~\eqref{coalfree} also holds in any subsequential local limit of the tilted families as~$N\to\infty$ at fixed~$t$. These limits give families of coalescing geodesic rays in the half-plane with the vertical boundary edges omitted.
\end{thm}

For a direction with~$d_t(u)\asymp u^2$ near zero one obtains~$W_s\asymp s^{2/3}$ by~\eqref{scales}. In particular the exponents in~\eqref{mid} and~\eqref{coalfree} at bounded initial separation are then~$-2/3$. The proposed result in~\cite{dir} gives compact sets of positive Hausdorff dimension in every open sector with this comparison. We keep the intrinsic scale throughout the proofs.

\section{Passage-time estimates used below}\label{inputs}

We use the proposed theorems of~\cite{int,reg,prof} and the extension of qualitative shape results in~\cite{use}. In particular the use here of Theorem~A of~\cite{reg} assumes strict convexity, provided under~\eqref{U} by~\cite{use}. No Brownian approximation as in Theorem~B of~\cite{prof} is used.

\paragraph{Scales and point estimates.}
By~\cite[Theorems~A and~B]{int} and~\cite[Section~2]{reg} we have for~$s\ge u\ge1$,
\begin{equation}\label{growth}
 c_1 s^{1/4}\le Q_s\le C s^{1/2-\xi},\qquad
 1\le Q_s/Q_u\le (s/u)^{1/2}
\end{equation}
for some~$\xi>0$. Also, for some fixed~$D<\infty$ and all~$H\ge1$ with~$H W_s/s$ sufficiently small,
\begin{equation}\label{kin}
 s d_t(H W_s/s)\le C H^D Q_s .
\end{equation}
We use ordinary concentration about the norm on long displacements as in~\cite[Section~2]{reg}. In particular deviations by~$\epsilon n$ for any fixed~$\epsilon>0$ for any pair in a specified box of side~$C_0 n$ have probability at most~$C_\epsilon e^{-c_\epsilon n}$ after a union bound. There are also the exponential length bound for self-avoiding paths from a fixed vertex with small average cost and the exponential upper bound for weights along prescribed simple paths. For a chord of length~$s$ in the first coordinate and slope of absolute value at most two,
\begin{equation}\label{repair}
 0\le d_s-T\le C s^{1/64}
\end{equation}
except with probability at most~$C e^{-c_1 s^\omega}$ by~\cite[Section~2]{prof}. Exponents denoted~$\omega$ in the proofs can decrease to other positive constants depending on the law.

We record two uniform versions of point estimates. Use longitudinal and transverse units~$n,W_n$ respectively, with transverse coordinate~$P$ relative to a fixed line of slope~$t$. For any fixed bounded window in these coordinates and fixed~$\rho>0$, all pairs of sites within it separated by a forward longitudinal displacement between~$\rho n$ and~$n/\rho$ have
\begin{equation}\label{allupper}
 T(x,y)-\ell(y-x)\le C_\rho v^2 Q_n\qquad(v\ge1)
\end{equation}
outside probability~$C_\rho e^{-v}$. Here constants can depend on the window. Indeed cover it by a bounded number of small scaled squares. Use short connections inside the time interval from each square to a later anchor and from an earlier anchor to the final square, then the free time between the two anchors. This is the connection estimate of~\cite[Lemma~2.1]{int}, with fixed connection durations below~$\rho/4$. The anchor cost uses the point estimate in that section and~\eqref{kin}. Changing the central secant used there to the tangent costs only~$O(Q_n)$ on the window, since their slopes differ by at most~$Q_n/W_n$.

For a single strip of length~$s$ with starts and ends within~$H W_s$ of a fixed line of slope~$t$, $H\ge1$, $H W_s/s\le c_2$ with~$c_2$ sufficiently small, we use
\begin{equation}\label{pairstrip}
 d_s(i,j)-\ell(s,j-i)\le C(H^D+v^2\sqrt H)Q_s
\end{equation}
simultaneously outside probability~$C H^2(e^{-v}+e^{-c_1 s^\omega})$, for~$s$ sufficiently large and~$v\ge1$. This follows from~\cite[Lemma~2.1]{prof}, using~\eqref{kin} and increasing~$D$ if needed.

\paragraph{Tilted crossings.}
By~\cite[Proposition~3.1]{prof}, for~$s\le N/2$ or~$s=N$ and~$H\ge1$,
\begin{equation}\label{root}
 \PP(|Y_s(i)-i-st|>H W_s)\le C e^{-c_1 H^\omega}.
\end{equation}
For the lower bound on costs, by~\cite[Proposition~3.1]{reg}, with probability at least~$1-C e^{-c_1 v}$, $v\ge1$, all paths~$\pi$ in the full plane with displacement~$z$ from an initial height in one prescribed interval of length~$W_s$ on a column to any point of the column~$s$ units to the right satisfy
\begin{equation}\label{alllower}
 A(\pi)\ge a_0 |P(z)|/Q_s-C v Q_s,\qquad a_0>0.
\end{equation}
The reverse version fixes an interval on the terminal column and allows any start.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:57:58</summary>

````text
<current_time_reminder>It is 2026-12-13 04:57:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:58:34*

````text
exec
await eval(load("crdn"))(String.raw`
\subsection{A positive cost for a small interval of starts}

\begin{lemma}\label{positive}
There are positive constants~$\delta,\lambda,\eta,b_0$ such that, for all sufficiently large integers~$s$, for any specified interval of initial heights of length at most~$\delta W_s$ containing at least one lattice height, one has
\begin{equation}\label{pos}
 \E\exp\left(-\lambda\inf_\pi
     \left\{\frac{A(\pi)}{Q_s}-\eta\frac{|P(z)|}{W_s}\right\}\right)
      \le e^{-b_0}.
\end{equation}
The infimum is over paths in the full plane with the start constraint just given and arbitrary terminal height~$s$ columns to the right, with~$z$ the path displacement.
\end{lemma}

\begin{proof}
First restrict the paths to the strip and put~$\eta=0$. Lemma~4.2 of~\cite{reg} gives an~$M>0$ such that the infimum of
\[
  \frac{A(\pi)}{Q_s}+ M\frac{|x|}{W_s}
\]
over strip crossings, with~$x$ the signed distance in height from the center of the initial interval and with both heights unrestricted, has mean at least~$c_1>0$. Thus the mean of the restricted infimum without the penalty is at least~$c_1-M\delta$ when the starting site is required to be in the given interval. Fix~$\delta$ small enough to leave at least~$c_1/2$.

Let~$Z$ be the free infimum of~$A(\pi)/Q_s$ over the specified starts. Its negative part has bounded exponential moments of some fixed positive order by~\eqref{alllower}. The positive part of either minimum has bounded second moment by testing a single starting point and the rounded central terminal, using~\cite[Theorem~A]{int}, \eqref{repair} and prescribed path moments. By~\eqref{alllower} and this upper test, the minimizing displacement satisfies~$|P(z)|\le H W_s$ with probability tending to one uniformly as~$H\to\infty$ for large~$s$. Indeed~\eqref{alllower} gives linear growth in~$|P(z)|/W_s$ after division by~$Q_s$. It also ensures existence by taking a sufficiently large random~$v$. At fixed~$H$ all relevant chords have slopes in~$[-2,2]$ for large~$s$, and~\eqref{repair} holds simultaneously with probability tending to one by a polynomial union bound. Hence the restricted and free infima differ by~$o(1)$ in probability. Their difference in mean tends to zero by the second moments. In particular~$\E Z\ge c_1/3$ for all large~$s$.

For~$0\le\eta\le a_0/2$ the perturbed infimum~$Z_\eta$ in~\eqref{pos} has the same bounds on both tails, uniformly, by~\eqref{alllower} and the same upper test. Also a minimizing displacement~$z_\eta$ satisfies
\[
 |P(z_\eta)|/W_s\le C((Z_\eta)_++V)
\]
where~$V$ has a uniform exponential tail by~\eqref{alllower}. Thus~$\E Z_\eta\ge\E Z-C\eta$. Choose~$\eta>0$ small and fixed. By the Taylor bound
\[
 e^{-\lambda u}\le1-\lambda u+\tfrac12\lambda^2 u^2 e^{\lambda(-u)_+}
\]
and the moment estimates, a sufficiently small fixed~$\lambda>0$ gives~\eqref{pos}. The constants can be kept fixed if~$\delta$ is decreased.
\end{proof}

\section{Ordered heights and disjoint occurrence}\label{order}

\begin{proof}[Proof of Theorem~\ref{crowd}]
Use~$j_*=m=\lfloor\gamma k\rfloor$ time intervals, with~$\gamma>0$ small and fixed at the end. Take~$k_0$ large enough that~$m\ge\gamma k/2$. Let~$l=\lfloor s/m\rfloor$ and take~$m$ successive lengths~$l_j$ in~$\{l,l+1\}$ with sum~$s$. Write~$s_0=0$ and~$s_j=l_1+\cdots+l_j$. We require~$l$ larger than a fixed threshold, which holds after choosing~$\epsilon$ in the theorem small enough. If the event in~\eqref{crowdest} occurs, erase loops first. This only decreases total cost. List the~$k$ crossings in increasing order of their starting heights.

At each cut~$s_j$ take the first visit by each crossing. The heights there are strictly ordered. Indeed the portions up to that first visit lie between columns zero and~$s_j$. Two disjoint paths joining the two sides in reversed order would cross by planarity. The initial face has no vertical edges and each starting vertex has degree one. The same argument applies to the terminal face. Between two successive first visits paths can backtrack. This is the reason for using full-plane costs in Lemma~\ref{positive}.

Use~$Q_l$ as the common cost unit and~$W_l$ as the common transverse unit. By~\eqref{growth}, $1\le Q_{l_j}/Q_l\le\sqrt2$. We may take the constants in Lemma~\ref{positive} so that~\eqref{pos} holds for either length with these common units and a starting interval of length~$\delta W_l$. Indeed the proof applies with the same positive lower mean and uniformly bounded moments after this bounded change of units, reducing~$\eta$ and~$\lambda$ if necessary.

Take the center~$y_0$ of~$I$. For the crossing with index~$i$, denote the height at cut~$s_j$ by~$y_{ij}$. Record the integer
\[
 h_{ij}=\left\lfloor
       \frac{y_{ij}-y_0-ts_j}{\delta W_l}\right\rfloor
          \quad(1\le i\le k,\ 0\le j\le m).
\]
The records are nondecreasing in~$i$ for every~$j$. Their initial absolute values are at most~$C_\delta m$ by~\eqref{growth}. Set
\[
 V(h)=\sum_{j=1}^m\sum_{i=1}^k|h_{ij}-h_{i,j-1}|.
\]
For a deterministic array~$h$ the possible start cells for all the pieces are fixed. If a cell contains no site the array can be discarded. For a piece~$\rho$ of displacement~$z$ write
\[
 f(\rho)=\exp\left(-\lambda\left(\frac{A(\rho)}{Q_l}
                     -\eta\frac{|P(z)|}{W_l}\right)\right).
\]
The product over the~$km$ actual pieces is at least
\begin{equation}\label{price}
 \exp\left(-\lambda\frac{\sum_i A(\pi_i)}{Q_l}
                 +\lambda\eta\delta(V(h)-km)\right)
\end{equation}
because~$|P(z)|/W_l\ge\delta(|h_{ij}-h_{i,j-1}|-1)$ for that piece.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:58:34</summary>

````text
<current_time_reminder>It is 2026-12-13 04:58:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:59:04*

````text
exec
await eval(load("crdn"))(String.raw`
For the fixed array consider all families of edge-disjoint pieces with the specified initial cells and prescribed column increments, allowing arbitrary terminal heights and full-plane paths. The expectation of the supremum of their products of~$f$ is at most~$e^{-b_0 km}$. To check this, write a product of positive numbers as the integral over~$(0,\infty)^{km}$ of the indicator that all numbers exceed their respective integration variables. Moving the supremum inside bounds the result from above. Each exceedance for a piece is certified by its path edges and is decreasing in the weights. The van den Berg--Kesten inequality~\cite{BK,cor} for disjoint occurrence bounds the joint probability by the product of the single-piece probabilities. One may first work with bounded paths in finite boxes, using strict inequalities and quantization from above, and then exhaust the plane. Tonelli's theorem and~\eqref{pos} give the asserted bound. This argument allows the pieces to use overlapping regions, since their witnesses use disjoint edge sets.

Choose~$\delta$ small enough that~$\lambda\eta\delta<b_0/4$. For total cost at most~$b_0 km Q_l/(4\lambda)$, \eqref{price} and Markov's inequality bound the probability for this array by
\begin{equation}\label{arrayprob}
 \exp(-b_0 km/2-\rho V(h)),\qquad \rho=\lambda\eta\delta>0.
\end{equation}
We sum over two classes of arrays.

When~$V(h)>Bkm$, forget the ordering. The initial entries have at most~$(C_\delta m)^k$ choices. Summing over all increments gives the bound
\[
 e^{-b_0 km/2}(C_\delta m)^k
 \exp(-\rho Bkm/2)
 \left(\sum_{q\in\Z}e^{-\rho|q|/2}\right)^{km}.
\]
Take~$B$ sufficiently large. This is at most~$e^{-b_0 km/2}$ uniformly.

When~$V(h)\le Bkm$, every one of the~$m+1$ ordered lists has sum of absolute values at most~$(C_\delta+B)km$. The number of ordered lists of~$k$ integers with sum of absolute values at most~$H\ge1$ is at most~$\exp(C\sqrt H)$. In fact the positive and the negative parts separately give partitions, with the number of zeros fixed by the total number of entries. With~$a=H^{-1/2}$ an upper bound is
\[
 e^{aH}\prod_{i\ge1}(1-e^{-ai})^{-2}.
\]
Its logarithm is at most~$aH+2\sum_{j\ge1}1/(a j^2)$ by expanding the logarithm and summing the geometric series. Consequently the number of arrays in this class is at most
\[
 \exp\big(C_{B,\delta}(m+1)\sqrt{km}\big).
\]
Choose~$\gamma$ so small that this exponent is at most~$b_0 km/4$. The sum of~\eqref{arrayprob} over this class is then at most~$e^{-b_0 km/4}$.

The two bounds give the desired probability, since~$m\asymp k$ and~$l\ge s/k$ for~$\gamma$ small and~$s\ge k$. In particular~$k m Q_l$ is at least a constant times~$k^2 Q_{s/k}$. Decrease~$c$ and increase~$k_0$ if necessary.
\end{proof}

\section{Covering all cheap paths}\label{cover}

We now pass from a bound on disjoint paths to a bound valid for the whole family of paths under consideration. A vertex cover with fractional weights for a family of simple paths in a finite graph means nonnegative numbers~$a(x)$ at the vertices with
\[
 \sum_{x\in\pi}a(x)\ge1
\]
for every path in the family. Its mass is~$\sum_x a(x)$.

\begin{lemma}\label{dual}
In any finite subgraph of a strip consider simple crossings from a specified subset of the initial face and with arbitrary terminal point on the other face. Suppose no~$k$ vertex-disjoint such crossings have total reduced cost at most~$k H$. Then the family of such crossings of reduced cost at most~$H$ admits a fractional vertex cover of mass below~$k$.
\end{lemma}

\begin{proof}
By finite linear programming duality the least cover mass equals the greatest total weight of a fractional packing of the cheap paths, meaning nonnegative coefficients with sum at most one over paths using any given vertex. If this weight is at least~$k$, reduce the coefficients proportionally to obtain weight~$k$. This defines a flow of value~$k$, with unit capacities on vertices, of cost at most~$kH$. Use a source joined to the allowed starts and a sink receiving from all permitted ends. The directed arc from~$x$ to~$y$ along edge~$e$ has cost~$\tau_e-\ell(y-x)$. Both orientations are available, and every directed cycle has nonnegative cost.

Split each vertex into an entrance and an exit joined by an arc of capacity one and cost zero. Give all other arcs capacity~$k$. The flow can be replaced by an integral flow with no greater cost. Indeed, as long as there are nonintegral arcs, these arcs contain an undirected cycle, allowing a pair of parallel edges as a cycle. Every vertex incident to a nonintegral arc must be incident to at least two by integer divergence. Send a perturbation around this cycle, using either sign according to arc orientation. Choose the overall sign with nonpositive cost change and continue until the first arc reaches an integer in the chosen direction. This keeps all capacities and strictly decreases the number of nonintegral arcs. Finally remove cycles and decompose the integral flow into~$k$ paths. These are vertex-disjoint by the unit capacities and have total cost at most~$kH$, a contradiction.
\end{proof}

The use of total cost in Theorem~\ref{crowd} is important. An integral flow of small total cost need not consist of paths which are all cheap separately.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:59:04</summary>

````text
<current_time_reminder>It is 2026-12-13 04:59:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:59:31*

````text
exec
await eval(load("crdn"))(String.raw`
\begin{lemma}\label{mass}
Consider any finite subgraph of a strip of length~$s$. Fix a deterministic interval of initial heights of length~$H W_s$, $H\ge1$. For crossings starting there, of reduced cost at most~$H Q_s$, the minimum fractional cover mass~$M$ satisfies
\[
  \E M^d\le C_d(1+H)^{C_d}\qquad(1\le d<\infty).
\]
The bound holds uniformly in the finite subgraph. One may also take the supremum over finite subgraphs of the strip.
\end{lemma}

\begin{proof}
First restrict the starts to one interval of length~$W_s$. By~\eqref{growth},
\[
 k Q_{s/k}\ge\sqrt k\, Q_s .
\]
Thus for~$k\ge C(1+H)^2$, if~$k\le\epsilon s$ then existence of a finite subgraph needing mass at least~$k$ implies the event in~\eqref{crowdest}, by Lemma~\ref{dual}. The mass is always at most~$W_s+1$ by covering the initial vertices. This is less than~$\epsilon s$ for large~$s$ by~\eqref{growth}. Bounded lengths can be included by increasing~$C$. Consequently the moments are bounded by~$C_d(1+H)^{2d}$ for this initial interval. Cover the full allowed interval by at most~$2+H$ such intervals and add their covers. This proves the assertion. The supremum over subgraphs is measurable since the strip is countable.
\end{proof}

\subsection{Two covers and a shared segment}

Suppose we have a family of selected paths in a common graph. On each path take two disjoint pieces, the first preceding the second. Suppose they have fractional covers~$a$ and~$b$, respectively. For each path take the set of ordered pairs~$(x,y)$ with~$x$ on its first piece and~$y$ on its second. This set has mass at least one for the measure~$a\otimes b$. If the sets of two paths intersect, the two paths contain an identical selected subpath from~$x$ to~$y$ for a common pair~$(x,y)$. In particular, if all visits of each path to a fixed middle region occur between the pieces, the ordered lists of its visits there agree with those of the other path. It follows that
\begin{equation}\label{product}
 \#\{\text{distinct ordered lists of visits to the middle region}\}
       \le\left(\sum_x a(x)\right)\left(\sum_y b(y)\right).
\end{equation}
One takes one representative per list. The corresponding sets of pairs are disjoint. The argument works in the full plane and does not assume ordering of the original endpoints.

\section{Control of the middle of a family of geodesics}\label{family}

Fix~$0<\alpha<1/2$. Consider either of the following families with parameter~$n$. The central region is the whole slab
\[
 \mathcal M=\{x:\alpha n\le x_1\le(1-\alpha)n\}.
\]
\begin{enumerate}
\item In the full plane take all selected geodesics from a point~$a$ with
\[
 |a_1|\le\alpha n/8,\quad |P(a)|\le 2W_n
\]
to a point~$z$ with
\[
 |z_1-n|\le\alpha n/8,\quad |P(z)|\le 2W_n.
\]
\item In the length~$n$ strip take all selected geodesics with starts satisfying~$|a_2|\le 2W_n$ and ends satisfying~$|z_2-nt|\le2W_n$ on the respective faces.
\end{enumerate}
Denote the number of distinct ordered lists of visits to~$\mathcal M$ by~$D_n$.

\begin{prop}\label{middlelists}
For both families, uniformly for large~$n$,
\begin{equation}\label{moments}
 \E D_n^d\le C_{\alpha,d}\qquad (1\le d<\infty).
\end{equation}
Moreover, in both families, the expected number of vertices of~$\mathcal M$ on at least one selected path is at most~$C_\alpha n$.
\end{prop}

\begin{proof}
We detail how to use the covers simultaneously for these variable endpoints. Take two fixed strips, an early one between the columns nearest to~$\alpha n/3$ and~$2\alpha n/3$, and a late one between the columns nearest to~$n-2\alpha n/3$ and~$n-\alpha n/3$. They have lengths~$s\asymp_\alpha n$. In the early strip take the piece from the last visit to its left column before the first visit to its right column, up to that first visit. In the late strip take the piece from the last visit to its left column to the first subsequent visit to its right column. Both pieces are crossings in the strips with their vertical face edges omitted. In particular every visit to~$\mathcal M$ is after the first piece and before the second.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:59:31</summary>

````text
<current_time_reminder>It is 2026-12-13 04:59:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:00:00*

````text
exec
await eval(load("crdn"))(String.raw`
There is a random~$H\ge1$ with
\begin{equation}\label{Htail}
 \PP(H>v)\le C_\alpha e^{-c_\alpha v^\omega}\qquad(v\ge1)
\end{equation}
such that the two pieces of every path in the family start within~$H W_s$ of the reference line of slope~$t$ through zero and have reduced cost at most~$H Q_s$. We verify this assertion.

The total reduced costs are at most~$H_1 Q_n$ with~$H_1$ satisfying~\eqref{Htail}. In the full plane use~\eqref{allupper}. In the strip use the free bound followed by~\eqref{repair} on all pairs, with a negligible polynomial factor in its failure probability. For the latter case the resulting stretched exponential tail at thresholds up to~$C n$ in the scaled units follows by reducing~$\omega$. At still higher thresholds use prescribed paths of length~$O(n)$ and the exponential moment.

For any fixed column in~$[\alpha n/4,(1-\alpha/4)n]$, for every point~$x$ on that column and every allowed start~$a$, the free reduced cost from~$a$ to~$x$ is at least
\begin{equation}\label{lowerfamily}
 c_\alpha |P(x)|/Q_n-H_2 Q_n
\end{equation}
with~$H_2$ satisfying~\eqref{Htail}. To see this, cover the allowed starting window by a bounded number of small scaled squares. Use the short connections in~\cite[Lemma~2.1]{int} from an earlier anchor to every start in each square, of reduced cost at most~$C_\alpha v^2 Q_n$ outside probability~$C_\alpha e^{-v}$. These anchors have transverse displacement~$O(W_n)$ and distance to the test column comparable to~$n$. A path from a start to~$x$ can be prepended with the corresponding connection. Apply~\eqref{alllower} from each anchor, using~\eqref{growth} to compare the cost and transverse units. This gives~\eqref{lowerfamily}. Reversing the construction gives the same bound for the free reduced cost from any~$x$ there to any allowed terminal. The test is for one column at a time with uniform constants.

Apply these two lower bounds at the four faces of the chosen strips. Splitting at any visit shows~$|P(x)|\le H_3 W_n$ there. Subtracting the prefix and suffix lower bounds from the total upper bound leaves at most~$H_3 Q_n$ as the cost of each indicated piece. Here~$H_3$ still satisfies~\eqref{Htail}. The scales at~$s$ are comparable to those at~$n$ by~\eqref{growth}, proving the asserted existence of~$H$. The same argument also gives, for later use, for each fixed column in the stated middle range,
\begin{equation}\label{column}
 \PP\big(\text{some path in the family visits this column at }
            |P(x)|>v W_n\big)
       \le C_\alpha e^{-c_\alpha v^\omega} .
\end{equation}

On~$H\le H_0$ all the pieces lie in some finite subgraphs of the two strips. Use Lemma~\ref{mass} for the deterministic parameter~$H_0$ and the supremum there, with the initial intervals enlarged to length~$2H_0 W_s$. Then~\eqref{product} bounds~$D_n$ by the product of those two random masses. The argument does not require the subgraphs to be selected independently. For a dyadic~$H_0\ge2$ the contribution to~$\E D_n^d$ on~$H_0/2<H\le H_0$ is bounded, by H\"older's inequality, by
\[
  C_{\alpha,d} (1+H_0)^{C_d}\PP(H>H_0/2)^{1/2}.
\]
The case~$H=1$ is bounded directly by the same moment estimates. Summing proves~\eqref{moments}.

Finally the maximum number of vertices of any one of these paths has second moment at most~$C_\alpha n^2$. Use prescribed competitors and the exponential length bound from each possible starting point, with only polynomially many endpoints. Thus the union in~$\mathcal M$ has expected size at most~$C_\alpha n$ by Cauchy--Schwarz and~\eqref{moments}. This proves the proposition.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{bks}]
The lower bound for first hits follows from~\eqref{column} with a fixed sufficiently large~$v$. At least half the probability lies in~$O_\alpha(W_n)$ heights. It implies the lower bound for visits.

Fix a vertex~$z=(i,j)$ as in the theorem. Let~$y=(n,[nt])$. Translate the endpoints and~$z$ by the same lattice vector~$b$, ranging over
\[
 |b_1|\le\alpha n/32,\qquad |P(b)|\le W_n.
\]
There are at least~$c_\alpha n W_n$ such translations. Each translated pair~$b,y+b$ is in the first family of Proposition~\ref{middlelists} with parameter~$\alpha/2$. Every translated vertex~$z+b$ lies in its middle region. By translation invariance of the weights and the selection rule,
\[
 c_\alpha n W_n\,\PP(z\in\pi_{n,t})
 \le \E\sum_b\one_{\{z+b\text{ lies on the selected path from }b\text{ to }y+b\}}
 \le C_\alpha n .
\]
The last step uses distinctness of the translated vertices and the expected union bound of the proposition. This gives the upper bound also for first hits.
\end{proof}
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:00:00</summary>

````text
<current_time_reminder>It is 2026-12-13 05:00:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:00:39*

````text
exec
await eval(load("crdn"))(String.raw`
\section{Joining paths from nearby starts}\label{join}

\subsection{The tilted terminal}

For the family selected in~\eqref{tilt} the map~$i\mapsto Y_s(i)$ is nondecreasing. In fact distinct hits imply disjoint prefixes by the common continuation property. Their order follows from planarity up to the first hit. If two paths meet earlier on one prefix than on the other, the shared suffix begins at the vertex of intersection. In particular a common vertex of the two first-hit prefixes forces equality of the hits. The monotonicity statement uses just this implication.

Suppose first~$s\le N/2$ or~$s=N$. On an initial interval of length~$W_s$ the expected number of distinct hits is bounded by an absolute law-dependent constant. Indeed test~\eqref{root} at the two extreme starts of the interval. Up to integer rounding all the first hits then lie within~$(H+2)W_s$ of the projected central height, except with probability~$C e^{-c_1 H^\omega}$. Each prefix is minimizing in the shorter strip to its endpoint. This follows by testing any improvement followed by the same continuation, since the prefix is a valid strip crossing with the face edges omitted. It follows that all their reduced costs are at most~$Z Q_s$ for a variable~$Z\ge1$ with a uniform stretched exponential tail. For details, for~$1\le H\le s^\xi$ and large~$s$, use~\eqref{pairstrip} with parameter~$H+2$ and~$v=H$ on the tested interval. Then~$Z$ can be bounded by~$C(1+H)^{D+3}$ with exceptions of the stated form. For larger~$H$, retain~\eqref{root} and use prescribed paths of length at most~$C(s+H W_s)$ for all the possible endpoint pairs. Their number is polynomial in~$H$ since~$s\le H^{1/\xi}$, and the bound on the reduced costs is again polynomial in~$H$ outside probability~$C e^{-c_2 H}$. This proves the tail statement, increasing the exponent of the polynomial if necessary.

Represent each distinct first hit by a path. Their prefixes are vertex-disjoint. With deterministic~$Z_0\ge1$, on~$Z\le Z_0$ their number is at most the cover mass in Lemma~\ref{mass} for~$Z_0$, enlarging the initial interval if necessary. Sum by dyadic ranges of~$Z$ as in Proposition~\ref{middlelists}. This gives a bounded mean, in fact bounded moments of every fixed order. Bounded~$s$ are included by the deterministic count of possible starting heights.

By monotonicity the number of changes on this interval of consecutive integer starts is one less than the number of different heights. The indicators of change have identical expectations by vertical stationarity. Therefore
\[
  \PP(Y_s(0)\ne Y_s(1))\le C/W_s.
\]
Use the union bound for shifts by~$r$. If~$N/2<s<N$, equality at~$\lfloor N/2\rfloor$ implies equality at~$s$, and the scales are comparable by~\eqref{growth}. This proves the upper bound in~\eqref{coalfree}.

For the lower bound first take~$s\le N/2$ or~$s=N$. By~\eqref{root}, for any~$r\ge C_1 W_s$ the probability of distinct hits is at least~$1/2$, for large fixed~$C_1$. For smaller~$r$ apply the union bound to equality along~$\lceil C_1 W_s/r\rceil$ successive shifts by~$r$. More precisely, for~$k=\lceil C_1 W_s/r\rceil$,
\[
  1/2\le\PP(Y_s(0)\ne Y_s(kr))
          \le k\,\PP(Y_s(0)\ne Y_s(r)).
\]
For~$N/2<s<N$ distinct final endpoints imply distinct first hits, and~$W_N\asymp W_s$. This proves~\eqref{coalfree}.

\subsection{Both endpoints shifted}

We use a deterministic fact about the strip. Take two selected geodesics with starts in nondecreasing order on the initial face and ends in nondecreasing order on the other. If both go through~$v$, then every selected geodesic between intermediate starts and intermediate ends goes through~$v$.

To prove this fact, first observe that exchanging their portions after~$v$ gives the selected paths for the crossed assignment. The paths in the crossed assignment must meet by planarity when both orders are strict, so the sum of their cost pairs is no smaller in lexicographic order than that of the original assignment. Exchange at~$v$ gives the converse, and each individual minimum is attained by the exchanged paths. Equal starts or ends give the assertion directly by uniqueness of the common part.

For a fixed end the starts whose paths to it pass through~$v$ form an interval among the integer sites of the initial face. Indeed two such paths join at or before~$v$ and form a simple arc between their starts up to their first common point. An intermediate path must meet this arc, since the end is on the other face. If the joining point is the end the claim is immediate. Otherwise the arc and the initial face segment between its endpoints bound a region which a path from an intermediate start must leave. There are no other visits to either face by the interiors of the paths, by the omitted face edges. The selected path continues from its hit along the corresponding tree path, through~$v$. The same statement holds for fixed start by reversal. Apply these interval properties first with each extreme end and then with each intermediate start, using the crossed assignment already proved. This establishes the deterministic fact.

Use now the second family of Proposition~\ref{middlelists} and the early and late strips in its proof. We may exclude an event of probability~$C e^{-c_1 N^\omega}$ on which there could be a return to the early strip after a visit to~$\mathcal M$, or to~$\mathcal M$ after a visit to the late strip, for some selected path in this family. To verify this, impose length at most~$C N$ for all paths and total reduced cost at most~$\epsilon N$ for small fixed~$\epsilon$. Use the ordinary tests and~\eqref{repair} on the original endpoints, whose slopes differ from~$t$ by~$o(1)$. Also impose a free lower bound of the norm minus~$\epsilon N$ for every pair in the resulting box. A return would give a backward displacement with first coordinate at most~$-\alpha N/4$. Its norm minus~$\ell$ is at least~$c_\alpha N$ uniformly by strict convexity and compactness. S
… [236 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:00:39</summary>

````text
<current_time_reminder>It is 2026-12-13 05:00:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:01:13*

````text
exec
await eval(load("crdn"))(String.raw`
Take the shifted pairs defining~$\gamma_i$ for~$0\le i\le\lfloor W_N\rfloor$. On the good event just obtained, take a representative path for each successive constant run of lists~$L_i$. Take the sets of ordered pairs in the proof of~\eqref{product}, formed from the two crossing pieces. These sets for different runs are disjoint. Indeed, if two representatives share a pair~$(x,y)$, every intermediate path goes through both~$x$ and~$y$ by the deterministic fact. By the no-return condition these vertices enclose all its visits to~$\mathcal M$ in that order. Uniqueness between~$x$ and~$y$ gives the same list for the entire interval, contradicting distinctness of the runs.

Thus the product of the cover masses bounds the number of constant runs, even if a list occurs more than once. Its expectation on the good event is bounded exactly as in the proof of~\eqref{moments}. The discarded event contributes at most~$C(1+W_N)e^{-c_1 N^\omega}$. By translation invariance the expected number of changes is~$\lfloor W_N\rfloor\PP(L_0\ne L_1)$, giving the upper bound for~$r=1$ and hence all~$r$. For~$r\ge C_\alpha W_N$, test the first hit of the middle column for~$\gamma_0,\gamma_r$ by~\eqref{column} and translation. Their heights differ with probability at least~$1/2$ for a large enough constant. This implies different lists. For smaller~$r$ use the same subdivision into shifts by~$r$ as for~\eqref{coalfree}. This proves~\eqref{coalpin}.

\subsection{Passage to a half-plane}

View the family of paths from the integer starting heights as a countable array of nearest-neighbor steps, extending any finite path by a stop symbol. Equip the array with the product topology and include all primary and secondary weights on the half-plane, extending those outside each strip by independent samples. The laws are tight since the array space is compact and the weight marginal is fixed. Any subsequential limit has infinite simple paths, since each initial path has at least~$N$ steps and has no repeated vertex. Every finite subpath is primary minimizing in the half-plane with the boundary vertical edges omitted. Indeed any fixed alternative finite path lies within the finite strips for all sufficiently large~$N$, apart from the omitted boundary, and violation by a strict primary inequality is an open event on the specified finite path cylinder. Use the countably many comparisons. Continuations from a shared vertex coincide, since any violation is witnessed at finite indices.

For clarity, these paths have direction~$(1,t)$ almost surely. By the coarse direction estimate in~\cite[Section~2]{prof}, for each fixed~$\delta>0$ the probability that any displacement of length at least~$l$ from a prescribed start to a vertex of its path makes angle greater than~$\delta$ with~$(1,t)$ is at most~$C_\delta e^{-c_\delta l^\omega}$, uniformly in~$N$. The event is open in the step array, so the same bound holds in the limit. Use a countable sequence~$\delta\downarrow0$ and the fact that a simple infinite path eventually leaves every finite box. In particular every column is reached in finite time. For fixed~$i,j,s$ the event of different first-hit heights is then a continuity event in the limit, because both hits have occurred after finitely many steps. Thus~\eqref{coalfree} passes to the limit. Since~$W_s\to\infty$, every fixed pair joins almost surely, and there are only countably many pairs. We make no uniqueness assertion for the law of the subsequential limit. This finishes Theorem~\ref{coal}.

\begin{cor}\label{intensity}
In the family~\eqref{tilt} and in any of the half-plane limits, the probability a prescribed height is a first hit at column~$s$ from at least one of the starting heights is comparable to~$W_s^{-1}$.
\end{cor}

\begin{proof}
For fixed~$s$, the nondecreasing image map~$Y_s$ tends to~$\pm\infty$ at the corresponding ends of~$\Z$. Indeed~$Y_s(i)-i$ has a common proper distribution by stationarity, giving convergence of the heights in probability to the respective infinities, and monotonicity upgrades it to almost sure convergence. Send one unit from~$i$ to~$Y_s(i)$ if~$Y_s(i-1)\ne Y_s(i)$. Precisely the attained heights receive one unit. By stationarity and summing the nonnegative probabilities over displacements, expected mass received at zero equals expected mass sent there. Apply~\eqref{coalfree} at~$r=1$.
\end{proof}
`)
let b=(await eval(load("readEP"))("directions.tex")).split("\n").filter(l=>/^\\bibitem/.test(l))
await eval(load("crdn"))(String.raw`
\begin{thebibliography}{99}
\raggedright
\bibitem{Ale} K.~S.~Alexander, \emph{Geodesics, bigeodesics, and coalescence in first passage percolation in general dimension}, \href{https://arxiv.org/abs/2001.08736}{arXiv:2001.08736}.
\bibitem{BGHH} R.~Basu, S.~Ganguly, A.~Hammond and M.~Hegde, \emph{Interlacing and scaling exponents for the geodesic watermelon in last passage percolation}, \href{https://arxiv.org/abs/2006.11448}{arXiv:2006.11448}.
\bibitem{BK} J.~van den Berg and H.~Kesten, \emph{Inequalities with applications to percolation and reliability}, J. Appl. Probab. \textbf{22} (1985), 556--569.
\bibitem{DEP} B.~Dembin, D.~Elboim and R.~Peled, \emph{Coalescence of geodesics and the BKS midpoint problem in planar first-passage percolation}, \href{https://arxiv.org/abs/2204.02332}{arXiv:2204.02332}.
\bibitem{cor} \emph{Contacts without curvature in planar lattice first-passage percolation}, companion research draft.
`+b.filter(l=>!/^\\bibitem\{(AB|ABG)\}/.test(l)).join("\n")+String.raw`
\bibitem{prof} \emph{Tilted profiles and curvature in planar first-passage percolation}, companion research draft.
\bibitem{dir} \emph{Directions with one-third fluctuations in planar first-passage percolation}, companion research draft.
\end{thebibliography}
\end{document}`)
await eval(load("compileEP"))("crowding")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:



Pages:           13
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:01:14</summary>

````text
<current_time_reminder>It is 2026-12-13 05:01:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:01:18*

````text
exec
await eval(load("ep"))("pdftotext -layout crowding.pdf checks/build/crowding.txt; python checks/inspect_growth.py crowding.tex; grep -n -E '\\?\\?|[pP]roof of Theorem |[lL]emma [0-9]|[Pp]roposition [0-9]' checks/build/crowding.txt | head -38; curl -fsS --max-time 10 https://mempool.space/api/blocks/tip/height; echo")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

crowding.tex 954837c835dc1428300a60b7fd6462550edfbc58053df836b8745cab8c8e6368
inventory 44244 461
missing [] multiple []
cites Counter({'reg': 5, 'prof': 5, 'int': 4, 'use': 2, 'BGHH': 1, 'Ale': 1, 'DEP': 1, 'dir': 1, 'int,reg,prof': 1, 'BK,cor': 1})
markers ['draft', 'Proposed', 'proposed', 'gap', 'proposed', 'open', 'proposed', 'open', 'open', 'draft', 'draft', 'draft', 'draft', 'draft', 'draft']
49-75 \section{Setting and results} inputs
76-77 \subsection{The cost of disjoint crossings} 
78-91 \begin{thm}\label{crowd} U
92-96 \subsection{Midpoints in the full plane} crowd
97-109 \begin{thm}\label{bks} U
110-119 \subsection{Coalescence in strips} 
120-133 \begin{thm}\label{coal} U coalfree scales mid
134-137 \section{Passage-time estimates used below}\label{inputs} U
138-165 \paragraph{Scales and point estimates.} kin
166-177 \paragraph{Tilted crossings.} 
178-179 \subsection{A positive cost for a small interval of starts} 
180-209 \begin{lemma}\label{positive} alllower repair pos
210-270 \section{Ordered heights and disjoint occurrence}\label{order} crowd crowdest positive growth pos price arrayprob
271-278 \section{Covering all cheap paths}\label{cover} 
279-291 \begin{lemma}\label{dual} crowd
292-307 \begin{lemma}\label{mass} growth crowdest dual
308-316 \subsection{Two covers and a shared segment} 
317-335 \section{Control of the middle of a family of geodesics}\label{family} 
336-394 \begin{prop}\label{middlelists} Htail allupper repair alllower growth lowerfamily mass product moments bks column middlelists
395-396 \section{Joining paths from nearby starts}\label{join} 
397-417 \subsection{The tilted terminal} tilt root pairstrip mass middlelists growth coalfree
418-432 \subsection{Both endpoints shifted} middlelists repair product moments column coalfree coalpin
433-438 \subsection{Passage to a half-plane} coalfree coal
439-461 \begin{cor}\label{intensity} tilt coalfree
165:between the two anchors. This is the connection estimate of [6, Lemma 2.1], with fixed connection
175:follows from [9, Lemma 2.1], using (2.2) and increasing D if needed.
177:Tilted crossings.     By [9, Proposition 3.1], for s ≤ N/2 or s = N and H ≥ 1,
181:For the lower bound on costs, by [7, Proposition 3.1], with probability at least 1 − Ce−c1 v , v ≥ 1,
190:Lemma 2.1. There are positive constants δ, λ, η, b0 such that, for all sufficiently large integers s,
199:Proof. First restrict the paths to the strip and put η = 0. Lemma 4.2 of [7] gives an M > 0 such
237:Proof of Theorem A. Use j∗ = m = ⌊γk⌋ time intervals, with γ > 0 small and fixed at the end.
247:costs in Lemma 2.1.
249:Qlj /Ql ≤ 2. We may take the constants in Lemma 2.1 so that (2.8) holds for either length
347:Lemma 4.1. In any finite subgraph of a strip consider simple crossings from a specified subset of
375:Lemma 4.2. Consider any finite subgraph of a strip of length s. Fix a deterministic interval of
389:implies the event in (1.2), by Lemma 4.1. The mas
… [805 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:01:18</summary>

````text
<current_time_reminder>It is 2026-12-13 05:01:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:01:25*

````text
exec
await eval(load("ep"))("grep -n 'A family of\\|these are\\|tie\\|only\\|must\\|j_\\*' crowding.tex | head -32; sed -n '1,108p' checks/build/crowding.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

67:with multiplicities in the sum. This cost is additive under concatenation. For~$s\ge1$ put
74:A strip of length~$s$ is the part of the lattice between two columns at integer distance~$s$, with the vertical edges on its faces omitted. We write~$d_s(i,j)$ for the strip distance between the sites at heights~$i,j$ on its initial and terminal faces. We take~$s\ge2$ when using these distances. A crossing goes from the initial face to the terminal face. The paths in this paper may backtrack in the longitudinal coordinate. Constants are uniform in~$t$ and can depend on the law. Brackets~$[\,\cdot\,]$ mean nearest integer rounding with a fixed rule for ties.
94:When choosing geodesics, use an independent family of secondary edge weights, uniform on~$[1,2]$, and minimize the pair of total costs in lexicographic order, giving priority to the original cost. Use the same secondary weights in all choices. Thus a pair of vertices has a unique selected simple geodesic almost surely, simultaneously for all pairs. Indeed the primary minimum exists, there are finitely many candidate simple paths of cost below any fixed bound from a fixed vertex almost surely by the usual length estimate, and distinct simple paths with a common starting point have distinct edge sets. Secondary costs of cycles are strictly positive. Every subpath is selected between its endpoints. This convention is used also in strips and for tilted costs, with the tilt applied to the primary cost only. Only Theorem~\ref{crowd} and the covering argument below concern arbitrary crossing paths.
104:The same inequalities hold for the event that the first hit of column~$i$ is at height~$j$.
158:outside probability~$C_\rho e^{-v}$. Here constants can depend on the window. Indeed cover it by a bounded number of small scaled squares. Use short connections inside the time interval from each square to a later anchor and from an earlier anchor to the final square, then the free time between the two anchors. This is the connection estimate of~\cite[Lemma~2.1]{int}, with fixed connection durations below~$\rho/4$. The anchor cost uses the point estimate in that section and~\eqref{kin}. Changing the central secant used there to the tangent costs only~$O(Q_n)$ on the window, since their slopes differ by at most~$Q_n/W_n$.
213:Use~$j_*=m=\lfloor\gamma k\rfloor$ time intervals, with~$\gamma>0$ small and fixed at the end. Take~$k_0$ large enough that~$m\ge\gamma k/2$. Let~$l=\lfloor s/m\rfloor$ and take~$m$ successive lengths~$l_j$ in~$\{l,l+1\}$ with sum~$s$. Write~$s_0=0$ and~$s_j=l_1+\cdots+l_j$. We require~$l$ larger than a fixed threshold, which holds after choosing~$\epsilon$ in the theorem small enough. If the event in~\eqref{crowdest} occurs, erase loops first. This only decreases total cost. List the~$k$ crossings in increasing order of their starting heights.
242:For the fixed array consider all families of edge-disjoint pieces with the specified initial ce
… [12766 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:01:25</summary>

````text
<current_time_reminder>It is 2026-12-13 05:01:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:01:33*

````text
exec
await eval(load("epedit"))("crowding.tex",s=>s.replace("Use~$j_*=m=\\lfloor","Use~$m=\\lfloor").replace("coefficients with sum at most one over paths using any given vertex.","coefficients with sum at most one over paths using any given vertex.").replace("apply the union bound to equality along","use the union bound for failures of equality along").replace("If two paths meet earlier on one prefix than on the other, the shared suffix begins at the vertex of intersection. In particular a common vertex of the two first-hit prefixes forces equality of the hits. The monotonicity statement uses just this implication.","If a vertex is common to the two prefixes up to their respective first hits, their shared suffix from this vertex forces equality of the hits. This suffices even if a path later returns to an earlier column.").replace(/^\\newcommand\{\\(sd|diff|YY|CC|HH|FF|EE|LL|TT|ZZ|nep)\}.*\n/gm,''))
await eval(load("compileEP"))("crowding")
await eval(load("epfreeze"))("crowding",1)
await eval(load("otsarchive"))("crowding-v1","crowding.tex crowding.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.4 seconds
Output:


Pages:           13
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

crowding-v1.tex 07be512bd342f909d0d93442912c8ff90c93a802d1d135cc7a7900c5ae3bab8f
inventory 43862 450
missing [] multiple []
cites Counter({'reg': 5, 'prof': 5, 'int': 4, 'use': 2, 'BGHH': 1, 'Ale': 1, 'DEP': 1, 'dir': 1, 'int,reg,prof': 1, 'BK,cor': 1})
markers ['draft', 'Proposed', 'proposed', 'gap', 'proposed', 'open', 'proposed', 'open', 'open', 'draft', 'draft', 'draft', 'draft', 'draft', 'draft']
38-64 \section{Setting and results} inputs

{"chunk_id":"7ad283","wall_time_seconds":1.001524168,"session_id":79374,"original_token_count":38,"output":"timestamps/20261213T050134Z-crowding-v1\ncrowding.pdf: OK\ncrowding.tex: OK\n5c5c7f9ad65dbed80c8f0e9da73b19c883be5a2960fadf8ae41d40f216052167  SHA256SUMS\n"}
{"chunk_id":"3a66c0","wall_time_seconds":0.414412165,"exit_code":0,"original_token_count":197,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n    append 021f8a5bfd148cdd\n    verify PendingAttestation('https://btc.calendar.catallaxy.com')\n -> append e2a85a746da8f3bb70b181f7b1241bab\n    sha256\n    append 5a9cf872020ba705bdfdab6bb78e4bb205377134ca915672f18f26dc0f0d21eb\n    sha256\n    append 21ee0817e6e42e4bffb420cb321850d1fbb2a4aa2c2d1f01853ab1f9b1eee113\n    sha256\n    append 361da7ba71bf6785c0ccd2c1b799844b7503b4318afaaebfb5448e150455829b\n    sha256\n    prepend 6b1e26af\n    append 1ba8f4495b4b21d3\n    verify PendingAttestation('https://finney.calendar.eternitywall.com')\n\n"}
{
 "checked_at_utc": "2026-12-13T05:01:35+00:00",
 "manifest_sha256": "5c5c7f9ad65dbed80c8f0e9da73b19c883be5a2960fadf8ae41d40f216052167",
 "file_count": 3,
 "bitcoin_proof_count": 0,
 "pending_attestations": {
  "https://alice.btc.calendar.opentimestamps.org": 3,
  "https://bob.btc.calendar.opentimestamps.org": 3,
  "https://btc.calendar.catallaxy.com": 3,
  "https://finney.calendar.eternitywall.com": 3
 },
 "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:01:35</summary>

````text
<current_time_reminder>It is 2026-12-13 05:01:35 UTC.</current_time_reminder>
````

</details>

---

### Scott — 2026-12-13 05:01:52 UTC

Ok at this point we really need to understand if the shape is always supporting 1/3 type fluctuations or if it's possible to get something else. Also please commit your changes to the repo so I can see them on main

<details><summary>Context added by the Codex harness — 2026-12-13 05:01:52</summary>

````text
<current_time_reminder>It is 2026-12-13 05:01:52 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 05:01:57 UTC

I’ll add the latest draft to the archive, check for changes from the Lean work, then commit and push only `research/` to `main`. For the shape question, I’ll separate what can happen for general edge laws from what’s possible under the useful-law assumptions.

*Tool call — 2026-12-13 05:02:02*

````text
exec
store("otscrd","timestamps/20261213T050134Z-crowding-v1")
await eval(load("addreg"))("crowding","Cost of disjoint paths, a midpoint bound and two-sided coalescence estimates in strips.",String.raw`## Disjoint crossings, midpoints and coalescence

[Crowding v1](archive/20261213T050134Z/crowding.tex) uses the intrinsic estimates, the positive mean for a tilted crossing from a small interval, and location estimates from Profiles. Theorem A bounds the probability of many disjoint paths of small total cost. Theorem B treats selected full-plane geodesics. Its lower bound is for the most probable height. Theorem C treats coalescence in strips and includes a conclusion about limits in the half-plane. The selection rule uses common independent continuous secondary edge weights. The Brownian comparison is not used.`)
await eval(load("ff"))("git status --short --branch; git log -3 --oneline; git branch -avv; git diff --cached --stat; git ls-remote --heads origin main; git remote get-url origin; git config user.name; git config user.email; git ls-files --others --exclude-standard research/ | wc -l; du -sh research; grep -rnlE '/home/|BEGIN [A-Z]* PRIVATE|/tmp/' research --include='*.tex' --include='*.md' --include='*.py' | head -10")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:



41 versions, 10 batches, 25 direct confirmations
41 PDF and TeX pairs checked. 25 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
41 PDF and TeX pairs checked. 25 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
?? ./

## main...origin/main
?? research/
294532d Input map: draft inputs against FPP-variance's IsotropicVariance library
8296be9 Repository skeleton: pinned source draft, Lake setup on FPP-variance
* main                294532d [origin/main] Input map: draft inputs against FPP-variance's IsotropicVariance library
  remotes/origin/main 294532d Input map: draft inputs against FPP-variance's IsotropicVariance library
a82dc30ce73f415113aa6e55606bace8b4319a74	refs/heads/main
https://github.com/scottnarmstrong/FPP-fluctuations.git
Scott Armstrong
[email redacted]
256
18M	research

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:02:04</summary>

````text
<current_time_reminder>It is 2026-12-13 05:02:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:02:09*

````text
exec
await eval(load("ff"))(`git fetch origin main; git log -6 --oneline origin/main; git rev-list --left-right --count HEAD...origin/main; git ls-tree --name-only origin/main; git diff --stat HEAD origin/main -- README.md docs/ source/ AGENTS.md research/; git worktree list; git ls-tree -r --name-only origin/main | grep -E '(^|/)AGENTS.md$|^research/' | head -15; curl -fsS --max-time 8 https://mempool.space/api/blocks/tip/height;echo`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.1 seconds
Output:

From https://github.com/scottnarmstrong/FPP-fluctuations
 * branch            main       -> FETCH_HEAD
   294532d..a82dc30  main       -> origin/main
a82dc30 HQ: status refresh 05:01 UTC
c013d2c HQ: status refresh 04:59 UTC
e932518 land: LAT-DEFS
c4e665c land LAT-DEFS: LAT-DEFS: lattice definitions (slope chart g, d_t, R(s,t), minimum weight, C^{1,α} on the circle); admit CurvatureVariance.* imports (narrow modules; umbrella refused) for the lattice campaign — guard, unit test, mutation, AGENTS.md
b626816 HQ: status refresh 04:57 UTC
9d40045 LAT-DEFS: LAT-DEFS: lattice definitions (slope chart g, d_t, R(s,t), minimum weight, C^{1,α} on the circle); admit CurvatureVariance.* imports (narrow modules; umbrella refused) for the lattice campaign — guard, unit test, mutation, AGENTS.md
0	390
.gitignore
AGENTS.md
CLAUDE.md
README.md
docs
hq
lean
paper
 AGENTS.md         | 112 ++++++++
 README.md         |  99 ++++++-
 source/SHA256SUMS |   2 -
 source/growth.pdf | Bin 421473 -> 0 bytes
 source/growth.tex | 837 ------------------------------------------------------
 5 files changed, 202 insertions(+), 848 deletions(-)
/home/scott/FPP-fluctuations  294532d [main]
AGENTS.md
979918

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:02:10</summary>

````text
<current_time_reminder>It is 2026-12-13 05:02:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:02:14*

````text
exec
await eval(load("ff"))(`git show origin/main:AGENTS.md; git show origin/main:README.md | head -118; git ls-tree -r --name-only origin/main -- paper | head -70; git ls-tree -r --name-only origin/main | grep -E 'INPUT-MAP|growth\\.(tex|pdf)|SHA256SUMS'|head -60`,5800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# FPP-fluctuations campaign: agent policy

Binds every agent in this repository. Precedence: the authors' explicit instructions, then the installed Lean
formalization skills (`lean-orchestrator`, `lean-statement-audit`, `lean-project-architecture`, `lean-learnings`,
`lean-proof-patterns`, `lean-search-discovery`, `lean-naming-style`), then this file. Report conflicts to the
orchestrator. The plan, pins, agents and workspace will be in `lean/CAMPAIGN.md` (written by the orchestrator); rulings in
`lean/ledger/DECISIONS.md`; progress in the Status section of `README.md`.

The Lake package is `lean/` (library `FPPFluctuations`; the branch is `main`). The source is `paper/growth.tex`, the pinned
research draft "Two sources and the fluctuation scale in planar first-passage percolation" (see `paper/PIN.md` for the
SHA-256 hashes and the timestamps), read-only. Statements are copied from this pin at quoted lines, never from memory; later
changes of the paper enter only through `lean/ledger/ERRATA.md` and `lean/ledger/DEVIATIONS.md`.

Dependencies (pinned to exact commits in `lean/lakefile.lean`, read-only inputs): Mathlib `065356127b` and the package
`FPPVariance` `95ee324` (Armstrong and Bou-Rabee), of which the library `IsotropicVariance` is used for the continuum and, for the lattice campaign (Scott, 2026-12-13), the library `CurvatureVariance`.

## Roles

- **Orchestrator** (Claude Opus, primary session; `lean-orchestrator` skill). Owns source interpretation, the exact
  Lean text of every frozen declaration and its presentation to the authors, the manifest, the dependency graph,
  packet design, acceptance of every diff, approvals of protected changes, sealing, landings and status reports.
- **Provers** write Lean: GPT-6.2 Sol at effort `medium` through `codex-N exec` on `codex-2` and `codex-3` only, each in
  its own tmux session and owned paths. A prover decides decomposition, lemmas and files inside its packet, leaves its work
  uncommitted, and stops at its stop condition or when the frozen interface is insufficient or wrong.
- **Auditors** (Claude Opus; subagents of the orchestrator, or headless `claude-N -p --model opus`, refute-first,
  independent, never edit sources, never audit their own work). Headless accounts in this order: `claude-13`, `claude-14`,
  `claude-8`, `claude-10`, `claude-5`.
- **Never** `claude-0`, `claude-4`, `claude-6`, `claude-9`, `codex-1` or `codex-4`.
- No job spawns subagents.

## Frozen-anchor discipline

- Only author-approved exact Lean declarations are frozen: one public declaration per file under
  `lean/FPPFluctuations/Frozen/`, one entry in `lean/frozen-anchors.json`, a theorem's body `by sorry` with
  state `DRAFT_SORRY` until it is sealed. These are the only permitted `sorry`. Until the first freeze the manifest is
  the bootstrap state (`DRAFT`, no anchors), which permits nothing.
- Never edit a frozen file. If it looks wrong, stop and report. Corrections are 
… [12238 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:05:18</summary>

````text
<current_time_reminder>It is 2026-12-13 05:05:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:05:21*

````text
exec
text(load("ff"));await eval(load("ff"))("git show origin/main:AGENTS.md; git show origin/main:README.md | head -118; git ls-tree -r --name-only origin/main -- paper | head -70; git ls-tree -r --name-only origin/main | grep -E 'INPUT-MAP|growth\\.(tex|pdf)|SHA256SUMS'|head -60",5800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

async(cmd,max_output_tokens=3500)=>{let r=await tools.exec_command({cmd,workdir:load("ffdir"),max_output_tokens}); text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}
# FPP-fluctuations campaign: agent policy

Binds every agent in this repository. Precedence: the authors' explicit instructions, then the installed Lean
formalization skills (`lean-orchestrator`, `lean-statement-audit`, `lean-project-architecture`, `lean-learnings`,
`lean-proof-patterns`, `lean-search-discovery`, `lean-naming-style`), then this file. Report conflicts to the
orchestrator. The plan, pins, agents and workspace will be in `lean/CAMPAIGN.md` (written by the orchestrator); rulings in
`lean/ledger/DECISIONS.md`; progress in the Status section of `README.md`.

The Lake package is `lean/` (library `FPPFluctuations`; the branch is `main`). The source is `paper/growth.tex`, the pinned
research draft "Two sources and the fluctuation scale in planar first-passage percolation" (see `paper/PIN.md` for the
SHA-256 hashes and the timestamps), read-only. Statements are copied from this pin at quoted lines, never from memory; later
changes of the paper enter only through `lean/ledger/ERRATA.md` and `lean/ledger/DEVIATIONS.md`.

Dependencies (pinned to exact commits in `lean/lakefile.lean`, read-only inputs): Mathlib `065356127b` and the package
`FPPVariance` `95ee324` (Armstrong and Bou-Rabee), of which the library `IsotropicVariance` is used for the continuum and, for the lattice campaign (Scott, 2026-12-13), the library `CurvatureVariance`.

## Roles

- **Orchestrator** (Claude Opus, primary session; `lean-orchestrator` skill). Owns source interpretation, the exact
  Lean text of every frozen declaration and its presentation to the authors, the manifest, the dependency graph,
  packet design, acceptance of every diff, approvals of protected changes, sealing, landings and status reports.
- **Provers** write Lean: GPT-6.2 Sol at effort `medium` through `codex-N exec` on `codex-2` and `codex-3` only, each in
  its own tmux session and owned paths. A prover decides decomposition, lemmas and files inside its packet, leaves its work
  uncommitted, and stops at its stop condition or when the frozen interface is insufficient or wrong.
- **Auditors** (Claude Opus; subagents of the orchestrator, or headless `claude-N -p --model opus`, refute-first,
  independent, never edit sources, never audit their own work). Headless accounts in this order: `claude-13`, `claude-14`,
  `claude-8`, `claude-10`, `claude-5`.
- **Never** `claude-0`, `claude-4`, `claude-6`, `claude-9`, `codex-1` or `codex-4`.
- No job spawns subagents.

## Frozen-anchor discipline

- Only author-approved exact Lean declarations are frozen: one public declaration per file under
  `lean/FPPFluctuations/Frozen/`, one entry in `lean/frozen-anchors.json`, a theorem's body `by sorry` with
  state `DRAFT_SORRY` until it is sealed. These are the only permitted `sorry`. Un
… [12423 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:05:21</summary>

````text
<current_time_reminder>It is 2026-12-13 05:05:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:05:26*

````text
exec
text([load("registrysync"),load("ep"),load("ffdir"),load("addreg")]); await eval(load("ff"))("git remote -v; git rev-parse --show-toplevel; git status --short --branch; git fetch origin main; git ls-tree --name-only origin/main; ls /home/scott/data/fpp-lean/env.sh; ls research; git ls-tree -r --name-only origin/main research/; grep -nE 'source|INPUT-MAP|lean|branch|main' research/{GUIDE,README}.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.9 seconds
Output:

["async()=>{await eval(load(\"ep\"))(\"python checks/registry.py && cd /home/scott/FPP-fluctuations/research && sha256sum --quiet --check SHA256SUMS && python3 verify.py && /home/scott/FPP-exponents/endpoint/checks/ots-env/bin/python verify.py --receipts && git status --short -- .\")}","async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}","/home/scott/FPP-fluctuations","async(name,description,guide='',before='peano')=>{await eval(load(\"epedit\"))(\"checks/registry.py\",s=>{if(s.includes(\" ('\"+name+\"',\"))throw Error(\"already there\");return s.replace(\" ('\"+before+\"',\",\" ('\"+name+\"',\"+JSON.stringify(description)+\"),\\n ('\"+before+\"',\")});if(guide)await eval(load('ffile'))(\"GUIDE.md\",\"\\n\"+guide,\">>\");await eval(load(\"registrysync\"))()}"]
origin	https://github.com/scottnarmstrong/FPP-fluctuations.git (fetch)
origin	https://github.com/scottnarmstrong/FPP-fluctuations.git (push)
/home/scott/FPP-fluctuations
## main...origin/main [behind 390]
?? research/
From https://github.com/scottnarmstrong/FPP-fluctuations
 * branch            main       -> FETCH_HEAD
   a82dc30..039a817  main       -> origin/main
.gitignore
AGENTS.md
CLAUDE.md
README.md
docs
hq
lean
paper
/home/scott/data/fpp-lean/env.sh
GUIDE.md
README.md
SHA256SUMS
archive
index.json
verify.py
research/GUIDE.md:3:The [catalogue](README.md) links to the full papers and source files. These are working manuscripts with proposed proofs. This guide distinguishes the models and the most important dependencies for proof checking. No assertion here certifies an independent review or a completed Lean proof.
research/GUIDE.md:15:The [pinned source](../source/growth.tex) and [input map](../docs/INPUT-MAP.md) are separate from this research collection. The following order separates lemmas using a hypothetical sequence of bad scales from unconditional statements.
research/GUIDE.md:19:| 1–2 | Define contacts and move one source | The square label must be determined before reading its noise. For white noise the restrictions are distributions. The cost of a path is distinct from the integral along a selected distance geodesic. |
research/GUIDE.md:23:| 7 | Count contacts | The estimate is integrated over the source lag. Check the order of the supremum, the finite-length remainder and the bootstrap. |
research/GUIDE.md:24:| 8–9 | Close the upper bound and deduce consequences | Apply the finite-scale estimates again after the contradiction. The conclusion of the main theorem contains no record-scale hypothesis. |
research/README.md:8:- For the planar scalar upper bound begin with [growth.pdf](archive/20261213T021053Z/growth.pdf). The [formalization input](../source/growth.tex) is pinned separately in [source/SHA256SUMS](../source/SHA256SUMS). Its copy in this archive is [growth v2](archive/20261213T021053Z/growth.tex).
research/README.md:9:- F
… [1992 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:05:27</summary>

````text
<current_time_reminder>It is 2026-12-13 05:05:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:05:31*

````text
exec
await eval(load("ff"))("cat /home/scott/data/fpp-lean/env.sh; git ls-tree -r --name-only origin/main -- paper; git show origin/main:paper/growth.tex | cmp - research/archive/20261213T021053Z/growth.tex && echo pinned-same; git show origin/main:paper/SHA256SUMS; head -110 /home/scott/data/fpp-lean/bin/pipeline/land.py; git log -6 origin/main --oneline"); await eval(load("ep"))("grep -nE 'source|main|growth' checks/registry.py; tail -19 checks/stamps.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

# source this in every campaign shell
export ELAN_TOOLCHAIN=fpp-lean
export LAKE_CACHE_DIR=/home/scott/data/fpp-lean/cache
export LEAN_NUM_THREADS=2
export PATH=$HOME/.elan/bin:$PATH
export FPP_HOME=/home/scott/data/fpp-lean
export LEAN_GATE_DIR=/home/scott/data/fpp-lean/gate
paper/PIN.md
paper/SHA256SUMS
paper/growth.pdf
paper/growth.tex
paper/lattice/PIN.md
paper/lattice/SHA256SUMS
paper/lattice/aperture.pdf
paper/lattice/aperture.tex
paper/lattice/corridors.pdf
paper/lattice/corridors.tex
paper/lattice/intrinsic.pdf
paper/lattice/intrinsic.tex
paper/lattice/lattice.pdf
paper/lattice/lattice.tex
paper/lattice/microscopic.pdf
paper/lattice/microscopic.tex
paper/lattice/outward.pdf
paper/lattice/outward.tex
paper/lattice/peano.pdf
paper/lattice/peano.tex
paper/lattice/power.pdf
paper/lattice/power.tex
paper/lattice/profiles.pdf
paper/lattice/profiles.tex
paper/lattice/regularity.pdf
paper/lattice/regularity.tex
paper/lattice/scales.pdf
paper/lattice/scales.tex
paper/lattice/useful.pdf
paper/lattice/useful.tex
pinned-same
2b8d81a4c56c36b61d931f4c1be9f2c800199c5ed0b1d85dd019cba59f1046ce  growth.tex
b96e56fa481194883635d6ccfb312cf36720edfe58764af897d345d5f09c9131  growth.pdf
#!/usr/bin/env python3
"""The single integrator of a Lean campaign: nothing else writes the campaign branch.

  submit NAME --owned PATH... --summary S [--interface] [--policy] [--engine E]
      Check that everything worktree NAME changed (committed or not) lies in the owned
      repo-relative paths, commit it on work/NAME and queue the tip.
  approve NAME TIP --kind policy|review
      Record an approval of exactly that tip in approvals_dir (run by the orchestrator or the
      review runner, never by a prover).
  run --once | --loop [--interval S]
      Merge all queued packets (FIFO; an --interface packet lands alone, first) into a candidate
      in the integration worktree; run the static checks, `lake build`, the zero-warning rule and
      the axiom check on it; drop the packets responsible for any failure and rebuild; then run
      HQ, record the landing and fast-forward the campaign branch to exactly that commit.
  status [--json]
      Queue, running phase, last 10 landings, rejected packets.

The branch moves only after verification, so a crash or kill at any point leaves it and the
queue unchanged.  All worktrees share the Lake artifact cache, so a module a worker already
compiled is reused.  Lake does not replay the log of a cached module: its warnings are read
from the .trace file of the worktree that compiled it, else the module is elaborated once more.

Commands run in the integration package directory.  static_cmd gets `--base REF` and axiom_cmd
`--changed REF` appended unless the command contains {base} or {modules}; a failure should name
the offending files or modules.  hq_cmd may exit 3 ("nothing to change").  Changes to scripts/,
the lakefile, manifest, toolchain, .gitignore, frozen files or the frozen manif
… [11925 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:05:32</summary>

````text
<current_time_reminder>It is 2026-12-13 05:05:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:05:37*

````text
exec
store("ff",load("ff").replace('{cmd,workdir:', '{cmd:"source /home/scott/data/fpp-lean/env.sh && "+cmd,workdir:'));await eval(load("ff"))("git merge --ff-only origin/main --quiet && git status --short --branch; ls -a $FPP_HOME; grep -nE 'push|fetch|ff-only|remote|rebase' $FPP_HOME/bin/{pipeline/land.py,hq_update.py}; ls $FPP_HOME/bin; cat paper/lattice/PIN.md; grep -nE '(remote|hq_update|push|github)' lean/CAMPAIGN.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

## main...origin/main
?? research/
.
..
approvals
bin
cache
deps
env.sh
gate
graph
hq
jobs
logs
notes
paper-lattice
pipeline.json
prompts
prover_limits.json
queue
repo
scratch
src
toolchain
wt
/home/scott/data/fpp-lean/bin/pipeline/land.py:414:    """The remote moved by files that need verification: redo the landing."""
/home/scott/data/fpp-lean/bin/pipeline/land.py:516:    def remote_tip(self) -> str | None:
/home/scott/data/fpp-lean/bin/pipeline/land.py:518:        if not cfg.remote:
/home/scott/data/fpp-lean/bin/pipeline/land.py:520:        p = run_git(cfg.repo, "ls-remote", "--exit-code", cfg.remote, f"refs/heads/{cfg.branch}", check=False)
/home/scott/data/fpp-lean/bin/pipeline/land.py:524:            p = run_git(cfg.repo, "fetch", "-q", "--no-tags", cfg.remote,
/home/scott/data/fpp-lean/bin/pipeline/land.py:525:                        f"+refs/heads/{cfg.branch}:refs/remotes/{cfg.remote}/{cfg.branch}", check=False)
/home/scott/data/fpp-lean/bin/pipeline/land.py:527:            if cfg.push:
/home/scott/data/fpp-lean/bin/pipeline/land.py:528:                raise PipelineError(f"cannot fetch from {cfg.remote}: {p.stderr.strip()}")
/home/scott/data/fpp-lean/bin/pipeline/land.py:529:            self.say(f"warning: cannot fetch from {cfg.remote}; using the local branch")
/home/scott/data/fpp-lean/bin/pipeline/land.py:531:        return git(cfg.repo, "rev-parse", f"refs/remotes/{cfg.remote}/{cfg.branch}")
/home/scott/data/fpp-lean/bin/pipeline/land.py:533:    def starting_point(self, local: str, remote: str | None) -> str:
/home/scott/data/fpp-lean/bin/pipeline/land.py:534:        if remote is None or is_ancestor(self.cfg.repo, remote, local):
/home/scott/data/fpp-lean/bin/pipeline/land.py:536:        if is_ancestor(self.cfg.repo, local, remote):
/home/scott/data/fpp-lean/bin/pipeline/land.py:537:            return remote
/home/scott/data/fpp-lean/bin/pipeline/land.py:539:        if run_git(self.tree, "merge", "--no-ff", "-q", "-m", "land: merge remote", remote, check=False).returncode:
/home/scott/data/fpp-lean/bin/pipeline/land.py:541:            raise PipelineError("the local and remote campaign branches diverged and conflict")
/home/scott/data/fpp-lean/bin/pipeline/land.py:561:            git(checkout, "merge", "-q", "--ff-only", new)
/home/scott/data/fpp-lean/bin/pipeline/land.py:563:    def publish(self, local: str, remote: str | None, final: str) -> str:
/home/scott/data/fpp-lean/bin/pipeline/land.py:567:        if cfg.push:
/home/scott/data/fpp-lean/bin/pipeline/land.py:569:                p = run_git(self.tree, "push", "-q", cfg.remote, f"{final}:refs/heads/{cfg.branch}", check=False)
/home/scott/data/fpp-lean/bin/pipeline/land.py:572:                moved = self.remote_tip()
/home/scott/data/fpp-lean/bin/pipeline/land.py:573:                if moved == remote or moved is None:
/home/scott/data/fpp-lean/bin/pipeline/land.py:574:                    raise PipelineError(f"push failed: {p.stderr
… [2943 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:05:37</summary>

````text
<current_time_reminder>It is 2026-12-13 05:05:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:05:44*

````text
exec
await eval(load("ff"))(`sed -i 's|../source/growth.tex|../paper/growth.tex|' research/GUIDE.md; for f in paper/lattice/*.{tex,pdf}; do fbase=$(basename "$f"); if ! find research/archive -name "$fbase" -exec sha256sum {} + | grep -q "$(sha256sum "$f" | cut -d' ' -f1)"; then echo "pin-diff $f"; fi; done; ls -1 paper/lattice/*.tex|wc -l; cat $FPP_HOME/bin/hq_fast.sh |head -85`)
await eval(load("epedit"))("checks/registry.py",s=>s.replaceAll("../source/growth.tex","../paper/growth.tex").replaceAll("source/SHA256SUMS","paper/SHA256SUMS").replace("Establishing that estimate for all useful laws remains open.","Establishing that estimate for all useful laws remains open. See the [separate lattice pins](../paper/lattice/SHA256SUMS) for the subset used in the formalization."))
await eval(load("registrysync"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.9 seconds
Output:

12
#!/usr/bin/env bash
# hq_fast.sh: refresh the HQ (README.md HQ block, hq/*) on the current tip of origin/main and push a report-only commit
# straight to main (no queue, no build). Every changed file must be README.md or under hq/, else nothing is pushed.
# A rejected push (main moved meanwhile) is retried on the next cycle. Loop: hq_loop.sh (tmux fpp-hqfast, every 2 min).
set -euo pipefail; D=/home/scott/data/fpp-lean; export PIPELINE_CONFIG=$D/pipeline.json PYTHONDONTWRITEBYTECODE=1
W=$D/wt/hqfast
[ -d $W ] || python3 $D/bin/pipeline/worktree.py new hqfast >/dev/null
cd $W
git fetch -q origin main
git reset -q --hard origin/main
git clean -q -f -d -- README.md hq 2>/dev/null || true
rc=0; python3 $D/bin/hq_update.py $W || rc=$?
if [ $rc = 3 ]; then echo "no change"; exit 0; fi
[ $rc = 0 ] || { echo "hq_update.py failed rc=$rc"; exit 1; }
git add README.md hq
bad=$(git status --porcelain | grep -vE '^.. (README\.md|hq/)' || true)
[ -z "$bad" ] || { echo "refusing: non-report changes: $bad"; git reset -q --hard; exit 1; }
git diff --cached --quiet && { echo "no change"; exit 0; }
git commit -q -m "HQ: status refresh $(date -u +%H:%M) UTC

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>"
git push -q origin HEAD:main && echo "pushed $(git rev-parse --short HEAD)" || echo "push rejected; retry next cycle"


41 versions, 10 batches, 25 direct confirmations
41 PDF and TeX pairs checked. 25 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
41 PDF and TeX pairs checked. 25 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
?? ./

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:05:45</summary>

````text
<current_time_reminder>It is 2026-12-13 05:05:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:05:51*

````text
exec
await eval(load("ff"))(`git fetch -q origin main && git merge --ff-only -q origin/main && git add -- research/ && git diff --cached --stat | tail -10; git diff --cached --name-only | grep -v '^research/' || true; git ls-files --others --ignored --exclude-standard research/ | head; git diff --cached --check|head -25; find research -type f -printf '%f\\n'|sed 's/.*\\.//'|sort|uniq -c; git grep -n '/home/scott' -- research/ |grep -v -E '\\.pdf|\\.ots'|head; git status -sb | head -8; git ls-files research/ | wc -l; cat research/GUIDE.md`,3000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

Warning: truncated output (original token count: 3046)
Total output lines: 106

 research/archive/20261213T050134Z/SHA256SUMS       |    2 +
 research/archive/20261213T050134Z/SHA256SUMS.ots   |  Bin 0 -> 910 bytes
 research/archive/20261213T050134Z/crowding.pdf     |  Bin 0 -> 306722 bytes
 research/archive/20261213T050134Z/crowding.pdf.ots |  Bin 0 -> 910 bytes
 research/archive/20261213T050134Z/crowding.tex     |  450 ++++++++
 research/archive/20261213T050134Z/crowding.tex.ots |  Bin 0 -> 875 bytes
 research/archive/20261213T050134Z/report.json      |   34 +
 research/index.json                                |  649 +++++++++++
 research/verify.py                                 |  159 +++
 256 files changed, 39817 insertions(+)
research/archive/20261213T021053Z/collision.tex:75: trailing whitespace.
+ &\PP\big(Z_1(t)+dt\mathbf e\le u\mathbf e,\ 
research/archive/20261213T021053Z/collision.tex:238: trailing whitespace.
+ \frac1K\sum_{\substack{1\le i<K\\m\ge \sqrt K}}\ 
research/archive/20261213T021053Z/corridors.tex:463: trailing whitespace.
+ \cA_m=\{q:\ D(q)+V(q)\le U+m,\ 
research/archive/20261213T021053Z/kicks.tex:423: new blank line at EOF.
research/archive/20261213T021053Z/peano.tex:533: trailing whitespace.
+In particular the sum in~\eqref{eraserest} uses the largest failing dyadic radius and increases the contact allowance to a constant times that radius. The probability bound at each radius absorbs all powers from~\eqref{firstJ}. 
research/archive/20261213T021053Z/peano.tex:829: trailing whitespace.
+But~$Y_j^*\ge d_v$ almost surely. If~$d_v>0$, sending~$\lambda\to\infty$ makes the sum tend to zero by domination at~$\lambda=1$. Hence~$d_v=0$. 
research/archive/20261213T021053Z/peano.tex:1129: trailing whitespace.
+By stationarity and continuity all fields are deterministic simultaneously. For a fixed spatial velocity~$v$ the deterministic cost at time~$T$ and displacement~$Tv$ is in fact~$aT v^2$. The lower bound is~\eqref{mean}. For the reverse inequality one can bisect a minimizing path of duration~$2T$ and displacement~$2Tv$ exactly as in the proof of Lemma~\ref{idle}, now subtracting the linear motion~$v t$ from its spatial position. The middle piece of duration~$T$ has displacement~$Tv$, and so does the concatenation of the two remaining pieces after translation. By deterministic stationarity and composition their combined cost is at least twice the cost at~$(T,Tv)$. Iterate and use the upper bound~\eqref{mean} at large durations. This proves equality with~$K$ everywhere, which also gives~$D=K$ by~\eqref{changed}. 
research/archive/20261213T021053Z/prior/corridors-v1.tex:463: trailing whitespace.
+ \cA_m=\{q:\ D(q)+V(q)\le U+m,\ 
research/archive/20261213T021053Z/prior/corridors-v2.tex:463: trailing whitespace.
+ \cA_m=\{q:\ D(q)+V(q)\le U+m,\ 
research/archive/20261213T021053Z/prior/kicks-v1.tex:423: new blank line at EOF.
research/archive/20261213T021053Z/prior/peano-v1.tex:533:
… [9143 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:05:52</summary>

````text
<current_time_reminder>It is 2026-12-13 05:05:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:05:56*

````text
exec
await eval(load("ff"))(`set -e
git diff --cached --check -- research/:^none research/{GUIDE.md,README.md,verify.py,index.json}
git commit --quiet -m "Archive 41 FPP manuscript versions with hashes, timestamp receipts and reading guide" -- research/
git log -1 --oneline
git push origin HEAD:main
git fetch -q origin main
git merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status --short --branch`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.6 seconds
Output:

ea08710 Archive 41 FPP manuscript versions with hashes, timestamp receipts and reading guide
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   039a817..ea08710  HEAD -> main
ea087104025d715cca4e70b5d60417acb2c18717
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:06:00</summary>

````text
<current_time_reminder>It is 2026-12-13 05:06:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:06:07*

````text
exec
text((await tools.web__run({search_query:[{q:"oriented percolation cone bounded variance first passage percolation Zhang Durrett Auffinger Damron inside cone bounded variance atom flat edge critical"}],response_length:"short"})).content)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:

undefined
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:06:08</summary>

````text
<current_time_reminder>It is 2026-12-13 05:06:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:06:11*

````text
exec
text(load("websearch"));text(await tools.web__run({search_query:[{q:"oriented percolation cone bounded variance first passage percolation Zhang Durrett Auffinger Damron inside cone bounded variance atom flat edge critical"}],response_length:"short"}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

async(key,queries,opt={})=>{let r=await tools.web__run({search_query:queries.map(q=>({q})),response_length:'long',...opt});store(key,r);text(String(r).split("--------------------------------------------------------------------------------").map(x=>x.trim().split("\n")[0].slice(0,200)).slice(0,24).join("\n"))}
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=22)
citeturn117search12 [wordlim: 200] Published: 2.3 years ago; This collection was introduced by Durrett and Liggett [68] and further studied by
Marchand [128], Zhang [166, 167] and by Auﬃnger and Damron [15]. ... is the presence of a ﬂat edge for the limit shape, as we describe below. ... where ⃗pc is the critical parameter for oriented percolation on Z2 (see, e.g., [67]). ... edge of the percolation cone came in 2002 when Marchand [128, Theorem 1.4] proved
--------------------------------------------------------------------------------
Differentiability at the edge of the percolation cone and related results in first-passage percolation (https://arxiv.org/abs/1105.4172)
citeturn117academia13 [wordlim: 200] Published: 15.6 years ago; Title: Differentiability at the edge of the percolation cone and related results in first-passage percolation
Authors: Antonio Auffinger, Michael Damron ... We first show that for each such mu, the boundary of the limit shape for mu is differentiable at the endpoints of flat edges in the so-called percolation cone. ... We establish a lower bound for the variance of the passage time to distance n of order log n in any direction outside the percolation cone under a condition of finite exponential moments for mu.
--------------------------------------------------------------------------------
However, there is one class of weights where the limit shape is known in some directions. This collection was introduced by Durrett and Liggett [68] and further studied by Marchand [128], Zhang [166, 167] and by Auffinger and Damron [15]. Its main feature is the presence of a flat edge for the limit shape, as we describe below. We will stick to dimension 2 in what follows. (https://sites.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=22)
citeturn117search14 [wordlim: 200] Published: 11.1 years ago; Crawled: yesterday; This collection was introduced by Durrett and Liggett [68] and further studied by Marchand [128], Zhang [166, 167] and by Auffinger and Damron [15]. Its main feature is the presence of a flat edge for the limit shape, as we describe below. ... where \(\vec{p}_c\) is the critical parameter for oriented percolation on \(\mathbb{Z}^2\) (see, e.g., [67]). ... A non-trivial statement about the edge of the percolation cone came in 2002 when Marchand [128, Theorem 1.4] proved that this inequality is in fact strict:
--------------------------------------------------------------------------------
However, there is one class of weights where the limit shape is kn
… [13577 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:06:12</summary>

````text
<current_time_reminder>It is 2026-12-13 05:06:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:06:19*

````text
send_message_to_user_async
{"message":"I pushed [the research archive](https://github.com/scottnarmstrong/FPP-fluctuations/tree/main/research) to `main` and verified [commit ea08710](https://github.com/scottnarmstrong/FPP-fluctuations/commit/ea087104025d715cca4e70b5d60417acb2c18717) on the remote. It contains 41 PDF versions and their sources. I checked every hash and receipt. There are 25 direct Bitcoin confirmations so far. The commit only touches `research/`.\n\n**Other exponents are possible for general i.i.d. laws.** Take weights 1 and 2, with mass at 1 above the oriented percolation threshold. On the diagonal the shape has a flat edge and the variance stays of order one ([survey, §3](https://sites.math.duke.edu/~rtd/FPP/50yrsFPP.pdf#page=43)). The harder question is whether a useful law, including a continuous bounded one, can give a different exponent. I’m now focusing on that distinction."}
````
<details><summary>Output</summary>

````text
{"accepted":true}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:06:19</summary>

````text
<current_time_reminder>It is 2026-12-13 05:06:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:06:23*

````text
exec
text([load("otscheck"),load("epedit"),load("epfile")]);await eval(load("ep"))("curl -fsS https://mempool.space/api/blocks/tip/height; echo; cat checks/martingale.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

["async(d=load(\"otsbase\"),upgrade=true)=>{let r=await tools.exec_command({cmd:`set -eu; cd /home/scott/FPP-exponents/endpoint; d=${d}\n${upgrade?`if [ ! -f \"$d/verified.json\" ]; then\n (cd \"$d\"; if [ ! -d pending-original ];then mkdir pending-original; cp -p *.ots pending-original/; fi\n if test -f SHA256SUMS.ots.bak; then mkdir -p backup; for f in *.ots.bak; do mv \"$f\" \"backup/$f.$(date -u +%s)\";done;fi\n ../../checks/ots-env/bin/ots --cache ../../checks/ots-cache upgrade SHA256SUMS.ots *.pdf.ots *.tex.ots > upgrade.txt 2>&1 || true; head -10 upgrade.txt)\nfi`:\"\"}\nchecks/ots-env/bin/python checks/verify_receipts.py \"$d\"`,yield_time_ms:1000});text(r)}","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}","async(p,t,mode=\">>\")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'\n${t}\nENDX`)"]
979918
2026-12-13 04:21 New effort spatial Brownian. In any scaling limit F centered stationary increments of tilted long flat at scales W=Q². N uniform. For ordered compact starting groups A,B with costs and gap h. H(F;A)=inf A+F. R=1/2∂gap E(H_A−H_B)^2 bounded positive by Dijkstra. IF R constant irrespective of A (B point) then differentiation wrt heights of A implies E[(F(y)−F(x)) f(F(z)−F(x),z≤x)]=0 by varying y≥x. Thus F continuous martingale (also reverse), stationary increments. If R independent given lag (lag density), ∂gap E min(H_A,H_B+c)=−κ E[tie], directly forces Gaussian. Need proof via regeneration at branch. 

Finite average R_h(A,B;r) over fixed h ≪r (marginal E response to gap change) bounded. For thin time ε(r), restricted strips with disjoint paths for A and B give exact average R_h forward on new random entrance inputs plus errors exp(-ε^-c)*r/h. For high/low extremal sequences, only need compare with probability much larger than this error, via forcing small d moves along cheap tubes in many independent thin slabs. Group support diameter may be L times gap. Aim contract via regenerating (moving center toward targets without long horizontal excursions). Hard because Markov support expands unconditionally and movement error proportional to 1/h. 

Idea restrict only interface gap g'=(1-d)g, supports allowed unbounded on far sides. At h fixed, R_h inputs of very large diameter relative g may actually have gap response dominated scale ≫h where merger happens. Transfer to smaller scales via growth of geodesic widths. 

Need comparison R(merged A0,A1;B)−R(A0;B) when A1 inactive w.h.p. equals Cov((A0−A1)_+, B(y+h)−B(y))/h. Cauchy gives p^.5/√h. Key improve via averaging other *spatial translations* on scale where competition independent. Could use spat
… [25775 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:06:23</summary>

````text
<current_time_reminder>It is 2026-12-13 05:06:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:06:25*

````text
exec
await eval(load("ep"))("cat profiles.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.09in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[hypertexnames=false,colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Tilted profiles and curvature}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Tilted profiles and curvature}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\one}{\mathbf 1}
\newcommand{\diff}{\mathop{}\!{\rm d}}
\newcommand{\eps}{\varepsilon}
\newcommand{\sd}{\operatorname{sd}}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{cor}[prop]{Corollary}
\numberwithin{equation}{section}
\newcommand{\Lip}{\operatorname{Lip}}
\newcommand{\clip}{\operatorname{clip}}

\newcommand{\Bw}{\mathcal B}
\newcommand{\GG}{\mathcal G}
\newcommand{\HS}{\mathsf H}
\newcommand{\LK}{\mathsf K}
\newcommand{\DW}{\mathsf d}
\title{Tilted profiles and curvature\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This draft gives a reduction of the all-direction fluctuation question to a finite-strip estimate in one spatial variable. First we bound increments of the passage cost to a free endpoint with a linear tilt. The estimates hold at the square-root scale uniformly in the length of the strip. A second result uses a further hypothesis on the law of this profile. Under a Brownian approximation on fixed windows the fluctuation exponent is~$1/3$. With a summable quantitative error as specified below, the two-sided bounds hold without a loss. The Brownian approximation is an open step. The other inputs are the estimates proposed in the preceding drafts.

\section{Setup and results}\label{intro}

Take independent nonnegative weights of common law~$\nu$ on the unoriented edges of the square lattice, and let~$m=\inf\operatorname{supp}\nu$. Assume
\begin{equation}\label{use}\tag{U}
 \E e^{b\tau_e}<\infty\quad\text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }m=0,\\
  \nu(\{m\})<\vec p_c &\text{if }m>0,
 \end{cases}
\end{equation}
where the thresholds are for ordinary and oriented bond percolation. Write~$T$ for passage time, $\mu$ for the norm and~$g(t)=\mu(1,t)$. We use strict convexity and differentiability from~\cite{use}, with the proofs there extending~\cite{ABG}. For~$p=g'(t)$ put
\[
 t_p=t,\qquad h(p)=\min_a\{g(a)-pa\}=g(t)-pt,\qquad
 \ell_t(z)=h(p) z_1+p z_2 .
\]
Thus~$h$ i
… [35469 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:06:25</summary>

````text
<current_time_reminder>It is 2026-12-13 05:06:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:06:32*

````text
exec
await eval(load("ep"))("cat checks/benz.md; wc -l checks/{flatness,collision2}.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

03:48 approach Brownian spatial law. Background end of checks/flatness.md. Available intrinsic, regularity, useful drafts. Goal all useful iid exp moment optimal matching via doubling -> Brownian stationary profile with rate, Cameron-Martin formula. No outside agent.

CLT blocking issue: approximating increment at scale r by truncating time at W_s≫r, influence extends many neighboring blocks. Simple mixing by tilts only gives polynomial dependencies. Need use conditional shift symmetry.
Alternative test adding independent Brownian input F+λB. Gaussian integration by parts gives exact identities. At semigroup mixing, unknown F small relative perturbation when λ large. Look for induction using smooth input to deduce kinetic f derivatives.
Promising mixed parameter method. F^q,G^r independent families forward/backward. Their differences increase with means δ. For functional min/max smoothed via integration over positions (mollifier), mixed derivatives have Cδ² bound at fixed spatial scale by independence. Need express h(p) curvature via mixed derivative of KPZ semigroup cross-time correlation.
Want J(q,p)=(h(q)−h(p))/(q−p) Lipschitz. S=F^q+G^p arbitrary stationary time cocycle. Current constant from threshold transport, normalize by signed density q−p. Need represent J locally via F^q,G^p without dividing. Look for Ward identity using convolution identity min_x F+G, translation derivatives, spatial increments.
Derivative determinant ∆t=E det(d∂_q F^q,d∂_p G^p) signed. Opposite competition interfaces in independent halves. Q=p cancellation by symmetry. Could convert signed crossing to nonnegative event requiring discrepancy of third geodesic of density δ independent by spacetime split.
Flexible: stationary gradient determinant depends only means irrespective joint coupling. Can choose joint laws of multiple tilted fields (time-reversed or spatial-translated) to make determinant pointwise signed. For p=q same backward coupling non-crossing; want decay for small parameter gap via independent slabs. 
Generalized coupling via random displacement h(time,space) stationary or equivariant preserving cohomology. Want pointwise determinant bound product of independent discrepancies A,B,C. Try moving cut at intersection of independent characteristic levels.
Independent forward/backward profiles F^p,G^r. Running min S=F+G gives reflected F_new=inf_{j≤x} S(j)−G(x)≤F(x), same slope p. Acts as queueing for arbitrary kernels if derivative in time duality. Try comparing F with F_new via shape uniqueness.
FACT H(y)=min_{j≤y}S(j)−G(y) (S negative drift) is subsolution for same cost D! H_{i+1}(y)≤H_i(x)+D(x,y). For j≤x minimizing A_i, k G optimizer, if k≤y clear, if k>y Monge compares excess of going to y instead. Thus F-H≥0 nondecreasing along F characteristic, H=F on records propagates backward. Similar transform complementary side.
Subsolution approach: construct gradient with horizontal gain δ via dynamic correction wi
… [31347 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:06:32</summary>

````text
<current_time_reminder>It is 2026-12-13 05:06:32 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:06:45</summary>

**Reconstructing lattice identities**

</details>

*Tool call — 2026-12-13 05:06:45*

````text
exec
await eval(load("ep"))("cat checks/flatness.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 03:27 Goal universal curvature. Background checks/shape.md and collision2. Now regularity v1, doubling and 1/4+ε lower. Main challenge upper n^1/3 <=> uniform quadratic lower d_t(u)≥c u². Explore finite-temperature polymer statistical tilt symmetry, cross terms for separate tilt on each time increment. For independent time-translation invariant slabs, f_n(p_1,..,p_n)=E min ∑ D_j + p_j (y_j−y_{j−1}). Need f_n(p,..,p) curvature ≤Cn. If increments negatively correlated annealed covariance (derivative cross terms) and single tilt bounded, done. Or test against weights p_j independent signs and use stationarity to compare constant p vs oscillatory.
Observation seam shifts a_i: costs ∑ K_i(y_{i-1}+a_{i-1},y_i)−p y_n. For any integers a the shifted value has law X(0)−p∑a_i and optimum Y n shifted by ∑a_i. At tilt p,q, ΔY^p ≤ΔY^q for monotone response to local shifts? Need Ward or PSD via changing coordinates.
Continuum smooth potential model K_i(x,y)=φ(y−x)+V_i(y), φ uniform convex, V_i independent spatial stationary. Shift kinetic displacement x by a_i, preserving noise via translating all subsequent fields. Denote local velocity difference d_i=δ_{i+1}−δ_i between two replicas (δ_j relative position), A_i=φ'(v_i')−φ'(v_i)=a_i d_i, c≤a_i≤C. Ward identities: under tie measure/quenched covariance, E A_i d_j=δij, E A_i A_j=δij b_i, E A_i δ_j=1_{j>i}. Want E (∑d_i)^2≤Cn. Variable coefficients orthogonality insufficient for general Hilbert variables. Key conditional Ward: E[A_i δ_j | past F_{<i}]=1_{j>i}, and with any covariant path observable of future, prefix. Need force linear response via conditional monotonicity or cancellation. Discrete metric lacks smooth convex kinetic but vertex potentials can be introduced via spatial jumps composition.
For quadratic φ exactly Y covariance n / k. Generic applies conditionally E[A_i δ_n | prefix]=1 and d_i sign A_i, δ_n≥0 but cancellation for d_i<0 vs positive. Need kinetic times cocycle. Possible use stochastic variational comparison with paths where future shifted once, or heat-kernel smoothing of seams under additive discrepancy.
Promising queue/records: independent forward stationary F^q(y) and backward G^p(y) (on disjoint time half-planes). For q>p positive drift, R(i,y)=min_{z≥y}(F_i^q(z)+G_i^p(z)) nondecreasing mean q−p, temporal flux difference h(q)-h(p). Contact record events paths built from forward q and backward p, transversal kink in full line. Can exploit independence/FKG for two such processes R_{p,q},R_{q,r} and determinant identity. 
Take A(y)=min_{z≥y} (F^q+G^p)(z), B(y)=−min_{z≤y} (F^q+G^r)(z), q−p=r−q=δ. Both mean gradient ≈δ(−t,p1). Determinant ~δ²(t_+−t_−). Simultaneous y increase forces F^q+G^q minimum on both sides? G^p slope greater than G^q so S increasing right easier, G^r smaller left easier. Additional factor via G^p−G^r local change needed to evolve minimum. Goal E collision weighted by G^p−G^r ≤Cδ³ via independence of F and G d
… [18054 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:06:45</summary>

````text
<current_time_reminder>It is 2026-12-13 05:06:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:06:56*

````text
exec
await eval(load("ep"))("cat checks/collision2.md|head -85")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:33 Goal remove residual lattice shape hypotheses N^{1/3}. Given power exponent from power.tex. Collision criterion: Var≥c w forced by pinned averaging. Need upper Var≤ C n /√w at effective width w via sum conditional square probabilities that two geodesics with common past and independent futures visit same edge (or unit box) at branching. Aim near spatial profile: independent F (past), G,H future costs. Double optimization of F+G, F+H at common y. Single expected density 1/w. Need joint density w^{-3/2}. Compare to persistence of planar walks. 
Idea move one future vertically +1 independent fields, sharing past. Expected min of T(ω0,ω1) and T(ω0,ω2)+c at shared past, independent futures. Relative shear of future translations changes marginals only via target. Movement separating the future inputs at branching possible by label backward exploration common past; gain from common y, cost elsewhere? Want integrate in lag for squared difference cost increase controlled by derivative w-scale O(1), too large need 1/√w extra. 

Poset at common y: conditional p(F)=P(G(z)-G(y) ≥ −F(z)+F(y) all z). For difference version F,G,H iid, star event F≼G,F≼H. If law Gaussian, vector corr 1/2 hypercontractive gives power 4/3 (<3/2); orthant independent gives log_2 3 exponent. For Brownian cone p^1.5. Need sharpen via one-dimensional translation stationarity or cyclic shifts. 

Influence generator: for transverse stationary Busemann profile F(x), test M(x_i,c_i)=E min_i(F(x_i)+c_i) and move all left starts down by one via Dijkstra. Change ≍−E equal-tie (second c derivative) if common terminal. In Brownian case equality with fixed coefficient κ exactly heat semigroup. Need show local contact commission asymptotically same for remote electrodes via ergodicity or regeneration, yield scaling limit Brownian spatial increments + convergence rate. Then need cone exponents joint minima via synchronous step generator / stationarity.

Directed recursion last row. F_n(p,i)=min_y T_n(i,y)-p(y-i). D_n=p+F_n(p,0)−F_n(p,1) nondecreasing E=p. f_{n+1}=f_n+E G(D_n) with G(a)=E min(W0,W1−a). derivative velocity via E G'(D_n) dD_n concentration (total mass dp). Need Lipschitz or higher Hölder in p. 

At differentiability of g'−1 with very large but finite L, parabolic scaling Q=n^1/3 L^1/3, W=n^2/3 L^2/3. Slab collision at scale m via our overlap argument ∼(n/m)^−1/3 in z=Y/W_m. If microscopic passage influence collision C/W^{1/2}, then variance ≤n/√W=W/L impossible. Need prove uniform collision upper down to microscopic ratios. 

Book representation F common page, G,H independent pages. Joint optimizer Y of F+G and F+H means three-profile contact. If could require additional pair G,H min at Y, Finner / Loomis-Whitney gives p^{3/2}. But G,H may both high versus sharp minimum F. Need random transformation by switching pages, P_min geometry or FKG. 

Alternative via flux susceptibility: want t(q)= (g')^{-1}(q) Lipschitz, equiv
… [17542 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:06:56</summary>

````text
<current_time_reminder>It is 2026-12-13 05:06:56 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:07:15</summary>

**Modeling discrepancy flow**

</details>

*Tool call — 2026-12-13 05:07:15*

````text
exec
await eval(load("ep"))("cat crowding.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 10966)
Total output lines: 450

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.09in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[hypertexnames=false,colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Disjoint paths, midpoints and coalescence}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Disjoint paths, midpoints and coalescence}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{cor}[prop]{Corollary}
\numberwithin{equation}{section}


\newcommand{\one}{\mathbf 1}
\title{Disjoint paths, midpoints and coalescence\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent We use the proposed passage-time estimates in the companion papers to study several paths at once. If many vertex-disjoint paths start in a window of the natural transverse width, the probability of a small total cost decays exponentially in the square of their number. The key is to count their ordered heights at successive cuts. We then cover all cheap paths by nonnegative vertex weights of small total mass, using a flow argument. Two such covers control the collection of central segments of geodesics. We obtain a midpoint upper bound at the reciprocal transverse scale and two-sided estimates for coalescence in strips. The argument allows atoms in the weight law with a specified choice of paths.

\section{Setting and results}

On the unoriented edges of the square lattice take independent nonnegative weights of common law~$\nu$ with~$\tau_*=\inf\operatorname{supp}\nu$. Assume
\begin{equation}\label{U}\tag{U}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\tau_*=0,\\
  \nu(\{\tau_*\})<\vec p_c &\text{if }\tau_*>0.
 \end{cases}
\end{equation}
The thresholds are for ordinary and oriented bond percolation. Write~$T$ for unrestricted passage time and~$\mu$ for the time constant. Set~$g(t)=\mu(1,t)$, fix~$|t|\le1$, and use
\[
 p=g'(t),\qquad \ell(z)=z_1 g(t)+p(z_2-tz_1),\qquad P(z)=z_2-tz_1 .
\]
For a path~$\pi$ from~$x$ to~$y$ define its reduced cost by
\[
 A(\pi)=\sum_{e\in\pi}\tau_e-\ell(y-x)
\]
with multiplicities in the sum. This cost is additive under concatenation. For~$s\ge1$ put
\begin{equation}\label{scales}
 d_t(u)=\tfrac12(g(t+u)+g(t-u)-2
… [37151 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:07:15</summary>

````text
<current_time_reminder>It is 2026-12-13 05:07:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:07:52*

````text
exec
await eval(load("epfile"))("checks/stamps.md",String.raw`2026-12-13 05:01:34 crowding-v1 load('otscrd') submitted all four, still pending. User 05:01:52 explicitly requests commits on main, supersedes earlier uncommitted note. 05:06:00 push to github https://github.com/scottnarmstrong/FPP-fluctuations/tree/main/research verified ea087104025d715cca4e70b5d60417acb2c18717, all 41 pairs. Future changes use path-limited add/commit research only after registrysync. Formalization uses paper/growth and paper/lattice pins unchanged, remote main in flux with active independent status commits every 2 min; fetch / ff-only, if race fetch and rebase our unpublished research-only commit onto origin/main and push, never force. All campaign code read-only. Source /home/scott/data/fpp-lean/env.sh per AGENTS (enabled in ff helper).`)
await eval(load("epfile"))("checks/crowding-check.md",String.raw`05:07 initial review and 05:01 build of crowding v1. U uses regularity, intrinsic, profiles estimates, no Brownian hypothesis. Issues examined:
* δ cell positive free tilted minimum uses regularity 4.2 soft-start with both endpoints free, compares to strip by simultaneous d−T o(Q) over compact and tilted line lower coercivity even in free plane with arbitrary backtracking. The exponential transform with η|P|/W perturbation uses negative exponential moment and second positive. Smaller δ improves; comparison of lengths l,l+1 with common units repeats estimate with bounded changes.
* Ordered array cut heights: simple vertex-disjoint crossing prefixes from initial face before each first hit, order preserved in planar strip even with backtracking. Product of exponentials BK uses costs with deterministic displacement correction; integration rectangular indicators outside supremum as upper bound valid. Decreasing real weights via strict threshold, finite box monotone dyadic rounding, independent edges. l≈s/k large, W_s/W_l≤s/l. Partitions positive and negative weighted by t=1/sqrt(H), exponent scales sqrt(km), times m+1 ≤(c gamma^.5)km. Choose B large first, gamma then k0 and ε. 
* LP covering: arbitrary paths even cycles, nonnegative original costs, additive subtraction cancels cycles. Unit-capacity split vertices, recovery flows only simple, integrality at fixed throughput. Countable finite subgraphs exhaustion (for any random family using one finite region, take uniform bounds), no unmeasurable optimization. Cost thresholds c k² Q_s/k≥c k^1.5 Q_s, so k=O((1+H)^2) suffices.
* Middle ordered signatures: early and late chosen pieces (last left before first right, last left before first following right), face edge omission respected. Even if backtracking they sandwich all central visits. Cost tests upper via intrinsic caps, lower via fixed outer anchors and regularity 3.1 free line. Integrate with Hölder at random H. Representative pairs have disjoint Cartesian products of vertices by common subpath uniqueness. Translation for prescribed point uses both directions so all visits counted without counting vertical steps at a single column. Lower only max height.
* Coalescence: lexicographic weights give unique prefixes to fixed endpoint even when tilt ties. Prefix in strip [0,s] uses no omitted vertical edge. Disjoint up to first hits if they differ. Monge order and first-hit monotonicity via common continuation (same secondary choices). Central lists along shifted endpoint pairs constant on intervals sharing same pair of early and late vertices modulo exponentially rare macroscopic return, by exchanged crossed endpoints and planar sector tree. Stationarity counting changes and chaining to large shifts gives upper/lower. Tight limits use open event estimates at fixed finite displacement, direction a.s. means fixed hit events continuity sets. Local limit path minimality stated primary only deliberately (atoms).
* Draft builds clean. Claims still subject to paper and dependency review.` ,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:07:52</summary>

````text
<current_time_reminder>It is 2026-12-13 05:07:52 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 05:07:57 UTC

I checked that the archived copies match the formalization team’s pinned files byte for byte. The new [Crowding draft](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T050134Z/crowding.pdf) also gives a way to test the shape question geometrically. Its proposed midpoint and coalescence bounds both use the same transverse width, so I’m looking for an independent way to determine that width.

*Tool call — 2026-12-13 05:08:02*

````text
exec
await eval(load("websearch"))("futurecurv",["2026 lattice first passage percolation curvature limit shape uniformly positive curvature 1/3 Armstrong Bou Rabee Busemann process shape regularity","site:arxiv.org first passage percolation directed landscape limit Busemann stationarity Brownian December 2026 planar FPP shape curvature","First-passage percolation KPZ shape curvature irregular exceptions 2026 monotone Busemann geodesic"]);text(load('futurecurv').slice(0,5400))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Probability and statistical mechanics — OpenAI Math index (https://kisonecat.github.io/openai-math/probability-and-statistical-mechanics.html)
212 · Geodesics in planar first-passage percolation · Uruk (https://uruk.page/results/212/)
First Passage Percolation (https://avilevy.org/fpp.pdf#page=17)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=73)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=104)
Publications · Ahmed Bou-Rabee (https://nitromannitol.github.io/publications.html)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=98)
GitHub - nitromannitol/FPP-Geodesics: First-passage percolation on Z^2: geodesics and limit-shape regularity, with Lean formalization · GitHub (https://github.com/nitromannitol/FPP-Geodesics)
Permutation invariance in last-passage percolation and the distribution of the Busemann process (https://link.springer.com/article/10.1007/s00440-026-01516-7)
# GEODESICS, BIGEODESICS, AND COALESCENCE IN FIRST PASSAGE PERCOLATION IN GENERAL DIMENSION (https://projecteuclid.org/journals/electronic-journal-of-probability/volume-28/issue-none/Geodesics-bigeode
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=30)
Fluctuation bounds for rotationally invariant first-passage percolation (https://arxiv.org/abs/2610.42124)
Coalescence of Geodesics and the BKS Midpoint Problem in Planar First-Passage Percolation (https://link.springer.com/article/10.1007/s00039-024-00672-z)
Geometry of geodesics through Busemann measures in directed last-passage percolation (https://pith.science/paper/1908.09040)
[2612.02354] Geodesics and the limit shape in planar first-passage percolation | aiXiv (https://aixiv.online/abs/2612.02354)
Scaling Limit of Multi-Type Invariant Measures via the Directed Landscape (https://academic.oup.com/imrn/article/2024/17/12382/7727191)
50 years of first passage percolation (https://pith.science/paper/1511.03262)
Geodesic trees and exceptional directions in FPP on hyperbolic groups (https://www.sciencedirect.com/science/article/pii/S0001870826002525)
Anomalous Geodesics in the Inhomogeneous Corner Growth Model (https://link.springer.com/article/10.1007/s00220-025-05470-8)
Negative association of Busemann functions in exponential last-passage percolation (https://arxiv.org/abs/2608.07236)
Busemann functions, geodesics, and the competition interface for directed last-passage percolation (https://arxiv.org/abs/1804.05715)
The Busemann Process and Steep Highways in Directed First Passage Percolation (https://arxiv.org/abs/2510.19159)
First passage percolation (https://en.wikipedia.org/wiki/First_passage_percolation)
In Planar First-Passage Percolation, Non-Crossing Geodesics Tend to Coalesce by Daniel Ahlberg - YouTube (https://www.youtube.com/watch?v=juzee_URixg)
Probability a
… [5387 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:08:04</summary>

````text
<current_time_reminder>It is 2026-12-13 05:08:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:08:17*

````text
exec
await eval(load("ep"))("cat checks/shape.md|tail -65")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


Finite strips [0,N] adjacent ordered starts 0,1,2, terminal tilt p<q<r. Define F^p(i)=min_j d(i,j)−p j, spatial slopes D^p_i=F^p(i)−F^p(i+1), increasing in p by Monge, E D^p_i=p. A_i=D^q_i−D^p_i, B_i=D^r_i−D^q_i ≥0 mean Δ. E A_0 B_1 = ∫P(first wins at p, second at q, third at r for starts 0,1,2 with lags α,β on adjacent pairs) dαdβ. Thus three disjoint geodesic arms to terminal, two competition interfaces survive. Determinant estimate may be equivalent to E A_0 B_1 ≤C Δ³. Need three-arm repulsion. One approach condition middle geodesic form wall, disjoint events in independent sectors, all three arms force pair tests AB,BC,AC. Dynamic directed FPP d_i(t) spatial profiles update by local truncation, discrepancy masses a,b evolve as prioritized conservation shifts. Flux difference equals same-cell crossings, need O(Δ³) local co-occurrence.

Correlations C_AB(r)=E A_0 B_r. Block length R~Δ^{-2} gives ∑_{r≤R} C(r)≤C by variance and mean, average O(Δ²). Conservation of two discrepancy fields means skew product E A(0) J^B(r)−J^A(0) B(r) = Δ²(v_B−v_A) for all r. Summing C gives only O(1) velocity. Need extra Δ via local repulsion/variation. H(i,j,k)= E(∑A_i..j)(∑B_j..k) weighted triple competition area. Compare via changing gaps using spatial shift coupling acting on middle labels or outer labels. Goal H(0,1,2) ≤ C Δ³: natural growth H(0,R,2R) ~ R²Δ² by R=Δ^-2, so amplification H(R)≳R^{5/2} (not R³!) needed for flux alias. 

NEW COLLISION ROUTE to bypass curvature. Need universal upper Var≤ C n /√w at effective width w by conditional collisions across cuts + spatial increment variance or tube saturation Var≤Cw. At n^{1/3} ≪Q, choose width r≪Q² large, show conditional overlap ≤C/√r per time. Past profile F(y) + independent future copies G(y),H(y) ⇒ minima Y1,Y2. Given F, two copies. For stationary BROWN spatial increments F,G,H, simultaneous minimizers within unit have probability w × w^{-3/4} × w^{-3/4} via planar correlated Brownian survival cone angle 2π/3 on both sides. Need universal 3-profile combinatorics, contact shift, determinant or stationarity. Equivalent desired E entropy dissipation rate ≤ C/√r for two independent homogeneous stationary tilt inputs evolved in same rows? 

Operator interpretation: for independent iid stationary profiles F,G,H define kernel A_i(f,g)=1_{f(y)+g(y) minimum at i} symmetric (choose deterministic/random translation invariant rule). P(Y_FG=Y_FH=i)=⟨1,A_i² 1⟩. E A_i≈1/r. If PSD, bound by ||A||HS E A_i = r^-3/2 as desired, but Heaviside threshold indefinite. Star-like graph distinct from positive triangle; need prevent spectral cancellations by exploiting stationary law and FPP structure. May instead use signed covariance with positive combination via Dijkstra shift coupling or Brownian shock. 

Star collision analogue: at split i consider independent stationary profiles F past and G,H future. Simultaneous minima yield near-arrival competition contact directly at initia
… [17971 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:08:18</summary>

````text
<current_time_reminder>It is 2026-12-13 05:08:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:08:31*

````text
exec
text((await tools.web__run({search_query:[{q:'"invariance principle" stationary Busemann process stochastic Burgers random forced one-dimensional stationary solution nonintegrable last passage central limit theorem forcing gradient'}],response_length:"short"})).slice(0,3500))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Front Speed in the Burgers Equation (https://citeseerx.ist.psu.edu/document?doi=80de9f58208cb08236b552e4c993bd138f1bdc45&repid=rep1&type=pdf#page=4)
citeturn119search12 [wordlim: 200] Published: last year; Here IR−denotes the indicator function of the negative real line and a(x, ω) is a stochastic ... Stationarity: the ﬁnite-dimensional distributions of the process a(x, ω) are invariant ... Positivity: a(x, ω) > 0 with probability one. ... Invariance principle: Let ... We stress that the ﬁniteness of the last ... This will be used in the proof of the main theorem, to justify ... Remark 2.1 A large class of processes for which (2.3) holds is the class of stationary
--------------------------------------------------------------------------------
## 5 A note on the functional CLT in the stationary case (https://link.springer.com/content/pdf/10.1007/s12346-023-00862-4.pdf#page=30)
citeturn119search13 [wordlim: 200] Published: 3.2 years ago; Crawled: 2 weeks ago; Although investigating the functional central limit theorem (FCLT), also known as *Donsker’s invariance principle*, is not the primary focus of this paper, it is worth to note that, under the employed assumptions, [3, Theorem 2.1] implies the validity of such a theorem in the case where \(\Psi\) is stationary.

To present a relevant result, upon assuming \(\mu_*\) to be the unique invariant probability measure of \(\{P(t)\}_{t\in\mathbb R_+}\), and given \(g\in\operatorname{Lip}_b(E)\), consider the sequence \(\{\Gamma_g^{(n)}\}_{n\in\mathbb N}\) of stochastic processes defined by ... Furthermore, assume that \(\Psi\) is progressively measurable and stationary, i.e., its initial distribution is the (unique) invariant one \(\mu_*\). ... More specifically, we will be concerned with a process involving a deterministic motion governed by a finite number of semiflows, which is punctuated by random jumps,
--------------------------------------------------------------------------------
INVARIANCE PRINCIPLE FOR NON-HOMOGENEOUS RANDOM WALKS　　　　　　　　　　　　　　　　　3 (https://projecteuclid.org/journals/electronic-journal-of-probability/volume-24/issue-none/Invariance-principle-for-non-homogeneous-random-walks/10.1214/19-EJP302.pdf#page=3)
citeturn119search14 [wordlim: 200] Published: 8.9 years ago; Crawled: 2 weeks ago; INVARIANCE PRINCIPLE FOR NON-HOMOGENEOUS RANDOM WALKS　　　　　　　　　　　　　　　　　3 ... By Theorem 1.1, the law of \(\mathcal{Y}\) equals \(\mathbb{P}_{c\mathbf{x}_0}\), making \(\mathcal{X}\) a globally defined self-similar Markov process on \(\mathbb{R}^d\), which may hit \(0\) infinitely many times. ... where \(\Delta_g\) is the Laplace-Beltrami operator and \(V_0\) is a tangential vector field on \(S^{d-1}\), explicit in \(\sigma^2\) and its derivatives of order one. ... We can now define a stationary solution \(\psi\) of (1.3), indexed by \(\mathbb{R}\), with law \(\mathbb{P}_{\psi}\) (see Prop.
--------------------------------------------------
… [548 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:08:33</summary>

````text
<current_time_reminder>It is 2026-12-13 05:08:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:08:42*

````text
exec
text(load("otsarchive"));text(await tools.clock__curr_time())

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(label,selection)=>{let r=await eval(load("stampEP"))(label,selection);while(r.session_id){r=await tools.write_stdin({session_id:r.session_id,chars:'',yield_time_ms:15000,max_output_tokens:300});text(r)}if(r.exit_code===0)await eval(load("ep"))("d=$(ls -dt timestamps/*-"+label+" | head -1); checks/ots-env/bin/python checks/verify_receipts.py \"$d\"");}
{"current_time":"2026-12-13 05:08:42 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:08:42</summary>

````text
<current_time_reminder>It is 2026-12-13 05:08:42 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:08:57</summary>

**Testing branch-current invariance**

</details>

*Tool call — 2026-12-13 05:08:58*

````text
exec
await eval(load("ep"))("grep -nE 'label\\{|lag|outward' power.tex |tail -65")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

136: \label{Bcomp}
144: \label{basic}
147:\begin{equation}\label{gap}
152:In the strip~$\Sigma_n=[0,n]\times\R$ omit the vertical edges on both faces and denote the resulting distance by~$d$. Take two sources~$s_i=(0,i),s_j=(0,j)$ with~$i<j$, and terminal vertices~$z_y=(n,y)$, $y\in\Z$. For fixed starting costs~$b_i,b_j$ and lag~$c$ put
157:Write~$A,B_0$ also for the strict types of vertices where the corresponding offer is smaller. For almost every lag, almost surely every vertex and the terminal winner have strict types. A minimizing prefix to a vertex from its strict source consists entirely of vertices of that type. For a terminal cost~$f$ with~$\Lip f\le\mv-\kappa$, for some fixed~$\kappa>0$, set
171:\begin{equation}\tag{$\cts_a$}\label{CA}
177:\begin{lemma}\label{firstC}
192: \label{iterC}
206:\begin{equation}\label{stat}
209:Also take the coarse tests of~\cite[Section~5]{cor} centered at~$x$ on dyadic scales~$r$. These give a uniform~$Cr$ upper bound on distances in the strip ball and a lower bound by the norm minus~$\epsilon_*r$, for fixed sufficiently small~$\epsilon_*>0$. For any local event~$\mathcal E_x$ determined within~$C_*r$ of~$x$, independent of the lag in its definition and of probability at most~$\epsilon$, the erasure estimate of~\cite[Section~6]{cor} gives
215: \label{erase}
220:\section{Direction control at a contact}\label{geometry}
229:\begin{equation}\label{failprob}
239:\begin{equation}\label{bad}
244:\begin{equation}\label{bigH}
252:\begin{equation}\label{dual}
265:\begin{equation}\label{strip}
274:\begin{equation}\label{regime}
278:\begin{equation}\label{F}
283:\begin{equation}\label{lambda}
291:\begin{equation}\label{firstm}
297:\begin{lemma}\label{orient}
330:\section{A gain on separating pinned routes}\label{out}
333:\begin{equation}\label{diff}
340:\begin{equation}\label{smallvar}
344:\begin{prop}\label{gain}
346:\begin{equation}\label{lagmass}
350:\begin{equation}\label{gainineq}
369:\begin{lemma}\label{loss}
371:\begin{equation}\label{Loss}
422:\begin{equation}\label{switch}
427:Choose a large fixed~$S$. Up to a contribution to integrated probability tending to zero as~$S\to\infty$ we can assume~$z$ is regular from~$\sqrt S$. This follows from~\eqref{switch}, \eqref{bad} and~\eqref{bigH} with~$l=\sqrt S$, using a sum over all incident weights for the last bound. The estimate counts every possible location of the switch. We can impose~$\mathcal G_n$ as well, at a cost tending to zero since the lag interval has length one in each field. Take~$m$ much larger than~$S$ in the second choice, fixed thereafter. In the first choice~$m$ eventually exceeds any fixed multiple of~$S$. Lemma~\ref{orient} applies centered at~$z'$ on~$P_*$ and at~$z$ on~$Q_0$, with the following harmless convention for the neighbor. Impose regularity of all neighbors from~$\sqrt S$ at the same time, using their certificates in the local failure events centered at~$z$ in~\eqref{bad}. For erasure at
… [3053 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:08:58</summary>

````text
<current_time_reminder>It is 2026-12-13 05:08:58 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:09:15</summary>

**Checking coalescence bounds**

</details>

*Tool call — 2026-12-13 05:09:15*

````text
exec
await eval(load("ep"))("grep -nE 'contact|boundJ|erase|lemma\\}' corridors.tex |tail -65")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

35:\newtheorem{lemma}[prop]{Lemma}
82:\noindent This draft proposes a contact bound for the competition of two ordered populations in a strip. The only geometric assumption on the initial and terminal costs is a strict Lipschitz bound in the vertical direction, together with the ordering of the populations at the start. In particular we use no smoothness or curvature hypothesis on the time constant. We restrict here to useful weight laws. The central result can replace the contact estimates of~\cite{lat,pen} for these laws.
108:For two single starts use the respective singleton indices. These minima exist almost surely by the classical estimates below. A vertex has strict type~$i$ if family~$i$ is strictly earlier there. For~$h\ge1$ a contact at~$p$ means
109:\begin{equation}\label{contact}
129:In~\cite{lat}, curvature confines a minimizing path in a thin tube ahead of a contact. Decreasing a few weights there for one type locates the last possible contact. For the present theorem, the chosen path can head in any direction. We resample a square farther along the path and ask for a fast crossing in its interior. If the original contact has allowance~$h$, a saving substantially larger than~$h$ suffices. We show that for suitable crossing lengths the price can be as small as~$\exp(-b h)$ with arbitrarily small~$b>0$. A contact much later in the new field would need \emph{two} such crossings, with disjoint edge sets. A lower large-deviation rate estimate lets us absorb an~$O(h)$ error in matching the two thresholds.
131:One difficulty is that at such lengths an ordinary local shape estimate of accuracy~$h$ may have a failure exponent much smaller than~$b h$. We search for a suitable square along a much longer piece of the path. If none exists, the path crosses a long connected sequence of exceptional boxes. We erase the exceptional region and enlarge the allowance. The price parameter~$b$ decreases as the allowance increases. The quantitative dependence on~$b$ in the fast crossing construction is needed for this last step.
181:\begin{lemma}\label{covers}
188:\end{lemma}
240:\begin{lemma}\label{finitelower}
246:\end{lemma}
334:\begin{lemma}\label{find}
340:\end{lemma}
346:\section{Planarity and replacement of exceptional regions}\label{erase}
348:Write~$u_i$ for the minimum of family~$i$ alone with the lag omitted. Since~$D,V$ are 1-Lipschitz in~$d$, a contact implies
358:\begin{lemma}\label{top}
359:In a common field and at the same lag, two contacts satisfy
363:\end{lemma}
366:We recall the argument of~\cite[Section~3]{lat} with ordered offers. At each contact take minimizing prefixes to the two strict witnesses and a minimizing terminal tail from the contact. Every vertex of a prefix has the corresponding strict type, since substitution of an opposite-type prefix of no higher cost would contradict strictness. Used starts of the first type lie below those of the second by~\eqref{lip}, or by the singlet
… [3089 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:09:15</summary>

````text
<current_time_reminder>It is 2026-12-13 05:09:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:09:28*

````text
exec
await eval(load("ep"))("cat checks/support-ideas.md |tail -15")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 01:41 For useful law with exp moment (U) universal contact now done (corridors). New external source same author's FPP-Geodesics verified GITHUB remote Git and web, extracted checks/references/geodesics.txt/paper. Theorems C,D apply every law with exp moment and mass at minimum <1/2 (including every continuous). Therefore (G2) lower quadratic+differentiable applies in DENSE set of directions via maximizing small parabola from below on interval or full measure of NORMAL angles via a.e. derivative of inverse derivative g' on dual intervals.
For non-differentiable corners: can remove differentiability in support.tex if p_{±} both satisfy |p|<μ_v and expose at t0. When Q/w has positive subsequential limit choose asymmetric penalties φ_1(v)=w/Q[(μ_v−δ)√(v²+λ²)−p v], φ_2(v)=w/Q[(μ_v−δ)√(v²+λ²)+p v]; κ=δ, both φ≥(1−δ w/Q)|v| since p±Q/w secant. Apply same derivative balance, pressure via vertical trim at endpoints. Final upper by direct vertical free connection cost μ_v w|X|+o(Q) uniform all bounded X,Y (ordinary concentration). δ↓0, λ↓0. If Q/w→0, p may approach p_± slope touching another facet or boundary ±μ_v. Interior away enough for localization via extension for all off-axis |Y−X| up to cn; if far |j−i−tN|≥cn, deterministic gap relative p via coercivity f≥|y|−2 and Q/w vanishing yields excess ≥ (Q/w)n≥sqrt n? W large D→0, Q/w≥n^{-1/3} at central scales, at D near n^-1/18 Q≥n^1/2 / w, so n Q/w≥ n^.55 always, union possible. Thus no exposure needed for p_± if |p|<μ_v. p_±=±μ_v if g affine from t0 to infinity, can choose different coordinate axes depending p (e1,e2 or diagonal) with transverse norm gap by choosing direction outside facet. 
Current plan support.tex for (G2) first, Gamma via external G theorem C,D. Then aim all directions, eliminate curvature via quantitative strict convexity. Need honest statement scope. 

RESOLUTION all typical support directions with only \bar g(u)≥c u² symmetric, no vertical gap (W)<->(U) useful law. Use limiting strips oblique when Q/w→0, choose coordinate \rho=x,y,x±y so that λ=L(1,t)>0 uniform and limiting ζ=(g(t0)−t0p,p) strict |ζ·v|<μ(v) on transverse lattice primitive v spanning ker L. If p strictly interior choose vertical, else |p|=m and horizontal comp a<m and |t0|>0 choose horizontal, else |p|=m, a=m (diamond) choose diagonal L=x+sign(p)y, λ=1+|t|→1+|t0|, v=(−sign p,1) so ζ·v=0. Tilt not limit support p when Q/w bounded below? choose vertical (|p|≤μ_v−Q/w). Work in coords (L,j) unimodular det ±1; for case y horizontal strip take L=sign(t0)y, v=−sign(t0)e1, c=sign(t0)e2, j=−sign t0 x; diagonal v as above, c=e1 j=y. det +1 convention; normalized coords (r,y) physical =n r (1,t)+ (w y/λ) v, so original coordinates for all pair/cell estimates (r+ρ y,y) with ρ=w v_1/(n λ)→0. N/(λ n)→h, j≈γ/λ N where γ second coord of (1,t). Linear form ζ. Compact-window p test trimming, pressure via same-face vertical, endpoint caps connectors. Far shape bound F(r,y)≥c
… [232 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:09:28</summary>

````text
<current_time_reminder>It is 2026-12-13 05:09:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:09:42</summary>

**Formalizing the profile state**

</details>

*Tool call — 2026-12-13 05:09:42*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:09:42 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:09:42</summary>

````text
<current_time_reminder>It is 2026-12-13 05:09:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:09:49*

````text
exec
await eval(load("ep"))("curl -fsS https://mempool.space/api/blocks/tip/height; echo; ls checks/*ideas*")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

979920
checks/lower-ideas.md
checks/support-ideas.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:09:49</summary>

````text
<current_time_reminder>It is 2026-12-13 05:09:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:09:52*

````text
exec
for(let name of ["otsintrinsic","otsreg","otsuse","otsmic","otsprof","otsrec","otsdirn","otscrd"])await eval(load("otscheck"))(load(name))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 9.3 seconds
Output:

{"chunk_id":"98620f","wall_time_seconds":1.00051279,"session_id":9125,"original_token_count":0,"output":""}
{"chunk_id":"32cb28","wall_time_seconds":1.001315924,"session_id":87103,"original_token_count":0,"output":""}
{"chunk_id":"7d2c01","wall_time_seconds":1.000458028,"session_id":11530,"original_token_count":0,"output":""}
{"chunk_id":"cfc888","wall_time_seconds":1.001617549,"session_id":52579,"original_token_count":0,"output":""}
{"chunk_id":"ce05f3","wall_time_seconds":1.001234389,"session_id":12158,"original_token_count":0,"output":""}
{"chunk_id":"f45796","wall_time_seconds":1.001195847,"session_id":80167,"original_token_count":0,"output":""}
{"chunk_id":"71240c","wall_time_seconds":1.001238238,"session_id":97787,"original_token_count":0,"output":""}
{"chunk_id":"c23326","wall_time_seconds":1.000510375,"session_id":90455,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:10:02</summary>

````text
<current_time_reminder>It is 2026-12-13 05:10:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:10:02</summary>

````text
<command_sessions>running 90455 | exited; poll to collect 9125 11530 12158 52579 80167 87103 97787</command_sessions>
````

</details>

*Tool call — 2026-12-13 05:10:05*

````text
exec
store("pollcert",`async(ids)=>{for(let session_id of ids)text(await tools.write_stdin({session_id,chars:'',yield_time_ms:1000,max_output_tokens:255}))}`);await eval(load("pollcert"))([9125,87103,11530,52579,12158,80167,97787,90455])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"143517","wall_time_seconds":0.000008435,"exit_code":0,"original_token_count":344,"output":"Warning: truncated output (original token count: 344)\nTotal output lines: 27\n\nGot 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 9781c4f6fc9184e84fb58626faeb0a893f2d1b7068b056de41fafad9d66b3040; waiting for 6 confirmations\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp co…89 tokens truncated…dar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 979920,\n  \"https://mempool.space/api\": 979920\n }\n}\n979914 2026-12-13T03:11:24+00:00 00000000000000000000a8ca0056930bcc8a380ff3190341040504787be881f0\n"}
{"chunk_id":"20223a","wall_time_seconds":0.000006633,"exit_code":0,"original_token_count":269,"output":"Warning: truncated output (original token count: 269)\nTotal output lines: 18\n\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction e9761dfd7a9daaedb09b993f915386c6c654c3a43c94cca18d2ec16096f914ae; waiting for 6 confirmations\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 9781c4f6fc9184e84fb58626faeb0a893f2d1b7068b056de41fafad9d66b3040; wait…14 tokens truncated…e\n{\n \"checked_at_utc\": \"2026-12-13T05:09:55+00:00\",\n \"manifest_sha256\": \"ed91da4bd3f87dff8ea5510b264b4325052dfb3f3ffc3c2b1aca5b2de19621f6\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
{"chunk_id":"e7937b","wall_time_seconds":0.000006432,"exit_code":0,"original_token_count":269,"output":"Warning: truncated output (original token count: 269)\nTotal output lines: 18\n\nCalendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction e9761dfd7a9daaedb09b993f915386c6c654c3a43c94cca18d2ec16096f914ae; waiting for 6 confirmations\nCalendar https://finney.calendar.eternitywall.com: Pendi
… [7210 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:10:05</summary>

````text
<current_time_reminder>It is 2026-12-13 05:10:05 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:10:05</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 05:10:11*

````text
exec
await eval(load("otszip"))(load("otsintrinsic")); await eval(load("registrysync"))(); await eval(load("ff"))(`git diff --stat; for t in 9781c4f6fc9184e84fb58626faeb0a893f2d1b7068b056de41fafad9d66b3040 e9761dfd7a9daaedb09b993f915386c6c654c3a43c94cca18d2ec16096f914ae 62bb175b6dbf4edcc91924559e638e5dcd3c434fcaf70e87da8ceefd60abbd30; do curl -fsS https://mempool.space/api/tx/$t/status; echo; done`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:

timestamps/20261213T030608Z-intrinsic-v1.zip 416965 13

41 versions, 10 batches, 26 direct confirmations
41 PDF and TeX pairs checked. 26 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
41 PDF and TeX pairs checked. 26 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M README.md
 M SHA256SUMS
 M archive/20261213T030608Z/SHA256SUMS.ots
 M archive/20261213T030608Z/intrinsic.pdf.ots
 M archive/20261213T030608Z/intrinsic.tex.ots
 M archive/20261213T030608Z/report.json
 M archive/20261213T032255Z/report.json
 M archive/20261213T034728Z/report.json
 M archive/20261213T040629Z/report.json
 M archive/20261213T042020Z/report.json
 M archive/20261213T042706Z/report.json
 M archive/20261213T044444Z/report.json
 M archive/20261213T050134Z/report.json
 M index.json

 research/README.md                                 |   7 ++--
 research/SHA256SUMS                                |  24 ++++++-------
 research/archive/20261213T030608Z/SHA256SUMS.ots   | Bin 910 -> 1842 bytes
 .../archive/20261213T030608Z/intrinsic.pdf.ots     | Bin 910 -> 1842 bytes
 .../archive/20261213T030608Z/intrinsic.tex.ots     | Bin 875 -> 1807 bytes
 research/archive/20261213T030608Z/report.json      |  38 +++++++++++++++------
 research/archive/20261213T032255Z/report.json      |   2 +-
 research/archive/20261213T034728Z/report.json      |   2 +-
 research/archive/20261213T040629Z/report.json      |   2 +-
 research/archive/20261213T042020Z/report.json      |   2 +-
 research/archive/20261213T042706Z/report.json      |   2 +-
 research/archive/20261213T044444Z/report.json      |   2 +-
 research/archive/20261213T050134Z/report.json      |   2 +-
 research/index.json                                |  33 ++++++++++++------
 14 files changed, 73 insertions(+), 43 deletions(-)
{"confirmed":true,"block_height":979917,"block_hash":"00000000000000000000a3cd7f11a49ea5a138b9a8bb6b4ae1bac49d83b3e94b","block_time":1797134790}
{"confirmed":true,"block_height":979917,"block_hash":"00000000000000000000a3cd7f11a49ea5a138b9a8bb6b4ae1bac49d83b3e94b","block_time":1797134790}
{"confirmed":true,"block_height":979920,"block_hash":"000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32","block_time":1797138519}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:10:12</summary>

````text
<current_time_reminder>It is 2026-12-13 05:10:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:10:18*

````text
exec
store("ffpush",`async(message)=>{if(!/^[A-Za-z0-9.,() /+-]+$/.test(message))throw Error(message); await eval(load("ff"))(\`set -eu
[ "$(git branch --show-current)" = main ]
test -z "$(git status --porcelain -- . ':(exclude)research/')"
git fetch -q origin main
git diff --quiet HEAD origin/main -- research/ || { echo upstream-research-changed; exit 1; }
git merge --ff-only origin/main --quiet
git add -- research/
git diff --cached --stat | tail -7
git diff --cached --check -- research/GUIDE.md research/README.md research/verify.py research/index.json
git commit --quiet -m "\${message}" -- research/
git push origin HEAD:main
git fetch -q origin main
git merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status --short --branch\`)}`)
await eval(load("ffpush"))("Record Bitcoin block 979914 for the intrinsic scale draft")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.8 seconds
Output:

 research/archive/20261213T040629Z/report.json      |   2 +-
 research/archive/20261213T042020Z/report.json      |   2 +-
 research/archive/20261213T042706Z/report.json      |   2 +-
 research/archive/20261213T044444Z/report.json      |   2 +-
 research/archive/20261213T050134Z/report.json      |   2 +-
 research/index.json                                |  33 ++++++++++++------
 14 files changed, 73 insertions(+), 43 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   f2dc49f..3a5f939  HEAD -> main
3a5f939264f032b471e16b513a4dd8dc164bb064
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:10:21</summary>

````text
<current_time_reminder>It is 2026-12-13 05:10:21 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 05:10:31 UTC

The [Intrinsic draft’s receipt](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T030608Z/report.json) now verifies against Bitcoin block 979914. I pushed the upgraded receipt and index to `main`. I’ll keep checking the remaining batches while I work on the shape argument.

<details><summary>Reasoning summary — 2026-12-13 05:10:47</summary>

**Comparing test lag derivatives**

</details>

*Tool call — 2026-12-13 05:10:48*

````text
exec
await eval(load("ep"))("cat checks/martingale.md | wc -l; cat checks/growth-check.md | head -8")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

103
# Two sources and the fluctuation scale

## Scope and limitations

Only the assistant reviews these mathematical notes, per user instruction. This is a private proof check in the course of a research task. It cannot provide independent verification or satisfy the independent review gates of a full manuscript audit. The original repository at 95ee324efc21343ba0149ef092418dffaf728ace stays unchanged. All new drafts and checks are local to FPP-exponents/endpoint. No external sharing or expensive builds.

## Inputs and criteria


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:10:48</summary>

````text
<current_time_reminder>It is 2026-12-13 05:10:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:11:00*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:11:00 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:11:00</summary>

````text
<current_time_reminder>It is 2026-12-13 05:11:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:11:10*

````text
exec
await eval(load("ep"))("cat checks/lower-ideas.md |tail -12")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Fine alignment at p (switch point within O(1)): l=ks, H=kR_s, w=k w_s. i=floor log2 l. Fine annular tests up to D ≫ max l^100, coarse regular all r≥D giving direction |v−e1|≤C D^{−.02} at r∈[D/2,2D] on P_*,Q both sides. Let M=sup for r=|x−z| in [l,D] of angle / (D^−.02 + 2^{2ε(m−i)} a_m), a_m=w(r_m)/r_m, v oriented along route order, z switch on Q or w on P_* (≤O(1) from p). For r<D take later same-side point y at 2r. Triangle near min gives |v(x)−v(y)|≤C B 2^{ε(m−i)} a_m [1+M(D^−.02/a_m+2^{2ε(m−i)})]^{τ/2}. Sum along doublings with a decay ≥.15, gives M≤C+C B (1+M)^{τ/2}. Thus position transverse O_B(w(l)) in [l,C l], incl nearby x with x1−p1 between −5l and −l up to sign, far returns excluded by same cone. Need D large fixed polynomial maximum to absorb seed. Choose k≫B such that O_B(w(l))≪w. 

Fresh patch [-3l,-2l]×[b w/2,1.5 b w] in horizontal coords about p, b small constant. Strict B above A near-route by ray up misses Q there, D well before switch via old Q prefix and short connector. All old labels of unit squares near patch B. Translation down by R≫D ensures whole ball B(p,Cl) translated destinations have old label A (no overhang via P_* cone) hence translated image there is hybrid. Hybrid connectors from vertices on P_* at x=−4l,−l to patch face centers shifted outward by γH. Fine cost errors C B² R(l)(1+w/w(l))^τ ≤ o_k(H), kinetic excess b²H. Avoid patch+10 automatically: to hit it from either starting vertex costs ≥l−o_k(H)−10 by same chord controls, exceeding target l−γH+C b²H+o_k(H). m,M keeps connectors inside B(p,Cl), straight cost MγH added. Thus can overwrite all inner patch squares after testing, without changing connector costs. k consecutive s cheap crossings produce saving gH, independent with probability p_*^k fixed. Conditional selection among O(log L) scales, overwriting patch B only independent fillings at fixed i given old selected p, comparison loses O(log L) factor, gain H/log L beats total integrated near-copy O(1). 


BREAKTHROUGH remove O(|v|^{2+δ}) remainder completely for matching at any strict positive second derivative (Peano o(u²)), W + gap. Cone/local contact via aperture (G) gamma1 and vBK, sharpen angular propagation if needed since e(r)≤(1+ε)e(2r)+C r^−.075, (1+ε)<2^η. Uniform q(s,t,ζ) ψ1 point + flat deficit via upper support/aperture and BK earlier at central, plus simple extension q≤C s^1/3+ε sD² near t0 needed for Q_K growth. Instead define q point-only! use short-length record Q_K(s)=sup_{t: q(s,t)≥s D²/K²} q(s,t) over fixed slope neighborhood. Then q(s,t')≤max(Q_K(s),sD'²/K²). If n record Q=Q_K(n) wrt s^ρ, D≤K √(Q/n), for slopes t' within M θ of t=record slope (θ=√(Q/n)), sD'²/K²≤(s/n)Q(1+M/K)^2. Thus recordbound uniformly for each M as K→∞ and C=4. Need q flat or point-only. Upper point q≤C s^1/3(1+s^1/3 D)^.6 ⇒ Q_K≤C K^{6/7}s^{1/3}. If for each fixed K no c_K lower at all large records, take K→∞ diagonal with n huge such that o(D²) error K² is o(1), Q
… [2794 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:11:10</summary>

````text
<current_time_reminder>It is 2026-12-13 05:11:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:11:18*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:11:18 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:11:18</summary>

````text
<current_time_reminder>It is 2026-12-13 05:11:18 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:11:33</summary>

**Formulating the transfer potential**

</details>

*Tool call — 2026-12-13 05:11:34*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:11:34 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:11:34</summary>

````text
<current_time_reminder>It is 2026-12-13 05:11:34 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:11:49</summary>

**Developing stationary-profile comparison**

</details>

*Tool call — 2026-12-13 05:11:49*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:11:49 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:11:49</summary>

````text
<current_time_reminder>It is 2026-12-13 05:11:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:11:57*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:11:57 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:11:57</summary>

````text
<current_time_reminder>It is 2026-12-13 05:11:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:12:11*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:12:11 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:12:11</summary>

````text
<current_time_reminder>It is 2026-12-13 05:12:11 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:12:29</summary>

**Formulating locality lemma**

</details>

*Tool call — 2026-12-13 05:12:50*

````text
exec
await eval(load("epfile"))("checks/merging.md",String.raw`2026-12-13 05:12. User main question useful laws is always exponent 1/3? Need show local curvature bounded via Profiles fixed tilt test. Route: prove asymptotic BM for invariant F of independent slab kernels. Need ∂gap 1/2 E(min(F+A)−min(F+B))² constant for all ordered profiles A,B, plus centered slopes. Goal marked merger proof via IIC. Precedents checks/benz.md, checks/martingale.md. New crowding makes finite paths observable. 
Define directed composed strip approximation K_i independently on time layers length s0=n^α with small α<1. Errors for one join polylog, per k≤n/s0 sum, bad if h=W_s0 smoothing costs multiply Q/h, so can only s0>n^.88 for direct approximation, sufficient power contraction since many scales. Such t near macro n. Tilt stationary long strip N≫n. Use exact shift by h≈W_s0, no derivative singularity. For A,B at starts, expand independent slabs. At intermediate time i, A_i,B_i profiles. Define for each lag c P_i^h = min_y min(A_i(y),B_i(y)+c)+F_i(y−h 1_{A_i<B_i+c}) where F_i random future optimal cost over remaining independent slabs. Monge ensures split ordered. R_h=(1/h)∫E(P_∞^h−P_0^h)dc desired if ultimate translation small. Telescope layer by layer. Each Δ_i=(1/h)∫E(P_{i+1}^h−P_i^h) dc is localized to s0 layer contacts at lag c. Need express as sum over candidate vertex cells with uniform integrability at contact. Bound using local independent translations of disjoint inputs; if optimizing or nearly optimizing crossings of opposed types lie far apart, expected difference cancels. Need local expansion with dependence only excursion near contact in middle slab, and coarse exterior through A_i,B_i,F_{i+1}, cell thresholds. 
Then compare expected total to common constant times actual merger count (~1), by annular renewal of 3-arm field around a candidate. Goal decouple normalized conditional laws of mark and merger inside radius R≫s0 from exterior using random disjoint cheap tunnels at good scales forcing all near-contact routes through three common portals (two incoming, one outgoing). Need extend estimates conditional on good-scale typical at random contact without geometry deterioration (erasure + crowding).`
,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:12:50</summary>

````text
<current_time_reminder>It is 2026-12-13 05:12:50 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 05:12:58 UTC

I’m testing whether the cost change from separating two starting points can be determined near the place where their optimal paths join. If that local cost becomes independent of the distant starting conditions, it would give a route to the Brownian profile estimate in [Profiles](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T042020Z/profiles.pdf). That independence is still an open step.

<details><summary>Reasoning summary — 2026-12-13 05:13:14</summary>

**Defining exact path splits**

</details>

*Tool call — 2026-12-13 05:13:14*

````text
exec
await eval(load("ep"))("cat checks/merging.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 05:12. User main question useful laws is always exponent 1/3? Need show local curvature bounded via Profiles fixed tilt test. Route: prove asymptotic BM for invariant F of independent slab kernels. Need ∂gap 1/2 E(min(F+A)−min(F+B))² constant for all ordered profiles A,B, plus centered slopes. Goal marked merger proof via IIC. Precedents checks/benz.md, checks/martingale.md. New crowding makes finite paths observable. 
Define directed composed strip approximation K_i independently on time layers length s0=n^α with small α<1. Errors for one join polylog, per k≤n/s0 sum, bad if h=W_s0 smoothing costs multiply Q/h, so can only s0>n^.88 for direct approximation, sufficient power contraction since many scales. Such t near macro n. Tilt stationary long strip N≫n. Use exact shift by h≈W_s0, no derivative singularity. For A,B at starts, expand independent slabs. At intermediate time i, A_i,B_i profiles. Define for each lag c P_i^h = min_y min(A_i(y),B_i(y)+c)+F_i(y−h 1_{A_i<B_i+c}) where F_i random future optimal cost over remaining independent slabs. Monge ensures split ordered. R_h=(1/h)∫E(P_∞^h−P_0^h)dc desired if ultimate translation small. Telescope layer by layer. Each Δ_i=(1/h)∫E(P_{i+1}^h−P_i^h) dc is localized to s0 layer contacts at lag c. Need express as sum over candidate vertex cells with uniform integrability at contact. Bound using local independent translations of disjoint inputs; if optimizing or nearly optimizing crossings of opposed types lie far apart, expected difference cancels. Need local expansion with dependence only excursion near contact in middle slab, and coarse exterior through A_i,B_i,F_{i+1}, cell thresholds. 
Then compare expected total to common constant times actual merger count (~1), by annular renewal of 3-arm field around a candidate. Goal decouple normalized conditional laws of mark and merger inside radius R≫s0 from exterior using random disjoint cheap tunnels at good scales forcing all near-contact routes through three common portals (two incoming, one outgoing). Need extend estimates conditional on good-scale typical at random contact without geometry deterioration (erasure + crowding).

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:13:14</summary>

````text
<current_time_reminder>It is 2026-12-13 05:13:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:13:22*

````text
exec
await eval(load("ep"))("sed -n '346,519p' corridors.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Planarity and replacement of exceptional regions}\label{erase}

Write~$u_i$ for the minimum of family~$i$ alone with the lag omitted. Since~$D,V$ are 1-Lipschitz in~$d$, a contact implies
\begin{equation}\label{band}
 |u_1-u_2-c|\le 3h.
\end{equation}
In fact each witness gives a route from its preferred family of cost at most~$U+3h$ including the lag, and one can route it via~$p$ with the same bound. At fixed~$N,I$ this gives
\begin{equation}\label{apriori}
 J(h)\le C_{N,I}(1+h)^3 .
\end{equation}
To see this, from any of the finitely many starts compare to the prescribed horizontal path. Routes within~$3h$ of that start's optimum have terminal vertical displacement at most~$C(N+h+Y)$, where~$Y$ has an exponential tail, by~\eqref{ordinary}, the fixed-path upper tail and~$\Lip F\le\mt-\kappa$. Indeed for displacement~$r\gg N$ the lower bound on the unadjusted cost is~$\mt r-CN-\kappa r/2$ outside events of probability~$C e^{-c_1 r}$. This bounds the unadjusted budget by~$C(N+h+Y)$ as well. The same lower tests for arbitrary displacements from the start place all intermediate vertices within this radius, increasing~$C,Y$ if needed. Sum this area bound over starts and use the band~\eqref{band}. These estimates also ensure existence of all the minima used above. For fixed weights there are just countably many exceptional lags at which the two types tie at some vertex or at the terminal minimum. We may ignore them under the integral.

\begin{lemma}\label{top}
In a common field and at the same lag, two contacts satisfy
\begin{equation}\label{planarity}
 d(p,q)\le |D(p)-D(q)|+10h .
\end{equation}
\end{lemma}

\begin{proof}
We recall the argument of~\cite[Section~3]{lat} with ordered offers. At each contact take minimizing prefixes to the two strict witnesses and a minimizing terminal tail from the contact. Every vertex of a prefix has the corresponding strict type, since substitution of an opposite-type prefix of no higher cost would contradict strictness. Used starts of the first type lie below those of the second by~\eqref{lip}, or by the singleton ordering. On a prefix for~$p$,
\[
 D(z)\le D(p)+2h-d(p,z).
\]
On a tail from~$q$, we have~$D(z)\ge D(q)+d(q,z)-h$ by~$D+V\ge U$. If~\eqref{planarity} fails, prefixes and tails belonging to different contacts are therefore disjoint, and prefixes and tails for the same contact can intersect only in its closed~$d$-ball of radius~$2h$. The two balls are disjoint, and each arm misses the other ball by these bounds and~$|D(z)-D(q)|\le d(z,q)$.

Extend all used starts to the left on horizontal segments and join the two starts of each type on a remote vertical line, allowing coincident starts within a type. The two connections are disjoint by ordering. Extend tails similarly to the right and join them there. Truncate each extended arm at first entry from the exterior into its ball. This leaves three disjoint connected sets outside the two balls, each adjacen
… [14558 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:13:22</summary>

````text
<current_time_reminder>It is 2026-12-13 05:13:22 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:13:36</summary>

**Developing a tilted-function comparison**

</details>

*Tool call — 2026-12-13 05:13:36*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:13:36 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:13:36</summary>

````text
<current_time_reminder>It is 2026-12-13 05:13:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:13:46*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:13:46 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:13:46</summary>

````text
<current_time_reminder>It is 2026-12-13 05:13:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:13:58*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:13:58 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:13:58</summary>

````text
<current_time_reminder>It is 2026-12-13 05:13:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:14:07*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:14:07 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:14:07</summary>

````text
<current_time_reminder>It is 2026-12-13 05:14:07 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:14:25</summary>

**Defining fixed-grid contact tests**

</details>

*Tool call — 2026-12-13 05:14:25*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:14:25 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:14:25</summary>

````text
<current_time_reminder>It is 2026-12-13 05:14:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:14:32*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:14:32 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:14:32</summary>

````text
<current_time_reminder>It is 2026-12-13 05:14:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:14:42*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:14:42 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:14:42</summary>

````text
<current_time_reminder>It is 2026-12-13 05:14:42 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:14:55</summary>

**Screening annular portals**

</details>

*Tool call — 2026-12-13 05:14:55*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:14:55 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:14:55</summary>

````text
<current_time_reminder>It is 2026-12-13 05:14:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:15:03*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:15:03 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:15:03</summary>

````text
<current_time_reminder>It is 2026-12-13 05:15:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:15:17</summary>

**Setting up separation lemma**

</details>

*Tool call — 2026-12-13 05:15:17*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:15:17 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:15:17</summary>

````text
<current_time_reminder>It is 2026-12-13 05:15:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:15:26*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:15:26 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:15:26</summary>

````text
<current_time_reminder>It is 2026-12-13 05:15:26 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:15:38</summary>

**Checking outer-gap monotonicity**

</details>

*Tool call — 2026-12-13 05:15:38*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:15:38 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:15:38</summary>

````text
<current_time_reminder>It is 2026-12-13 05:15:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:15:49*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:15:49 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:15:49</summary>

````text
<current_time_reminder>It is 2026-12-13 05:15:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:15:56*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:15:56 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:15:56</summary>

````text
<current_time_reminder>It is 2026-12-13 05:15:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:16:06*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:16:06 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:16:06</summary>

````text
<current_time_reminder>It is 2026-12-13 05:16:06 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:16:20</summary>

**Preparing a joint-cost bound**

</details>

*Tool call — 2026-12-13 05:16:21*

````text
exec
text((await tools.web__run({search_query:[{q:'generalized BK inequality disjoint witnesses dependent events arbitrary family van den Berg Kesten Reimer independent copies union paired occurrences relation'}],response_length:"short"})).slice(0,4400))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

C:WINNTPROFILESBORGSPERSONALTEXBKBKTECHREPORT.DVI (https://www.microsoft.com/en-us/research/wp-content/uploads/2016/02/tr-98-42.pdf#page=3)
citeturn120search12 [wordlim: 200] Crawled: last week; The van den Berg-Kesten-Reimer Inequality　　　　　　　　　　　　　　　　　3 ... First we reformulate the disjoint occurrence event \(A\circ B\) in terms of cylinders. ... The first simplification of the BK conjecture (2.3) was due to van den Berg and Fiebig [BF] who showed that it is sufficient to prove the inequality for \(\Omega=\{0,1\}^n\) and the uniform measure on \(\Omega\), i.e., for the pure percolation problem at density \(1/2\).
--------------------------------------------------------------------------------
For each \((\omega_1,\ldots,\omega_{n-1})\), the induction hypothesis applied to \(\mathbb{E}_{\omega_n}\) and the increasing functions \(f(\omega_1,\ldots,\omega_{n-1},\cdot)\) and \(g(\omega_1,\ldots,\omega_{n-1},\cdot)\), which depend on \(\omega_n\) only, gives that (https://www.ihes.fr/~duminil/publi/2017percolation.pdf#page=7)
citeturn120search13 [wordlim: 200] Published: 8.2 years ago; It shows that when the probability of the union of increasing events is close to 1, then so is the maximal probability of events.

## 2.3  The van den Berg Kesten and the Reimer inequalities ... For \(A=\{x\leftrightarrow x'\}\) and \(B=\{y\leftrightarrow y'\}\), the event \(A\circ B\) means that there are two disjoint paths connecting \(x\) to \(x'\) and \(y\) to \(y'\).

**Proposition 2.4 (BK-Reimer inequality)**  If \(A\) and \(B\) are events depending on finitely many edges, then
--------------------------------------------------------------------------------
Introduction to Bernoulli percolation (https://www.ihes.fr/~/duminil/publi/2017percolation.pdf#page=7)
citeturn120search14 [wordlim: 200] Published: 10 months ago; the union of increasing events is close to 1, then so is the maximal probability of events. ... The van den Berg Kesten and the Reimer inequalities ... y′}, the event A ○B means that there are two disjoint paths connecting x to x′ and y to y′.
Proposition 2.4 (BK-Reimer inequality) If A and B are events depending on ﬁnitely many
--------------------------------------------------------------------------------
The van den Berg-Kesten-Reimer Inequality 3 (https://randall.math.gatech.edu/r-bcr-f.pdf#page=3)
citeturn120search15 [wordlim: 200] Crawled: 7 months ago; The van den Berg-Kesten-Reimer Inequality 3 ... First we reformulate the disjoint occurrence event \(A \circ B\) in terms of cylinders. ... The first simplification of the BK conjecture (2.3) was due to van den Berg and Fiebig [BF] who showed that it is sufficient to prove the inequality for \(\Omega = \{0,1\}^n\) and the uniform measure on \(\Omega\), i.e., for the pure percolation problem at density \(1/2\).
--------------------------------------------------------------------------------
Technical Report (https://math.bme.hu/~balint
… [1448 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:16:23</summary>

````text
<current_time_reminder>It is 2026-12-13 05:16:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:16:29*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:16:29 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:16:29</summary>

````text
<current_time_reminder>It is 2026-12-13 05:16:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:16:39*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:16:39 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:16:39</summary>

````text
<current_time_reminder>It is 2026-12-13 05:16:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:16:51*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:16:51 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:16:51</summary>

````text
<current_time_reminder>It is 2026-12-13 05:16:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:17:02*

````text
send_message_to_user_async
{"message":"I found a way to attack ties between nearly optimal routes. Split a long strip into many shorter ones and give a sparse random set of boxes a cheaper crossing. Because the transverse width grows strictly slower than length in the earlier estimates, the modified environment can stay close in law while a typical long path sees many chances to improve. I’m checking whether this gives a uniform bound on the chance that two separated routes have almost the same cost, even for atomic edge laws."}
````
<details><summary>Output</summary>

````text
{"accepted":true}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:17:02</summary>

````text
<current_time_reminder>It is 2026-12-13 05:17:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:17:15*

````text
exec
await eval(load("websearch"))("starties",["directed landscape 2 incoming 2 outgoing geodesics star exceptional points geodesic networks Dauvergne no two-by-two star 4","Geodesic network disjoint convergence overlap directed landscape geodesics rational endpoints stability noncrossing path overlap KPZ universality"]) 

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

Geodesic networks and the disjointness gap in the directed landscape (https://arxiv.org/abs/2602.09859)
# HAUSDORFF DIMENSIONS FOR SHARED ENDPOINTS OF DISJOINT GEODESICS IN THE DIRECTED LANDSCAPE (https://math.berkeley.edu/~alanmh/papers/DisjointGeodesics.pdf#page=1)
The 27 geodesic networks in the directed landscape (https://www.researchgate.net/publication/368540749_The_27_geodesic_networks_in_the_directed_landscape)
The Annals of Applied Probability (https://www.imstat.org/publications/aap/aap_36_2/aap_36_2.pdf#page=23)
Geodesics networks in the directed landscape | Mathematical Institute (https://www.maths.ox.ac.uk/node/67132)
Hausdorff dimensions for shared endpoints of disjoint geodesics in the directed landscape (https://arxiv.org/abs/1912.04164)
Geodesic networks in the directed landscape (https://www.birs.ca/workshops/2023/23w5075/files/Duncan%20Dauvergne/27networksBanffJun2023.pdf#page=34)
Geodesics in planar Poisson road random metric (https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/plms.70070)
ENDPOINTS OF DISJOINT GEODESICS IN THE DIRECTED LANDSCAPE　　　　　　　　　　　　　　　　　13 (https://math.berkeley.edu/~alanmh/papers/DisjointGeodesics.pdf#page=13)
The 27 geodesic networks in the directed landscape (https://arxiv.org/abs/2302.07802)
The Annals of Probability (https://www.imstat.org/publications/aop/aop_50_5/aop_50_5.pdf#page=21)
The 27–29 geodesic networks conjecture for Liouville quantum gravity | MathDB (https://mathdb.com/p/357431/the-27-29-geodesic-networks-conjecture-for-liouville-quantum)
Disjoint optimizers and the directed landscape (https://arxiv.org/abs/2102.00954)
Shocks, instability, and the twenty networks of infinite geodesics in the Directed Landscape (https://www.math.utah.edu/~firas/Papers/DL.pdf#page=5)
Hausdorff dimensions for shared endpoint... (https://axi.lims.ac.uk/paper/1912.04164)
Geodesic trees and exceptional directions in FPP on hyperbolic groups (https://www.sciencedirect.com/science/article/abs/pii/S0001870826002525)
Scaling Limit of Multi-Type Invariant Measures via the Directed Landscape (https://academic.oup.com/imrn/article/2024/17/12382/7727191)
The roads taken in the directed landscape (https://pith.science/paper/2611.18360)
Non-existence of three non-coalescing infinite geodesics with the same direction in the directed landscape (https://link.springer.com/article/10.1007/s00440-025-01451-z)
(https://web.lfzhang.com/)
The 27 geodesic networks in the directed landscape - MaRDI portal (https://portal.mardi4nfdi.de/wiki/The_27_geodesic_networks_in_the_directed_landscape)
[Literature Review] Geodesic networks and the disjointness gap in the directed landscape (https://www.themoonlight.io/en/review/geodesic-networks-and-the-disjointness-gap-in-the-directed-landscape)
Coalescence of geodesics and the BKS midpoint problem in planar first-passage percolation- Ron Peled - YouTube (https://www.youtube.com/watch?v=fpbzdNkga7o)
Duncan Dauvergne (Toronto), Geo
… [111 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:17:17</summary>

````text
<current_time_reminder>It is 2026-12-13 05:17:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:17:23*

````text
exec
text((await tools.web__run({open:[{ref_id:'https://arxiv.org/abs/2602.09859'}],response_length:'short'})).slice(0,3500))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

[2602.09859] Geodesic networks and the disjointness gap in the directed landscape (https://arxiv.org/abs/2602.09859)
citeturn122view0 [wordlim: 200] Crawled: today; Content type: text/html; Source: open({"ref_id":"https://arxiv.org/abs/2602.09859","lineno":null}); Total lines: 157
L0: 【0†Search】 【1†Submit】 【2†Donate†info.arxiv.org】 【3†Log in】
L1: 
L2: Search arXiv [Input: Search papers by title, author, abstract, or ID...] [Input] [Input]
L3: 
L4: Press Enter to search · 【4†Advanced search】
L5: 
L6: # Mathematics > Probability
L7: 
L8: [Submitted on 10 Feb 2026]
L9: # Title:Geodesic networks and the disjointness gap in the directed landscape
L10: 
L11: Authors:【5†Duncan Dauvergne】, 【6†Oliver Scott Pankratz】
L12: 
L13: View a PDF of the paper titled Geodesic networks and the disjointness gap in the directed landscape, by Duncan Dauvergne and 1 other authors
L14: 
L15: 【7†View PDF】 【8†HTML (experimental)】
L16: > Abstract:The directed landscape is a random directed metric on the plane that arises as the scaling limit of metric models in the KPZ universality class. For a pair of points p, q, the disjointness gap G(p; q) measures the shortfall when we optimize length over pairs of disjoint paths from p to q versus optimizing over all pairs of paths. Any spatial marginal of G is simply the gap between the top two lines in an Airy line ensemble.
L17: In this paper, we show that when the start and end time are fixed, the disjointness gap fully encodes the set of exceptional geodesic networks. The correspondence uses simple features of the disjointness gap, e.g. zeroes, local minima. We give a similar correspondence relating semi-infinite geodesic networks to a Busemann gap function. The proofs are deterministic given a list of soft properties related to the coalescent geometry of the directed landscape.
L18: Comments:  | 52 pages, 9 figures
L19: Subjects:  | Probability (math.PR)
L20: Cite as:  | 【9†arXiv:2602.09859】 [math.PR]
L21:    | (or 【10†arXiv:2602.09859v1】 [math.PR] for this version)
L22:    | 【11†https://doi.org/10.48550/arXiv.2602.09859†doi.org】 arXiv-issued DOI via DataCite
L23: ## Submission history
L24: 
L25: From: Oliver Scott Pankratz [【12†view email】]
L26: [v1] Tue, 10 Feb 2026 15:03:23 UTC (55 KB)
L27: 
L28: Full-text links:
L29: 
L30: ## Access Paper:
L31: 
L32: View a PDF of the paper titled Geodesic networks and the disjointness gap in the directed landscape, by Duncan Dauvergne and 1 other authors
L33: 
L34:   * 【7†View PDF】
L35:   * 【8†HTML (experimental)】
L36:   * 【13†TeX Source】
L37: 
L38: 【14†view license】
L39: ### Current browse context:
L40: 
L41: math.PR
L42: 
L43: 【15†< prev】   |   【16†next >】
L44: 
L45: 【17†new】 | 【18†recent】 | 【19†2026-02】
L46: 
L47: Change to browse by:
L48: 
L49: 【20†math】
L50: 
L51: ### References & Citations
L52: 
L53:   * 【21†SciX†scixplorer.org】
L54:   * 【22†Google Scholar†scholar.google.com】
L55:   * 【23†Semantic Scholar†api.semanticscholar.org】
L56:
… [548 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:17:24</summary>

````text
<current_time_reminder>It is 2026-12-13 05:17:24 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:17:43</summary>

**Checking portal-switch slack**

</details>

*Tool call — 2026-12-13 05:17:44*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:17:44 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:17:44</summary>

````text
<current_time_reminder>It is 2026-12-13 05:17:44 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:17:57</summary>

**Defining annulus event**

</details>

*Tool call — 2026-12-13 05:17:57*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:17:57 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:17:57</summary>

````text
<current_time_reminder>It is 2026-12-13 05:17:57 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:18:08</summary>

**Setting up path dichotomy**

</details>

*Tool call — 2026-12-13 05:18:08*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:18:08 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:18:08</summary>

````text
<current_time_reminder>It is 2026-12-13 05:18:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:18:20*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:18:20 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:18:20</summary>

````text
<current_time_reminder>It is 2026-12-13 05:18:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:18:29*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:18:29 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:18:29</summary>

````text
<current_time_reminder>It is 2026-12-13 05:18:29 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:18:41</summary>

**Bounding segment excess**

</details>

*Tool call — 2026-12-13 05:18:42*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:18:42 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:18:42</summary>

````text
<current_time_reminder>It is 2026-12-13 05:18:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:19:47*

````text
exec
await eval(load("epfile"))('checks/merging.md',String.raw`
05:18 BREAKTHROUGH rigorous no two disjoint near-optimizers for arbitrary boundary costs by sparse monotone block resampling + independent-copies decoupling. Need write ties.tex v1. Also anti-concentration of point T, uniform in useful atoms and t, positive power small balls at Q scale, even strip arbitrary start/exit (or pair) penalties on compact windows. 
Mechanism. Strip length L, Q=Q_L,W=W_L. For paths with A_total≤K Q and initial height interval K W fixed, any integer m≤L/C0 and l≈L/m with m≫K^2, total variation in cells at first hits of m+1 columns ≤B m except e^-cm via Crowding Thm A fixed-array product BK proof large V with k=1; log mK ≪m. Further negative sum of parts ≤Bm Q_l e^-cm similarly by BK exponential of (−cost)_+ via disjoint occurrence. Need many bounded individual parts, even backtracking, can choose disjoint interior strips and touch cut first-left to first-right. Thus ≧m/2 pieces with |P|≤B W_l, A≥−B Q_l. Need confine path within K' W throughout for concentration, or already by defining deterministic tube. 
Tile time × width by O(m M) independent boxes of length l and width C_B W_l where M=1+R W/W_l≤C R m^(1−η), R whole tube width. In each box condition independently with probability θ=d/sqrt(mM) on *decreasing* fast event such that all starts in cell width W_l and ends within B W_l of expected can be joined in strip with A≤−(B+1)Q_l; conditional law monotone coupling has new weights ≤old. Event prob ≥p>0 by two caps to fixed inner anchors and chain of many short independent negative trials in center using intrinsic + FKG; confinement to box from basic tube estimates (only fixed B), face omission feasible. Use O(1) overlapping grids via independent thinning of choice per layer or fixed disjoint boxes random translate in height; chance cθ independently of old for each good piece. Hellinger/χ² of mixture cost ≤e^{Cθ² mM}−1, can make tiny. Thus with prob 1−e^-cθm there exists replacement decreasing total by Q_l. Any IN-TUBE CONSTRAINED min may prohibit replacement around boundary. Use unconfined paths, anti-concentration conditional deterministic penalties and event existence optimizing path in INNER tube with bounded reduced cost. If test strip for near disjoint paths separated at some time require deterministic inner tubes and disjoint spatial blocks, define restricted minima through extended tubes with test segment endpoints arbitrary and original paths in inner tube. Replacement inside enlarged tubes allowed. Independent conditional outer costs. Distribution closeness implies for near-min *even if only one* witness U with cost in [a,a+εQ] and slack≤εQ, law mass ≤TV+error since U'≤U, with high conditional probability it crosses threshold a−2εQ after lowering. Choose m growing small power ε^−1, R=ε^-κ tiny κ, θ yields power. 
Next anti-bubbles: arbitrary deterministic endpoint-pair penalties (even coupled; fixed conditional exterior OK), probability two paths within εQ of min and macro-separated in interior ≤o(1) uniformly. If separated by ηW at a tested time, by uniform path modulus for bounded total excess? For near geodesics with bounded endpoints and cost ≤KQ, subpieces near-min, need uniform modulus controlled by exponential tests. OR choose time subpiece of length ρL where both remain separated via coarse cell tests on cuts (oscillation if path leaves in between). Penalized optimum through prescribed outer left and right regions in subpiece then anti-concentration conditional one region. No need restriction outside that piece, on event both close, compare with minimum among paths avoiding its inner edges (or use anchored gate for full plane backtracks). 
 independent-copies no-alignment. BK decoupling: for ANY relation on paired deterministic disjoint paths, event existence each cost ≤K Q implies corresponding in TWO INDEPENDENT fields probability upper. Direct proof replace common weight one edge at a time: condition all else, union of events e cost ≤threshold in first OR in second, never both, independent union ≥diagonal. Thus rule out two disjoint paths that stay within tiny δW at tested cuts. In independent fields, split into m≫1 fixed pieces. Both low-cost paths imply total sum of excess above optimal for each cut pair ≤O(K Q), by concatenating and simultaneous lower bound for full length (free). So on most pieces costs ≤min+O(KQ/m)=o_m(Q_l) above min. Also offsets bounded on most via TV. For a fixed spatial cell within a piece, probability two independent near-opt paths have close middle hit tends to zero uniformly over ALL endpoints in bounded W_l windows, via fractional covers in early and late intervals from Crowding. Indeed every such path has an early and late piece with reduced cost ≤C Q_l and starts within C W_l w.h.p., so fractional mass covers a,b determined solely by outer bands, bounded total w.h.p. For each fixed x,y in a⊗b, a path through these gates is near-optimal for that fixed pair and shared central segment inside remaining slab, conditional gate choices given exterior. By anti-bubble estimate (conditional), all near-opt alternatives through these gates have nearly same middle hit. Compare to exact selected geodesic for (x,y) in original strip (gate graph). Uniform via sum over weights ≤M, combined with independence and Crowding union bound for ALL exact selected geodesics from all possible gates hitting a tiny fixed middle window (translation in y, expected O(1) signatures). Thus near-alignment probability as small as desired. For m fixed large, union first-hit skeleton arrays with TV ≤C m choices e^{Cm}; bad pieces probability δ^cm by independence for disjoint slab events, aim <e^-Cm. Handle backtracking via strip crossings from last left before first right, or use free times + directed composition approximation edge lengths. Hence with high prob no two disjoint paths with same near-optimal total THROUGH arbitrary fixed penalties. Gives positive power possible. Easier use
… [1038 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


{"current_time":"2026-12-13 05:19:47 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:19:47</summary>

````text
<current_time_reminder>It is 2026-12-13 05:19:47 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 05:19:52 UTC

The sparse-box calculation gives a candidate small-interval bound for passage times. I also found a way to handle disjoint paths that stay very close together. Their edge sets let me compare them with paths in two independent environments, where the midpoint estimate becomes useful. I’m writing out those two cases separately, including how to handle backtracking.

<details><summary>Reasoning summary — 2026-12-13 05:20:06</summary>

**Deriving path confinement**

</details>

*Tool call — 2026-12-13 05:20:07*

````text
exec
await eval(load("ep"))("grep -n 'anchor\\|cap\\|connection' intrinsic.tex|head -18; sed -n '149,230p' intrinsic.tex; sed -n '209,265p' crowding.tex; grep -nE 'label\\{[^}]*(tight|uniform|cross|tail|line|lower)' regularity.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

233:\item From an anchor to a square of side~$\theta a$ centered directly ahead of it at time~$a$, $0<a\le1$, the free reduced costs to \emph{all} lattice vertices of that square are at most
237:outside probability~$C e^{-v}$, for~$v\ge1$. Here~$\theta>0$ is a fixed small constant and~$n$ is sufficiently large depending on~$a$. The same holds for connections from the square to a later anchor. For endpoints on a fixed face and anchors on another face with longitudinal distance~$[an]$, the upper bound applies to strip costs as well, allowing another error event of probability tending to zero.
252:For part~1 subdivide the square dyadically, moving the center of each descendant at depth~$k$ back by~$a2^{-k}$ in time. Follow the chain of these anchors to each site down to a fixed large physical step length. Before rounding, time increments are comparable to~$a2^{-k}$ and transverse increments are bounded by~$C\theta a2^{-k}$, giving a total norm cost after reduction bounded by~$Ca$. Apply~\eqref{pair} at parameter~$v+C_1(k+1)$ to all~$O(4^{k+1})$ pairs at this depth. The bound sums to~\eqref{connect} since~$\sum (k+1)^2 2^{-k\rho}<\infty$. The rounding contributions, including~$O(1/Q)$ per norm cost, and the final bounded length connections are absorbed for large~$n$, by~$Q\ge c_1 n^\rho$ and a union bound. For strip connections use~\eqref{strip} on the opposite faces.
254:To see part~2 first take~$w|i-j|\le c_2 n$ with~$c_2$ small. Cover each endpoint cell by a bounded number of small squares and extend each candidate connection at both ends by the connections of part~1 with~$a=1$. The anchor displacements then have time component between~$1$ and~$h+3$ and transverse displacement~$j-i+O(1)$. Their physical slopes are in~$[-2,2]$ for large~$n$. By~\eqref{normbound} and~\eqref{pair}, the reduced lower bound is
410:For each rational~$h>0$ take every finite point~$(x,y,z)$ of every epigraph in the topological support of its law. Record the pair~$(d,z)$ where~$d=y-x$. An open neighborhood of that point is hit with positive probability. Hence, after translating the start to zero, a discrete strip with positive probability bounded below as~$n\to\infty$ has a connection between arbitrarily small fixed neighborhoods of~$0,d$ at cost at most~$z+\epsilon$, for every fixed~$\epsilon>0$. This follows from the open-set inequality for weak convergence and simultaneous translation invariance in the limit.
412:No finite nonnegative linear combination of the recorded pairs with total first coordinate zero can have strictly negative second coordinate. Here are the details of the concatenation. Suppose a combination with coefficients~$\alpha_i>0$ had negative second coordinate~$-b$. Round a large multiple~$k\alpha_i$ down to integers. Then the displacement left to correct has absolute value at most~$\sum_i |d_i|$, and the target cost is~$-kb+O(1)$. Choose the per-piece error small enough relative to~$b/(1+\sum_i\alpha_i)$.
… [18237 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:20:07</summary>

````text
<current_time_reminder>It is 2026-12-13 05:20:07 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:20:31</summary>

**Formalizing small-interval theorem**

**Formalizing two-path bounds**

</details>

*Tool call — 2026-12-13 05:20:34*

````text
exec
await eval(load("ep"))("sed -n '256,326p' crowding.tex; sed -n '245,282p' regularity.tex; sed -n '228,260p' intrinsic.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


The two bounds give the desired probability, since~$m\asymp k$ and~$l\ge s/k$ for~$\gamma$ small and~$s\ge k$. In particular~$k m Q_l$ is at least a constant times~$k^2 Q_{s/k}$. Decrease~$c$ and increase~$k_0$ if necessary.
\end{proof}

\section{Covering all cheap paths}\label{cover}

We now pass from a bound on disjoint paths to a bound valid for the whole family of paths under consideration. A vertex cover with fractional weights for a family of simple paths in a finite graph means nonnegative numbers~$a(x)$ at the vertices with
\[
 \sum_{x\in\pi}a(x)\ge1
\]
for every path in the family. Its mass is~$\sum_x a(x)$.

\begin{lemma}\label{dual}
In any finite subgraph of a strip consider simple crossings from a specified subset of the initial face and with arbitrary terminal point on the other face. Suppose no~$k$ vertex-disjoint such crossings have total reduced cost at most~$k H$. Then the family of such crossings of reduced cost at most~$H$ admits a fractional vertex cover of mass below~$k$.
\end{lemma}

\begin{proof}
By finite linear programming duality the least cover mass equals the greatest total weight of a fractional packing of the cheap paths, meaning nonnegative coefficients with sum at most one over paths using any given vertex. If this weight is at least~$k$, reduce the coefficients proportionally to obtain weight~$k$. This defines a flow of value~$k$, with unit capacities on vertices, of cost at most~$kH$. Use a source joined to the allowed starts and a sink receiving from all permitted ends. The directed arc from~$x$ to~$y$ along edge~$e$ has cost~$\tau_e-\ell(y-x)$. Both orientations are available, and every directed cycle has nonnegative cost.

Split each vertex into an entrance and an exit joined by an arc of capacity one and cost zero. Give all other arcs capacity~$k$. The flow can be replaced by an integral flow with no greater cost. Indeed, as long as there are nonintegral arcs, these arcs contain an undirected cycle, allowing a pair of parallel edges as a cycle. Every vertex incident to a nonintegral arc must be incident to at least two by integer divergence. Send a perturbation around this cycle, using either sign according to arc orientation. Choose the overall sign with nonpositive cost change and continue until the first arc reaches an integer in the chosen direction. This keeps all capacities and strictly decreases the number of nonintegral arcs. Finally remove cycles and decompose the integral flow into~$k$ paths. These are vertex-disjoint by the unit capacities and have total cost at most~$kH$, a contradiction.
\end{proof}

The use of total cost in Theorem~\ref{crowd} is important. An integral flow of small total cost need not consist of paths which are all cheap separately.


\begin{lemma}\label{mass}
Consider any finite subgraph of a strip of length~$s$. Fix a deterministic interval of initial heights of length~$H W_s$, $H\ge1$. For crossings starting there, of reduced 
… [10583 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:20:34</summary>

````text
<current_time_reminder>It is 2026-12-13 05:20:34 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:20:55</summary>

**Designing normalized proof**

**Formalizing path modulus**

</details>

<details><summary>Reasoning summary — 2026-12-13 05:21:14</summary>

**Formulating even-subband anti-concentration lemma**

**Deriving separation estimate**

</details>

<details><summary>Reasoning summary — 2026-12-13 05:21:33</summary>

**Fixing the strip graph**

**Establishing uniform path control**

**Bounding central lists**

</details>

*Tool call — 2026-12-13 05:21:35*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:21:35 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:21:35</summary>

````text
<current_time_reminder>It is 2026-12-13 05:21:35 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:21:56</summary>

**Establishing crossing alignment**

**Bounding strip subpieces**

</details>

*Tool call — 2026-12-13 05:22:02*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:22:02 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:22:02</summary>

````text
<current_time_reminder>It is 2026-12-13 05:22:02 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 05:22:11 UTC

The backtracking issue has a fix. I can use first visits to count possible routes, then take the segment from the last visit to one boundary before the first visit to the next. That segment stays in the shorter strip, which lets the proof use independent edge sets. The resulting claim concerns near-optimal paths as well as exact geodesics.

*Tool call — 2026-12-13 05:22:13*

````text
exec
text([load("compileEP"),load("epfreeze"),load("crdn"),load("readEP")]);await eval(load("ep"))("curl -fsS https://mempool.space/api/blocks/tip/height; echo; head -110 regularity.tex|tail -65; grep -nE 'beta_1|beta_0|label\\{scaleexp' regularity.tex; ls checks/*inspect*")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

["async(name)=>await eval(load(\"ep\"))(\"mkdir -p checks/build && latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=checks/build \"+name+\".tex > checks/build/\"+name+\".compile 2>&1 && cp checks/build/\"+name+\".pdf ./ && pdfinfo \"+name+\".pdf | grep Pages; grep -niE '^!|overfull|underfull|warning|^l\\\\.' checks/build/\"+name+\".log | head -40\")","async (n,v)=>await eval(load(\"ep\"))(\"cp \"+n+\".tex checks/\"+n+\"-v\"+v+\".tex; sha256sum \"+n+\".{tex,pdf} > checks/\"+n+\"-v\"+v+\".sha256; python3 checks/inspect_growth.py checks/\"+n+\"-v\"+v+\".tex > checks/\"+n+\"-v\"+v+\".inventory; head -6 checks/\"+n+\"-v\"+v+\".inventory\")","async(s,mode)=>await eval(load(\"epfile\"))('crowding.tex',s,mode)","async p=>(await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000})).output"]
979922
\newcommand{\arr}{\mathcal A}
\newcommand{\Rr}{\mathcal R}
\newcommand{\bK}{\mathcal K}
\newcommand{\fl}{\mathcal F}
\newcommand{\prp}{\mathcal P}
\newcommand{\Lip}{\operatorname{Lip}}
\newcommand{\dual}{\zeta^0}
\newcommand{\EP}{\mathsf P}
\newcommand{\mF}{\mathfrak F}
\newcommand{\uc}{\mathfrak u}
\newcommand{\ang}{\operatorname{ang}}
\newcommand{\ellh}{\mathcal L}
\newcommand{\Hit}{\mathcal H}
\newcommand{\mv}{m_{\rm v}}
\newcommand{\cts}{\mathsf C}
\newcommand{\dualw}{\mathcal W}
\newcommand{\pen}{\mathcal P}
\newcommand{\logp}{\log_+}
\newcommand{\mx}[1]{|#1|_\infty}
\newcommand{\fluct}{\mathcal E}
\newcommand{\reg}{\mathcal N}
\newcommand{\clip}{\operatorname{clip}}
\newcommand{\pos}{\operatorname{pos}}
\newcommand{\COST}{\mathsf D}
\newcommand{\cA}{\mathcal A}
\newcommand{\cM}{\mathcal M}
\newcommand{\cH}{\mathcal H}
\newcommand{\dist}{\operatorname{dist}}
\newcommand{\epi}{\operatorname{epi}}
\newcommand{\length}{\operatorname{length}}
\newcommand{\HH}{\mathcal H}
\newcommand{\PPi}{\mathcal P}
\newcommand{\osc}{\operatorname{osc}}
\newcommand{\ceil}[1]{\left\lceil #1\right\rceil}
\newcommand{\floor}[1]{\left\lfloor #1\right\rfloor}
\newcommand{\flooring}{\mathcal G}
\title{Curvature and conditional crossings\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This draft uses the proposed two-sided fluctuation estimate of~\cite{int}. We first deduce that the second derivative measure of the shape in a slope chart is doubling. We then show how the past weights at several scales give information about the present location of the geodesic. This yields a power improvement on a lower bound for conditional collisions. As a consequence we obtain a uniform lower bound on the standard deviation with an exponent strictly above~$1/4$, and a H\"older exponent strictly above~$1/2$ for the derivative of the shape.

\section{Results}

On the unoriented edges of the square lattice take independent nonnegative weights of common
… [1685 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:22:13</summary>

````text
<current_time_reminder>It is 2026-12-13 05:22:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:22:17*

````text
exec
for (let name of ['otsreg','otsuse'])await eval(load('otscheck'))(load(name))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.3 seconds
Output:

{"chunk_id":"a2a7f9","wall_time_seconds":1.001377944,"session_id":54272,"original_token_count":0,"output":""}
{"chunk_id":"5cb705","wall_time_seconds":1.001809519,"session_id":83130,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:22:19</summary>

````text
<current_time_reminder>It is 2026-12-13 05:22:19 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:22:19</summary>

````text
<command_sessions>running 54272 83130</command_sessions>
````

</details>

*Tool call — 2026-12-13 05:22:27*

````text
exec
await eval(load("pollcert"))([54272,83130]);await eval(load("websearch"))("antic",["anti-concentration first-passage percolation small ball probabilities passage time near geodesic disjoint near optimal routes disorder Chatterjee Bates Nakajima","site:arxiv.org first passage percolation anticoncentration estimate distributions small intervals Nakajima Chatterjee almost geodesics"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

{"chunk_id":"246a73","wall_time_seconds":0.000015128,"exit_code":0,"original_token_count":318,"output":"Warning: truncated output (original token count: 318)\nTotal output lines: 27\n\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nGot 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nGot 1 attestation(s) from https://bob.btc.calendar.opentimestamps.org\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\n{\n \"checked_at_utc\": \"2026-12-13T05:22…63 tokens truncated…laxy.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 979922,\n  \"https://mempool.space/api\": 979922\n }\n}\n979917 2026-12-13T04:06:30+00:00 00000000000000000000a3cd7f11a49ea5a138b9a8bb6b4ae1bac49d83b3e94b\n"}
{"chunk_id":"2794ae","wall_time_seconds":0.000014206,"exit_code":0,"original_token_count":318,"output":"Warning: truncated output (original token count: 318)\nTotal output lines: 27\n\nGot 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nGot 1 attestation(s) from https://bob.btc.calendar.opentimestamps.org\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\n{\n \"checked_at_utc\": \"2026-12-13T05:22…63 tokens truncated…ar.eternitywall.com\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 979922,\n  \"https://mempool.space/api\": 979922\n }\n}\n979917 2026-12-13T04:06:30+00:00 00000000000000000000a3cd7f11a49ea5a138b9a8bb6b4ae1bac49d83b3e94b\n"}
Annales de l’Institut Henri Poincaré - Probabilités et Statistiques (https://projecteuclid.org/journals/annales-de-linstitut-henri-poincare-probabilites-et-statistiques/volume-56/issue-4/Fluctuation-l
Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://www.sciencedirect.com/science/article/abs/pii/S0304414924002047
50 years of ﬁr
… [2912 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:22:28</summary>

````text
<current_time_reminder>It is 2026-12-13 05:22:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:22:28</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 05:22:31*

````text
exec
text((await tools.web__run({open:[{ref_id:'https://arxiv.org/abs/2406.10971'}],response_length:"short"})).slice(0,2000));for(let name of ["otsreg","otsuse"])await eval(load("otszip"))(load(name));await eval(load("registrysync"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 9.4 seconds
Output:

[2406.10971] Small ball probabilities for the passage time in planar first-passage percolation (https://arxiv.org/abs/2406.10971)
citeturn124view0 [wordlim: 200] Crawled: today; Content type: text/html; Source: open({"ref_id":"https://arxiv.org/abs/2406.10971","lineno":null}); Total lines: 157
L0: 【0†Search】 【1†Submit】 【2†Donate†info.arxiv.org】 【3†Log in】
L1: 
L2: Search arXiv [Input: Search papers by title, author, abstract, or ID...] [Input] [Input]
L3: 
L4: Press Enter to search · 【4†Advanced search】
L5: 
L6: # Mathematics > Probability
L7: 
L8: [Submitted on 16 Jun 2024 (【5†v1】), last revised 16 Jun 2025 (this version, v2)]
L9: # Title:Small ball probabilities for the passage time in planar first-passage percolation
L10: 
L11: Authors:【6†Dor Elboim】
L12: 
L13: View a PDF of the paper titled Small ball probabilities for the passage time in planar first-passage percolation, by Dor Elboim
L14: 
L15: 【7†View PDF】 【8†HTML (experimental)】
L16: > Abstract:We study planar first-passage percolation with independent weights whose common distribution is supported in $(0,\infty)$ and is absolutely continuous with respect to Lebesgue measure. We prove that the passage time from $x$ to $y$ denoted by $T(x,y)$ satisfies $$\max _{a\ge 0} \mathbb P \big( T(x,y)\in [a,a+1] \big) \le \frac{C}{\sqrt{\log \|x-y\|}},$$ answering a question posed by Ahlberg and de la Riva.
L17: This estimate recovers earlier results on the fluctuations of the passage time by Newman--Piza, Pemantle--Peres, and Chatterjee.
L18: Subjects:  | Probability (math.PR)
L19: Cite as:  | 【9†arXiv:2406.10971】 [math.PR]
L20:    | (or 【10†arXiv:2406.10971v2】 [math.PR] for this version)
L21:    | 【11†https://doi.org/10.48550/arXiv.2406.10971†doi.org】 arXiv-issued DOI via DataCite
L22: ## Submission history
L23: 
L24: From: Dor Elboim [【12†view email】]
L25: 【5†[v1]】 Sun, 16 Jun 2024 15:09:21 UTC (14 KB)
L26: [v2] Mon, 16 Jun 2025 15:30:47 UTC (16 KB)
L27: 
L28: Full-text links:
L29: 
L30: ## Access Paper:
L31: 
L3
timestamps/20261213T032255Z-regularity-v1.zip 352051 13

timestamps/20261213T034728Z-useful-v1.zip 322142 13

41 versions, 10 batches, 28 direct confirmations
41 PDF and TeX pairs checked. 28 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
41 PDF and TeX pairs checked. 28 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M README.md
 M SHA256SUMS
 M archive/20261213T032255Z/SHA256SUMS.ots
 M archive/20261213T032255Z/regularity.pdf.ots
 M archive/20261213T032255Z/regularity.tex.ots
 M archive/20261213T032255Z/report.json
 M archive/20261213T034728Z/SHA256SUMS.ots
 M archive/20261213T034728Z/report.json
 M archive/20261213T034728Z/useful.pdf.ots
 M archive/20261213T034728Z/useful.tex.ots
 M
… [12 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:22:41</summary>

````text
<current_time_reminder>It is 2026-12-13 05:22:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:22:49*

````text
exec
await eval(load("ffpush"))("Record Bitcoin block 979917 for regularity and useful laws");await eval(load("epfile"))('checks/stamps.md',String.raw`2026-12-13 05:10:05 Bitcoin block 979914 (03:11:24 UTC) validated in intrinsic-v1 and pushed 3a5f939. 05:22:23 Bitcoin block 979917 (04:06:30 UTC) regularity-v1 and useful-v1 both complete, receipts checked and archived. 28 direct of 41. Remaining otsmic, otsprof, otsrec, otsdirn, otscrd all need tip 979925+ (tx 62bb175... confirmed block 979920) as of 05:22 tip 979922. Git V8 helper await eval(load("ffpush"))("Commit message") after sync and checks. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.2 seconds
Output:

 research/archive/20261213T032255Z/report.json      |  38 +++++++++++++++------
 research/archive/20261213T034728Z/SHA256SUMS.ots   | Bin 805 -> 1807 bytes
 research/archive/20261213T034728Z/report.json      |  38 +++++++++++++++------
 research/archive/20261213T034728Z/useful.pdf.ots   | Bin 805 -> 1807 bytes
 research/archive/20261213T034728Z/useful.tex.ots   | Bin 770 -> 1772 bytes
 research/index.json                                |  31 ++++++++++++-----
 11 files changed, 94 insertions(+), 42 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   0ac9985..a9648de  HEAD -> main
a9648de8475bd9df9506196a661ae34f20018ef4
## main...origin/main


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:22:52</summary>

````text
<current_time_reminder>It is 2026-12-13 05:22:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:23:27*

````text
exec
store("tien",`async(s,mode)=>await eval(load("epfile"))('ties.tex',s,mode)`)
let c=await eval(load("readEP"))("crowding.tex");
await eval(load("tien"))(c.slice(0,c.indexOf('\\noindent This draft')).replaceAll("Disjoint paths, midpoints and coalescence","Near ties and disjoint crossings")+String.raw`\noindent This paper proposes a small-interval estimate at the fluctuation scale for planar lattice first-passage percolation. The edge law can have atoms. We use a sparse random choice of boxes in which we lower the weights. This argument also treats two almost minimizing paths which are separated in a middle slab. For two very close disjoint paths we give a different estimate. We separate the weights used by the two paths into independent samples and bound the probability of agreement of the middle positions on many successive intervals. The results use the estimates proposed in the companion papers, as specified below.

\section{Results}

`+c.slice(c.indexOf("On the unoriented edges"),c.indexOf('The companion estimates identify'))+String.raw`These are respectively the fluctuation and transverse scales in the preceding work. Strict convexity and differentiability of the shape are used through~\cite{use}. No extra hypothesis on the curvature is made.

A strip of length~$n$ is the part of the lattice between columns~$0,n$, with the vertical edges on both faces omitted. We allow either the strip or the full lattice as the ambient graph. A path is simple unless indicated otherwise. Write~$S_i(\pi)$ for the set of heights visited by a path~$\pi$ in column~$i$, including all visits in case of backtracking.

Fix~$D\ge1$. Allow initial vertices~$a$ in column~$0$ and terminal vertices~$b$ in column~$n$ with
\[
 |P(a)|,|P(b)|\le D W_n.
\]
We can translate the reference line vertically. Take an arbitrary deterministic function~$f(a,b)$ of the pair with values in~$\R\cup\{+\infty\}$, finite for at least one pair. Set
\[
 X=\min_{a,b,\pi:a\to b}\{f(a,b)+A(\pi)\},
 \qquad
 \mathcal P_\epsilon=\{\pi:a\to b,\ f(a,b)+A(\pi)\le X+\epsilon Q_n\}.
\]
Minima exist almost surely for~$n\ge2$ by the usual bound on lengths of cheap simple paths. Constants in the next two results can depend on~$D$ and the law, uniformly over~$f$ and~$t$.

\begin{thm}\label{small}
Assume~\eqref{U}. For some~$C,c>0$ and all~$n\ge2$, $0\le\epsilon\le1$,
\begin{equation}\label{anti}
 \sup_{u\in\R}\PP\big(X\in[u,u+\epsilon Q_n]\big)
 \le C(\epsilon+n^{-1})^c .
\end{equation}
In particular the bound holds for the passage time from the origin to~$(n,[nt])$ in the full plane.
\end{thm}

For comparison, Elboim~\cite{Elb} proves a small-ball estimate on intervals of length one, of order~$(\log n)^{-1/2}$ under absolute continuity of the edge law. The approach here uses substantial additional inputs about the fluctuation and transverse scales. The proposed bound~\eqref{anti} gives a power of~$n^{-1}$ for fixed length intervals and excludes atoms in any distributional limit on the scale~$Q_n$.

\begin{thm}\label{two}
Assume~\eqref{U}. Fix~$0<\alpha<1/2$. For some~$C,c>0$, with probability at least~$1-C(\epsilon+n^{-1})^c$, the following hold for every pair~$\pi,\pi'\in\mathcal P_\epsilon$.
\begin{enumerate}
\item In every column~$i$ in~$[\alpha n,(1-\alpha)n]$,
\begin{equation}\label{diam}
 \operatorname{diam}\big(S_i(\pi)\cup S_i(\pi')\big)
       \le C(\epsilon+n^{-1})^c W_n .
\end{equation}
\item The two paths have a common edge in the slab between columns~$\lceil\alpha n\rceil$ and~$\lfloor(1-\alpha)n\rfloor$.
\end{enumerate}
Here the constants can also depend on~$\alpha$.
\end{thm}

One can replace the central slab in the second assertion by any prescribed interval of positive fractional length strictly inside the crossing, changing constants. We prove this version as well. In particular at zero slack the estimate applies to \emph{all} optimal paths of the given problem, even without a secondary tie rule. It does not assert uniqueness at lattice resolution.

We state the estimate underlying the second assertion separately. A crossing of a strip is a path from the initial face to the terminal face staying in the strip, with the convention above on its edges. The following result does not require the paths to be minimizers, and the endpoints are arbitrary within the two specified windows.

\begin{thm}\label{twin}
There exist~$a,c,C>0$ under~\eqref{U} with the following property. For integers~$m$ sufficiently large and~$n\ge C m^2$, consider strip crossings with
\[
 |P(a)|, |P(b)|\le m^a W_n,\qquad A(\pi)\le m^a Q_n.
\]
The probability that two such crossings are edge-disjoint and satisfy
\begin{equation}\label{close}
 \operatorname{diam}\big(S_i(\pi)\cup S_i(\pi')\big)
         \le m^{-2} W_n\qquad\text{for every }0\le i\le n
\end{equation}
is at most~$C\exp(-c m^c)$.
\end{thm}

In Theorem~\ref{twin} and its proof we use~$a$ for an exponent when it appears as a superscript. We first prove the estimate for intervals and the diameter assertion. The proof of Theorem~\ref{twin} will use that assertion, without assuming any shared edges.

`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:23:27</summary>

````text
<current_time_reminder>It is 2026-12-13 05:23:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:24:06*

````text
exec
await eval(load("epedit"))("ties.tex",s=>s.replaceAll('m^a','m^\\gamma').replace('~$a,c,C','~$\\gamma,c,C').replace('In Theorem~\\ref{twin} and its proof we use~$a$ for an exponent when it appears as a superscript. ',''))
await eval(load("tien"))(String.raw`\section{Input estimates and control of paths}\label{inputs}

Constants in intermediate estimates are positive and can change between uses. They are uniform in~$|t|\le1$. All references to the preceding drafts are inputs whose proofs need checking.

\paragraph{Scales.}
By~\cite[Theorems~A and~B]{int}, \cite[Section~2]{reg}, and the strict convexity result of~\cite{use}, there are~$\eta>0$ and~$\rho=1/10$ with
\begin{equation}\label{rat}
 c s^{1/4}\le Q_s,\qquad
 c(s/l)^\rho\le Q_s/Q_l\le \min\big(\sqrt{s/l},C(s/l)^{(1-\eta)/2}\big)
 \quad(1\le l\le s).
\end{equation}
In particular the transverse ratio~$W_s/W_l$ is at most~$C(s/l)^{1-\eta}$. This power saving is used in the perturbation below. We can decrease~$\eta$ to be less than~$1/2$.

\paragraph{Passage-time estimates.}
For a length~$s$ use units~$s,W_s,Q_s$ for the longitudinal coordinate, the transverse coordinate~$P$, and reduced cost, respectively. We use the following facts.
\begin{enumerate}
\item From any fixed interval of initial heights of length~$W_s$ to the column~$s$ units to the right in physical coordinates, all paths in the full plane with displacement~$z$ have
\begin{equation}\label{explow}
 A(\pi)\ge c |P(z)|/Q_s-C v Q_s
\end{equation}
outside probability~$C e^{-c v}$ for~$v\ge1$. This is~\cite[Proposition~3.1]{reg}.
\item From an anchor one can join all sites in a fixed small square centered one unit ahead on its line of slope~$t$ by free paths with reduced cost at most~$C v^2 Q_s$, outside probability~$C e^{-v}$, $v\ge1$, for large~$s$. Here the square has side~$\theta$ in the scaled coordinates, for a fixed sufficiently small~$\theta>0$. The reverse connection to an anchor one unit farther ahead is allowed as well. This follows from~\cite[Lemma~2.1]{int} with~$Q_s=R(s,t)$, changing the central secant to~$g'(t)$ as in~\cite[Section~3]{reg}.
\item For any fixed~$B$ and opposite strip faces at distance~$s$, the supremum of the minimum reduced costs in strip units between endpoints in the windows~$|P|\le B W_s$ has upper tail at~$v\ge1$ bounded by~$C_B e^{-c_B v^\omega}$ for some~$\omega>0$. Use~\cite[Lemma~2.1]{prof} and the power bounds on the second differences in~\cite[Section~2]{reg}. This gives the bound up to~$v=s$, absorbing a stretched exponential in~$s$. For larger~$v$, use prescribed strip paths of length~$O_B(s)$, the exponential moment and a polynomial union bound, increasing~$C_B$ for bounded lengths.
\item With probability at least~$c>0$ the rounded central point crossing in a strip of any sufficiently large length~$s$ has reduced cost at most~$-c Q_s$. This follows from~\cite[Theorem~A]{int} and the free-to-strip estimate of~\cite[Section~2]{prof}. A bounded change in rounding is harmless, using bounded-length connections in the free plane and then the strip estimate.
\end{enumerate}

We detail a consequence for arbitrary paths of bounded cost. For~$n$ write~$Q=Q_n$, $W=W_n$. In addition to endpoints on the two faces allow~$a_1\in[0,n/4]$ and~$b_1\in[3n/4,n]$. In this section we only constrain~$|P(a)|,|P(b)|\le H W$ and~$A(\pi)\le H Q$, where~$H\ge1$.

\begin{lemma}\label{control}
For~$M\ge2$ an integer, $n/M$ sufficiently large, outside probability~$C e^{-c H^\omega}$ the following hold for every such path.
\begin{enumerate}
\item At every visit to a vertex~$z$ with~$0\le z_1\le n$, one has~$|P(z)|\le C H W$. Every subpath between two such visits has reduced cost at most~$C H Q$.
\item For two such visits~$z,z'$ with~$|z_1-z'_1|\le 2n/M$,
\begin{equation}\label{mod}
 |P(z)-P(z')|\le C H M^{-\rho}W .
\end{equation}
\end{enumerate}
\end{lemma}

\begin{proof}
First, for every pair~$x,y$ in specified unit cells in the coordinates at length~$s$, with longitudinal separation at most four units in either direction, we have
\begin{equation}\label{cell}
 T(x,y)-\ell(y-x)\ge c|P(y)-P(x)|/Q_s-C v^2 Q_s
\end{equation}
outside probability~$C e^{-c v}$. Cover each cell by a bounded number of small squares. Extend the path at both ends using the anchor bound, taking anchors a fixed sufficiently large number of units behind and ahead. These bounds for anchors at larger fixed distances follow by using that multiple of~$s$ as base length and~\eqref{rat}. The resulting anchors are in forward order with their distance in columns comparable to~$s$. Apply~\eqref{explow} from the earlier anchor to the later one. Their transverse changes at the two ends are~$O(W_s)$. This proves~\eqref{cell} for all the required pairs.

Take~$s=n$. For all pairs of cells meeting the longitudinal range~$[0,n]$ use~\eqref{cell} with~$v=K(\sqrt H+\log(2+|i|)+\log(2+|j|))$, where~$i,j$ are the transverse unit cell indices and~$K$ is a large constant. The sum of failure probabilities is at most~$C e^{-c\sqrt H}$. When one endpoint is in~$|P|\le H W$, the logarithmic terms can be absorbed in half the linear lower bound and~$C H Q$, using~$\log^2(2+r)\le C_\delta+\delta r$ for any~$\delta>0$. Thus the cost from~$a$ to~$z$ is at least~$c|P(z)|/Q-C H Q$, and similarly from~$z$ to~$b$. Splitting the path proves the first assertion, including the cost bound after subtracting the costs before and after the subpath.

At length~$s=\lceil n/M\rceil$ the bounded region just obtained is covered by polynomially many cells in~$H,M$ by~\eqref{rat}. Test all required pairs by~\eqref{cell} with~$v=K(\sqrt H+\log(2+M))$, increasing~$K$ if necessary. Hence
\[
 |P(z)-P(z')|\le C H Q Q_s+C(H+\log^2(2+M))W_s.
\]
Use~\eqref{rat} and boundedness of~$M^{-\rho}\log^2(2+M)$ to get~\eqref{mod}.
\end{proof}
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:24:06</summary>

````text
<current_time_reminder>It is 2026-12-13 05:24:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:24:54*

````text
exec
await eval(load("tien"))(String.raw`
\subsection{Heights at successive cuts}

Use an integer~$m$ large with~$l=\lfloor n/m\rfloor$ sufficiently large. Divide the strip into~$m$ consecutive strips of lengths~$l_j$ in~$\{l,l+1\}$. Cut a crossing at its first visits to their successive terminal columns. Denote the vertices by~$z_0,\ldots,z_m$, starting with the initial vertex. Put~$h_j=\lfloor P(z_j)/W_l\rfloor$. The piece~$\pi_j$ between cuts~$j-1,j$ can return into earlier strips.

\begin{lemma}\label{skeleton}
There is a fixed~$B_0$ such that outside probability~$C e^{-c m}$, simultaneously for every simple crossing with~$|P(z_0)|\le m^{1/4} W_n$ and~$A(\pi)\le m^{1/4} Q_n$,
\begin{equation}\label{variation}
 \sum_{j=1}^m\left(|h_j-h_{j-1}|+
          \frac{(-A(\pi_j))_+}{Q_l}\right)\le B_0 m.
\end{equation}
The test can be made using just the edges of the original strip.
\end{lemma}

\begin{proof}
For a full-plane path segment~$\sigma$ of displacement~$z$ between columns at distance~$l$ or~$l+1$, set
\[
 V(\sigma)=-A(\sigma)/Q_l+b|P(z)|/W_l
\]
with~$b>0$ small. By~\eqref{explow} and~\eqref{rat}, the supremum of~$\exp(\lambda V(\sigma)_+)$, over segments from any given initial cell of length~$W_l$, has expectation bounded by a fixed constant for sufficiently small~$\lambda>0$. The same is true with the restriction to any deterministic graph.

For a fixed height array~$h$ consider all families of edge-disjoint segments with the given initial cells and column increments. As in~\cite[Section~3]{crowd}, the expected supremum of the products of~$\exp(\lambda V_+)$ over such families is bounded by~$C^m$. Indeed write each product as the volume of a rectangle with those side lengths in the positive orthant. Move the supremum under the integral. The resulting events are disjoint occurrences of decreasing exceedance events, with the path edges as certificates. The van den Berg--Kesten inequality~\cite{BK} and integration give the claim. One may first restrict to finite boxes and round weights upwards, using strict exceedances, then exhaust and take limits. For finite-valued independent inputs the increasing-event inequality applies after reversing order, or by encoding the variables monotonically with independent bits.

Write~$V_h=\sum_j|h_j-h_{j-1}|$ and~$N_\pi=\sum_j(-A(\pi_j))_+/Q_l$. For the actual pieces, which are edge-disjoint,
\[
 \sum_j V(\pi_j)_+\ge N_\pi,\qquad
 \sum_j V(\pi_j)_+\ge b(V_h-m)-C m^{3/4}.
\]
The last bound uses~$Q_n/Q_l\le C\sqrt m$. Thus if~$V_h+N_\pi>B_0m$ then this sum is at least~$c_1 B_0 m+c_1 V_h-C_1 m$ for fixed~$c_1>0$. The probability for this array is at most~$\exp(C_2m-c_2B_0m-c_2 V_h)$. There are at most~$C m^2$ choices for~$h_0$. Summing over the increments using~$\sum_{k\in\Z}e^{-c_2|k|}<\infty$ proves the assertion with large~$B_0$. The event that any crossing inside the strip violates the bound depends only on that strip, even though we used full-plane estimates in its proof.
\end{proof}

In particular at least half the pieces satisfy
\begin{equation}\label{ordinarypiece}
 |P(z_j)-P(z_{j-1})|\le B W_l,\qquad A(\pi_j)\ge-B Q_l
\end{equation}
for a fixed large~$B$. We use this value of~$B$ in the next section.


\section{A sparse change of weights}\label{sprinkle}

\begin{lemma}\label{lowbox}
There are~$L_0<\infty$ and~$p_0>0$ with the following property, uniformly over vertical translates of the reference line. In a strip of length~$l$ or~$l+1$ for large~$l$, with probability at least~$p_0$, every pair on opposite faces with~$|P|\le (B+2)W_l$ can be joined at reduced cost at most~$-(B+1)Q_l$ inside the strip and~$|P|\le L_0 W_l$. This is a decreasing event of the weights in that box.
\end{lemma}

\begin{proof}
Reserve a quarter of the length at each end for connections from all the allowed sites to a central anchor on the inner face of that quarter, with all connections oriented in the forward direction. Each of the two requirements with reduced cost at most~$C_B Q_l$ has probability at least~$3/4$ by the strip upper bound in Section~\ref{inputs}. Divide the middle into~$k$ successive lengths differing by at most one, with anchors at the rounded points on the reference line. On each require the negative crossing of Section~\ref{inputs}. For fixed~$k$ and large~$l$ each requirement has probability bounded below and the total saving is at least~$c\sqrt k Q_l$ by~\eqref{rat}. Take~$k$ large enough to give the asserted cost after adding both end connections.

The events of existence of the stated connections are decreasing. By positive association their intersection has probability at least a constant~$p_*>0$. For fixed~$B,k$, all the chosen connections stay in~$|P|\le L_0 W_l$ except on an event of probability below~$p_*/2$ if~$L_0$ is large, by Lemma~\ref{control} at the respective lengths. This proves the claim.
\end{proof}

\subsection{The local comparison}

Consider a band of~$s$ columns in the longitudinal direction, from column~$d$ to column~$d+s$. Let~$P_*(z)=P(z)-u$ for a fixed real~$u$. Call
\[
 \mathcal B=\{d\le z_1\le d+s,\ |P_*(z)|\le 2R W_s\},\qquad R\ge1,
\]
the box. We use its internal edges, excluding the vertical edges on the end columns. Conditional on all other weights these edges still have their product law.

Let~$U$ denote the minimum of path costs plus endpoint prices. The costs can be reduced by a linear form. The admissible graph contains the edges of the box and paths can be replaced inside the box with the same endpoints. In particular one may erase loops, which can only lower cost. The graph and prices can depend on the conditioning but must stay fixed when the weights in the box change. We take finite minima in the sense that their values are finite and attained. The argument works with any countable family of candidates satisfying the replacement condition.

\begin{prop}\label{local}
There exist~$0<\gamma<1/4$ and~$C_0<\infty$ as follows. Suppose~$m$ is sufficiently large, $s\ge C_0 m$, $1\le R\le m^\gamma$ and
\[
 0<d_0\le \
… [500 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:24:55</summary>

````text
<current_time_reminder>It is 2026-12-13 05:24:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:25:23*

````text
exec
await eval(load("tien"))(String.raw`
\begin{proof}
Divide the band into~$m$ pieces as in Lemma~\ref{skeleton}, now with~$l=\lfloor s/m\rfloor$. Use~$\gamma=\eta/10$, decreasing it if necessary. Test~\eqref{variation} only for simple crossings contained in~$|P_*|\le R W_s$, using~$P_*$ in the height array. This restriction makes the test measurable in the box. Its conditional failure probability is at most~$C e^{-c m}$, since the unrestricted estimate applies to a translated window. On success choose a witness in the proposition if one exists, before making any changes. Its crossing has at least~$m/2$ good pieces as in~\eqref{ordinarypiece}.

In each of the~$m$ short strips, independently translate a grid of transverse centers of spacing~$4L_0 W_l$ by a uniform random fraction of that spacing. Keep the boxes from Lemma~\ref{lowbox} that fit in~$\mathcal B$, with these centers. We can take~$L_0>B+3$. The boxes use disjoint edges, including between successive short strips, since the vertical edges on the end columns are omitted. Their number is bounded by
\[
 N_0=C m R W_s/W_l\le C' R m^{2-\eta}.
\]
Each good piece has probability at least~$c>0$ over its grid to have its initial point within~$W_l$ of a retained center. Indeed~$W_s/W_l\to\infty$ with~$m$ by~\eqref{rat}. Its two endpoints then meet the hypotheses of Lemma~\ref{lowbox}.

Independently mark each retained box with probability
\[
 \theta=m^{-\gamma}/\sqrt{N_0}.
\]
In each marked box change the law to the product law conditioned on the event in Lemma~\ref{lowbox}, coupling the change so that all weights weakly decrease. For instance draw the new coordinates successively using the independent uniform variables used for the old coordinates. Given the previous new coordinates, the conditional density relative to the original one-coordinate law is proportional to the conditional probability of the decreasing event as a function of this coordinate. It is nonincreasing. The conditional quantile is therefore at most the original quantile, also for atoms. Use the same weights in unmarked boxes.

With the grids fixed and the marks averaged out, the density in a retained box with event~$E$ of probability~$p$ is~$1+\theta(\one_E/p-1)$. Its second moment is at most~$1+\theta^2/p_0$. Multiplying over boxes, the full second moment is at most~$\exp(m^{-2\gamma}/p_0)$. Hence the conditional total variation distance is at most~$C m^{-\gamma}$, also after averaging the grids.

Given the old field on the witness event with a successful test, the chance that no good piece has a suitable marked box is at most
\[
 (1-c\theta)^{m/2}\le\exp(-c_1 m^{\eta/2-3\gamma/2}).
\]
Otherwise replace that piece by the cheaper crossing. Even if the old piece returned to earlier columns, its two endpoints are correct for the replacement. The rest of the path has only become cheaper. The saving is at least~$Q_l\ge Q_s/\sqrt{2m}$, so for the new minimum~$U'$ we have~$U'<Z-d_0$. In every realization~$U'\le U$. The probability of the transition from~$U\ge Z-d_0$ to~$U'<Z-d_0$ is bounded above by the total variation distance. Combining these estimates proves the proposition.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{small}]
Take~$m$ large and~$n\ge C_0 m$. Use the proposition for the band from zero to~$n$ with~$R=m^\gamma$ and~$u=0$ in the definition of~$P_*$. Except with probability~$C e^{-c m^\omega}$ an optimal path supplies the required crossing. Indeed take a deterministic endpoint pair minimizing~$f$ and use the simultaneous upper bound of Section~\ref{inputs}. This bounds the reduced cost of every optimizer from above by~$H Q$, where~$H$ is a sufficiently small fixed multiple of~$m^\gamma$. Apply Lemma~\ref{control} with this~$H$, which eventually exceeds~$D$. In the full plane use the subpath from the last visit to column zero before the first visit to column~$n$, up to that first visit. This gives a crossing within the band including the required cost bound.

If~$\epsilon\le1/(20\sqrt m)$ we obtain probability at most~$C m^{-\gamma}$ in~\eqref{anti} by using a constant~$Z$ at the left endpoint of the interval. Take~$m$ comparable to a small constant times~$(\epsilon+n^{-1})^{-1}$, using the trivial bound if this is bounded. This proves~\eqref{anti}.
\end{proof}
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:25:23</summary>

````text
<current_time_reminder>It is 2026-12-13 05:25:23 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:25:23</summary>

````text
<developer_instructions>The task deadline is 2026-12-14 05:25:23 UTC. This replaces the previous task deadline.</developer_instructions>
````

</details>

#### Astra — 2026-12-13 05:25:30 UTC

The cost estimate now covers arbitrary fixed prices for the two endpoints, including cases with ties in the edge weights. That flexibility matters because I can condition on the environment outside a short strip and apply the estimate inside it. The regularity and useful-law drafts also now have verified receipts from block 979917 on `main`.

*Tool call — 2026-12-13 05:26:25*

````text
exec
await eval(load("tien"))(String.raw`
\section{Paths separated inside a slab}\label{apart}

We prove the diameter assertion in a form that permits random boundary data. Suppose we minimize between vertices in the first and last quarters of the strip, with a price depending on the pair, in either the full lattice or the strip. Let~$J$ be a fixed closed interval in~$(1/4,3/4)$ of positive length. The endpoints of the allowed paths lie on opposite sides of this interval. Write~$\mathcal G$ for the information outside the middle half, namely all weights except those on edges internal to the middle half. We can allow any prices measurable in~$\mathcal G$, including the choice of a fixed pair. Write~$U$ for the minimum. We assume it is finite.

\begin{lemma}\label{separate}
For each~$d_1>0$ there is~$L<\infty$ with the following property. Take~$H$ sufficiently large, $n\ge H^L$ and slack~$\lambda Q$ with~$0\le\lambda\le H^{-L}$. Except on an event of conditional probability at most~$H^{-d_1}$ given~$\mathcal G$, the following holds on the event of Lemma~\ref{control} for~$H$ and~$M=\lceil H^{40}\rceil$. For all paths of priced value at most~$U+\lambda Q$, subject to
\begin{equation}\label{moderate}
 |P(a)|,|P(b)|\le H W,\qquad A(\pi)\le H Q ,
\end{equation}
the union of their visits in each column~$i\in nJ$ has diameter at most~$W/H$.
\end{lemma}

The conditional estimate concerns the intersection of failure with the path control event. There is no claim that the latter event has high conditional probability. The same proof works with any smaller fixed margins for the outer quarters and with the corresponding enlargement of the independent central region. One uses the same path control event, for endpoints between zero and~$n$.

\begin{proof}
Cover~$nJ$ by~$O(M)$ bands of lengths~$s\asymp n/M$ contained in the middle half and at most~$2n/M$ long. In a band containing the column of a hypothetical failure, take one path of the offending pair. All its visits to the band are within transverse distance~$CH M^{-\rho}W$ of the specified visit by~\eqref{mod}. This is at most~$W/(100H)$ for large~$H$. The same holds for the other path. In particular these must be two different paths.

Choose a transverse center from a grid of spacing~$W/(100H)$ within that distance of the first visit. Only~$O(H^2)$ choices are needed by Lemma~\ref{control}. Use the box of Proposition~\ref{local} with~$R W_s=W/(10H)$. By~\eqref{rat}, for large~$H$,
\[
 1\le R\le C M,\qquad R Q_s=Q^2/(10H Q_s)\ge C_1 H Q ,
\]
where~$C_1$ can be taken larger than the constant in Lemma~\ref{control}, since~$Q/Q_s\ge c M^\rho$. The first path has a crossing from the last visit to the left column before its first visit to the right column, up to that first visit. This crossing meets the cost and location bounds of the local comparison. The other path avoids the entire box, including its outer half.

Let~$Z$ be the cheapest priced value among paths avoiding the edges used in the comparison. It is determined outside the box and~$U\le Z\le U+\lambda Q$. If the avoiding family is empty the event is impossible. Apply Proposition~\ref{local} with~$m=\lceil H^{D_1}\rceil$, where~$D_1$ is fixed large enough for~$R\le m^\gamma$ and for the error summed over bands and centers to be below~$H^{-d_1}$. Take~$L$ sufficiently large for~$s\ge C_0 m$ and~$\lambda Q\le Q_s/(20\sqrt m)$, by~\eqref{rat}. The comparison with~$d_0=Q_s/(20\sqrt m)$ is uniform given everything outside the box. Conditioning back on~$\mathcal G$ and summing proves the lemma.
\end{proof}

For the original setting with endpoints on columns~$0,n$, take the independent region strictly between~$\alpha n/2$ and~$(1-\alpha/2)n$ in this proof. As in the proof of Theorem~\ref{small}, with probability at least~$1-C_D e^{-c_D H^\omega}$, all paths in~$\mathcal P_\epsilon$ satisfy~\eqref{moderate} for large~$H$. Take~$H$ a small power of~$(\epsilon+n^{-1})^{-1}$ and use Lemmas~\ref{control} and~\ref{separate}. This proves~\eqref{diam} with the asserted probability.

\section{All near minimizers in a strip}\label{allnear}

We now need to treat all endpoint pairs at once. In this section the ambient graph is the strip. For fixed~$D\ge1$ let~$\mathcal Y_n(D,\lambda)$ be the set of heights at the middle column~$\lfloor n/2\rfloor$ of paths with endpoints in the two windows~$|P|\le D W$ on the faces, whose cost exceeds the strip minimum \emph{for their own endpoints} by at most~$\lambda Q$. Include all visits to the column. We first prove a covering statement for this random set.

\begin{lemma}\label{net}
For any~$\delta>0$ there is an integer~$K=K(D,\delta)$ such that for every~$r>0$, all sufficiently large~$n$ and sufficiently small~$\lambda\ge0$, with probability at least~$1-\delta$, the set~$\mathcal Y_n(D,\lambda)$ can be covered by~$K$ intervals of length~$r W$.
\end{lemma}

\begin{proof}
The following use of a fractional cover is important for uniformity in~$n$. A fractional cover of a family of paths in a finite graph consists of nonnegative vertex weights whose sum on each path is at least one. Its mass is the sum of all the weights. We use~\cite[Section~4]{crowd}, which shows that for strip crossings of length~$s$ starting in a given height interval of length~$C_* W_s$, of reduced cost at most~$C_* Q_s$, such covers have minimum mass bounded in expectation by a constant depending on~$C_*$, uniformly over finite subgraphs. This follows there by rounding flows in the dual packing problem and using a bound on the total cost of many disjoint crossings.

Take early and late bands with their two bounding columns nearest to~$n/8,n/5$ and~$4n/5,7n/8$ respectively. On each path take the early crossing as in Lemma~\ref{separate}. For the late crossing use its last visit to the left column and then its first subsequent visit to the right column. Thus all middle visits are between the crossings in the order of the path.

By the simultaneous strip upper bound and Lemma~\ref{control}, outside probabi
… [2676 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:26:25</summary>

````text
<current_time_reminder>It is 2026-12-13 05:26:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:27:08*

````text
exec
await eval(load("tien"))(String.raw`
\begin{cor}\label{ind}
Let~$\mathcal Y_n^1,\mathcal Y_n^2$ be the sets for two independent strips of the same length and the same parameters~$D,\lambda$. For every fixed~$D$ the probability that they have two heights, one from each, within~$r W$ of one another tends to zero as~$n\to\infty$ and~$\lambda,r\to0$, uniformly in the direction and the common reference line.
\end{cor}

\begin{proof}
First the probability of hitting any specified interval of length~$3rW$ tends to zero uniformly. Indeed average over integer translates of the problem and the interval by~$j=0,\ldots,\lfloor W\rfloor$. The translates on a common sample all use endpoints allowed by the enlarged windows~$D+1$, and the distance in the strip is the same function of the endpoints for all these problems. On the event of Lemma~\ref{net} for~$D+1$, at most~$K(4rW+2)$ translates can hit their interval. Hence the probability is at most~$\delta+C K(r+1/W)$ in the range of that lemma. First fix~$\delta$, then take~$r$ small, ~$n$ large and~$\lambda$ small. The bound also applies to smaller radii by inclusion.

Cover the first random set by Lemma~\ref{net} and enlarge its intervals by~$rW$ on each side. Given the first set, use the just proved uniform bound on the second set and sum over at most~$K(D,\delta)$ intervals. The covering may be chosen by taking the leftmost uncovered point successively. Letting~$\delta$ decrease proves the claim.
\end{proof}

\section{Disjoint paths in a narrow common region}\label{dec}

\begin{lemma}\label{decouple}
Consider any deterministic collection of ordered pairs of edge-disjoint finite paths. The probability that some pair has both costs below given thresholds in a common independent edge environment is at most the probability of the same event with the two costs taken in independent environments. The thresholds can depend on the pair, and weak inequalities are permitted.
\end{lemma}

\begin{proof}
First take finitely many pairs. Separate the two copies of each edge weight one edge at a time. Given all the other variables, each pair uses the current edge in at most one path. The union event is therefore an event in the first copy or an event in the second copy, each a lower interval, allowing empty and full intervals. With a common variable the union probability is the larger of the two probabilities, which is at most the union probability with independent variables. This proves each step. An increasing exhaustion proves the countable case.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{twin}]
Use~$\gamma=\eta/10$ as in Proposition~\ref{local}. The edge-disjointness, endpoints and location condition~\eqref{close} specify a deterministic collection of pairs, and the reduced cost conditions are thresholds for the two path costs. By Lemma~\ref{decouple} it suffices to bound the probability in two independent environments. There we can also drop the disjointness constraint.

Cut both paths in the same~$m$ strips as in Lemma~\ref{skeleton}. We use superscripts to distinguish the two paths where necessary. Outside probability~$C e^{-c m}$ their two arrays of heights in units~$W_l$ satisfy~\eqref{variation}. In particular the first array has at most~$\exp(C_3 m)$ possibilities, with a fixed~$C_3$. Indeed its initial entry has polynomially many choices, and one can sum the exponential of minus the sum of absolute increments, multiplying afterwards by~$e^{B_0 m}$. On at least~$9m/10$ indices of any such first array,
\begin{equation}\label{goodindex}
 |h_j^1-h_{j-1}^1|\le 10 B_0 .
\end{equation}
For these indices take on each path the crossing from its last visit to the left column of the short strip before its first visit to the right column, up to that first visit to the right. All four endpoints belong to the two windows of width parameter~$D_0$ at length~$l_j$ about the line
\[
 P=h_{j-1}^1 W_l ,
\]
where~$D_0$ is fixed. This uses~\eqref{close} at the two bounding columns, including for different visits by a single path, and~$m^{-2}W\le 2W_l/m$ by~\eqref{rat}. The two crossings also have middle visits within~$2W_l/m$ of one another.

We check that on most of these indices both crossings are nearly optimal within their own short strips. In each of the two full length strips the reduced cost of every crossing from the allowed initial window is at least~$-C m^\gamma Q$ except with probability~$C e^{-c m^\gamma}$, by~\eqref{explow} and covering the window. On this event the sum of the excesses of the chosen short crossings over their respective strip minima for their own endpoints is at most~$C' m^\gamma Q$ on either path. Indeed the crossing pieces are disjoint in the traversal order. Replace all of them simultaneously by cheaper strip crossings, leaving all other parts unchanged. This gives a walk in the original strip, and the same lower bound applies by erasing loops. Linear reductions telescope. Consequently on at least~$m/2$ indices satisfying~\eqref{goodindex} both excesses are at most
\[
 C_4 m^{\gamma-1} Q\le C_5 m^{\gamma-1/2} Q_{l_j}
\]
by choosing~$C_4$ large enough.

For a fixed first array these requirements imply on each of those indices the event of Corollary~\ref{ind} with~$D_0$, $\lambda=C_5 m^{\gamma-1/2}$ and~$r=2/m$. Denote by~$p_m$ the supremum of its probabilities for lengths at least~$\lfloor n/m\rfloor$ with~$n\ge C m^2$, over the stated directions and reference lines. Then~$p_m\to0$. These events are defined using only the two independent short strips at that index, so they are independent across indices. They refer to existence of suitable crossings, and independence is used before any paths are selected. Thus, besides the exceptions already stated, the probability of interest is bounded by
\[
  \exp(C_3 m)\,2^m\,p_m^{m/2}\le e^{-m}
\]
for all sufficiently large~$m$. This proves Theorem~\ref{twin}.
\end{proof}

\begin{proof}[Completion of Theorem~\ref{two}]
Write~$\theta=\epsilon+n^{-1}$. Fix any interval~$[u,v]\subset(0,1)$ of posi
… [1189 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:27:08</summary>

````text
<current_time_reminder>It is 2026-12-13 05:27:08 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:27:22</summary>

**Deriving lag corollary**

</details>

*Tool call — 2026-12-13 05:27:24*

````text
exec
text((await tools.clock__curr_time({})).current_time);text(load("ffile"));await eval(load("ep"))("grep -nE 'label\\{control\\}|[;:]' ties.tex |head -20")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 05:27:24 UTC
async(file,data,how='>')=>{if(!/^[a-zA-Z0-9._\/-]+$/.test(file))throw Error(file);await eval(load("ff"))("cat "+how+" research/"+file+" <<'__DATA_END__'\n"+data.trimEnd().replaceAll("§","`")+"\n__DATA_END__")}
310: \mathcal M=\{x:\alpha n\le x_1\le(1-\alpha)n\}.
439:\bibitem{Ale} K.~S.~Alexander, \emph{Geodesics, bigeodesics, and coalescence in first passage percolation in general dimension}, \href{https://arxiv.org/abs/2001.08736}{arXiv:2001.08736}.
440:\bibitem{BGHH} R.~Basu, S.~Ganguly, A.~Hammond and M.~Hegde, \emph{Interlacing and scaling exponents for the geodesic watermelon in last passage percolation}, \href{https://arxiv.org/abs/2006.11448}{arXiv:2006.11448}.
442:\bibitem{DEP} B.~Dembin, D.~Elboim and R.~Peled, \emph{Coalescence of geodesics and the BKS midpoint problem in planar first-passage percolation}, \href{https://arxiv.org/abs/2204.02332}{arXiv:2204.02332}.
485: X=\min_{a,b,\pi:a\to b}\{f(a,b)+A(\pi)\},
487: \mathcal P_\epsilon=\{\pi:a\to b,\ f(a,b)+A(\pi)\le X+\epsilon Q_n\}.
561:\begin{lemma}\label{control}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:27:24</summary>

````text
<current_time_reminder>It is 2026-12-13 05:27:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:27:28*

````text
exec
await eval(load("ep"))("head -50 ties.tex; sed -n '442,474p' ties.tex; grep -nE '^\\\\(title|noindent|end\\{doc)' crowding.tex |head -7")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.09in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[hypertexnames=false,colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Near ties and disjoint crossings}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Near ties and disjoint crossings}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{cor}[prop]{Corollary}
\numberwithin{equation}{section}


\newcommand{\one}{\mathbf 1}
\title{Near ties and disjoint crossings\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent We use the proposed passage-time estimates in the companion papers to study several paths at once. If many vertex-disjoint paths start in a window of the natural transverse width, the probability of a small total cost decays exponentially in the square of their number. The key is to count their ordered heights at successive cuts. We then cover all cheap paths by nonnegative vertex weights of small total mass, using a flow argument. Two such covers control the collection of central segments of geodesics. We obtain a midpoint upper bound at the reciprocal transverse scale and two-sided estimates for coalescence in strips. The argument allows atoms in the weight law with a specified choice of paths.

\section{Setting and results}

On the unoriented edges of the square lattice take independent nonnegative weights of common law~$\nu$ with~$\tau_*=\inf\operatorname{supp}\nu$. Assume
\begin{equation}\label{U}\tag{U}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\tau_*=0,\\
  \nu(\{\tau_*\})<\vec p_c &\text{if }\tau_*>0.
 \end{cases}
\end{equation}
The thresholds are for ordinary and oriented bond percolation. Write~$T$ for unrestricted passage time and~$\mu$ for the time constant. Set~$g(t)=\mu(1,t)$, fix~$|t|\le1$, and use
\[
 p=g'(t),\qquad \ell(z)=z_1 g(t)+p(z_2-tz_1),\qquad P(z)=z_2-tz_1 .
\bibitem{DEP} B.~Dembin, D.~Elboim and R.~Peled, \emph{Coalescence of geodesics and the BKS midpoint problem in planar first-passage percolation}, \href{https://arxiv.org/abs/2204.02332}{arXiv:2204.02332}.
\bibitem{cor} \emph{Contacts without curvature in planar lattice first-passage percolation}, companion research draft.
\bibitem{int} \emph{The fluctuation scale fro
… [3030 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:27:28</summary>

````text
<current_time_reminder>It is 2026-12-13 05:27:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:27:43</summary>

**Formulating transfer lemma**

</details>

*Tool call — 2026-12-13 05:28:05*

````text
exec
await eval(load("epedit"))("ties.tex",s=>{s=s.slice(0,s.indexOf('\\noindent We use'))+s.slice(s.indexOf('\\noindent This paper proposes'));return s.replace(/Choose~\$H\$ large enough that~\$K H.*?bad mass is strictly below one\./s,String.raw`Choose~$H$ large enough that~$2K H^{-d_1}<\delta/4$ and~$2/H<r$. Then choose~$n$ large and~$\lambda$ small as required in the lemma. Except for the stated exceptions, the bad mass is strictly below~$1/2$.`).replace(/Since the total bad mass.*?Then there are at most/s,'Each good portion has mass at least~$1/2$, so there are at most').replace('from~$a$ to~$z$','after linear subtraction from~$a$ to~$z$')})
await eval(load("tien"))(String.raw`
\section{An application to competition}\label{comp}

Consider two initial price functions~$L_1,L_2$ in the strip and a common terminal price~$G$, on the windows in Section~1. With the convention there, let~$X_j$ be the minimum for~$f_j(a,b)=L_j(a)+G(b)$, and define the arrival value~$D_j(x)$ by minimizing~$L_j(a)+A(\pi)$ from the initial window to~$x$ in the strip. Each problem has a finite minimum. Let~$0<u<v<1$ be fixed.

\begin{cor}\label{margin}
Outside probability~$C(\epsilon+n^{-1})^c$, suppose~$\pi_1,\pi_2$ are paths within~$\epsilon Q_n$ of their respective minima and have no common edge in the slab~$[un,vn]$. Then at every vertex~$x$ of~$\pi_1$ with~$x_1\le un/2$ one has
\[
  D_2(x)-X_2>D_1(x)-X_1+\epsilon Q_n .
\]
The reverse statement holds on~$\pi_2$.
\end{cor}

\begin{proof}
It suffices to take~$\epsilon\le1/4$. We first exclude any walk of value at most~$X_j+2\epsilon Q_n$ that returns by at least~$un/8$ columns. This costs a stretched exponentially small exception. In fact all these walks have reduced cost at most~$H Q_n$, using the deterministic pair minimizing~$f_j$ and the simultaneous upper bound with~$H=n^{1/10}$. Lemma~\ref{control} holds also for walks, as its proof only uses distance lower bounds. Every segment between such visits has reduced cost at most~$C H Q_n=o(n)$ and lies in a fixed box of side~$C n$, by~\eqref{rat}. A displacement~$z$ with~$z_1\le-un/8$ has~$\mu(z)-\ell(z)\ge c_u n$ uniformly by strict convexity. The ordinary lower bound about the norm simultaneously on the box, as in~\cite[Section~2]{reg}, excludes the return.

If the claimed inequality fails, use an optimizing prefix for~$D_2(x)$ followed by the suffix of~$\pi_1$ after~$x$. This gives a walk for the second problem of value at most~$X_2+2\epsilon Q_n$, since the prefix of~$\pi_1$ costs at least~$D_1(x)$ including its initial price. By the no-return property this new prefix stays to the left of column~$un$. Erasing loops creates no new edges. Thus the resulting path and~$\pi_2$ have no common edge in the indicated slab. This is excluded by Theorem~\ref{two} for the second problem with twice the slack. Interchange the two indices for the other assertion.
\end{proof}

The estimate concerns the interval of lags for which the two prefixes have different strict winners. It gives a quantitative separation of arrival values when the routes remain disjoint. A determination of the law of the competition near their eventual meeting would require further estimates. None of the arguments above identifies~$Q_n$ with~$n^{1/3}$ for a general direction.

\begin{thebibliography}{99}
\raggedright
\bibitem{BK} J.~van den Berg and H.~Kesten, \emph{Inequalities with applications to percolation and reliability}, J. Appl. Probab. \textbf{22} (1985), 556--569.
\bibitem{Elb} D.~Elboim, \emph{Small ball probabilities for the passage time in planar first-passage percolation}, \href{https://arxiv.org/abs/2406.10971}{arXiv:2406.10971}.
\bibitem{int} \emph{The fluctuation scale from a single second difference in planar first-passage percolation}, companion research draft.
\bibitem{reg} \emph{Curvature and conditional crossings in planar first-passage percolation}, companion research draft.
\bibitem{use} \emph{Shape regularity for useful laws in planar first-passage percolation}, companion research draft.
\bibitem{prof} \emph{Tilted profiles and curvature in planar first-passage percolation}, companion research draft.
\bibitem{crowd} \emph{Disjoint paths, midpoints and coalescence in planar first-passage percolation}, companion research draft.
\end{thebibliography}
\end{document}`)
await eval(load("compileEP"))("ties")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.6 seconds
Output:



Pages:           12
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:28:08</summary>

````text
<current_time_reminder>It is 2026-12-13 05:28:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:28:10*

````text
exec
await eval(load("ep"))("cat ties.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 10552)
Total output lines: 412

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.09in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[hypertexnames=false,colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Near ties and disjoint crossings}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Near ties and disjoint crossings}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{cor}[prop]{Corollary}
\numberwithin{equation}{section}


\newcommand{\one}{\mathbf 1}
\title{Near ties and disjoint crossings\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This paper proposes a small-interval estimate at the fluctuation scale for planar lattice first-passage percolation. The edge law can have atoms. We use a sparse random choice of boxes in which we lower the weights. This argument also treats two almost minimizing paths which are separated in a middle slab. For two very close disjoint paths we give a different estimate. We separate the weights used by the two paths into independent samples and bound the probability of agreement of the middle positions on many successive intervals. The results use the estimates proposed in the companion papers, as specified below.

\section{Results}

On the unoriented edges of the square lattice take independent nonnegative weights of common law~$\nu$ with~$\tau_*=\inf\operatorname{supp}\nu$. Assume
\begin{equation}\label{U}\tag{U}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\tau_*=0,\\
  \nu(\{\tau_*\})<\vec p_c &\text{if }\tau_*>0.
 \end{cases}
\end{equation}
The thresholds are for ordinary and oriented bond percolation. Write~$T$ for unrestricted passage time and~$\mu$ for the time constant. Set~$g(t)=\mu(1,t)$, fix~$|t|\le1$, and use
\[
 p=g'(t),\qquad \ell(z)=z_1 g(t)+p(z_2-tz_1),\qquad P(z)=z_2-tz_1 .
\]
For a path~$\pi$ from~$x$ to~$y$ define its reduced cost by
\[
 A(\pi)=\sum_{e\in\pi}\tau_e-\ell(y-x)
\]
with multiplicities in the sum. This cost is additive under concatenation. For~$s\ge1$ put
\begin{equation}\label{scales}
 d_t(u)=\tfrac12(g(t+u)+g(t-u)-2g(t)),\qquad
 s d_t(Q_s^2/s)=Q_s>0,\qquad W_s=Q_s^2.
\end{equation}
These are respectively the fluctuation and transverse sca
… [37151 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:28:10</summary>

````text
<current_time_reminder>It is 2026-12-13 05:28:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:28:26*

````text
exec
await eval(load("epedit"))("ties.tex",s=>s.replace('including all visits in case of backtracking.','including all visits in case of backtracking. Write~$[v]$ for nearest integer rounding with a fixed rule for ties.').replace("Assume~\\eqref{U}. Fix~$0<\\alpha<1/2$. For some~$C,c>0$, with probability", "Assume~\\eqref{U}. Fix~$0<\\alpha<1/2$. For some~$C,c>0$ and all~$n\\ge2$, $0\\le\\epsilon\\le1$, with probability").replace("price~$G$, on the windows in Section~1.","price~$G$, all deterministic on the windows in Section~1.").replace('~$H=n^{1/10}$. Lemma','~$H=n^{\\eta/2}$ from~\\eqref{rat}. Lemma').replace("Thus the cost after linear subtraction from~$a$ to~$z$","Thus the reduced cost from~$a$ to~$z$").replace("using a constant~$Z$ at the left endpoint of the interval.","taking~$Z$ to be the left endpoint of the interval.").replace("Each of the two requirements","All longitudinal lengths can be rounded to integers, adjusting the final step of each subdivision. Each of the two requirements").replace("The costs can be reduced by a linear form.","The costs may include a linear subtraction.").replace("upper bound, comparison", "upper bound, comparison").replace("The thresholds can depend on the pair, and weak inequalities are permitted.","The thresholds can depend on the pair, and weak inequalities are permitted.").replace("Let~$Z$ be the cheapest priced value among paths avoiding the edges used in the comparison.","Let~$Z$ be the infimum of priced values among paths avoiding the internal edges of this box.").replace("In each of the two full length strips","In each of the two full-length strips").replace("A determination of the law of the competition near their eventual meeting would require further estimates.","Determining the law of the competition near their eventual meeting would require further estimates."))
await eval(load("compileEP"))("ties")
await eval(load("ep"))("grep -nE 'Warning|Overfull|Underfull' checks/build/ties.log; pdftotext -layout ties.pdf checks/build/ties.txt; python3 - <<'PY'\nfor i,j in enumerate(open('checks/build/ties.txt').read().strip().split('\\f')):print(i+1, len(j.split()),j.splitlines()[0][:45],j.rstrip().splitlines()[-1][:80])\nPY")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.9 seconds
Output:


Pages:           12
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

1 394 Near ties and disjoint crossings                                                       1
2 566 Near ties and disjoint crossings              will use that assertion, without assuming any shared edges.
3 584 Near ties and disjoint crossings                     between two such visits has reduced cost at most CHQ.
4 559 Near ties and disjoint crossings                                              V (σ) = −A(σ)/Ql + b|P (z)|/Wl
5 680 Near ties and disjoint crossings              the respective lengths. This proves the claim.
6 540 Near ties and disjoint crossings                                                                  p
7 651 Near ties and disjoint crossings              large, n ≥ H L and slack λQ with 0 ≤ λ ≤ H −L . Except on an event of conditiona
8 610 Near ties and disjoint crossings              statement for this random set.
9 765 Near ties and disjoint crossings              Proof. First the probability of hitting any specified interval of length 3rW ten
10 630 Near ties and disjoint crossings              strips. In each of the two full-length strips the reduced cost of every crossing
11 597 Near ties and disjoint crossings                                           D2 (x) − X2 > D1 (x) − X1 + ϵQn .
12 417 Near ties and disjoint crossings                   research draft.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:28:27</summary>

````text
<current_time_reminder>It is 2026-12-13 05:28:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:28:33*

````text
exec
await eval(load("ep"))("pdftoppm -f 1 -l 1 -scale-to 910 -singlefile -png ties.pdf checks/build/tie1; pdftoppm -f 7 -l 7 -scale-to 910 -singlefile -png ties.pdf checks/build/tie7; curl -fsS https://mempool.space/api/blocks/tip/height; echo")
for(let i of [1,7]) image(await tools.view_image({path:'/home/scott/FPP-exponents/endpoint/checks/build/tie'+i+'.png'}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:

979922



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:28:33</summary>

````text
<current_time_reminder>It is 2026-12-13 05:28:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:28:36*

````text
exec
await eval(load("epfreeze"))("ties",1);await eval(load("otsarchive"))("ties-v1","ties.tex ties.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.9 seconds
Output:

ties-v1.tex 1dd58251d863ab1d18ee8dd6e8fb35964f9db53b7cbbd1b5e9ee438feabdfd42
inventory 42418 412
missing [] multiple []
cites Counter({'reg': 5, 'int': 3, 'use': 2, 'prof': 2, 'crowd': 2, 'Elb': 1, 'BK': 1})
markers ['draft', 'Proposed', 'proposed', 'proposed', 'draft', 'draft', 'draft', 'draft', 'draft']
38-76 \section{Results} 

{"chunk_id":"fd93ad","wall_time_seconds":1.000862821,"session_id":44939,"original_token_count":35,"output":"timestamps/20261213T052836Z-ties-v1\nties.pdf: OK\nties.tex: OK\n040f65c775d5928ae50e2caeecd86b5f6f7a1a4d5e303fef17733d60894b8b53  SHA256SUMS\n"}
{"chunk_id":"ad8cb0","wall_time_seconds":0.490863502,"exit_code":0,"original_token_count":184,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n    sha256\n    append 4ae5f69315a66396af76b6a8f822c9af710b3c11f440ec1420ff6376bfa6ad4a\n    sha256\n    append e069c0966a7be8086771da7deae7b5346347c8cb6c4448c53bc27fc6c972ad77\n    sha256\n    prepend 6b1e2d05\n    append 76150e5a6070bdc9\n    verify PendingAttestation('https://finney.calendar.eternitywall.com')\n -> append f916e1273721437cec435ba46016936c\n    sha256\n    prepend 6b1e2d05\n    append 4121e0342eb2564c\n    verify PendingAttestation('https://btc.calendar.catallaxy.com')\n\n"}
{
 "checked_at_utc": "2026-12-13T05:28:38+00:00",
 "manifest_sha256": "040f65c775d5928ae50e2caeecd86b5f6f7a1a4d5e303fef17733d60894b8b53",
 "file_count": 3,
 "bitcoin_proof_count": 0,
 "pending_attestations": {
  "https://alice.btc.calendar.opentimestamps.org": 3,
  "https://bob.btc.calendar.opentimestamps.org": 3,
  "https://finney.calendar.eternitywall.com": 3,
  "https://btc.calendar.catallaxy.com": 3
 },
 "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:28:38</summary>

````text
<current_time_reminder>It is 2026-12-13 05:28:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:28:48*

````text
exec
store("otsties","timestamps/20261213T052836Z-ties-v1")
await eval(load("addreg"))("ties","Small intervals for point costs and uniform overlap of near optimizers. The competition application gives a margin for the two different arrival prices.",String.raw`## Near ties

[Ties v1](archive/20261213T052836Z/ties.tex) builds on Crowding. Theorem A proposes an upper bound $C(\epsilon + n^{-1})^c$ on the probability of hitting any interval of length $\epsilon Q_n$ for passage times, including laws with atoms. Theorem B treats all paths within $\epsilon Q_n$ of a common minimum, with deterministic endpoint prices. It gives a diameter bound and a common edge for each pair in any prescribed slab of positive fractional length. The new comparison in Section 3 conditions sparse boxes on cheap crossings. Theorem C separates the two sets of path edges into independent environments. The last corollary gives a lower bound for the difference between competing arrival values ahead of a slab in which the paths are disjoint.`)
await eval(load("ffpush"))("Add proposed small-interval and near-optimizer estimates for lattice FPP")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.1 seconds
Output:



42 versions, 11 batches, 28 direct confirmations
42 PDF and TeX pairs checked. 28 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
42 PDF and TeX pairs checked. 28 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M GUIDE.md
 M README.md
 M SHA256SUMS
 M index.json
?? archive/20261213T052836Z/

 research/archive/20261213T052836Z/report.json    |  34 ++
 research/archive/20261213T052836Z/ties.pdf       | Bin 0 -> 297173 bytes
 research/archive/20261213T052836Z/ties.pdf.ots   | Bin 0 -> 735 bytes
 research/archive/20261213T052836Z/ties.tex       | 412 +++++++++++++++++++++++
 research/archive/20261213T052836Z/ties.tex.ots   | Bin 0 -> 700 bytes
 research/index.json                              |  20 ++
 11 files changed, 484 insertions(+), 2 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
 ! [remote rejected] HEAD -> main (cannot lock ref 'refs/heads/main': is at 1764b855272885516a9518656cdc82d84763b0ab but expected 2869b4b546ffecc8538a197980abd4ac9853b861)
error: failed to push some refs to 'https://github.com/scottnarmstrong/FPP-fluctuations.git'

1
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:28:51</summary>

````text
<current_time_reminder>It is 2026-12-13 05:28:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:28:56*

````text
exec
store("ffrace",`async()=>await eval(load("ff"))(\`set -e
git fetch -q origin main
test -z "$(git status --porcelain)"
test "$(git rev-list --count origin/main..HEAD)" = 1
git diff --quiet HEAD^ HEAD -- . ':(exclude)research/'
git merge-base --is-ancestor HEAD^ origin/main
git diff --quiet HEAD^ origin/main -- research/
git log --oneline -1 origin/main
git rebase origin/main
git push origin HEAD:main
git fetch -q origin main && git merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status -sb\`)`)
await eval(load("ffrace"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

1764b85 land: FREEZE-LAT
Rebasing (1/1)                                                                                Successfully rebased and updated refs/heads/main.
To https://github.com/scottnarmstrong/FPP-fluctuations.git
 ! [rejected]        HEAD -> main (fetch first)
error: failed to push some refs to 'https://github.com/scottnarmstrong/FPP-fluctuations.git'
hint: Updates were rejected because the remote contains work that you do
hint: not have locally. This is usually caused by another repository pushing
hint: to the same ref. You may want to first integrate the remote changes
hint: (e.g., 'git pull ...') before pushing again.
hint: See the 'Note about fast-forwards' in 'git push --help' for details.

1
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:28:57</summary>

````text
<current_time_reminder>It is 2026-12-13 05:28:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:28:59*

````text
exec
await eval(load("ffrace"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.1 seconds
Output:

5d4a748 HQ: status refresh 05:28 UTC
Rebasing (1/1)                                                                                Successfully rebased and updated refs/heads/main.
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   5d4a748..9a8d620  HEAD -> main
9a8d62061592d02ec2953ca38a17c3cd85068a25
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:29:03</summary>

````text
<current_time_reminder>It is 2026-12-13 05:29:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:29:08*

````text
send_message_to_user_async
{"message":"I pushed [Near ties and disjoint crossings](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T052836Z/ties.pdf) to `main` in [9a8d620](https://github.com/scottnarmstrong/FPP-fluctuations/commit/9a8d62061592d02ec2953ca38a17c3cd85068a25). The proposed proof gives a power bound on the chance that passage time lands in any short interval at the intrinsic scale. It also shows that, with high probability, every pair of nearly optimal paths shares an edge in a prescribed interior slab. This includes atomic useful laws. It still leaves the value of the exponent open. The PDF, TeX and hash manifest have pending Bitcoin receipts."}
````
<details><summary>Output</summary>

````text
{"accepted":true}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:29:08</summary>

````text
<current_time_reminder>It is 2026-12-13 05:29:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:29:37*

````text
exec
await eval(load("epfile"))('checks/ties-check.md',String.raw`2026-12-13 05:29 ties v1. Checks performed by assistant only, user requested no other reviewers. U uses useful, regularity Prop 3.1 end-point lower and Cor 2.2 W ratio <1 power, profiles Lemma 2.1 upper, intrinsic negative trial, crowding Lemma 4.2 mass. No Brownian comparison. Read Elboim arXiv:2406.10971 abstract via web. 
1. Sparse comparison: box with vertical edges on end faces omitted contains all relevant test crossings. Full-plane BK on actual pieces despite backtracking. Variation and negative costs ≤B m because one product over ((−A/Q_l+b|P|/W_l)_+), integration BK with disjoint edge witnesses. Uniform exponential growth allows summation over all arrays. Restricted test is conditional, depends only on box weights. 
2. Perturbation lowers every weight via successive coordinate conditioning and monotone quantile, decreasing event probability p>0 by caps and k fixed negative middle pieces. Deterministic maximum number of disjoint boxes N0, mark θ=m^{-γ}/sqrt N0. Cost χ²≤e^(m^{-2γ}/p)−1, conditional chance of at least one successful improvement except e^-m^c; mθ→∞ by W_s/W_l≤Cm^{1−η}. Improve simple piece even if excursions by cheaper crossing, concatenate and erase loops. d0≤Q_s/(20√m), Q_l≥Q_s/√(2m) enough to cross threshold. Density bound after grid randomization by mixture convexity. 
3. Path control for arbitrary endpoints and orientations uses outer anchors in \ell tangent with shifts ≤O(W_s) and Lemma 2.1 of intrinsic, regularity Prop3.1. No need lower slope bound except shape hypotheses already proved. Uniform coarse cost on all visits by lower tests, small movement M length inverse via |P|≤C H Q_n Q_s+C log² M Q_s². Thus if two separated paths, one entire band inside small core, other avoids resampling box even including subsequent visits. Conditional Z cost avoiding all edges there. Choice after union bound over polynomial many deterministic bands can be eliminated, even when gate price arbitrary exterior. 
4. Near-minimizers varying pairs: fractional covers determined on disjoint early and late bands outside center. If a pair of vertices lies on the two sandwich crossings of two paths, between this pair both path portions are near-optimal for their own shared vertices; conditional bad-pair mass bounded via Lemma 4.1 on single global control event. Good portions of products disjoint after H separation, same K independent of r. Independent height close by averaging enlarged window and union. 
5. Edge-disjoint alignment Lemma 6.1 elementary exact coordinate splitting for any fixed path pair relation. After splitting can drop edge-disjointness. Use only deterministic constraints total cost and diameter on ALL visits (not conditional properties). First hit arrays bound entropy. Most subpieces between last left and first right have near optimal costs for their own endpoints, via simultaneous replacement even if other portions return. Same array covers both endpoint pairs and all visits since original relation specifies joint small diameter. Independent short-strip event in both copies has probability tending to zero uniformly; hence exponential in m. 
6. Final competition corollary: H=n^{η/2} ensures H W≤C n via growth bound. No-return excludes any competing path prefix visiting later slab. Replacing prefix and erasing loops creates no edges. 
7. PDF built 12 pages, clean LaTeX log, inspected front and sparse comparison page. Snapshot checks/ties-v1.* no missing/duplicate labels.` ,">")
await eval(load("epfile"))('checks/stamps.md',`05:28:36 submitted ties-v1 load('otsties') all four pending. Added 42nd pair to main commit 9a8d620. Git push race recovery after ffpush returns rejected: await eval(load("ffrace"))() verifies no overlap and rebases our unpushed 1 commit then pushes, no force.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:29:37</summary>

````text
<current_time_reminder>It is 2026-12-13 05:29:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:29:40*

````text
exec
text((await tools.clock__curr_time({})).current_time);text(load("ffpush"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:29:40 UTC
async(message)=>{if(!/^[A-Za-z0-9.,() /+-]+$/.test(message))throw Error(message); await eval(load("ff"))(`set -eu
[ "$(git branch --show-current)" = main ]
test -z "$(git status --porcelain -- . ':(exclude)research/')"
git fetch -q origin main
git diff --quiet HEAD origin/main -- research/ || { echo upstream-research-changed; exit 1; }
git merge --ff-only origin/main --quiet
git add -- research/
git diff --cached --stat | tail -7
git diff --cached --check -- research/GUIDE.md research/README.md research/verify.py research/index.json
git commit --quiet -m "${message}" -- research/
git push origin HEAD:main
git fetch -q origin main
git merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status --short --branch`)}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:29:40</summary>

````text
<current_time_reminder>It is 2026-12-13 05:29:40 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:30:00</summary>

**Formalizing annular forcing**

</details>

*Tool call — 2026-12-13 05:30:08*

````text
exec
await eval(load("epfile"))('checks/merging.md',String.raw`
05:30 ties v1 complete. Main program. Set L=n^.96, M=N/L=n^.06, N=n^1.02 (or adjust exponents). N independent strip kernels length L (M copies) composed exactly via directed graph; corrections polylog per join. gap h≈W_L, c-integrated response R_h for all compact deterministic groups with min gap ≥W_n n^-a and diameter ≤W_n n^a, terminal flat p or p+x/Q_n. Prove common constant κ(L,t) up to n^-θ with power. Need weighted lag φ(c) smooth variation n^{-c} at local scale, represents ∂gap E min with approx heat ∂_c^2 for all boundary data. Then NO NEED full W1 CLT, replace actual gaps by Gaussian increments sequentially, heat Taylor interpolation using min functional and additive independent Gaussian crossing gap. Compare smooth pressure directly with Profiles criterion. Smooth by independent lag noise per gap at end (tiny), total polynomial errors if coarse K-grid. Need same κ for tilts in window; at L scale their change tiny, screen over annuli erases exterior. Need coefficient >0 lower (outward J or stationary flat roughness contradiction if all degenerate).
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:30:08</summary>

````text
<current_time_reminder>It is 2026-12-13 05:30:08 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:30:31</summary>

**Setting up the split coupling**

**Checking profile moduli**

</details>

*Tool call — 2026-12-13 05:30:35*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:30:35 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:30:35</summary>

````text
<current_time_reminder>It is 2026-12-13 05:30:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:30:44*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:30:44 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:30:44</summary>

````text
<current_time_reminder>It is 2026-12-13 05:30:44 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:30:57</summary>

**Checking the tail inequality**

</details>

*Tool call — 2026-12-13 05:30:57*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:30:57 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:30:57</summary>

````text
<current_time_reminder>It is 2026-12-13 05:30:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:31:10*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:31:10 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:31:10</summary>

````text
<current_time_reminder>It is 2026-12-13 05:31:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:31:18*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:31:18 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:31:18</summary>

````text
<current_time_reminder>It is 2026-12-13 05:31:18 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:31:30</summary>

**Defining arbitrary-endpoint block crossings**

</details>

*Tool call — 2026-12-13 05:31:31*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 05:31:31 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:31:31</summary>

````text
<current_time_reminder>It is 2026-12-13 05:31:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:31:51</summary>

**Defining H_i and F_i**

**Defining partial arrivals**

</details>

*Tool call — 2026-12-13 05:31:51*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:31:51 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:31:51</summary>

````text
<current_time_reminder>It is 2026-12-13 05:31:51 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:32:04</summary>

**Defining conditional core event**

</details>

*Tool call — 2026-12-13 05:32:04*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:32:04 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:32:04</summary>

````text
<current_time_reminder>It is 2026-12-13 05:32:04 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:32:23</summary>

**Resampling local box conditionally**

**Refining box-radius control**

</details>

*Tool call — 2026-12-13 05:32:23*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:32:23 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:32:23</summary>

````text
<current_time_reminder>It is 2026-12-13 05:32:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:32:28*

````text
exec
await eval(load("ep"))("sed -n '275,336p' regularity.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

 C v^2(r^{1/10}+\sqrt{|x|})
\end{equation}
outside probability~$e^{-v}$, by~\eqref{prior}, \eqref{shift}, \eqref{time}. We use also the connection bound of~\cite[Section~2]{int}. From an anchor to every vertex in a square of side~$\theta_0 a$ directly ahead at time~$a$, $0<a\le1$, the reduced costs are at most
\begin{equation}\label{connection}
 C a^{1/10} v^2
\end{equation}
outside probability~$C e^{-v}$ for~$v\ge1$, for~$m$ sufficiently large depending on~$a$. The same holds for connections to a later anchor. Here~$\theta_0>0$ is a fixed small constant. The change to~$\ell_t$ from the central secant used in that estimate costs at most~$C a+O(1/Q_m)$ on these connections. Recall that~\eqref{connection} follows by using the nested dyadic squares and~\eqref{pointtest} at parameter~$v+C_1(j+1)$ for the~$O(4^{j+1})$ pairs at depth~$j$. For strip costs between two faces use also~\eqref{free}, at an extra failure probability tending to zero. For any fixed bounded positive~$a>1$ the same conclusion with a changed constant follows either by subdivision or by taking length~$[am]$ as reference and using~\eqref{scaleexp}.

\begin{lemma}\label{local}
Take a large fixed~$D$, set~$a=D^{4/5}$, and choose~$m$ sufficiently large depending on~$D$. Partition the scaled plane into cells of a fixed small side~$\theta_1>0$. For any starting cell, consider all pairs with first point there and displacement satisfying~$|r|\le1$, $|x|\le D+1$. Except with probability~$\le C\exp(-c_1 D^{c_2})$, all the free costs for those displacements are at least~$-a/2$ in reduced units. When~$|x|\ge D$ or~$r=-1$ they are at least~$20a$.
\end{lemma}

\begin{proof}
Cover both endpoint cells by squares as in~\eqref{connection}, using anchors two units before and after the respective squares. The possible second points use~$O(D)$ cells, and the number of anchors per cell is bounded by an absolute constant. By triangle inequality and the connection estimates, all the costs are bounded below by the reduced norm of the anchor displacement minus~$C v^2(1+\sqrt D)$, using~\eqref{pointtest}. Indeed the anchor time lies between~$2$ and~$6$ and the transverse displacement changes by~$O(1)$. For fixed~$D$ all slopes in these comparisons lie in the needed neighborhood for large~$m$. Take~$v=D^{1/10}$. The error is then~$O(D^{7/10})$, and the anchor norm after reduction is nonnegative, at least~$c_1 D^{p_0}$ for~$|x|\ge D$. The failure probability is as stated by a union bound. Finally if~$r=-1$, nonnegativity of the raw costs gives a reduced lower bound of~$(mg(t)-C(D+1)W_m)/Q_m$, tending uniformly to infinity by~\eqref{power}. This proves the lemma.
\end{proof}

\begin{proof}[Proof of Proposition~\ref{low}]
It suffices to treat a self-avoiding path witnessing failure. Fix a large~$D$ as in Lemma~\ref{local}, then take~$m=\lfloor s/k\rfloor$ at least a sufficiently large fixed~$m_0$. Cut the path successively at the first of the following from the las
… [4453 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:32:28</summary>

````text
<current_time_reminder>It is 2026-12-13 05:32:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:32:48</summary>

**Defining the fast-path event**

</details>

*Tool call — 2026-12-13 05:32:48*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:32:48 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:32:48</summary>

````text
<current_time_reminder>It is 2026-12-13 05:32:48 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:33:02</summary>

**Choosing the core width**

</details>

*Tool call — 2026-12-13 05:33:24*

````text
exec
await eval(load("epfile"))('checks/merging.md',String.raw`
05:33 BREAKTHROUGH universal single portal event in independent composed layers at any scale including L itself. Pick k large FIXED, r=ks (force length, one or multiple base layers of length L; for r=L use k pieces within). Candidate spacetime region R0=[start,start+r]×[center±D k W_s] on line t, D large. Shape R>=r with W_R≈k W_s, Q_R≈√k Q_s so forcing H≈k Q_s≫Q_R. At large r. Define F(h) probability of any forward subpath (legal within layers with free endpoints, possibly backtracking within a layer) staying in R0 with reduced cost ≤−h. At h=c k Q_s, F≥e^-Ck by repeated central trials (free-to-layer transfer small, handle k not dividing layer by independent chains, confine by Ties). At h=B k Q_s with B large F≤e^-ck via regularity Prop 3.1 proof cut into pieces m=s, allowing any starting cell, displacement x≤r, costs ≥c j Q_s−C k Q_s, also controls TV j D0 W_s. In particular P(any path starting in R0 leaving transverse distance D k W_s with negative cost) ≤e^-C'k with C' arbitrary by D. Uniform log F scale bounded between e^-C''k and e^-ck for h∈[B,2B]k Q_s via more repetitions. Choose h∈[B,2B] and small ε fixed so [F(h−ε k Q_s)]²≪F(h) exponentially by pigeonhole. Upper even for arbitrary paths with endpoints in R0 and no restriction on transverse span: short spans contained in union of O(1) translates of R0 same horizontal interval, long spans negligible by previous bound. Need same F for vertical integer translations (use rounding center by integer). Thus conditional on E=fast internal segment, with high probability NO TWO edge-disjoint such unrestricted through-endpoints paths at h−ε k Q_s by BK. 
Couple E by monotone conditional change inside R0 alone. New H* actual maximum saving over legal paths with endpoints in R0 (allow exits), ≥h. For any previous anchor trajectory near contact at p some order R before box, old arrival D(v) and continuation V(v) at every v in box within ±C Q_R of calibrated via anchors at p,q (q order R beyond box) using upper caps. Also assume competitors near-optimal if needed. Then new paths via p, upper connectors to actual H* segment, tail via q save H*−C Q_R. New optimum ≥U−H*−C Q_R by splitting at first and last visits to changed box and old prefix/suffix bounds. Hence p still qualifies as near contact at C Q_R and every such near-optimal passage must hit witnessed fast segment (edge sharing via BK because both savings ≥h−ε k Q_s). Two strict colors later cannot be disjoint across forced block, so charge to LAST CONTACT. Works for single endpoint portal by monotone resampling. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:33:24</summary>

````text
<current_time_reminder>It is 2026-12-13 05:33:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:33:39*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:33:39 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:33:39</summary>

````text
<current_time_reminder>It is 2026-12-13 05:33:39 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:33:51</summary>

**Calibrate two channel gains**

</details>

*Tool call — 2026-12-13 05:33:51*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 05:33:51 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:33:51</summary>

````text
<current_time_reminder>It is 2026-12-13 05:33:51 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:34:00</summary>

**Choosing candidate portal annuli**

</details>

*Tool call — 2026-12-13 05:34:00*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:34:00 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:34:00</summary>

````text
<current_time_reminder>It is 2026-12-13 05:34:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:34:07*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:34:07 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:34:07</summary>

````text
<current_time_reminder>It is 2026-12-13 05:34:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:34:20*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:34:20 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:34:20</summary>

````text
<current_time_reminder>It is 2026-12-13 05:34:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:34:38</summary>

**Formalizing annulus surgery**

</details>

*Tool call — 2026-12-13 05:34:38*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:34:38 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:34:38</summary>

````text
<current_time_reminder>It is 2026-12-13 05:34:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:34:46*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:34:46 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:34:46</summary>

````text
<current_time_reminder>It is 2026-12-13 05:34:46 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 05:34:51 UTC

The new draft’s last corollary gives a useful consequence for two competing starts. If their paths stay disjoint through a later slab, then each path must have a definite cost advantage over its rival earlier on. I’m testing whether that advantage survives changes to the environment farther away.

*Tool call — 2026-12-13 05:34:57*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:34:57 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:34:57</summary>

````text
<current_time_reminder>It is 2026-12-13 05:34:57 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:35:17</summary>

**Setting layer widths**

</details>

*Tool call — 2026-12-13 05:35:17*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:35:17 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:35:17</summary>

````text
<current_time_reminder>It is 2026-12-13 05:35:17 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:35:32</summary>

**Controlling partial-cost variation**

</details>

*Tool call — 2026-12-13 05:35:32*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 05:35:33 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:35:33</summary>

````text
<current_time_reminder>It is 2026-12-13 05:35:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:35:44*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:35:44 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:35:44</summary>

````text
<current_time_reminder>It is 2026-12-13 05:35:44 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:35:58</summary>

**Constructing the annulus field**

</details>

*Tool call — 2026-12-13 05:35:58*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:35:58 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:35:58</summary>

````text
<current_time_reminder>It is 2026-12-13 05:35:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:36:09*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:36:09 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:36:09</summary>

````text
<current_time_reminder>It is 2026-12-13 05:36:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:36:20*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:36:20 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:36:20</summary>

````text
<current_time_reminder>It is 2026-12-13 05:36:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:36:43</summary>

**Formalizing valid-swap coupling**

</details>

*Tool call — 2026-12-13 05:36:43*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:36:43 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:36:43</summary>

````text
<current_time_reminder>It is 2026-12-13 05:36:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:37:00</summary>

**Developing annulus switching coupling**

</details>

*Tool call — 2026-12-13 05:37:00*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:37:00 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:37:00</summary>

````text
<current_time_reminder>It is 2026-12-13 05:37:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:37:07*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:37:07 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:37:07</summary>

````text
<current_time_reminder>It is 2026-12-13 05:37:07 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:37:22</summary>

**Analyzing conditional integral bounds**

</details>

*Tool call — 2026-12-13 05:37:23*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:37:23 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:37:23</summary>

````text
<current_time_reminder>It is 2026-12-13 05:37:23 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:37:35</summary>

**Formulating collar coupling**

</details>

*Tool call — 2026-12-13 05:37:35*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:37:35 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:37:35</summary>

````text
<current_time_reminder>It is 2026-12-13 05:37:35 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:37:52</summary>

**Testing separate channel coupling**

</details>

*Tool call — 2026-12-13 05:37:52*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:37:52 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:37:52</summary>

````text
<current_time_reminder>It is 2026-12-13 05:37:52 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:38:05</summary>

**Defining truncated-tube marks**

</details>

*Tool call — 2026-12-13 05:38:05*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:38:05 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:38:05</summary>

````text
<current_time_reminder>It is 2026-12-13 05:38:05 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 05:38:10 UTC

I’m working on the next step after that separation estimate. The idea is to change the weights in a short section so that each incoming route passes through its own prescribed region. The delicate part is keeping the gains balanced. Otherwise both starts can choose the same region and join too early.

*Tool call — 2026-12-13 05:38:19*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:38:19 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:38:19</summary>

````text
<current_time_reminder>It is 2026-12-13 05:38:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:38:30*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:38:30 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:38:30</summary>

````text
<current_time_reminder>It is 2026-12-13 05:38:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:38:43*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 05:38:43 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:38:43</summary>

````text
<current_time_reminder>It is 2026-12-13 05:38:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:38:53*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:38:53 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:38:53</summary>

````text
<current_time_reminder>It is 2026-12-13 05:38:53 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:39:19</summary>

**Developing first-success bound**

**Formalizing weighted trial bound**

**Partitioning weighted count slabs**

</details>

*Tool call — 2026-12-13 05:39:20*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:39:20 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:39:20</summary>

````text
<current_time_reminder>It is 2026-12-13 05:39:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:39:27*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:39:27 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:39:27</summary>

````text
<current_time_reminder>It is 2026-12-13 05:39:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:40:22*

````text
exec
await eval(load("epfile"))('checks/merging.md',String.raw`
05:39 MAIN IIC SOLUTION PLAN. Sample iid pair conditional two fixed potential branch cells p,p' (same layer spacing L, different centers aligned by integer translation and layer translation). Directed layers K. Each has event Y(first merge at that cell, actual geodesics) indicator, signed X response mark Δ_i/h integrated dc near contact. Let Λ=Y+∫|d_i|/h; observable x=X/Λ,y=Y/Λ bounded. Compare aggregate E X1 E Y2−E Y1 E X2 via swapping INNER TIME SLABS between two samples at first successful dyadic annulus, exact cancellation. Need lag integral and local fields incl auxiliary fresh K coupling considered. Work positive integrand measure Λ1Λ2, marks preserved under annular forcing, and exchanged under swapping. 
NESTED ANNULI on time (all heights). Test at radius r. Conditions A_j for future (inner) slabs: all dyadic subslabs deeper than annulus j, in both samples, obey energy/roughness/speed tests relative to candidate center, threshold grows (r/r')^a, checked separately on each subslab. Invariant under swapping entire slabs among samples at ANY deeper annular boundary. Altering a later good annulus k preserves status of A_j if radii spacing factor big enough: both old and new energies bounded by constants below threshold. Conditions B_j for success/opportunity measurable from outer histories through current annulus only; no deeper data. Good opportunity = A_j B_j. Success G_j = A_j times annulus + exterior test verifying compatibility for both pairings after swapping inside, independent of all deeper data. Require G_j itself invariant under current inner swap, by definition testing both pairings and A. Earlier G_j unchanged under swaps at later k by above. Thus swap at first G is literal product-law involution interchanging Λ,X,Y at p,p', including shared-time auxiliaries; can choose cut in middle of annulus. External smooth lag weight φ must be evaluated using c* approximated at outer cut within o(Q_n), invariant swap. 
Forcing of a good annulus k: given any two environments with marks, A_k B_k, can resample only annulus k (possibly monotone inside tiny boxes, keep rest) at conditional probability ≥p>0 producing SUCCESS G_k, preserving individual marks, preserving eligibility and G_j status at all earlier j. Use conditional domination rather than exact probability: new measure ≤p^-1 ordinary, preserve positive weights (or comparable). This gives exponential failure under marks via geometric counting. Let l_k=# earlier good opportunities. Then E Λ1Λ2∑_k b^{l_k}1(good, no success up to k) ≤p^-1 E Λ1Λ2 1(at least one success) b^{l_first} . If T=total opportunities before first success, sum=(b^T−1)/(b−1); choose b−1<p/2 ⇒ E Λ1Λ2 b^T ≤2E Λ1Λ2. Thus power failure since ≥c log M opportunities whp by simultaneous typical-annuli over all candidates using independent tests incl Ties and union bound across poly many centers. 
Portal construction: choose outer entrance time −r and exits +r. At opportunity two old paths through candidate have arrival advantage ≥aQ_r, separated by aW_r on both sides of annulus incoming from Ties. Inner cut at −λr with *fixed λ small*. Old arrivals there may be different, preserving old marks via a gate further inside attached near old arm so relevant continuations unchanged exactly on old tiny center, via Ties shared edges. Need ensure B_k independent inner: use Ties at annulus portion before unknown deeper with terminal restricted small center window approximating future mark. Thus all near-optimal routes to center from perturbed old gates go through same vertex in inner buffer. Common outgoing analog reversed. 
Synchronized strongly rewarded tracks over annulus connect *old* entering A,B positions at outer times to old positions at inner times, linearly via a prescribed common standardized spacing pair at mid-time where swapping occurs. Interpolate separately for each channel in each sample, separation ≥aW_r throughout. Single outgoing track at later time same idea. Tracks force rank-one: every optimizing route passes through its channel at both ends within small tolerance, no switching, gain tuned to leave competitive scales. At cut need exact agreement of inner effect despite outer perturbations. Use matching tracks around seam to force crossings near common portals, then Ties property (in inner part of G test) makes inner portions coalesce before actual inner boundary, giving exact preservation of profiles modulo constants. Inner transfer only for A,B individually, relative shifts absorbed by lag c. 
Construction via K large fixed slots length Δ=r/K each, polylog K W_Δ << W_r. For each channel center interpolated at slot middle, on length Δ/3 force cheap crossing saving H Q_Δ, H=(log K)^P large, via monotone conditioning. New savings any path within slot hitting box ≤B Q_Δ with B=(log K)^D via tail and conditional union. Sequentially choose either such strength or even stronger H'>B, keep actual cumulative channel costs at checkpoints balanced (ramp to prespecified end offsets to tune within margin aQ_r with error polylog K Q_Δ=o(Q_r)). Anchors on each slot boundary track. Cumulative cost J_j through chosen channel from prescribed anchor to checkpoint j, constrained to that channel space. Increment between −C B Q_Δ and −H/2 Q_Δ, via old field good and telescoping. Any subpath on channel between two visits has cost ≥J_end−J_start−C B Q_Δ by appending optimal path and cheap anchor connectors (skip adjacent slots). Thus errors accumulate only per switch/exit. Off-channel portions use old lower tests. Missing constant fraction of slots costs ≫Q_r, jumping between separated tracks in short time costs ≫Q_r via uniform scaled modulus. Thus all competitive paths shadow one channel, enter and exit at prescribed position to arbitrary tolerance. Need independence probabilities under conditioning high H by unconditioned event P(force)≥e^−polylog K, failure for huge B after conditioning e^−B^a; outside remains 
… [45 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:40:22</summary>

````text
<current_time_reminder>It is 2026-12-13 05:40:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:40:25*

````text
exec
await eval(load("ep"))("curl -fsS https://mempool.space/api/blocks/tip/height; echo; ls -l checks/merging.md; git -C /home/scott/FPP-fluctuations status -sb")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

979926
-rw-r-----+ 1 scott scott 19009 Dec 13 05:40 checks/merging.md
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:40:26</summary>

````text
<current_time_reminder>It is 2026-12-13 05:40:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:40:28*

````text
exec
for(let name of ["otsmic","otsprof","otsrec","otsdirn","otscrd","otsties"])await eval(load("otscheck"))(load(name))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 7.1 seconds
Output:

{"chunk_id":"ebd0ff","wall_time_seconds":1.003641638,"session_id":82549,"original_token_count":0,"output":""}
{"chunk_id":"646642","wall_time_seconds":1.001344799,"session_id":24007,"original_token_count":0,"output":""}
{"chunk_id":"706316","wall_time_seconds":1.003581506,"session_id":29405,"original_token_count":0,"output":""}
{"chunk_id":"3fe265","wall_time_seconds":1.001185029,"session_id":40238,"original_token_count":0,"output":""}
{"chunk_id":"75f78e","wall_time_seconds":1.000935271,"session_id":96319,"original_token_count":0,"output":""}
{"chunk_id":"5cbdf8","wall_time_seconds":1.001314982,"session_id":51810,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:40:36</summary>

````text
<current_time_reminder>It is 2026-12-13 05:40:36 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:40:36</summary>

````text
<command_sessions>running 51810 96319 | exited; poll to collect 24007 29405 40238 82549</command_sessions>
````

</details>

*Tool call — 2026-12-13 05:40:38*

````text
exec
await eval(load("pollcert"))([82549,24007,29405,40238,96319,51810])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"498e59","wall_time_seconds":0.00001084,"exit_code":0,"original_token_count":318,"output":"Warning: truncated output (original token count: 318)\nTotal output lines: 27\n\nGot 1 attestation(s) from https://bob.btc.calendar.opentimestamps.org\nGot 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\n{\n \"checked_at_utc\": \"2026-12-13T05:40…63 tokens truncated…dar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 979926,\n  \"https://mempool.space/api\": 979926\n }\n}\n979920 2026-12-13T05:08:39+00:00 000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32\n"}
{"chunk_id":"44f6ed","wall_time_seconds":0.000009839,"exit_code":0,"original_token_count":318,"output":"Warning: truncated output (original token count: 318)\nTotal output lines: 27\n\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nGot 1 attestation(s) from https://bob.btc.calendar.opentimestamps.org\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nGot 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\n{\n \"checked_at_utc\": \"2026-12-13T05:40…63 tokens truncated…pentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 979926,\n  \"https://mempool.space/api\": 979926\n }\n}\n979920 2026-12-13T05:08:39+00:00 000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32\n"}
{"chunk_id":"9f7c67","wall_time_seconds":0.000006271,"exit_code":0,"original_token_count":327,"output":"Warning: truncated output (original token count: 327)\nTotal output lines: 28\n\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nGot 1 attestation(s) from https://bob.btc.calendar.opentimestamps.org\nGot 1 attestation(s) from https://alice.btc.calendar.opentimestamp
… [4530 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:40:38</summary>

````text
<current_time_reminder>It is 2026-12-13 05:40:38 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:40:38</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 05:40:42*

````text
exec
for(let name of ["otsmic","otsprof","otsrec","otsdirn","otscrd"])await eval(load("otszip"))(load(name))
await eval(load("registrysync"))();await eval(load("ffpush"))("Record Bitcoin block 979920 for thirteen manuscript versions")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.7 seconds
Output:

timestamps/20261213T040629Z-microscopic-v1.zip 358304 13

timestamps/20261213T042020Z-profiles-v1.zip 369889 13

timestamps/20261213T042706Z-recovered-v1.zip 3496451 61

timestamps/20261213T044444Z-directions-v1.zip 288370 13

timestamps/20261213T050134Z-crowding-v1.zip 331939 13

42 versions, 11 batches, 41 direct confirmations
42 PDF and TeX pairs checked. 41 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
42 PDF and TeX pairs checked. 41 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M README.md
 M SHA256SUMS
 M archive/20261213T040629Z/SHA256SUMS.ots
 M archive/20261213T040629Z/microscopic.pdf.ots
 M archive/20261213T040629Z/microscopic.tex.ots
 M archive/20261213T040629Z/report.json
 M archive/20261213T042020Z/SHA256SUMS.ots
 M archive/20261213T042020Z/profiles.pdf.ots
 M archive/20261213T042020Z/profiles.tex.ots
 M archive/20261213T042020Z/report.json
 M archive/20261213T042706Z/SHA256SUMS.ots
 M archive/20261213T042706Z/aperture-v1.pdf.ots
 M archive/20261213T042706Z/aperture-v1.tex.ots
 M archive/20261213T042706Z/corridors-v1.pdf.ots
 M archive/20261213T042706Z/corridors-v1.tex.ots
 M archive/20261213T042706Z/growth-v1.pdf.ots
 M archive/20261213T042706Z/growth-v1.tex.ots
 M archive/20261213T042706Z/lattice-v1.pdf.ots
 M archive/20261213T042706Z/lattice-v1.tex.ots
 M archive/20261213T042706Z/outward-v1.pdf.ots
 M archive/20261213T042706Z/outward-v1.tex.ots
 M archive/20261213T042706Z/report.json
 M archive/20261213T042706Z/rotations-v1.pdf.ots
 M archive/20261213T042706Z/rotations-v1.tex.ots
 M archive/20261213T042706Z/scales-v1.pdf.ots
 M archive/20261213T042706Z/scales-v1.tex.ots
 M archive/20261213T042706Z/separating-v1.pdf.ots
 M archive/20261213T042706Z/separating-v1.tex.ots
 M archive/20261213T042706Z/shears-v1.pdf.ots
 M archive/20261213T042706Z/shears-v1.tex.ots
 M archive/20261213T044444Z/SHA256SUMS.ots
 M archive/20261213T044444Z/directions.pdf.ots
 M archive/20261213T044444Z/directions.tex.ots
 M archive/20261213T044444Z/report.json
 M archive/20261213T050134Z/SHA256SUMS.ots
 M archive/20261213T050134Z/crowding.pdf.ots
 M archive/20261213T050134Z/crowding.tex.ots
 M archive/20261213T050134Z/report.json
 M archive/20261213T052836Z/report.json
 M index.json

 research/archive/20261213T050134Z/SHA256SUMS.ots   | Bin 910 -> 1876 bytes
 research/archive/20261213T050134Z/crowding.pdf.ots | Bin 910 -> 1876 bytes
 research/archive/20261213T050134Z/crowding.tex.ots | Bin 875 -> 1841 bytes
 research/archive/20261213T050134Z/report.json      |  38 ++++--
 research/archive/20261213T052836Z/report.json      |   2 +-
 research/index.json                                | 101 +++++++++++-----
 40 files changed, 335 insertions(+), 170 deletions(
… [329 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:40:45</summary>

````text
<current_time_reminder>It is 2026-12-13 05:40:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:40:48*

````text
exec
await eval(load("ffrace"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.9 seconds
Output:

70609ef HQ: status refresh 05:40 UTC
Rebasing (1/1)                                                                                Successfully rebased and updated refs/heads/main.
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   70609ef..46410ab  HEAD -> main
46410ab89a2facedacfc2453d441070244304b7c
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:40:51</summary>

````text
<current_time_reminder>It is 2026-12-13 05:40:51 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 05:41:05 UTC

Thirteen more PDF versions now have verified receipts from block 979920. I pushed them in [46410ab](https://github.com/scottnarmstrong/FPP-fluctuations/commit/46410ab89a2facedacfc2453d441070244304b7c). The archive has direct Bitcoin proofs for 41 of 42 versions. Only the newest draft is still pending.

*Tool call — 2026-12-13 05:41:14*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:41:14 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:41:14</summary>

````text
<current_time_reminder>It is 2026-12-13 05:41:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:41:22*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:41:22 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:41:22</summary>

````text
<current_time_reminder>It is 2026-12-13 05:41:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:41:36*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:41:36 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:41:36</summary>

````text
<current_time_reminder>It is 2026-12-13 05:41:36 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:41:48</summary>

**Deriving the shifted lag**

</details>

*Tool call — 2026-12-13 05:41:48*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:41:48 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:41:48</summary>

````text
<current_time_reminder>It is 2026-12-13 05:41:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:42:01*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:42:01 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:42:01</summary>

````text
<current_time_reminder>It is 2026-12-13 05:42:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:42:11*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:42:11 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:42:11</summary>

````text
<current_time_reminder>It is 2026-12-13 05:42:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:42:18*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:42:18 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:42:18</summary>

````text
<current_time_reminder>It is 2026-12-13 05:42:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:42:29*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:42:29 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:42:29</summary>

````text
<current_time_reminder>It is 2026-12-13 05:42:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:42:39*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:42:39 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:42:39</summary>

````text
<current_time_reminder>It is 2026-12-13 05:42:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:42:47*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:42:47 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:42:47</summary>

````text
<current_time_reminder>It is 2026-12-13 05:42:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:43:14*

````text
exec
await eval(load("epfile"))('checks/merging.md',String.raw`
05:42 improvements. Multiple tilts q=p+x/Q_n at long N=n^1.02 (average N anywhere [M,2M] for pressure, error n/N Q_N≪Q_n by ratio; can choose N multiple L by composing final residual length [L,2L)). F^q centered q-reduction. At lag c insert gap h translating A down. At seam i assign split by D_i^A−D_i^B < c+(q−p)h BUT charge actual lag c. Then in p-reduced coordinates (A start offsets +(q−p)y; terminal −(q−p)y) both assignment and comparison have same lag b=c+(q−p)h after extracting constant −(q−p)h from both, so exact local Δ mark common for all q. Initial separated support no assignment error, terminal artificial bias changes E integral only O(((q−p)h)^2/h)=O(W_L/W_n) since only |c−U_A+U_B|≤ |(q−p)h| and charge ≤same. 
MAJOR SIMPLIFICATION total contact mass only need M^ε any ε to beat exponential mixing M^−θ. At any candidate mark p (local layer K motion at i, lag integrated ∫ normalized support ≤log^C M, see below), on global good event take ONE typical annulus radius r∈[M^{ε/8}L,M^{ε/4}L] ensuring Ties margin ≥a Q_r at past entrance for both A,B disjoint arms, no endpoint regions and regularity. Can MONOTONE force true merger of actual optimal A,B within this annulus at cost c_ε>0 by forcing one small box just ahead of p, at radius τ r with τ tiny fixed. Make all its crossings very cheap (Ties), enough to require both global optimal paths pass through that tiny box. Before reaching it they must still be separated in earlier band via Ties margin for near-opt arms because normalized cost to reach any vertex of tiny box from center differs by o_τ(Q_r), so prefixes are old near-optimal for original endpoints, intersect prescribed arms by Ties. Likewise continuations from last visit to box become near-minimizers for common terminal V when starting from fixed intermediate point near p and must share edges in [i+r/2,i+r] by Ties in reverse. No need BK single portal. Simpler directed version force one fresh short independent subband between i±τr and endpoints inside box, paths at adjacent gates close by outer estimates; overshoot localized by controlling H* on discounted box via rare tail by conditional. Then true merger p' within O(r) time, O(W_r) space, summing over p gives M^ε. Also if mark late ≥N/2, charge to actual late merger whose probability small via overlap Thm B for nearly same starts (all within W_n≪W_N so near-opt by profiles initial increments), weighted power. Very late near terminal time within M^ε layers bound directly per i via lag support (no heights) times small probability; initial near marks impossible separated starts. Thus choose mixing opportunity parameters at fixed powers first then arbitrary ε tiny for total mass and endpoints. 
`)
await eval(load("epfile"))('checks/stamps.md',`05:40:40 Bitcoin block 979920 (05:08:39 UTC) verified for 13 new pairs including recovered, so 41/42 direct receipts complete, pushed 46410ab. Pending only otsties last 05:40 transaction 825f11bd7c92a74dc5a4c895638c499a739ff55925a1b36d82b5d2b06ea19b96.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:43:14</summary>

````text
<current_time_reminder>It is 2026-12-13 05:43:14 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:43:30</summary>

**Formalizing local d_i localization**

</details>

*Tool call — 2026-12-13 05:43:30*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:43:30 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:43:30</summary>

````text
<current_time_reminder>It is 2026-12-13 05:43:30 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:43:42</summary>

**Defining global near-optimal events**

</details>

*Tool call — 2026-12-13 05:43:43*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:43:43 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:43:43</summary>

````text
<current_time_reminder>It is 2026-12-13 05:43:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:43:54*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:43:54 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:43:54</summary>

````text
<current_time_reminder>It is 2026-12-13 05:43:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:44:04*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:44:04 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:44:04</summary>

````text
<current_time_reminder>It is 2026-12-13 05:44:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:44:13*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:44:13 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:44:14</summary>

````text
<current_time_reminder>It is 2026-12-13 05:44:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:44:19*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:44:19 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:44:19</summary>

````text
<current_time_reminder>It is 2026-12-13 05:44:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:44:26*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:44:26 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:44:27</summary>

````text
<current_time_reminder>It is 2026-12-13 05:44:27 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:44:47</summary>

**Developing dyadic annulus tests**

</details>

*Tool call — 2026-12-13 05:44:47*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:44:47 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:44:47</summary>

````text
<current_time_reminder>It is 2026-12-13 05:44:47 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 05:44:53 UTC

I found a way to use the two-path result to locate the joining point. A cheap crossing just ahead of a possible meeting can draw both routes into a small region. The earlier cost advantage keeps them separate on the way in, and the overlap estimate makes them join on the way out. I’m checking how often this construction can be applied without counting the same meeting many times.

*Tool call — 2026-12-13 05:44:56*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:44:56 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:44:56</summary>

````text
<current_time_reminder>It is 2026-12-13 05:44:56 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:45:18</summary>

**Testing endpoint angular control**

</details>

*Tool call — 2026-12-13 05:45:18*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:45:18 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:45:18</summary>

````text
<current_time_reminder>It is 2026-12-13 05:45:18 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:45:40</summary>

**Refining d_i localization**

**Coupling the shifted kernel**

</details>

*Tool call — 2026-12-13 05:45:41*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:45:41 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:45:41</summary>

````text
<current_time_reminder>It is 2026-12-13 05:45:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:45:53*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:45:53 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:45:53</summary>

````text
<current_time_reminder>It is 2026-12-13 05:45:53 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:46:04</summary>

**Defining localized merge mark**

</details>

*Tool call — 2026-12-13 05:46:04*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:46:04 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:46:04</summary>

````text
<current_time_reminder>It is 2026-12-13 05:46:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:46:13*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:46:13 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:46:13</summary>

````text
<current_time_reminder>It is 2026-12-13 05:46:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:46:22*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:46:22 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:46:22</summary>

````text
<current_time_reminder>It is 2026-12-13 05:46:22 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:46:35</summary>

**Defining spatial swap cones**

</details>

*Tool call — 2026-12-13 05:46:35*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:46:35 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:46:35</summary>

````text
<current_time_reminder>It is 2026-12-13 05:46:35 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:46:45</summary>

**Simplifying local swap**

</details>

*Tool call — 2026-12-13 05:46:45*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:46:45 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:46:45</summary>

````text
<current_time_reminder>It is 2026-12-13 05:46:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:46:58*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:46:58 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:46:59</summary>

````text
<current_time_reminder>It is 2026-12-13 05:46:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:47:07*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:47:07 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:47:07</summary>

````text
<current_time_reminder>It is 2026-12-13 05:47:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:47:19*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:47:19 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:47:19</summary>

````text
<current_time_reminder>It is 2026-12-13 05:47:19 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:47:40</summary>

**Building synthetic comparison environment**

**Defining dyadic annulus tests**

</details>

*Tool call — 2026-12-13 05:47:41*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:47:41 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:47:41</summary>

````text
<current_time_reminder>It is 2026-12-13 05:47:41 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:47:54</summary>

**Defining universal test**

</details>

*Tool call — 2026-12-13 05:47:54*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:47:54 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:47:54</summary>

````text
<current_time_reminder>It is 2026-12-13 05:47:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:48:02*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 05:48:02 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:48:02</summary>

````text
<current_time_reminder>It is 2026-12-13 05:48:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:48:10*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:48:10 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:48:10</summary>

````text
<current_time_reminder>It is 2026-12-13 05:48:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:48:27</summary>

**Testing compact inner-face states**

</details>

*Tool call — 2026-12-13 05:48:27*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 05:48:27 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:48:27</summary>

````text
<current_time_reminder>It is 2026-12-13 05:48:27 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:48:44</summary>

**Preparing single seam swap**

</details>

*Tool call — 2026-12-13 05:48:44*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:48:44 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:48:44</summary>

````text
<current_time_reminder>It is 2026-12-13 05:48:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:49:51*

````text
exec
await eval(load("epfile"))('checks/merging.md',String.raw`
05:49 more simplifications. No need rank-one statement on all corridor endpoints. Use two samples at p,p' swapping time levels ±r inside spatial cylinder width D W_r (D large fixed) near center line by integer translation, match forced tracks crossing this seam. Track ends ±r/2 at old arms/gates. Inner buffer from ±r/2 through ±σr (σ tiny fixed) unchanged (or swapped recipient interior), Ties at each buffer enforces exact common cost shift: every original optimal A path to any y near p on −σr and every NEW A path to any other y' there reattached to old prefix via gate is near optimal for same deterministic outer initial profile and terminal minimum over tiny fixed interval at −σr. Thus they meet inside buffer. Exchanging suffixes shows D_new(y')−D_old(y')≥ D_new(y)−D_old(y), and reverse for every y,y', hence additive constants EXACT on window (lex secondary too). Same B and outgoing. More convenient Ties apply to old path in buffer between time −.4r and −σr using price profile at −.4r restricted compact, terminal interval |P|≤bW_r, conditioned on older layers. Near-optimization tolerances order depends on choice b tiny AFTER Ties tolerance, permissible since Ties constants uniform over penalties. Old margin at entrance before track from Ties for paths from −4r to −σr disjoint A,B. Can show incoming gate spatial separation quantitative via arrival modulus and margin aQ_r. Outgoing use one old path p→terminal, Ties reversed. 
Define exact comparison G_k success by verifying four-way match before/after swap of cylinder inside ±r. D_A,D_B,F on compact inner window |P|≤bW_r at times ±σr coincide up to labels additive constants (incl secondary). Global near-minima for all subjects must traverse these windows confined in cylinder in inner interval. Same for displaced local response, evaluated at p with auxiliary translation, using common p-reduction, b=c+δ h. Enough exact G for any acceptable deeper completion. Use hole inside ±σr, width D W_r. Outside paths avoid hole cannot compete because forced tracks save S≫CQ_r required each and old global min lower. Paths touching hole use prior/later anchor lower via old p itself; unknown deeper completions cannot lower by ≫Q_r due to A_k tests (any negative-cost ordered path portion touching modified cylinder first to last). Roll back via rough lift. 
A_k inner tests: entire dyadic time annuli deeper than σr relative candidate i, plus central adjacent layers and auxiliary shifted copies. For each dyadic slice at distance s control costs/speeds via cells for all heights with weighted log distance, threshold poly (r/s)^tiny. For pair require on BOTH samples and all hybrids obtained by toggling any deeper cylinder swaps (width D W_{r_j}). Invariant under exchange, can bound union independent per slice since at distance H W_s from p only O(log(2+H)) mask boundaries near, far masks same on restricted tests (restrict to compact relevant longitude and spatial windows, use trial path length). B_j outer conditions depend on outside of hole, including same-time edges outside cylinder. Thus invariant under swaps of deeper cylinders. To count opportunities by resampling k, edits local to k-annulus within earlier hole and bounded thresholds for all earlier A_j (ensure controlled old and new energies uniformly, spacing large, threshold may dominate polylog K, use probability bound conditional forcing). Good scale exists at positive fraction among log scales by union over polynomial candidate positions with bad probabilities arbitrarily low and block independence / martingale ordering for Ties based on prefix prices. 
FIX alternative to all masks issue: for unrestricted test via union over masks only O(log n) total ancestors, but may many at any given annulus, need constant bound by restricting tested paths to cells with finite support. Tests at scale s for cost lower may detect negative subpaths escaping far; add local deterministic cost lower until first exit, so tests depend on bounded enlargement. Or observe far masks toggle whole relevant window so only polynomial #height indices times O(1+log height) boundaries. A_j used for exact swap only earlier, can choose G_k checking all masks admissibility on inner interval. 
Global estimates at all sites with polylog upper scale events + directional proof:
* Time length N=n^{1+δ_N}, L≈n^{.96}, number base strips M=N/L, amplitude grid start groups W_n n^b separation W_n n^-b. q=p+x/Q within derivative chart by choosing one-sided x into [-1,1] at boundary, only one-sided h'' needed (final dual k(p,λ)=2h(p+λ)−h(p)−h(p+2λ), choose sign inward and doubling gives other side). Rootloc/tail at q slopes on N via Profiles, Q_N(q)≈Q_N(t) up to n^{Cδ_N}; Q_N(q)≥ cn^{δ_N/10}Q_n via Q_n(q)≈Q_n(t) by doubling. Direction of near-opt paths at all intervals of length d≥L controlled B=polylog n relative W_d(q) by simultaneous tests, parent extension factor 2 and Jensen. Includes shifted competitor (fixed z independent copy of K_i). 
* For active split z at time i, lower group translated h. K' built from K by shifting below z, fill gap independently, local except near z. Δ_i(c) between min over x shifted in K' vs min with chosen terminal y shift in F according to label there. If both minimizers and relevant contenders away from z, equal via translating path on each side, any mismatch of label would require large jump ⇒ active near z. Compare C(x)+F(x−h) vs unshifted via stationary increments; K,K' point costs near natural by uniform tests. Thus all terms near inactive except z within polylog W_L of both near-opt arms, |d|≤polylog Q_L, |b−X_A+X_B|≤polylog Q_L. Strict opposing colors at z,z+1 yield disjoint prefixes of near optimizers. Candidate p=(i,j) layer i and W_L-cell j containing z, all integer translations fix. 
* Global remote issue for exact resampling preserving Λ old terms: ensure all near-optimal for A or B reach locally near p at time i by Ties with n^{−a} global c
… [915 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:49:51</summary>

````text
<current_time_reminder>It is 2026-12-13 05:49:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:50:02*

````text
exec
text((await tools.clock__curr_time({})).current_time);await eval(load("ep"))("curl -fsS https://mempool.space/api/blocks/tip/height; echo; wc -l checks/merging.md; df -h . | tail -1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 05:50:02 UTC
979927
40 checks/merging.md
/dev/md2        1.9T  1.7T   71G  97% /

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:50:02</summary>

````text
<current_time_reminder>It is 2026-12-13 05:50:02 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 05:50:07 UTC

I have a concrete comparison to test now. Take two independent path problems and exchange the weights near their joining points. If the exchange preserves the cost differences that determine each path, the effects of the distant starts cancel in the average. I’ll separate the exact identity from the estimates needed to justify that exchange.

<details><summary>Reasoning summary — 2026-12-13 05:50:23</summary>

**Preparing response.tex reduction**

</details>

*Tool call — 2026-12-13 05:50:23*

````text
exec
await eval(load("ep"))("cat checks/merging.md | head -6; grep -nE 'label\\{negative|upper|twosided' intrinsic.tex|head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:12. User main question useful laws is always exponent 1/3? Need show local curvature bounded via Profiles fixed tilt test. Route: prove asymptotic BM for invariant F of independent slab kernels. Need ∂gap 1/2 E(min(F+A)−min(F+B))² constant for all ordered profiles A,B, plus centered slopes. Goal marked merger proof via IIC. Precedents checks/benz.md, checks/martingale.md. New crowding makes finite paths observable. 
Define directed composed strip approximation K_i independently on time layers length s0=n^α with small α<1. Errors for one join polylog, per k≤n/s0 sum, bad if h=W_s0 smoothing costs multiply Q/h, so can only s0>n^.88 for direct approximation, sufficient power contraction since many scales. Such t near macro n. Tilt stationary long strip N≫n. Use exact shift by h≈W_s0, no derivative singularity. For A,B at starts, expand independent slabs. At intermediate time i, A_i,B_i profiles. Define for each lag c P_i^h = min_y min(A_i(y),B_i(y)+c)+F_i(y−h 1_{A_i<B_i+c}) where F_i random future optimal cost over remaining independent slabs. Monge ensures split ordered. R_h=(1/h)∫E(P_∞^h−P_0^h)dc desired if ultimate translation small. Telescope layer by layer. Each Δ_i=(1/h)∫E(P_{i+1}^h−P_i^h) dc is localized to s0 layer contacts at lag c. Need express as sum over candidate vertex cells with uniform integrability at contact. Bound using local independent translations of disjoint inputs; if optimizing or nearly optimizing crossings of opposed types lie far apart, expected difference cancels. Need local expansion with dependence only excursion near contact in middle slab, and coarse exterior through A_i,B_i,F_{i+1}, cell thresholds. 
Then compare expected total to common constant times actual merger count (~1), by annular renewal of 3-arm field around a candidate. Goal decouple normalized conditional laws of mark and merger inside radius R≫s0 from exterior using random disjoint cheap tunnels at good scales forcing all near-contact routes through three common portals (two incoming, one outgoing). Need extend estimates conditional on good-scale typical at random contact without geometry deterioration (erasure + crowding).

05:18 BREAKTHROUGH rigorous no two disjoint near-optimizers for arbitrary boundary costs by sparse monotone block resampling + independent-copies decoupling. Need write ties.tex v1. Also anti-concentration of point T, uniform in useful atoms and t, positive power small balls at Q scale, even strip arbitrary start/exit (or pair) penalties on compact windows. 
Mechanism. Strip length L, Q=Q_L,W=W_L. For paths with A_total≤K Q and initial height interval K W fixed, any integer m≤L/C0 and l≈L/m with m≫K^2, total variation in cells at first hits of m+1 columns ≤B m except e^-cm via Crowding Thm A fixed-array product BK proof large V with k=1; log mK ≪m. Further negative sum of parts ≤Bm Q_l e^-cm similarly by BK exponential of (−cost)_+ via disjoint occurrence. Need many bound
… [2824 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:50:23</summary>

````text
<current_time_reminder>It is 2026-12-13 05:50:23 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 05:50:42</summary>

**Simplifying the response criterion**

</details>

*Tool call — 2026-12-13 05:50:42*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:50:42 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:50:42</summary>

````text
<current_time_reminder>It is 2026-12-13 05:50:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:50:51*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:50:51 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:53:31</summary>

````text
<current_time_reminder>It is 2026-12-13 05:53:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:53:33*

````text
exec
text([load("ep"),load("epfile"),load("readEP"),load("ffpush"),load("ff")]);await eval(load("ep"))("cat checks/merging.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

["async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}","async(p,t,mode=\">>\")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'\n${t}\nENDX`)","async p=>(await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000})).output","async(message)=>{if(!/^[A-Za-z0-9.,() /+-]+$/.test(message))throw Error(message); await eval(load(\"ff\"))(`set -eu\n[ \"$(git branch --show-current)\" = main ]\ntest -z \"$(git status --porcelain -- . ':(exclude)research/')\"\ngit fetch -q origin main\ngit diff --quiet HEAD origin/main -- research/ || { echo upstream-research-changed; exit 1; }\ngit merge --ff-only origin/main --quiet\ngit add -- research/\ngit diff --cached --stat | tail -7\ngit diff --cached --check -- research/GUIDE.md research/README.md research/verify.py research/index.json\ngit commit --quiet -m \"${message}\" -- research/\ngit push origin HEAD:main\ngit fetch -q origin main\ngit merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status --short --branch`)}","async(cmd,max_output_tokens=3500)=>{let r=await tools.exec_command({cmd:\"source /home/scott/data/fpp-lean/env.sh && \"+cmd,workdir:load(\"ffdir\"),max_output_tokens}); text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}"]
2026-12-13 05:12. User main question useful laws is always exponent 1/3? Need show local curvature bounded via Profiles fixed tilt test. Route: prove asymptotic BM for invariant F of independent slab kernels. Need ∂gap 1/2 E(min(F+A)−min(F+B))² constant for all ordered profiles A,B, plus centered slopes. Goal marked merger proof via IIC. Precedents checks/benz.md, checks/martingale.md. New crowding makes finite paths observable. 
Define directed composed strip approximation K_i independently on time layers length s0=n^α with small α<1. Errors for one join polylog, per k≤n/s0 sum, bad if h=W_s0 smoothing costs multiply Q/h, so can only s0>n^.88 for direct approximation, sufficient power contraction since many scales. Such t near macro n. Tilt stationary long strip N≫n. Use exact shift by h≈W_s0, no derivative singularity. For A,B at starts, expand independent slabs. At intermediate time i, A_i,B_i profiles. Define for each lag c P_i^h = min_y min(A_i(y),B_i(y)+c)+F_i(y−h 1_{A_i<B_i+c}) where F_i random future optimal cost over remaining independent slabs. Monge ensures split ordered. R_h=(1/h)∫E(P_∞^h−P_0^h)dc desired if ultimate translation small. Telescope layer by layer. Each Δ_i=(1/h)∫E(P_{i+1}^h−P_i^h) dc is localized to s0 layer contacts at lag c. Need express as sum over candidate vertex cells with uniform integrability at contact. Bound using local independent translations of disjoint inputs; if optimiz
… [26842 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:53:34</summary>

````text
<current_time_reminder>It is 2026-12-13 05:53:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:53:36*

````text
exec
text(await eval(load("readEP"))("profiles.tex"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.09in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[hypertexnames=false,colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Tilted profiles and curvature}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Tilted profiles and curvature}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\one}{\mathbf 1}
\newcommand{\diff}{\mathop{}\!{\rm d}}
\newcommand{\eps}{\varepsilon}
\newcommand{\sd}{\operatorname{sd}}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{cor}[prop]{Corollary}
\numberwithin{equation}{section}
\newcommand{\Lip}{\operatorname{Lip}}
\newcommand{\clip}{\operatorname{clip}}

\newcommand{\Bw}{\mathcal B}
\newcommand{\GG}{\mathcal G}
\newcommand{\HS}{\mathsf H}
\newcommand{\LK}{\mathsf K}
\newcommand{\DW}{\mathsf d}
\title{Tilted profiles and curvature\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This draft gives a reduction of the all-direction fluctuation question to a finite-strip estimate in one spatial variable. First we bound increments of the passage cost to a free endpoint with a linear tilt. The estimates hold at the square-root scale uniformly in the length of the strip. A second result uses a further hypothesis on the law of this profile. Under a Brownian approximation on fixed windows the fluctuation exponent is~$1/3$. With a summable quantitative error as specified below, the two-sided bounds hold without a loss. The Brownian approximation is an open step. The other inputs are the estimates proposed in the preceding drafts.

\section{Setup and results}\label{intro}

Take independent nonnegative weights of common law~$\nu$ on the unoriented edges of the square lattice, and let~$m=\inf\operatorname{supp}\nu$. Assume
\begin{equation}\label{use}\tag{U}
 \E e^{b\tau_e}<\infty\quad\text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }m=0,\\
  \nu(\{m\})<\vec p_c &\text{if }m>0,
 \end{cases}
\end{equation}
where the thresholds are for ordinary and oriented bond percolation. Write~$T$ for passage time, $\mu$ for the norm and~$g(t)=\mu(1,t)$. We use strict convexity and differentiability from~\cite{use}, with the proofs there extending~\cite{ABG}. For~$p=g'(t)$ put
\[
 t_p=t,\qquad h(p)=\min_a\{g(a)-pa\}=g(t)-pt,\qquad
 \ell_t(z)=h(p) z_1+p z_2 .
\]
Thus~$h$ i
… [35469 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:53:36</summary>

````text
<current_time_reminder>It is 2026-12-13 05:53:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:53:41*

````text
exec
await eval(load("ep"))("cat checks/ties-check.md; cat checks/crowding-check.md; tail -30 checks/stamps.md; curl -fsS https://mempool.space/api/blocks/tip/height; curl -fsS https://mempool.space/api/tx/825f11bd7c92a74dc5a4c895638c499a739ff55925a1b36d82b5d2b06ea19b96/status"); text([load("otsarchive"),load("otscheck"),load("addreg"),load("compileEP"),load("epfreeze")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

2026-12-13 05:29 ties v1. Checks performed by assistant only, user requested no other reviewers. U uses useful, regularity Prop 3.1 end-point lower and Cor 2.2 W ratio <1 power, profiles Lemma 2.1 upper, intrinsic negative trial, crowding Lemma 4.2 mass. No Brownian comparison. Read Elboim arXiv:2406.10971 abstract via web. 
1. Sparse comparison: box with vertical edges on end faces omitted contains all relevant test crossings. Full-plane BK on actual pieces despite backtracking. Variation and negative costs ≤B m because one product over ((−A/Q_l+b|P|/W_l)_+), integration BK with disjoint edge witnesses. Uniform exponential growth allows summation over all arrays. Restricted test is conditional, depends only on box weights. 
2. Perturbation lowers every weight via successive coordinate conditioning and monotone quantile, decreasing event probability p>0 by caps and k fixed negative middle pieces. Deterministic maximum number of disjoint boxes N0, mark θ=m^{-γ}/sqrt N0. Cost χ²≤e^(m^{-2γ}/p)−1, conditional chance of at least one successful improvement except e^-m^c; mθ→∞ by W_s/W_l≤Cm^{1−η}. Improve simple piece even if excursions by cheaper crossing, concatenate and erase loops. d0≤Q_s/(20√m), Q_l≥Q_s/√(2m) enough to cross threshold. Density bound after grid randomization by mixture convexity. 
3. Path control for arbitrary endpoints and orientations uses outer anchors in \ell tangent with shifts ≤O(W_s) and Lemma 2.1 of intrinsic, regularity Prop3.1. No need lower slope bound except shape hypotheses already proved. Uniform coarse cost on all visits by lower tests, small movement M length inverse via |P|≤C H Q_n Q_s+C log² M Q_s². Thus if two separated paths, one entire band inside small core, other avoids resampling box even including subsequent visits. Conditional Z cost avoiding all edges there. Choice after union bound over polynomial many deterministic bands can be eliminated, even when gate price arbitrary exterior. 
4. Near-minimizers varying pairs: fractional covers determined on disjoint early and late bands outside center. If a pair of vertices lies on the two sandwich crossings of two paths, between this pair both path portions are near-optimal for their own shared vertices; conditional bad-pair mass bounded via Lemma 4.1 on single global control event. Good portions of products disjoint after H separation, same K independent of r. Independent height close by averaging enlarged window and union. 
5. Edge-disjoint alignment Lemma 6.1 elementary exact coordinate splitting for any fixed path pair relation. After splitting can drop edge-disjointness. Use only deterministic constraints total cost and diameter on ALL visits (not conditional properties). First hit arrays bound entropy. Most subpieces between last left and first right have near optimal costs for their own endpoints, via simultaneous replacement even if other portions return. Same array covers both endpoint pairs and all visits si
… [13326 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:53:41</summary>

````text
<current_time_reminder>It is 2026-12-13 05:53:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:53:47*

````text
exec
await eval(load("ep"))("grep -nE 'section|begin\\{(thm|prop|lemma|cor)\\}|\\\\title' regularity.tex ties.tex crowding.tex; sed -n '303,385p' regularity.tex; ls checks | tail -25; tail -50 /home/scott/FPP-fluctuations/research/GUIDE.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

regularity.tex:34:\newtheorem{prop}{Proposition}[section]
regularity.tex:37:\numberwithin{equation}{section}
regularity.tex:82:\title{Curvature and conditional crossings\\in planar first-passage percolation}
regularity.tex:91:\section{Results}
regularity.tex:107:\begin{thm}\label{main}
regularity.tex:131:\begin{thm}\label{collision}
regularity.tex:147:\section{Doubling from a comparison with a tilted minimum}\label{doubling}
regularity.tex:149:\subsection{Inputs}
regularity.tex:176:\subsection{Comparison of the two sides}
regularity.tex:194:\begin{lemma}\label{short}
regularity.tex:226:\begin{cor}\label{scales}
regularity.tex:246:\section{An exponential lower tail across a strip}\label{tails}
regularity.tex:253:In this section allow paths in the full plane. The following uniform estimate, including the possibility of starting anywhere in a cell, will be useful.
regularity.tex:254:\begin{prop}\label{low}
regularity.tex:283:\begin{lemma}\label{local}
regularity.tex:321:\section{Positive mean cost to a free endpoint}\label{positive}
regularity.tex:323:\begin{prop}\label{mean}
regularity.tex:353:\begin{lemma}\label{soft}
regularity.tex:374:\section{Testing a proposed crossing from its past}\label{history}
regularity.tex:409:\subsection{Cancellation on a geodesic}
regularity.tex:428:We record the geometric fact needed in this and the next section. For some sufficiently large~$D_0$, except with probability smaller than any inverse power of~$n$, the path stays within distance~$C n$ of zero and every displacement along it of length at least~$(\log n)^{D_0}$, oriented in path order, has direction within~$o(1)$ of~$(1,t)/|(1,t)|$. Indeed the first assertion follows from~\eqref{ordinary} and the length bound. Impose the local free tests of~\cite[Section~3]{pow} with relative accuracy~$r^{-1/10}$ at all dyadic scales above~$(\log n)^{D_0}/10$ at all vertices of this box. The exponential bounds there give the required failure probability. At any vertex on the path the displacement to or from another vertex at distance at least~$n/3$ has norm minus support~$o(n)$ by the global cost comparison and the free lower tests on the other pieces, giving the direction by strict convexity. At smaller radii at least one side of the vertex reaches~$n/2$. Compare supporting vectors on this side at successive doubled radii using the triangle excess~$O(r^{9/10})$, then compare with displacements on the other side at comparable distances. By~\cite[Section~3]{pow} each change is~$O(r^{-1/50})$, summable, and the map from a direction to its supporting vector has a uniformly continuous inverse. This proves the fact, with no restriction that the geodesic be directed.
regularity.tex:448:\subsection{The conditional collision bound}
regularity.tex:470:\section{The gain in the variance test}
ties.tex:22:\newtheorem{prop}{Proposition}[section]
ties.tex:25:\numberwithin{equation}{section}
ties.tex:29:\title{Near ties and disjoint crossings
… [19824 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:53:47</summary>

````text
<current_time_reminder>It is 2026-12-13 05:53:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:53:51*

````text
exec
await eval(load("ep"))("sed -n '29,175p' ties.tex; sed -n '93,141p' regularity.tex; cat /home/scott/FPP-fluctuations/AGENTS.md | head -100")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\title{Near ties and disjoint crossings\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This paper proposes a small-interval estimate at the fluctuation scale for planar lattice first-passage percolation. The edge law can have atoms. We use a sparse random choice of boxes in which we lower the weights. This argument also treats two almost minimizing paths which are separated in a middle slab. For two very close disjoint paths we give a different estimate. We separate the weights used by the two paths into independent samples and bound the probability of agreement of the middle positions on many successive intervals. The results use the estimates proposed in the companion papers, as specified below.

\section{Results}

On the unoriented edges of the square lattice take independent nonnegative weights of common law~$\nu$ with~$\tau_*=\inf\operatorname{supp}\nu$. Assume
\begin{equation}\label{U}\tag{U}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\tau_*=0,\\
  \nu(\{\tau_*\})<\vec p_c &\text{if }\tau_*>0.
 \end{cases}
\end{equation}
The thresholds are for ordinary and oriented bond percolation. Write~$T$ for unrestricted passage time and~$\mu$ for the time constant. Set~$g(t)=\mu(1,t)$, fix~$|t|\le1$, and use
\[
 p=g'(t),\qquad \ell(z)=z_1 g(t)+p(z_2-tz_1),\qquad P(z)=z_2-tz_1 .
\]
For a path~$\pi$ from~$x$ to~$y$ define its reduced cost by
\[
 A(\pi)=\sum_{e\in\pi}\tau_e-\ell(y-x)
\]
with multiplicities in the sum. This cost is additive under concatenation. For~$s\ge1$ put
\begin{equation}\label{scales}
 d_t(u)=\tfrac12(g(t+u)+g(t-u)-2g(t)),\qquad
 s d_t(Q_s^2/s)=Q_s>0,\qquad W_s=Q_s^2.
\end{equation}
These are respectively the fluctuation and transverse scales in the preceding work. Strict convexity and differentiability of the shape are used through~\cite{use}. No extra hypothesis on the curvature is made.

A strip of length~$n$ is the part of the lattice between columns~$0,n$, with the vertical edges on both faces omitted. We allow either the strip or the full lattice as the ambient graph. A path is simple unless indicated otherwise. Write~$S_i(\pi)$ for the set of heights visited by a path~$\pi$ in column~$i$, including all visits in case of backtracking. Write~$[v]$ for nearest integer rounding with a fixed rule for ties.

Fix~$D\ge1$. Allow initial vertices~$a$ in column~$0$ and terminal vertices~$b$ in column~$n$ with
\[
 |P(a)|,|P(b)|\le D W_n.
\]
We can translate the reference line vertically. Take an arbitrary deterministic function~$f(a,b)$ of the pair with values in~$\R\cup\{+\infty\}$, finite for at least one pair. Set
\[
 X=\min_{a,b,\pi:a\to b}\{f(a,b)+A(\pi)\},
 \qquad
 \mathcal P_\epsilon=\{\pi:a\to b,\ f(a,b)+A(\pi)\le X+\epsilon Q_n\}.
\]
Minima exist almost surely for~$n\ge2$ by the usual bound on l
… [19664 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:53:51</summary>

````text
<current_time_reminder>It is 2026-12-13 05:53:51 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 05:53:55 UTC

I found a way to test the shape using expected minima from two groups of starts. A small change in their separation should have the same averaged effect as adding a little Gaussian noise. I’ll write down exactly what that would imply for curvature and which part of the comparison still needs proof.

<details><summary>Reasoning summary — 2026-12-13 05:54:16</summary>

**Strengthening p-shift regularity**

**Formalizing the seam identity**

</details>

<details><summary>Reasoning summary — 2026-12-13 05:54:36</summary>

**Bound d_i samplewise**

**Controlling large-shift paths**

</details>

<details><summary>Reasoning summary — 2026-12-13 05:54:47</summary>

**Selecting a recentered split**

</details>

*Tool call — 2026-12-13 05:55:24*

````text
exec
store("resp","async(t)=>await eval(load('epfile'))('response.tex',t)")
let s=await eval(load("readEP"))("profiles.tex"); await eval(load("epfile"))("response.tex",s.slice(0,s.indexOf("\\title{")).replaceAll("Tilted profiles and curvature","Changing a gap between starts")+String.raw`\newcommand{\Var}{\operatorname{Var}}
\newcommand{\cost}{\operatorname{val}}
\newcommand{\sign}{\operatorname{sgn}}
\title{Changing a gap between starts\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This paper gives a sufficient condition for the planar fluctuation bounds with exponent~$1/3$ and for positive H\"older continuous curvature of the limit shape. One moves a group of starts a short distance away from a second group and tests the change of the expected minimum against the time lag between them. The required estimate concerns one scalar coefficient, common to different initial data and neighboring tilts. There is no assumption on its size or sign. We give an exact sum of local comparisons for use in estimating this response. Proving the required estimate remains open in this paper. Our inputs are the estimates proposed in the preceding drafts.

\section{The response estimate}\label{intro}

Take independent nonnegative weights of common law~$\nu$ on the unoriented edges of the square lattice, and let~$m_*=\inf\operatorname{supp}\nu$. Assume
\begin{equation}\label{use}\tag{U}
 \E e^{b_*\tau_e}<\infty\quad\text{for some }b_*>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }m_*=0,\\
  \nu(\{m_*\})<\vec p_c &\text{if }m_*>0.
 \end{cases}
\end{equation}
The thresholds are for ordinary and oriented bond percolation. Write~$T$ for passage time, $\mu$ for the time constant and $g(t)=\mu(1,t)$. We use strict convexity and differentiability from~\cite{use}. Given~$|t|\le1$ let
\[
 p=g'(t),\qquad h(p)=\min_y\{g(y)-py\}=g(t)-pt,
 \qquad t_p=t.
\]
Thus $h'(p)=-t_p$. For $s\ge1$ put
\[
 d_t(u)=\tfrac12(g(t+u)+g(t-u))-g(t),\qquad
 s d_t(Q_s^2/s)=Q_s>0,\qquad W_s=Q_s^2 .
\]
When necessary we write~$Q_s(t)$ and~$W_s(t)$.

\paragraph{Scales and tilts.}
Let~$k$ be a large integer. Set
\begin{equation}\label{sizes}
 n=k^{20},\qquad L=k^{19},\qquad Q=Q_n,\qquad W=W_n,
 \qquad d=\lfloor W_L\rfloor .
\end{equation}
The displacement of a group of starts will be~$d$. Fix~$0<\zeta<1/100$ and take
\begin{equation}\label{length}
 N=mL,\qquad M=\lceil n^{1+\zeta}/L\rceil,\qquad M\le m<2M.
\end{equation}
We will use the tilt window
\begin{equation}\label{window}
 q=p+x/Q,\qquad 0\le \iota x\le1,\qquad
 \iota=\begin{cases}-1 & p\ge0,\\1 & p<0.\end{cases}
\end{equation}
In particular~$|t_q|\le1$ for large~$n$. The one-sided choice will suffice even on the diagonals.

\paragraph{Strip profile.}
In a vertical strip of integer length~$s$ omit the vertical edges on its two faces, and let~$d_s(y,z)$ be the minimum cost from height~$y$ on its initial face to height~$z$ on the other. The argument list distinguishes the distance from the earlier second difference. Set
\[
 F_{s,q}(y)=\min_z\{d_s(y,z)-q(z-y)\}.
\]
Unless indicated otherwise face heights are integers. To form a layered profile~$F$ at length~$N$, use~$m$ independent such strips of length~$L$ and take
\begin{equation}\label{layer}
 F(y)=\min_{y_0=y,\,y_1,\dots,y_m}
 \ \sum_{i=0}^{m-1}\big(d_L^{(i)}(y_i,y_{i+1})-q(y_{i+1}-y_i)\big).
\end{equation}
The path may backtrack in each strip. It crosses the joining columns exactly once. Both profiles are stationary under integer translations of their argument.

\paragraph{Initial data.}
Fix an exponent $a>0$. Take nonempty sets $I_A,I_B$ of integers in $[-n^aW,n^aW]$ with
\begin{equation}\label{gap}
 \min I_B-\max I_A\ge n^{-a}W.
\end{equation}
Take any real functions~$f_A,f_B$ on these sets. Put
\begin{align*}
 U_A&=\min_{y\in I_A}\{f_A(y)+F(y)\},
 &U_B&=\min_{y\in I_B}\{f_B(y)+F(y)\},\\
 U_A^d&=\min_{y\in I_A}\{f_A(y)+F(y-d)\},
 &\Delta&=U_A-U_B .
\end{align*}
For a real lag~$c$ define
\[
 V_0(c)=\E\min(U_A,U_B+c),\qquad V_d(c)=\E\min(U_A^d,U_B+c).
\]
Expectations here are at fixed length~$N$. Define
\begin{equation}\label{resp}
 \mathcal R(\phi)=\frac1d\int_\R \phi(c/Q)\big(V_0(c)-V_d(c)\big)\diff c
\end{equation}
for real functions~$\phi$ with $|\phi|\le1$ and $\Lip(\phi)\le1$. This integral is absolutely convergent, as checked below.

\paragraph{The hypothesis.}
For some~$\zeta$ as in~\eqref{length} and some~$a,\theta>0$, for each~$n,t$ there is a number~$\kappa_{n,t}\in\R$ such that
\begin{equation}\tag{R}\label{R}
 \left|\mathcal R(\phi)-\kappa_{n,t}\E\phi(\Delta/Q)\right|\le C n^{-\theta}
\end{equation}
uniformly for the data, lag tests, lengths and tilts above. Thus the same coefficient is used over the whole tilt window. The height range and the gap in~\eqref{gap} allow a polynomially small mesh on any fixed window in transverse units. We can always decrease~$a,\theta$.

\begin{thm}\label{main}
Assume~\eqref{use} and the response estimate~\eqref{R}. For some~$\gamma>0$ the shape satisfies
\begin{equation}\label{strong}
 g\in C^{2,\gamma}([-1,1]),\qquad 0<c_1\le g''(t)\le C,\quad |t|\le1 .
\end{equation}
The regularity extends across the endpoints by the square symmetries. Uniformly for~$z\in\Z^2\setminus\{0\}$ and~$v\ge1$,
\begin{align}
 c_1 |z|^{1/3}\le \sd T(0,z)&\le C|z|^{1/3},\label{sd}\\
 \PP\big(|T(0,z)-\mu(z)|>C v^2 |z|^{1/3}\big)&\le e^{-v}.\label{tail}
\end{align}
\end{thm}

For a constant test, the response is half the change in the second moment of the difference of the two minima per unit distance. The nonconstant tests let us replace successive spatial intervals in an expected minimum by independent Gaussian increments. This gives a smooth comparison function on the tilt window. The needed estimates on this function were established in~\cite{prof} for the Brownian comparison there. We first give a representation of~\eqref{resp} that keeps the tilts out of the random costs
… [35 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:55:24</summary>

````text
<current_time_reminder>It is 2026-12-13 05:55:24 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 05:55:30 UTC

The comparison only needs to work for tilts on one side of each direction, including the diagonals. I also found that a power bound on its error would give a stronger conclusion than the exponent alone. It would make the curvature positive and Hölder continuous. That conclusion is still conditional.

*Tool call — 2026-12-13 05:56:08*

````text
exec
await eval(load("resp"))(String.raw`
\section{An identity at the joining columns}\label{seam}

We may normalize~$\min f_A=\min f_B=0$. Subtracting these minima only translates the lag and the argument of~$\phi$, with matching translation in~$\Delta$. Below take~$a\le1/100$.

The profiles have moments of every order. In fact for a fixed start both~$F_{N,q}$ and~$F$ are bounded above by the cost of a prescribed horizontal path. They are bounded below by the free minimum with the same tilt. The ordinary lower tail for free distances, and the uniform gap~$\mu(e_2)-|q|>c_1$, bound the probability of an exit at transverse distance greater than~$C N+r$ with tilted cost at most~$C_0 N+c_2 r$ by~$C e^{-c_3(N+r)}$, for suitable~$C,c_2$ depending on~$C_0$. Here and below transverse distances in this rough estimate can be measured from the initial height. Use the ordinary estimates as in~\cite[Section~2]{prof}. Existence of all minima follows from these bounds and the usual length bound for cheap simple paths, applied on the countable set of starting points. In particular with normalized data
\begin{equation}\label{crude}
 \|U_A\|_{L^r}+\|U_A^d\|_{L^r}+\|U_B\|_{L^r}\le C_r N,\qquad 1\le r<\infty .
\end{equation}
Use a site of price zero for the upper bounds and a union over polynomially many sites for the lower bounds.

Put~$\Delta_d=U_A^d-U_B$. The two differences have the same mean. For~$c\ge0$ the difference~$V_0(c)-V_d(c)$ equals
\[
 \E[(\Delta_d-c)_+-(\Delta-c)_+],
\]
and for~$c<0$ it also equals~$\E[(c-\Delta_d)_+-(c-\Delta)_+]$. This proves absolute convergence and gives
\begin{equation}\label{constant}
 \mathcal R(1)=\frac{\E\Delta_d^2-\E\Delta^2}{2d}.
\end{equation}
By~\eqref{crude} the integral over~$|c|>n^4/2$ in~\eqref{resp} is bounded in absolute value by~$C_D n^{-D}$ for any fixed~$D>0$, also with the absolute value inside.

\subsection{Propagation with a displaced lower class}

Use the common reference tilt~$p$ and write~$\delta=q-p$. In layer~$i$ set
\[
 K_i(y,z)=d_L^{(i)}(y,z)-Lh(p)-p(z-y),\qquad 0\le i<m .
\]
Start two arrays~$D_0^J(y)=f_J(y)+\delta y$ on~$I_J$, $+\infty$ elsewhere, for~$J=A,B$. Propagate them forward and a terminal array backward by
\begin{align}
 D_{i+1}^J(z)&=\min_y\{D_i^J(y)+K_i(y,z)\},\label{D}\\
 H_m(y)&=-\delta y,\qquad H_i(y)=\min_z\{K_i(y,z)+H_{i+1}(z)\}.\label{H}
\end{align}
In particular
\begin{equation}\label{level}
 \min_y(D_i^J(y)+H_i(y))=U_J-Nh(p).
\end{equation}
All arrays after a positive propagation distance are finite. The same growth comparisons as for~\eqref{crude} justify attainment and integrability here. For example, an unbounded intermediate height would have to be reached by a path with linearly growing cost after subtraction of the tilt, whereas the remaining tilted costs are bounded below up to a logarithm in the starting height almost surely. The same argument applies when the intermediate height is shifted by at most~$d$.

For a new lag~$b$ put
\[
 C_i(y;b)=\min(D_i^A(y),D_i^B(y)+b),\qquad
 \alpha_i(y;b)=\one_{\{D_i^A(y)<D_i^B(y)+b\}} .
\]
At~$i=0$ we set~$\alpha_0$ on missing sites so that its ones are exactly the heights at most~$\lfloor(\max I_A+\min I_B)/2\rfloor$. At all later columns the ones form a lower interval, allowing the empty or full interval. Indeed $K_i$ is Monge. Two strip paths with reversed endpoint order meet, so exchanging tails cannot raise the sum of their optimal costs. This gives
\[
 K_i(y,z)+K_i(y',z')\le K_i(y,z')+K_i(y',z)
    \qquad(y<y',\ z<z').
\]
The same inequality holds after composition by minimization over intermediate heights, by ordering the two intermediate heights at each step. Minimizing from the ordered sets gives that~$D_i^A-D_i^B$ is nondecreasing. Write~$z_i(b)$ for the last height with label one, using~$\pm\infty$ as appropriate.

Define the random values
\begin{equation}\label{seamcost}
 P_i(b)=\min_y\{C_i(y;b)+H_i(y-d\alpha_i(y;b))\}.
\end{equation}
To compare consecutive values we change the environment of just layer~$i$. In its own coordinates, let~$(u,v)$ be the midpoint of an edge. For a finite cutoff~$z=z_i(b)$ translate all the old edges with~$v-tu\le z+1/2$ down by~$d$. Keep the other edges in place and fill the gap with independent new weights. Use one auxiliary independent field for all choices of the cutoff in this layer. At~$z=+\infty$ translate everything, and at~$z=-\infty$ translate nothing. Denote the resulting reduced cost by~$\widetilde K_i^{z}$. The cutoff depends only on the past, so the resulting layer, conditionally on all other layers, has its original product distribution.

The following difference compares two minima. In the first the displacement is at column~$i+1$ and in the second it is at column~$i$.
\begin{align}
 D_i^*(b)={}&P_{i+1}(b)\nonumber\\
 &-\min_{y,w}\big\{C_i(y;b)+
       \widetilde K_i^{z_i(b)}(y-d\alpha_i(y;b),w)+H_{i+1}(w)\big\}.
 \label{mark}
\end{align}
In particular~$\E D_i^*(b)=\E P_{i+1}(b)-\E P_i(b)$. The first minimum uses~\eqref{D} in the original environment. Both minima depend on the exteriors only through~$D_i^A,D_i^B,H_{i+1}$.

\begin{prop}\label{tel}
For normalized data, uniformly in the parameters of Section~\ref{intro},
\begin{equation}\label{telest}
 \left|\mathcal R(\phi)-\frac1d\sum_{i=0}^{m-1}
 \E\int_{-n^4}^{n^4}\phi((b-\delta d)/Q)D_i^*(b)\diff b\right|
 \le C d/W+C_D n^{-D}
\end{equation}
for each fixed~$D>0$.
\end{prop}
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:56:08</summary>

````text
<current_time_reminder>It is 2026-12-13 05:56:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:56:46*

````text
exec
await eval(load("resp"))(String.raw`
\begin{proof}
Set~$c=b-\delta d$. At the initial column,
\[
 P_0(b)+Nh(p)-\delta d=\min(U_A^d,U_B+c).
\]
At the last column the same correction gives a minimum in which, at each~$y$, the cheaper class is chosen with lag~$b$, then charged with lag~$c$. The unrestricted minimum with lag~$c$ is~$\min(U_A,U_B+c)$. The excess from imposing the choice is nonnegative, at most~$|\delta|d$, and vanishes if~$|c-\Delta|>|\delta|d$. In fact in that case the same class wins at both lags, and at its minimizing height it is strictly cheaper at lag~$b$. Consequently the integrated error divided by~$d$ is at most~$2\delta^2d\le 2d/W$. This accounts for a terminal tilt even if the tilt window is one-sided.

For fixed~$n$ all the terms are integrable uniformly over the bounded interval of~$b$. For an upper bound in~\eqref{seamcost} take a prescribed path from a site of price zero to a fixed height at column~$i$, then a prescribed continuation for each possible shift. At~$i=0$ take the site itself. For the lower bound use the minimum over both classes and both possible shifts without a class constraint. For each fixed shift the resulting joined environment has the product law, by translation of the independent future, with a deterministic tilt correction. This gives the lower moment bounds from~\eqref{crude}. The conditional distribution statement above applies to the second minimum in~\eqref{mark}. The functions are measurable by countable minimization and the countable choice of cutoff. We can now integrate the telescoping expectation, using the earlier truncation estimate since~$|\delta d|\le n^4/2$.
\end{proof}

There is an exact invariance useful for the local comparison. Adding constants $a_A,a_B,a_H$ to the arrays~$D_i^A,D_i^B,H_{i+1}$ and~$a_A-a_B$ to~$b$ leaves~$D_i^*(b)$ unchanged. The cutoff stays fixed and both minima increase by~$a_A+a_H$. The invariance also holds after restricting the arrays to sets containing all the relevant minimizers and the two heights defining a finite cutoff, provided the cutoff remains the same. In applications one must check the class comparisons at all competing heights in the first minimum as well.

\section{Comparison of the layered and ordinary profiles}\label{ordinary}

We recall from~\cite[Section~2]{prof}, \cite[Sections~2--4]{reg}, and~\cite{int} that, uniformly on our chart, with~$\rho=1/10$ and some~$\eta>0$,
\begin{equation}\label{sizes2}
 Q_s\ge c_1 s^{1/4},\qquad
 c_1(s/l)^\rho\le Q_s/Q_l\le
 \min\big(\sqrt{s/l},C(s/l)^{(1-\eta)/2}\big)
 \qquad(1\le l\le s).
\end{equation}
The measure~$\diff g'$ has comparable masses on adjacent equal intervals in~$[-3/2,3/2]$. It follows that
\begin{equation}\label{tilts}
 |t_q-t|\le C W/n,\qquad
 Q_n(t_q)\asymp Q,\qquad Q_N(t_q)\le C\sqrt{N/n}\,Q.
\end{equation}
Indeed~$d_t(u)$ is comparable to~$u$ times the mass of~$[t-u,t+u]$ for small~$u$, so at~$u=W/n$ the mass is comparable to~$1/Q$. Each side has comparable mass, increasing by a fixed factor greater than one at every doubling. This proves the first assertion. Use~$Q_n(t')\le C(Q+\sqrt{n|t'-t|})$ from~\cite[Section~2]{prof} for the upper comparison. For the lower one observe that on a common interval of radius~$u$ about either center the masses are comparable by finitely many doublings. The ratios~$d_{t'}(v)/d_{t'}(u)$ for~$v\ge u$ are bounded below by~$c_1(v/u)^{p_0}$ for some~$p_0>1$ at small arguments, uniformly in the centers. Hence the positive root at~$t_q$ is comparable to~$Q$. The last assertion follows by~\eqref{sizes2}.

\begin{lemma}\label{join}
On the same lattice, with the layer restrictions imposed on the ordinary strip, for any fixed~$B>0$ and~$1\le r<\infty$,
\begin{equation}\label{joinest}
 \left\|\max_{|y|\le n^B}|F(y)-F_{N,q}(y)|\right\|_{L^r}
       \le C_{B,r} m L^{1/64}\le C_{B,r} n^{1/12}.
\end{equation}
\end{lemma}

\begin{proof}
The ordinary profile is no larger. At a fixed start use a minimizing ordinary path and cut it at the first hits of the successive joining columns. Its length is at most~$C N$ outside probability~$C e^{-c_1 N}$ by~\cite[Section~2]{prof}. In the resulting ball, require every free distance to be at least its norm minus~$C N^{3/4}$, and the strip crossing to the central rounded endpoint in direction~$t_q$ to cost at most its norm plus~$C N^{3/4}$. The ordinary bounds and the free-to-strip estimate in~\cite[Section~2]{prof} give a stretched exponentially small exceptional probability in~$N$. Subtract the supporting form~$h(q)z_1+q z_2$. The total reduced cost is at most~$C N^{3/4}$. For a single piece, use the lower bound on each of the two complementary parts. The reduced norm of its displacement is at most~$C' N^{3/4}=o(L)$. Thus the piece has absolute slope below two, by the uniform strict gap of the norm from support away from the contact direction. For every such pair of endpoints the ordinary strip cost over length~$L$ is at most the free cost plus~$C L^{1/64}$, outside a further stretched exponentially small event by the same free-to-strip estimate and a union bound. Concatenation gives the desired comparison, also after a union over the indicated starts. The exceptions are harmless by the profile moment bounds used for~\eqref{crude}. The last inequality uses~\eqref{length}.
\end{proof}

We will use the increment bound~\cite[Theorem~A]{prof}
\begin{equation}\label{rough}
 \PP\big(|F_{N,q}(y)-F_{N,q}(z)|>v\sqrt{|y-z|}\big)\le C e^{-c_1 v^\omega}
 \qquad(v\ge1)
\end{equation}
for some~$\omega>0$. It also gives a bound for the expected oscillation over any interval of length~$s\ge1$ by~$C\sqrt{s}$, by summing over the dyadic grids as in~\cite[Section~3]{prof}.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:56:46</summary>

````text
<current_time_reminder>It is 2026-12-13 05:56:46 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 05:57:00 UTC

The calculation at the last column exposed a correction from the tilt. The lag used to choose the cheaper group differs slightly from the lag actually charged. I bounded the resulting error by the ratio of the short displacement to the full transverse scale, which goes to zero at a power rate.

*Tool call — 2026-12-13 05:57:29*

````text
exec
await eval(load("resp"))(String.raw`
\section{Replacing the gaps by Gaussian increments}\label{gauss}

Assume~\eqref{R} and set
\[
 a_0=\min(a,\theta,1/200),\qquad s_*=\lceil W n^{-a_0}\rceil,\qquad
 \beta=a_0/20 .
\]
By~\eqref{sizes2}, $d/W\le C n^{-1/100}$, so~$d=o(s_*)$.

\begin{lemma}\label{positive}
Uniformly in~$n,t$,
\[
 -C n^{-a_0}\le \kappa_{n,t}\le C .
\]
\end{lemma}

\begin{proof}
Use two singletons of price zero separated by~$s_*+jd$, for integers~$j\ge0$. By~\eqref{constant},~\eqref{R} with the constant test estimates the increment of
\[
 G(s)=\tfrac12\E(F(s)-F(0))^2
\]
from~$s$ to~$s+d$ by~$d(\kappa_{n,t}+O(n^{-\theta}))$. By~\eqref{rough} and Lemma~\ref{join}, $0\le G(s)\le C(s+n^{1/6})$ for~$s\le W$. Sum up to the largest grid point at most~$W$. This point differs from~$s_*$ by at least~$W/2$ for large~$n$. The bounds follow by using nonnegativity at the final point for the lower bound and at the initial point for the upper bound.
\end{proof}

Set~$\kappa=\max(0,\kappa_{n,t})$. We may replace~$\kappa_{n,t}$ by~$\kappa$ in~\eqref{R} with error~$C n^{-a_0}$. Let~$\Bw$ be standard two-sided Brownian motion, with independent halves and~$\Bw(0)=0$.

\begin{prop}\label{screen}
Take~$j\le n^\beta$ integer sites~$y_1<\cdots<y_j$ in~$[-n^\beta W,n^\beta W]$ with gaps at least~$s_*$. For arbitrary real prices~$u_i$,
\begin{multline}\label{gausscomp}
 \left|\E\min_i\{u_i+F(y_i)-F(0)\}
   -\E\min_i\{u_i+\sqrt{2\kappa}\,\Bw(y_i)\}\right|\\
 \le C n^{-\beta}Q .
\end{multline}
\end{prop}

\begin{proof}
On each gap put an independent Gaussian variable of mean zero and standard deviation~$\epsilon Q$ with~$\epsilon=n^{-3\beta}$. Add it to the prices at all sites to the right of that gap. This changes either expectation by at most~$C j\epsilon Q$. During the proof the sites move and all these noises stay attached to their gaps.

Shorten a gap by~$d$ by moving all sites to its left up by~$d$. Do this while the resulting gap is at least~$s_*$. At the same time add a fresh Gaussian of mean zero and variance~$2\kappa d$ to all prices to its right. All the Gaussians are independent of the strip. To compute the change in the expectation of the minimum, condition on every existing noise except the original noise on this gap. At the new positions, the left and right groups with the conditioned prices give~$U_A,U_B$ of Section~\ref{intro}. Before the move the corresponding variables are~$U_A^d,U_B$. The common centering~$F(0)$ cancels upon taking expectations. With~$\varrho$ the density of the remaining original noise, the gain from the spatial move alone is
\begin{align}
 \int\varrho(c)(V_0(c)-V_d(c))\diff c
   =d\kappa\,\E\varrho(\Delta)
          +O\big(d Q^{-1}\epsilon^{-2}n^{-a_0}\big).
 \label{space}
\end{align}
Indeed the sup norm plus the Lipschitz constant of~$Q\varrho(Q\,\cdot)$ is bounded by~$C\epsilon^{-2}$. Moving inside the original interval preserves the range condition.

For the new Gaussian increment, the function~$V_0$ has distributional second derivative~$-\operatorname{Law}(\Delta)$, by the piecewise linear minimum formula. Hence~$V_0*\varrho$ has second derivative~$-\E\varrho(\,\cdot-\Delta)$ and fourth derivative bounded by~$\|\varrho''\|_\infty\le C(\epsilon Q)^{-3}$. Taylor expansion through order three and Gaussian symmetry give the change
\begin{equation}\label{price}
 -d\kappa\,\E\varrho(\Delta)+O\big(d^2(\epsilon Q)^{-3}\big).
\end{equation}
These computations apply to arbitrary conditioned prices, including ties in the original problem.

The leading terms in~\eqref{space} and~\eqref{price} cancel. Process all the gaps, using at most~$2 n^\beta W/d$ moves. The total error divided by~$Q$ is at most
\[
 C n^\beta\big(\epsilon^{-2} n^{-a_0}
                    +\epsilon^{-3}d/W\big)\le C n^{-\beta}.
\]
The remaining gaps are shorter than~$s_*+d$. On their whole span we can replace the profile by its value at one site with expected error at most
\[
 C\big(\sqrt{j(s_*+d)}+n^{1/12}\big)\le C n^{-\beta}Q
\]
by~\eqref{rough} and Lemma~\ref{join}. The remaining common value minus~$F(0)$ has mean zero. The accumulated fresh Gaussian variables have independent increments with variance~$2\kappa$ times the removed length on each gap. Completing the increments for the residual gaps costs at most~$C j\sqrt{s_*+d}\le C n^{-\beta}Q$ in the expected minimum, by the triangle inequality. These increments have the law of the Brownian differences in~\eqref{gausscomp}. We can always subtract the value at the first site since it has mean zero. Removing the original smoothing noises proves the claim.
\end{proof}
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:57:29</summary>

````text
<current_time_reminder>It is 2026-12-13 05:57:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:57:59*

````text
exec
await eval(load("resp"))(String.raw`
\section{Determination of the curvature}\label{end}

Take~$m$ uniform on the range in~\eqref{length}, independently of the weights, and use expectation over all variables. For~$Y\in\GG=W^{-1}\Z$ define
\[
 \LK(Y)=\frac{d_n(0,z)-nh(p)-p z}{Q},\qquad z=[nt]+WY ,
 \qquad B_q(Y)=\frac{F_{N,q}(WY)-F_{N,q}(0)}{Q}.
\]
Here~$[\,\cdot\,]$ denotes nearest integer rounding. The strip for~$\LK$ is independent of the strip for~$B_q$. For an independent process~$B$ put
\[
 J(x,B)=-\E\min_{Y\in\GG}\{\LK(Y)-xY+B(Y)\},\qquad
 \HS(x)=\frac nQ\big(h(p)-h(p+x/Q)-tx/Q\big).
\]

\begin{lemma}\label{press}
For some~$\chi>0$ uniformly on~\eqref{window},
\begin{equation}\label{match}
 \left|\HS(x)-J(x,\sqrt{2\kappa}\,\Bw)\right|\le C n^{-\chi},
 \qquad \kappa\ge c_1>0
\end{equation}
for all sufficiently large~$n$.
\end{lemma}

\begin{proof}
First compare~$\HS$ with~$J(x,B_q)$. Write~$m_s(q)=\E F_{s,q}(0)$ at a deterministic length. The single join in~\cite[Proposition~4.2]{prof} gives, conditionally on~$N$,
\[
 m_{n+N}(q)\le
 \E\left[\min_{z\in\Z}\{d_n(0,z)-q z+F_{N,q}(z)\}\mid N\right]
 \le m_{n+N}(q)+ C(n^{1/64}+N^{1/64}).
\]
Here the first hit of column~$n$ and the endpoint have chords of slope bounded in absolute value by two, outside a stretched exponential exception, by the direction estimate of~\cite[Section~2]{prof} and~$N/n\to\infty$. The two strip comparisons apply as in Lemma~\ref{join}. Averaging and telescoping since~$n=kL$ gives
\begin{align*}
 \E_N[m_{n+N}(q)-m_N(q)]
 &=\frac1M\sum_{j=0}^{k-1}
       \big(m_{(2M+j)L}(q)-m_{(M+j)L}(q)\big)\\
 &=nh(q)+O\big((k/M)\sqrt{ML/n}\,Q\big).
\end{align*}
The error uses~\cite[Proposition~3.1]{prof}, which bounds~$|m_s(q)-s h(q)|$ by~$C Q_s(t_q)$, and~\eqref{tilts}. Subtracting~$F_{N,q}([nt])$ inside the minimum and using stationarity gives the expectation~$nh(p)-x[nt]/Q-Q J(x,B_q)$. Thus
\begin{equation}\label{prior}
 |\HS(x)-J(x,B_q)|\le C(n^{-\zeta/2}+n^{-1/8}).
\end{equation}

For either~$B_q$ or~$\sqrt{2\kappa}\,\Bw$, we may restrict the minimum to~$|Y|\le R=(\log n)^D$ with expected error at most~$C n^{-1}$ for~$D$ sufficiently large. This is~\cite[Lemma~4.1]{prof}, using only the uniform increment estimate~\eqref{rough} for the process and the cost estimates for~$\LK$. It applies for any distribution of~$N$ here and includes~$\kappa=0$. On this interval replace~$B_q$ by~$(F(WY)-F(0))/Q$ at expected cost at most~$C n^{1/12}/Q$ by Lemma~\ref{join}.

Use a grid of integer heights of mesh~$\lceil n^{-\beta/2}W\rceil$, based at zero. Assign each site~$WY$ in the interval to the mesh point immediately to its left or to itself if a mesh point. At each occupied point use the least price~$\LK(Y)-xY$ among the assigned sites. This operation moves only the profile evaluation, with no regularity needed on the prices. For both processes the expected error is bounded by
\[
 C(1+R)^{1/4} n^{-\beta/8} + C n^{1/12}/Q .
\]
Indeed use the H\"older bound of exponent~$1/4$ in~\cite[Section~3]{prof}, and Lemma~\ref{join} for the layered profile. The mesh contains at most~$n^\beta$ occupied points with gaps at least~$s_*$ in physical coordinates. Conditional on the prices and~$N$, apply Proposition~\ref{screen} after multiplying prices by~$Q$. Brownian scaling gives the comparison in the stated units. Since~$\kappa$ is common over~$N,q$, combining these bounds with~\eqref{prior} proves the approximation in~\eqref{match} for some~$\chi>0$.

At~$x=0$, $\HS(0)=0$ and
\[
 J(0,0)=-\frac{\E F_{n,p}(0)-nh(p)}Q\le -c_2
\]
by~\cite[Proposition~4.1]{reg}. On a fixed interval~$[-R_0,R_0]$ the change upon adding the Brownian input is bounded by~$C\sqrt{\kappa R_0}$. Choose~$R_0$ large enough that truncation of both minima costs at most~$c_2/4$ in total using the same localization estimate. The approximation at zero now gives a uniform lower bound on~$\kappa$.
\end{proof}
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:57:59</summary>

````text
<current_time_reminder>It is 2026-12-13 05:57:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:58:33*

````text
exec
await eval(load("resp"))(String.raw`
\begin{proof}[Proof of Theorem~\ref{main}]
Let~$J(x)=J(x,\sqrt{2\kappa}\,\Bw)$. By Lemmas~\ref{positive} and~\ref{press} we have~$c_1\le\kappa\le C$. We may therefore apply~\cite[Proposition~5.1]{prof}, proved by shifting the Gaussian coordinate corresponding to the constant function on the spatial interval of minimization and then removing the truncation. It gives
\[
 0<c_2\le J''(x)\le C,\qquad |J'''(x)|\le C
       \qquad(|x|\le1).
\]
The lower bound uses the possibility of forcing opposite minimizing locations by this shift on a fixed central interval.

For~$p=g'(t)$ and small~$\lambda>0$ define
\[
 A(p,\lambda)=
 \frac{2h(p+\iota\lambda)-h(p)-h(p+2\iota\lambda)}{\lambda^2}.
\]
It is strictly positive by strict concavity. Fix~$b_0=\min(1/4,\chi/4)$ and take~$u=\lambda^{b_0}$. Choose the least~$n=k^{20}$ with~$Q_n\ge u/\lambda$. Then
\[
 u\le w:=Q_n\lambda\le2u,\qquad n\ge c_3 (u/\lambda)^2
\]
for small~$\lambda$ uniformly, by~\eqref{sizes2} applied to consecutive twentieth powers. At that same length and for every~$1\le r\le2$, Taylor expansion and~\eqref{match} give
\begin{align*}
 \frac{A(p,r\lambda)}{n/Q^3}
 &=\frac{\HS(2\iota r w)-2\HS(\iota r w)+\HS(0)}{(r w)^2}\\
 &=J''(0)+O(u+n^{-\chi}u^{-2})=J''(0)+O(\lambda^{b_0}).
\end{align*}
The arguments of~$\HS$ are all in~\eqref{window}. In particular
\begin{equation}\label{dyad}
 \left|\log\frac{A(p,r\lambda)}{A(p,\lambda)}\right|
       \le C\lambda^{b_0}\qquad(1\le r\le2).
\end{equation}

On some fixed interval~$[\lambda_0/2,\lambda_0]$ of sufficiently small lags the second differences are bounded above and below by positive constants by compactness, considering the two choices of sign on their closed half charts. Summation of~\eqref{dyad} over successive doublings, including the final factor in~$[1,2]$, gives a uniform limit
\[
 |A(p,\lambda)-A_0(p)|\le C\lambda^{b_0},\qquad
 0<c_4\le A_0(p)\le C .
\]
On each closed half chart the approximants have Lipschitz constant at most~$C\lambda^{-2}$ since~$h'$ is bounded there and on a neighborhood. Their two values at zero agree by symmetry. Balancing the two errors with~$\lambda=|p-p'|^{1/(2+b_0)}$ proves that~$A_0$ is H\"older continuous of exponent~$\gamma=b_0/(2+b_0)$.

In the interior of each half chart~$-h''=A_0$ in distributions by transferring the second differences to a compactly supported smooth test function. Since~$h$ is~$C^1$ and~$A_0$ is continuous across zero, integration gives this identity classically throughout, with one-sided derivatives at the endpoints. Thus the inverse of~$g'$ has derivative~$A_0$ bounded above and away from zero. Inverting gives~\eqref{strong}. The identity~$g(t)=t g(1/t)$ for~$t>0$ gives the same second derivative from the other side at one, since the right second derivative for~$t>1$ is~$t^{-3}g''(1/t)$. Evenness treats minus one.

It follows that~$d_t(v)\asymp v^2$ for all uniformly small~$v$. By~\eqref{sizes2}, $W_s/s\to0$ uniformly, so the scale equation gives~$Q_s\asymp s^{1/3}$. Now~\cite[Theorem~A]{int} gives~\eqref{sd} and~\eqref{tail} for large displacements by interchanging and reflecting axes. For the finite remaining set the exponential moment and a prescribed path give the upper estimates upon increasing~$C$. The lower bound follows by nondegeneracy. A shortest coordinate path can have all its weights arbitrarily close to~$m_*$. On a separate positive probability event, all edges incident to the start have weight at least~$m_*+c_5$ for some~$c_5>0$, increasing the minimum possible total by~$c_5$. These cost ranges are disjoint for sufficiently small tolerance.
\end{proof}

\paragraph{The open step.}
The assumptions of the theorem include~\eqref{R}. Proposition~\ref{tel} represents the response without any such assumption. A possible way to prove~\eqref{R} is to compare the contributions of~\eqref{mark} to the locations where the two optimal paths first join. The comparison would have to work after summing over locations, uniformly over the two prices and over nearby tilts. Control of the unweighted second moment alone does not give the argument in Section~\ref{gauss}.

\begin{thebibliography}{99}
\raggedright
\bibitem{int} \emph{The fluctuation scale from a single second difference in planar first-passage percolation}, companion research draft.
\bibitem{reg} \emph{Curvature and conditional crossings in planar first-passage percolation}, companion research draft.
\bibitem{use} \emph{Shape regularity for useful laws in planar first-passage percolation}, companion research draft.
\bibitem{prof} \emph{Tilted profiles and curvature in planar first-passage percolation}, companion research draft.
\end{thebibliography}
\end{document}`)
await eval(load("compileEP"))("response")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:


Pages:           10
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
603:Overfull \hbox (3.7956pt too wide) in paragraph at lines 315--316

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:58:35</summary>

````text
<current_time_reminder>It is 2026-12-13 05:58:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:58:39*

````text
exec
await eval(load("ep"))("nl -ba response.tex | sed -n '303,325p'; cat checks/response-v1.inventory 2>/dev/null || true; grep -E '\\\\newlabel\\{(press|rootloc|local|CM|main|mean|scale|flat|upper|reg)' checks/build/{profiles,intrinsic,regularity}.aux | head -40; curl -fsS https://mempool.space/api/blocks/tip/height; head -150 response.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

   303	\begin{proof}
   304	On each gap put an independent Gaussian variable of mean zero and standard deviation~$\epsilon Q$ with~$\epsilon=n^{-3\beta}$. Add it to the prices at all sites to the right of that gap. This changes either expectation by at most~$C j\epsilon Q$. During the proof the sites move and all these noises stay attached to their gaps.
   305	
   306	Shorten a gap by~$d$ by moving all sites to its left up by~$d$. Do this while the resulting gap is at least~$s_*$. At the same time add a fresh Gaussian of mean zero and variance~$2\kappa d$ to all prices to its right. All the Gaussians are independent of the strip. To compute the change in the expectation of the minimum, condition on every existing noise except the original noise on this gap. At the new positions, the left and right groups with the conditioned prices give~$U_A,U_B$ of Section~\ref{intro}. Before the move the corresponding variables are~$U_A^d,U_B$. The common centering~$F(0)$ cancels upon taking expectations. With~$\varrho$ the density of the remaining original noise, the gain from the spatial move alone is
   307	\begin{align}
   308	 \int\varrho(c)(V_0(c)-V_d(c))\diff c
   309	   =d\kappa\,\E\varrho(\Delta)
   310	          +O\big(d Q^{-1}\epsilon^{-2}n^{-a_0}\big).
   311	 \label{space}
   312	\end{align}
   313	Indeed the sup norm plus the Lipschitz constant of~$Q\varrho(Q\,\cdot)$ is bounded by~$C\epsilon^{-2}$. Moving inside the original interval preserves the range condition.
   314	
   315	For the new Gaussian increment, the function~$V_0$ has distributional second derivative~$-\operatorname{Law}(\Delta)$, by the piecewise linear minimum formula. Hence~$V_0*\varrho$ has second derivative~$-\E\varrho(\,\cdot-\Delta)$ and fourth derivative bounded by~$\|\varrho''\|_\infty\le C(\epsilon Q)^{-3}$. Taylor expansion through order three and Gaussian symmetry give the change
   316	\begin{equation}\label{price}
   317	 -d\kappa\,\E\varrho(\Delta)+O\big(d^2(\epsilon Q)^{-3}\big).
   318	\end{equation}
   319	These computations apply to arbitrary conditioned prices, including ties in the original problem.
   320	
   321	The leading terms in~\eqref{space} and~\eqref{price} cancel. Process all the gaps, using at most~$2 n^\beta W/d$ moves. The total error divided by~$Q$ is at most
   322	\[
   323	 C n^\beta\big(\epsilon^{-2} n^{-a_0}
   324	                    +\epsilon^{-3}d/W\big)\le C n^{-\beta}.
   325	\]
checks/build/profiles.aux:\newlabel{scale}{{1.3}{2}{The profile test}{equation.8}{}}
checks/build/profiles.aux:\newlabel{rootloc}{{3.1}{6}{}{prop.33}{}}
checks/build/profiles.aux:\newlabel{rootlocest}{{3.1}{6}{}{equation.34}{}}
checks/build/profiles.aux:\newlabel{flat}{{3.2}{6}{}{equation.35}{}}
checks/build/profiles.aux:\newlabel{pressure}{{4}{7}{A variational formula for the tilt window}{section.40}{}}
checks/build/profiles.aux:\newlabel{local}{{4.1}{8}{}{prop.42}{}}
checks/build/profiles.aux:\newlabel{press}{{4.
… [9208 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:58:39</summary>

````text
<current_time_reminder>It is 2026-12-13 05:58:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:58:50*

````text
exec
text(load("epedit"));await eval(load("epedit"))("response.tex",s=>s.replace("an exact sum of local comparisons for use in estimating this response","a telescoping identity with an explicit terminal error for this response").replace("For the new Gaussian increment, the function~$V_0$ has distributional second derivative~","The distributional second derivative of~$V_0$ is~").replace("In particular~$|t_q|","In particular,~$|t_q|").replace("on a common interval of radius~$u$ about either center","on intervals of radius~$u$ about the two centers")); await eval(load("compileEP"))("response"); await eval(load("ep"))("pdftoppm -f 2 -l 2 -scale-to 960 -singlefile -png response.pdf checks/build/response-2; pdftoppm -f 7 -l 7 -scale-to 960 -singlefile -png response.pdf checks/build/response-7; pdftotext -layout -f 9 -l 10 response.pdf - | tail -65")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

async(p,trans)=>{let r=await tools.exec_command({cmd:"cat "+p,workdir:"/home/scott/FPP-exponents/endpoint",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load("epfile"))(p,s.trimEnd(),">")}

Pages:           10
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

least n = k 20 with Qn ≥ u/λ. Then

                                u ≤ w := Qn λ ≤ 2u,         n ≥ c3 (u/λ)2

for small λ uniformly, by (3.1) applied to consecutive twentieth powers. At that same length
and for every 1 ≤ r ≤ 2, Taylor expansion and (5.1) give
                     A(p, rλ)   H(2ιrw) − 2H(ιrw) + H(0)
                           3
                              =
                      n/Q                (rw)2
                                 = J ′′ (0) + O(u + n−χ u−2 ) = J ′′ (0) + O(λb0 ).

The arguments of H are all in (1.3). In particular
                                      A(p, rλ)
                                log            ≤ Cλb0        (1 ≤ r ≤ 2).                     (5.3)
                                      A(p, λ)
  On some fixed interval [λ0 /2, λ0 ] of sufficiently small lags the second differences are bounded
above and below by positive constants by compactness, considering the two choices of sign on
Changing a gap between starts                                                                     10


their closed half charts. Summation of (5.3) over successive doublings, including the final factor
in [1, 2], gives a uniform limit

                       |A(p, λ) − A0 (p)| ≤ Cλb0 ,     0 < c4 ≤ A0 (p) ≤ C.

On each closed half chart the approximants have Lipschitz constant at most Cλ−2 since h′ is
bounded there and on a neighborhood. Their two values at zero agree by symmetry. Balancing
the two errors with λ = |p − p′ |1/(2+b0 ) proves that A0 is Hölder continuous of exponent γ =
b0 /(2 + b0 ).
    In the interior of each half chart −h′′ = A0 in distributions by transferring the second dif-
ferences to a compactly supported smooth test function. Since h is C 1 and A0 is continuous
across zero, integration gives this identity classically throughout, with one-sided derivatives at
the endpoints. Thus the inverse of g ′ has derivative A0 bounded above and away from zero.
Inverting gives (1.7). The identity g(t) = tg(1/t) for t > 0 gives the same second derivative from
the other side at one, since the right second derivative for t > 1 is t−3 g ′′ (1/t). Evenness treats
minus one.
    It follows that dt (v) ≍ v 2 for all uniformly small v. By (3.1), Ws /s → 0 uniformly, so the
scale equation gives Qs ≍ s1/3 . Now [1, Theorem A] gives (1.8) and (1.9) for large displacements
by interchanging and reflecting axes. For the finite remaining set the exponential moment and
a prescribed path give the upper estimates upon increasing C. The lower bound follows by
nondegeneracy. A shortest coordinate path can have all its weights arbitrarily
… [1162 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:58:51</summary>

````text
<current_time_reminder>It is 2026-12-13 05:58:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:58:55*

````text
exec
store("epview","async(p)=>image(await tools.view_image({path:'/home/scott/FPP-exponents/endpoint/checks/build/'+p+'.png'}))")
for (let p of ['response-2','response-7'])await eval(load("epview"))(p)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:58:56</summary>

````text
<current_time_reminder>It is 2026-12-13 05:58:56 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 05:59:00 UTC

The new draft now has the full implication from the two-group estimate to \(C^{2,\gamma}\) regularity and two-sided \(n^{1/3}\) bounds. It also shows why the Gaussian coefficient would have to be positive. I’ll archive this version as a conditional result and turn to the estimate itself.

*Tool call — 2026-12-13 05:59:13*

````text
exec
await eval(load("epfile"))('checks/response-check.md',String.raw`2026-12-13 05:59 response v1. Self review. This is a sufficient condition, not an unconditional conclusion. 
1. P0 and Pm recomputed at base p with N h(p) correction, δ=q-p and b=c+δ d. Pm must choose at b then charge at c. Terminal error in integral ≤2δ² d; signed difference cancels in tails by U_A translation, no integrability claim on random layer differences over infinite lag. Every mark integrated over bounded lag only.
2. Product coupling at z_i uses old past only. Imposing real price functions, no absence of atoms needed. Exact invariance at common lag shift checked.
3. Layer reshaping costs m L^1/64=o(n^1/12), all directions via N^.75=o(L) approximation on O(N) ball. Q_N(t_q)≤C√(N/n)Q from doubling and support window. Averaging multiples of L chosen to telescope exactly N→N+n.
4. Sign in spacing v Gaussian derivative from V0''=-Law(Δ); translation changes tested lag; smoothing existing price on that same gap stays throughout. κ−≤C n^-a0. Gaussian fourth error d²(ε Q)^−3, total divided Q ≤C n^β ε^-3 d/W, uses d/W≤n^−.01. Post-shortening gaps stay ≥s_*. Independent price drops OK conditional on all other noises. First common value has mean zero even with correlations.
5. Pressure estimate references Profiles 3.1, 4.1/4.2 (proof uses length gain n^ζ), 5.1 and Regularity 4.1. Positive coefficient via J(0,0)<0. One-sided dual differences ratio bounds same n and J, iterate final partial dyadic to get a uniform limit, Hölder via Lipschitz constants. At 0 use h even, at ±1 use g(t)=t g(1/t) for t>0.
6. Final PDF built 10 pages clean TeX; rendered pages 2 and 7 checked.`,">")
await eval(load("epfreeze"))('response',1);await eval(load("otsarchive"))("response-v1","response.tex response.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.3 seconds
Output:


response-v1.tex f5af513eaa9fea68387a3f1bc42f58091f06882f4fd133bf73fd41ed66e9445e
inventory 31073 442
missing [] multiple []
cites Counter({'prof': 14, 'reg': 2, 'int': 2, 'use': 1})
markers ['gap', 'gap', 'gap', 'draft', 'Proposed', 'open', 'proposed', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'open', 'draft', 'draft', 'draft', 'draft']
50-71 \section{The response estimate}\label{intro} 

{"chunk_id":"dae4f9","wall_time_seconds":1.002002059,"session_id":22209,"original_token_count":38,"output":"timestamps/20261213T055914Z-response-v1\nresponse.pdf: OK\nresponse.tex: OK\n07f722e5c9b3ad4b411b68d83c07a6f06c9514d57af4f87ad9b6899d2667721d  SHA256SUMS\n"}
{"chunk_id":"06a5fb","wall_time_seconds":0.850480783,"exit_code":0,"original_token_count":200,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n    append be1912e05ad17986\n    verify PendingAttestation('https://bob.btc.calendar.opentimestamps.org')\n -> append b73acd0a9860059d5c73a59644eed47a\n    sha256\n    prepend adb494a577fd1ab274e2555a1053fc30275409377226d59537d152d9ede1d2d9\n    sha256\n    prepend ee9d205fc256c56724355e8d31e568705b54c4eab7d5e8ec39215c7f4cce38b2\n    sha256\n    prepend f8409f7607ca4342182fcb8510dc68953076839ff67092ae820713a55c9cb56c\n    sha256\n    prepend 6b1e3432\n    append dcd833b07596c9c7\n    verify PendingAttestation('https://finney.calendar.eternitywall.com')\n\n"}
{
 "checked_at_utc": "2026-12-13T05:59:16+00:00",
 "manifest_sha256": "07f722e5c9b3ad4b411b68d83c07a6f06c9514d57af4f87ad9b6899d2667721d",
 "file_count": 3,
 "bitcoin_proof_count": 0,
 "pending_attestations": {
  "https://btc.calendar.catallaxy.com": 3,
  "https://alice.btc.calendar.opentimestamps.org": 3,
  "https://bob.btc.calendar.opentimestamps.org": 3,
  "https://finney.calendar.eternitywall.com": 3
 },
 "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:59:16</summary>

````text
<current_time_reminder>It is 2026-12-13 05:59:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:59:21*

````text
exec
store("otsresponse","timestamps/20261213T055914Z-response-v1");await eval(load("addreg"))("response","A sufficient two-group estimate for positive Hölder continuous curvature and the one-third scale.",String.raw`## Changing the gap

[Response v1](archive/20261213T055914Z/response.tex) introduces condition (R) on the expected minimum over two groups of starts with arbitrary initial costs. Proposition 2.1 gives a sum over layers with an explicit terminal error. Assuming (R), Proposition 4.2 replaces individual gaps by independent Gaussian increments. This suffices for the variational formula of Profiles and leads to $C^{2,\gamma}$ shape regularity with positive curvature and two-sided $n^{1/3}$ bounds. Theorem A is conditional. This draft leaves (R) open.`)
await eval(load("ffpush"))("Give a two-group criterion for positive curvature and the one-third fluctuation scale")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.9 seconds
Output:



43 versions, 12 batches, 41 direct confirmations
43 PDF and TeX pairs checked. 41 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
43 PDF and TeX pairs checked. 41 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M GUIDE.md
 M README.md
 M SHA256SUMS
 M index.json
?? archive/20261213T055914Z/

 research/archive/20261213T055914Z/report.json      |  34 ++
 research/archive/20261213T055914Z/response.pdf     | Bin 0 -> 307570 bytes
 research/archive/20261213T055914Z/response.pdf.ots | Bin 0 -> 910 bytes
 research/archive/20261213T055914Z/response.tex     | 442 +++++++++++++++++++++
 research/archive/20261213T055914Z/response.tex.ots | Bin 0 -> 875 bytes
 research/index.json                                |  20 +
 11 files changed, 514 insertions(+), 2 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   904b4e5..60fc0fc  HEAD -> main
60fc0fcdb5015e4bca2a4077fb2c62e36ed43d0c
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:59:25</summary>

````text
<current_time_reminder>It is 2026-12-13 05:59:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:59:30*

````text
exec
await eval(load("epfile"))('checks/stamps.md',`05:59:14 new response-v1 conditional criterion load("otsresponse") submitted. 43 pairs pushed 60fc0fcdb5015e4bca2a4077fb2c62e36ed43d0c. Pending also ties-v1 Alice tx block 979924 tip 979928. Check once >=979929.`)
await eval(load("ep"))("sed -n '277,314p;375,410p' ties.tex; head -110 checks/regularity-check.md; sed -n '370,415p' crowding.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:




\section{Paths separated inside a slab}\label{apart}

We prove the diameter assertion in a form that permits random boundary data. Suppose we minimize between vertices in the first and last quarters of the strip, with a price depending on the pair, in either the full lattice or the strip. Let~$J$ be a fixed closed interval in~$(1/4,3/4)$ of positive length. The endpoints of the allowed paths lie on opposite sides of this interval. Write~$\mathcal G$ for the information outside the middle half, namely all weights except those on edges internal to the middle half. We can allow any prices measurable in~$\mathcal G$, including the choice of a fixed pair. Write~$U$ for the minimum. We assume it is finite.

\begin{lemma}\label{separate}
For each~$d_1>0$ there is~$L<\infty$ with the following property. Take~$H$ sufficiently large, $n\ge H^L$ and slack~$\lambda Q$ with~$0\le\lambda\le H^{-L}$. Except on an event of conditional probability at most~$H^{-d_1}$ given~$\mathcal G$, the following holds on the event of Lemma~\ref{control} for~$H$ and~$M=\lceil H^{40}\rceil$. For all paths of priced value at most~$U+\lambda Q$, subject to
\begin{equation}\label{moderate}
 |P(a)|,|P(b)|\le H W,\qquad A(\pi)\le H Q ,
\end{equation}
the union of their visits in each column~$i\in nJ$ has diameter at most~$W/H$.
\end{lemma}

The conditional estimate concerns the intersection of failure with the path control event. There is no claim that the latter event has high conditional probability. The same proof works with any smaller fixed margins for the outer quarters and with the corresponding enlargement of the independent central region. One uses the same path control event, for endpoints between zero and~$n$.

\begin{proof}
Cover~$nJ$ by~$O(M)$ bands of lengths~$s\asymp n/M$ contained in the middle half and at most~$2n/M$ long. In a band containing the column of a hypothetical failure, take one path of the offending pair. All its visits to the band are within transverse distance~$CH M^{-\rho}W$ of the specified visit by~\eqref{mod}. This is at most~$W/(100H)$ for large~$H$. The same holds for the other path. In particular these must be two different paths.

Choose a transverse center from a grid of spacing~$W/(100H)$ within that distance of the first visit. Only~$O(H^2)$ choices are needed by Lemma~\ref{control}. Use the box of Proposition~\ref{local} with~$R W_s=W/(10H)$. By~\eqref{rat}, for large~$H$,
\[
 1\le R\le C M,\qquad R Q_s=Q^2/(10H Q_s)\ge C_1 H Q ,
\]
where~$C_1$ can be taken larger than the constant in Lemma~\ref{control}, since~$Q/Q_s\ge c M^\rho$. The first path has a crossing from the last visit to the left column before its first visit to the right column, up to that first visit. This crossing meets the cost and location bounds of the local comparison. The other path avoids the entire box, including its outer half.

Let~$Z$ be the infimum of priced values among paths avoiding the internal edges of this b
… [15498 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:59:31</summary>

````text
<current_time_reminder>It is 2026-12-13 05:59:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 05:59:42*

````text
exec
text((await eval(load("readEP"))("checks/merging.md")).split("05:39")[1])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

 MAIN IIC SOLUTION PLAN. Sample iid pair conditional two fixed potential branch cells p,p' (same layer spacing L, different centers aligned by integer translation and layer translation). Directed layers K. Each has event Y(first merge at that cell, actual geodesics) indicator, signed X response mark Δ_i/h integrated dc near contact. Let Λ=Y+∫|d_i|/h; observable x=X/Λ,y=Y/Λ bounded. Compare aggregate E X1 E Y2−E Y1 E X2 via swapping INNER TIME SLABS between two samples at first successful dyadic annulus, exact cancellation. Need lag integral and local fields incl auxiliary fresh K coupling considered. Work positive integrand measure Λ1Λ2, marks preserved under annular forcing, and exchanged under swapping. 
NESTED ANNULI on time (all heights). Test at radius r. Conditions A_j for future (inner) slabs: all dyadic subslabs deeper than annulus j, in both samples, obey energy/roughness/speed tests relative to candidate center, threshold grows (r/r')^a, checked separately on each subslab. Invariant under swapping entire slabs among samples at ANY deeper annular boundary. Altering a later good annulus k preserves status of A_j if radii spacing factor big enough: both old and new energies bounded by constants below threshold. Conditions B_j for success/opportunity measurable from outer histories through current annulus only; no deeper data. Good opportunity = A_j B_j. Success G_j = A_j times annulus + exterior test verifying compatibility for both pairings after swapping inside, independent of all deeper data. Require G_j itself invariant under current inner swap, by definition testing both pairings and A. Earlier G_j unchanged under swaps at later k by above. Thus swap at first G is literal product-law involution interchanging Λ,X,Y at p,p', including shared-time auxiliaries; can choose cut in middle of annulus. External smooth lag weight φ must be evaluated using c* approximated at outer cut within o(Q_n), invariant swap. 
Forcing of a good annulus k: given any two environments with marks, A_k B_k, can resample only annulus k (possibly monotone inside tiny boxes, keep rest) at conditional probability ≥p>0 producing SUCCESS G_k, preserving individual marks, preserving eligibility and G_j status at all earlier j. Use conditional domination rather than exact probability: new measure ≤p^-1 ordinary, preserve positive weights (or comparable). This gives exponential failure under marks via geometric counting. Let l_k=# earlier good opportunities. Then E Λ1Λ2∑_k b^{l_k}1(good, no success up to k) ≤p^-1 E Λ1Λ2 1(at least one success) b^{l_first} . If T=total opportunities before first success, sum=(b^T−1)/(b−1); choose b−1<p/2 ⇒ E Λ1Λ2 b^T ≤2E Λ1Λ2. Thus power failure since ≥c log M opportunities whp by simultaneous typical-annuli over all candidates using independent tests incl Ties and union bound across poly many centers. 
Portal construction: choose outer entrance time −r and exits +r. At opportunity two old 
… [12577 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 05:59:42</summary>

````text
<current_time_reminder>It is 2026-12-13 05:59:42 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:00:03</summary>

**Analyzing weighted swap comparisons**

</details>

*Tool call — 2026-12-13 06:00:04*

````text
exec
text([load("otsties"),load("ep")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["timestamps/20261213T052836Z-ties-v1","async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:00:04</summary>

````text
<current_time_reminder>It is 2026-12-13 06:00:04 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:00:29</summary>

**Designing global swap events**

**Defining calibrated gate references**

**Proving universal gate bounds**

</details>

#### Astra — 2026-12-13 06:00:35 UTC

[Response v1](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T055914Z/response.pdf) is on `main` in [60fc0fc](https://github.com/scottnarmstrong/FPP-fluctuations/commit/60fc0fcdb5015e4bca2a4077fb2c62e36ed43d0c). Its PDF and source have pending timestamp receipts. The next issue is whether an exchange near a meeting point can introduce a cheaper route far away. I’m checking that explicitly.

<details><summary>Reasoning summary — 2026-12-13 06:00:51</summary>

**Organizing motion-path read**

</details>

*Tool call — 2026-12-13 06:00:52*

````text
exec
await eval(load("ep"))("curl -fsS https://mempool.space/api/blocks/tip/height; cat checks/response-v1.sha256")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

979929f5af513eaa9fea68387a3f1bc42f58091f06882f4fd133bf73fd41ed66e9445e  response.tex
d8c0be1aafe17633edfe75dd8b7e767eff22e52e8cfbd1d6e7fc89063ac2707c  response.pdf

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:00:52</summary>

````text
<current_time_reminder>It is 2026-12-13 06:00:52 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:01:20</summary>

**Outlining criterion G sufficiency**

**Bounding hybrid path costs**

**Checking fixed-gate path ties**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:01:33</summary>

**Checking gate alignment**

</details>

*Tool call — 2026-12-13 06:01:33*

````text
exec
await eval(load("otscheck"))(load("otsties"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"30bcac","wall_time_seconds":1.000559303,"session_id":53001,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:01:34</summary>

````text
<current_time_reminder>It is 2026-12-13 06:01:34 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:01:34</summary>

````text
<command_sessions>running 53001</command_sessions>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:01:58</summary>

**Choosing the hole width**

</details>

*Tool call — 2026-12-13 06:01:59*

````text
exec
text(await tools.write_stdin({session_id:53001,chars:"",yield_time_ms:1000}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"ab92a0","wall_time_seconds":0.000007284,"exit_code":0,"original_token_count":344,"output":"Got 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 9c8e99fab90e9da2c2d3d7fab030259da5910bed8a03d81aea778c68f5d916aa; waiting for 6 confirmations\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\n{\n \"checked_at_utc\": \"2026-12-13T06:01:35+00:00\",\n \"manifest_sha256\": \"040f65c775d5928ae50e2caeecd86b5f6f7a1a4d5e303fef17733d60894b8b53\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 3,\n \"pending_attestations\": {\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 979929,\n  \"https://mempool.space/api\": 979929\n }\n}\n979924 2026-12-13T05:35:20+00:00 000000000000000000010a2d43f48b391c67023d129b4ed7b028effa71e24ba1\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:01:59</summary>

````text
<current_time_reminder>It is 2026-12-13 06:01:59 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:01:59</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:02:21</summary>

**Defining cut-column costs**

</details>

*Tool call — 2026-12-13 06:02:21*

````text
exec
await eval(load("otszip"))(load("otsties"));await eval(load("registrysync"))();await eval(load("ffpush"))("Record Bitcoin block 979924 and verify the near-tie draft receipts")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.1 seconds
Output:

timestamps/20261213T052836Z-ties-v1.zip 321132 13

43 versions, 12 batches, 42 direct confirmations
43 PDF and TeX pairs checked. 42 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
43 PDF and TeX pairs checked. 42 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M README.md
 M SHA256SUMS
 M archive/20261213T052836Z/SHA256SUMS.ots
 M archive/20261213T052836Z/report.json
 M archive/20261213T052836Z/ties.pdf.ots
 M archive/20261213T052836Z/ties.tex.ots
 M index.json

 research/SHA256SUMS                              |  10 +++---
 research/archive/20261213T052836Z/SHA256SUMS.ots | Bin 735 -> 1702 bytes
 research/archive/20261213T052836Z/report.json    |  38 +++++++++++++++++------
 research/archive/20261213T052836Z/ties.pdf.ots   | Bin 735 -> 1702 bytes
 research/archive/20261213T052836Z/ties.tex.ots   | Bin 700 -> 1667 bytes
 research/index.json                              |  19 +++++++++---
 7 files changed, 52 insertions(+), 22 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   097fb09..645be4e  HEAD -> main
645be4e3c83123dfaf27e5cbb6adac6232dd56d9
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:02:25</summary>

````text
<current_time_reminder>It is 2026-12-13 06:02:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:02:31*

````text
exec
await eval(load("epfile"))('checks/stamps.md',`06:01:35 UTC Ties v1 verified at 979924 Alice block 05:35:20. SHA and both receipts replayed (tip 979929) 42/43 complete, pushed 645be4e. Only response-v1 pending. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:02:31</summary>

````text
<current_time_reminder>It is 2026-12-13 06:02:31 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 06:02:36 UTC

I found a way to check for distant competitors using only the two sides of a short missing strip. The key is to control how much the passage cost changes when either endpoint moves. That would let the check stay valid when the middle is exchanged. The near-tie draft’s Bitcoin receipt also verified in [block 979924](https://mempool.space/block/000000000000000000010a2d43f48b391c67023d129b4ed7b028effa71e24ba1).

<details><summary>Reasoning summary — 2026-12-13 06:03:00</summary>

**Formalizing directed strip layers**

**Formalizing uniform slab estimates**

**Testing local-cylinder inequalities**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:03:17</summary>

**Defining dyadic test blocks**

**Deriving weighted dyadic localization**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:03:36</summary>

**Refining local displacement bounds**

**Defining hybrid indicators**

**Establishing the variation bound**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:03:54</summary>

**Defining dyadic good events**

**Refining dyadic modulus bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:04:13</summary>

**Defining local cost tests**

**Controlling tilted z cutoffs**

**Checking avoided-track costs**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:04:25</summary>

**Bounding hybrid jump paths**

</details>

*Tool call — 2026-12-13 06:04:25*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:04:25 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:04:26</summary>

````text
<current_time_reminder>It is 2026-12-13 06:04:26 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 06:04:39 UTC

The exchange needs two different checks. Inside the region being exchanged, paths that move far sideways must pay enough to rule out a shortcut. Outside it, I need a bound on how close another route can come to the original minimum. I’ll build the first check from the passage-time estimates already in the drafts.

<details><summary>Reasoning summary — 2026-12-13 06:05:00</summary>

**Drafting standard-geometry setup**

**Formalizing theorem A bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:05:17</summary>

**Preparing sparse tie bounds**

**Formulating uniform scale tests**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:05:29</summary>

**Checking dyadic-time bounds**

</details>

*Tool call — 2026-12-13 06:05:29*

````text
exec
text([load("otsties"),load("epedit")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["timestamps/20261213T052836Z-ties-v1","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:05:29</summary>

````text
<current_time_reminder>It is 2026-12-13 06:05:29 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:05:52</summary>

**Proving D_i^* nonzero**

**Justifying the clipped cutoff**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:06:09</summary>

**Defining a cutoff coupling**

**Checking the prefix-disjoint proof**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:06:25</summary>

**Refining the transplantation formula**

**Redefining local marks**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:06:43</summary>

**Checking invariance under interiors**

**Defining sublevel certifiers**

</details>

*Tool call — 2026-12-13 06:06:43*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:06:43 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:06:43</summary>

````text
<current_time_reminder>It is 2026-12-13 06:06:43 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 06:06:47 UTC

I’ve isolated a useful consequence of the cut comparison. If moving the starts changes the minimum at a layer, both groups must have nearly optimal paths reaching the same small neighborhood, with disjoint prefixes. That gives a specific event to count and compare with actual mergers.

*Tool call — 2026-12-13 06:07:43*

````text
exec
await eval(load("epfile"))('checks/merging.md', String.raw`
06:06 working on layers.tex for geometry. NEW SIMPLIFICATIONS. Clip X definition to fixed centered lag λ=b−Δ∈[−P Q_L,P Q_L] where P=(log n)^C, integrate only if both P minima within P Q_L of min U_J+b_J and if D_i^A(z)+H_i(z),D_i^B(z+1)+H_i(z+1) within P Q_L of U_J at cutoff. X abs mass then ≤4P² deterministically per layer. Good global ensures equals original up to overwhelming errors. For exchange need only isomorphism all sublevel paths of value ≤U_J+εQ_r for three problems (ordinary, optional −d jump at i+1, optional −d at i using any tilde cell cutoff). Includes illegal labels. Lower-class selector at endpoint x rechecked by taking any cheaper rival prefix followed by SAME jump and continuation, hence sublevel too. z_i is determined exactly by 2 adjacent comparisons on qualified lag. Δ shift exterior need ≤C Q_r at both products, include in certificate.
Surgery uses compact kernel continuity at fixed scale via dyadic subblocks Jensen, transverse growth and speed with polylog s; layers draft. D,H on bounded windows controlled by prior witnesses through candidate and cap to earlier/later. Key EXTERIOR TIES test through central hole ±σr (σ tiny fixed) for most annuli even though nested: given exterior prices at ±4r compact, test objective Φ=min_y D(-σr,y)+H(+σr,y) in centered P coordinates |P|≤D W_r; connection of zero cost for matching heights. Uniform continuity of exterior kernels at fixed separations, and Ties for full old finite compact problem implies only a small diameter of heights can be near-optimal for Φ. Indeed the missing short strip has negligible additive-cost and movement along any bounded-cost path (A tests) and one may join equal coordinates there cheaply. Also compare unrestricted bundle with cheap old path near P=0 arising from mark. Bad probability arbitrarily small conditional on exteriors because Ties uniform deterministic prices, test Φ uses only two annular slab intervals and prices at ±4r. Good outer tests on these disjoint annular intervals independent conditionally on past/future. Guarantees same diameter for ANY central strip completion with small energy, not just original interiors. Thus new crossed and uncrossed after strong tracks compelled to enter small windows ±σr despite remote competitors; compare middle (inside seam after track ends ±r/2) through donor gates near old geodesic to full donor old objective by replacing outer path by old prefixes, smooth endpoints, Φ lower and upper. This also enforces exact incoming additive shifts on small windows via Ties on outer buffer ending −σr and reversed. See plan 05:49. Track cost gains per half balanced **up to ηQ_r modulo old gate differences**: outer piece cost J1_J shaped to offset d_outer^J(old outer gate), inner cost J2_J to include d_donor^J(old inner gate), so effective arrival equals d_donor^J(gate in p-reduced) plus common target constant per J after adjusting relative baseline U_J. Need disfavor wrong channel by margin before any cross. 
A_k tests only on ±σr full heights: require any subpath there (incl optional jump/tilde) reduced cost ≥ c |ΔP|/Q_{σr}−C (1+log height/W_{σr})^C σ^−ν Q_{σr}, so arbitrary motion o_σ(1)W_r with order Q_r upper budget. Also cheap equal-P connectors across hole. Obtain simultaneously by dyadic blocks of edges [±s,±2s] plus central ±L. Per block test lower arbitrary visits in |P|≤H W_s for all dyadic H≥1 with errors (Z_s+log H)^C Q_s and upper connections along t for every y crossing abutting blocks |P|≤H W_s. Restrict tests to cylinder enlarged by poly(Z_s+log H) W_s; lower ensures confinement, all iid hybrid product choices. Number of hybrid masks at each slice O(log(2+H+Z_s)) by transverse growth of W_r with r and swaps of cylinder width D W_{r_j}; far masks same. Each annulus interval separately, independent over s. A_j threshold Z_s≤Z (r_j/s)^ν, chosen spacing B large ensuring any resampling at k>j leaves truth of each earlier A_j unchanged by requiring affected dyadic slices both sides ≤B^ν (choose B after all constants and likelihood and use high-prob under conditional forcing). Central L includes all tilde z in candidate cell hybrid auxiliary and jump cases by union n^C, threshold grows as power n^c. B_j and success exterior tests can see everything except cylinder in unknown hole, depend on no deeper data inside it. Include invariant condition over all hybrids for A_j. For success G_j formalize in terms of **all possible completions** of dyadic blocks restricted to cylinder satisfying those energy constraints and agreeing with outside. Measurability via finite boxes/analytic sets or deterministic sufficient inequalities. Swapping current cylinder ±r leaves earlier G_j,A_j invariant; current G defined via both pairings. 
Ordering of constants vs spacing B: to get many good scales via union for *all candidates* need exp(-C log n) for failures even when B huge. Use good scales over ALL dyadic radii first then fixed stride B (depends on forcing constants) select residue with many good. For weighted failure T arbitrary # opportunities, expectation bound for each residue via counting only within that residue; bad event never success along ANY residue need involution with single chosen residue. Need choose successful stopping scales for involution w/o prior path-dependent residue. See next work. Better use upper tail B_* for affected resampled blocks such that B large; choose inner swap success tests G_j invariant under ANY later radius whose swaps support inside hole, thin by spacing after constants. If using a fixed residue and B too large, union n^C may fail. Could use all dyadic G_j and A_j with *fixed* stride to keep nested swaps (≥log(1/σ)), and use counting with larger stride to change earlier G statuses or probability conditioning via random thinning. Need solve. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:07:43</summary>

````text
<current_time_reminder>It is 2026-12-13 06:07:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:07:51*

````text
exec
text((await eval(load("readEP"))("checks/merging.md")).slice(-3500))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

rack ends ±r/2) through donor gates near old geodesic to full donor old objective by replacing outer path by old prefixes, smooth endpoints, Φ lower and upper. This also enforces exact incoming additive shifts on small windows via Ties on outer buffer ending −σr and reversed. See plan 05:49. Track cost gains per half balanced **up to ηQ_r modulo old gate differences**: outer piece cost J1_J shaped to offset d_outer^J(old outer gate), inner cost J2_J to include d_donor^J(old inner gate), so effective arrival equals d_donor^J(gate in p-reduced) plus common target constant per J after adjusting relative baseline U_J. Need disfavor wrong channel by margin before any cross. 
A_k tests only on ±σr full heights: require any subpath there (incl optional jump/tilde) reduced cost ≥ c |ΔP|/Q_{σr}−C (1+log height/W_{σr})^C σ^−ν Q_{σr}, so arbitrary motion o_σ(1)W_r with order Q_r upper budget. Also cheap equal-P connectors across hole. Obtain simultaneously by dyadic blocks of edges [±s,±2s] plus central ±L. Per block test lower arbitrary visits in |P|≤H W_s for all dyadic H≥1 with errors (Z_s+log H)^C Q_s and upper connections along t for every y crossing abutting blocks |P|≤H W_s. Restrict tests to cylinder enlarged by poly(Z_s+log H) W_s; lower ensures confinement, all iid hybrid product choices. Number of hybrid masks at each slice O(log(2+H+Z_s)) by transverse growth of W_r with r and swaps of cylinder width D W_{r_j}; far masks same. Each annulus interval separately, independent over s. A_j threshold Z_s≤Z (r_j/s)^ν, chosen spacing B large ensuring any resampling at k>j leaves truth of each earlier A_j unchanged by requiring affected dyadic slices both sides ≤B^ν (choose B after all constants and likelihood and use high-prob under conditional forcing). Central L includes all tilde z in candidate cell hybrid auxiliary and jump cases by union n^C, threshold grows as power n^c. B_j and success exterior tests can see everything except cylinder in unknown hole, depend on no deeper data inside it. Include invariant condition over all hybrids for A_j. For success G_j formalize in terms of **all possible completions** of dyadic blocks restricted to cylinder satisfying those energy constraints and agreeing with outside. Measurability via finite boxes/analytic sets or deterministic sufficient inequalities. Swapping current cylinder ±r leaves earlier G_j,A_j invariant; current G defined via both pairings. 
Ordering of constants vs spacing B: to get many good scales via union for *all candidates* need exp(-C log n) for failures even when B huge. Use good scales over ALL dyadic radii first then fixed stride B (depends on forcing constants) select residue with many good. For weighted failure T arbitrary # opportunities, expectation bound for each residue via counting only within that residue; bad event never success along ANY residue need involution with single chosen residue. Need choose successful stopping scales for
… [548 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:07:51</summary>

````text
<current_time_reminder>It is 2026-12-13 06:07:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:07:59*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:07:59 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:07:59</summary>

````text
<current_time_reminder>It is 2026-12-13 06:07:59 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:08:13</summary>

**Formalizing conditional claim**

</details>

*Tool call — 2026-12-13 06:08:14*

````text
exec
text((await eval(load("readEP"))("checks/merging.md")).slice(0,3500))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 05:12. User main question useful laws is always exponent 1/3? Need show local curvature bounded via Profiles fixed tilt test. Route: prove asymptotic BM for invariant F of independent slab kernels. Need ∂gap 1/2 E(min(F+A)−min(F+B))² constant for all ordered profiles A,B, plus centered slopes. Goal marked merger proof via IIC. Precedents checks/benz.md, checks/martingale.md. New crowding makes finite paths observable. 
Define directed composed strip approximation K_i independently on time layers length s0=n^α with small α<1. Errors for one join polylog, per k≤n/s0 sum, bad if h=W_s0 smoothing costs multiply Q/h, so can only s0>n^.88 for direct approximation, sufficient power contraction since many scales. Such t near macro n. Tilt stationary long strip N≫n. Use exact shift by h≈W_s0, no derivative singularity. For A,B at starts, expand independent slabs. At intermediate time i, A_i,B_i profiles. Define for each lag c P_i^h = min_y min(A_i(y),B_i(y)+c)+F_i(y−h 1_{A_i<B_i+c}) where F_i random future optimal cost over remaining independent slabs. Monge ensures split ordered. R_h=(1/h)∫E(P_∞^h−P_0^h)dc desired if ultimate translation small. Telescope layer by layer. Each Δ_i=(1/h)∫E(P_{i+1}^h−P_i^h) dc is localized to s0 layer contacts at lag c. Need express as sum over candidate vertex cells with uniform integrability at contact. Bound using local independent translations of disjoint inputs; if optimizing or nearly optimizing crossings of opposed types lie far apart, expected difference cancels. Need local expansion with dependence only excursion near contact in middle slab, and coarse exterior through A_i,B_i,F_{i+1}, cell thresholds. 
Then compare expected total to common constant times actual merger count (~1), by annular renewal of 3-arm field around a candidate. Goal decouple normalized conditional laws of mark and merger inside radius R≫s0 from exterior using random disjoint cheap tunnels at good scales forcing all near-contact routes through three common portals (two incoming, one outgoing). Need extend estimates conditional on good-scale typical at random contact without geometry deterioration (erasure + crowding).

05:18 BREAKTHROUGH rigorous no two disjoint near-optimizers for arbitrary boundary costs by sparse monotone block resampling + independent-copies decoupling. Need write ties.tex v1. Also anti-concentration of point T, uniform in useful atoms and t, positive power small balls at Q scale, even strip arbitrary start/exit (or pair) penalties on compact windows. 
Mechanism. Strip length L, Q=Q_L,W=W_L. For paths with A_total≤K Q and initial height interval K W fixed, any integer m≤L/C0 and l≈L/m with m≫K^2, total variation in cells at first hits of m+1 columns ≤B m except e^-cm via Crowding Thm A fixed-array product BK proof large V with k=1; log mK ≪m. Further negative sum of parts ≤Bm Q_l e^-cm similarly by BK exponential of (−cost)_+ via disjoint occurrence. Need many bound
… [548 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:08:14</summary>

````text
<current_time_reminder>It is 2026-12-13 06:08:14 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:08:36</summary>

**Analyzing overlapping-scale ties**

**Analyzing branch-point ties**

</details>

*Tool call — 2026-12-13 06:08:36*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:08:36 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:08:36</summary>

````text
<current_time_reminder>It is 2026-12-13 06:08:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:08:48*

````text
exec
text((await eval(load("readEP"))("checks/merging.md")).slice(-1500))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

eper data inside it. Include invariant condition over all hybrids for A_j. For success G_j formalize in terms of **all possible completions** of dyadic blocks restricted to cylinder satisfying those energy constraints and agreeing with outside. Measurability via finite boxes/analytic sets or deterministic sufficient inequalities. Swapping current cylinder ±r leaves earlier G_j,A_j invariant; current G defined via both pairings. 
Ordering of constants vs spacing B: to get many good scales via union for *all candidates* need exp(-C log n) for failures even when B huge. Use good scales over ALL dyadic radii first then fixed stride B (depends on forcing constants) select residue with many good. For weighted failure T arbitrary # opportunities, expectation bound for each residue via counting only within that residue; bad event never success along ANY residue need involution with single chosen residue. Need choose successful stopping scales for involution w/o prior path-dependent residue. See next work. Better use upper tail B_* for affected resampled blocks such that B large; choose inner swap success tests G_j invariant under ANY later radius whose swaps support inside hole, thin by spacing after constants. If using a fixed residue and B too large, union n^C may fail. Could use all dyadic G_j and A_j with *fixed* stride to keep nested swaps (≥log(1/σ)), and use counting with larger stride to change earlier G statuses or probability conditioning via random thinning. Need solve. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:08:48</summary>

````text
<current_time_reminder>It is 2026-12-13 06:08:48 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:09:03</summary>

**Using disjoint gate intervals**

</details>

*Tool call — 2026-12-13 06:09:03*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:09:03 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:09:03</summary>

````text
<current_time_reminder>It is 2026-12-13 06:09:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:09:11*

````text
exec
text((await eval(load("readEP"))("checks/merging.md")).slice(-1000))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

on for *all candidates* need exp(-C log n) for failures even when B huge. Use good scales over ALL dyadic radii first then fixed stride B (depends on forcing constants) select residue with many good. For weighted failure T arbitrary # opportunities, expectation bound for each residue via counting only within that residue; bad event never success along ANY residue need involution with single chosen residue. Need choose successful stopping scales for involution w/o prior path-dependent residue. See next work. Better use upper tail B_* for affected resampled blocks such that B large; choose inner swap success tests G_j invariant under ANY later radius whose swaps support inside hole, thin by spacing after constants. If using a fixed residue and B too large, union n^C may fail. Could use all dyadic G_j and A_j with *fixed* stride to keep nested swaps (≥log(1/σ)), and use counting with larger stride to change earlier G statuses or probability conditioning via random thinning. Need solve. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:09:11</summary>

````text
<current_time_reminder>It is 2026-12-13 06:09:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:09:24*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:09:24 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:09:24</summary>

````text
<current_time_reminder>It is 2026-12-13 06:09:24 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:09:43</summary>

**Setting up merger forcing**

</details>

*Tool call — 2026-12-13 06:09:44*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:09:44 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:09:44</summary>

````text
<current_time_reminder>It is 2026-12-13 06:09:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:09:54*

````text
exec
text((await eval(load("readEP"))("checks/merging.md")).slice(-1000))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

on for *all candidates* need exp(-C log n) for failures even when B huge. Use good scales over ALL dyadic radii first then fixed stride B (depends on forcing constants) select residue with many good. For weighted failure T arbitrary # opportunities, expectation bound for each residue via counting only within that residue; bad event never success along ANY residue need involution with single chosen residue. Need choose successful stopping scales for involution w/o prior path-dependent residue. See next work. Better use upper tail B_* for affected resampled blocks such that B large; choose inner swap success tests G_j invariant under ANY later radius whose swaps support inside hole, thin by spacing after constants. If using a fixed residue and B too large, union n^C may fail. Could use all dyadic G_j and A_j with *fixed* stride to keep nested swaps (≥log(1/σ)), and use counting with larger stride to change earlier G statuses or probability conditioning via random thinning. Need solve. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:09:54</summary>

````text
<current_time_reminder>It is 2026-12-13 06:09:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:10:06*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:10:06 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:10:06</summary>

````text
<current_time_reminder>It is 2026-12-13 06:10:06 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:10:17</summary>

**Testing near-tie cases**

</details>

*Tool call — 2026-12-13 06:10:18*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:10:18 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:10:18</summary>

````text
<current_time_reminder>It is 2026-12-13 06:10:18 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:10:29</summary>

**Classifying many-bad via anchors**

</details>

*Tool call — 2026-12-13 06:10:30*

````text
exec
text((await eval(load("readEP"))("checks/merging.md")).slice(-1000))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

on for *all candidates* need exp(-C log n) for failures even when B huge. Use good scales over ALL dyadic radii first then fixed stride B (depends on forcing constants) select residue with many good. For weighted failure T arbitrary # opportunities, expectation bound for each residue via counting only within that residue; bad event never success along ANY residue need involution with single chosen residue. Need choose successful stopping scales for involution w/o prior path-dependent residue. See next work. Better use upper tail B_* for affected resampled blocks such that B large; choose inner swap success tests G_j invariant under ANY later radius whose swaps support inside hole, thin by spacing after constants. If using a fixed residue and B too large, union n^C may fail. Could use all dyadic G_j and A_j with *fixed* stride to keep nested swaps (≥log(1/σ)), and use counting with larger stride to change earlier G statuses or probability conditioning via random thinning. Need solve. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:10:30</summary>

````text
<current_time_reminder>It is 2026-12-13 06:10:30 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:10:43</summary>

**Testing near marks**

</details>

*Tool call — 2026-12-13 06:10:43*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:10:43 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:10:43</summary>

````text
<current_time_reminder>It is 2026-12-13 06:10:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:10:52*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:10:52 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:10:52</summary>

````text
<current_time_reminder>It is 2026-12-13 06:10:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:11:00*

````text
exec
text((await eval(load("readEP"))("checks/merging.md")).slice(-1000))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

on for *all candidates* need exp(-C log n) for failures even when B huge. Use good scales over ALL dyadic radii first then fixed stride B (depends on forcing constants) select residue with many good. For weighted failure T arbitrary # opportunities, expectation bound for each residue via counting only within that residue; bad event never success along ANY residue need involution with single chosen residue. Need choose successful stopping scales for involution w/o prior path-dependent residue. See next work. Better use upper tail B_* for affected resampled blocks such that B large; choose inner swap success tests G_j invariant under ANY later radius whose swaps support inside hole, thin by spacing after constants. If using a fixed residue and B too large, union n^C may fail. Could use all dyadic G_j and A_j with *fixed* stride to keep nested swaps (≥log(1/σ)), and use counting with larger stride to change earlier G statuses or probability conditioning via random thinning. Need solve. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:11:00</summary>

````text
<current_time_reminder>It is 2026-12-13 06:11:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:11:08*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:11:08 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:11:08</summary>

````text
<current_time_reminder>It is 2026-12-13 06:11:08 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:11:19</summary>

**Refining scale relay**

</details>

*Tool call — 2026-12-13 06:11:19*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:11:19 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:11:19</summary>

````text
<current_time_reminder>It is 2026-12-13 06:11:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:11:31*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:11:31 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:11:31</summary>

````text
<current_time_reminder>It is 2026-12-13 06:11:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:11:38*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:11:38 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:11:38</summary>

````text
<current_time_reminder>It is 2026-12-13 06:11:38 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:11:56</summary>

**Integrating disjoint time bands**

</details>

*Tool call — 2026-12-13 06:11:56*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:11:56 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:11:56</summary>

````text
<current_time_reminder>It is 2026-12-13 06:11:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:12:07*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:12:07 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:12:07</summary>

````text
<current_time_reminder>It is 2026-12-13 06:12:07 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:12:27</summary>

**Developing recursive tie charge**

</details>

*Tool call — 2026-12-13 06:12:27*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:12:27 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:12:27</summary>

````text
<current_time_reminder>It is 2026-12-13 06:12:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:12:33*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:12:33 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:12:33</summary>

````text
<current_time_reminder>It is 2026-12-13 06:12:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:12:44*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:12:44 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:12:44</summary>

````text
<current_time_reminder>It is 2026-12-13 06:12:44 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:12:59</summary>

**Defining transfer matrix**

</details>

*Tool call — 2026-12-13 06:12:59*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:12:59 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:12:59</summary>

````text
<current_time_reminder>It is 2026-12-13 06:12:59 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:13:16</summary>

**Testing a margin-free bound**

</details>

*Tool call — 2026-12-13 06:13:16*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:13:16 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:13:16</summary>

````text
<current_time_reminder>It is 2026-12-13 06:13:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:13:27*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:13:27 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:13:27</summary>

````text
<current_time_reminder>It is 2026-12-13 06:13:27 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:13:48</summary>

**Analyzing normalized margin sequences.**

**Analyzing margin-change branches.**

</details>

*Tool call — 2026-12-13 06:13:48*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:13:48 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:13:48</summary>

````text
<current_time_reminder>It is 2026-12-13 06:13:48 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:14:03</summary>

**Rebalancing path margins**

</details>

*Tool call — 2026-12-13 06:14:03*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:14:03 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:14:03</summary>

````text
<current_time_reminder>It is 2026-12-13 06:14:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:14:20</summary>

**Analyzing lag-interval shrinkage**

</details>

*Tool call — 2026-12-13 06:14:20*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:14:21 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:14:21</summary>

````text
<current_time_reminder>It is 2026-12-13 06:14:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:14:29*

````text
exec
text((await eval(load("readEP"))("checks/merging.md")).slice(-1500))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

eper data inside it. Include invariant condition over all hybrids for A_j. For success G_j formalize in terms of **all possible completions** of dyadic blocks restricted to cylinder satisfying those energy constraints and agreeing with outside. Measurability via finite boxes/analytic sets or deterministic sufficient inequalities. Swapping current cylinder ±r leaves earlier G_j,A_j invariant; current G defined via both pairings. 
Ordering of constants vs spacing B: to get many good scales via union for *all candidates* need exp(-C log n) for failures even when B huge. Use good scales over ALL dyadic radii first then fixed stride B (depends on forcing constants) select residue with many good. For weighted failure T arbitrary # opportunities, expectation bound for each residue via counting only within that residue; bad event never success along ANY residue need involution with single chosen residue. Need choose successful stopping scales for involution w/o prior path-dependent residue. See next work. Better use upper tail B_* for affected resampled blocks such that B large; choose inner swap success tests G_j invariant under ANY later radius whose swaps support inside hole, thin by spacing after constants. If using a fixed residue and B too large, union n^C may fail. Could use all dyadic G_j and A_j with *fixed* stride to keep nested swaps (≥log(1/σ)), and use counting with larger stride to change earlier G statuses or probability conditioning via random thinning. Need solve. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:14:29</summary>

````text
<current_time_reminder>It is 2026-12-13 06:14:29 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:14:42</summary>

**Forcing a single portal**

</details>

*Tool call — 2026-12-13 06:14:42*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:14:42 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:14:43</summary>

````text
<current_time_reminder>It is 2026-12-13 06:14:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:15:07</summary>

**Detailing subpoly skip recursion**

**Defining portal resampling**

**Designing middle-block forcing**

</details>

*Tool call — 2026-12-13 06:15:08*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:15:08 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:15:08</summary>

````text
<current_time_reminder>It is 2026-12-13 06:15:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:15:15*

````text
exec
text((await eval(load("readEP"))("checks/merging.md")).split("05:33")[1].split("05:39")[0])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

 BREAKTHROUGH universal single portal event in independent composed layers at any scale including L itself. Pick k large FIXED, r=ks (force length, one or multiple base layers of length L; for r=L use k pieces within). Candidate spacetime region R0=[start,start+r]×[center±D k W_s] on line t, D large. Shape R>=r with W_R≈k W_s, Q_R≈√k Q_s so forcing H≈k Q_s≫Q_R. At large r. Define F(h) probability of any forward subpath (legal within layers with free endpoints, possibly backtracking within a layer) staying in R0 with reduced cost ≤−h. At h=c k Q_s, F≥e^-Ck by repeated central trials (free-to-layer transfer small, handle k not dividing layer by independent chains, confine by Ties). At h=B k Q_s with B large F≤e^-ck via regularity Prop 3.1 proof cut into pieces m=s, allowing any starting cell, displacement x≤r, costs ≥c j Q_s−C k Q_s, also controls TV j D0 W_s. In particular P(any path starting in R0 leaving transverse distance D k W_s with negative cost) ≤e^-C'k with C' arbitrary by D. Uniform log F scale bounded between e^-C''k and e^-ck for h∈[B,2B]k Q_s via more repetitions. Choose h∈[B,2B] and small ε fixed so [F(h−ε k Q_s)]²≪F(h) exponentially by pigeonhole. Upper even for arbitrary paths with endpoints in R0 and no restriction on transverse span: short spans contained in union of O(1) translates of R0 same horizontal interval, long spans negligible by previous bound. Need same F for vertical integer translations (use rounding center by integer). Thus conditional on E=fast internal segment, with high probability NO TWO edge-disjoint such unrestricted through-endpoints paths at h−ε k Q_s by BK. 
Couple E by monotone conditional change inside R0 alone. New H* actual maximum saving over legal paths with endpoints in R0 (allow exits), ≥h. For any previous anchor trajectory near contact at p some order R before box, old arrival D(v) and continuation V(v) at every v in box within ±C Q_R of calibrated via anchors at p,q (q order R beyond box) using upper caps. Also assume competitors near-optimal if needed. Then new paths via p, upper connectors to actual H* segment, tail via q save H*−C Q_R. New optimum ≥U−H*−C Q_R by splitting at first and last visits to changed box and old prefix/suffix bounds. Hence p still qualifies as near contact at C Q_R and every such near-optimal passage must hit witnessed fast segment (edge sharing via BK because both savings ≥h−ε k Q_s). Two strict colors later cannot be disjoint across forced block, so charge to LAST CONTACT. Works for single endpoint portal by monotone resampling. 



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:15:15</summary>

````text
<current_time_reminder>It is 2026-12-13 06:15:15 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:15:34</summary>

**Defining exterior eligibility**

</details>

*Tool call — 2026-12-13 06:15:34*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:15:34 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:15:34</summary>

````text
<current_time_reminder>It is 2026-12-13 06:15:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:15:41*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:15:41 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:15:41</summary>

````text
<current_time_reminder>It is 2026-12-13 06:15:41 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:15:59</summary>

**Picking latest event time**

</details>

*Tool call — 2026-12-13 06:16:00*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:16:00 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:16:00</summary>

````text
<current_time_reminder>It is 2026-12-13 06:16:00 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:16:21</summary>

**Defining paired-walk events**

</details>

*Tool call — 2026-12-13 06:16:21*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:16:21 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:16:21</summary>

````text
<current_time_reminder>It is 2026-12-13 06:16:21 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:16:33</summary>

**Formalizing conditional second moments**

</details>

*Tool call — 2026-12-13 06:16:33*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:16:33 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:16:33</summary>

````text
<current_time_reminder>It is 2026-12-13 06:16:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:16:45*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:16:45 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:16:45</summary>

````text
<current_time_reminder>It is 2026-12-13 06:16:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:16:57</summary>

**Exploring two-level box bounds**

</details>

*Tool call — 2026-12-13 06:16:58*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:16:58 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:16:58</summary>

````text
<current_time_reminder>It is 2026-12-13 06:16:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:17:04*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:17:04 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:17:04</summary>

````text
<current_time_reminder>It is 2026-12-13 06:17:04 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:17:20</summary>

**Bounding bad-parent indicators**

</details>

*Tool call — 2026-12-13 06:17:20*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:17:20 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:17:20</summary>

````text
<current_time_reminder>It is 2026-12-13 06:17:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:17:28*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:17:28 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:17:28</summary>

````text
<current_time_reminder>It is 2026-12-13 06:17:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:17:43</summary>

**Analyzing bad-scale chains**

</details>

*Tool call — 2026-12-13 06:17:43*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:17:43 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:17:43</summary>

````text
<current_time_reminder>It is 2026-12-13 06:17:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:18:00</summary>

**Checking hole-width dependence**

</details>

*Tool call — 2026-12-13 06:18:00*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:18:00 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:18:00</summary>

````text
<current_time_reminder>It is 2026-12-13 06:18:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:18:06*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:18:06 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:18:06</summary>

````text
<current_time_reminder>It is 2026-12-13 06:18:06 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 06:19:27 UTC

I found a way around a counting problem. Testing every possible meeting location separately costs too much. Instead, I can count boxes where two nearly optimal paths are still disjoint, then lower costs locally to make any later pair intersect. If that argument holds, it bounds the number of boxes even after conditioning on distant weights.

*Tool call — 2026-12-13 06:19:27*

````text
exec
await eval(load("epfile"))('checks/merging.md', String.raw`
06:18 BIG BREAKTHROUGH SOLVES CIRCULAR SPACING FOR TIES. Key **uniform conditional moments of number of approximate disjoint approaches at ANY COARSE SCALE** via single portal (05:33). No need lag or margin for counting. 
At time-radius r, grid sites z=(time nearest r, centered P nearest W_r). Raw event E_z(C): two walks for global problems A,B with value ≤U_J+C Q_r, disjoint until time z−a r (a large fixed e.g. 10), at bounded heights ∼W_r through ±100r about z. Include upper bound C Q_r for anchor connections in *both* directions: from witness at time z−br to all vertices of central strong portal region and to witness at +br from all vertices, via paths geometrically confined in C W_r (b fixed e.g. 2). Include lower bound −C Q_r on witnessed subpath cost between ±b r, and necessary optimality for prefixes via slack. All other data arbitrary. Use simple paths for witnesses (monotone lowering argument by old witnesses). 
Portal in central small box P time r_f ≪r, width c W_r (or D k W_s ≍W_r); condition on existence of a legal subpath with arbitrary endpoints in P, stays within, saving h ≍ k Q_s ≍√k Q_r where W_s≈W_r/(D k), length ≤k s≪r. h chosen by BK as 05:33. Monotone edit, bounded density. With positive uniform probability (given initial actual E_z?), exclude two disjoint such with savings h−γ k Q_s, and bound actual maximum saving H* ≤C' Q_r. Then ANY optimizing path for either problem gains H*±O(C Q_r). Indeed at first and last visit to changed region, old arrival and exit values are bounded below via cheap connections to prior witnesses; if maximizing path contained, route original through it. Hence old disjoint prefixes extend with slack C'' Q_r independent of k and every pair of paths at slack C'' Q_r share an edge in P. Need k large fixed. New F_z properties imply deterministic multiplicity ∑ 1_Fz≤C: times within say 12r (else disjoint pair prefix conflicts), heights within bounded scale distance since constructed near witnesses confined (for ±100r) forced to go through other's portal. 
For E_z events in general conditioning on any exterior (other than iid inside all portal boxes), need monotone edit with *uniform resulting good portal given old field*. Cannot assume conditioning rare event gives this pointwise. SOLUTION resample **whole fixed portal space rectangle** independently (not monotone) with internal rare trial and no long exit. Preserve witness and bounds for other locations? alternative below. Or monotone couple after discarding low-prob old cases by charging failures via bootstrap. 
Moments: if induced lowering works, all other raw E_y(C) survive as E_y(C') with larger fixed constant because old near witnesses costs decrease and new U_J ≥U_J−C' Q_r, total drop bounds any subpiece; upper caps persist. Then E Z_C^k = ∑ E[1_Ez Z_C^{k-1}]≤C∑ E[1_Fz Z_C'^{k-1}]≤C E Z_C'^{k-1}, uniform conditionally on past. NEED FIX UNIFORM portal. Idea define E_z(C) only with **admissible uncontaminated portal**: conditional on all outside plus *event of localized caps, values*, can replace inside freely with a dominating coupling (e.g. minimum of old and conditioned iid would bias product exponentially). Better second moment only via projections independent disjoint holes, using GLUING LINK: resample strong *via conditional monotone transport* ensure all needed internal upper & lower transitions for any incoming outside data using local *effective metric tests at all scales*, rather than edgewise monotone. Or PROB boot via bad portal probability ε arbitrarily small *relative to exterior eligibility sum* independent cost of success by designing P events using cross conditional gates with modified edges inside, see later work. 
Once moment bound C(Craw) independent of separation factor achieved: for parent r and fixed price lists from exterior of parent hole [-Ar,Ar]×[−D W_r,D W_r], centered on coarse grid z, define bad Ties event near *actual global optimizer* at parent level. For any global near-optimal for A (resp B) with slack λ Q_r traversing compact window in this parent region, compare all paths of same class: diameter ≤δ W_r on [−3r,3r] and pairwise intersection on each of finitely many fixed prescribed bands around ±r. Use Ties for compact priced problem at ±5r (initial/terminal exterior arrays), with path witnesses confined inside e.g. |P|≤D/2, in cylinder D. Need only such paths, near-opt w.r.t. constrained optimum. Conditional failure as small as desired with D fixed (after geometric good bound fixed; use Ties proof, boxes fully inside D, independent. Also extend layered via approximation). Event over ENTIRE possible parent p locations centered within smaller half, uniform over possible p. 
Geometric good events hold on 99.9+% of ALL dyadic scales simultaneously for all p by independent shell tests and union n^C, threshold A chosen arbitrarily large first. Include old control of arbitrary subpaths and witnesses near p. Constants C_raw depend on A/D etc but independent of Ties errors or stride B. At any good parent scale and given active mark at p close, a bad Ties event used is just existence of a *global* path for either A or B with slack ≤λ Q_r, entering fixed smaller cylinder in requisite range (can require entirely contained in compact on [−5r,5r]) and failure of diameter or intersection in any of prescribed bands. Use p near witnesses and arbitrary old prices, near optimal globally implies near-opt for same restricted exterior price arrays. For use in forcing, all relevant alternative paths can be converted to such old global paths by using old gate attachments. 
Now prove whp ≥.99 of all dyadic scales good incl Ties at all locations WITH MARK via multiscale count. Given r_j parent and r_{j+1}=r' child arbitrarily far smaller, center z' grid with hole [-A r',A r']×[−D W_{r'},D W_{r'}] entirely inside parent. On good geometry and mark at p in child, if parent bad Ties then **resampling iid child cylinder**
… [2450 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:19:28</summary>

````text
<current_time_reminder>It is 2026-12-13 06:19:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:19:44</summary>

**Setting up local-box tilt**

</details>

*Tool call — 2026-12-13 06:19:44*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:19:44 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:19:44</summary>

````text
<current_time_reminder>It is 2026-12-13 06:19:44 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:20:05</summary>

**Defining local G_z portal**

</details>

*Tool call — 2026-12-13 06:20:05*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 06:20:05 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:20:05</summary>

````text
<current_time_reminder>It is 2026-12-13 06:20:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:20:18*

````text
exec
text((await eval(load("readEP"))("checks/merging.md")).split("06:18")[1].slice(0,2000))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

 BIG BREAKTHROUGH SOLVES CIRCULAR SPACING FOR TIES. Key **uniform conditional moments of number of approximate disjoint approaches at ANY COARSE SCALE** via single portal (05:33). No need lag or margin for counting. 
At time-radius r, grid sites z=(time nearest r, centered P nearest W_r). Raw event E_z(C): two walks for global problems A,B with value ≤U_J+C Q_r, disjoint until time z−a r (a large fixed e.g. 10), at bounded heights ∼W_r through ±100r about z. Include upper bound C Q_r for anchor connections in *both* directions: from witness at time z−br to all vertices of central strong portal region and to witness at +br from all vertices, via paths geometrically confined in C W_r (b fixed e.g. 2). Include lower bound −C Q_r on witnessed subpath cost between ±b r, and necessary optimality for prefixes via slack. All other data arbitrary. Use simple paths for witnesses (monotone lowering argument by old witnesses). 
Portal in central small box P time r_f ≪r, width c W_r (or D k W_s ≍W_r); condition on existence of a legal subpath with arbitrary endpoints in P, stays within, saving h ≍ k Q_s ≍√k Q_r where W_s≈W_r/(D k), length ≤k s≪r. h chosen by BK as 05:33. Monotone edit, bounded density. With positive uniform probability (given initial actual E_z?), exclude two disjoint such with savings h−γ k Q_s, and bound actual maximum saving H* ≤C' Q_r. Then ANY optimizing path for either problem gains H*±O(C Q_r). Indeed at first and last visit to changed region, old arrival and exit values are bounded below via cheap connections to prior witnesses; if maximizing path contained, route original through it. Hence old disjoint prefixes extend with slack C'' Q_r independent of k and every pair of paths at slack C'' Q_r share an edge in P. Need k large fixed. New F_z properties imply deterministic multiplicity ∑ 1_Fz≤C: times within say 12r (else disjoint pair prefix conflicts), heights within bounded scale distance since constructed near witnesses confined (for ±100r) forced to 
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:20:18</summary>

````text
<current_time_reminder>It is 2026-12-13 06:20:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:20:25*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:20:25 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:20:25</summary>

````text
<current_time_reminder>It is 2026-12-13 06:20:25 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:20:39</summary>

**Formalizing subpath orientation**

</details>

*Tool call — 2026-12-13 06:21:08*

````text
exec
await eval(load("epfile"))('checks/merging.md', String.raw`
06:20 FIX UNIFORM PORTAL. Alter ONLY small local space box P inside larger P' in central *complete layer band* time length k s, aligned, k large FIXED, width W_r and P' 3W_r. Force local path inside P. G_z(old field in P')=conditional probability ≥1/2 of success under monotone conditional transport of P, require as assumption in raw event. Typical iid G probability ≥.99 via local estimates. Success entirely local on P': there is fast segment ≥h, maximum H* on legal subpaths staying P' both endpoints P (take any two points in P) ≤Hcap, no two disjoint segments at ≥h−γ k Q_s, and every path between P and side of P' inside P' has **positive** reduced cost c k Q_s, in either longitudinal orientation; interval width D k W_s≈W_r, use D huge fixed chosen before k via amplified lower bound. If a visited segment first→last selected endpoints P exits P', split at first/last exit. Parts P→side,side→P positive, middle part unchanged by edit? may reenter P many times. Choose **an excursion**, first and last side, between may include edits. Can bound using repeated decomposition of excursions between successive P visits outside P', each one costs ≥c k Q_s via caps from old anchors to P' covering exterior return subpath: either split once at first side and last side BETWEEN last P before excursion and first P after it, unaffected exterior between. Complement in between such excursions stays in P', each ≥−Hcap or ≥−C_B k Q_s. Choose D enormous vs Hcap/(kQ_s), exits never beneficial. Or simpler remove bottleneck by noting all between pieces P→P through side with no intermediate P cost c k Q_s from away from start and end, old cap lower ≥−C Q_r outside; overwhelm negative cost on preceding segment. Thus global success. Local tests can use BK/coupling unconditional with enlarged cylinders.
For SECOND MOMENT choose two portals k_1≪k_2 (constants, H_1 cap=C_1 Q_r≪h_2), require G_y(k1) AND G_y(k2) for raw E_y(C); after lowering at z, E_y data retained at C' with G_y(k2) if rectangles of modification disjoint (all but boundedly many y). Caps monotone, any old raw witness drop ≤C'Q_r by new U lower. Counting first moment at C' uses k2, fine. Conditional on any outside data with untouched iid in P' of children, same proof via product domination bounded density given outside. Forcing disjoint F_z recipient multiplicity only uses tolerance C''(C) before h chosen; H_actual unknown cancels. Fresh probability of E_z(C) at geometry transformation via typical field also includes two Gs, choose thresholds with failure <.01. No circular constants. For legal concatenations in partial layers use layers as copies of strip with 0-cost directed transitions at faces; walks may make extra tip visits to same face inside copy, nonnegative erasure OK. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:21:08</summary>

````text
<current_time_reminder>It is 2026-12-13 06:21:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:21:11*

````text
exec
text([load("ffdir"),load("epfile")]);await eval(load("ep"))("sed -n '245,325p' regularity.tex; curl -fsS https://mempool.space/api/blocks/tip/height")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

["/home/scott/FPP-fluctuations","async(p,t,mode=\">>\")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'\n${t}\nENDX`)"]

\section{An exponential lower tail across a strip}\label{tails}

In the rest of the proof~$|t|\le1$. Write
\[
 P(z)=z_2-t z_1,\qquad
 A(\pi)=\text{cost of }\pi-\ell_t(\text{displacement of }\pi).
\]
In this section allow paths in the full plane. The following uniform estimate, including the possibility of starting anywhere in a cell, will be useful.
\begin{prop}\label{low}
Let~$s\ge1$ be integral. For an integer~$1\le k\le s$, outside probability~$C e^{-c_1 k}$ every path~$\pi$ from column zero with initial height in an interval of length~$W_s$ to column~$s$ satisfies, for its displacement~$z$,
\begin{equation}\label{amplified}
 A(\pi)\ \ge\ c_2 |P(z)|/Q_s-C k Q_{s/k}.
\end{equation}
The interval is fixed arbitrarily before sampling. In particular for every~$v\ge1$,
\begin{equation}\label{exp}
 \PP\big(\exists\,\pi:\ A(\pi)< c_2 |P(z)|/Q_s-C v Q_s\big)
       \le C e^{-c_1 v}.
\end{equation}
The same holds for a fixed interval on the terminal face with arbitrary starting height.
\end{prop}

We first describe uniform local tests. At length~$m$ use~$m,W_m,Q_m$ for the time, transverse and cost units respectively, that is, coordinates~$(r,x)$ give the physical site~$(mr,tmr+W_m x)$. In these units subtract~$\ell_t$ and divide by~$Q_m$. A chord of time~$r>0$ has reduced norm
\begin{equation}\label{shapecost}
 \frac{mr}{Q_m} e_t\big(W_m x/(mr)\big).
\end{equation}
For~$|x|\le r$ this is at most~$C r$ by convexity. For~$1\le r\le 10$, $|x|\ge10$, and physical slope within~$u_0$ of~$t$, the reduced norm is at least~$c_1|x|^{p_0}$ by~\eqref{both}--\eqref{powers}. At either sign of displacement on the transverse axis we use the same bounds.

For a prescribed pair with~$0<r\le10$ and physical slope of absolute value at most two, the absolute error of the free cost from the norm, in the chosen units, is at most
\begin{equation}\label{pointtest}
 C v^2(r^{1/10}+\sqrt{|x|})
\end{equation}
outside probability~$e^{-v}$, by~\eqref{prior}, \eqref{shift}, \eqref{time}. We use also the connection bound of~\cite[Section~2]{int}. From an anchor to every vertex in a square of side~$\theta_0 a$ directly ahead at time~$a$, $0<a\le1$, the reduced costs are at most
\begin{equation}\label{connection}
 C a^{1/10} v^2
\end{equation}
outside probability~$C e^{-v}$ for~$v\ge1$, for~$m$ sufficiently large depending on~$a$. The same holds for connections to a later anchor. Here~$\theta_0>0$ is a fixed small constant. The change to~$\ell_t$ from the central secant used in that estimate costs at most~$C a+O(1/Q_m)$ on these connections. Recall that~\eqref{connection} follows by using the nested dyadic squares and~\eqref{pointtest} at parameter~$v+C_1(j+1)$ for the~$O(4^{j+1})$ p
… [5680 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:21:12</summary>

````text
<current_time_reminder>It is 2026-12-13 06:21:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:21:16*

````text
exec
await eval(load("otscheck"))(load("otsresponse"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"d8518a","wall_time_seconds":1.00115328,"session_id":32784,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:21:18</summary>

````text
<current_time_reminder>It is 2026-12-13 06:21:18 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:21:18</summary>

````text
<command_sessions>running 32784</command_sessions>
````

</details>

*Tool call — 2026-12-13 06:21:26*

````text
exec
text(await tools.write_stdin({session_id:32784,chars:"",yield_time_ms:1000}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"f072b1","wall_time_seconds":0.000011231,"exit_code":0,"original_token_count":344,"output":"Calendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nGot 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 634a7de66c077acca1a282a585725c3350a3dc76f49f2dfeac2b09bb44364a6d; waiting for 6 confirmations\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\n{\n \"checked_at_utc\": \"2026-12-13T06:21:20+00:00\",\n \"manifest_sha256\": \"07f722e5c9b3ad4b411b68d83c07a6f06c9514d57af4f87ad9b6899d2667721d\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 3,\n \"pending_attestations\": {\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 979935,\n  \"https://mempool.space/api\": 979935\n }\n}\n979930 2026-12-13T06:02:27+00:00 000000000000000000019bd907a1c61ee8e38a8cdc28bee48bc420d9f4d37003\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:21:26</summary>

````text
<current_time_reminder>It is 2026-12-13 06:21:26 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:21:26</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

#### Astra — 2026-12-13 06:21:30 UTC

I found a way to control the second moment of the box count, which is the part needed for conditioning. The idea is to require two local checks at different cost thresholds. After changing one box, the second check still applies at the other boxes. I’ll write out the proof, including what happens if a path leaves the changed region and returns.

*Tool call — 2026-12-13 06:21:31*

````text
exec
await eval(load("otszip"))(load("otsresponse"));await eval(load("registrysync"))();await eval(load("ffpush"))("Verify the response draft at Bitcoin block 979930")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 4.1 seconds
Output:

timestamps/20261213T055914Z-response-v1.zip 328142 13

43 versions, 12 batches, 43 direct confirmations
43 PDF and TeX pairs checked. 43 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
43 PDF and TeX pairs checked. 43 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M README.md
 M SHA256SUMS
 M archive/20261213T055914Z/SHA256SUMS.ots
 M archive/20261213T055914Z/report.json
 M archive/20261213T055914Z/response.pdf.ots
 M archive/20261213T055914Z/response.tex.ots
 M index.json

 research/SHA256SUMS                                |  10 +++---
 research/archive/20261213T055914Z/SHA256SUMS.ots   | Bin 910 -> 1772 bytes
 research/archive/20261213T055914Z/report.json      |  38 +++++++++++++++------
 research/archive/20261213T055914Z/response.pdf.ots | Bin 910 -> 1772 bytes
 research/archive/20261213T055914Z/response.tex.ots | Bin 875 -> 1737 bytes
 research/index.json                                |  19 ++++++++---
 7 files changed, 52 insertions(+), 22 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   c7d447e..a32d0c6  HEAD -> main
a32d0c6be2ba2547ffc95a1c9fd9f727ceee9c04
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:21:35</summary>

````text
<current_time_reminder>It is 2026-12-13 06:21:35 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:21:52</summary>

**Setting fixed scale r**

</details>

*Tool call — 2026-12-13 06:21:54*

````text
exec
await eval(load("epfile"))('checks/stamps.md',`06:21:20 UTC Response v1 verified at 979930 Alice block 06:02:27, all 43/43 receipts checked pushed a32d0c6be2ba2547ffc95a1c9fd9f727ceee9c04. `)
store("port","async(t)=>await eval(load('epfile'))('portal.tex',t)")
let s=await eval(load("readEP"))("ties.tex");text(s.slice(0,1500))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.09in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[hypertexnames=false,colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Near ties and disjoint crossings}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Near ties and disjoint crossings}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{cor}[prop]{Corollary}
\numberwithin{equation}{section}


\newcommand{\one}{\mathbf 1}
\title{Near ties and disjoint crossings\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This paper proposes a small-interval estimate at the fluctuation scale for planar lattice first-passage percolation. The edge law can have atoms. We use a sparse random choice of boxes in which we lower the weights. This argument also treats two almost minimizing paths whic
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:21:54</summary>

````text
<current_time_reminder>It is 2026-12-13 06:21:54 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:22:12</summary>

**Calibrate portal scales**

</details>

*Tool call — 2026-12-13 06:22:56*

````text
exec
let s=await eval(load("readEP"))("ties.tex");await eval(load("epfile"))('portal.tex',s.slice(0,s.indexOf("\\title{")).replaceAll("Near ties and disjoint crossings","Counting approaches of two paths")+String.raw`\newcommand{\Qz}{\mathcal Q_z}
\newcommand{\hatP}{\widehat P}
\newcommand{\eps}{\varepsilon}
\title{Counting approaches of two paths\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent Two nearly optimal paths can approach each other while still having disjoint initial pieces. We count the possible locations of such an approach at a given scale in a layered strip. We require local bounds at the location and a further test of the weights there. This test has arbitrarily high probability in the product law. With the test we obtain bounds on every fixed moment of the count, uniform even conditionally on the weights away from the test boxes. The main construction lowers the weights in a small set so that every pair of nearly optimal paths must use a common edge there. The proof uses the estimates proposed in the preceding drafts. It does not use a quadratic curvature bound.

\section{Setting and result}\label{intro}

On the unoriented edges of the square lattice take independent nonnegative weights of common law~$\nu$ with~$\tau_*=\inf\operatorname{supp}\nu$. Assume
\begin{equation}\label{U}\tag{U}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\tau_*=0,\\
  \nu(\{\tau_*\})<\vec p_c &\text{if }\tau_*>0 .
 \end{cases}
\end{equation}
The thresholds are for ordinary and oriented bond percolation. Write~$\mu$ for the time constant, set~$g(t)=\mu(1,t)$, fix~$|t|\le1$, and put
\[
 P(v)=v_2-tv_1,\qquad \ell(v)=g(t)v_1+g'(t)P(v).
\]
For a walk from~$x$ to~$y$ use the reduced cost
\[
 A(\pi)=\sum_{e\in\pi}\tau_e-\ell(y-x)
\]
with multiplicities in the sum. The estimates use the scales
\begin{equation}\label{scales}
 d_t(u)=\tfrac12(g(t+u)+g(t-u))-g(t),\qquad
 s d_t(Q_s^2/s)=Q_s>0,\qquad W_s=Q_s^2 .
\end{equation}
We use the strict convexity and differentiability result of~\cite{use}. Constants here are uniform in the indicated slopes.

\paragraph{Layers.}
Time is the first coordinate. Divide a vertical strip of length~$N$ into layers of integer length~$L$ dividing~$N$, omitting the vertical edges on each of their faces. Walks cross the layers in order with arbitrary motion inside each one. More precisely, use separate copies of the layers, and a directed transition of cost zero from each exit site to the identical entrance site of the next layer. All ordinary edges can be traversed in either direction. A walk can visit a face in its own layer more than once. We count common edges only among ordinary edges. Subwalks can begin and end at arbitrary sites in the appropriate layer copies. The reduced cost uses the physical displacement. All transitions have zero displacement.

Consider two problems~$J=1,2$ across the full strip, with values
\begin{equation}\label{cost}
 U_J=\inf_{\pi:a\to b}\{f_J(a,b)+A(\pi)\},
\end{equation}
where~$a,b$ lie on the two outside faces. The functions~$f_J$ can be arbitrary real or~$+\infty$ prices. We require the infima to be finite almost surely. We call a walk for problem~$J$ within~$v$ of its infimum a walk of slack~$v$. Cutting a walk at a layer boundary means cutting at its directed transition there. The two copies of a site at the cut have the same location and their connecting transition costs zero.

\paragraph{Potential locations.}
Take an integer~$r$ divisible by~$L$, with~$r$ sufficiently large and
\begin{equation}\label{lengths}
 r^{9/10}\le L\le r/C_* .
\end{equation}
The constant~$C_*$ can be taken sufficiently large depending on the fixed parameters of the result. Take a finite family~$\mathcal Z$ of lattice points~$z=(u,y)$ on joining columns, at least~$20r$ in time from either end. Require at most~$D_0$ points in any rectangle of lengths~$r,W_r$ in coordinates~$(v_1,P(v))$. Put
\[
 \Qz=\{v: u\le v_1\le u+r,\ |P(v-z)|\le 4W_r\},
\]
using just the layers in this time range. Boxes refer to the ordinary edges with both endpoints in the box. We can fix all weights outside the union of the boxes arbitrarily, and use any prices fixed given these outside data. All probability statements of Theorem~\ref{mom} are for independent weights of law~$\nu$ on the union of the boxes, with the other data fixed. The infima in~\eqref{cost} are assumed finite under this law.

\paragraph{Approaches with local bounds.}
Fix~$C_0\ge10$. Let~$E_z(C_0)$ require two walks, one for each problem, with all the following properties.
\begin{enumerate}
\item They have slack~$C_0 Q_r$. Their initial parts up to the cut at~$u-4r$ have no common ordinary edge.
\item In the layers of the time interval~$[u-20r,u+20r]$ both walks lie in~$|P(v-z)|\le C_0 W_r$.
\item On either walk write~$a_J,b_J$ for its sites at the cuts~$u-2r,u+2r$. The part between them has reduced cost at least~$-C_0 Q_r$. There are walks from~$a_J$ to every site~$v$ of~$\Qz$ and from~$v$ to~$b_J$, each of reduced cost at most~$C_0 Q_r$ and staying in~$|P(\cdot-z)|\le C_0 W_r$. The sites in the box include the layer copies used in its definition.
\end{enumerate}

\begin{thm}\label{mom}
Assume~\eqref{U}. Given an integer~$j\ge1$ and~$\eps>0$, there are events~$G_z$, each using only the weights of~$\Qz$, such that
\begin{equation}\label{moments}
 \PP(G_z)\ge 1-\eps,\qquad
 \E\left(\sum_{z\in\mathcal Z}\one_{E_z(C_0)\cap G_z}\right)^j\le C .
\end{equation}
The events can be chosen independently of the prices, the other boxes and the weights outside them. The bound, the length thresholds and~$C_*$ may depend on~$C_0,\nu,D_0,j,\eps$.
\end{thm}

In particular the bound is independent of the number of layers in the whole problem. We keep the test~$G_z$ in the statement. A union bound over the exceptional probabilities of these tests need not be use
… [725 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:22:56</summary>

````text
<current_time_reminder>It is 2026-12-13 06:22:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:23:40*

````text
exec
await eval(load("port"))(String.raw`
\section{Savings in a short strip}\label{short}

We use the following inputs. The estimates from~\cite{int,reg} give some~$\eta>0$ with
\begin{equation}\label{rat}
 c_1 s^{1/4}\le Q_s,\qquad
 c_1(s/l)^{1/10}\le Q_s/Q_l\le
 \min\big(\sqrt{s/l},C(s/l)^{(1-\eta)/2}\big)
 \qquad(1\le l\le s).
\end{equation}
For an ordinary strip of length~$l$, with only the exterior face edges omitted, from a given initial site to the site nearest the central displacement~$(l,tl)$ the probability of reduced cost at most~$-c_2 Q_l$ is at least~$c_2>0$ for large~$l$. Rounding can be changed by one unit. This is~\cite[Theorem~A]{int} with the free-to-strip estimate of~\cite[Section~2]{prof} and the bounded displacement comparison there. We first record the version with layers.

\begin{lemma}\label{trial}
Let~$l$ be a multiple of~$L$ with~$l^{9/10}\le L\le l$. For large~$l$, between sites on the faces within one vertical unit of a line of slope~$t$, the probability of a layered crossing of reduced cost at most~$-c_3 Q_l$ staying within~$C W_l$ of that line vertically is at least~$c_3>0$.
\end{lemma}

\begin{proof}
A bounded change of the final rounded height in the free plane has bounded cost in probability. We may thus start with a free path of reduced cost at most~$-2c_3 Q_l$ with probability at least~$3c_3$ for small fixed~$c_3$. The ordinary estimates of~\cite[Section~2]{prof} give a length bound~$C l$ for a simple minimizer and free distances at least the norm minus~$C l^{3/4}$ for every pair in the resulting ball, outside a probability tending to zero. Cut at first hits of the successive faces, using the true endpoint for the last cut. Every piece has reduced norm at most~$C' l^{3/4}=o(L)$, by the lower bounds for the piece and both complementary parts. All piece slopes are then bounded by two by the strict gap from support away from slope~$t$. For each piece we can use the minimum in its own layer. By the simultaneous free-to-strip comparison on the polynomially many pairs, the sum increases by at most
\[
 C(l/L)L^{1/64}=o(Q_l)
\]
except on an event of probability tending to zero. All bounds are uniform on the slope chart. By~\cite[Lemma~2.1]{ties} any resulting path at this cost with the indicated endpoints stays in the required region, outside probability smaller than~$c_3$ on taking~$C$ large. This last assertion also follows directly by splitting at a distant visit and applying the cell lower bounds of that lemma to the two parts.
\end{proof}

We will need exponentially small exceptions in a repetition count~$k$. A path in the next lemma is an ordinary lattice walk in any orientation. We measure its transverse span by the range of~$P$ on its vertices.

\begin{lemma}\label{amp}
There are~$c_4,C>0$ such that for integers~$k\ge1$ and sufficiently large~$s$, for any fixed region in~$(v_1,P(v))$ of side lengths~$ks,D k W_s$ with~$D\ge1$, the following holds for~$v\ge1$. Outside probability~$C(1+D)k^2 e^{-c_4 v k}$ every walk~$\pi$ in the region satisfies
\begin{equation}\label{ampest}
 A(\pi)\ge -C v k Q_s,\qquad
 A(\pi)\ge c_4\,\frac{\operatorname{span}_P(\pi)}{Q_s}-C v k Q_s .
\end{equation}
For the span bound we may restrict to simple paths. The bound also holds with the span replaced by the absolute transverse displacement for all walks.
\end{lemma}

\begin{proof}
We detail the argument for simple paths and the resulting extension below. Use time, transverse and cost units~$s,W_s,Q_s$. Fix a sufficiently large constant~$D_1$ and put~$a=D_1^{4/5}$. Start at the initial vertex and cut successively when the time displacement in absolute value reaches~$1$, the transverse displacement reaches or exceeds~$D_1$ in absolute value, the reduced cost since the previous cut reaches or goes below~$-a$, or the path ends. Every piece has reduced cost at least~$-2a$ in our units by nonnegativity and the bounded linear form on a single edge.

A piece is bad if its reduced cost is at most~$-a$, or if it exits transversely or at time~$-1$ with reduced cost below~$10a$. From a given small cell there is probability at most~$C e^{-c D_1^{c'}}$ of a bad piece, using the decreasing upper-cost events in~\cite[Lemma~3.2 and the proof of Proposition~3.1]{reg}. In applying this bound use only the endpoint restrictions and the upper cost threshold for the corresponding alternative. These events admit the individual pieces as disjoint witnesses. Suppose there are~$j$ pieces, $b$ bad ones and~$g$ good transverse or backward exits. All remaining pieces except possibly the last advance by one unit of time. Then
\[
 j\le k+2g+2b+1,\qquad
 A(\pi)/Q_s\ge 10ag-2a(j-g),\qquad
 \operatorname{span}_P(\pi)\le j(D_1+1)W_s .
\]
If~$b\le(j+v k)/100$, the cost bound is at least~$c a j-C a v k$. Otherwise use the disjoint occurrence inequality~\cite{BK,cor}. There are~$C(1+D) k^2$ choices for the first cell, and at most~$C D_1$ choices per subsequent cell. Summing over bad indices and over~$j\ge1$ gives an exceptional probability at most
\[
 C(1+D)k^2\sum_{j\ge1}
       (C D_1)^j\big(C e^{-c D_1^{c'}}\big)^{(j+v k)/100}
 \le C'(1+D)k^2 e^{-c_4 v k}
\]
by fixing~$D_1$ large, then taking~$s$ large. This proves~\eqref{ampest} for simple paths. Erasure of loops gives the estimates using displacement for walks. Splitting a walk at two visits attaining the extremes of~$P$ in path order and using these estimates on the three pieces gives the span estimate as well, increasing~$C$. All the tests are for unrestricted paths in the plane, so the conclusions apply also to the projected layered walks.
\end{proof}

We use the disjoint occurrence inequality only for decreasing events in finite edge sets, with witnesses restricted to specified sets of path edges. As in~\cite[Section~2]{cor}, independent bits representing quantiles of the weights suffice. One may first approximate from below by finite dyadic quantiles and use non-strict upper cost thresholds, taking limits on finite families of simple paths. A strict upper 
… [54 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:23:41</summary>

````text
<current_time_reminder>It is 2026-12-13 06:23:41 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 06:23:47 UTC

The proof now handles paths that leave the box and return. A sufficiently wide surrounding strip makes each such excursion too costly to compete with the best crossing. I’m checking that the argument works for edge laws with atoms and for arbitrary weights fixed outside the test boxes.

*Tool call — 2026-12-13 06:24:28*

````text
exec
await eval(load("port"))(String.raw`
\section{A local change of weights}\label{local}

Here we use~$Q=Q_r$, $W=W_r$. A legal segment in a band of whole layers is any walk between any two layer sites of the band, staying in the band and using the directed transitions in their required order. The segment may lie within one layer. Write its saving as~$-A(\pi)$.

\begin{lemma}\label{make}
For every~$M_0\ge1$ and~$\xi>0$, there are constants~$H_{\max}$ and~$C_*$ and the following construction at any~$z=(u,y)$ as above. For sufficiently large~$r$ satisfying~\eqref{lengths}, use a band of whole layers of time length at most~$r/2$ starting at~$u$. In it define
\[
 P_0=\{|P(v-z)|\le W\},\qquad P_1=\{|P(v-z)|\le 3W\}.
\]
There is a random change using only weights in~$P_0$ and extra randomness, decreasing weights weakly. Its output law from the product measure has density bounded by a constant relative to that measure, uniformly in the parameters~$r,L,t,z$. For input weights in a set~$G_z^*$ of probability at least~$1-\xi$, tested in~$P_1$, with conditional probability at least~$1/2$ the following properties hold in the new field for a deterministic~$h$ with~$2 M_0 Q\le h\le H_{\max} Q$.
\begin{enumerate}
\item Some legal segment in~$P_0$ has saving at least~$h$. Every segment in~$P_1$ has saving at most~$H_{\max} Q$.
\item No two edge-disjoint legal segments staying in~$P_1$ have savings at least~$h-M_0 Q$ each.
\item Any segment staying in~$P_1$ between~$P_0$ and a site with~$|P(v-z)|\ge 3W-2$, in either order, has reduced cost at least~$4H_{\max} Q$.
\end{enumerate}
\end{lemma}

\begin{proof}
We give the order of the choices. Take a large constant~$B$ and another constant~$D$ to be fixed below. Use an integer~$k$ large after these constants. Take a time~$s$, a multiple of~$J L$ for a fixed integer~$J$ specified shortly, satisfying
\begin{equation}\label{pick}
 D k W_s\le W\le 2D k W_s .
\end{equation}
This is possible with~$ks\le r/2$. In fact take the largest multiple for the first inequality. The scale bound~\eqref{rat} gives~$s\le r/(D k)$. By its lower ratio, a sufficiently small fixed multiple of~$r$ would satisfy the first inequality, so~$s$ can be taken much larger than~$J L$ upon taking~$C_*$ large. The ratio upper bound~$W_{s+JL}/W_s\le1+JL/s$ gives the other inequality in~\eqref{pick}. Our band has length~$ks$. In particular
\begin{equation}\label{gain}
 \sqrt{k/(2D)}\le k Q_s/Q\le\sqrt{k/D}.
\end{equation}

Write~$F(a)$ for the probability of a legal segment in~$P_0$ of saving at least~$a k Q_s$. For~$B\le a\le 2B$,
\begin{equation}\label{F}
 e^{-C_B k}\le F(a)\le e^{-c_5 k}
\end{equation}
when~$B$ is a sufficiently large absolute constant for the law, $D$ is fixed, $k$ is sufficiently large depending also on~$D$, and finally~$C_*,r$ are large. Indeed Lemma~\ref{amp} with~$v=1$ gives the upper bound. For the lower bound concatenate~$kJ$ trials of length~$s/J$ from Lemma~\ref{trial}, along the line through~$z$ with slope~$t$ and with the same rounding at adjacent endpoints. The total saving on success is at least~$c_3 k J Q_{s/J}\ge c_3 k\sqrt J\, Q_s$. Take~$J$ large enough depending on~$B$. By~\eqref{pick} the successful trials fit in~$P_0$ for large~$k$. They are independent on disjoint bands. This proves~\eqref{F}, with~$C_B$ independent of~$D$.

Choose~$v_0$ in Lemma~\ref{amp} large enough that on the band~$P_1$, outside a probability at most~$e^{-3 C_B k}$,
\begin{equation}\label{outside}
 A(\pi)\ge -B_1 k Q_s
\end{equation}
for every legal segment, with~$B_1\ge 2B$ fixed depending only on the law and~$B$. Increase~$C_B$ first if necessary. We can choose~$D$ sufficiently large after~$B_1$ that on the same event every legal segment with span at least~$W/2$ has reduced cost at least~$8B_1 k Q_s$. This follows from the second bound of~\eqref{ampest} and~\eqref{pick}. The volume factor~$O(D k^2)$ in the exceptional probability is absorbed by taking~$k$ sufficiently large. It follows that
\begin{equation}\label{wider}
 \PP(\text{a segment in }P_1\text{ has saving at least }a k Q_s)
        \le C F(a)+e^{-3 C_B k}\qquad (B\le a\le 2B).
\end{equation}
For a segment of span less than~$W/2$, its transverse range is contained in one of a bounded list of integer vertical translates of the range for~$P_0$, by spacing the centers by~$\lfloor W/2\rfloor$. Use translation invariance.

There are~$\gamma>0$ depending only on~$B,C_B,c_5$ and some~$a\in[B+\gamma,2B]$ such that
\begin{equation}\label{choose}
 F(a-\gamma)^2\le e^{-c_5 k/2} F(a).
\end{equation}
In fact subdivide~$[B,2B]$ into sufficiently many equal intervals of length~$\gamma$. Some increase of~$-\log F$ between consecutive endpoints is at most~$c_5 k/2$ by~\eqref{F}. Take the right endpoint for~$a$ and use~$-\log F(a-\gamma)\ge c_5 k$.

Set~$h=a k Q_s$ and~$H_{\max}=B_1\sqrt{k/D}$. Take~$k$ sufficiently large that~$\gamma k Q_s\ge M_0 Q$ and~$h\ge2 M_0 Q$. Condition on the event in~$P_0$ in the definition of~$F(a)$. The probability, under this conditioning, of any failure in~\eqref{outside} or its span conclusion is at most~$e^{-2 C_B k}$. The span conclusion implies item~3 since~$8B_1 k Q_s\ge 4H_{\max}Q$ by~\eqref{gain}. By disjoint occurrence,~\eqref{wider} and~\eqref{choose}, the conditional probability of two segments as in item~2 is at most
\[
 \frac{(C F(a-\gamma)+e^{-3 C_B k})^2}{F(a)}\le C'e^{-c_6 k}.
\]
The cost events are decreasing. Even if the segments have repeated vertices, one can erase loops for these upper-cost tests. Layer transitions use no random variables. Thus the local failure probability under conditioning is smaller than~$\xi/2$ for the final choice of~$k$.

To realize the conditioning, expose the coordinates of~$P_0$ in a fixed order. At each step the conditional law of the next weight, given success and the earlier generated weights, is stochastically no larger than~$\nu$ since the likelihood of success is nonincreasing in this weight. Use the same uniform quantile as for the original weight. At ato
… [555 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:24:28</summary>

````text
<current_time_reminder>It is 2026-12-13 06:24:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:24:34*

````text
exec
text((await eval(load("readEP"))("portal.tex")).slice(1900,4800))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

e there. The proof uses the estimates proposed in the preceding drafts. It does not use a quadratic curvature bound.

\section{Setting and result}\label{intro}

On the unoriented edges of the square lattice take independent nonnegative weights of common law~$\nu$ with~$\tau_*=\inf\operatorname{supp}\nu$. Assume
\begin{equation}\label{U}\tag{U}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\tau_*=0,\\
  \nu(\{\tau_*\})<\vec p_c &\text{if }\tau_*>0 .
 \end{cases}
\end{equation}
The thresholds are for ordinary and oriented bond percolation. Write~$\mu$ for the time constant, set~$g(t)=\mu(1,t)$, fix~$|t|\le1$, and put
\[
 P(v)=v_2-tv_1,\qquad \ell(v)=g(t)v_1+g'(t)P(v).
\]
For a walk from~$x$ to~$y$ use the reduced cost
\[
 A(\pi)=\sum_{e\in\pi}\tau_e-\ell(y-x)
\]
with multiplicities in the sum. The estimates use the scales
\begin{equation}\label{scales}
 d_t(u)=\tfrac12(g(t+u)+g(t-u))-g(t),\qquad
 s d_t(Q_s^2/s)=Q_s>0,\qquad W_s=Q_s^2 .
\end{equation}
We use the strict convexity and differentiability result of~\cite{use}. Constants here are uniform in the indicated slopes.

\paragraph{Layers.}
Time is the first coordinate. Divide a vertical strip of length~$N$ into layers of integer length~$L$ dividing~$N$, omitting the vertical edges on each of their faces. Walks cross the layers in order with arbitrary motion inside each one. More precisely, use separate copies of the layers, and a directed transition of cost zero from each exit site to the identical entrance site of the next layer. All ordinary edges can be traversed in either direction. A walk can visit a face in its own layer more than once. We count common edges only among ordinary edges. Subwalks can begin and end at arbitrary sites in the appropriate layer copies. The reduced cost uses the physical displacement. All transitions have zero displacement.

Consider two problems~$J=1,2$ across the full strip, with values
\begin{equation}\label{cost}
 U_J=\inf_{\pi:a\to b}\{f_J(a,b)+A(\pi)\},
\end{equation}
where~$a,b$ lie on the two outside faces. The functions~$f_J$ can be arbitrary real or~$+\infty$ prices. We require the infima to be finite almost surely. We call a walk for problem~$J$ within~$v$ of its infimum a walk of slack~$v$. Cutting a walk at a layer boundary means cutting at its directed transition there. The two copies of a site at the cut have the same location and their connecting transition costs zero.

\paragraph{Potential locations.}
Take an integer~$r$ divisible by~$L$, with~$r$ sufficiently large and
\begin{equation}\label{lengths}
 r^{9/10}\le L\le r/C_* .
\end{equation}
The constant~$C_*$ can be taken sufficiently large depending on the fixed parameters of the result. Take a finite family~$\mathcal Z$ of lattice points~$z=(u,y)$ on joining columns, at least~$20r$ in time from either end. Require at most~$D_0$ points in any rectang
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:24:35</summary>

````text
<current_time_reminder>It is 2026-12-13 06:24:35 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:24:50</summary>

**Bounding outside excursions**

</details>

*Tool call — 2026-12-13 06:25:19*

````text
exec
await eval(load("epedit"))("portal.tex",s=>s.replace("f_J(a,b)+A(\\pi)","f_J(a)+A(\\pi)+g_J(b)").replace("functions~$f_J$ can be arbitrary real or~$+\\infty$ prices.","initial and terminal functions~$f_J,g_J$ can be arbitrary real or~$+\\infty$ prices. They are charged separately.").replace("For the span bound we may restrict to simple paths. ",""))
await eval(load("port"))(String.raw`
\section{Effect on the two problems}\label{effect}

Fix a tolerance~$C_0$ in the definition of~$E_z$. Apply Lemma~\ref{make} with~$M_0=100 C_0$. Use a prime for the new environment. Define~$F_z(C_0)$ to mean that both of the following hold in a given environment.
\begin{enumerate}
\item There are two walks of slack~$8 C_0 Q$, one for each problem, edge-disjoint up to the cut at~$u-4r$. They satisfy the location bound of item~2 of~$E_z(C_0)$.
\item Every pair of walks of slack~$8 C_0 Q$, one for each problem, has a common ordinary edge in~$\Qz$.
\end{enumerate}
In any configuration,
\begin{equation}\label{mult}
 \sum_{z\in\mathcal Z}\one_{F_z(C_0)}\le C(C_0,D_0).
\end{equation}
Indeed, if the event holds at two points with times~$u\le u'$, then~$u'-u\le5r$. Otherwise the disjoint pair for the later point would have to meet in the earlier box before the cut where disjointness is required. The pair for the earlier point must use an edge of the later box within its location bound. Thus the transverse coordinates of the points differ by at most~$(C_0+4)W$. Use the packing assumption.

\begin{lemma}\label{effectlem}
If~$E_z(C_0)$ holds before the change and items~1--3 of Lemma~\ref{make} hold after it, then~$F_z(C_0)$ holds after it and
\begin{equation}\label{drop}
 0\le U_J-U'_J\le (H_{\max}+4C_0) Q\qquad (J=1,2).
\end{equation}
Moreover every old event~$E_w(C_0)$ implies the new event~$E_w(C'_0)$, where~$C'_0=H_{\max}+10 C_0$.
\end{lemma}

\begin{proof}
Put~$B_0=C_0 Q$. For each of the two old witnesses let~$l_J$ be its initial cost through~$a_J$ including its initial price, and~$r_J$ its final cost from~$b_J$ including its terminal price. By the lower bound on the intervening cost,
\begin{equation}\label{outsidecost}
 l_J+r_J\le U_J+2 B_0.
\end{equation}
For an old prefix ending at any~$v$ of~$\Qz$, its cost including the initial price is bounded below by~$U_J-r_J-B_0$, by continuing from~$v$ to~$b_J$ along the given connection. Similarly any old suffix starting at any~$w$ of the box has cost including the terminal price at least~$U_J-l_J-B_0$. Adding gives a lower bound of~$U_J-4 B_0$ for the sum of any such prefix and suffix. This is where the separate prices are used. Also, every old legal segment between any two sites of~$\Qz$, even if it leaves the box, has reduced cost at least~$-4B_0$. In fact it can be used between the two connections from and to the witnesses, and we apply~\eqref{outsidecost}.

Let~$H$ be the greatest saving after the change among legal segments from~$P_0$ to~$P_0$ in~$P_1$. This maximum exists by erasing loops. We have
\begin{equation}\label{Hbound}
 200 B_0\le h\le H\le H_{\max} Q .
\end{equation}
In fact a legal segment between sites of~$P_0$ in the band that leaves~$P_1$ has nonnegative reduced cost after the change. To see this, list in order its visits to~$P_0$. Between successive visits, mark each part that leaves~$P_1$. On a marked part the initial piece to the first side visit and the final piece from the last side visit cost at least~$4H_{\max} Q$ each by Lemma~\ref{make}. Here we take the sites just before the first exit and just after the last reentry, which have~$|P(v-z)|\ge 3W-2$. The middle piece uses no changed edge and costs at least~$-4 B_0$ by the preceding old bound. For~$j\ge1$ marked parts the remaining portion consists of at most~$j+1$ segments confined to~$P_1$, each costing at least~$-H_{\max} Q$. Together these bounds prove the assertion. This argument allows the walk to leave and return arbitrarily many times.

Now a new walk through~$P_0$ has unchanged prefix to its first visit and unchanged suffix from its last. The cost between them is at least~$-H$ by the preceding argument. Walks avoiding~$P_0$ are unchanged. Conversely we may use the two original witnesses up to~$a_J$ and after~$b_J$, connecting through a segment attaining the saving~$H$. The connections cost at most~$B_0$ each by monotonicity. By~\eqref{outsidecost} this gives
\begin{equation}\label{sandwich}
 U_J-4 B_0-H\le U'_J\le U_J+4 B_0-H ,
\end{equation}
and the right bound is witnessed by walks satisfying the disjointness and location conditions in~$F_z(C_0)$. These walks have slack at most~$8 B_0$.

Every new walk of slack~$8 B_0$ must visit~$P_0$ by~\eqref{Hbound}--\eqref{sandwich}. Its segment from first to last visit has saving at least~$H-16 B_0\ge h-M_0 Q$. By the excursion argument it stays inside~$P_1$. Item~2 of Lemma~\ref{make} proves the required intersection. This gives~$F_z(C_0)$ and~\eqref{drop}.

For~$E_w(C_0)$ keep its original witnesses. Their slack is now at most~$(H_{\max}+5 C_0) Q$ by monotonicity and~\eqref{drop}. Each full walk's cost has dropped by at most this same amount, since its old slack was at most~$B_0$ and its new cost is bounded below by the new infimum. The cost of any part has therefore dropped by at most that amount. This gives the lower bound on the indicated part at~$w$ with~$C'_0$. The old upper connections remain available, and no location or disjointness condition has changed.
\end{proof}
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:25:19</summary>

````text
<current_time_reminder>It is 2026-12-13 06:25:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:25:52*

````text
exec
await eval(load("port"))(String.raw`
\section{Iterating the comparison}\label{induction}

\begin{proof}[Proof of Theorem~\ref{mom}]
We induct on the moment, counting the zeroth moment as one with no test. Fix~$C_0$ and use Lemma~\ref{make} with~$M_0=100 C_0$, $\xi=\eps/2$. Apply the induction hypothesis for moment~$j-1$ with~$C'_0$ of Lemma~\ref{effectlem} and exceptional probability~$\eps/2$. Denote its tests by~$G_z^-$. Take
\[
 G_z=G_z^*\cap G_z^-,\qquad
 Z=\sum_z\one_{E_z(C_0)\cap G_z},\qquad
 Z^-=\sum_z\one_{E_z(C'_0)\cap G_z^-}.
\]
All thresholds can be satisfied by increasing~$C_*$ and taking~$r$ sufficiently large. The probability of~$G_z$ has the asserted lower bound.

For each~$z$ use its own change. On the old event~$E_z(C_0)\cap G_z$ the conclusions of Lemma~\ref{effectlem} hold with conditional probability at least~$1/2$. On this success the new value of~$Z^-$ is at least the old~$Z$ minus a constant~$C_6$ depending only on the packing. Indeed all the tests~$G_w^-$ in boxes disjoint from~$\Qz$ are unchanged and the approach conditions are preserved with the increased tolerance. The remaining boxes are bounded in number. Consequently
\begin{align*}
 \E Z^j
 &=\sum_z\E\big[\one_{E_z(C_0)\cap G_z} Z^{j-1}\big]\\
 &\le C \sum_z \E\big[\one_{F_z(C_0)}(C_6+Z^-)^{j-1}\big]\\
 &\le C'\E(C_6+Z^-)^{j-1}\le C'' .
\end{align*}
For the second line use the conditional probability of success and the bounded density of the output law for each~$z$, dropping the old event. The third line uses~\eqref{mult} and induction. In particular we need no invariance of the old test under changes in its own box. All comparisons take place inside the specified independent edge set, proving also the conditional assertion.
\end{proof}

\section{Counting nested exceptional events}\label{apply}

Here is a use of the conditional second moment in which the number of smaller boxes is irrelevant. Suppose~$\mathcal H$ represents fixed exterior data as in Theorem~\ref{mom}. Let~$\mathcal H_z$ contain~$\mathcal H$ and be the information outside a specified hole containing~$\Qz$. In particular the holes can overlap. Use~$j=2$ in~\eqref{moments}. For an event~$B$ and a fixed~$\alpha>0$ put
\[
 D_z=\{\PP(E_z(C_0)\cap G_z\cap B\mid\mathcal H_z)\ge\alpha\}.
\]
Then
\begin{equation}\label{project}
 \sum_z\PP(D_z\mid\mathcal H)
 \le C\alpha^{-1} \PP(B\mid\mathcal H)^{1/2}.
\end{equation}
Indeed, by the tower property the left side is at most~$\alpha^{-1}\E[Z\one_B\mid\mathcal H]$. Use Cauchy--Schwarz and~\eqref{moments}. One may also take~$B$ to be the sure event and use just the first moment.

For clarity, let a finite tree consist of nested holes in an independent field. At any parent node~$v$ condition on the exterior~$\mathcal H_v$ of its hole. Assume that the children's test boxes at their common smaller scale lie in this hole and satisfy the hypotheses with uniform parameters. Let~$B_v$ be a single event with
\[
 \PP(B_v\mid\mathcal H_v)\le\delta .
\]
For each child use the test~$D_z$ relative to this parent with~$B=B_v$. The probability that there is a descending sequence from the root with~$m$ successive successful tests~$D_z$ is at most
\[
 (C\alpha^{-1}\sqrt{\delta})^m .
\]
In fact the test for an edge is measurable in the exterior of the child. Thus~\eqref{project} can be iterated by conditioning at the final parent and summing over choices, then repeating at its parent. There is no independence assumption on the tests for different children. The same argument applies when a prescribed list of scales skips some levels. Multiple roots can be included if the sum of the probabilities of their exterior tests is bounded, with that bound as a prefactor.

To use this estimate for a geometric failure at an observed location one must justify the lower bound~$\alpha$ after refreshing a smaller hole. The test in~\eqref{project} explicitly includes this condition. The result is useful when the cost tolerance in the parent problem is large compared with the fluctuation scale of the child and the refreshed region only needs to preserve an approximate approach there.

\begin{thebibliography}{99}
\raggedright
\bibitem{BK} J.~van den Berg and H.~Kesten, \emph{Inequalities with applications to percolation and reliability}, J. Appl. Probab. \textbf{22} (1985), 556--569.
\bibitem{cor} \emph{Contacts without curvature in planar lattice first-passage percolation}, companion research draft.
\bibitem{int} \emph{The fluctuation scale from a single second difference in planar first-passage percolation}, companion research draft.
\bibitem{reg} \emph{Curvature and conditional crossings in planar first-passage percolation}, companion research draft.
\bibitem{use} \emph{Shape regularity for useful laws in planar first-passage percolation}, companion research draft.
\bibitem{prof} \emph{Tilted profiles and curvature in planar first-passage percolation}, companion research draft.
\bibitem{ties} \emph{Near ties and disjoint crossings in planar first-passage percolation}, companion research draft.
\end{thebibliography}
\end{document}`)
await eval(load("compileEP"))("portal")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.8 seconds
Output:


Pages:           9
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:25:54</summary>

````text
<current_time_reminder>It is 2026-12-13 06:25:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:25:59*

````text
exec
await eval(load("ep"))("cat checks/build/portal.aux | head -65; grep -nE ';|:|\\bnot\\b' portal.tex; grep -E '\\\\newlabel\\{control' checks/build/ties.aux; pdftotext -layout -f 9 -l 9 portal.pdf -")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\relax 
\providecommand\hyper@newdestlabel[2]{}
\providecommand\HyperFirstAtBeginDocument{\AtBeginDocument}
\HyperFirstAtBeginDocument{\ifx\hyper@anchor\@undefined
\global\let\oldcontentsline\contentsline
\gdef\contentsline#1#2#3#4{\oldcontentsline{#1}{#2}{#3}}
\global\let\oldnewlabel\newlabel
\gdef\newlabel#1#2{\newlabelxx{#1}#2}
\gdef\newlabelxx#1#2#3#4#5#6{\oldnewlabel{#1}{{#2}{#3}}}
\AtEndDocument{\ifx\hyper@anchor\@undefined
\let\contentsline\oldcontentsline
\let\newlabel\oldnewlabel
\fi}
\fi}
\global\let\hyper@last\relax 
\gdef\HyperFirstAtBeginDocument#1{#1}
\providecommand\HyField@AuxAddToFields[1]{}
\providecommand\HyField@AuxAddToCoFields[2]{}
\citation{use}
\@writefile{toc}{\contentsline {section}{\numberline {1}Setting and result}{1}{section.1}\protected@file@percent }
\newlabel{intro}{{1}{1}{Setting and result}{section.1}{}}
\newlabel{U}{{{U}}{1}{Setting and result}{AMS.3}{}}
\newlabel{scales}{{1.1}{1}{Setting and result}{equation.4}{}}
\@writefile{toc}{\contentsline {paragraph}{Layers.}{1}{section*.5}\protected@file@percent }
\newlabel{cost}{{1.2}{2}{Layers}{equation.6}{}}
\@writefile{toc}{\contentsline {paragraph}{Potential locations.}{2}{section*.7}\protected@file@percent }
\newlabel{lengths}{{1.3}{2}{Potential locations}{equation.8}{}}
\@writefile{toc}{\contentsline {paragraph}{Approaches with local bounds.}{2}{section*.9}\protected@file@percent }
\newlabel{mom}{{A}{2}{}{thm.13}{}}
\newlabel{moments}{{1.4}{2}{}{equation.14}{}}
\citation{int}
\citation{reg}
\citation{int}
\citation{prof}
\citation{prof}
\citation{ties}
\@writefile{toc}{\contentsline {paragraph}{Idea of the proof.}{3}{section*.15}\protected@file@percent }
\@writefile{toc}{\contentsline {section}{\numberline {2}Savings in a short strip}{3}{section.16}\protected@file@percent }
\newlabel{short}{{2}{3}{Savings in a short strip}{section.16}{}}
\newlabel{rat}{{2.1}{3}{Savings in a short strip}{equation.17}{}}
\newlabel{trial}{{2.1}{3}{}{prop.18}{}}
\citation{reg}
\citation{BK}
\citation{cor}
\citation{cor}
\newlabel{amp}{{2.2}{4}{}{prop.19}{}}
\newlabel{ampest}{{2.2}{4}{}{equation.20}{}}
\@writefile{toc}{\contentsline {section}{\numberline {3}A local change of weights}{4}{section.21}\protected@file@percent }
\newlabel{local}{{3}{4}{A local change of weights}{section.21}{}}
\newlabel{make}{{3.1}{5}{}{prop.22}{}}
\newlabel{pick}{{3.1}{5}{A local change of weights}{equation.26}{}}
\newlabel{gain}{{3.2}{5}{A local change of weights}{equation.27}{}}
\newlabel{F}{{3.3}{5}{A local change of weights}{equation.28}{}}
\newlabel{outside}{{3.4}{5}{A local change of weights}{equation.29}{}}
\newlabel{wider}{{3.5}{6}{A local change of weights}{equation.30}{}}
\newlabel{choose}{{3.6}{6}{A local change of weights}{equation.31}{}}
\@writefile{toc}{\contentsline {section}{\numberline {4}Effect on the two problems}{6}{section.32}\protected@file@percent }
\newlabel{effect}{{4}{6}{Effect on the two problems}{section.32}{}}
\newlabel{mult}{{4.1}
… [4496 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:25:59</summary>

````text
<current_time_reminder>It is 2026-12-13 06:25:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:26:07*

````text
exec
store("epvis","async(n,pp)=>{for(let p of pp){await eval(load('ep'))(`pdftoppm -f ${p} -l ${p} -scale-to 930 -singlefile -png ${n}.pdf checks/build/${n}-${p}`);await eval(load('epview'))(n+'-'+p)}}");await eval(load("epvis"))("portal",[2,7])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:26:07</summary>

````text
<current_time_reminder>It is 2026-12-13 06:26:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:26:25*

````text
exec
await eval(load("epfile"))('checks/portal-check.md',String.raw`2026-12-13 06:26 own review, portal v1. The count is explicitly tested by G_z; probability of raw missed locations is not estimated here. 
- Allowed arbitrary separate start and terminal prices (important, a price of the pair could spoil (4.3) argument for bounds on individual prefixes/suffixes). Directed transitions across faces cost zero, walks in layers allowed, vertical edges at joining columns absent. No geometric conditions outside union of boxes other than nonnegativity and finite infima. 
- Lemma 2.2 uses Regularity 3.2 and BK counting with negative stop, (j+vk)/100, arbitrary endpoints. Projected walks erase loops and split at transverse extremes. 
- F(a)≥exp(-C_B k) via J fixed kJ negative trials; s multiple JL by choosing C_* large. Amplification fixes v0,B1 then D then k. Gain relative Q_r between sqrt(k/2D) and sqrt(k/D). Width W_r ensures tiling by O(1) integer translations of smaller box for relative span W_r/2. (3.6) via bounded subdivision of -log F. Conditional success via local only monotone quantile transport; BK only decreasing cost events. 
- First/last visits P_0 appear in order of layers, no intervening time outside band. Consecutive visits separated by excursion have side cost ≥8Hmax Q minus 4B0, sufficient to charge all negative P_1 segments. H* is actual maximum, resulting walk tolerance 8B0 independent of k. A witness for a different location retains its connections by monotonicity and subpart drops bounded by total drop. j-th moment via smaller test family preserved in disjoint boxes and packing for overlaps. Section 6 projection uses common parent B and nested exterior tests measurable outside child, no multiplication of marginal probabilities alone.
- Checked source labels, rendered pages 2 and 7, clean 9-page PDF.`,">")
await eval(load("epfreeze"))("portal",1);await eval(load("otsarchive"))("portal-v1","portal.tex portal.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.2 seconds
Output:


portal-v1.tex c768f2f4379cd2efb93744acf661d4504906976b6e71440bc040951be3aa3159
inventory 30107 325
missing [] multiple []
cites Counter({'prof': 2, 'use': 1, 'int,reg': 1, 'int': 1, 'ties': 1, 'reg': 1, 'BK,cor': 1, 'cor': 1})
markers ['draft', 'Proposed', 'proposed', 'gap', 'draft', 'draft', 'draft', 'draft', 'draft', 'draft']
41-65 \section{Setting and result}\label{intro} 

{"chunk_id":"b2e2a7","wall_time_seconds":1.000802805,"session_id":70024,"original_token_count":37,"output":"timestamps/20261213T062625Z-portal-v1\nportal.pdf: OK\nportal.tex: OK\n77d2ff5663f53930eca99025b32c2cdbaffbc67eb03ae6e81bc982ad49337bd1  SHA256SUMS\n"}
{"chunk_id":"59ecdb","wall_time_seconds":1.5291716119999998,"exit_code":0,"original_token_count":186,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n    append 173903259cc8d947\n    verify PendingAttestation('https://btc.calendar.catallaxy.com')\n -> append aa46d61cddd94fd9\n    sha256\n    append e80b9f3299e617190f0a75286684ca6b0d216b0b22c6c94cdb62ba808870faa2\n    sha256\n    append 8791a2d9f667c8a018dd469a46fe3069\n    sha256\n    append b45c044d91b101ebf1509bfd614572931826e92ad366559f18b37f0e2456b794\n    sha256\n    prepend 6b1e3a92\n    append 6b01c25b760fc970\n    verify PendingAttestation('https://bob.btc.calendar.opentimestamps.org')\n\n"}
{
 "checked_at_utc": "2026-12-13T06:26:28+00:00",
 "manifest_sha256": "77d2ff5663f53930eca99025b32c2cdbaffbc67eb03ae6e81bc982ad49337bd1",
 "file_count": 3,
 "bitcoin_proof_count": 0,
 "pending_attestations": {
  "https://finney.calendar.eternitywall.com": 3,
  "https://alice.btc.calendar.opentimestamps.org": 3,
  "https://btc.calendar.catallaxy.com": 3,
  "https://bob.btc.calendar.opentimestamps.org": 3
 },
 "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:26:28</summary>

````text
<current_time_reminder>It is 2026-12-13 06:26:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:26:36*

````text
exec
store("otsportal","timestamps/20261213T062625Z-portal-v1");await eval(load("addreg"))("portal","Conditional moment bounds for locations where two nearly optimal paths approach with disjoint prefixes.",String.raw`## Counting possible approaches

[Portal v1](archive/20261213T062625Z/portal.tex) proposes a comparison at a fixed scale in a layered strip. Theorem A bounds moments of the number of boxes with the approach conditions **and** a local test $G_z$. The test has high probability for a given box in the product law. Its inclusion matters when considering many locations. The proof constructs a cheap segment that forces every competing pair to have a shared edge. It allows arbitrary separate prices at the two ends. Section 6 explains how to use the second moment for tests across nested scales.`)
await eval(load("ffpush"))("Bound moments of the number of tested approaches with disjoint prefixes")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 4.8 seconds
Output:



44 versions, 13 batches, 43 direct confirmations
44 PDF and TeX pairs checked. 43 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
44 PDF and TeX pairs checked. 43 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M GUIDE.md
 M README.md
 M SHA256SUMS
 M index.json
?? archive/20261213T062625Z/

 research/archive/20261213T062625Z/portal.pdf     | Bin 0 -> 286729 bytes
 research/archive/20261213T062625Z/portal.pdf.ots | Bin 0 -> 805 bytes
 research/archive/20261213T062625Z/portal.tex     | 325 +++++++++++++++++++++++
 research/archive/20261213T062625Z/portal.tex.ots | Bin 0 -> 770 bytes
 research/archive/20261213T062625Z/report.json    |  34 +++
 research/index.json                              |  20 ++
 11 files changed, 397 insertions(+), 2 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   b959078..26bd325  HEAD -> main
26bd3253da9a28f80fbdbf8d9396d998e433d7bf
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:26:40</summary>

````text
<current_time_reminder>It is 2026-12-13 06:26:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:26:44*

````text
exec
await eval(load("epfile"))('checks/stamps.md',`06:26:25 UTC portal-v1 load('otsportal') pending all four, 44 pairs pushed 26bd3253da9a28f80fbdbf8d9396d998e433d7bf. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:26:44</summary>

````text
<current_time_reminder>It is 2026-12-13 06:26:44 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 06:26:50 UTC

[Portal v1](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T062625Z/portal.pdf) is on `main` in [26bd325](https://github.com/scottnarmstrong/FPP-fluctuations/commit/26bd3253da9a28f80fbdbf8d9396d998e433d7bf). The count includes a local test that has high probability for each fixed box. The next step is to show that enough boxes pass it along the paths that matter. All 43 earlier PDFs now have verified block receipts.

<details><summary>Reasoning summary — 2026-12-13 06:27:09</summary>

**Developing rigorous geometry layers.tex**

**Restricting L2 height bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:27:26</summary>

**Preparing partial-layer bounds**

**Deriving endpoint modulus**

**Establishing slope separation**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:27:46</summary>

**Checking end-to-end bounds**

**Propagating radial bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:28:04</summary>

**Preparing annular scale tests**

**Preparing shell test bounds**

</details>

*Tool call — 2026-12-13 06:28:05*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:28:05 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:28:05</summary>

````text
<current_time_reminder>It is 2026-12-13 06:28:05 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:28:26</summary>

**Tuning rough-envelope parameters**

**Bounding global path cost**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:28:40</summary>

**Preparing dyadic macro-cells**

</details>

*Tool call — 2026-12-13 06:28:40*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:28:40 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:28:40</summary>

````text
<current_time_reminder>It is 2026-12-13 06:28:40 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 06:28:44 UTC

I’m working on estimates that hold around a location chosen by the paths themselves. That distinction matters here. A bound for a location fixed in advance can fail after selecting a place where two paths nearly meet.

<details><summary>Reasoning summary — 2026-12-13 06:29:03</summary>

**Defining multi-shell envelopes**

**Defining thickening bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:29:22</summary>

**Bounding power ratios**

**Bounding portal oscillations**

</details>

*Tool call — 2026-12-13 06:30:10*

````text
exec
store("ly","async(t)=>await eval(load('epfile'))('layers.tex',t)")
let s=await eval(load("readEP"))("portal.tex");await eval(load("epfile"))('layers.tex',s.slice(0,s.indexOf("\\title{")).replaceAll("Counting approaches of two paths","Passage costs across layers")+String.raw`\newcommand{\Zed}{\mathsf Z}
\newcommand{\dd}{\mathop{}\!{\rm d}}
\newcommand{\Ee}{\mathsf E}
\newcommand{\rad}{\mathcal D}
\title{Passage costs across layers\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This paper gives quantitative estimates for a strip divided into independent layers. Walks may backtrack in each layer. We study the cost between moving endpoints and the direction of a path near a specified visit. The main point is to obtain bounded constants at most of the scales around the visit, simultaneously for every possible choice of its location. The estimates use the proposed intrinsic scale and its growth bounds in the preceding papers. The arguments use no Brownian approximation.

\section{Setting}\label{intro}

Take independent nonnegative weights of common law~$\nu$ on the ordinary edges of the square lattice, and put~$\tau_*=\inf\operatorname{supp}\nu$. Assume
\begin{equation}\label{U}\tag{U}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\tau_*=0,\\
  \nu(\{\tau_*\})<\vec p_c &\text{if }\tau_*>0 .
 \end{cases}
\end{equation}
The thresholds are for ordinary and oriented bond percolation. Write~$\mu$ for the time constant, set~$g(t)=\mu(1,t)$, fix~$|t|\le1$, and use
\[
 p=g'(t),\quad P(v)=v_2-tv_1,\quad \ell(v)=g(t)v_1+p P(v),\quad
 e(v)=g(t+v)-g(t)-pv .
\]
Thus a displacement with time component~$s>0$ and transverse component~$y$ has norm minus support
\[
 K(s,y)=s e(y/s).
\]
Here time means the first coordinate. Use the scales
\begin{equation}\label{scales}
 d_t(u)=\tfrac12(g(t+u)+g(t-u))-g(t),\qquad
 s d_t(Q_s^2/s)=Q_s>0,\qquad W_s=Q_s^2,\quad u_s=W_s/s .
\end{equation}
These conventions, including the use of strict convexity and differentiability from~\cite{use}, agree with~\cite{ties,portal}.

\paragraph{Layers.}
For a large integer~$k$ take
\[
 n=k^{20},\qquad L=k^{19},\qquad N_*=4 n^{1.01}.
\]
Divide the lattice into vertical strips of length~$L$ called layers. Omit vertical edges on their faces. Use separate copies of the layers, and zero-cost directed transitions at every joining column from the exit sites of a layer to the corresponding entrance sites of the next. Walks cross the layers in order with arbitrary motion inside each one. The ordinary edges can be traversed in either direction. A cut is at a joining column. Cutting a walk there means cutting at its transition. A walk between cuts uses the intervening layers only. In notation for sites at cuts we suppress the distinction between the copies, using the entrance site to go forward and the exit site to come from the past. For a walk~$\pi$ between vertices~$a,b$ put
\[
 A(\pi)=\sum_{e\in\pi}\tau_e-\ell(b-a),
\]
using physical displacements and counting multiplicities. Write~$S(a,b)$ for the minimum of~$A$ from~$a$ to~$b$ between cuts at distinct times in forward order. It is finite and attained almost surely by the usual bound on lengths of cheap simple paths, applied on the countable set of endpoint pairs. For pinned endpoints, slack is the excess of the reduced cost above~$S$.

\paragraph{Notation for constants.}
All bounds are uniform on the slope chart, with constants allowed to depend on~$\nu$. A polynomial in a specified variable will always have fixed finite degree. By a polylogarithmic bound we mean a bound of the form~$C(\log n)^C$. Overwhelming probability means a probability at least~$1-C_D n^{-D}$ for every fixed~$D>0$, with the bound in the event independent of~$D$. Rounding of sites is to nearest integers.

\subsection{Results}

Here are consequences of the more precise estimates below. For a cut site~$o$ put~$P_o(v)=P(v-o)$. Use the coordinates
\[
 \left(\frac{v_1-o_1}{r},\frac{P_o(v)}{W_r}\right)
\]
at length~$r$, and divide reduced costs by~$Q_r$. Call these the coordinates and costs at scale~$r$.

\begin{thm}\label{single}
At any fixed cut site~$o$ and fixed length~$L\le r\le N_*/100$, the following bounds hold with a random constant having a uniform stretched exponential tail. Fix~$B\ge2$ and use the square~$[-B,B]^2$ at scale~$r$, taking~$Br\le N_*/2$. There is~$\alpha>0$ depending only on the law.
\begin{enumerate}
\item All minimum costs between cuts in the square at scaled time separation at least~$1/B$ are bounded in absolute value by the random constant. Changing either of the transverse endpoint coordinates by at most~$v\le1$, keeping the times and remaining in the square, changes the minimum by at most
\[
 C_B(\omega)(v+L/r)^\alpha
\]
in scaled cost.
\item Every walk between these cuts with endpoints in the square and scaled cost at most~$B$ has all transverse coordinates bounded by~$C_B(\omega)$. Any two visits separated in time by at most~$v\le1$ in scaled coordinates differ transversely by at most~$C_B(\omega)(v+L/r)^\alpha$. Each of its subwalks has scaled cost bounded in absolute value by~$C_B(\omega)$.
\end{enumerate}
The constants in the tails may depend on~$B$.
\end{thm}

For a second result take any fixed~$0<\lambda_1<\lambda_2<1/20$ and the radii
\begin{equation}\label{series}
 r=2^j L\in[n^{1-\lambda_2}, n^{1-\lambda_1}].
\end{equation}
Take~$0<\upsilon<\lambda_1/2$ and~$B\ge 100$. We can use any~$B$ fixed in advance.

\begin{thm}\label{many}
For any~$\delta_0,D>0$ there is a constant~$C_0$ such that outside probability~$C n^{-D}$, simultaneously for every cut site~$o$ in~$[-n^3,n^3]^2$, at least a fraction~$1-\delta_0$ of~\eqref{series} satisfy the following properties.
\begin{enumerate}
\item The bounds in Theorem~\ref{single} hold at~$o,r$ with~$C_0$. For any two sites of the square in forward time order with
… [1260 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:30:10</summary>

````text
<current_time_reminder>It is 2026-12-13 06:30:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:30:52*

````text
exec
await eval(load("ly"))(String.raw`
\section{Estimates in one time interval}\label{time}

The scale estimates of~\cite{int,reg,prof} give constants~$\rho=1/10$, $\eta>0$, $1<p_0\le P_0<\infty$ and a small~$u_0>0$ such that
\begin{align}
 c_1 s^{1/4}&\le Q_s,\qquad
 c_1(s/l)^\rho\le Q_s/Q_l\le
 \min\big(\sqrt{s/l},C(s/l)^{(1-\eta)/2}\big)
       &&(1\le l\le s),\label{rat}\\
 e(\pm u)&\asymp d_t(u),\qquad
 c_1(v/u)^{p_0}\le d_t(v)/d_t(u)\le C(v/u)^{P_0}
       &&(0<u\le v\le u_0).\label{power}
\end{align}
The measure~$\dd g'$ has comparable masses on adjacent equal intervals in~$[-3/2,3/2]$. Also
\begin{equation}\label{strict}
 u_{2s}\le \rho_1 u_s,\qquad \rho_1<1
\end{equation}
for large~$s$, by~\cite[Section~2]{prof}. Define~$\Ee_s(H)=s d_t(Hu_s)$ for~$H\ge1$. At~$H u_s\le u_0$ it lies between~$c_1 H^{p_0}Q_s$ and~$C H^{P_0}Q_s$. In particular
\begin{equation}\label{upperK}
 0\le K(s,y)\le C(1+|y|/W_s)^{P_0}Q_s\qquad(y\in\R).
\end{equation}
For~$|y|/s>u_0$ use~$K(s,y)\le C|y|$ and~$Q_s\le C u_s^{1-P_0}$ from~\eqref{power} applied at~$u_s,u_0$.

Use a reference line of slope~$t$ and denote by~$Y(x)$ the physical transverse offset of a site~$x$ from the line. In a time interval of whole layers of length at most~$8s$, $L\le s\le N_*$, consider the following tests with~$Z\ge1$ and a fixed~$\epsilon>0$. Use
\[
 H=2+(|Y(x)|+|Y(y)|)/W_s,\qquad
 E=C_\epsilon(Z+\log H)^{C_\epsilon} Q_s .
\]
\begin{enumerate}
\item For every walk from~$x$ to~$y$ staying in the interval, without restrictions on the time order of the endpoints,
\begin{equation}\label{lin}
 A(\pi)\ge c_2 |P(y-x)|/Q_s-E .
\end{equation}
\item For all cut pairs with~$s\le l=y_1-x_1\le4s$, $w=P(y-x)$,
\begin{equation}\label{one}
 S(x,y)\ge (1-\epsilon)K(l,w)-E .
\end{equation}
If~$|w|/l\le u_*$ for a small fixed~$u_*>0$ and~$|Y(x)|,|Y(y)|\le n^{10}$, also
\begin{equation}\label{two}
 S(x,y)\le (1+\epsilon)K(l,w)+E .
\end{equation}
\end{enumerate}
The upper restriction on the location is just for convenience in a union bound. The tests refer only to weights in the interval.

\begin{lemma}\label{local}
With fixed suitable constants and~$Z\ge1$, the probability of failure of any test in the interval is at most~$C_\epsilon e^{-c_\epsilon Z^{\omega}}$ for some~$\omega>0$.
\end{lemma}

\begin{proof}
For~\eqref{lin} it suffices to test unrestricted free distances in the plane. In cells of side lengths~$s,W_s$ in time and transverse coordinates this is the lower bound of~\cite[Lemma~2.1]{ties}. It uses the two connections to anchors of~\cite[Lemma~2.1]{int}, then the tilted free lower bound of~\cite[Proposition~3.1]{reg} over a fixed multiple of~$s$. More precisely the error for each pair of cells is~$C v^2 Q_s$ outside probability~$C e^{-v}$, $v\ge1$. That proof works for time displacements up to eight units by placing the anchors farther away. Sum over transverse cell indices~$i,j$ with~$v=Z+C_1\log(2+|i|+|j|)$, with~$C_1$ sufficiently large. Free distances bound the costs of projected layered walks from below.

For~\eqref{one}--\eqref{two} take first~$|w|/l\le u_*$ and consider the analogous two bounds for free costs. We give details of the uniformity in the times. Group the pairs by the transverse unit index~$i$ of~$x$ and the least dyadic~$R\ge1$ with~$|w|\le R W_s$. Then~$R u_s\le 8u_*+u_s$. For~$R>1$ the shape cost is at least~$c_3\Ee_s(R)$ by~\eqref{power}. A change of~$l$ by at most~$a s$ and~$w$ by at most~$a W_s$, for small fixed~$a$, changes it by at most~$C a \Ee_s(R)$. This follows by the derivative bounds for the convex functions~$e(\pm v)$ at~$v\le 2 R u_s$, using~\eqref{power} at a fixed enlargement. Choose~$u_*$ sufficiently small.

Cover the two endpoint regions by squares of side~$\theta a$ in scaled coordinates, with~$\theta$ small. The number of pairs of squares is at most~$C_a(1+R)^2$. From each square connect to an anchor a time~$[as]$ ahead on the central line of the square for the upper test, and from an anchor behind it for the lower test, using the reversed construction at the other end. The reduced costs are at most~$C_a v^2 Q_s$ except with probability~$C_a e^{-v}$ by~\cite[Lemma~2.1]{int}, with the change to tangent subtraction as in~\cite[Section~3]{reg}. For the chord between the anchors, the absolute error of the free cost from the norm is at most~$C v^2\sqrt R\, Q_s$ with the same exception by the point and slope comparisons of~\cite[Section~2]{prof}. The triangle inequality, extending for the lower bound, gives an error at most
\[
 C a \Ee_s(R)+C_a v^2\sqrt R\,Q_s .
\]
Choose~$a$ small depending on~$\epsilon$. For~$R>1$ absorb part of the second term in~$\epsilon K(l,w)$ by the lower power~$p_0>1$. The remaining error is polynomial in~$v$ times~$Q_s$. Use~$v=Z+C_4\log(2+|i|+R)$ and sum over~$i,R$. For~$R=1$ the full error is allowed. This proves the claimed free estimates, using half the specified relative tolerance.

For the other slopes only a lower bound is needed. There is a uniform positive lower bound on the reduced norm divided by displacement length by strict convexity. For a pair of distance~$d$ the free lower tail for a fixed proportional deficit is at most~$C_\epsilon e^{-c_\epsilon d}$ by the ordinary estimates of~\cite[Section~2]{prof}. If the additive error is greater than~$C d$ the test follows by nonnegativity. Otherwise~$d\ge c C_\epsilon(Z+\log H) Q_s$ upon taking the constants in~$E$ large. Sum over both transverse cell indices, using part of the exponent for their logarithms and for~$Z$, and the fact~$d\ge s$ for the polynomial number of vertex pairs per pair of cells.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:30:52</summary>

````text
<current_time_reminder>It is 2026-12-13 06:30:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:31:27*

````text
exec
await eval(load("ly"))(String.raw`
It remains to pass from the free upper test to~\eqref{two}. Simultaneously for all the indicated cut pairs, the layered cost exceeds the free cost by at most
\begin{equation}\label{repair}
 C (N_*/L)L^{1/64}\le C n^{1/12}
\end{equation}
except with probability at most~$C e^{-c n^{\omega'}}$, $\omega'>0$. In fact use a free geodesic, cutting at first hits with the true endpoint at the last cut. The ordinary estimates and length bound as in~\cite[Section~2]{prof} give a length at most~$C N_*$ and every free error in the relevant ball at most~$C N_*^{3/4}$, outside a stretched exponential in~$n$. Subtract the supporting form for the direction of the \emph{whole} chord. The reduced norm of each piece is at most~$C' N_*^{3/4}=o(L)$, by the upper bound on the full cost and the lower bounds on the two complementary parts. All piece slopes are thus bounded by two, using the strict gap off the supported direction uniformly since~$|w|/l\le u_*$. For each piece use the free-to-strip bound of~\cite[Section~2]{prof} at length~$L$. All union bounds here are polynomial in~$n$ by the location restriction, with vertex counts uniform in the line. This proves~\eqref{repair}. Since~$Q_s\ge c_1 L^{1/4}$, the error is absorbed. For~$Z>n$ use a prescribed layered walk of length~$O(s)$ for each indicated pair and the exponential moment. It gives the upper bound with an exception~$C e^{-c Z}$ by taking the power in~$E$ large. For~$Z\le n$ absorb the exception of~\eqref{repair} by decreasing~$\omega$ in the lemma. This completes the proof.
\end{proof}

\subsection{Subintervals}

For an interval~$I$ of whole layers of length~$h\le 2N_*$, one can take a variable~$Z_I\ge1$ depending only on those layers, with the same type of tail as in Lemma~\ref{local}, controlling all its subintervals as follows. In~\eqref{lin} for a walk contained in a time interval of length~$l\in[L,h]$, and in~\eqref{one}--\eqref{two} for time separation~$l$, use~$s=l$ for the units in the estimates and replace the error by
\begin{equation}\label{sub}
 C_\epsilon\left(Z_I+\log(2+h/l)
       +\log(2+(|Y(x)|+|Y(y)|)/W_l)\right)^{C_\epsilon} Q_l .
\end{equation}
Indeed use dyadic lengths~$s=2^j L$ and cover~$I$ by intervals of at most~$8s$ of step~$s$, intersecting with~$I$ at its ends. Each interval of length in~$[s,2s]$ lies in one test interval. The ratios of the corresponding units are bounded by~\eqref{rat}. Sum the failure probabilities with parameters enlarged by~$C(\log(2+h/s))^{2/\omega}$, increasing the power in~\eqref{sub}. For the possible largest lengths above~$N_*$ use a base dyadic length just below~$N_*$, which allows displacements up to four times the base. One may define~$Z_I$ as the first positive integer at which the resulting simultaneous bounds hold. For a portion confined to a single layer, a time length of~$L$ always suffices for~\eqref{lin}.

\section{Joining intervals around a cut}\label{radial}

In applications we need the constants to be bounded at many radii despite the nesting. Center coordinates at the cut site~$o$ and use~$Y=P_o$. On each side of its time cut take independent intervals of layers at distances
\begin{equation}\label{shell}
 [0,L],\quad [L,2L],\quad [2L,4L],\quad \dots ,
\end{equation}
stopping after covering distances~$N_*$. Let~$h_I$ be the length of~$I$ and put~$d(a,b)=\max(a/b,b/a)$ for positive~$a,b$. Fix a small~$\gamma>0$ and take~$\lambda>0$ sufficiently small depending on~$\gamma,\epsilon$. Define
\begin{equation}\label{weight}
 Z_r=\max_I Z_I\,d(h_I,r)^{-\lambda}.
\end{equation}
For each~$r\in[L,N_*]$ this has a uniform stretched exponential tail by summation.

\begin{lemma}\label{joined}
Fix~$\gamma<\rho/4$, $0<\epsilon<1/10$, and use suitably small relative tolerance in~\eqref{sub}. One can take~$\lambda>0$ such that the following hold. Let~$L\le s\le N_*$ and consider the layers within time distance~$s$ of the center. For~$L\le l\le 2s$ write
\[
 V(s,l)=d(s,r)^\gamma(1+s/l)^\gamma,\qquad
 E_*(x,y)=C(Z_r+\log H)^{C} V(s,l) Q_l,\quad
 H=2+(|Y(x)|+|Y(y)|)/W_s.
\]
\begin{enumerate}
\item For every walk from~$x$ to~$y$ staying in these layers within a time interval of length~$l$,
\begin{equation}\label{joinlin}
 A(\pi)\ge c_5 |P(y-x)|/Q_l-E_*(x,y).
\end{equation}
\item For cut pairs in these layers of time separation~$l$, with~$w=P(y-x)$, one has
\begin{equation}\label{joinshape}
 S(x,y)\ge (1-\epsilon)K(l,w)-E_*(x,y).
\end{equation}
For~$|w|/l\le u_*/2$ and both offsets of absolute value at most~$n^6$,
\begin{equation}\label{joinup}
 S(x,y)\le (1+\epsilon)K(l,w)+E_*(x,y).
\end{equation}
\end{enumerate}
\end{lemma}
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:31:27</summary>

````text
<current_time_reminder>It is 2026-12-13 06:31:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:32:01*

````text
exec
await eval(load("ly"))(String.raw`
\begin{proof}
Cut at the boundaries of~\eqref{shell}. Denote by~$b_i$ the lengths in time of the portions in the individual intervals~$I_i$. In the walk estimate, use the number of layers occupied times~$L$ for a portion with ends inside layers, thus using at most~$l+2L$ in all. A walk cannot return across a directed transition. The list consists of whole intervals except for at most two end portions. Consequently for every fixed~$\theta>0$,
\begin{equation}\label{geom}
 \sum_i (b_i/l)^\theta\le C_\theta .
\end{equation}
Let~$w_i$ be the transverse increments and~$T=\sum_i |w_i|/W_l$. Every cut offset divided by~$W_s$ is at most~$H+2T$. The ratios~$W_s/W_{b_i}$ when~$b_i\le s$ are bounded by~$s/b_i$. Also~$h_{I_i}\ge b_i$ and~$h_{I_i}\le s$ by the choice of shells, with the initial length~$L$ allowed. We have
\[
 Z_{I_i}\le Z_r\big(d(s,r)s/b_i\big)^\lambda .
\]
It follows from~\eqref{sub} that the sum of errors is at most
\begin{equation}\label{sumerr}
 C (Z_r+\log(H+T))^C V(s,l)^{1/3} Q_l .
\end{equation}
In detail take~$\lambda$ so small that the powers of~$d(s,r)s/b_i$ after applying~\eqref{sub}, including absorption of the logarithms of~$2+s/b_i$, are at most~$\gamma/3$. Use~$Q_{b_i}\le C(b_i/l)^\rho Q_l$ for~$b_i\le3l$ by~\eqref{rat}, then sum by~\eqref{geom}. For any~$\theta>0$ the expression in~\eqref{sumerr} is bounded by
\[
 \theta T Q_l+C_\theta(Z_r+\log H)^{C_\theta} V(s,l) Q_l
\]
since every fixed power of~$\log(2+T)$ is bounded by a constant times~$1+\sqrt T$.

For the walk bound the sum of the linear terms in~\eqref{lin} is at least~$c_6 T Q_l$ by~\eqref{rat}. Absorb the first error with small~$\theta$. For~\eqref{joinshape} use the lower shape tests for each cut pair. By convexity
\[
 \sum_i K(b_i,w_i)\ge K(l,w),\qquad
 \sum_i K(b_i,w_i)\ge c_7 T Q_l-C Q_l .
\]
For the latter bound,~$e(v)\ge c_7 |v|/Q_l$ for~$|v|\ge u_l$ by~\eqref{power}, the scale equation and convexity. Smaller absolute slopes contribute at most~$W_l$ to the sum of absolute transverse increments. Using a small fraction of the second bound to absorb~$\theta T Q_l$, and starting with relative tolerance less than~$\epsilon/4$, proves~\eqref{joinshape}. For~\eqref{joinup} use sites obtained by rounding on the straight chord at each cut. The offsets are bounded by the larger original offset plus one and all slopes obey the upper test for large~$n$. The sum of the reduced norms differs from~$K(l,w)$ by at most a constant per cut by Lipschitz continuity. This is absorbed by~\eqref{geom} and~\eqref{rat}, and in~\eqref{sumerr} we can use~$H+2$ in place of~$H+T$. Concatenation proves the assertion.
\end{proof}

\begin{lemma}\label{freq}
Fix~$\lambda,\lambda_1,\lambda_2,\delta_0,D>0$ as above. With a fixed sufficiently large~$C_0$,
\[
 \PP\big(\text{more than a fraction }\delta_0\text{ of \eqref{series} have } Z_r>C_0\big)
      \le C n^{-D}
\]
at a given cut site~$o$.
\end{lemma}

\begin{proof}
A single interval~$I$ can contribute at most
\[
 V_I=\one_{\{Z_I>C_0\}}\big(2+2\lambda^{-1}\log_2(Z_I/C_0)\big)
\]
to the number of exceptional radii. For every fixed~$a>0$, $\E e^{a V_I}\to1$ uniformly as~$C_0\to\infty$ by the stretched exponential tail. There are~$O(\log n)$ independent intervals, and the number of radii is at least~$c(\lambda_1,\lambda_2)\log n$. Use the exponential moment at a sufficiently large fixed~$a$, then take~$C_0$ large. This proves the bound.
\end{proof}
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:32:02</summary>

````text
<current_time_reminder>It is 2026-12-13 06:32:02 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 06:32:06 UTC

The scale-counting step works by assigning each bad strip a bound on how many larger or smaller scales it can affect. Those strips use independent weights. This gives a way to control most scales at every candidate location, including locations selected after seeing the environment.

*Tool call — 2026-12-13 06:32:46*

````text
exec
await eval(load("ly"))(String.raw`
\section{Endpoint changes and motion}\label{direc}

We use Lemma~\ref{joined} with fixed small~$\epsilon$ specified just below and with
\[
 0<\gamma<\frac{\rho}{10(P_0+2)}.
\]
We may decrease~$\gamma$ further depending on the law. This choice is made before using Lemma~\ref{freq}.

\subsection{Comparing two successive increments}

Take three visits at cuts in path order, with time gaps~$l,l$, $l\ge L$. Consider the transverse displacements~$w_1,w_2$ in forward order. Write
\[
 X=|w_1|/W_l,\qquad X'=|w_1+w_2|/W_{2l}.
\]
Suppose the two individual slopes relative to~$t$ are small enough (at most a fixed~$u_{**}\le u_*/2$ in absolute value). Fix~$\rho_1<\rho_2<\rho_3<1$ as in~\eqref{strict}. If~$X\ge1$ and~$X\ge\rho_2 X'$, then
\begin{equation}\label{jensen}
 K(l,w_1)+K(l,w_2)-K(2l,w_1+w_2)\ge c_8 \Ee_l(X) .
\end{equation}
In fact the total relative slope has absolute value at most~$(\rho_1/\rho_2)X u_l$, whereas the first has absolute value~$X u_l$. The two slopes differ by at least~$2(1-\rho_1/\rho_2) X u_l$ and both are within~$3X u_l$ of~$t$ in physical slope. The midpoint convexity gap of~$g$ is the integral against~$\dd g'$ of a triangular function on the two slopes, with height at least~$c_9 X u_l$ on the middle third. The mass of this third is at least a fixed proportion of the mass in~$[t-X u_l,t+X u_l]$ by adjacent-interval comparability. Use~$d_t(v)$ comparable to~$v$ times that mass at radius~$v$. This proves~\eqref{jensen}. All three shape costs are at most~$C\Ee_l(X)$ by~\eqref{power}, choosing~$u_{**}$ small. Take~$\epsilon$ small enough to spend at most half the right side in the relative errors.

If the walk has slack~$b$ for its own endpoints, the cost of each part between cuts is at most the minimum for that part plus~$b$, by replacement. Hence from lower tests for the two parts and an upper test for the combined displacement we obtain
\begin{equation}\label{iterate}
 X\le \rho_2 X'+C\big(1+(b+E_1+E_2+E_3)/Q_l\big).
\end{equation}
Here~$E_i$ are the three additive errors. Indeed in the case of~\eqref{jensen} use~$\Ee_l(X)\ge c_{10} X Q_l$ and in the remaining cases the bound holds directly. We may instead take~$X=|w_2|/W_l$ with the same conclusion. This convention handles the two directions of travel from a specified visit. Fix~$\gamma$ small enough also that~$2^\gamma\rho_3<1$.

\subsection{Proof at a single scale}

\begin{proof}[Proof of Theorem~\ref{single}]
Write~$Q=Q_r$, $W=W_r$ and use~$Z=Z_r$ from~\eqref{weight}. In estimates at this scale~$C_B(1+Z)^{C_B}$ denotes an arbitrary fixed polynomial bound, whose constants can change. If useful for complete layers, increase the time radius~$B r$ by~$L$, staying within~$N_*$. The minimum costs in the statement are bounded in scaled units by such a polynomial, by~\eqref{joinshape}--\eqref{joinup} and~\eqref{upperK}. Indeed all the displacements have small relative slope for sufficiently large~$n$ by~\eqref{rat}. In the same way we can allow any such polynomial for the upper budget on the cost in item~2.

Split a walk at any visit. Apply~\eqref{joinlin} with lengths comparable to~$B r$ to the parts before and after the visit. If the largest absolute transverse coordinate in the walk is~$M$ in scaled units, the two lower bounds at a visit realizing it sum to at least
\[
 c_B M-C_B(Z+\log(2+M))^{C_B}
\]
in scaled cost. Comparing with the upper budget gives~$M\le C_B(1+Z)^{C_B}$. Apply the same lower tests before and after an arbitrary subwalk, and on it, to bound its absolute scaled cost. If the end times of a subwalk differ by at most~$v r$, the subwalk stays within an interval of length~$l\le v r+2L$, since it advances in layer order. We may take~$l\ge L$. Use~\eqref{joinlin} at that length with time radius~$(B+1)r$ when needed. The transverse change in physical units is bounded by
\[
 C_B(1+Z)^{C_B}\big(Q Q_l+(1+r/l)^\gamma W_l\big).
\]
By~\eqref{rat} this is at most~$C_B(1+Z)^{C_B} W(v+L/r)^\rho$ when~$0\le v\le1$. This proves the walk estimates.

For the comparison of endpoint changes consider a minimizing walk. We can assume~$1+Z\le n^{c_*}$ with~$c_*>0$ sufficiently small depending on the law and~$B$. In the complementary range the absolute bound on the minimum costs proves the claim upon increasing the polynomial, since~$r/L\le n$ for large~$n$. In the indicated range all the cut offsets are at most~$n^6$ by the preceding estimates. Every portion between cuts has relative slope at most~$u_{**}$ for large~$n$. Indeed the lower bound~\eqref{joinshape} gives a cost at least~$c_{11} l$ minus the additive error for a relative slope greater than~$u_{**}$, by strict convexity. That error and the upper cost bound for the portion are at most
\[
 C_B(1+Z)^{C_B}(1+r/l)^\gamma Q_r=o(L)
\]
for sufficiently small~$c_*$ by~\eqref{rat} and the values of~$N_*,L$. This proves the assertion.

Consider the displacement~$w_l$ at time~$l$ from the initial endpoint, for~$l$ a multiple of~$L$. Apply~\eqref{iterate} at~$l,2l,\ldots$ until the time reaches at least half the total length, where we have the walk bound. Use~\eqref{joinshape}--\eqref{joinup} with time radius~$(B+1)r$. The additive terms divided by the corresponding~$Q_l$ are at most~$C_B(1+Z)^{C_B}(1+r/l)^\gamma$. Summing the geometric series gives
\begin{equation}\label{speed}
 |w_l|\le C_B(1+Z)^{C_B}(1+r/l)^\gamma W_l .
\end{equation}
The same holds from the terminal endpoint.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:32:46</summary>

````text
<current_time_reminder>It is 2026-12-13 06:32:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:33:36*

````text
exec
await eval(load("ly"))(String.raw`
Take now~$v+L/r<1/(4B)$, since otherwise the absolute cost bounds suffice. Choose the first positive multiple~$l$ of~$L$ at least~$vr$. Thus~$v W\le W_l$ by~\eqref{rat}. A change of the starting height by at most~$v W$ permits a replacement of the initial piece to the very same site at time~$l$ with displacement differing by at most~$W_l$. Its relative slope is at most~$u_{**}+u_l\le u_*/2$ for large~$n$, choosing~$u_{**}<u_*/2$. Compare the lower and upper costs of the two pieces by~\eqref{joinshape}--\eqref{joinup},~\eqref{speed} and~\eqref{upperK}. The possible increase in physical reduced cost is bounded by
\[
 C_B(1+Z)^{C_B}(1+r/l)^{\gamma P_0}Q_l
 \le C'_B(1+Z)^{C'_B} Q (v+L/r)^{\rho/2}.
\]
Use the reverse comparison and repeat at the other end. This proves the theorem with~$\alpha=\rho/2$.
\end{proof}

All estimates just proved with fixed~$Z$ are deterministic consequences of Lemma~\ref{joined}. In particular the walk estimates apply to pieces whose endpoints are within layers if the time interval is bounded as there and we already have the required upper budget. They also allow every fixed enlargement of the scaled square, with corresponding constants. We next supply upper connections to such sites.

\subsection{End portions inside a layer}

With overwhelming probability, for every site in~$[-n^4,n^4]^2$ in either layer copy, one can connect to it from the initial face of its layer and from it to the final face, using for each connection the rounded intersection of the face with the line of slope~$t$ through the site. Each connection has reduced cost at most~$(\log n)^{C} Q_L$ and stays within transverse distance~$(\log n)^C W_L$ of this line. When the time difference is zero take the empty connection.

To check the cost assertion for a time difference greater than~$(\log n)^{C_1}$, use the smaller ordinary strip of that length inside the layer with the two vertical faces omitted. Apply the point and free-to-strip bounds of~\cite[Section~2]{prof} at these lengths, with~$C_1$ sufficiently large. At shorter lengths use a prescribed path with the exponential moment. In this last case, if the time difference is one and no vertical edge is available in the smaller strip, use a vertical segment on the interior column of the layer, which is available since~$L>2$. Use~\eqref{lin} at scale~$L$ on the two parts at any visit to bound the maximum transverse displacement as in Theorem~\ref{single}, with polylogarithmic parameters. The bounds hold simultaneously by polynomial union. This also covers arbitrary bounded changes in the rounding on a face for a positive time difference with the same construction at distance one.

At~$r$ in~\eqref{series} these costs are~$o(Q_r)$ and the transverse distances are~$o(W_r)$ by~\eqref{rat}. Thus to join sites a fixed scaled time apart at such a radius one may complete the two end portions to the nearest intervening cuts and use the minimum between the cuts. The first item of Theorem~\ref{many} now follows from the proof of Theorem~\ref{single} and Lemma~\ref{freq}, increasing the fixed square before applying the estimates and taking a union over centers.

\subsection{Motion from the center}

\begin{proof}[Completion of the proof of Theorem~\ref{many}]
Apply Lemma~\ref{freq} and a union bound so that~$Z_r$ is bounded by a fixed constant for the required radii at each site. Use the same~$Z_r$ for the whole argument, including larger lengths.

Take the visit~$o'$ as in the statement, and use the forward side for the notation. Fix a multiple of~$L$ in~$[r/B,Br]$. Double this length through the first one in~$[r n^\upsilon,2r n^\upsilon]$. The latter has transverse displacement at most~$C(\log n)^B W_s$ at its length~$s$. The entire portion from~$o'$ up to that length has cost at most a polylogarithmic bound times~$Q_s$, by~\eqref{sub} on the whole time range with polylogarithmic parameters,~\eqref{upperK}, and the slack comparison. For this use of~\eqref{sub}, impose at all sites under consideration one extra estimate on an interval of length comparable to~$N_*$ covering the required times, with the corresponding variable bounded by~$(\log n)^{C_2}$ with overwhelming probability. Constant enlargements at the ends can be avoided by restricting to length~$N_*$ on the given side. The total relative slope is small by~\eqref{rat}. The estimates for visits and individual portions in the proof of Theorem~\ref{single}, using~\eqref{sub} at the total length and at sublengths, now give polylogarithmic bounds on the scaled locations and absolute costs in units of this total length. In particular every cut portion has small relative slope, by~\eqref{one} and~$L\gg (\log n)^C Q_{N_*}$. All cut offsets are within~$n^6$.

Return to the more precise~\eqref{joinshape}--\eqref{joinup}. In~\eqref{iterate} at length~$l$ along our chain use time radius~$2l$. The starting transverse offset from the line is at most~$W_l$ for large~$n$. The quantity~$H$ in Lemma~\ref{joined} is thus bounded by~$C(2+X+X')$. Since the original slack is~$o(Q_l)$, the recurrence gives
\[
 X\le \rho_2 X'+C d(l,r)^\gamma
                \big(1+\log(2+X+X')\big)^C
 \le \rho_3 X'+C' d(l,r)^{2\gamma}
\]
where the last inequality is understood after absorbing a small multiple of~$X$ on the left. Indeed absorb a small multiple of~$X+X'$ by the bound on powers of a logarithm used after~\eqref{sumerr}. Choose~$\gamma$ initially so that~$2^{2\gamma}\rho_3<1$. Summing this recurrence to the largest length gives a uniform bound on~$X$ at the initial length, because the terminal polylogarithmic bound is multiplied by a negative power of~$n$. Use~\eqref{joinshape}--\eqref{joinup} once more with slack for the cost. The reverse side uses the second choice of~$X$ in~\eqref{iterate}. This proves~\eqref{motion}. For the final visit bound use the walk estimate at a cut just beyond the desired range, for example by proving~\eqref{motion} first with~$2B$ in the range of lengths. This 
… [147 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:33:36</summary>

````text
<current_time_reminder>It is 2026-12-13 06:33:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:34:06*

````text
exec
await eval(load("ly"))(String.raw`
\section{A tilted terminal on a long interval}\label{global}

Take~$N\le 3 n^{1.01}$ divisible by~$L$ and~$q=g'(t')$ with~$|t'|\le1$. Write~$P',\ell',Q_s',W_s'$ for the analogous data at~$t'$. In any interval of whole layers in~$[0,N]$ consider walks from a prescribed site at its initial cut to any height at its terminal cut. Minimize cost minus~$\ell'$ of the displacement. Faces at~$0,N$ are interpreted as cuts on the appropriate sides. This is equivalent to using terminal price~$-q y$ at height~$y$ with a common constant at a given start.

\begin{prop}\label{whole}
Fix~$A_0>0$. With overwhelming probability the conclusions below hold simultaneously on every such interval and at every starting height of absolute value at most~$n^3$. For all walks of slack~$(\log n)^{A_0}Q_L'$ in these problems and all their portions~$\pi$ between cuts at time distance~$s\ge L$,
\begin{equation}\label{globalest}
 |P'(w)|\le (\log n)^C W_s',\qquad
 |A'(\pi)|\le(\log n)^C Q_s',
\end{equation}
where~$w$ is the displacement and~$A'$ uses~$\ell'$. In particular all visits in a single layer are within transverse distance~$(\log n)^C W_L'$ of its starting line of slope~$t'$.
\end{prop}

\begin{proof}
Use~\eqref{sub} for the whole interval~$[0,N]$ in the primed coordinates with a polylogarithmic parameter, using the line through the given start and taking a union over all starts. At the total length~$l$ of a problem the central competitor has cost at most~$(\log n)^C Q_l'$ by~\eqref{two}. Apply~\eqref{lin} at that length to control the terminal displacement, absorbing the logarithm in the linear term as before. Splitting at any visit gives the same location and subwalk cost bounds in units of~$l$. In particular all positions are in the polynomial range of~\eqref{two}. By~\eqref{one} and~$L\gg(\log n)^C Q_N'$, slopes between cuts are within~$u_{**}$ of~$t'$.

Starting at an arbitrary portion between cuts, double its length by adjoining the same length at either end as long as this is possible within the problem. At stopping, its length is at least one third of the whole length, since each remaining part is shorter. Apply~\eqref{iterate} in reverse order. The additive terms divided by the scale at each length are polylogarithmically bounded, by~\eqref{sub} and the slack bound. This proves the first assertion in~\eqref{globalest}. The second follows from the cost estimates for that displacement and replacement. The bound inside a layer follows by splitting its crossing as for the whole problem.
\end{proof}

If~$q=p+x/Q_n$ with~$|x|\le1$ and~$|t'|\le1$, we can use the unprimed form of~\eqref{globalest} for every portion of length~$s\le n$. In fact~$|t'-t|\le C u_n$ as in~\cite[Section~3]{resp}, and~$u_n\le u_s$ by~\eqref{rat}. The mass comparison for adjacent intervals then gives~$Q_s'\asymp Q_s$ as in that same argument. The displacement bound follows by adding~$s|t'-t|$. The difference of the two linear forms on the displacement is bounded by
\[
 s e(t'-t)+|q-p|\,|P'(w)|\le(\log n)^C Q_s
\]
using~\eqref{upperK} and~$|q-p|\le 1/Q_n$. Thus the large length input of Theorem~\ref{many} holds at the specified visits to these walks for sufficiently large~$B$ in its polylogarithmic bounds.

\paragraph{Scope.}
The estimates concern locations, costs and endpoint changes. They do not assert that all almost optimal paths use the same vertices. The coincidence of paths in a fixed positive fraction of the interval is studied in~\cite{ties}. The issue of selecting intervals by an approach of two different paths motivates the conditional counting estimate of~\cite{portal}.

\begin{thebibliography}{99}
\raggedright
\bibitem{int} \emph{The fluctuation scale from a single second difference in planar first-passage percolation}, companion research draft.
\bibitem{reg} \emph{Curvature and conditional crossings in planar first-passage percolation}, companion research draft.
\bibitem{use} \emph{Shape regularity for useful laws in planar first-passage percolation}, companion research draft.
\bibitem{prof} \emph{Tilted profiles and curvature in planar first-passage percolation}, companion research draft.
\bibitem{ties} \emph{Near ties and disjoint crossings in planar first-passage percolation}, companion research draft.
\bibitem{resp} \emph{Changing a gap between starts in planar first-passage percolation}, companion research draft.
\bibitem{portal} \emph{Counting approaches of two paths in planar first-passage percolation}, companion research draft.
\end{thebibliography}
\end{document}`)
await eval(load("compileEP"))("layers")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:


Pages:           12
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
614:Overfull \hbox (12.66016pt too wide) detected at line 222

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:34:08</summary>

````text
<current_time_reminder>It is 2026-12-13 06:34:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:34:11*

````text
exec
await eval(load("ep"))("nl -ba layers.tex | sed -n '208,253p;315,357p'; grep 'newlabel{\\(local\\|joined\\|single\\|whole\\|freq\\|many\\)' checks/build/layers.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

   208	 [0,L],\quad [L,2L],\quad [2L,4L],\quad \dots ,
   209	\end{equation}
   210	stopping after covering distances~$N_*$. Let~$h_I$ be the length of~$I$ and put~$d(a,b)=\max(a/b,b/a)$ for positive~$a,b$. Fix a small~$\gamma>0$ and take~$\lambda>0$ sufficiently small depending on~$\gamma,\epsilon$. Define
   211	\begin{equation}\label{weight}
   212	 Z_r=\max_I Z_I\,d(h_I,r)^{-\lambda}.
   213	\end{equation}
   214	For each~$r\in[L,N_*]$ this has a uniform stretched exponential tail by summation.
   215	
   216	\begin{lemma}\label{joined}
   217	Fix~$\gamma<\rho/4$, $0<\epsilon<1/10$, and use suitably small relative tolerance in~\eqref{sub}. One can take~$\lambda>0$ such that the following hold. Let~$L\le s\le N_*$ and consider the layers within time distance~$s$ of the center. For~$L\le l\le 2s$ write
   218	\[
   219	 V(s,l)=d(s,r)^\gamma(1+s/l)^\gamma,\qquad
   220	 E_*(x,y)=C(Z_r+\log H)^{C} V(s,l) Q_l,\quad
   221	 H=2+(|Y(x)|+|Y(y)|)/W_s.
   222	\]
   223	\begin{enumerate}
   224	\item For every walk from~$x$ to~$y$ staying in these layers within a time interval of length~$l$,
   225	\begin{equation}\label{joinlin}
   226	 A(\pi)\ge c_5 |P(y-x)|/Q_l-E_*(x,y).
   227	\end{equation}
   228	\item For cut pairs in these layers of time separation~$l$, with~$w=P(y-x)$, one has
   229	\begin{equation}\label{joinshape}
   230	 S(x,y)\ge (1-\epsilon)K(l,w)-E_*(x,y).
   231	\end{equation}
   232	For~$|w|/l\le u_*/2$ and both offsets of absolute value at most~$n^6$,
   233	\begin{equation}\label{joinup}
   234	 S(x,y)\le (1+\epsilon)K(l,w)+E_*(x,y).
   235	\end{equation}
   236	\end{enumerate}
   237	\end{lemma}
   238	
   239	
   240	\begin{proof}
   241	Cut at the boundaries of~\eqref{shell}. Denote by~$b_i$ the lengths in time of the portions in the individual intervals~$I_i$. In the walk estimate, use the number of layers occupied times~$L$ for a portion with ends inside layers, thus using at most~$l+2L$ in all. A walk cannot return across a directed transition. The list consists of whole intervals except for at most two end portions. Consequently for every fixed~$\theta>0$,
   242	\begin{equation}\label{geom}
   243	 \sum_i (b_i/l)^\theta\le C_\theta .
   244	\end{equation}
   245	Let~$w_i$ be the transverse increments and~$T=\sum_i |w_i|/W_l$. Every cut offset divided by~$W_s$ is at most~$H+2T$. The ratios~$W_s/W_{b_i}$ when~$b_i\le s$ are bounded by~$s/b_i$. Also~$h_{I_i}\ge b_i$ and~$h_{I_i}\le s$ by the choice of shells, with the initial length~$L$ allowed. We have
   246	\[
   247	 Z_{I_i}\le Z_r\big(d(s,r)s/b_i\big)^\lambda .
   248	\]
   249	It follows from~\eqref{sub} that the sum of errors is at most
   250	\begin{equation}\label{sumerr}
   251	 C (Z_r+\log(H+T))^C V(s,l)^{1/3} Q_l .
   252	\end{equation}
   253	In detail take~$\lambda$ so small that the powers of~$d(s,r)s/b_i$ after applying~\eqref{sub}, including absorption of the logarithms of~$2+s/b_i$, are at most~$\gamma/3$. Use~$Q_
… [6235 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:34:11</summary>

````text
<current_time_reminder>It is 2026-12-13 06:34:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:34:24*

````text
exec
await eval(load("epedit"))("layers.tex",s=>s.replace(String.raw` V(s,l)=d(s,r)^\gamma(1+s/l)^\gamma,\qquad
 E_*(x,y)=C(Z_r+\log H)^{C} V(s,l) Q_l,\quad
 H=2+(|Y(x)|+|Y(y)|)/W_s.`,String.raw` V(s,l)=d(s,r)^\gamma(1+s/l)^\gamma,\qquad
 H=2+(|Y(x)|+|Y(y)|)/W_s,\qquad
\]
\[
 E_*(x,y)=C(Z_r+\log H)^{C} V(s,l) Q_l.`).replace("H=2+(|Y(x)|+|Y(y)|)/W_s,\\qquad\n\\]","H=2+(|Y(x)|+|Y(y)|)/W_s,\n\\]").replace(String.raw` \le \rho_3 X'+C' d(l,r)^{2\gamma}
\]
where the last inequality is understood after absorbing a small multiple of~$X$ on the left. Indeed absorb a small multiple of~$X+X'$ by the bound on powers of a logarithm used after~\eqref{sumerr}.`,String.raw` .
\]
Bound the logarithmic term with its prefactor by a sufficiently small multiple of~$X+X'$ plus~$C' d(l,r)^{2\gamma}$ as after~\eqref{sumerr}. Absorbing the small multiple of~$X$ gives
\[
 X\le \rho_3 X'+C''d(l,r)^{2\gamma}.
\]`).replace("consider the layers within time distance~$s$ of the center","consider the whole layers contained within time distance~$s$ of the center").replace("for large~$n$. The quantity~$H$","for large~$n$. The quantity~$H$"))
await eval(load("compileEP"))("layers");await eval(load("epvis"))("layers",[3,10])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:

Pages:           12
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:34:25</summary>

````text
<current_time_reminder>It is 2026-12-13 06:34:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:34:42*

````text
exec
await eval(load("epfile"))('checks/layers-check.md',String.raw`2026-12-13 06:34 layers v1. Self review. Depends on Profiles Sections 2-3, Ties 2.1, Intrinsic caps and Regularity. No response hypothesis. 
* Uniform free estimates with moving cut faces via finite scaled squares, anchor chord perturbed O(a) relative high-angle cost; sum transverse offsets with logarithmic penalties. For layer upper restrict to n^10 region. (N*/L)L^1/64 ≤C n^.075, absorption by Q_L ≥c n^.2375. Whole support tilt t' controls repairing arbitrary chords of slope <2 bounded away from 2. Lower tests hold on all heights. 
* Dyadic radial sum subtract errors with log cumulative variation absorbed by fraction relative convexity or linear cost. Shell variable uses only layers of interval because it is defined by layered tests, even though proved by comparison with free plane. At most two partial shell intervals; widths of whole portions distinct by factor 2 up to multiplicity four. Frequency for every possible site via exponential moments of log(positive tail threshold). 
* Absolute scaled movement using both lower pieces, including backward partial layer and true cuts. Recursion contraction uses asymmetric Jensen gap whenever first normalized displacement is ≥rho2 times larger scale normalized displacement; works also backwards. Uniform moduli using small-time replacements to same endpoint; two-ended comparisons in sequence. Chose gamma initially small enough for rho3*2^(2gamma)<1. 
* Theorem B part 2 uses first polylog general comparison then fixed-radius weighted tests as powers. First/last partial layer to arbitrary vertices uses interior-column detour at length one. Prop 5.1 extends arbitrary cut portion to ≥1/3 whole by doubling either side. For q tilt compare with t at s≤n by |t_q−t|≤C W_n/n. 
* Clean 12-page PDF. Inspected pages 3 and 10.`,">")
await eval(load("epfreeze"))("layers",1);await eval(load("otsarchive"))("layers-v1","layers.tex layers.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.9 seconds
Output:


layers-v1.tex f3fb18e4e025e7459d9d81cf8edfe35a3c4bb8109cbfe5de1a0a3fa6f72ee773
inventory 37634 417
missing [] multiple []
cites Counter({'prof': 6, 'resp': 2, 'ties': 2, 'int': 2, 'reg': 2, 'use': 1, 'ties,portal': 1, 'int,reg,prof': 1, 'portal': 1})
markers ['draft', 'Proposed', 'proposed', 'gap', 'gap', 'draft', 'draft', 'draft', 'draft', 'draft', 'gap', 'draft', 'draft']
45-70 \section{Setting}\label{intro} 

{"chunk_id":"7e29ad","wall_time_seconds":1.00119462,"session_id":60300,"original_token_count":37,"output":"timestamps/20261213T063442Z-layers-v1\nlayers.pdf: OK\nlayers.tex: OK\n64ea32710f10c98ae85ba0e7794beeea5cc7a7d013cf29dc329361e98107f952  SHA256SUMS\n"}
{"chunk_id":"dc64c5","wall_time_seconds":0.618040122,"exit_code":0,"original_token_count":197,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n    append 53eacf9a75bffbf8beda2b38c115acae0303f24d35516728151f161e84bc1e09\n    sha256\n    append 40de69fd4d432b3aa2656600e76fd3bd\n    sha256\n    append 6371bb96e08215f423f50ed27a2dd7389ca876f2648073b493ea737e18277132\n    sha256\n    prepend 988ffca8e1b8540757bbb48654c71c3b9558735376c0e71f4d88886c34d715a6\n    sha256\n    append 61f1340c6903a0844c845d9e580daca9c1fd97871e9ecc04d9570a893ef80898\n    sha256\n    prepend 6b1e3c83\n    append 1f0e66c6343e9154\n    verify PendingAttestation('https://alice.btc.calendar.opentimestamps.org')\n\n"}
{
 "checked_at_utc": "2026-12-13T06:34:44+00:00",
 "manifest_sha256": "64ea32710f10c98ae85ba0e7794beeea5cc7a7d013cf29dc329361e98107f952",
 "file_count": 3,
 "bitcoin_proof_count": 0,
 "pending_attestations": {
  "https://btc.calendar.catallaxy.com": 3,
  "https://bob.btc.calendar.opentimestamps.org": 3,
  "https://finney.calendar.eternitywall.com": 3,
  "https://alice.btc.calendar.opentimestamps.org": 3
 },
 "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:34:44</summary>

````text
<current_time_reminder>It is 2026-12-13 06:34:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:34:50*

````text
exec
store("otslayers","timestamps/20261213T063442Z-layers-v1");await eval(load("addreg"))("layers","Uniform motion and endpoint estimates at most scales around every cut site.",String.raw`## Estimates across layers

[Layers v1](archive/20261213T063442Z/layers.tex) supplies geometric estimates for the strip with directed transitions between successive layers. Theorem A bounds changes of the minimum cost when the endpoints move. Theorem B treats most radii around every possible cut site simultaneously. Proposition 5.1 gives the large-scale input for a tilted terminal. These proofs use the geometry of the intrinsic scales and do not assume the response estimate (R).`)
await eval(load("ffpush"))("Control layered paths simultaneously at most radii around any cut site")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 4.5 seconds
Output:



45 versions, 14 batches, 43 direct confirmations
45 PDF and TeX pairs checked. 43 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
45 PDF and TeX pairs checked. 43 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M GUIDE.md
 M README.md
 M SHA256SUMS
 M index.json
?? archive/20261213T063442Z/

 research/archive/20261213T063442Z/layers.pdf     | Bin 0 -> 306391 bytes
 research/archive/20261213T063442Z/layers.pdf.ots | Bin 0 -> 1015 bytes
 research/archive/20261213T063442Z/layers.tex     | 417 +++++++++++++++++++++++
 research/archive/20261213T063442Z/layers.tex.ots | Bin 0 -> 980 bytes
 research/archive/20261213T063442Z/report.json    |  34 ++
 research/index.json                              |  20 ++
 11 files changed, 489 insertions(+), 2 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   6c82e70..832c74f  HEAD -> main
832c74f152964cc255eecedd6927b758d242c61c
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:34:54</summary>

````text
<current_time_reminder>It is 2026-12-13 06:34:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:34:59*

````text
exec
await eval(load("epfile"))('checks/stamps.md',`06:34:42 UTC layers-v1 load('otslayers') pending all four, 45 pairs pushed 832c74f152964cc255eecedd6927b758d242c61c. Also pending load('otsportal'). `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:34:59</summary>

````text
<current_time_reminder>It is 2026-12-13 06:34:59 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 06:35:03 UTC

[Layers v1](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T063442Z/layers.pdf) is on `main`. I’ll now combine the geometric estimates with the box count to test whether competing paths can stay almost tied at many scales around the same approach.

<details><summary>Reasoning summary — 2026-12-13 06:35:24</summary>

**Defining encounter-good property**

**Refining encounter theorem**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:35:45</summary>

**Refining localized Ties lemma**

**Building restricted chord bounds**

**Dividing motion into chunks**

</details>

*Tool call — 2026-12-13 06:35:52*

````text
exec
await eval(load("ep"))("sed -n '179,280p' ties.tex; grep newlabel checks/build/ties.aux | head -55")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\begin{lemma}\label{skeleton}
There is a fixed~$B_0$ such that outside probability~$C e^{-c m}$, simultaneously for every simple crossing with~$|P(z_0)|\le m^{1/4} W_n$ and~$A(\pi)\le m^{1/4} Q_n$,
\begin{equation}\label{variation}
 \sum_{j=1}^m\left(|h_j-h_{j-1}|+
          \frac{(-A(\pi_j))_+}{Q_l}\right)\le B_0 m.
\end{equation}
The test can be made using just the edges of the original strip.
\end{lemma}

\begin{proof}
For a full-plane path segment~$\sigma$ of displacement~$z$ between columns at distance~$l$ or~$l+1$, set
\[
 V(\sigma)=-A(\sigma)/Q_l+b|P(z)|/W_l
\]
with~$b>0$ small. By~\eqref{explow} and~\eqref{rat}, the supremum of~$\exp(\lambda V(\sigma)_+)$, over segments from any given initial cell of length~$W_l$, has expectation bounded by a fixed constant for sufficiently small~$\lambda>0$. The same is true with the restriction to any deterministic graph.

For a fixed height array~$h$ consider all families of edge-disjoint segments with the given initial cells and column increments. As in~\cite[Section~3]{crowd}, the expected supremum of the products of~$\exp(\lambda V_+)$ over such families is bounded by~$C^m$. Indeed write each product as the volume of a rectangle with those side lengths in the positive orthant. Move the supremum under the integral. The resulting events are disjoint occurrences of decreasing exceedance events, with the path edges as certificates. The van den Berg--Kesten inequality~\cite{BK} and integration give the claim. One may first restrict to finite boxes and round weights upwards, using strict exceedances, then exhaust and take limits. For finite-valued independent inputs the increasing-event inequality applies after reversing order, or by encoding the variables monotonically with independent bits.

Write~$V_h=\sum_j|h_j-h_{j-1}|$ and~$N_\pi=\sum_j(-A(\pi_j))_+/Q_l$. For the actual pieces, which are edge-disjoint,
\[
 \sum_j V(\pi_j)_+\ge N_\pi,\qquad
 \sum_j V(\pi_j)_+\ge b(V_h-m)-C m^{3/4}.
\]
The last bound uses~$Q_n/Q_l\le C\sqrt m$. Thus if~$V_h+N_\pi>B_0m$ then this sum is at least~$c_1 B_0 m+c_1 V_h-C_1 m$ for fixed~$c_1>0$. The probability for this array is at most~$\exp(C_2m-c_2B_0m-c_2 V_h)$. There are at most~$C m^2$ choices for~$h_0$. Summing over the increments using~$\sum_{k\in\Z}e^{-c_2|k|}<\infty$ proves the assertion with large~$B_0$. The event that any crossing inside the strip violates the bound depends only on that strip, even though we used full-plane estimates in its proof.
\end{proof}

In particular at least half the pieces satisfy
\begin{equation}\label{ordinarypiece}
 |P(z_j)-P(z_{j-1})|\le B W_l,\qquad A(\pi_j)\ge-B Q_l
\end{equation}
for a fixed large~$B$. We use this value of~$B$ in the next section.


\section{A sparse change of weights}\label{sprinkle}

\begin{lemma}\label{lowbox}
There are~$L_0<\infty$ and~$p_0>0$ with the following property, uniformly over vertical translates of the reference line. In a strip of length~$l$ or~$l+1$ 
… [9215 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:35:52</summary>

````text
<current_time_reminder>It is 2026-12-13 06:35:52 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:36:15</summary>

**Formulating K,D choices**

</details>

*Tool call — 2026-12-13 06:36:16*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:36:16 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:36:16</summary>

````text
<current_time_reminder>It is 2026-12-13 06:36:16 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:36:33</summary>

**Formulating a hybrid-goodness test**

</details>

*Tool call — 2026-12-13 06:36:34*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:36:34 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:36:34</summary>

````text
<current_time_reminder>It is 2026-12-13 06:36:34 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:36:54</summary>

**Preparing second iid field**

</details>

*Tool call — 2026-12-13 06:36:54*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:36:54 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:36:54</summary>

````text
<current_time_reminder>It is 2026-12-13 06:36:54 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:37:21</summary>

**Preparing radius-R Portal setup**

**Fixing compact constants**

**Setting G_z scale**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:37:38</summary>

**Preparing marked-encounter bounds**

**Bounding fine-cell counts**

**Reconciling failure-time mismatch**

</details>

*Tool call — 2026-12-13 06:37:42*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:37:42 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:37:42</summary>

````text
<current_time_reminder>It is 2026-12-13 06:37:42 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 06:37:46 UTC

I’ve checked how to refresh a smaller box without losing evidence of an earlier near tie. The comparison can keep the part of a path where the tie was observed and reconnect the other end. This lets the counting argument reuse the same event across many possible meeting locations.

*Tool call — 2026-12-13 06:38:18*

````text
exec
await eval(load("epfile"))('checks/merging.md', String.raw`
06:37 Layers and Portal v1 written checked, see checks/layers-check.md and portal-check and definitions. Next encounters.tex Ties density and subpoly mass at true encounters. KEY maximum trick for A_j tests and hybrid probability. For each dyadic arm interval I_s=[u+s,u+2s] plus central ±L as Layers §3, and for EACH potential parent radius r and collections of any subset of smaller masks swapping cylinders centered at candidate and ±R for R≤r, define Z_I(r) maximal variable of Layers eq(2.9) on that interval for both fields at all such choices. At most 2^{log2(r/s)+2}≤4(1+r/s) distinct choices since R<s doesn't affect I_s. Thus Z_I^*=sup_r Z_I(r) d(s,r)^−λ/2 has uniform stretched tail for tiny λ and independent across I. Weight another d(s,r)^−λ/2 to get frequency. No spatial localization of tests necessary. After edits in a current k-annulus, require for all its finite affected I that every earlier criterion threshold valid both directions, via same union bound with threshold (r_j/s)^λ large by stride B chosen after all constants. 
At typical old meeting, any near alternative passing within W_{r/B} at same time also obeys Layers B.2 by its proof, since offset≤W_l along chain suffices. Necessary for preserving original sublevel mark in forcing. Global near diameter at N via Ties with shrinking margins. Remote alternative at p with displacement ≥n^-h W_N cannot hit a tiny refreshed cylinder of scale r0=n^.95+ε nor immediate old anchor interval by Prop5.1 Layers (uniform speed), so survives at new slack C Q_{r0}. Thus append such global diameter event B and also late-disjoint Ties at N (restored through new center) in Portal §6 with smallest radius projection to get power-weighted exceptional mass. For multi-scale Ties failure similarly add a terminal slightly smaller coarse box in chain. For all projections refresh **whole specified child cylinder** in typical field via unconditional geometry and independent radial hybrid replacement. If child scale r' box centered z on time grid r' and height W_r', hole time ±T r' plus width D W_{r'}, choose D≥4T, use Portal at R=T r' (thus full test box inside hole, old disjoint prefix until −4Tr' and anchors at ±2Tr' undisturbed). New field rough geometry controlled by jointly good replacement from Layers §3 frequency variable sup over all r masks of recombination at specific site weighted by d(s,r)^−λ, then Fubini to get many scales with conditional probability ≥.9 for each fixed old geometry. This is independent of whether parent failure occurred. For offending near-alternatives conditional event, need restore unchanged subportion where fail diameter/separation occurs. Retain up to very first (or from last) touch, attach to old reference witness via cheap refreshed connector v to ±2Tr', old reversed upper caps + old witness segment lower give cost loss C Q_{r'} via separate prices. Diameter at center can shift by continuity to untouched nearby time. Uniform conditional parent Ties failure for any price data on ±T r compact, crossing cost ≤D2Q_r, confined inside spatial cylinder much narrower than D. Use Ties proof §§3,4 with sparse comparison aligned layers (m fixed before n, round each cut to L multiples; cheap crossings via Portal 2.1 and Layers A), then original Ties Thm C for disjoint close. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:38:18</summary>

````text
<current_time_reminder>It is 2026-12-13 06:38:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:38:56*

````text
exec
store("enc","async(t)=>await eval(load('epfile'))('encounters.tex',t)")
let s=await eval(load("readEP"))("portal.tex");await eval(load("epfile"))('encounters.tex',s.slice(0,s.indexOf("\\title{")).replaceAll("Counting approaches of two paths","Competing paths at many scales")+String.raw`\newcommand{\HH}{\mathcal H}
\newcommand{\PPi}{\mathcal P}
\newcommand{\BB}{\mathcal B}
\newcommand{\RR}{\mathcal R}
\newcommand{\EE}{\mathcal E}
\newcommand{\DD}{\mathcal D}
\newcommand{\FF}{\mathcal F}
\newcommand{\slack}{\mathsf s}
\title{Competing paths at many scales\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent We study the locations where two nearly optimal paths can approach each other with disjoint initial pieces. We prove bounds on the expected number of these locations at a fine resolution. At most of the radii around such an approach, nearly optimal paths for each one of the problems must be close together and must intersect in specified bands. The conclusion accounts for the choice of location by the paths themselves. It uses a conditional moment estimate at a coarser scale. All results are proposed proofs using those of the companion papers, with no hypothesis of quadratic curvature or of a Brownian profile.

\section{Setup and results}\label{intro}
`+s.slice(s.indexOf("On the unoriented edges"),s.indexOf("\\paragraph{Potential locations.}")).replace("of Theorem~\\ref{mom}","below")+String.raw`
Here the prices are deterministic. For a cut site~$o$ write~$P_o(v)=P(v-o)$. Take
\[
 n=k^{20},\qquad L=k^{19},\qquad N\le3 n^{1.01}
\]
as in~\cite{layers}, for large integer~$k$. Use~$d=\lfloor W_L\rfloor$. The locations we count are the points~$o=(iL,jd)$ with integer~$i,j$ and~$|jd|\le n^3$. Fix~$0<\lambda_1<\lambda_2<1/20$, $0<\upsilon<\lambda_1/2$ and~$A_0\ge1$. Let
\begin{equation}\label{radii}
 \RR=\{2^a L: a\in\Z,\ n^{1-\lambda_2}\le 2^a L\le n^{1-\lambda_1}\},
 \qquad R_*=2 n^{1-\lambda_1+\upsilon}.
\end{equation}
Only locations at time distance at least~$R_*$ from the two ends are used. Set~$P_n^*=(\log n)^{A_0}$.

\paragraph{Encounters.}
Let~$\EE$ be the set of counted locations~$o$ admitting two walks, one for each problem, with all the following properties.
\begin{enumerate}
\item They have slack~$P_n^* Q_L$, and their prefixes through the cut at~$o_1$ have no common ordinary edge.
\item Their sites at this cut have~$|P_o|\le P_n^* W_L$.
\item At each cut at time distance~$s\le R_*$ from~$o_1$, $s\ge L$, both have~$|P_o|\le P_n^* W_s$.
\end{enumerate}
The last bound is available for tilted free terminals by~\cite[Proposition~5.1]{layers}, with the indicated change of slope there, taking~$A_0$ sufficiently large. It is included explicitly here. Membership is by existence, and we do not select one pair in advance.

\paragraph{Near minimizers at a location.}
Fix an integer~$T_0\ge 4$, $D_0\ge1$ and~$0<\tau<1/4$. For~$o\in\EE$, $r\in\RR$, and~$J=1,2$ consider all walks for problem~$J$ with
\begin{equation}\label{testwalk}
 \text{slack }\sigma Q_r,\qquad
 |P_o|\le D_0 W_r\ \text{in the layers between }o_1-(T_0+4)r,\ o_1+(T_0+4)r .
\end{equation}
Here~$\sigma>0$ is a fixed small number to be chosen. Say that~$r$ passes if for each~$J$ the following hold in the central interval~$[o_1-T_0r,o_1+T_0r]$.
\begin{enumerate}
\item In every cut of this interval the diameter of the heights of these walks is at most~$\tau W_r$.
\item Each two of these walks share an ordinary edge in every subinterval of whole layers of time length at least~$\tau r$ in this interval.
\end{enumerate}
The two paths in a comparison have the \emph{same} problem~$J$. The disjoint prefixes defining~$\EE$ are for different problems.

\begin{thm}\label{many}
Assume~\eqref{U}. Given the fixed parameters above and~$\delta>0$, there exist~$\sigma,c_1>0$ such that
\begin{equation}\label{manyest}
 \E\#\{o\in\EE:\ \text{more than }\delta|\RR|\text{ radii fail at }o\}
       \le C n^{-c_1}.
\end{equation}
\end{thm}

\begin{thm}\label{total}
Under the same assumptions, for every~$\theta>0$,
\begin{equation}\label{totalest}
 \E\#\EE\le C_\theta n^\theta.
\end{equation}
\end{thm}

These estimates are uniform over the price functions. Constants can depend on the indicated fixed parameters and the law. We also obtain a bound with a rare event attached to the count in Section~\ref{small}. The results apply to the layered setup. No assertion here requires a directedness property for lattice geodesics in the plane.

\paragraph{Main issue.}
At a deterministic location the near-minimizer test can be made arbitrarily reliable. A union bound over the fine grid can cost a large power of~$n$. Even for a fixed center, tests of nearly optimal paths at different scales have dependencies through the prices supplied by the rest of the environment. We use the approach count of~\cite{portal} to control the sum over possible finer locations, conditionally on the exterior. Only a fixed second moment is needed. Its constant will be chosen before the tolerance~$\sigma$ becomes small. This order of choices allows arbitrarily large separation between the scales used in a single nested sequence.
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:38:56</summary>

````text
<current_time_reminder>It is 2026-12-13 06:38:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:39:41*

````text
exec
await eval(load("enc"))(String.raw`
\section{A test in a fixed cylinder}\label{tie}

Use the scale bounds of~\cite[Section~2]{layers} with~$\rho=1/10$ and some~$\eta>0$,
\begin{equation}\label{rat}
 c_2 s^{1/4}\le Q_s,\qquad
 c_2(s/l)^\rho\le Q_s/Q_l\le
 \min\big(\sqrt{s/l},C(s/l)^{(1-\eta)/2}\big)
 \qquad(1\le l\le s).
\end{equation}
All descriptions by scaled coordinates at length~$s$ use time, transverse and cost units~$s,W_s,Q_s$. Time intervals for constrained crossings start and end at cuts. A cylinder is specified by a time interval and a transverse interval about a line of slope~$t$. Its ordinary edges have both endpoints in the cylinder and belong to its layers. A walk in the cylinder stays there. We allow rounding of reference heights. Write~$Y$ for the physical transverse offset from the line.

\begin{lemma}\label{min}
Use a cylinder of time length~$s$ and transverse range~$|Y|\le D W_s$, where~$s/L\to\infty$ and~$s\le 3 n^{1.01}$. Minimize between the time faces, imposing separate or joint deterministic endpoint prices and the cylinder restriction. Fix~$M>0$, $0<b<D$ and~$0<\alpha<1/4$. Among walks with
\[
 |Y|\le (D-b) W_s\ \text{throughout},\qquad A(\pi)\le M Q_s
\]
consider all those within~$v Q_s$ of the restricted infimum, taking none if there is no finite priced crossing. Given~$\xi>0$, for all sufficiently small fixed~$v>0$ and all sufficiently large~$n,s/L$, except with probability at most~$\xi$,
\begin{enumerate}
\item the diameter of all cut heights at each cut in the middle half is at most~$\alpha W_s$,
\item each pair has an ordinary edge in common in every subinterval of whole layers in the middle half of length at least~$\alpha s$.
\end{enumerate}
The bound is uniform over the prices, and applies conditionally on all exterior weights that determine such prices. One can use any fixed smaller margins at the ends. One can also use ranges for~$D,b,M$ in fixed compact subsets of their admissible ranges.
\end{lemma}

\begin{proof}
We detail how to use~\cite[Sections~3,4,6]{ties} with the cylinder restriction and layer crossings. In a layer erase loops first. Extra visits to a face in the same layer cannot occur in a simple piece since the sites have only a single incident edge within that layer. The resulting walk projects to a simple ordinary strip crossing with the same cut heights. It is enough to prove the assertions for these crossings. If needed in probability estimates, extend the independent weights to the rest of the plane with fresh weights, regardless of the exterior that supplied the prices. All constrained minima still use only the cylinder.

First consider a band of whole layers of length~$l$ and a box inside the cylinder in this band with~$|Y-y|\le2R W_l$ for some transverse center~$y$. Let~$U$ denote the cylinder minimum. The following comparison from~\cite[Proposition~3.2]{ties} holds with~$m$ fixed sufficiently large, $l/L$ sufficiently large after~$m$, $1\le R\le m^\gamma$ and~$\gamma>0$ fixed sufficiently small. Given all weights outside the box and any finite~$Z$ determined by them, the conditional probability of
\begin{align}
 &|U-Z|\le d_1,\qquad d_1=Q_l/(30\sqrt m),\nonumber\\
 &\text{a walk within }d_1\text{ of }U\text{ has a simple band piece in }
      |Y-y|\le R W_l\text{ of cost } A\le R Q_l \label{smallbox}
\end{align}
is at most~$C m^{-\gamma}$. In the second line the band piece goes from cut to cut.

Here are the details of the comparison. Divide the band at cuts into~$m$ parts with lengths within~$L$ of~$l/m$, and use~$q=Q_{l/m}$, $w=W_{l/m}$. Except with conditional probability at most~$C e^{-c m}$ every such piece has, on at least half the parts,
\begin{equation}\label{usual}
 |\Delta Y|\le C_3 w,\qquad A\ge-C_3 q
\end{equation}
for a fixed~$C_3$. Indeed~\cite[Lemma~2.2]{ties} applies with the same grid proof. From a cell of width~$w$ the exponential moment of the positive part of~$-A/q+c_3|\Delta Y|/w$ maximized over that part is uniformly bounded at a small positive parameter by~\cite[Proposition~3.1]{reg}. This holds for lengths within a factor two by~\eqref{rat}. Multiplying over the independent parts for any prescribed list of cells, the probability of a large sum of absolute jumps in cells plus negative costs in units of~$q$ is bounded by
\[
 \exp(C m-c_4 B m-c_4\textstyle\sum |\Delta i|)
\]
at threshold~$B m$. In fact the sum of the positive parts bounds the negative costs and also bounds~$c_3\sum|\Delta i|-C m$, since~$R Q_l/q\le C m^{\gamma+1/2}$. Here~$i$ denotes the successive cell index. Summing from polynomially many initial cells gives~\eqref{usual} for large~$B,C_3$. The tested pieces are confined to the box, so the estimate uses only its weights.

In each part a box of transverse half width~$C_4 w$ has probability at least~$p_*>0$ of supplying crossings of cost at most~$-(C_3+1)q$ for all pairs at its ends within~$(C_3+2)w$ of the center line. Take~$C_4$ sufficiently large. To verify this, use outer quarters to connect the allowed endpoints to central sites, and a large fixed number of short successive negative trials in the middle. Round times at cuts. The outer connections with bounded costs and bounded transverse ranges in units of the part have probability at least~$1/2$ by~\cite[Theorem~A]{layers}. Use~\cite[Lemma~2.1]{portal} on each short interval, and~\eqref{rat} to make the total saving as large as required. The hypotheses on~$L$ in that lemma hold for large~$n$ since~$s\le3 n^{1.01}$. All these trials can use independent successive intervals. The resulting event requiring existence of cheap crossings in the box is decreasing.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:39:42</summary>

````text
<current_time_reminder>It is 2026-12-13 06:39:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:40:10*

````text
exec
await eval(load("enc"))(String.raw`
Use an independently translated grid of transverse centers of spacing~$4 C_4 w$ on each part. Keep just the boxes that fit in the original box. Their number is bounded by~$N_0=C m R W_l/w\le C' m^{2-\eta+\gamma}$. By~\eqref{rat}, each good part of a witness chosen before the random grids has probability bounded below of having its initial point within~$w$ of a retained center. Independently with probability~$\theta=m^{-\gamma}/\sqrt{N_0}$ change the weights of each retained box to their law conditional on the cheap crossing event, using the monotone coupling of~\cite[Section~3]{portal}. The probability given a witness with~\eqref{usual} that there is no saving of at least~$q$ by replacing some part is at most~$\exp(-c_5 m\theta)$, since the crossings can be substituted at cuts. A saving of~$q$ lowers~$U$ from at least~$Z-d_1$ to strictly below~$Z-d_1$. With the grids fixed, averaging the independent choices gives a density of second moment at most
\[
 (1+\theta^2/p_*)^{N_0}\le \exp(m^{-2\gamma}/p_*).
\]
The conditional total variation is thus at most~$C m^{-\gamma}$. Since the minimum never increases, this bounds the threshold crossing probability. Take~$\gamma<\min(1/4,\eta/4)$ so that~$m\theta$ grows as a positive power. This proves~\eqref{smallbox}.

Now use a large fixed~$H$ and~$M_1=\lceil H^{40}\rceil$. By~\cite[Lemma~2.1]{ties} the walks in question, after erasure, have subpiece costs at most~$C H Q_s$ and motion over time~$2s/M_1$ at most~$C H M_1^{-\rho} W_s<W_s/(100H)$, except with a probability tending to zero as~$H$ grows. Use the independent extension for this bound, taking~$H$ larger than the fixed window and cost parameters. Cover the middle interval by bands between cuts of lengths~$l$ between~$s/(2M_1)$ and~$2s/M_1$, using large~$n$. A pair separated by~$W_s/H$ at any column inside gives such a band and a box as above with
\[
 R W_l=W_s/(10H).
\]
One walk crosses in its inner part and the other avoids the box. Indeed use a transverse grid of spacing~$W_s/(100H)$ and the motion bound on all visits. The box fits inside the cylinder since the walks have margin~$b W_s$. We have~$R\ge1$ and~$R Q_l\ge C H Q_s$ for large~$H$ by~\eqref{rat}. Take~$Z$ to be the minimum for walks avoiding the box, which must be finite in the case considered. Choose~$m$ large after~$H$ to make the error in~\eqref{smallbox} small after summing over the bounded list of bands and centers. Then take~$v$ small so that~$v Q_s\le d_1$, possible by~\eqref{rat}. This bounds the failure of the diameter estimate for all visits of erased walks at all columns of the central interval. We may enlarge that interval by a fixed small amount inside the time faces.

Finally take a fixed finite list of subintervals between cuts, each of length comparable to~$\alpha s$ and inside the enlarged interval, such that every interval in item~2 contains one. In one such subinterval two erased paths without a shared edge give edge-disjoint ordinary crossings. Their costs in units of its length are bounded by a fixed constant with probability arbitrarily close to one by the same path control at a fixed large parameter. Their endpoint offsets obey a fixed bound as well. Choose the integer parameter of~\cite[Theorem~C]{ties} large enough that these bounds fit that theorem and its exception is small after the finite union. Choose the diameter tolerance above sufficiently small, by increasing~$H$ after this choice, so that its closeness requirement holds on the whole subinterval. This excludes edge-disjoint crossings. The subintervals need only a fixed positive time margin, proving all the stated versions.
\end{proof}
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:40:10</summary>

````text
<current_time_reminder>It is 2026-12-13 06:40:10 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 06:40:14 UTC

The near-tie estimate extends to a cylinder whose outside weights determine the endpoint prices. I used changes confined to the cylinder, so fixing the exterior doesn’t affect the comparison. That’s the form needed to apply the estimate repeatedly at smaller scales.

*Tool call — 2026-12-13 06:41:04*

````text
exec
await eval(load("enc"))(String.raw`
\section{Geometry before and after refreshing a cylinder}\label{geometry}

Fix~$T=T_0+2$. At each radius~$r$ use a grid of sites~$z=(u,y)$ with~$u$ a multiple of~$r$ and~$y$ a multiple of~$\lfloor W_r\rfloor$. Associate to~$o$ a site~$z=z_r(o)$ such that
\begin{equation}\label{grid}
 |u-o_1|\le r/2,\qquad |P_z(o)|\le W_r .
\end{equation}
Use nearest choices with fixed rounding. For a constant~$D$ chosen below let~$\BB_z$ be the cylinder of layers from~$u-Tr$ to~$u+Tr$ with~$|P_z|\le D W_r$. Refreshing it means replacing its internal weights with an independent sample, keeping all other weights. We take~$D>10T$ so the test box of~\cite[Theorem~A]{portal} at scale~$Tr$ centered at~$z$ is inside~$\BB_z$. The grid obeys the required packing bound in units~$Tr,W_{Tr}$ by~\eqref{rat}. Only sites arising from~\eqref{grid} for the allowed locations are used. The required distances from the ends hold for all large~$n$.

The following argument works with any additional fixed list of polynomial scale ranges of the form~$[n^{a_1},n^{a_2}]$ with~$19/20<a_1<a_2\le 1-\lambda_1$, using dyadic multiples of~$L$ as in~\eqref{radii}. Whenever we assert that a property holds on most radii, the fraction of failures can be prescribed arbitrarily small and fixed in each range. All constants are allowed to depend on this choice. We impose the properties simultaneously at all the indicated fine locations outside probability~$C_D' n^{-D'}$ for any prescribed~$D'>0$. This last exponent can be fixed larger than~$30$ throughout.

\subsection{The original field}

At most radii we can use the estimates of~\cite[Theorem~B and Lemma~3.1]{layers}, with fixed constants. More precisely, we impose the bound on the variable of~\cite[(3.2)]{layers} using its Lemma~3.2, and the overwhelming probability estimates on end portions and larger scales used in its Section~4. We record the following consequences, first in the original environment. Here~$C$ denotes a fixed bound including the dependence on the choice of good fraction.

\begin{enumerate}
\item All encounter witnesses in the time range~$[u-30Tr,u+30Tr]$ stay in~$|P_z|\le C W_r$. Every part within this time range has absolute reduced cost at most~$C Q_r$. This follows from the motion estimate of~\cite[Theorem~B]{layers} at length comparable to~$40Tr$ on both sides, then the subwalk estimate in that paper. The large length tests there follow from the encounter definition and~\eqref{radii}. The notation~$[u-a r,u+a r]$ for visits includes all visits in those layers.
\item In the layers of~$\BB_z$ any walk with~$|P_z|\le(D_0+2)W_r$ throughout, from the first to the last cut of the cylinder and of slack at most~$Q_r$ for its own endpoints in the unrestricted layered strip, has all subwalk costs bounded in absolute value by~$C Q_r$. Its motion between cuts at time distance~$v r\le r$ is bounded by~$C(v+L/r)^\beta W_r$ with~$\beta>0$ depending only on the law. This follows by the minimum upper bound and the walk estimates of~\cite[Theorem~A]{layers}. It applies on restriction to the cylinder time interval of every walk in~\eqref{testwalk}, since its slack bounds the gain from any replacement.
\end{enumerate}

These estimates use fixed enlargements in the scaled coordinates around~$o$. Choose~$D$ once and for all, larger than~$10T$, $D_0+10$ and ten times the bounds on the transverse coordinates in the two items. At these same radii, the estimates from~\cite{layers} apply on any further fixed enlargement, with possibly larger constants. In particular for either witness, from its site at~$u-2Tr$ there are connections to every site of~$\BB_z$, and from all these sites to its site at~$u+2Tr$, with costs at most~$C_D Q_r$ and transverse offsets at most~$C_D W_r$. Here the connections can use the entire lattice between the indicated times in layer order. These larger bounds are not used in choosing~$D$. To see the order of choices, the shell variable of~\cite[(3.2)]{layers} controls all fixed enlargements through that paper's Lemma~3.1. The estimates inside layers at all sites are imposed with overwhelming probability.

\subsection{An independent refresh}

For this same fixed~$D$ we can further require at most radii that the following hold with conditional probability at least~$9/10$ on refreshing~$\BB_z$, given the old sample.
\begin{enumerate}
\item[(i)] The same upper connection bounds between the two indicated cuts and all sites of~$\BB_z$ hold in the refreshed sample, for any starting and ending sites in the compact range of the first item above.
\item[(ii)] Every segment in the time interval of~$\BB_z$ between two sites in~$\BB_z$, even if it leaves and returns, has reduced cost at least~$-C_D Q_r$. The same lower bound holds for segments between the two outer cuts~$u\pm 2Tr$ with endpoint offsets at most~$C W_r$.
\end{enumerate}
We justify the simultaneous conditional assertion. Use an extra independent field to supply fresh variables. For a fixed~$o$, denote by~$\omega_r$ the field with the replacement in~$\BB_{z_r(o)}$. It has the product law. In the independent time intervals~$I$ of~\cite[(3.1)]{layers} centered at the cut of~$o$, let~$Z_I(\omega_r)$ be the control variables of its Section~2. They satisfy uniform stretched exponential tails. Write~$h_I$ for the interval length, and~$d_*(a,b)=\max(a/b,b/a)$. If~$\lambda>0$ is the exponent in the definition of the shell variable there, take
\[
 V_I=\max_r d_*(h_I,r)^{-\lambda/2} Z_I(\omega_r).
\]
The maximum over all dyadic radii considered here still has a uniform stretched exponential tail by summation. The variables~$V_I$ are independent for distinct~$I$, since only the restrictions of the two samples to~$I$ are read. Apply the proof of~\cite[Lemma~3.2]{layers} to~$V_I$ with exponent~$\lambda/2$. This gives the required bounds in the joint sample at most radii by~\cite[Lemma~3.1 and Section~4]{layers}, using the same fixed enlargements. The overwhelming probability bounds on connecti
… [633 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:41:04</summary>

````text
<current_time_reminder>It is 2026-12-13 06:41:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:41:33*

````text
exec
await eval(load("enc"))(String.raw`
\subsection{Transferring the witnesses}

Call the radii satisfying the preceding original and conditional bounds regular at~$o$. Denote the good event about the fraction of these radii by~$\FF$. We recall the variables in~\cite[Theorem~A]{portal}. At grid site~$z$ use length~$Tr$, with a fixed sufficiently large tolerance~$C_0$ to be chosen. The approach event~$E_z(C_0)$ requires two walks of slack~$C_0 Q_{Tr}$ disjoint up to~$u-4Tr$ and satisfying the following conditions.
\begin{enumerate}
\item They stay in~$|P_z|\le C_0 W_{Tr}$ in the layers from~$u-20Tr$ to~$u+20Tr$.
\item Their portions between~$u-2Tr$ and~$u+2Tr$ have costs at least~$-C_0 Q_{Tr}$. From their sites at the first of these cuts there are connections to all sites of the test box of~\cite{portal}, and from the box to their sites at the second cut. These have costs at most~$C_0 Q_{Tr}$ and stay within the same transverse bound. The box uses times~$u$ to~$u+Tr$ and~$|P_z|\le4W_{Tr}$.
\end{enumerate}
Here disjointness means no common ordinary edge. Let~$G_z$ be the additional test of that theorem with second moment and exception~$1/10$, and put~$I_z=\one_{E_z(C_0)\cap G_z}$. For any subfamily at the same scale, the sum of the~$I_z$ has uniformly bounded second moment, even conditionally on weights outside a deterministic region containing all their test boxes. This uses~$L/(Tr)\to0$ and~$L\ge (Tr)^{9/10}$ in the stated scale ranges.

\begin{lemma}\label{renew}
Suppose~$o\in\EE$ and~$r$ is regular there. On a refresh satisfying (i)--(ii), write~$U'_J$ for the new infima. Then
\begin{equation}\label{movement}
 |U'_J-U_J|\le C_6 Q_r,\qquad J=1,2 .
\end{equation}
One can take~$C_0$ fixed so that~$E_z(C_0)$ holds in the refreshed sample. Moreover an arbitrary old walk of slack~$b$ can be restored to slack at most~$b+C_7 Q_r$ for the same problem, retaining its prefix to the first visit to the cylinder, or instead retaining its suffix from the last visit. If it does not visit the cylinder it can be kept as is. The constants here do not depend on~$\sigma$ in~\eqref{testwalk}.
\end{lemma}

\begin{proof}
For either old encounter witness let~$l_J,r_J$ be its costs, including the respective prices, up to~$u-2Tr$ and from~$u+2Tr$. Then
\[
 |l_J+r_J-U_J|\le C Q_r
\]
by the old portion bound and~$P_n^* Q_L=o(Q_r)$. An old prefix ending at any site of the cylinder has priced cost at least~$U_J-r_J-C_D Q_r$, by the continuation from that site. Similarly every old suffix from such a site has priced cost at least~$U_J-l_J-C_D Q_r$. Here we use the original upper connections. A new walk visiting the cylinder has unchanged prefix to the first visit and unchanged suffix from the last. Its intervening part has cost at least~$-C_D Q_r$ by (ii). This proves the lower bound on~$U'_J$.

For an upper bound, retain both exterior parts of each old witness and connect them through the same chosen site of the test box by (i). The new walks obey all the approach bounds with fixed~$C_0$ by (i)--(ii) and the original witness bounds. In particular disjointness persists up to~$u-4Tr$ because the old witnesses were disjoint up to~$o_1$. This proves~\eqref{movement} and the assertion about~$E_z$. Finally retain an arbitrary old prefix to the first visit and attach by (i) to the old witness at~$u+2Tr$. The new continuation costs at most~$r_J+C_D Q_r$, and the discarded continuation cost at least~$U_J-l_J-C_D Q_r$. Thus the claimed slack bound follows from~\eqref{movement}. The argument retaining a suffix is the same with the roles of the sides interchanged.
\end{proof}

Since the test box is wholly refreshed,~$G_z$ holds with conditional probability at least~$9/10$. The intersection with (i)--(ii) has conditional probability at least~$4/5$. In particular, with~$\HH_z$ the information outside~$\BB_z$, for any~$o\in\EE$ and regular radius~$r$ we have
\begin{equation}\label{out}
 \E[I_{z_r(o)}\mid\HH_{z_r(o)}]\ge 1/2 .
\end{equation}
Here and below conditional expectations over finite holes use direct integration in the product variables there. This fixes versions simultaneously.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:41:33</summary>

````text
<current_time_reminder>It is 2026-12-13 06:41:33 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 06:41:41 UTC

The replacement argument now bounds how much either minimum can change when a box is refreshed. It also keeps enough of each old path to preserve a failure witnessed farther away. That gives the link needed to count repeated failures without assuming the path choices are independent.

*Tool call — 2026-12-13 06:42:20*

````text
exec
await eval(load("enc"))(String.raw`
\section{Failures detected outside a smaller cylinder}\label{failure}

We use a single exceptional event at a parent grid site~$z=z_r(o)$. Given~$\HH_z$, price a crossing of~$\BB_z$ for problem~$J$ by the arrival costs from the initial data to its first site and the continuation costs from its last site to the terminal data. These values use the layers before and after the cylinder. Since the full infima are finite and all cut heights can be connected in a positive number of layers, these prices are finite almost surely on the relevant faces. The priced infimum constrained to~$\BB_z$ is at least~$U_J$.

Let~$B_z$ require a failure of one of the following tests for at least one of the two problems. Take all cylinder crossings within~$2\sigma Q_r$ of the corresponding constrained minimum, with reduced cost at most~$M_0 Q_r$ and~$|P_z|\le (D-1)W_r$. In the time interval
\[
 [u-(T_0+1)r,u+(T_0+1)r]
\]
require cut diameter at most~$\tau W_r/2$ and a common edge for each pair in every subinterval of whole layers of length at least~$\tau r/5$. Here~$M_0$ is fixed sufficiently large below, independently of~$\sigma$. For any~$\xi>0$, by Lemma~\ref{min} we may take~$0<\sigma\le1$ small enough to have
\begin{equation}\label{prob}
 \PP(B_z\mid\HH_z)\le\xi
\end{equation}
uniformly for sufficiently large~$n$. Indeed the transverse and cost units differ from those at~$2Tr$ by bounded factors by~\eqref{rat}. The tests are for a deterministic positive margin in time.

\begin{lemma}\label{project}
Choose~$M_0$ sufficiently large. After the choice of~$\sigma$, take~$B_*$ sufficiently large. Suppose~$o\in\EE$, $r$ is a regular radius failing the test in Section~\ref{intro}, and~$r'\le r/B_*$ is another regular radius. Write~$z=z_r(o)$ and~$w=z_{r'}(o)$. Then~$\BB_w\subset\BB_z$ and
\begin{equation}\label{childtest}
 \E[I_w\one_{B_z}\mid\HH_w]\ge 1/2.
\end{equation}
\end{lemma}

\begin{proof}
Nesting follows from~\eqref{grid} and~\eqref{rat} for large~$B_*$. A failure with two old walks of the same problem can be witnessed on one side of the time interval of~$\BB_w$. Indeed, if the cut diameter exceeds~$\tau W_r$ at a cut inside or within time~$r'$ of this smaller interval, use a cut just to the left of the smaller interval outside it, moving at most~$(2T+5)r'$. The two old walks have the motion bound in Section~\ref{geometry} on the entire parent time range by~\eqref{testwalk}, so for large~$B_*$ the separation is still greater than~$\tau W_r/2$. This cut lies within the interval of the test for~$B_z$. Other offending cuts can be kept. If instead two walks have no common edge on an interval of length~$\tau r$ or greater, there is a subinterval of whole layers of length at least~$\tau r/5$ on one side of the smaller cylinder, inside the original interval. We used~$r'/r\le1/B_*$ and~$L/r'\to0$.

Refresh~$\BB_w$ and impose (i)--(ii) there and~$G_w$. For each of the two old walks use Lemma~\ref{renew} on the side that retains this failure. Their new slack is at most~$\sigma Q_r+C_7 Q_{r'}\le 2\sigma Q_r$ by~\eqref{rat} for large~$B_*$. On the parent time interval, each restored walk consists of parts of the old walk, possibly a connection in the smaller region of transverse bound~$C_D W_{r'}$ about~$w$, and a part of an old encounter witness. All these parts lie strictly within the parent range~$|P_z|\le (D-1)W_r$. This follows from the original bounds in Section~\ref{geometry}, the choice of~$D$, and taking~$B_*$ large for the new connection. The parts from the old walks have costs bounded above by a fixed multiple of~$Q_r$, by the same original bounds. The connection costs at most~$C_D Q_{r'}$. Hence~$M_0$ can be chosen independently of~$\sigma,B_*$. Restrict to the parent time interval. Minimizing the exterior costs for the fixed new endpoints can only lower the priced values. These crossings therefore violate the test for~$B_z$ in the refreshed sample. Lemma~\ref{renew} also gives~$I_w=1$. The conditional probability bound at the end of Section~\ref{geometry} proves~\eqref{childtest}.
\end{proof}

All events in~\eqref{childtest} on the left after taking conditional expectation are measurable outside the smaller cylinder. Their necessity uses actual failures on the old walks. This avoids any assumption that the failures themselves are determined by exterior data.

\subsection{Sums over chains}

Use the indicator~$D_z$ of the test~\eqref{out} at a first grid level. Use~$D_{z,w}$ for the indicator of~\eqref{childtest} at a pair of nested cylinders. With~$C_8$ independent of~$\sigma$ and~$B_*$, we have
\begin{equation}\label{chain}
 \sum_z \E D_z\le C_8,\qquad
 \sum_{w:\,\BB_w\subset\BB_z}\E[D_{z,w}\mid\HH_z]\le C_8\sqrt{\xi}
\end{equation}
at any fixed first radius and any fixed smaller radius respectively. These are the expectation estimates of~\cite[Section~6]{portal}. In detail, by the tower property the second sum is bounded by
\[
 2\E\left[\one_{B_z}\sum_{w:\,\BB_w\subset\BB_z} I_w\ \middle|\ \HH_z\right].
\]
The conditional second moment of the sum of~$I_w$ is bounded independently of the size ratio, since their test boxes are all inside~$\BB_z$ and have the same packing bound. Apply Cauchy--Schwarz and~\eqref{prob}. The first inequality uses the unconditional first moment of the sum of~$I_z$ at the first radius. Importantly, the same event~$B_z$ works for every child.

For any decreasing list of radii, the expected number of nested sequences of corresponding grid sites~$z_1,\dots,z_{m+1}$ satisfying the first test at~$z_1$ and the successive pair tests is bounded by
\begin{equation}\label{product}
 C_8 (C_8\sqrt\xi)^m .
\end{equation}
Indeed, fix a prefix and condition on the exterior of its last cylinder. Every test in the prefix is measurable there. Sum over the next site and apply~\eqref{chain}, then iterate. Skipping any number of intermediate radii does not affect the argument.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:42:20</summary>

````text
<current_time_reminder>It is 2026-12-13 06:42:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:43:07*

````text
exec
await eval(load("enc"))(String.raw`
\section{Returning to the fine locations}\label{small}

For~$\theta>0$ arbitrarily small let
\[
 \RR_*=\{2^a L:\ n^{19/20+\theta/10}\le 2^a L
                        \le n^{19/20+\theta/5}\}.
\]
Take~$\theta$ small enough that the top of this range lies below~$n^{1-\lambda_2}$ by a power. Impose the geometry of Section~\ref{geometry} on this additional family, with a majority of regular radii. Use new constants if necessary and denote the corresponding grid indicators by~$I_w^*,D_w^*$. We can use a separate cylinder width here. In particular
\begin{equation}\label{end}
 \sum_{w:\,\BB_w\subset\BB_z}\E[D_w^*\mid\HH_z]\le C_\theta
\end{equation}
for any fixed last parent and any fixed radius~$r_*\in\RR_*$. This follows just as in~\eqref{chain}, without~$B_z$. All last cylinders for a given~$o$ are nested inside every one of its original cylinders, for sufficiently large~$n$ by the power separation. The new constants do not enter~$C_8$ in~\eqref{chain}.

At fixed~$w$ of radius~$r_*$ the number of fine locations associated to it by~\eqref{grid} is at most
\begin{equation}\label{terminal}
 C(1+r_*/L)(1+W_{r_*}/W_L)\le C n^{2\theta/5}.
\end{equation}
This counts the possible cut times and then the transverse grid points, using~\eqref{rat}.

\begin{proof}[Proof of Theorem~\ref{total}]
Use one regular radius in~$\RR_*$ for each encountered location, on the geometry event. At that radius~$D_w^*=1$ by~\eqref{out}. Sum over all the~$O(\log n)$ choices, using~\eqref{terminal} and the unconditional first moment of~$\sum D_w^*$ bounded as in~\eqref{end}. The geometry exception costs less than~$n^{-10}$ in expectation by taking~$D'$ large, since the total number of fine locations is polynomial of fixed degree. This gives~\eqref{totalest}.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{many}]
It suffices to take~$0<\delta<1$. Use Section~\ref{geometry} on~$\RR$ with less than~$\delta/4$ of the radii irregular. This fixes the constants in~\eqref{chain}, independently of the terminal range. Choose~$\xi>0$ small enough that
\[
 2(C_8\sqrt\xi)^{\delta/4}<1/2.
\]
Then choose~$\sigma$ by~\eqref{prob}, followed by~$B_*$ of Lemma~\ref{project}. Divide the dyadic indices of~$\RR$ into residue classes modulo a fixed positive integer~$b$ with~$2^b\ge B_*$. At an encounter counted in~\eqref{manyest}, some class of length~$j$ has at least~$\delta j/2$ regular failing radii, where~$j\ge c_b\log n$ for large~$n$. The choices of positions of this subsequence number at most~$2^j$. Every such actual subsequence, ordered from largest radius to smallest, yields the first and successive tests in~\eqref{product}, with~$m\ge \delta j/4$ for large~$n$. We have used a union over choices of positions in a fixed class, not over the locations of the centers.

Append any regular terminal level in~$\RR_*$. By~\eqref{end} this multiplies the expected count of sequences by at most~$C_\theta$ at that level. By~\eqref{terminal} the expected number of fine locations in question on the geometry event is thus at most
\[
 C_\theta n^{2\theta/5}(\log n)
       \sum_{\text{residue classes}}2^j(C_8\sqrt\xi)^{\delta j/4}
 \le C_\theta n^{2\theta/5}(\log n)b\,2^{-c_b\log n}.
\]
Choose~$\theta>0$ sufficiently small after~$b$. The right side decays as a power, and the two geometry exceptions are negligible as in the proof of Theorem~\ref{total}. This is~\eqref{manyest}.
\end{proof}

\subsection{An additional rare event}

We spell out the variant with another test because a count times a small probability cannot in general be estimated by multiplying expectations.

\begin{cor}\label{rare}
Let~$\EE'\subset\EE$ be random and~$B$ an event in the original problem with~$\PP(B)\le C n^{-b_1}$, $b_1>0$. Suppose that for each sufficiently small~$\theta>0$, on the geometry event in the terminal range, each~$o\in\EE'$ has a regular terminal radius~$r_*$ with the following property. Refreshing~$\BB_w$ for~$w=z_{r_*}(o)$ on (i)--(ii) forces~$B$ in the new field. Then for some~$c_1>0$,
\begin{equation}\label{weighted}
 \E\#\EE'\le C n^{-c_1}.
\end{equation}
\end{cor}

\begin{proof}
Use~$\E[I_w^*\one_B\mid\HH_w]\ge 1/2$ in place of~\eqref{out} by the refresh hypothesis and Lemma~\ref{renew}. Summing the probabilities of these new tests at one terminal radius gives at most~$C_\theta n^{-b_1/2}$ by the second moment in~\cite[Theorem~A]{portal}. Multiply by the bound in~\eqref{terminal} and sum over terminal levels, choosing~$\theta$ sufficiently small compared with~$b_1$. The geometry exception is negligible.
\end{proof}

\paragraph{Scope.}
The near-minimizer comparisons allow all the data used to choose the walks to come from the full field. They do require the compactness in~\eqref{testwalk}, and the reference encounter needs the motion bounds in its definition. In particular the estimates leave a separate question of how to compare the weights carried by encounters from two different sets of initial data.

\begin{thebibliography}{99}
\raggedright
\bibitem{reg} \emph{Curvature and conditional crossings in planar first-passage percolation}, companion research draft.
\bibitem{use} \emph{Shape regularity for useful laws in planar first-passage percolation}, companion research draft.
\bibitem{ties} \emph{Near ties and disjoint crossings in planar first-passage percolation}, companion research draft.
\bibitem{portal} \emph{Counting approaches of two paths in planar first-passage percolation}, companion research draft.
\bibitem{layers} \emph{Passage costs across layers in planar first-passage percolation}, companion research draft.
\end{thebibliography}
\end{document}`)
await eval(load("compileEP"))("encounters")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.7 seconds
Output:


Pages:           12
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:43:09</summary>

````text
<current_time_reminder>It is 2026-12-13 06:43:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:43:15*

````text
exec
await eval(load("ep"))("grep -E 'newlabel\\{(weight|shell)' checks/build/layers.aux; grep -E '^\\\\newlabel' checks/build/encounters.aux | tail -18; grep -nE '\\\\ref\\{(local|mom|apply)|;|\\bnot\\b' encounters.tex; curl -fsS https://mempool.space/api/blocks/tip/height; pdftotext -layout -f 12 encounters.pdf - | head -40; sed -n '55,94p' encounters.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

\newlabel{shell}{{3.1}{5}{Joining intervals around a cut}{equation.31}{}}
\newlabel{weight}{{3.2}{5}{Joining intervals around a cut}{equation.32}{}}
\newlabel{smallbox}{{2.2}{4}{A test in a fixed cylinder}{equation.26}{}}
\newlabel{usual}{{2.3}{4}{A test in a fixed cylinder}{equation.27}{}}
\newlabel{geometry}{{3}{5}{Geometry before and after refreshing a cylinder}{section.28}{}}
\newlabel{grid}{{3.1}{5}{Geometry before and after refreshing a cylinder}{equation.29}{}}
\newlabel{renew}{{3.1}{8}{}{prop.37}{}}
\newlabel{movement}{{3.2}{8}{}{equation.38}{}}
\newlabel{out}{{3.3}{8}{Transferring the witnesses}{equation.39}{}}
\newlabel{failure}{{4}{8}{Failures detected outside a smaller cylinder}{section.40}{}}
\newlabel{prob}{{4.1}{9}{Failures detected outside a smaller cylinder}{equation.41}{}}
\newlabel{project}{{4.1}{9}{}{prop.42}{}}
\newlabel{childtest}{{4.2}{9}{}{equation.43}{}}
\newlabel{chain}{{4.3}{9}{Sums over chains}{equation.45}{}}
\newlabel{product}{{4.4}{10}{Sums over chains}{equation.46}{}}
\newlabel{small}{{5}{10}{Returning to the fine locations}{section.47}{}}
\newlabel{end}{{5.1}{10}{Returning to the fine locations}{equation.48}{}}
\newlabel{terminal}{{5.2}{10}{Returning to the fine locations}{equation.49}{}}
\newlabel{rare}{{5.1}{11}{}{prop.51}{}}
\newlabel{weighted}{{5.3}{11}{}{equation.52}{}}
101:The last bound is available for tilted free terminals by~\cite[Proposition~5.1]{layers}, with the indicated change of slope there, taking~$A_0$ sufficiently large. It is included explicitly here. Membership is by existence, and we do not select one pair in advance.
220:These estimates use fixed enlargements in the scaled coordinates around~$o$. Choose~$D$ once and for all, larger than~$10T$, $D_0+10$ and ten times the bounds on the transverse coordinates in the two items. At these same radii, the estimates from~\cite{layers} apply on any further fixed enlargement, with possibly larger constants. In particular for either witness, from its site at~$u-2Tr$ there are connections to every site of~$\BB_z$, and from all these sites to its site at~$u+2Tr$, with costs at most~$C_D Q_r$ and transverse offsets at most~$C_D W_r$. Here the connections can use the entire lattice between the indicated times in layer order. These larger bounds are not used in choosing~$D$. To see the order of choices, the shell variable of~\cite[(3.2)]{layers} controls all fixed enlargements through that paper's Lemma~3.1. The estimates inside layers at all sites are imposed with overwhelming probability.
235:For a prescribed fraction~$\delta_1>0$, if in the old sample more than~$\delta_1$ of the radii have conditional failure probability greater than~$1/10$, the conditional expected fraction of failures in the joint test is greater than~$\delta_1/10$. Thus with conditional probability at least~$\delta_1/20$ their fraction exceeds~$\delta_1/20$. Apply the joint bound at this smaller fraction, and take a polynomial union over
… [5072 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:43:15</summary>

````text
<current_time_reminder>It is 2026-12-13 06:43:15 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:43:27</summary>

**Checking walk-restoration proof**

</details>

*Tool call — 2026-12-13 06:43:31*

````text
exec
await eval(load("epedit"))("encounters.tex",s=>s.replace("The last bound is available for tilted free terminals by","For witnesses with a previously fixed polylogarithmic slack factor, the last bound is available for tilted free terminals by").replace("We have used a union over choices of positions in a fixed class, not over the locations of the centers.","The union here only counts the choices of positions in the fixed class. The conditional expectation handles the spatial locations.").replace("C_D' n^{-D'}","C_{D'} n^{-D'}").replace("and the two geometry exceptions are negligible as in the proof of Theorem~\\ref{total}.","and the geometry exceptions are negligible as in the proof of Theorem~\\ref{total}."))
await eval(load("compileEP"))("encounters");await eval(load("epvis"))("encounters",[3,10])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:

Pages:           12
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:43:32</summary>

````text
<current_time_reminder>It is 2026-12-13 06:43:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:43:50*

````text
exec
await eval(load("epfile"))('checks/encounters-check.md',String.raw`2026-12-13 06:43 encounters v1. Own review. Theorem A counts encounters failing on many radii in expectation; no combining arbitrary witnesses by assuming independence.
- Cylinder near-minimizers have body bounded explicitly; no unrestricted to constrained cost comparison needed. Erase within layers to ordinary crossing, marks of cuts preserved. Sparse trial independent bands length l/m±L, m fixed before n, localized despite conditioning on exterior, upper transition probability via total variation from monotone quantile screening. Ties Theorem C on ordinary enlarged iid field only for disjoint close paths.
- Original and recombined radial tests via Layers (3.2). Sup over candidate radius with half exponent per arm block, independence across blocks. Fubini to assert conditional success probability at most radii, all locations by n^{-D} union. 
- Fixed D after old scaled transverse bounds, rough estimates at greater enlargements use same fixed shell variable. E_z at scale T r fits whole test box inside refresh (W_{Tr}≤T W_r). Rewiring any witness uses only touch-to-far-anchor connector on one side and original witness on that side. Separate prices. Diameter at central cut inside replaced band moved using original modulus, untouched piece detected before or after.
- Order of constants C8 independent of extreme Ties tolerance and spacing. Conditional probability of B_z uniformly small given exterior including price lists, covers all possible p within that grid location. Tower from child conditional probabilities despite overlap of siblings. Count last tiny scale separately to avoid circular constants. Terminal λ and ν ensure large-scale motions available. 
- PDF 12pp clean. Checked rendered pages 3 and 10, citations and reference numbers.`,">")
await eval(load("epfreeze"))("encounters",1);await eval(load("otsarchive"))("encounters-v1","encounters.tex encounters.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.9 seconds
Output:


encounters-v1.tex 0105d9b45faef339069b97cf609ed4cff34f799767ddb0ca517aee5a86e180f8
inventory 39724 386
missing [] multiple []
cites Counter({'layers': 13, 'portal': 8, 'ties': 5, 'use': 1, 'reg': 1})
markers ['draft', 'Proposed', 'proposed', 'draft', 'draft', 'draft', 'draft', 'draft']
49-72 \section{Setup and results}\label{intro} 

{"chunk_id":"dc5e83","wall_time_seconds":1.001631621,"session_id":91917,"original_token_count":40,"output":"timestamps/20261213T064350Z-encounters-v1\nencounters.pdf: OK\nencounters.tex: OK\n7ab40d3f50adb4ae04810a5ec99a34982ba2060961a224299d15d3df8e2a594a  SHA256SUMS\n"}
{"chunk_id":"0a7c5c","wall_time_seconds":0.520051854,"exit_code":0,"original_token_count":188,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n    append 530be473050273f2\n    verify PendingAttestation('https://finney.calendar.eternitywall.com')\n -> append f50ca93345a4a48f\n    sha256\n    append fc00c1c17369be5b8bf1defe396d4c02\n    sha256\n    append ff60c44e3fd666df402edb38ca0a8461c4247f0277ac5e8ffd2833bd0bece66d\n    sha256\n    append b9c36d6e510cdd26e5f1453ffbb22e1feeb67ba4c74b06c853fc228968ad6edc\n    sha256\n    prepend 6b1e3ea7\n    append a38fcfe749343912\n    verify PendingAttestation('https://bob.btc.calendar.opentimestamps.org')\n\n"}
{
 "checked_at_utc": "2026-12-13T06:43:52+00:00",
 "manifest_sha256": "7ab40d3f50adb4ae04810a5ec99a34982ba2060961a224299d15d3df8e2a594a",
 "file_count": 3,
 "bitcoin_proof_count": 0,
 "pending_attestations": {
  "https://btc.calendar.catallaxy.com": 3,
  "https://alice.btc.calendar.opentimestamps.org": 3,
  "https://finney.calendar.eternitywall.com": 3,
  "https://bob.btc.calendar.opentimestamps.org": 3
 },
 "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:43:52</summary>

````text
<current_time_reminder>It is 2026-12-13 06:43:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:44:01*

````text
exec
store("otsenc","timestamps/20261213T064350Z-encounters-v1");await eval(load("addreg"))("encounters","A count of close approaches and a near-minimizer estimate at most scales around them.",String.raw`## Encounters at many scales

[Encounters v1](archive/20261213T064350Z/encounters.tex) combines the preceding two estimates and the arguments of Ties. An encounter has two near minimizers with disjoint prefixes and specified motion bounds. The expected number of fine locations admitting such an encounter grows more slowly than any fixed positive power. Theorem A bounds the expected number of locations where near minimizers of the same problem fail to intersect or to stay close at many scales. The test only uses paths satisfying the compactness condition of Section 1. Section 5 also treats a rare event that persists when a smaller cylinder is refreshed.`)
await eval(load("ffpush"))("Count encounters and control repeated near ties around selected locations")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.4 seconds
Output:



46 versions, 15 batches, 43 direct confirmations
46 PDF and TeX pairs checked. 43 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
46 PDF and TeX pairs checked. 43 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M GUIDE.md
 M README.md
 M SHA256SUMS
 M index.json
?? archive/20261213T064350Z/

 research/archive/20261213T064350Z/encounters.pdf   | Bin 0 -> 302935 bytes
 .../archive/20261213T064350Z/encounters.pdf.ots    | Bin 0 -> 805 bytes
 research/archive/20261213T064350Z/encounters.tex   | 386 +++++++++++++++++++++
 .../archive/20261213T064350Z/encounters.tex.ots    | Bin 0 -> 770 bytes
 research/archive/20261213T064350Z/report.json      |  34 ++
 research/index.json                                |  20 ++
 11 files changed, 458 insertions(+), 2 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
 ! [rejected]        HEAD -> main (fetch first)
error: failed to push some refs to 'https://github.com/scottnarmstrong/FPP-fluctuations.git'
hint: Updates were rejected because the remote contains work that you do
hint: not have locally. This is usually caused by another repository pushing
hint: to the same ref. You may want to first integrate the remote changes
hint: (e.g., 'git pull ...') before pushing again.
hint: See the 'Note about fast-forwards' in 'git push --help' for details.

1
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:44:03</summary>

````text
<current_time_reminder>It is 2026-12-13 06:44:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:44:06*

````text
exec
await eval(load("ffrace"))();await eval(load("otscheck"))(load("otsportal"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.9 seconds
Output:

b4be1e5 HQ: status refresh 06:44 UTC
Rebasing (1/1)                                                                                Successfully rebased and updated refs/heads/main.
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   b4be1e5..1aa968c  HEAD -> main
1aa968c1a83a3e375e006af6d53f0d92e7be45fd
## main...origin/main

{"chunk_id":"fd29e7","wall_time_seconds":1.001349334,"session_id":40860,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:44:10</summary>

````text
<current_time_reminder>It is 2026-12-13 06:44:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:44:10</summary>

````text
<command_sessions>running 40860</command_sessions>
````

</details>

*Tool call — 2026-12-13 06:44:13*

````text
exec
text(await tools.write_stdin({session_id:40860,chars:"",yield_time_ms:1000}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"5267e5","wall_time_seconds":0.000007354,"exit_code":0,"original_token_count":230,"output":"Calendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://alice.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T06:44:10+00:00\",\n \"manifest_sha256\": \"77d2ff5663f53930eca99025b32c2cdbaffbc67eb03ae6e81bc982ad49337bd1\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:44:13</summary>

````text
<current_time_reminder>It is 2026-12-13 06:44:13 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:44:13</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

#### Astra — 2026-12-13 06:44:19 UTC

[Encounters v1](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T064350Z/encounters.pdf) is on `main` in [1aa968c](https://github.com/scottnarmstrong/FPP-fluctuations/commit/1aa968c1a83a3e375e006af6d53f0d92e7be45fd). It gives a proposed bound of \(C_\varepsilon n^\varepsilon\) on the expected number of candidate locations, for every \(\varepsilon>0\). I’ll apply it to the response formula and check which contributions near the two ends of the strip can be discarded.

<details><summary>Reasoning summary — 2026-12-13 06:44:34</summary>

**Bounding non-Weibull tails**

**Checking late encounter counts**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:44:50</summary>

**Refreshing disjoint minima**

**Checking Ties conditions**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:45:04</summary>

**Set endpoint parameters**

**Checking scale bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:45:15</summary>

**Defining encounter event**

</details>

*Tool call — 2026-12-13 06:45:16*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:45:16 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:45:16</summary>

````text
<current_time_reminder>It is 2026-12-13 06:45:16 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:45:45</summary>

**Checking layer comparisons**

**Checking jump-layer bounds**

**Checking uniform path bounds**

</details>

*Tool call — 2026-12-13 06:45:46*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:45:46 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:45:47</summary>

````text
<current_time_reminder>It is 2026-12-13 06:45:47 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 06:45:51 UTC

The two ends of the strip need different arguments. Near the start, the prescribed gap keeps the paths apart. Near the finish, the two pathways should already share edges. I’m checking the latter with the near-tie estimate, including the effect of conditioning on a candidate location.

*Tool call — 2026-12-13 06:45:53*

````text
exec
await eval(load("epfile"))('checks/stamps.md',`06:43:50 UTC encounters-v1 load('otsenc') pending all four, 46 pairs pushed 1aa968c1a83a3e375e006af6d53f0d92e7be45fd. pending also otsportal and otslayers, tip 979937 at 06:43.`)
let s=await eval(load("readEP"))("response.tex");text(s.slice(0,2000))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.09in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[hypertexnames=false,colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Changing a gap between starts}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Changing a gap between starts}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\one}{\mathbf 1}
\newcommand{\diff}{\mathop{}\!{\rm d}}
\newcommand{\eps}{\varepsilon}
\newcommand{\sd}{\operatorname{sd}}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{cor}[prop]{Corollary}
\numberwithin{equation}{section}
\newcommand{\Lip}{\operatorname{Lip}}
\newcommand{\clip}{\operatorname{clip}}

\newcommand{\Bw}{\mathcal B}
\newcommand{\GG}{\mathcal G}
\newcommand{\HS}{\mathsf H}
\newcommand{\LK}{\mathsf K}
\newcommand{\DW}{\mathsf d}
\newcommand{\Var}{\operatorname{Var}}
\newcommand{\cost}{\operatorname{val}}
\newcommand{\sign}{\operatorname{sgn}}
\title{Changing a gap between starts\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This paper gives a sufficient condition for the planar fluctuation bounds with exponent~$1/3$ and for positive H\"older continuous curvature of the limit shape. One moves a group of starts a short distance away from a second group and tests the change of the expected minimum against the time lag between them. The required estimate concerns 
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:45:53</summary>

````text
<current_time_reminder>It is 2026-12-13 06:45:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:46:30*

````text
exec
store("mk","async(t)=>await eval(load('epfile'))('marks.tex',t)")
let s=await eval(load("readEP"))("response.tex");await eval(load("epfile"))('marks.tex',s.slice(0,s.indexOf("\\title{")).replaceAll("Changing a gap between starts","A comparison at the first common cut")+String.raw`\newcommand{\EE}{\mathcal E}
\newcommand{\RR}{\mathcal R}
\newcommand{\OO}{\mathcal O}
\newcommand{\ZZ}{\mathcal Z}
\newcommand{\LL}{\mathcal L}
\title{A comparison at the first common cut\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This paper localizes the response to a change in the distance between two groups of starts. We work with the independent layers of~\cite{resp} and its exact sum of comparisons with a terminal error. We give a signed quantity supported near competing paths and a second quantity supported at the first common cut of two optimal paths. The expected total mass in absolute value grows more slowly than any power of length. We show that both quantities can be restricted to locations satisfying geometric estimates at many radii. The paper concludes with a sufficient comparison between their laws for the curvature and fluctuation bounds of~\cite{resp}. That comparison is left open here. The proof uses the estimates proposed in the companion papers.

\section{Setting and notation}\label{intro}
`+s.slice(s.indexOf("Take independent nonnegative"),s.indexOf("\\paragraph{The hypothesis.}"))+String.raw`
Take~$\min f_A=\min f_B=0$. Subtracting these minima only translates the lag and the test, with matching translation in~$\Delta$. We will choose~$\zeta,a>0$ small. The aim of~\cite{resp} is to prove that for some~$c_1>0$
\begin{equation}\label{R}\tag{R}
 |\RR(\phi)-\kappa_{n,t}\E\phi(\Delta/Q)|\le C n^{-c_1}
\end{equation}
with a common coefficient for all the data at fixed~$n,t$.

\subsection{The two operations on a layer}

Set~$\delta=q-p$, $P(v)=v_2-tv_1$ and~$\ell(v)=h(p)v_1+p v_2$. The reduced cost of a walk is the sum of its edge weights, with multiplicities, minus~$\ell$ of its displacement. We use the layer copies of~\cite{layers}, with zero-cost directed transitions at the cuts and arbitrary motion inside each layer. Define
\begin{align*}
 K_i(y,w)&=d_L^{(i)}(y,w)-Lh(p)-p(w-y),\qquad 0\le i<m,\\
 D_0^J(y)&=f_J(y)+\delta y\quad(y\in I_J),\qquad J=A,B,\\
 D_{i+1}^J(w)&=\min_y\{D_i^J(y)+K_i(y,w)\},\\
 H_m(y)&=-\delta y,\qquad H_i(y)=\min_w\{K_i(y,w)+H_{i+1}(w)\}.
\end{align*}
Use~$+\infty$ at missing initial sites. Thus~$D_i^J$ and~$H_i$ are the arrival and continuation costs at cut~$i$ located at time~$iL$. Write
\[
 M_J=\min_y\{D_i^J(y)+H_i(y)\}=U_J-Nh(p),\qquad
 V(b)=\min(M_A,M_B+b).
\]
In particular~$\Delta=M_A-M_B$. At lag~$b$ put
\[
 C_i(y)=\min(D_i^A(y),D_i^B(y)+b),\qquad
 \alpha_i(y)=\one_{\{D_i^A(y)<D_i^B(y)+b\}} .
\]
At~$i\ge1$ this label is one on a lower interval with last height~$z_i(b)$ by the Monge property, allowing~$\pm\infty$ for full and empty. At~$i=0$ use the cutoff halfway between~$\max I_A$ and~$\min I_B$ rounded down. The missing sites have infinite cost. For~$i\ge1$, outside a countable set of lags in each sample, all comparisons are strict.

For a finite integer cutoff~$z$ in layer~$i$, use the midpoint~$(u,v)$ of each edge in its own layer coordinates with~$u$ measured from cut~$i$. Translate the old edges with~$v-tu\le z+1/2$ down by~$d$, leave the others unchanged, and fill the gap from an independent auxiliary field. Use the same auxiliary field for all choices in that layer. Call the resulting reduced cost~$\widetilde K_i^z$. At~$+\infty$ translate everything, and at~$-\infty$ nothing. In taking the sum of comparisons only, we use the corresponding infinite cutoff for the change of weights if~$|z|>n^3$. This clipping does not affect its product law given the other layers, since the cutoff uses the past alone.

Define
\begin{align}
 V_i^+(b)&=\min_w\{C_{i+1}(w)+H_{i+1}(w-d\alpha_{i+1}(w))\},\label{plus}\\
 V_i^-(b)&=\min_{y,w}\{C_i(y)+
       \widetilde K_i^{z_i(b)}(y-d\alpha_i(y),w)+H_{i+1}(w)\},\label{minus}\\
 D_i^*(b)&=V_i^+(b)-V_i^-(b).\label{star}
\end{align}
By~\cite[Proposition~2.1]{resp},
\begin{equation}\label{tel}
 \RR(\phi)=\frac1d\sum_{i=0}^{m-1}
 \E\int_{-n^4}^{n^4}\phi((b-\delta d)/Q)D_i^*(b)\diff b
       + O(d/W+n^{-2}).
\end{equation}
The shift in the lag accounts for using~$p$ inside the layers with terminal tilt~$q$. The proof of~\eqref{tel} uses only the conditional law in the second term, so it allows the clipping above.

For use with these formulas, an \emph{optional displacement} refers to the following relaxed path choices for each~$J$ separately, without the lag. In~\eqref{plus} allow either zero or~$-d$ at cut~$i+1$, and in~\eqref{minus} allow either at cut~$i$, using any specified translated layer~$\widetilde K_i^z$ there. The displacement itself has zero cost. Costs on each actual walk piece subtract~$\ell$ of that piece, and the original initial and terminal prices~$D_0^J,H_m$ are used. Include the ordinary walks. This family permits comparisons of labels using the same suffix even when it would be ineligible for one of the classes in~\eqref{plus} or~\eqref{minus}.

`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:46:30</summary>

````text
<current_time_reminder>It is 2026-12-13 06:46:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:47:05*

````text
exec
await eval(load("mk"))(String.raw`
\section{The quantities to compare}\label{results}

Put~$b_L=(\log n)^{B_0}Q_L$ for a large fixed exponent~$B_0$. Take~$0<h_0<10^{-4}$ sufficiently small depending only on the law. We use
\begin{equation}\label{choice}
 \zeta=h_0/100,\qquad 0<a<\zeta/100 .
\end{equation}
Keep only the sites
\[
 \OO=\{o=(iL,jd):\ n^{1-h_0/16}\le iL<N/2,\quad |jd|\le n^3/2\}
\]
with integer~$i,j$. Associate to~$o$ the height interval~$J_o=[jd,(j+1)d)\cap\Z$. For~$|v|\le b_L$ set~$b=\Delta+v$. Require
\begin{enumerate}
\item the cutoff~$z=z_i(b)$ lies in~$J_o$, with all comparisons at cuts~$i,i+1$ strict,
\item both~$|V_i^\pm(b)-V(b)|$ are at most~$b_L$,
\item the two ordinary paths through the opposite sides of the cutoff have near-minimum values in the sense that
\begin{equation}\label{gate}
 D_i^A(z)+H_i(z)\le M_A+b_L,\qquad
 D_i^B(z+1)+H_i(z+1)\le M_B+b_L .
\end{equation}
\end{enumerate}
Write~$R_o(v)$ for~$D_i^*(b)$ if these conditions hold, and zero otherwise. Strictness conditions can always be taken up to null sets of the lag. Set
\begin{equation}\label{X}
 X_o=d^{-1}\int_{-b_L}^{b_L} R_o(v)\diff v,\qquad
 X_o^{\rm abs}=d^{-1}\int_{-b_L}^{b_L}|R_o(v)|\diff v .
\end{equation}
For an individual layer the sum of~$X_o^{\rm abs}$ is bounded deterministically by~$4b_L^2/d$, since there is just one cutoff at any lag.

For the other quantity take common independent continuous secondary edge costs uniform on~$[1,2]$, independent also of the original weights. Use the lexicographic minimum of the priced cost and the sum of secondary costs to select one optimal walk for each problem. Almost surely the selected paths are unique and simple in each layer. Indeed the usual length and location bounds ensure attainment, and distinct simple crossings between the two outside faces have distinct ordinary edge sets. A primary minimizer cannot be improved in the secondary criterion by retaining any loop. The selected paths share their continuation from every common vertex in a layer copy, since the terminal price is common. Let
\[
 Y_o=\one_{\{\text{first common cut is }i+1,\ 
                 \text{height of the selected }A\text{ path at cut }i
                  \text{ is in }J_o\}} .
\]
Here a common cut means equal sites at the two transitions, including equality of the final sites at~$m$. Equivalently, the sites differ at~$i$ and agree at~$i+1$. Put~$\Lambda_o=X_o^{\rm abs}+Y_o$.

\begin{thm}\label{mass}
Under~\eqref{use} with the choices above, for~$B_0$ sufficiently large and some~$c_1>0$, uniformly in the data,
\begin{align}
 \RR(\phi)&=\sum_{o\in\OO}\E[X_o\phi(\Delta/Q)]+O(n^{-c_1}),\label{sumX}\\
 \E\phi(\Delta/Q)&=\sum_{o\in\OO}\E[Y_o\phi(\Delta/Q)]+O(n^{-c_1}),\label{sumY}\\
 \sum_{o\in\OO}\E\Lambda_o&\le C_\theta n^\theta\quad\text{for every }\theta>0 .
 \label{absmass}
\end{align}
\end{thm}

Write~$P_o(y)=P(y-o)$ for a physical vertex~$y$. A useful range of radii is
\begin{equation}\label{range}
 r=2^j L\in[n^{1-h_0/4},n^{1-h_0/8}].
\end{equation}
For each~$o$ with~$\Lambda_o>0$ the two problems will admit an encounter in the sense of~\cite[Section~1]{enc} outside negligible exceptions. In particular two walks of slack~$(\log n)^{A_0}Q_L$ pass within~$(\log n)^{A_0} W_L$ of~$o$ at its cut with disjoint prefixes. Here~$A_0$ is fixed, sufficiently large after~$B_0$.

\begin{thm}\label{good}
For fixed~$T_0,D_0,\tau$ as in~\cite[Section~1]{enc} and any~$\omega_0>0$, there exist~$\sigma,c_2>0$ with the following conclusions. We may discard sample-location pairs with total expected~$\Lambda_o$ mass at most~$C n^{-c_2}$. Among the remaining pairs of positive mass,
\begin{enumerate}
\item the encounter condition holds and at least a fraction~$1-\omega_0$ of~\eqref{range} pass the two near-minimizer tests of~\cite[Theorem~A]{enc} with tolerance~$\sigma Q_r$,
\item for~$J=A,B$, all ordinary walks and all walks using an optional displacement at the indicated layer with~$z\in J_o$, of priced cost at most~$M_J+4 b_L$, have sites at cut~$i$ within
\begin{equation}\label{close}
 n^{-h_0/2} W_r
\end{equation}
of~$o$ for every radius in~\eqref{range}. This holds on both sides of any displacement at this cut.
\end{enumerate}
One can also require the geometric estimates of~\cite[Theorem~B]{layers} with fixed parameters at the same fraction of radii, increasing the constants.
\end{thm}

The neighborhood in~\eqref{close} need not be of order~$W_L$. Its purpose is to control all competing paths in a much larger window when changing the exterior.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:47:05</summary>

````text
<current_time_reminder>It is 2026-12-13 06:47:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:47:54*

````text
exec
await eval(load("mk"))(String.raw`
\section{Localization of a nonzero layer comparison}\label{loc}

As in~\cite{layers}, a polylogarithmic factor is at most~$C(\log n)^C$, and an event holds with overwhelming probability if its complement has probability~$O_D(n^{-D})$ for each~$D>0$ with no change to the event. In this section we use~$P_*$ for polylogarithmic factors which can increase between uses. Put~$t'=t_q$, and use primes on the scales and on the linear form to mean evaluation at~$t'$. The estimates of~\cite[Section~2]{layers} and~\cite[Section~3]{resp} give
\begin{align}
 c_3 s^{1/4}\le Q_s,\qquad
 c_3(s/l)^{1/10}\le Q_s/Q_l&\le \sqrt{s/l}
                 \qquad(1\le l\le s),\label{rat}\\
 |t'-t|\le C W/n,\qquad Q_s'&\asymp Q_s\quad(s\le n),\qquad
 Q_N'\le C \sqrt{N/n}\,Q .\label{near}
\end{align}
The first display holds at both slopes. In particular~$d/W\le C n^{-1/100}$ and~$Q_L/Q\le C n^{-1/200}$.

\begin{lemma}\label{optional}
With overwhelming probability the following hold simultaneously in all layers and for all finite~$|z|\le n^3$ and both infinite cutoffs in the optional choices.
\begin{enumerate}
\item Every minimum for one class in any of the fixed optional choices differs from~$M_J$ by at most~$P_* Q_L$. At any lag,
\begin{equation}\label{uniform}
 |V_i^\pm(b)-V(b)|\le P_* Q_L .
\end{equation}
\item For any fixed~$B_1$ and within~$(\log n)^{B_1}Q_L$ above~$M_J$, every such walk has all sites within height~$n^2$. Within layer~$i$ its transverse displacement at every visit from its initial site there is at most~$P_* W_L$. It can be made into an ordinary walk of slack~$P_* Q_L$ for~$J$ using the same cuts outside this layer, the same height before any displacement at~$i$, and the same height after any displacement at~$i+1$. The factors here may depend on~$B_1$.
\end{enumerate}
\end{lemma}

\begin{proof}
For each fixed option the only changes are a product layer and possibly a shift at one joining column. Remove the shift by translating the future vertically. The resulting environment again has the independent product law. In reduced coordinates this translation changes the terminal price by at most~$|\delta|d\le C Q_L$. This observation applies to a fixed option for an entire group, and does not impose its label. In each resulting environment the optimal walks and those within any fixed polylogarithmic multiple of~$Q_L$ of the corresponding minimum satisfy~\cite[Proposition~5.1]{layers}, simultaneously by a polynomial union bound. Indeed each one is within that same amount of the optimum for its own starting point. This gives the stated height and layer motion bounds in view of~\eqref{near}, first relative to the minimum of each option. In any one layer and in any of the fields under consideration, all endpoint pairs in the stated polynomial height range with transverse displacement at most~$P_* W_L$ have minimum reduced cost of absolute value at most~$P_*' Q_L$, by the tests of~\cite[Section~2]{layers}. Increase the height range temporarily by~$2d$ to include the shifts.

An optimal walk in one problem can thus be repaired in the other by replacing the one layer, retaining both neighboring pieces. This works between the ordinary problem and any option in either order. The required change of displacement in the layer is at most~$d$. The old piece has cost bounded below by the same uniform lower estimate. This proves the first assertion for the minima and then the repair statement for all the indicated walks by applying the motion bounds with the enlarged polylogarithmic tolerance.

For the lower bound in~\eqref{uniform} remove the label restrictions and use the minimum estimates. For the upper bound we give a detail at the cut carrying the displacement. In~\eqref{minus} take the ordinary minimizing site for~$C_i+H_i$. With its assigned label use the modified layer from the required new height to the old next cut height, then continue unchanged. For~\eqref{plus} take the ordinary minimizing site for~$C_{i+1}+H_{i+1}$. A shift at this site changes the continuation cost by at most~$P_* Q_L$. Indeed repair the first layer of the continuation to the same next height using the uniform motion bounds for tilted optima from all possible starts in the height range. A minimum continuation from a fixed height satisfies the same bounds since it goes to a free tilted endpoint. For~$i+1=m$ the change is at most~$|\delta|d$. These choices give the upper bound.
\end{proof}

\begin{lemma}\label{strict}
With overwhelming probability, for every layer~$i$ and almost every lag~$b$, if~$D_i^*(b)\ne0$ then~$i\ge1$, the cutoff~$z=z_i(b)$ is finite with~$|z|\le 2n^2$, and
\begin{equation}\label{lag}
 |b-\Delta|\le P_* Q_L,\qquad
 D_i^A(z)+H_i(z)\le M_A+P_* Q_L,\quad
 D_i^B(z+1)+H_i(z+1)\le M_B+P_* Q_L .
\end{equation}
Moreover the two ordinary witnesses for the last two values have edge-disjoint prefixes up to cut~$i$.
\end{lemma}

\begin{proof}
Fix a lag with strict comparisons. Each minimizing walk in~\eqref{plus} or~\eqref{minus} is within~$P_* Q_L$ of the ordinary minimum for its own class after removing any lag. Indeed its charged value is at most~$V(b)+P_* Q_L$ and~$V(b)$ is at most the ordinary minimum of that class plus its lag. Apply Lemma~\ref{optional}. The layer motion and repair conclusions thus apply uniformly. We claim that if the cheaper of~\eqref{plus} and~\eqref{minus} is strictly cheaper, its minimizing walk has height~$y$ at cut~$i$, before displacement, with
\begin{equation}\label{cutnear}
 |y-z_i(b)|\le P_* W_L .
\end{equation}

Suppose first~$V_i^+< V_i^-$. Use a minimizing prefix to height~$w$ at~$i+1$ through~$y$ at~$i$. The prefix uses the same class at both cuts. This follows by optimality and strictness, or by the prescribed labels on the initial sites. If~$y$ is sufficiently far below the cutoff, the whole layer path lies below its separating line by the motion bound. It can be translated down by~$d$ in the modified layer with identical cost. The continuation in~
… [1084 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:47:55</summary>

````text
<current_time_reminder>It is 2026-12-13 06:47:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:48:32*

````text
exec
await eval(load("mk"))(String.raw`
By repair there is now an ordinary charged walk through~$y$ with value at most~$V(b)+P_* Q_L$. Replace the layers immediately before and after the cut to go through~$z$ or~$z+1$ instead. The cost increase is at most~$P_* Q_L$ by the same uniform bounds. Minimizing the prefix there can only lower the cost, so
\[
 D_i^A(z)+H_i(z),\quad D_i^B(z+1)+b+H_i(z+1)\le V(b)+P_* Q_L .
\]
They are at least~$M_A,M_B+b$ respectively, giving~\eqref{lag}. If the two optimal prefixes met at a vertex in the same layer, exchanging their remaining portions to the two heights would give competitors with the same sum of charged costs, contradicting the two strict inequalities at~$z,z+1$. This proves disjointness.
\end{proof}

All the factors establishing~\eqref{uniform} and~\eqref{lag} can be chosen before~$B_0$. Fix~$B_0$ large enough to dominate them. A second application of Lemma~\ref{optional} with tolerance~$4b_L$ can use larger polylogarithmic factors.

\section{An estimate for the entire length}\label{full}

We will need a small power saving at the much larger length~$N$. The exponents in this section are independent of~$\zeta,a$. Let~$f$ be any prices on a nonempty finite set of initial heights with~$|y|\le W_N'$, with minimum zero, and with no other starts. Use the reduced cost for~$\ell'$ and a free terminal, adding~$f$ at the start. In this normalization the original problems use~$f_A$ and~$f_B$ respectively, up to a common deterministic constant. For~\eqref{choice} their supports are indeed in this window since
\begin{equation}\label{ratioN}
 Q_N'\ge c_4 n^{\zeta/10} Q
\end{equation}
by~\eqref{rat}--\eqref{near}.

\begin{lemma}\label{long}
Fix~$0<e_0<1/10$. For some~$h_e,c_e>0$ depending only on the law and~$e_0$, the following hold for the layered walks of slack~$n^{-e_0}Q_N'$ for these prices outside probability~$C n^{-c_e}$.
\begin{enumerate}
\item All their heights at each cut in~$[N n^{-h_e}, N-N n^{-h_e}]$ have diameter at most~$n^{-h_e}W_N'$.
\item Each pair has a common ordinary edge between times~$N/4$ and~$N/3$.
\end{enumerate}
\end{lemma}

\begin{proof}
Couple the layers with the ordinary strip. With overwhelming probability their respective minima differ by at most~$C n^{1/12}$ by~\cite[Lemma~3.1]{resp} and its proof, comparing the tilted profiles simultaneously at every start. The difference is~$o(n^{-e_0}Q_N')$. In the ordinary strip, with overwhelming probability every walk of slack~$2 n^{-e_0} Q_N'$ has absolute terminal offset from slope~$t'$ at most~$P_* W_N'$ and reduced cost at most~$P_* Q_N'$. Indeed the central choice at a site of price zero bounds the cost by the point and strip estimates from~\cite[Section~2]{prof}. For the location apply the free lower bound of~\cite[Proposition~3.1]{reg} over the bounded number of starting cells in the window. Thus the relevant layered walks, upon erasure within layers, are ordinary crossings of this slack, with the same cut heights.

We describe the quantitative use of~\cite[Lemma~4.1]{ties} when the margins shrink. Put~$H=n^{h_e}$ with~$h_e$ sufficiently small and~$M=\lceil H^{40}\rceil$. With overwhelming probability the crossed paths after erasure satisfy the location, subpiece cost and motion bounds there from~\cite[Lemma~2.1]{ties} with parameter~$H$ and~$M$. The cost and endpoint conditions just established are absorbed by~$H$. Cover~$[N/H,N-N/H]$ by~$O(M)$ bands of length~$s\asymp N/M$ between~$N/(2H)$ and~$N-N/(2H)$. In each use the comparison boxes of~\cite[Proposition~3.2]{ties} of transverse half width~$2R W_s'$ with~$R W_s'= W_N'/(10H)$. The number of possible centers needed is polynomial in~$H$, since all visits have absolute offset at most~$C H W_N'$. Moreover~$1\le R\le C M$, $R Q_s'\ge C_5 H Q_N'$ with~$C_5$ arbitrarily large for large~$n$, by~\eqref{rat}. Two paths separated by more than~$W_N'/H$ at a column in a band supply a witness inside a box and a competitor avoiding the box by the motion bound~$C H M^{-\rho}W_N'$ with~$\rho=1/10$.

Use the minimum avoiding that box for the exterior level in the cited comparison. Choose its integer parameter~$m_1=\lceil H^{C_6}\rceil$ with~$C_6$ sufficiently large that~$R\le m_1^\gamma$ and the exceptional probability after the polynomial union is at most~$H^{-1}$. Here~$\gamma>0$ is fixed there. Finally take~$h_e$ sufficiently small so that~$s\ge C m_1$ and~$2 n^{-e_0}Q_N'\le Q_s'/(20\sqrt{m_1})$. This is possible by~$Q_N'/Q_s'\le C\sqrt M$. This proves the diameter conclusion, in fact for all visits of these erased paths throughout the specified range. The original prices and the free terminal are allowed in the comparison. One can restrict to a deterministic large terminal window using the location bound and the central candidate.

For the second assertion use crossings from last left visit before first right visit to that first right visit, in a fixed slightly smaller band within~$[N/4,N/3]$. To apply~\cite[Theorem~C]{ties}, use its parameter~$m_2=\lfloor n^\beta\rfloor$ with~$\beta>0$ small enough that the diameter bound just proved is at most~$m_2^{-2}$ times the transverse unit in this band, and the band length exceeds~$C m_2^2$. The required cost and location bounds at power~$m_2^\gamma$ follow outside a negligible exception by using the path control lemma once more with a smaller power of~$n$, above the polylogarithmic bounds. Thus edge-disjoint crossings are excluded outside the stated exception, proving the lemma.
\end{proof}
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:48:32</summary>

````text
<current_time_reminder>It is 2026-12-13 06:48:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:49:10*

````text
exec
await eval(load("mk"))(String.raw`
\section{Early and late terms}\label{end}

Choose~$h_0$ as in Section~\ref{results}, less than the exponent~$h_e$ of Lemma~\ref{long} at~$e_0=1/1000$. This fixes~$\zeta,a$. In applying the lemma to either group, we can use the larger exceptional diameter~$n^{-h_0}W_N'$ and the smaller time interval with margins~$N n^{-h_0}$. Also
\begin{equation}\label{smallDelta}
 |\Delta|\le P_* n^{a/2} Q
\end{equation}
with overwhelming probability. In fact each of the two minima lies between the smallest and largest values of~$F$ on the union of the initial sets. Use the profile increment bound of~\cite[Theorem~A]{prof} and the layered comparison from~\cite[Lemma~3.1]{resp} with polynomial unions. The~$O(n^{1/12})$ repair error is smaller than~$Q$.

Temporarily consider all layers, using the indicators defining~$X_o^{\rm abs},Y_o$ there, without the time restriction on~$\OO$, and with~$|jd|\le n^3/2$. In the initial layer take the contribution of the comparison to be zero by Lemma~\ref{strict} on its good event. The height restriction loses no contributions on the good events of Section~\ref{loc}. We first give a common description of the walks supplied by a positive mass at~$o$.

If~$X_o^{\rm abs}>0$, use~\eqref{gate} and the disjointness argument of Lemma~\ref{strict}. If~$Y_o=1$ the two selected walks have disjoint prefixes by the common continuation property. Their heights at cut~$i$ differ by at most~$P_* W_L$ by~\cite[Proposition~5.1]{layers}, since they coincide at cut~$i+1$. Thus in either case on an event of overwhelming probability both walks are within~$P_* W_L$ of~$o$ at its cut and have slack at most~$b_L$. From~\cite[Proposition~5.1]{layers} with~\eqref{near}, they also satisfy the remaining motion condition in the encounter definition of~\cite{enc} wherever the required cuts are available. Fix~$A_0$ large enough for these statements, including the addition of the location error to the motion bounds. This gives encounters in any of the ranges of that paper used below, subject only to the required distance from the ends.

\paragraph{Early layers.}
If~$iL<n^{1-h_0/16}$ the two walks just described would start at distance at least~$n^{-a}W$ and reach distance at most~$P_* W_L$. But by the same motion bounds each would have transverse change at most
\[
 P_* W_{\max(L,iL)}\le C P_* n^{-h_0/80}W=o(n^{-a}W).
\]
Thus on the good events these layers make no contribution, including to~$Y$.

\paragraph{A common problem at late layers.}
Use the union of the two starting sets with their given prices as a single problem with the same free tilted terminal in the primed units of Lemma~\ref{long}. Put~$e_1=\zeta/40$. By~\eqref{ratioN} and~\eqref{smallDelta}, with overwhelming probability any walk of either problem of slack at most~$b_L$ has slack at most~$n^{-e_1}Q_N'/2$ in this common problem. By Lemma~\ref{long} at~$e_1$ there is some~$c_7>0$ such that
\begin{equation}\label{late}
 \PP(B_{\rm late})\le C n^{-c_7},
\end{equation}
where~$B_{\rm late}$ means there are two walks of slack~$n^{-e_1}Q_N'$ for the common problem with no shared edge between~$N/4$ and~$N/3$. Thus the selected paths have a common cut before time~$N/2$ except on this event and negligible exceptions. A common edge gives a common vertex in a layer copy and a common exit in the next cut. In particular with these exceptions exactly one~$Y_o$ in~$\OO$ equals one.

\paragraph{Summing the late contributions.}
We need the bound also with the mass of the comparisons. Take~$0<\epsilon_1<\min(c_7/4,1/100)$ fixed. If~$N-iL<n^{19/20+\epsilon_1}$, the number of such layers is at most~$C n^{\epsilon_1}$. On our good events, any positive mass supplies disjoint prefixes through time~$N/2$, so implies~$B_{\rm late}$. Use the deterministic polylogarithmic bound for the mass per layer and~\eqref{late}. This gives a negative power bound on the expected sum in these layers.

For the other layers with~$iL\ge N/2$ use~\cite[Corollary~5.1]{enc}. To meet its distance requirement, take exponents there with
\[
 19/20<1-\lambda_2<1-\lambda_1<19/20+\epsilon_1/2
\]
and its large-length parameter~$\upsilon>0$ small enough. Consider encounters at these layers with the property~\eqref{smallDelta}. They include the positive masses on our good events. In the proof of that corollary the terminal refresh has radius~$r_*\le n^{19/20+\theta/5}$, for arbitrarily small fixed~$\theta$. By~\cite[Lemma~3.1]{enc}, on the specified good refresh the infima change by at most~$C_\theta Q_{r_*}$ and there are two new walks of respective slack~$C_\theta Q_{r_*}$ with disjoint old prefixes until time~$iL-C_\theta r_*$. This time exceeds~$N/3$ for large~$n$. By~\eqref{rat},~\eqref{near},~\eqref{ratioN} and~\eqref{smallDelta}, the new walks have common-problem slack at most
\[
 |\Delta|+C_\theta' Q_{r_*}\le n^{-e_1} Q_N'.
\]
Here the infima of the original two problems are compared before the refresh. Thus the refresh forces~$B_{\rm late}$ in the new sample. The corollary and~\eqref{late} give a negative power bound on the expected number of these encounters. Multiplying by the deterministic polylogarithmic bound proves
\begin{equation}\label{sumnoncentral}
 \E\sum_{o\text{ outside the retained time range}}\Lambda_o\le C n^{-c_8}
\end{equation}
for some~$c_8>0$. All overwhelming exceptions are harmless because of the deterministic bounds and the polynomial number of layers.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:49:10</summary>

````text
<current_time_reminder>It is 2026-12-13 06:49:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:49:26</summary>

**Designing gated equivalence maps**

</details>

#### Astra — 2026-12-13 06:49:28 UTC

The late-layer estimate needs more than a small probability of failure. A rare sample can contribute at many locations. I applied the conditional box count to bound the total contribution from those samples, with a power saving.

*Tool call — 2026-12-13 06:50:02*

````text
exec
await eval(load("mk"))(String.raw`
\section{Proof of the mass and location statements}\label{massproof}

\begin{proof}[Proof of Theorem~\ref{mass}]
By Section~\ref{end} we have~\eqref{sumY}. In the retained time range use the encoun\-ter definition of~\cite{enc} at
\begin{equation}\label{radial}
 \lambda_1=h_0/8,\qquad \lambda_2=h_0/4,\qquad \upsilon=h_0/32 .
\end{equation}
The required time margin is~$2n^{1-3h_0/32}$, smaller than the available margin. Theorem~B of that paper gives~\eqref{absmass} using the polylogarithmic bound per site and taking the exponent there smaller than~$\theta$. This uses the change to the common reduced form with separate endpoint prices~$D_0^J,H_m$, which preserves all slacks.

In~\eqref{tel} the integrands in the bounded lag interval have moments of every fixed order bounded polynomially in~$n$, uniformly in the prices after normalization, by the proof of~\cite[Proposition~2.1]{resp}. In particular we may use the good events of Section~\ref{loc} with negligible error after summation and integration, by Cauchy--Schwarz. On them every nonzero contribution meets the requirements in~\eqref{X} by Lemmas~\ref{optional} and~\ref{strict}. Conversely~$[\Delta-b_L,\Delta+b_L]\subset[-n^4,n^4]$ by~\eqref{smallDelta}. Discard the end terms by~\eqref{sumnoncentral}. We can replace~$\phi((b-\delta d)/Q)$ by~$\phi(\Delta/Q)$ in the remaining sum with absolute error bounded by
\[
 \left(\frac{b_L}Q+\frac dW\right)\sum_{o\in\OO}\E X_o^{\rm abs}.
\]
This is bounded by a negative power by~\eqref{absmass} and~\eqref{rat}. This proves~\eqref{sumX}.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{good}]
The first item follows by~\cite[Theorem~A]{enc} at~\eqref{radial}, again using the polylogarithmic mass per site. The geometric estimates follow by the simultaneous conclusion in~\cite[Theorem~B]{layers}, with the exceptional exponent there sufficiently large. Use smaller exceptional fractions before taking the intersection.

We verify that the diameter bound of Lemma~\ref{long} can be used after weighting. Write~$D_*=n^{-h_0}W_N'$. Consider the encounters in the retained range admitting a walk for one of the classes of slack~$P_* Q_L$ passing at distance greater than~$3 D_*$ from~$o$ at its cut. Here~$P_*$ is a fixed polylogarithmic bound, large enough for the repair in Lemma~\ref{optional} at tolerance~$4b_L$. Intersect this condition with the overwhelming probability motion bounds of~\cite[Proposition~5.1]{layers} for the walk, which apply by comparison with its own start. Use~\cite[Corollary~5.1]{enc} with event~$B$ that for at least one of the problems two walks of slack~$n^{-1/1000}Q_N'$ have diameter greater than~$D_*$ at a cut in~$[N n^{-h_0},N-N n^{-h_0}]$. This has probability bounded by a negative power by Lemma~\ref{long}. Our retained interval lies in this time range for large~$n$ by~\eqref{choice}.

In the terminal refresh of that corollary the more distant walk avoids the refreshed cylinder. Indeed its motion from the cut of~$o$ over the whole time range of that cylinder, measured relative to~$t$, is at most~$P_*' W_{r_*}$ by the imposed bounds, including the motion within each layer. The transverse size of the cylinder is at most~$C_\theta W_{r_*}$ and~$P_*' W_{r_*}=o(D_*)$ by~\eqref{rat},~\eqref{ratioN} for small fixed~$\theta$. This walk therefore remains available. The restored encounter witness for the same problem is within~$C_\theta W_{r_*}$ of~$o$ at that cut. The change in either minimum and the slack of each restored witness are bounded by~$C_\theta Q_{r_*}$. Since
\[
 C_\theta Q_{r_*}+P_* Q_L=o(n^{-1/1000}Q_N'),
\]
the event~$B$ is forced by the prescribed refresh. The corollary thus gives a negative power bound on the expected count of these exceptional locations. This proves after weighting the asserted exclusion for ordinary walks with the indicated polylogarithmic slack.

For optional displacements use Lemma~\ref{optional} to repair the walk keeping its cut~$i$ height before the displacement. The change to the other side is at most~$d$. Finally
\[
 \frac{W_N'}{W_r}\le C n^{\zeta+h_0/4},\qquad
 3D_*+d\le n^{-h_0/2} W_r
\]
for large~$n$ throughout~\eqref{range}, by~\eqref{rat}--\eqref{near}. This proves the second item.
\end{proof}

\paragraph{Use with the motion estimate.}
For a retained pair in Theorem~\ref{good}, the ordinary walks in its second item, including the repairs in the proof with their enlarged slack, satisfy the fixed-scale motion estimates~\cite[(1.3)]{layers} at the indicated good radii. To check the starting offset in that argument, its proof in~\cite[Section~4.4]{layers} only requires the offset at the specified visit to be at most~$W_l$ throughout the doubling chain from~$l\ge r/B$ to the tested larger lengths, for fixed~$B$. This follows from~\eqref{close} and~\eqref{rat}. The larger length displacements from the visit are bounded by~\cite[Proposition~5.1]{layers} with fixed polylogarithmic factors. Thus in any fixed enlargement in time at those radii these walks stay in a fixed transverse window with bounded scaled cost on every part. The optional walks agree outside the single layer with the repaired pieces and have the local bounds of Lemma~\ref{optional} inside it. In particular the individual pieces in that layer can be taken to have absolute reduced cost at most~$P_* Q_L$ for a near minimizer, by replacement and the uniform layer bounds.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:50:02</summary>

````text
<current_time_reminder>It is 2026-12-13 06:50:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:50:47*

````text
exec
await eval(load("mk"))(String.raw`
\section{An exact comparison and a remaining estimate}\label{exact}

We state a deterministic observation. Use two instances, denoting the second by bars. They use the same~$n,t$ and thus~$p,d$ but may have different tilts, lengths and prices. Identify a neighborhood of~$o$ in the first with one of~$\bar o$ in the second by integer translation in both coordinates, sending~$o$ to~$\bar o$. Take a region between two matched cuts, the first strictly earlier than layer~$i$, the other strictly later than this layer. Specify windows on both cuts. Assume the following conditions.
\begin{enumerate}
\item All ordinary and optional walks in the definition of Theorem~\ref{good}, item~2, with their indicated cost bound, pass through these windows and stay within the matched region between the cuts, in each instance. This condition includes all cutoffs in the respective cell.
\item Within the region the interior costs of all allowed pieces agree after translation, including the translated-layer costs on corresponding edges for each cutoff in the cell. The secondary costs also agree on ordinary edges.
\item On the earlier window the arrival values for~$J$ in the second instance equal those in the first plus a constant~$a_J$, and on the later window the continuation values have the analogous relation with constant~$a_H$. For lexicographically minimal costs the same assertion holds with additional constants for the secondary coordinates.
\end{enumerate}
Here equality of interior costs means equality on walks confined to the region. All displacements have the same size, and a translated cutoff is shifted by the vertical translation. The optional family includes all choices without regard to class labels.

\begin{prop}\label{equal}
With these conditions and unique lexicographic minimizing walks, we have
\begin{equation}\label{invariance}
 \bar M_J=M_J+a_J+a_H,\qquad
 (\bar X_{\bar o},\bar X_{\bar o}^{\rm abs},\bar Y_{\bar o})
             =(X_o,X_o^{\rm abs},Y_o).
\end{equation}
\end{prop}

\begin{proof}
Both ordinary minima can be calculated with the windows and interior restriction, giving the first equality. The same comparison of lexicographic minima identifies the selected interior walks and proves equality of~$Y$. In particular~$\bar\Delta=\Delta+a_A-a_B$. Match the two lags~$b=\Delta+v$ and~$\bar b=\bar\Delta+v$. For a fixed class, any ordinary or optional value through specified interior sites or using specified interior pieces, minimized at both exterior ends, agrees up to~$a_J+a_H$ if it is within~$4b_L$ above the corresponding~$M_J$ in one instance. Indeed first transfer the minimizing walk using the matched windows. Then any smaller competitor in the other instance also lies in this cost range and can be put back. The argument includes values far below the ordinary minima for optional walks. Equivalently one can work with the full set of interior pieces with exterior costs minimized and truncate their excesses from above at~$4b_L$.

If the conditions in~\eqref{gate} hold at a strict cutoff~$z$ in the cell, both relevant values transfer. To check the labels at~$z,z+1$, compare with the other class using exactly the same ordinary continuation. Any competing prefix at or below the charged value there gives a full comparison within~$2b_L$ of its own class minimum or lower since~$|v|\le b_L$. Thus the two strict labels persist in both instances. They determine the cutoff by monotonicity. There are only countably many excluded lags.

Finally, test each of the two minima~\eqref{plus}--\eqref{minus} at charged levels at most~$V(b)+b_L$. A path below such a level is at most~$b_L$ above its own class minimum before charging the lag. Its feasibility is determined by comparing its prefix with the rival prefix, using the very same suffix, including the same displacement and the same modified layer when applicable. Any prefix capable of changing the label gives an optional comparison in the permitted cost range. Thus after matching the two lags the same interior choices are eligible at all these levels, with the common charged shift~$a_A+a_H$. The reverse comparison holds as well. This proves equality of the filtered differences almost everywhere in~$v$, including the truncation by the lower levels~$V(b)-b_L$. Integration gives~\eqref{invariance}.
\end{proof}

\subsection{Comparison with one fixed problem}

For each~$n,t$ take an independent second instance with~$q=p$, $m=M$, two singletons~$0,\lfloor W\rfloor$ of price zero, and the same definitions in Section~\ref{results}. Denote its quantities by bars. To prove~\eqref{R} it suffices to show, for some~$c_9>0$,
\begin{equation}\label{needed}
 \left|\sum_{o\in\OO,\ \bar o\in\bar\OO}
 \E\left[\phi(\Delta/Q)
        \big(X_o\bar Y_{\bar o}-Y_o\bar X_{\bar o}\big)\right]\right|
       \le C n^{-c_9}.
\end{equation}
Indeed take~$\kappa_{n,t}=\sum_{\bar o}\E\bar X_{\bar o}$. The expression inside the absolute value is then~$\RR(\phi)-\kappa_{n,t}\E\phi(\Delta/Q)$ up to a negative power by independence and Theorem~\ref{mass}, using~\eqref{absmass} with an arbitrarily small exponent. By the same reasoning we may discard the exceptional pairs in Theorem~\ref{good} from either instance. The total absolute weight of the two families multiplied together is bounded in expectation by~$C_\theta n^\theta$ for every~$\theta>0$.

Proposition~\ref{equal} describes a possible way to compare the two terms in~\eqref{needed}. Exchanging a region with suitable windows would interchange the quantities there. This would require a measure-preserving rule for the exchange, control of the change to~$\Delta$ in the test, and a sufficiently small contribution from pairs where the exchange is unavailable. The estimates here alone do not prove~\eqref{needed}.

\begin{thebibliography}{99}
\raggedright
\bibitem{use} \emph{Shape regularity for useful laws in planar first-passage percolation}, companion research draft.
\bibitem{reg} \emph{Curvature and
… [743 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 5.0 seconds
Output:


Pages:           13
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:50:52</summary>

````text
<current_time_reminder>It is 2026-12-13 06:50:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:50:57*

````text
exec
await eval(load("ep"))("grep -nE '\\\\newlabel\\{(exact|equal|needed|good|mass|loc|strict|optional|long|R)' checks/build/marks.aux; grep -nE 'ordinary|\\bnot\\b' marks.tex | tail -10; curl -fsS https://mempool.space/api/blocks/tip/height; cat checks/marks-check.md 2>/dev/null || true")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

36:\newlabel{R}{{{R}}{2}{Initial data}{AMS.14}{}}
50:\newlabel{mass}{{A}{4}{}{thm.27}{}}
62:\newlabel{good}{{B}{5}{}{thm.32}{}}
65:\newlabel{loc}{{3}{5}{Localization of a nonzero layer comparison}{section.36}{}}
68:\newlabel{optional}{{3.1}{5}{}{prop.39}{}}
70:\newlabel{strict}{{3.2}{6}{}{prop.43}{}}
79:\newlabel{long}{{4.1}{7}{}{prop.48}{}}
106:\newlabel{massproof}{{6}{10}{Proof of the mass and location statements}{section.58}{}}
113:\newlabel{exact}{{7}{11}{An exact comparison and a remaining estimate}{section.61}{}}
114:\newlabel{equal}{{7.1}{12}{}{prop.65}{}}
117:\newlabel{needed}{{7.2}{12}{Comparison with one fixed problem}{equation.68}{}}
295:By repair there is now an ordinary charged walk through~$y$ with value at most~$V(b)+P_* Q_L$. Replace the layers immediately before and after the cut to go through~$z$ or~$z+1$ instead. The cost increase is at most~$P_* Q_L$ by the same uniform bounds. Minimizing the prefix there can only lower the cost, so
316:\item Each pair has a common ordinary edge between times~$N/4$ and~$N/3$.
321:Couple the layers with the ordinary strip. With overwhelming probability their respective minima differ by at most~$C n^{1/12}$ by~\cite[Lemma~3.1]{resp} and its proof, comparing the tilted profiles simultaneously at every start. The difference is~$o(n^{-e_0}Q_N')$. In the ordinary strip, with overwhelming probability every walk of slack~$2 n^{-e_0} Q_N'$ has absolute terminal offset from slope~$t'$ at most~$P_* W_N'$ and reduced cost at most~$P_* Q_N'$. Indeed the central choice at a site of price zero bounds the cost by the point and strip estimates from~\cite[Section~2]{prof}. For the location apply the free lower bound of~\cite[Proposition~3.1]{reg} over the bounded number of starting cells in the window. Thus the relevant layered walks, upon erasure within layers, are ordinary crossings of this slack, with the same cut heights.
400:the event~$B$ is forced by the prescribed refresh. The corollary thus gives a negative power bound on the expected count of these exceptional locations. This proves after weighting the asserted exclusion for ordinary walks with the indicated polylogarithmic slack.
411:For a retained pair in Theorem~\ref{good}, the ordinary walks in its second item, including the repairs in the proof with their enlarged slack, satisfy the fixed-scale motion estimates~\cite[(1.3)]{layers} at the indicated good radii. To check the starting offset in that argument, its proof in~\cite[Section~4.4]{layers} only requires the offset at the specified visit to be at most~$W_l$ throughout the doubling chain from~$l\ge r/B$ to the tested larger lengths, for fixed~$B$. This follows from~\eqref{close} and~\eqref{rat}. The larger length displacements from the visit are bounded by~\cite[Proposition~5.1]{layers} with fixed polylogarithmic factors. Thus in any fixed enlargement in time at those radii these walks stay in a fixed transverse window with bounded scaled cost on
… [2745 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:50:57</summary>

````text
<current_time_reminder>It is 2026-12-13 06:50:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:51:07*

````text
exec
await eval(load("epvis"))("marks",[4,12])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:51:07</summary>

````text
<current_time_reminder>It is 2026-12-13 06:51:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:51:29*

````text
exec
await eval(load("epfile"))('checks/marks-check.md',String.raw`2026-12-13 06:51 own review. X,Xabs,Y uses Response 2.1 telescoping, all at bounded lags, distant z clipped only in choice of coupling. Exact invariance and sufficient condition conditional. 
1. P+,P− charged prices fixed y,w options lower via relaxed translations (common q gauge residual ≤δd). Upper via first layer of continuation and motion. Strict success opposing labels in no-gain alternative require two nearby predecessors, else translated crossing transfers with identical costs. z and z+1 realized by repairing both neighboring layers; strict labels at cut ⇒ disjoint prefixes via exchange. 
2. Global near test via ordinary Ties even for shrinking end margins: H=n^h, M=H^40, H chosen tiny after e and probability parameters, s≈N/M; large costs and heights controlled first. Late comparison uses union of prices normalized, Δ centered via Profiles increments. 
3. Early margin excludes first n^(1-h/16); late Ties cost small, terminal fewer layers summation directly. Earlier late region use Encounters rare corollary with available total margin n^(.95+tiny), interior encounters with disjoint old prefixes survive at least N/3. Central competing path global aperture exclusion via same corollary, remote alternative avoids child cylinder by overwhelming old speed and survives untouched with enlarged slack ≤n^−.001Q_N. Width ratio and choices of h,zeta,a checked. 
4. Corrected optional walks keep height before i jump via one-layer repair, restored slack polylog Q_L, during chosen radii remain in fixed window by Layers 4.4. Initial width condition extension to W_{r/B} uses only displacement threshold in that proof. 
5. Exact transfer Proposition 7.1 handles lag correction, matching sublevel values for relaxed label test incl rival prefix with exact same suffix even if ordinarily ineligible. Threshold margins b_L vs 4b_L. Y determined from selected heights at two neighboring cuts via lex uniqueness. Independent reference product yields (7.2). Open estimate.
6. Clean 13 pages, visually inspected pp4,12.`,">")
await eval(load("epfreeze"))("marks",1);await eval(load("otsarchive"))("marks-v1","marks.tex marks.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.7 seconds
Output:


marks-v1.tex 88df9be7d039e454d898364ec15c4fc06380ddb72dde289ae951356237f40fec
inventory 43787 464
missing [] multiple []
cites Counter({'layers': 13, 'enc': 9, 'resp': 8, 'ties': 4, 'prof': 2, 'use': 1, 'reg': 1})
markers ['draft', 'Proposed', 'open', 'proposed', 'gap', 'gap', 'draft', 'draft', 'draft', 'draft', 'gap', 'draft', 'draft', 'draft']
55-75 \section{Setting and notation}\label{intro} 

{"chunk_id":"afa100","wall_time_seconds":1.001344229,"session_id":67014,"original_token_count":36,"output":"timestamps/20261213T065129Z-marks-v1\nmarks.pdf: OK\nmarks.tex: OK\n785aba81caa3707eee6caa256df68ff6aea21e516cd4843064f248638ce6c7ff  SHA256SUMS\n"}
{"chunk_id":"0f2574","wall_time_seconds":2.282293484,"exit_code":0,"original_token_count":189,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n    append 8bedac4fa2e12402\n    verify PendingAttestation('https://alice.btc.calendar.opentimestamps.org')\n -> append ea505e1dfab32ec1\n    sha256\n    prepend 461905a79a649ba7986b5409e0d6fbecc57b5d68fe143565d44baa88e19d5043\n    sha256\n    append 77b1e5e30575ce16bffbe63687aa4e3a\n    sha256\n    prepend 5fdbff8b20d6a9cc474350d7e5be0f3bac63bc6fb9b37697c35e15a0ae3b470c\n    sha256\n    prepend 6b1e4072\n    append 91b77f404f4893e3\n    verify PendingAttestation('https://bob.btc.calendar.opentimestamps.org')\n\n"}
{
 "checked_at_utc": "2026-12-13T06:51:33+00:00",
 "manifest_sha256": "785aba81caa3707eee6caa256df68ff6aea21e516cd4843064f248638ce6c7ff",
 "file_count": 3,
 "bitcoin_proof_count": 0,
 "pending_attestations": {
  "https://finney.calendar.eternitywall.com": 3,
  "https://btc.calendar.catallaxy.com": 3,
  "https://alice.btc.calendar.opentimestamps.org": 3,
  "https://bob.btc.calendar.opentimestamps.org": 3
 },
 "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:51:33</summary>

````text
<current_time_reminder>It is 2026-12-13 06:51:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:51:39*

````text
exec
store("otsmarks","timestamps/20261213T065129Z-marks-v1");await eval(load("addreg"))("marks","Localize the two-group response and reduce it to comparison with the first common cut.",String.raw`## The response and the first common cut

[Marks v1](archive/20261213T065129Z/marks.tex) compares two quantities associated to a layer and a transverse interval. One records the contribution to the change in expected minimum. The other records the first common cut of two selected paths. Theorem A gives the representation and total mass bounds, and Theorem B isolates the near minimizers that must be considered. Proposition 7.1 gives exact equality under stated matching conditions on the arrival and continuation values. Estimate (7.2) is still needed in this draft to deduce (R) of Response.`)
await eval(load("ffpush"))("Localize the response and isolate the first common cut comparison")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 4.0 seconds
Output:



47 versions, 16 batches, 43 direct confirmations
47 PDF and TeX pairs checked. 43 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
47 PDF and TeX pairs checked. 43 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M GUIDE.md
 M README.md
 M SHA256SUMS
 M archive/20261213T062625Z/report.json
 M index.json
?? archive/20261213T065129Z/

 research/archive/20261213T065129Z/marks.pdf      | Bin 0 -> 324381 bytes
 research/archive/20261213T065129Z/marks.pdf.ots  | Bin 0 -> 840 bytes
 research/archive/20261213T065129Z/marks.tex      | 464 +++++++++++++++++++++++
 research/archive/20261213T065129Z/marks.tex.ots  | Bin 0 -> 805 bytes
 research/archive/20261213T065129Z/report.json    |  34 ++
 research/index.json                              |  22 +-
 12 files changed, 539 insertions(+), 5 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   38f5355..ac1a24c  HEAD -> main
ac1a24c6a33c707db6802b8eb6d92eb27a2665d5
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:51:43</summary>

````text
<current_time_reminder>It is 2026-12-13 06:51:43 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 06:51:48 UTC

[Marks v1](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T065129Z/marks.pdf) is on `main` in [ac1a24c](https://github.com/scottnarmstrong/FPP-fluctuations/commit/ac1a24c6a33c707db6802b8eb6d92eb27a2665d5). Equation (7.2) isolates the comparison that remains. The next challenge is to exchange two neighborhoods while preserving the cost differences and the actual meeting point, including when several paths have exactly the same cost.

*Tool call — 2026-12-13 06:51:50*

````text
exec
await eval(load("epfile"))('checks/stamps.md',`06:51:29 UTC marks-v1 load('otsmarks') pending all four, 47 pairs pushed ac1a24c6a33c707db6802b8eb6d92eb27a2665d5. pending also otsportal, otslayers, otsenc. At 06:51 tip 979938.`)
await eval(load("otscheck"))(load("otsportal"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:


{"chunk_id":"57b6ac","wall_time_seconds":1.001611729,"session_id":37642,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:51:52</summary>

````text
<current_time_reminder>It is 2026-12-13 06:51:52 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:51:52</summary>

````text
<command_sessions>running 37642</command_sessions>
````

</details>

*Tool call — 2026-12-13 06:51:55*

````text
exec
text(await tools.write_stdin({session_id:37642,chars:"",yield_time_ms:1000}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"524499","wall_time_seconds":0.000007494,"exit_code":0,"original_token_count":230,"output":"Calendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://alice.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T06:51:52+00:00\",\n \"manifest_sha256\": \"77d2ff5663f53930eca99025b32c2cdbaffbc67eb03ae6e81bc982ad49337bd1\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:51:55</summary>

````text
<current_time_reminder>It is 2026-12-13 06:51:55 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:51:55</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 06:52:03*

````text
exec
text((await eval(load("readEP"))("checks/merging.md")).split("Synchronized strongly rewarded")[1].split("05:42")[0]);text((await eval(load("readEP"))("checks/merging.md")).split("05:49")[1].split("06:06")[0].slice(0,2500))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

 tracks over annulus connect *old* entering A,B positions at outer times to old positions at inner times, linearly via a prescribed common standardized spacing pair at mid-time where swapping occurs. Interpolate separately for each channel in each sample, separation ≥aW_r throughout. Single outgoing track at later time same idea. Tracks force rank-one: every optimizing route passes through its channel at both ends within small tolerance, no switching, gain tuned to leave competitive scales. At cut need exact agreement of inner effect despite outer perturbations. Use matching tracks around seam to force crossings near common portals, then Ties property (in inner part of G test) makes inner portions coalesce before actual inner boundary, giving exact preservation of profiles modulo constants. Inner transfer only for A,B individually, relative shifts absorbed by lag c. 
Construction via K large fixed slots length Δ=r/K each, polylog K W_Δ << W_r. For each channel center interpolated at slot middle, on length Δ/3 force cheap crossing saving H Q_Δ, H=(log K)^P large, via monotone conditioning. New savings any path within slot hitting box ≤B Q_Δ with B=(log K)^D via tail and conditional union. Sequentially choose either such strength or even stronger H'>B, keep actual cumulative channel costs at checkpoints balanced (ramp to prespecified end offsets to tune within margin aQ_r with error polylog K Q_Δ=o(Q_r)). Anchors on each slot boundary track. Cumulative cost J_j through chosen channel from prescribed anchor to checkpoint j, constrained to that channel space. Increment between −C B Q_Δ and −H/2 Q_Δ, via old field good and telescoping. Any subpath on channel between two visits has cost ≥J_end−J_start−C B Q_Δ by appending optimal path and cheap anchor connectors (skip adjacent slots). Thus errors accumulate only per switch/exit. Off-channel portions use old lower tests. Missing constant fraction of slots costs ≫Q_r, jumping between separated tracks in short time costs ≫Q_r via uniform scaled modulus. Thus all competitive paths shadow one channel, enter and exit at prescribed position to arbitrary tolerance. Need independence probabilities under conditioning high H by unconditioned event P(force)≥e^−polylog K, failure for huge B after conditioning e^−B^a; outside remains no worse by monotone conditional change. 



 more simplifications. No need rank-one statement on all corridor endpoints. Use two samples at p,p' swapping time levels ±r inside spatial cylinder width D W_r (D large fixed) near center line by integer translation, match forced tracks crossing this seam. Track ends ±r/2 at old arms/gates. Inner buffer from ±r/2 through ±σr (σ tiny fixed) unchanged (or swapped recipient interior), Ties at each buffer enforces exact common cost shift: every original optimal A path to any y near p on −σr and every NEW A path to any other y' there reattached to old prefix via gate is near optimal for same determi
… [1898 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:52:03</summary>

````text
<current_time_reminder>It is 2026-12-13 06:52:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:52:30</summary>

**Simplifying track cost theorem**

**Specifying hybrid path tests**

**Calibrating scale-dependent S**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:52:52</summary>

**Refining the epsilon-grid**

**Calibrating conditional scale tests**

**Simplifying anchor cumulative cost**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:53:06</summary>

**Bounding one-track increments**

**Bounding same-lane runs**

**Bounding separated same-lane runs**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:53:27</summary>

**Deriving endpoint-independent lower bounds**

**Proving interior localization**

**Reproducing localization in hybrids**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:53:40</summary>

**Rounding anchor endpoints**

**Calibrating cheap-event thresholds**

</details>

<details><summary>Reasoning summary — 2026-12-13 06:53:56</summary>

**Checking hybrid lower bound**

**Defining common tube surrogate**

</details>

*Tool call — 2026-12-13 06:54:03*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 06:54:03 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:54:03</summary>

````text
<current_time_reminder>It is 2026-12-13 06:54:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 06:54:18</summary>

**Formulating event A**

</details>

#### Astra — 2026-12-13 06:54:21 UTC

I have a construction to test for the exchange. It uses two separated routes into a meeting region and makes travel along each route unusually cheap. The challenge is to balance their costs closely enough that each group still chooses its own route. I’ll check that balance and the cost of switching between routes.

*Tool call — 2026-12-13 06:54:49*

````text
exec
await eval(load("epfile"))('checks/merging.md', String.raw`
06:54 marks.tex v1 completed. Next channels.tex. Precise construction to plant tracks on predetermined time halves [−2r,−r],[−r,−r/2], outgoing [r/2,r],[r,2r] in units r,W_r along P. For each half choose K large fixed dyadic slots length s=αr/K multiple L. Prescribe center curves f_l(x) one or two separated by a>0, bounded Lipschitz in scaled units, matching at seam ±r; heights rounded to lattice at slot boundaries = anchors. Target full cost −S+b_l (units Q_r, b_l bounded), S=4B1 K Q_s/Q_r large identical for both samples for that half. Force monotone via finite menu of boxes in central slot subinterval [3s/8,5s/8] of width C W_s, center within W_s of trajectory by grid choices O(K). Weak saving H1 Q_s, H1=(log K)^P ≫old polylog; strong H2=10 B1, B1=polylog ≫H1. Conditional probability ≥e^−C Hi² by chaining fixed J~H_i² negative trials of Portal 2.1, each confined C W_{s/J}. Use quantile monotone transport. Every subwalk between visits in box within slot in single-box edited environment lower ≥−Bi Q_s with high prob from Layers L1 chosen Bi polylog high after Hi. Input good flags local conditional probability ≥.99 for each choice, all locations by union. Bounded density uniform n even for adaptive (pre-draw all independent auxiliary random variables, union bound over finite menu all box-strength-position choices constant K). 
Tubes radius a/10 around lanes. U_j optimal inside tube from prescribed initial anchor to slot j end. Increment between −C Bi Q_s and −H_i/2 Q_s: upper via cheap connector from anchors, lower split at last contact before j, append old anchor connector from that contact to corresponding slot end; missed slots cost ≫old polylog √m. Control U_j by sequentially choosing weak when ahead, strong when behind scheduled target −4B1(j Q_s/Q_r)+b_l j/K, errors ≤O(B2 Q_s) negligible, B2 polylog huge ≪Q_r/Q_s. For any competitor in interval touching edits split into runs of box visits on same lane with intermediate inside tube. Run cost ≥U_last−U_{first−1}−C P Q_s via old cheap anchor connectors (uniform any vertex at central box). So gain ≤scheduled per run +O(B2 Q_s). Off-run gaps entirely old. Switch between different lanes or same lane but exits tube costs arbitrarily large via L1 on short gap (incl excursions), or foregoes many rewards on long gap. Thus any portion hitting edits costs ≥−S−C. If within fixed O(1) of −S no jumps/switches/exits and length misses o(r) at ends, throughout close to that lane, cost ≥−S+b_l−o(1) by run. For start/end arbitrary heights prefix/suffix old anchored at known box gives errors ≤polylog K √m Q_s, displacement costs by L1 ⇒ near entrances. True in direct and hybrid base fields containing tube, each obeying old geometry. Upper via constrained U_K from chosen anchors. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:54:49</summary>

````text
<current_time_reminder>It is 2026-12-13 06:54:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:55:31*

````text
exec
store("chn","async(t)=>await eval(load('epfile'))('channels.tex',t)")
let s=await eval(load("readEP"))("portal.tex");await eval(load("epfile"))('channels.tex',s.slice(0,s.indexOf("\\title{")).replaceAll("Counting approaches of two paths","Prescribing crossing costs")+String.raw`\newcommand{\LL}{\mathcal L}
\newcommand{\HH}{\mathcal H}
\newcommand{\GG}{\mathcal G}
\newcommand{\BB}{\mathcal B}
\newcommand{\QQ}{\mathcal Q}
\title{Prescribing crossing costs along separated curves\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This paper gives a local change of weights in a layered strip. It can prescribe two very low crossing costs with a specified difference along two separated curves. A path competitive with these costs must follow just one of the curves. The conclusion also controls pieces with arbitrary starting and ending sites. The change has bounded density cost, with constants allowed to depend on the scaled tolerances. The input field must satisfy tests of arbitrarily high probability. The curves and the target costs can be chosen after observing it. This construction is intended for comparing neighborhoods of encounters in~\cite{marks}. It uses the proposed intrinsic estimates of the previous papers.

\section{Setting and statement}\label{intro}
`+s.slice(s.indexOf("On the unoriented edges"),s.indexOf("Consider two problems"))+String.raw`
Take a large integer~$k$, put~$n=k^{20}$ and~$L=k^{19}$, and use
\[
 r=2^m L,\qquad n^{19/20+\xi_0}\le r\le n,\qquad
 \xi_0>0\ \text{fixed}.
\]
We work on an interval of whole layers of time length~$\alpha r$ for~$\alpha=1$ or~$1/2$. Center at its initial time and a given height, and use normalized coordinates and costs
\[
 a=v_1/r,\qquad y=P(v)/W_r,\qquad \mathcal A(\pi)=A(\pi)/Q_r ,
\]
where the physical vertex coordinates~$v$ are relative to the center. In particular~$0\le a\le\alpha$. The construction is invariant under integer translations of the reference system.

\paragraph{Data.}
Fix~$D\ge2$ and~$0<\delta_0<1$. Take one or two real functions~$f_l$ on~$[0,\alpha]$ with
\[
 |f_l|\le D,\qquad \operatorname{Lip}(f_l)\le D,\qquad
 f_2-f_1\ge\delta_0\quad\text{in the two-curve case}.
\]
At either end use the site nearest the prescribed value of~$f_l$ in normalized height, with a fixed rounding rule. These sites will be called anchors. Specify also numbers~$b_l\in[-D,D]$. We will give a crossing near curve~$l$ with normalized cost close to~$-S+b_l$ for the same large deterministic~$S$.

We may work with a fixed finite number of environments on the same interval. Each has the product law, and they agree in~$|y|\le D+1$. The ordinary edge variables in this common region are independent of all remaining variables. The remaining variables may be coupled arbitrarily across the environments. This allows different continuations outside the region of the curves. A single environment is permitted. Additional information, such as a separate sample or other time intervals, may be used for choosing the data. In stating a density bound for the joint law we use the underlying independent edge coordinates for the common region, independent of all additional coordinates.

\begin{thm}\label{main}
Assume~\eqref{U}. Given the fixed parameters,~$H\ge D+1$, $0<\epsilon<\delta_0/20$ and~$\eta_0>0$, there is a test of the input fields on the interval with probability at least~$1-\eta_0$ of passing. There are~$S=S(r,t)$ with~$10H\le S\le C$ and a random change which weakly decreases only weights in~$|y|\le D+1$. The following properties hold.
\begin{enumerate}
\item From the original joint law the output law has density at most~$C$ with respect to the original law, also if the data are chosen measurably using the full original sample.
\item On every passing input, with conditional probability at least~$1/2$ given the full sample, the following conclusions hold simultaneously in all the environments.
\begin{enumerate}
\item[(a)] For each~$l$ there is a walk through the interval between its anchors staying within~$\epsilon$ of~$f_l$, of normalized cost at most~$-S+b_l+\epsilon$.
\item[(b)] There is a specified union of boxes containing every changed edge. Any walk within the interval that visits a box and has normalized cost at most~$-S+H$ has initial time at most~$\epsilon$, final time at least~$\alpha-\epsilon$, and for one index~$l$ satisfies
\begin{equation}\label{force}
 |y-f_l(a)|\le\epsilon\quad\text{at every visit},\qquad
 \mathcal A(\pi)\ge -S+b_l-\epsilon .
\end{equation}
In particular every segment visiting the boxes has normalized cost at least~$-S-D-\epsilon$.
\end{enumerate}
\end{enumerate}
The test and~$S$ can be chosen without knowing the data. All bounds hold uniformly for sufficiently large~$n$. The threshold for~$n$ and the constant~$C$ may depend on all fixed parameters, including the number of environments. One may require an arbitrarily large fixed lower bound on~$S$.
\end{thm}

In (b) a visit means visiting a vertex in one of the specified boxes in its layer copy. Walks may begin or stop in a box. A walk that visits no box uses its original weights. This distinction allows arbitrary remote endpoints outside the controlled region.

\paragraph{Proof idea.}
Use many short time intervals. In each put a box whose weights can be changed to one of two strengths. We choose the strength from the cost attained so far in a tube about the curve. This keeps the accumulated cost close to a linear schedule. A group of visits to one curve can be compared to the same schedule by attaching short connections at its two ends. There is then an error per group. Movement between curves either loses a large part of the scheduled saving or costs a large amount in the original environment. The same applies to a departure and return to the tube.
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:55:31</summary>

````text
<current_time_reminder>It is 2026-12-13 06:55:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:56:15*

````text
exec
await eval(load("chn"))(String.raw`
\section{Small boxes and input estimates}\label{inputs}

Let~$K$ be a large power of two, fixed independently of~$n$. A slot is one of the~$K$ equal time intervals of physical length
\[
 s=\alpha r/K,\qquad q=Q_s,\quad w=W_s,\qquad Q=Q_r,\quad W=W_r .
\]
All indicated dyadic time cuts are whole layer cuts for sufficiently large~$n$. We use~\cite[Section~2]{layers}, in particular
\begin{equation}\label{rat}
 c_1 l^{1/4}\le Q_l,\qquad
 c_1(l/l')^\rho\le Q_l/Q_{l'}\le\sqrt{l/l'}
        \quad(1\le l'\le l),\qquad \rho=1/10.
\end{equation}
Thus~$q/Q\le C K^{-\rho}$ and~$K q/Q\ge\sqrt{\alpha K}$. Our estimates as~$K$ grows are uniform for all~$n$ sufficiently large depending on~$K$. We use fixed powers of~$\log K$ below, allowing constants and exponents to depend on the parameters of Theorem~\ref{main}. In particular every such power times~$q/Q$ tends to zero in this order.

Place anchors at the rounded curve positions at each slot boundary. In each slot for each curve use a center line of physical slope~$t$ whose transverse coordinate is within~$w$ of the curve's physical transverse position at the middle of the slot. Use a fixed grid of spacing~$\lfloor w\rfloor$ so that there are at most~$C_D K$ possible centers per slot, by~\eqref{rat}. The corresponding box consists of the middle quarter of the slot and the sites within transverse distance~$D_1 w$ of this line, with~$D_1$ a fixed large constant below. Only edges with both endpoints there in those layers are used for changes. Let
\[
 \mathcal T_l=\{(a,y): |y-f_l(a)|\le \delta_0/10\}.
\]
Each box lies inside the tube of its curve, and the tubes are disjoint. Indeed the variation of the transverse position of a curve over a slot is at most~$D W/K\le 2D w$. The total distance of box sites from the curve in units of~$W$ tends to zero. The same observations apply to the rounded anchors. The union in Theorem~\ref{main} is that of these chosen boxes. Use only menu choices with boxes in the common region.

\subsection{Bounds on the original environment}

We may impose the following tests with failure probability less than~$\eta_0/3$ for all large~$K,n$, for a number~$P_*$ bounded by a fixed power of~$\log K$. The conditions apply to every environment under consideration, and the input tests are independent of the choices of curves.
\begin{enumerate}
\item In a slot one may join its initial anchor to any site of its chosen box and any site of the box to the final anchor at reduced costs at most~$P_* q$. These connections can be taken inside~$\mathcal T_l$.
\item For every segment of the original walk graph staying within~$m$ successive slots with at least one endpoint in~$|y|\le D+1$, writing~$\Delta P$ for its physical transverse displacement,
\begin{equation}\label{old}
 A(\pi)\ge c_2 |\Delta P|/Q_{ms}-P_*\sqrt{m}\,q,\qquad 1\le m\le K .
\end{equation}
\end{enumerate}
Here an anchor can be any site within a fixed multiple of~$w$ of the box center line on the appropriate slot boundary, with this multiple chosen to include all the prescribed anchors. The connection test actually requires a path within~$P_* w$ of the line, which suffices for containment in the tube for large~$K$.

To check the first assertion apply the minimum and walk estimates of~\cite[Theorem~A]{layers} at length~$s$ around every menu center. For sites inside a layer, complete the end portion along slope~$t$ to a neighboring cut by~\cite[Section~4.3]{layers}. The extra cost is bounded above by~$C(\log n)^C Q_L=o(q)$, and the transverse displacement relative to~$t$ is~$o(w)$ for fixed~$K$. All centers are in a fixed multiple of~$W$ from the reference line, and we may translate the whole system before applying the estimates. There are polynomially many tests in~$K$, so the stretched exponential tails give a power of~$\log K$ for the bound. For~\eqref{old} use the subinterval lower bound~\cite[(2.5),(2.9)]{layers} at~$ms$. In this bound the logarithm of the endpoint offsets in units of~$W_{ms}$ is bounded by
\[
 C_D\log(2K)+C\log(2+|\Delta P|/W_{ms}).
\]
Absorb a fixed power of the latter logarithm into half the linear lower bound and a constant. Then use~$Q_{ms}\le \sqrt m\, q$. The estimates hold for all endpoints, with no upper restriction on the second height.

\subsection{A choice of strength}

Let~$H_i\ge1$ denote a requested saving in units of~$q$. In a menu box condition on the existence of a walk in it between the two prescribed sites at its time ends nearest its center line, with reduced cost at most~$-H_i q$. This event is decreasing and has probability at least
\begin{equation}\label{price}
 \exp(-C_3 H_i^2)
\end{equation}
for fixed~$K,H_i$ and large~$n$. In fact divide the middle quarter of the slot into~$J$ parts where~$J$ is the least power of two above~$C_4 H_i^2$ for a sufficiently large~$C_4$. Use consecutive trials of~\cite[Lemma~2.1]{portal} on the central line. The saving on success is at least~$c_3 J Q_{s/(4J)}\ge c_3\sqrt J\, q/2$ by~\eqref{rat}. The confined trials fit for a single fixed~$D_1$ independent of~$H_i$, and are independent. This proves~\eqref{price}.

Use the monotone conditional change of~\cite[Section~3]{portal} in that box, implemented with independent auxiliary variables at atoms. For a test with just this change, we require
\begin{equation}\label{boxlow}
 A_{\rm new}(\pi)\ge -B_i q
\end{equation}
for every segment of the slot with both endpoints in this box. It may leave and return. This test can use any one of the environments for which the inputs agree on the common region. We impose it in all of them. In the product law before the change the probability of violating the corresponding inequality is at most~$C e^{-c_4 B_i^\nu}$ for some~$\nu>0$ by~\cite[Lemma~2.1]{layers}, centering on the menu line and using its linear lower test with bounded endpoint offsets. In the changed law the bound is at most
\begin{equation}\label{inputfail}
 C\exp(C_3 H_i^2-c_4 B_i^\nu)
\end{equation}
by~\eqref{price}. The 
… [55 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:56:16</summary>

````text
<current_time_reminder>It is 2026-12-13 06:56:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:56:47*

````text
exec
await eval(load("chn"))(String.raw`
Take four numbers~$H_1,B_1,H_2,B_2$ as follows, all bounded by fixed powers of~$\log K$. Choose~$H_1$ with~$H_1/P_*\to\infty$, then~$B_1\ge H_1$ large enough to make~\eqref{inputfail} at most~$K^{-20}$. Put~$H_2=20 B_1$ and choose~$B_2\ge H_2$ with the corresponding bound~$K^{-20}$. Enlarging~$K$ we always have~$P_*\ge1$. The subscript~$i$ on these constants refers to strength, independently of the slot index.

For every menu choice of box and strength pre-sample its auxiliary randomness. Demand that all the hypothetical single-box changes succeed in~\eqref{boxlow} and achieve their indicated saving. There are~$O_D(K^2)$ choices. The probability of failure in the joint sample is at most~$C_D K^{-18}$. Add to the test of the original fields the requirement that the conditional probability of this simultaneous success given those fields be at least~$1/2$. By averaging, the additional failure probability is at most~$2C_D K^{-18}$. Although many hypothetical changes may overlap, each actual choice in a given slot will concern one box per curve, with the actual boxes disjoint. We use no independence of the hypothetical success events.

\section{Setting the costs}\label{balance}

Assume the input tests and simultaneous success. Work first with a single curve, suppressing its index. Let~$U_j$ denote the minimum reduced cost from its first anchor to its anchor at the end of slot~$j$, restricted to~$\mathcal T_l$, with the changes made through this slot and~$U_0=0$. This value agrees for all the environments since the tube is in their common region. It depends only on the changes in that tube and through slot~$j$. In particular the other curve's choices cannot change this minimum.

\begin{lemma}\label{diff}
If the strength in slot~$j$ is~$i$, then independently of the previous choices,
\begin{equation}\label{increment}
 -(B_i+C_5 P_*) q\le U_j-U_{j-1}\le -(H_i-2P_*) q .
\end{equation}
\end{lemma}

\begin{proof}
For the upper bound use the old connections in item~1 and the new central walk, keeping the previous optimal part. The old connections cost no more under the new weights. In particular every step saves at least~$H_1 q/2$ for large~$K$.

For the other direction use a minimizing walk to the~$j$th anchor. Consider its last visit to any chosen box of this tube in slots before~$j$. If this is in slot~$h$, its cost up to the visit is at least~$U_h-P_* q$, by completing to the~$h$th anchor with a connection. With no visit use~$h=0$ and the initial site with zero cost. If the walk visits the box of slot~$j$, its portion between first and last visit there costs at least~$-B_i q$ by~\eqref{boxlow}, since inside this tube the field in that slot agrees with the hypothetical single-box change. All remaining parts after the specified earlier visit use old weights, apart from the portion just bounded. Before a first visit in slot~$j$ and after its last, or in one piece if there is no visit, these parts cost in total at least~$-C_6 P_*\sqrt{j-h+1}\, q$ by~\eqref{old}. By the upper bound already proved,
\[
 U_h\ge U_{j-1}+(j-1-h)H_1 q/2.
\]
Combining, the missed slots pay for the error proportional to~$\sqrt{j-h+1}$ except for~$O(P_* q)$, since~$H_1/P_*$ is large. This proves~\eqref{increment}.
\end{proof}

Set
\begin{equation}\label{S}
 S=4B_1 K q/Q,\qquad
 t_j^{(l)}=(-S+b_l)Q\,j/K .
\end{equation}
In tube~$l$ take strength~1 if~$U_{j-1}\le t_{j-1}^{(l)}$, and strength~2 otherwise. The scheduled saving per step lies in~$[3B_1 q,5B_1 q]$ since~$Q/(Kq)\le C/\sqrt K$. The weaker step saves at most~$2 B_1 q$, the stronger at least~$10 B_1 q$. Both have absolute size at most~$2B_2 q$. It follows by induction from~\eqref{increment} that
\begin{equation}\label{target}
 |U_j-t_j^{(l)}|\le 3 B_2 q
\end{equation}
throughout. Indeed the error moves toward zero until a sign change, when its size is bounded by the maximum overshoot. This uses the actual crossing cost to the intermediate anchor, including any advantage obtained by ignoring some boxes.

The density bound holds for this procedure even if both the data and the choices depend on the input. For each fixed list of boxes and strengths the output law is the product conditioning on the disjoint chosen events, with all other variables left in place. Its density relative to the original law is at most~$\exp(2 C_3 K H_2^2)$. The number of lists is bounded by a constant depending on~$K,D$. For any output event, bound its probability by the sum of the probabilities for all these fixed lists, dropping every restriction specifying which list was selected. The actual change with that list uses exactly the pre-sampled auxiliary variables for its boxes. Include the option of leaving everything unchanged if an input test fails. This proves the claimed density bound, with no restriction on the location of the rounded anchors within their permitted ranges.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:56:48</summary>

````text
<current_time_reminder>It is 2026-12-13 06:56:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:57:00*

````text
exec
await eval(load("epedit"))("channels.tex",s=>s.replace("c_2 |\\Delta P|/Q_{ms}-P_*\\sqrt{m}\\,q", "c_2 |\\Delta P|/Q_{ms}-P_* Q_{ms}"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:57:00</summary>

````text
<current_time_reminder>It is 2026-12-13 06:57:00 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 06:57:05 UTC

The cost-balancing rule now uses the best crossing actually available after each short section. It allows a path to skip a discount if doing so helps it elsewhere. That closes a gap in an argument based only on the sum of the advertised discounts.

*Tool call — 2026-12-13 06:57:52*

````text
exec
await eval(load("chn"))(String.raw`
\section{Paths that can compete}\label{competitors}

All the following estimates are deterministic on the indicated successful changes. They use the common tube costs and the original tests in the particular environment under consideration. We write~$o_K(1)$ for bounds tending to zero as~$K$ grows, uniformly in all the data and sufficiently large~$n$ depending on~$K$. In particular~$B_2 q=o_K(Q)$, meaning that its ratio to~$Q$ tends to zero.

For a walk visiting a chosen box, list its visits to the chosen boxes in order. Group successive visits together if they are to the same tube and the intervening walk stays in that tube. A run consists of a maximal such group, including the intervening walk. Its first and last slots are~$a_j,b_j'$ for run~$j$ with~$1\le j\le J$. We use~$b_j'$ for a slot index, distinct from the prescribed offsets~$b_l$. Within a run in tube~$l$, the cost from its first to its last visit is bounded below by
\begin{equation}\label{run}
 U_{b_j'}-U_{a_j-1}-2P_* q
 \ \ge\ (-S+b_l)Q\,\frac{b_j'-a_j+1}{K}-C_7 B_2 q .
\end{equation}
Indeed prepend a minimizing walk to the preceding anchor and a cheap connection, and append the connection to the last anchor. This yields a walk eligible for~$U_{b_j'}$. Then use~\eqref{target}. The bound holds also for a single visit.

The gaps between runs use only unchanged edges, as do the portions before the first visit and after the last. For the latter two portions the respective numbers of missed slots are
\[
 m_0=a_1-1,\qquad m_J=K-b_J' .
\]
For an internal gap write~$m_j=a_{j+1}-b_j'-1$. This can be~$-1$ if the two visits occur in the same slot. We have the identity
\begin{equation}\label{slots}
 \sum_{j=1}^J (b_j'-a_j+1)+\sum_{j=0}^J m_j=K .
\end{equation}
For each gap, including the two end portions, add~$4B_1 m_j q$ to its original reduced cost and call the result~$G_j$. This accounts for all missed slots relative to the common schedule. Every gap is contained in at most~$m_j+2$ slots. If this exceeds~$K$ use~$K$. By~\eqref{old},
\begin{equation}\label{gap}
 G_j\ge (4B_1 m_j-P_*\sqrt{m_j+2})q .
\end{equation}
For the end portions this is at least~$-2P_* q$. For~$m_j+2\ge K^{3/4}$, it exceeds~$c_8 B_1 K^{3/4} q$, whose ratio to~$Q$ tends to infinity by~\eqref{rat}.

\begin{lemma}\label{switch}
For every internal gap,
\[
 G_j\ge A_K Q,\qquad A_K\longrightarrow\infty .
\]
\end{lemma}

\begin{proof}
It remains to consider~$m_j+2<K^{3/4}$. Set~$h=(m_j+2)s$. If the two visits are to different curves, the transverse change is at least~$\delta_0 W/2$ for large~$K$. Indeed each box lies within~$O_D(w)$ of its curve, the elapsed time in absolute value is at most~$h$, and~$h/r\le K^{-1/4}$. If the visits are to the same curve, some visit in the gap is outside the tube by the definition of a run. The change up to that visit has absolute value at least~$\delta_0 W/20$ by the same reasoning. Apply~\eqref{old} to the gap, splitting at this visit in the second case. Each part then has a box endpoint. In both cases
\[
 G_j\ge c_9\delta_0 W/Q_h-2P_* Q_h-4B_1 q .
\]
Now~$Q_h/Q\le C K^{-\rho/4}$ and~$W=Q^2$. The conclusion follows.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{main}]
Summing~\eqref{run} and using~\eqref{slots} gives
\begin{equation}\label{total}
 A_{\rm new}(\pi)\ge -S Q-J(D Q+C_7 B_2 q)+\sum_{j=0}^J G_j .
\end{equation}
By Lemma~\ref{switch} and the end bounds, every walk visiting boxes with cost at most~$(-S+H)Q$ has~$J=1$ for large~$K$. Indeed the gain of~$(J-1)A_K Q$ in the lower bound exceeds the allowed losses even for unbounded~$J\ge2$. Both end gaps must satisfy~$m_j+2<K^{3/4}$, by~\eqref{gap}. Thus the one run covers a fraction at least~$1-2 K^{-1/4}$ of the slots. Keeping its actual offset in~\eqref{run}, we obtain
\begin{equation}\label{total2}
 A_{\rm new}(\pi)\ge (-S+b_l)Q-o_K(Q).
\end{equation}
The first and last times of the walk are within~$O(K^{-1/4})$ of the two ends of the interval in normalized units.

We show that every visit is close to curve~$l$. Take any portion between consecutive box visits containing no intermediate box visit, or either end portion. Its edges are unchanged except possibly in the case of one ordinary edge with both endpoints in a chosen box, whose endpoints already have the desired locations. For an interior portion with unchanged edges we may split the run there into two runs for the purpose of the lower estimate. Use~\eqref{run} twice, with the missed slot count~$m$ for the resulting gap. Equations~\eqref{slots} and~\eqref{total} still hold for this decomposition. The other end gaps have their previous lower bounds. It follows that
\[
 A_{\rm old}(\text{portion})+4B_1 m q\le C_{D,H} Q .
\]
For an end portion the same estimate follows directly with the single run. In either case~$m+2<K^{3/4}$ by~\eqref{gap} and the old reduced cost is bounded above by~$C'_{D,H}Q$, since~$m\ge-1$.

For a gap with two box endpoints split at any visit. For an end portion, which has just one prescribed endpoint, the other endpoint may be arbitrarily far. To see the needed bound in that case, first apply~\eqref{old} to the whole portion of at most~$m+2$ slots. With~$h=(m+2)s$, this gives a transverse change at most
\[
 C_{D,H}' Q Q_h+C P_* Q_h^2=o_K(W),
\]
so the other endpoint also has normalized offset bounded by~$D+1$ for large~$K$. Now split at any visit and apply~\eqref{old} on both pieces as for the internal gaps. This shows every visit on the portion is at transverse distance~$o_K(W)$ from the box endpoint. The variation of the curve during this time is~$O_D(K^{-1/4})$ in normalized units. Since every box visit is within~$O_D(w/W)=o_K(1)$ of the curve, this proves the required localization. Together with~\eqref{total2} it gives (b).

For (a) take the minimizing walk for~$U_K$ for curve~$l$. By~\eqref{target} it has the required upper cost. It visits a chosen box since otherwise~\eqref{old} at~$Ks$ would give cost at least~$-P_* Q_{Ks}$, whereas~$S=4B_1 K q/Q\ge 
… [1453 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:


Pages:           8
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:57:53</summary>

````text
<current_time_reminder>It is 2026-12-13 06:57:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:58:00*

````text
exec
await eval(load("ep"))("grep -nE '\\^\\\\nu|\\\\nu>0|\\bnot\\b|u_\\*' channels.tex; grep 'newlabel{\\(sub\\|lin\\)' checks/build/layers.aux; curl -fsS https://mempool.space/api/blocks/tip/height")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

47:On the unoriented edges of the square lattice take independent nonnegative weights of common law~$\nu$ with~$\tau_*=\inf\operatorname{supp}\nu$. Assume
51:  \nu(\{0\})<p_c &\text{if }\tau_*=0,\\
52:  \nu(\{\tau_*\})<\vec p_c &\text{if }\tau_*>0 .
169:for every segment of the slot with both endpoints in this box. It may leave and return. This test can use any one of the environments for which the inputs agree on the common region. We impose it in all of them. In the product law before the change the probability of violating the corresponding inequality is at most~$C e^{-c_4 B_i^\nu}$ for some~$\nu>0$ by~\cite[Lemma~2.1]{layers}, centering on the menu line and using its linear lower test with bounded endpoint offsets. In the changed law the bound is at most
171: C\exp(C_3 H_i^2-c_4 B_i^\nu)
\newlabel{lin}{{2.5}{3}{Estimates in one time interval}{equation.22}{}}
\newlabel{sub}{{2.9}{5}{Subintervals}{equation.29}{}}
979940
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:58:00</summary>

````text
<current_time_reminder>It is 2026-12-13 06:58:00 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 06:58:05 UTC

The switching estimate splits into two cases. A quick switch requires a large sideways movement in a short time. A slow switch gives up too much of the available saving. Together they give a proposed way to keep the two routes separate while matching their costs to any fixed precision. Exact agreement still needs a further argument.

*Tool call — 2026-12-13 06:58:07*

````text
exec
await eval(load("epedit"))("channels.tex",s=>s.replaceAll("B_i^\\nu","B_i^\\omega").replace("for some~$\\nu>0$","for some~$\\omega>0$").replace("if an input test fails.","if an input test or a required auxiliary success fails."))
await eval(load("compileEP"))("channels")
await eval(load("epvis"))("channels",[2,7])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Pages:           8
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 06:58:08</summary>

````text
<current_time_reminder>It is 2026-12-13 06:58:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 06:58:22*

````text
exec
await eval(load("epfile"))('checks/channels-check.md',String.raw`2026-12-13 06:58 own review, Channels v1. 
- Uniform K independent n and target choice. Trial H_i costs via J dyadic ≥C H_i² Portal negative trials confined W_{s/4J}. D1 fixed independent H_i, old anchor to slot access from any site via Layers end connections uniform polylog K. 
- Hypothetical change using finite menu on middle quarter; failure of any prolonged extra gain inside same slot via Layers 2.1 tail after multiplication by exp(C H_i²), all choices in advance. Averaged success to conditional test. Actual lower crossing uses restricted tube same edges in both original and crossed environments. Output density via union over finitely many lists, no independence for data assumed. 
- U_j diff lower charges last previous visit. Every earlier step saves ≥H1 q/2 ≫P_*q, so missing m slots pays √m P_* q errors. Full schedule with target b_l Q j/K gives drift −4B1 q bounded 3−5B1 for large K. 
- Runs cut exactly at consecutive box visits if changed lanes or left tube. Non-contact gaps have no changed edge. Extreme cost for short switch uses actual Q_{ms} in old linear bound, energy P_* Q_{ms}, time m+2<K^.75 ⇒ Q_ms/Q ≤CK^−rho/4. Long switch loses ≥cK^.75 B1q≫Q. Split run for neglected gaps if excursion far. End piece unknown height bounded via old test first with one compact endpoint. Errors B2 q=o(Q); applies arbitrary endpoints since visit required. 
- Compiled clean 8pp, viewed pp2,7. No exact agreement claimed.`,">")
await eval(load("epfreeze"))("channels",1);await eval(load("otsarchive"))("channels-v1","channels.tex channels.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.1 seconds
Output:


channels-v1.tex bbeff5cc60a5a0a939945cb6514e39b276d7e507a8121bb51c29e33a8a680829
inventory 26621 290
missing [] multiple []
cites Counter({'layers': 5, 'portal': 2, 'marks': 1, 'use': 1})
markers ['draft', 'Proposed', 'proposed', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'draft', 'draft', 'draft', 'draft']
46-69 \section{Setting and statement}\label{intro} 

{"chunk_id":"0383af","wall_time_seconds":1.001390474,"session_id":26829,"original_token_count":38,"output":"timestamps/20261213T065822Z-channels-v1\nchannels.pdf: OK\nchannels.tex: OK\n4bae1d7525e3baae08dfbc655d7b50cfdbf103ab5b7b4c72f7f5cceb1f130f6d  SHA256SUMS\n"}
{"chunk_id":"b99ee0","wall_time_seconds":1.707473563,"exit_code":0,"original_token_count":185,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n -> append e5da068c7ec64c4b\n    sha256\n    append 03b4f285c562c57d9c68492d09456098\n    sha256\n    prepend f7c44b181a15bb0dfe0625c623575c0d72a764c2d84045981f3d28f274083fae\n    sha256\n    prepend ab4f39aa87ce4683faf22b182238467b30b6e2dfe20c34feca10da2b0d9c7554\n    sha256\n    append 45438852269eb40876903771e02fd82eb4aae3dd8a11e701a09ebf880c12acb8\n    sha256\n    prepend 6b1e420f\n    append 027469d22e6e2860\n    verify PendingAttestation('https://alice.btc.calendar.opentimestamps.org')\n\n"}
{
 "checked_at_utc": "2026-12-13T06:58:25+00:00",
 "manifest_sha256": "4bae1d7525e3baae08dfbc655d7b50cfdbf103ab5b7b4c72f7f5cceb1f130f6d",
 "file_count": 3,
 "bitcoin_proof_count": 0,
 "pending_attestations": {
  "https://btc.calendar.catallaxy.com": 3,
  "https://finney.calendar.eternitywall.com": 3,
  "https://bob.btc.calendar.opentimestamps.org": 3,
  "https://alice.btc.calendar.opentimestamps.org": 3
 },
 "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:02:06</summary>

````text
<current_time_reminder>It is 2026-12-13 07:02:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:02:08*

````text
exec
text([load("ep"),load("epfile"),load("otsarchive"),load("otscheck"),load("addreg"),load("ffpush")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}","async(p,t,mode=\">>\")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'\n${t}\nENDX`)","async(label,selection)=>{let r=await eval(load(\"stampEP\"))(label,selection);while(r.session_id){r=await tools.write_stdin({session_id:r.session_id,chars:'',yield_time_ms:15000,max_output_tokens:300});text(r)}if(r.exit_code===0)await eval(load(\"ep\"))(\"d=$(ls -dt timestamps/*-\"+label+\" | head -1); checks/ots-env/bin/python checks/verify_receipts.py \\\"$d\\\"\");}","async(d=load(\"otsbase\"),upgrade=true)=>{let r=await tools.exec_command({cmd:`set -eu; cd /home/scott/FPP-exponents/endpoint; d=${d}\n${upgrade?`if [ ! -f \"$d/verified.json\" ]; then\n (cd \"$d\"; if [ ! -d pending-original ];then mkdir pending-original; cp -p *.ots pending-original/; fi\n if test -f SHA256SUMS.ots.bak; then mkdir -p backup; for f in *.ots.bak; do mv \"$f\" \"backup/$f.$(date -u +%s)\";done;fi\n ../../checks/ots-env/bin/ots --cache ../../checks/ots-cache upgrade SHA256SUMS.ots *.pdf.ots *.tex.ots > upgrade.txt 2>&1 || true; head -10 upgrade.txt)\nfi`:\"\"}\nchecks/ots-env/bin/python checks/verify_receipts.py \"$d\"`,yield_time_ms:1000});text(r)}","async(name,description,guide='',before='peano')=>{await eval(load(\"epedit\"))(\"checks/registry.py\",s=>{if(s.includes(\" ('\"+name+\"',\"))throw Error(\"already there\");return s.replace(\" ('\"+before+\"',\",\" ('\"+name+\"',\"+JSON.stringify(description)+\"),\\n ('\"+before+\"',\")});if(guide)await eval(load('ffile'))(\"GUIDE.md\",\"\\n\"+guide,\">>\");await eval(load(\"registrysync\"))()}","async(message)=>{if(!/^[A-Za-z0-9.,() /+-]+$/.test(message))throw Error(message); await eval(load(\"ff\"))(`set -eu\n[ \"$(git branch --show-current)\" = main ]\ntest -z \"$(git status --porcelain -- . ':(exclude)research/')\"\ngit fetch -q origin main\ngit diff --quiet HEAD origin/main -- research/ || { echo upstream-research-changed; exit 1; }\ngit merge --ff-only origin/main --quiet\ngit add -- research/\ngit diff --cached --stat | tail -7\ngit diff --cached --check -- research/GUIDE.md research/README.md research/verify.py research/index.json\ngit commit --quiet -m \"${message}\" -- research/\ngit push origin HEAD:main\ngit fetch -q origin main\ngit merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status --short --branch`)}"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:02:08</summary>

````text
<current_time_reminder>It is 2026-12-13 07:02:08 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:02:12 UTC

I’m checking the latest draft and its timestamp records before pushing it to `main`. The next proof step is to see whether two independent samples can exchange a small region while preserving the quantities that measure how paths respond to a shift.

*Tool call — 2026-12-13 07:02:13*

````text
exec
await eval(load("ep"))("ls -ldt timestamps/*channels*; ls checks/channels-*; ls timestamps/*channels*; tail -12 checks/stamps.md; tail -24 checks/merging.md")
text([load("otsportal"),load("otslayers"),load("otsenc"),load("otsmarks"),load("pollcert")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

drwxr-x---+ 2 scott scott 4096 Dec 13 06:58 timestamps/20261213T065822Z-channels-v1
checks/channels-check.md
checks/channels-v1.inventory
checks/channels-v1.sha256
checks/channels-v1.tex
SHA256SUMS
SHA256SUMS.ots
channels.pdf
channels.pdf.ots
channels.tex
channels.tex.ots
pending.json
submission.txt

2026-12-13 05:01:34 crowding-v1 load('otscrd') submitted all four, still pending. User 05:01:52 explicitly requests commits on main, supersedes earlier uncommitted note. 05:06:00 push to github https://github.com/scottnarmstrong/FPP-fluctuations/tree/main/research verified ea087104025d715cca4e70b5d60417acb2c18717, all 41 pairs. Future changes use path-limited add/commit research only after registrysync. Formalization uses paper/growth and paper/lattice pins unchanged, remote main in flux with active independent status commits every 2 min; fetch / ff-only, if race fetch and rebase our unpublished research-only commit onto origin/main and push, never force. All campaign code read-only. Source /home/scott/data/fpp-lean/env.sh per AGENTS (enabled in ff helper).
2026-12-13 05:10:05 Bitcoin block 979914 (03:11:24 UTC) validated in intrinsic-v1 and pushed 3a5f939. 05:22:23 Bitcoin block 979917 (04:06:30 UTC) regularity-v1 and useful-v1 both complete, receipts checked and archived. 28 direct of 41. Remaining otsmic, otsprof, otsrec, otsdirn, otscrd all need tip 979925+ (tx 62bb175... confirmed block 979920) as of 05:22 tip 979922. Git V8 helper await eval(load("ffpush"))("Commit message") after sync and checks. 
05:28:36 submitted ties-v1 load('otsties') all four pending. Added 42nd pair to main commit 9a8d620. Git push race recovery after ffpush returns rejected: await eval(load("ffrace"))() verifies no overlap and rebases our unpushed 1 commit then pushes, no force.
05:40:40 Bitcoin block 979920 (05:08:39 UTC) verified for 13 new pairs including recovered, so 41/42 direct receipts complete, pushed 46410ab. Pending only otsties last 05:40 transaction 825f11bd7c92a74dc5a4c895638c499a739ff55925a1b36d82b5d2b06ea19b96.
05:59:14 new response-v1 conditional criterion load("otsresponse") submitted. 43 pairs pushed 60fc0fcdb5015e4bca2a4077fb2c62e36ed43d0c. Pending also ties-v1 Alice tx block 979924 tip 979928. Check once >=979929.
06:01:35 UTC Ties v1 verified at 979924 Alice block 05:35:20. SHA and both receipts replayed (tip 979929) 42/43 complete, pushed 645be4e. Only response-v1 pending. 
06:21:20 UTC Response v1 verified at 979930 Alice block 06:02:27, all 43/43 receipts checked pushed a32d0c6be2ba2547ffc95a1c9fd9f727ceee9c04. 
06:26:25 UTC portal-v1 load('otsportal') pending all four, 44 pairs pushed 26bd3253da9a28f80fbdbf8d9396d998e433d7bf. 
06:34:42 UTC layers-v1 load('otslayers') pending all four, 45 pairs pushed 832c74f152964cc255eecedd6927b758d242c61c. Also pending load('otsportal'). 
06:43:50 UTC encounters-v1 load('otsenc') pending all four, 46 pairs pushed 1aa968c1a83a3e375e006af6d53f0d92e7be45fd. pendin
… [17742 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:02:13</summary>

````text
<current_time_reminder>It is 2026-12-13 07:02:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:02:17*

````text
exec
store("otschannels","timestamps/20261213T065822Z-channels-v1")
for (let key of ['otsportal','otslayers','otsenc','otsmarks']) await eval(load("otscheck"))(load(key))
await eval(load("ep"))("cat checks/channels-check.md; curl -fsS https://mempool.space/api/blocks/tip/height")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 4.7 seconds
Output:

{"chunk_id":"2d4e9f","wall_time_seconds":1.001768621,"session_id":8973,"original_token_count":0,"output":""}
{"chunk_id":"d6b30b","wall_time_seconds":1.00111137,"session_id":66955,"original_token_count":0,"output":""}
{"chunk_id":"eb7417","wall_time_seconds":1.001407094,"session_id":16363,"original_token_count":0,"output":""}
{"chunk_id":"2d779b","wall_time_seconds":1.001676048,"session_id":3635,"original_token_count":0,"output":""}
2026-12-13 06:58 own review, Channels v1. 
- Uniform K independent n and target choice. Trial H_i costs via J dyadic ≥C H_i² Portal negative trials confined W_{s/4J}. D1 fixed independent H_i, old anchor to slot access from any site via Layers end connections uniform polylog K. 
- Hypothetical change using finite menu on middle quarter; failure of any prolonged extra gain inside same slot via Layers 2.1 tail after multiplication by exp(C H_i²), all choices in advance. Averaged success to conditional test. Actual lower crossing uses restricted tube same edges in both original and crossed environments. Output density via union over finitely many lists, no independence for data assumed. 
- U_j diff lower charges last previous visit. Every earlier step saves ≥H1 q/2 ≫P_*q, so missing m slots pays √m P_* q errors. Full schedule with target b_l Q j/K gives drift −4B1 q bounded 3−5B1 for large K. 
- Runs cut exactly at consecutive box visits if changed lanes or left tube. Non-contact gaps have no changed edge. Extreme cost for short switch uses actual Q_{ms} in old linear bound, energy P_* Q_{ms}, time m+2<K^.75 ⇒ Q_ms/Q ≤CK^−rho/4. Long switch loses ≥cK^.75 B1q≫Q. Split run for neglected gaps if excursion far. End piece unknown height bounded via old test first with one compact endpoint. Errors B2 q=o(Q); applies arbitrary endpoints since visit required. 
- Compiled clean 8pp, viewed pp2,7. No exact agreement claimed.
979940
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:02:22</summary>

````text
<current_time_reminder>It is 2026-12-13 07:02:22 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:02:22</summary>

````text
<command_sessions>running 3635 | exited; poll to collect 8973 16363 66955</command_sessions>
````

</details>

*Tool call — 2026-12-13 07:02:24*

````text
exec
await eval(load("pollcert"))([8973,66955,16363,3635]);text(load("otszip"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"c3a7ad","wall_time_seconds":0.000006612,"exit_code":0,"original_token_count":288,"output":"Warning: truncated output (original token count: 288)\nTotal output lines: 18\n\nCalendar https://finney.calendar.eternitywall.com: Timestamped by transaction 02a3361d2e15b47b1fe385bfe02c44d139630de4a35eca72556363c05d8bc4ee; waiting for 6 confirmations\nCalendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction 32c6855a1caf9f59a22e9b23b3ec19496cd6529c510eb8031729e1b2d7e73272; waiting for 6 confirmations\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by tran…33 tokens truncated…e\n{\n \"checked_at_utc\": \"2026-12-13T07:02:18+00:00\",\n \"manifest_sha256\": \"77d2ff5663f53930eca99025b32c2cdbaffbc67eb03ae6e81bc982ad49337bd1\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
{"chunk_id":"1ce71c","wall_time_seconds":0.000007905,"exit_code":0,"original_token_count":269,"output":"Warning: truncated output (original token count: 269)\nTotal output lines: 18\n\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Timestamped by transaction 02a3361d2e15b47b1fe385bfe02c44d139630de4a35eca72556363c05d8bc4ee; waiting for 6 confirmations\nCalendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction 32c6855a1caf9f59a22e9b23b3ec19496cd6529c510eb8031729e1b2d7e73272; wait…14 tokens truncated…e\n{\n \"checked_at_utc\": \"2026-12-13T07:02:19+00:00\",\n \"manifest_sha256\": \"64ea32710f10c98ae85ba0e7794beeea5cc7a7d013cf29dc329361e98107f952\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
{"chunk_id":"ee3ca5","wall_time_seconds":0.000007034,"exit_code":0,"original_token_count":269,"output":"Warning: truncated output (original token count: 269)\nTotal output lines: 18\n\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction 32c6855a1caf9f59a22e9b23b3ec19496cd6529c510eb803172
… [2682 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:02:24</summary>

````text
<current_time_reminder>It is 2026-12-13 07:02:24 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:02:24</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 07:02:26*

````text
exec
await eval(load("ff"))("tail -17 research/GUIDE.md"); await eval(load("ep"))("cat channels.tex | head -118")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

[Response v1](archive/20261213T055914Z/response.tex) introduces condition (R) on the expected minimum over two groups of starts with arbitrary initial costs. Proposition 2.1 gives a sum over layers with an explicit terminal error. Assuming (R), Proposition 4.2 replaces individual gaps by independent Gaussian increments. This suffices for the variational formula of Profiles and leads to $C^{2,\gamma}$ shape regularity with positive curvature and two-sided $n^{1/3}$ bounds. Theorem A is conditional. This draft leaves (R) open.

## Counting possible approaches

[Portal v1](archive/20261213T062625Z/portal.tex) proposes a comparison at a fixed scale in a layered strip. Theorem A bounds moments of the number of boxes with the approach conditions **and** a local test $G_z$. The test has high probability for a given box in the product law. Its inclusion matters when considering many locations. The proof constructs a cheap segment that forces every competing pair to have a shared edge. It allows arbitrary separate prices at the two ends. Section 6 explains how to use the second moment for tests across nested scales.

## Estimates across layers

[Layers v1](archive/20261213T063442Z/layers.tex) supplies geometric estimates for the strip with directed transitions between successive layers. Theorem A bounds changes of the minimum cost when the endpoints move. Theorem B treats most radii around every possible cut site simultaneously. Proposition 5.1 gives the large-scale input for a tilted terminal. These proofs use the geometry of the intrinsic scales and do not assume the response estimate (R).

## Encounters at many scales

[Encounters v1](archive/20261213T064350Z/encounters.tex) combines the preceding two estimates and the arguments of Ties. An encounter has two near minimizers with disjoint prefixes and specified motion bounds. The expected number of fine locations admitting such an encounter grows more slowly than any fixed positive power. Theorem A bounds the expected number of locations where near minimizers of the same problem fail to intersect or to stay close at many scales. The test only uses paths satisfying the compactness condition of Section 1. Section 5 also treats a rare event that persists when a smaller cylinder is refreshed.

## The response and the first common cut

[Marks v1](archive/20261213T065129Z/marks.tex) compares two quantities associated to a layer and a transverse interval. One records the contribution to the change in expected minimum. The other records the first common cut of two selected paths. Theorem A gives the representation and total mass bounds, and Theorem B isolates the near minimizers that must be considered. Proposition 7.1 gives exact equality under stated matching conditions on the arrival and continuation values. Estimate (7.2) is still needed in this draft to deduce (R) of Response.

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmo
… [8259 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:02:26</summary>

````text
<current_time_reminder>It is 2026-12-13 07:02:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:02:32*

````text
exec
await eval(load("addreg"))("channels","Prescribing crossing costs along separated curves by local changes of weights",String.raw`## Prescribed crossing costs

[Channels v1](archive/20261213T065822Z/channels.tex) describes a random local change of weights with bounded density relative to the original law. It prescribes the crossing costs up to a small error along one or two separated curves. A walk that visits the changed boxes and competes with the prescribed cost has to follow a single curve. The targets may depend on the input. The test on the input and the conditional probability of success are part of Theorem A.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.8 seconds
Output:



48 versions, 17 batches, 43 direct confirmations
48 PDF and TeX pairs checked. 43 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
48 PDF and TeX pairs checked. 43 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M GUIDE.md
 M README.md
 M SHA256SUMS
 M archive/20261213T062625Z/report.json
 M archive/20261213T063442Z/report.json
 M archive/20261213T064350Z/report.json
 M archive/20261213T065129Z/report.json
 M index.json
?? archive/20261213T065822Z/

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:02:32</summary>

````text
<current_time_reminder>It is 2026-12-13 07:02:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:02:34*

````text
exec
await eval(load("ffpush"))("Add crossing cost construction and timestamp receipts")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.1 seconds
Output:

 research/archive/20261213T065822Z/channels.pdf     | Bin 0 -> 266512 bytes
 research/archive/20261213T065822Z/channels.pdf.ots | Bin 0 -> 875 bytes
 research/archive/20261213T065822Z/channels.tex     | 290 +++++++++++++++++++++
 research/archive/20261213T065822Z/channels.tex.ots | Bin 0 -> 840 bytes
 research/archive/20261213T065822Z/report.json      |  34 +++
 research/index.json                                |  28 +-
 15 files changed, 374 insertions(+), 14 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   79e6d2f..7e75dd2  HEAD -> main
7e75dd29787ee60cacb310a4b6402529aa7f18df
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:02:38</summary>

````text
<current_time_reminder>It is 2026-12-13 07:02:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:02:40*

````text
exec
await eval(load("ep"))("cat marks.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 10947)
Total output lines: 464

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.09in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[hypertexnames=false,colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={A comparison at the first common cut}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small A comparison at the first common cut}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\one}{\mathbf 1}
\newcommand{\diff}{\mathop{}\!{\rm d}}
\newcommand{\eps}{\varepsilon}
\newcommand{\sd}{\operatorname{sd}}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{cor}[prop]{Corollary}
\numberwithin{equation}{section}
\newcommand{\Lip}{\operatorname{Lip}}
\newcommand{\clip}{\operatorname{clip}}

\newcommand{\Bw}{\mathcal B}
\newcommand{\GG}{\mathcal G}
\newcommand{\HS}{\mathsf H}
\newcommand{\LK}{\mathsf K}
\newcommand{\DW}{\mathsf d}
\newcommand{\Var}{\operatorname{Var}}
\newcommand{\cost}{\operatorname{val}}
\newcommand{\sign}{\operatorname{sgn}}
\newcommand{\EE}{\mathcal E}
\newcommand{\RR}{\mathcal R}
\newcommand{\OO}{\mathcal O}
\newcommand{\ZZ}{\mathcal Z}
\newcommand{\LL}{\mathcal L}
\title{A comparison at the first common cut\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This paper localizes the response to a change in the distance between two groups of starts. We work with the independent layers of~\cite{resp} and its exact sum of comparisons with a terminal error. We give a signed quantity supported near competing paths and a second quantity supported at the first common cut of two optimal paths. The expected total mass in absolute value grows more slowly than any power of length. We show that both quantities can be restricted to locations satisfying geometric estimates at many radii. The paper concludes with a sufficient comparison between their laws for the curvature and fluctuation bounds of~\cite{resp}. That comparison is left open here. The proof uses the estimates proposed in the companion papers.

\section{Setting and notation}\label{intro}
Take independent nonnegative weights of common law~$\nu$ on the unoriented edges of the square lattice, and let~$m_*=\inf\operatorname{supp}\nu$. Assume
\begin{equation}\label{use}\tag{U}
 \E e^{b_*\tau_e}<\infty\quad\text{for some }b_*>0,\qquad
 \begin
… [37151 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:02:40</summary>

````text
<current_time_reminder>It is 2026-12-13 07:02:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:02:50*

````text
exec
await eval(load("ep"))("cat layers.tex | sed -n '53,380p'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

 \end{cases}
\end{equation}
The thresholds are for ordinary and oriented bond percolation. Write~$\mu$ for the time constant, set~$g(t)=\mu(1,t)$, fix~$|t|\le1$, and use
\[
 p=g'(t),\quad P(v)=v_2-tv_1,\quad \ell(v)=g(t)v_1+p P(v),\quad
 e(v)=g(t+v)-g(t)-pv .
\]
Thus a displacement with time component~$s>0$ and transverse component~$y$ has norm minus support
\[
 K(s,y)=s e(y/s).
\]
Here time means the first coordinate. Use the scales
\begin{equation}\label{scales}
 d_t(u)=\tfrac12(g(t+u)+g(t-u))-g(t),\qquad
 s d_t(Q_s^2/s)=Q_s>0,\qquad W_s=Q_s^2,\quad u_s=W_s/s .
\end{equation}
These conventions, including the use of strict convexity and differentiability from~\cite{use}, agree with~\cite{ties,portal}.

\paragraph{Layers.}
For a large integer~$k$ take
\[
 n=k^{20},\qquad L=k^{19},\qquad N_*=4 n^{1.01}.
\]
Divide the lattice into vertical strips of length~$L$ called layers. Omit vertical edges on their faces. Use separate copies of the layers, and zero-cost directed transitions at every joining column from the exit sites of a layer to the corresponding entrance sites of the next. Walks cross the layers in order with arbitrary motion inside each one. The ordinary edges can be traversed in either direction. A cut is at a joining column. Cutting a walk there means cutting at its transition. A walk between cuts uses the intervening layers only. In notation for sites at cuts we suppress the distinction between the copies, using the entrance site to go forward and the exit site to come from the past. For a walk~$\pi$ between vertices~$a,b$ put
\[
 A(\pi)=\sum_{e\in\pi}\tau_e-\ell(b-a),
\]
using physical displacements and counting multiplicities. Write~$S(a,b)$ for the minimum of~$A$ from~$a$ to~$b$ between cuts at distinct times in forward order. It is finite and attained almost surely by the usual bound on lengths of cheap simple paths, applied on the countable set of endpoint pairs. For pinned endpoints, slack is the excess of the reduced cost above~$S$.

\paragraph{Notation for constants.}
All bounds are uniform on the slope chart, with constants allowed to depend on~$\nu$. A polynomial in a specified variable will always have fixed finite degree. By a polylogarithmic bound we mean a bound of the form~$C(\log n)^C$. Overwhelming probability means a probability at least~$1-C_D n^{-D}$ for every fixed~$D>0$, with the bound in the event independent of~$D$. Rounding of sites is to nearest integers.

\subsection{Results}

Here are consequences of the more precise estimates below. For a cut site~$o$ put~$P_o(v)=P(v-o)$. Use the coordinates
\[
 \left(\frac{v_1-o_1}{r},\frac{P_o(v)}{W_r}\right)
\]
at length~$r$, and divide reduced costs by~$Q_r$. Call these the coordinates and costs at scale~$r$.

\begin{thm}\label{single}
At any fixed cut site~$o$ and fixed length~$L\le r\le N_*/100$, the following bounds hold with a random constant having a uniform stretched exponential tail. Fix~$B\ge2$ and use the square~$[
… [27923 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:02:50</summary>

````text
<current_time_reminder>It is 2026-12-13 07:02:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:03:01*

````text
exec
await eval(load("ep"))("sed -n '55,128p' encounters.tex; sed -n '380,470p' layers.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

  \nu(\{\tau_*\})<\vec p_c &\text{if }\tau_*>0 .
 \end{cases}
\end{equation}
The thresholds are for ordinary and oriented bond percolation. Write~$\mu$ for the time constant, set~$g(t)=\mu(1,t)$, fix~$|t|\le1$, and put
\[
 P(v)=v_2-tv_1,\qquad \ell(v)=g(t)v_1+g'(t)P(v).
\]
For a walk from~$x$ to~$y$ use the reduced cost
\[
 A(\pi)=\sum_{e\in\pi}\tau_e-\ell(y-x)
\]
with multiplicities in the sum. The estimates use the scales
\begin{equation}\label{scales}
 d_t(u)=\tfrac12(g(t+u)+g(t-u))-g(t),\qquad
 s d_t(Q_s^2/s)=Q_s>0,\qquad W_s=Q_s^2 .
\end{equation}
We use the strict convexity and differentiability result of~\cite{use}. Constants here are uniform in the indicated slopes.

\paragraph{Layers.}
Time is the first coordinate. Divide a vertical strip of length~$N$ into layers of integer length~$L$ dividing~$N$, omitting the vertical edges on each of their faces. Walks cross the layers in order with arbitrary motion inside each one. More precisely, use separate copies of the layers, and a directed transition of cost zero from each exit site to the identical entrance site of the next layer. All ordinary edges can be traversed in either direction. A walk can visit a face in its own layer more than once. We count common edges only among ordinary edges. Subwalks can begin and end at arbitrary sites in the appropriate layer copies. The reduced cost uses the physical displacement. All transitions have zero displacement.

Consider two problems~$J=1,2$ across the full strip, with values
\begin{equation}\label{cost}
 U_J=\inf_{\pi:a\to b}\{f_J(a)+A(\pi)+g_J(b)\},
\end{equation}
where~$a,b$ lie on the two outside faces. The initial and terminal functions~$f_J,g_J$ can be arbitrary real or~$+\infty$ prices. They are charged separately. We require the infima to be finite almost surely. We call a walk for problem~$J$ within~$v$ of its infimum a walk of slack~$v$. Cutting a walk at a layer boundary means cutting at its directed transition there. The two copies of a site at the cut have the same location and their connecting transition costs zero.


Here the prices are deterministic. For a cut site~$o$ write~$P_o(v)=P(v-o)$. Take
\[
 n=k^{20},\qquad L=k^{19},\qquad N\le3 n^{1.01}
\]
as in~\cite{layers}, for large integer~$k$. Use~$d=\lfloor W_L\rfloor$. The locations we count are the points~$o=(iL,jd)$ with integer~$i,j$ and~$|jd|\le n^3$. Fix~$0<\lambda_1<\lambda_2<1/20$, $0<\upsilon<\lambda_1/2$ and~$A_0\ge1$. Let
\begin{equation}\label{radii}
 \RR=\{2^a L: a\in\Z,\ n^{1-\lambda_2}\le 2^a L\le n^{1-\lambda_1}\},
 \qquad R_*=2 n^{1-\lambda_1+\upsilon}.
\end{equation}
Only locations at time distance at least~$R_*$ from the two ends are used. Set~$P_n^*=(\log n)^{A_0}$.

\paragraph{Encounters.}
Let~$\EE$ be the set of counted locations~$o$ admitting two walks, one for each problem, with all the following properties.
\begin{enumerate}
\item They have slack~$P_n^* Q_L$, and their prefixes through the cut at~$o_1$ have no
… [6321 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:03:01</summary>

````text
<current_time_reminder>It is 2026-12-13 07:03:01 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:03:26</summary>

**Checking alignment assignment**

**Checking forced-track bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:03:44</summary>

**Testing D^o alignment**

**Testing partial connectors**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:04:06</summary>

**Analyzing optimal prefix**

**Bounding central segment costs**

**Adding four-slice passing test**

</details>

#### Astra — 2026-12-13 07:04:11 UTC

[The crossing-cost draft is on `main`](https://github.com/scottnarmstrong/FPP-fluctuations/commit/7e75dd29787ee60cacb310a4b6402529aa7f18df). The archive now has 48 PDF versions. I verified Bitcoin proofs for 43, and the five newer submissions still have pending receipts. I’m checking a possible failure of the exchange argument where a path reaches a modified region from far outside the intended window.

*Tool call — 2026-12-13 07:04:13*

````text
exec
text([load("compileEP"),load("epedit"),load("epvis"),load("epfreeze"),load("ffile"),load("readEP")]);await eval(load("ep"))("cat checks/marks-check.md; sed -n '179,284p' channels.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

["async(name)=>await eval(load(\"ep\"))(\"mkdir -p checks/build && latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=checks/build \"+name+\".tex > checks/build/\"+name+\".compile 2>&1 && cp checks/build/\"+name+\".pdf ./ && pdfinfo \"+name+\".pdf | grep Pages; grep -niE '^!|overfull|underfull|warning|^l\\\\.' checks/build/\"+name+\".log | head -40\")","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}","async(n,pp)=>{for(let p of pp){await eval(load('ep'))(`pdftoppm -f ${p} -l ${p} -scale-to 930 -singlefile -png ${n}.pdf checks/build/${n}-${p}`);await eval(load('epview'))(n+'-'+p)}}","async (n,v)=>await eval(load(\"ep\"))(\"cp \"+n+\".tex checks/\"+n+\"-v\"+v+\".tex; sha256sum \"+n+\".{tex,pdf} > checks/\"+n+\"-v\"+v+\".sha256; python3 checks/inspect_growth.py checks/\"+n+\"-v\"+v+\".tex > checks/\"+n+\"-v\"+v+\".inventory; head -6 checks/\"+n+\"-v\"+v+\".inventory\")","async(file,data,how='>')=>{if(!/^[a-zA-Z0-9._\\/-]+$/.test(file))throw Error(file);await eval(load(\"ff\"))(\"cat \"+how+\" research/\"+file+\" <<'__DATA_END__'\\n\"+data.trimEnd().replaceAll(\"§\",\"`\")+\"\\n__DATA_END__\")}","async p=>(await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000})).output"]
2026-12-13 06:51 own review. X,Xabs,Y uses Response 2.1 telescoping, all at bounded lags, distant z clipped only in choice of coupling. Exact invariance and sufficient condition conditional. 
1. P+,P− charged prices fixed y,w options lower via relaxed translations (common q gauge residual ≤δd). Upper via first layer of continuation and motion. Strict success opposing labels in no-gain alternative require two nearby predecessors, else translated crossing transfers with identical costs. z and z+1 realized by repairing both neighboring layers; strict labels at cut ⇒ disjoint prefixes via exchange. 
2. Global near test via ordinary Ties even for shrinking end margins: H=n^h, M=H^40, H chosen tiny after e and probability parameters, s≈N/M; large costs and heights controlled first. Late comparison uses union of prices normalized, Δ centered via Profiles increments. 
3. Early margin excludes first n^(1-h/16); late Ties cost small, terminal fewer layers summation directly. Earlier late region use Encounters rare corollary with available total margin n^(.95+tiny), interior encounters with disjoint old prefixes survive at least N/3. Central competing path global aperture exclusion via same corollary, remote alternative avoids child cylinder by overwhelming old speed and survives untouched with enlarged slack ≤n^−.001Q_N. Width ratio and choices of h,zeta,a checked. 
4. Corrected optional walks keep height before i jump via one-layer repair, restored slack polylog Q_L, during ch
… [11138 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:04:13</summary>

````text
<current_time_reminder>It is 2026-12-13 07:04:13 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:04:39</summary>

**Analyzing prefix splicing**

**Choosing quantitative parameters**

**Deriving old motion bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:04:58</summary>

**Setting trial constants**

**Proving shifted-core transfer**

**Bridging core endpoints**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:05:18</summary>

**Appending old path continuation**

**Defining conditional projections a.s.**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:05:38</summary>

**Defining exterior agreement event**

**Defining finite-menu coupling**

</details>

*Tool call — 2026-12-13 07:06:31*

````text
exec
await eval(load("epfile"))("checks/merging.md",String.raw`
07:07 refined construction after compaction. 
- Work at pair (o,o') of cut origins, scale r, normalized coords u,y. Mask swaps all primary, secondary, auxiliary edges with midpoint in |u|≤1, |y|≤D. Hole |u|≤h, |y|≤D, h dyadic small, exterior everything else incl far sides. Slices [1,2], [.5,1] and reverses outside hole. Scaled costs everywhere. Energies A fixed before D: old and hybrid systems in each shell I length s hold Z_I≤A d(s,r)^λ, also optional shifted layer variants in [0,L]. End-caps from arbitrary compact vertices in original by Layers. Old tilted terminal near paths slack ≤Q_r and a bounded scaled y=R at u=0 stay bounded in |u|≤9, all subpiece costs bounded, Hölder small movement, deterministic from Z and overwhelming global estimates via Layers §4.4 and Prop5.1, allowing that slack costs b/Q_l bounded at lengths l≥c r (2 propagation arguments). Retain Encounters tests twice, first coarse τ=1/16 with slack ξ after D0 fixed, second diameter τ=b/10 slack ξ' after matching window b small fixed. 
- Witnesses π_A and π_B disjoint before time 0. Take c=actual A suffix at 0; B suffix differs by o(1) via kernel continuity to .5; A,B old gates separated and ordered at −2, −.5. Otherwise can exchange prefixes (nearby at cut via endpoint bound) contradict two near minimizers of same problem disjoint on a later band to 0 via Encounters. Same issue gives wrong-class gap when approaching A or B. Normalize arrivals subtract M_J−c and continuations subtract c. Use offsets −x_l^outer(−2),x_l^donor(−.5) on incoming 2 lanes, seam −1,+1. Outgoing single A seam 0, offsets z^donor(.5),−z^outer(2). x,z actual normalized prefix/suffix on witnesses so bounded. Subtract deterministic sums −ΣS independent of assignment. 
- Upper competitor through prescribed y≤b at either cut ±h using anchors minus half to −h along π_J, then +h to .5 along π_A, use endpoint Hölder at y as well as tiny changes at 0, lower old missed parts ≥−o by Layers L1. Through hole equal y costs o. 
- Crude lower via first and last visit to changed boxes or central mask (incl possible displacement influence extra d around its edges). Between hits in same interval use Channels b. Outside lower old price attach first/last to original witnesses at ±3 via old cap. Untouched gaps between compact ends in base hybrid controls, optional jump harmless. If none, ordinary old cost bound or Marks Lemma3.1 for optional. Thus any competitor within 1 has all four forced intervals hit and each first-to-last part within H of −S. All track choices aligned across seams by gaps using old short-cost bound and compactness. H may depend on D, choose it after. 
- **Avoid remote start issue by using only parts from first-to-last box touch.** In outermost incoming track first hit v at u≈−2 on lane l. Prefix to v old, connect v via layer end cap and kernel to old π_l(−1.5); old cost of new connector ≤π_l(−2→−1.5)+o as v approaches gate by Hölder (incl old movement and lower missed parts ≥−o). Thus lower prefix price ≥x_l^outer(−2)−o AND extra ξ/2 if l≠J because resulting competitor would contradict Encounters intersection with π_J on [−1.25,−1]. Outgoing analogous uses π_A with common terminal. 
- Core (−.5,.5) budget bounded independently D since forced all four, ends and all gaps have compact anchors and Z≤A ⇒ fixed compact and Hölder. Choose D enormous *before* H, S, h, ε. Transfer core into old donor at exact anchors with o change upwards, preserving bands [−.35,−.2],[.2,.35]. End adjustment by dropping short tails outside and kernel continuity over fixed lengths. Hole ±h traversed with nearly equal endpoint coordinates by motion, replace in original donor via equal-y cost o and adjust using kernel continuity up to +.125. Attach donor π_l prefix and π_A suffix, original lower cost gives global lower new ≥M_J^outer−ΣS+extra wrong lane−o. Choosing D0 after compact bounds independent of τ, b (old assembled competitors with slack ≤1 anchored compact at 0 automatically compact across [−8,8]). 
- For y≤b old donor window and every assignment new prefix minimum to y, likewise new suffix from y, apply upper competitors at y and lower transfer to get slack ≤C b^α+o≤ξ. Thus each new prefix and every old donor optimal prefix intersect in unchanged fixed negative band, suffix analogous positive band. Tails toward window inside unchanged cylinder width D, splice lexicographic optimizers gives exact additive differences on entire windows. For new global near-optimal optional and ordinary, use ξ' and second diameter b/10 to force old transferred at 0 close to old witnesses. Thus at ±h within b by motion (transferred agrees −h, and +h close). Applies every completion in hole passing Z and variants. 
- Flags avoid measurability difficulties via conditional probability: A_j all central shells |u|≤h, old + all patterns current and smaller masks, each Z_I bound incl optional. G_j=A_j and exterior test conditional probability ZERO of failure in any pairing WITH A_j, for needed windows for all near paths, matching arrays, |Δ changes|≤C Q_r. Invariant under current (toggle) and deeper (interior + A invariant). L_j=A_j and exterior conditions Z bound outside, plus conditional probability ≥p over *uniform finite list of all menu drawings* of new G_j exterior, new vs old same-copy array agreement and all earlier A affected slices pass before/after. Exterior measurable; no dependence on earlier A except affected slices. For every good old encounter, deterministic argument with arbitrary completion forces G_j exterior and this agreement. Probability p via Channel finite lists & passing tests + earlier slices safeguard. For general actual L_j with old mass near paths at 0 by Marks and typical global estimates, old confinement in window guaranteed by Z, motion. Thus L_j editing preserves actual marks by Prop7.1. Earlier L,G unchanged thanks to A invariant for affected slices. Use b^T geometric counting and sparse random l
… [218 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:06:31</summary>

````text
<current_time_reminder>It is 2026-12-13 07:06:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:06:46</summary>

**Defining completed environment A_j**

</details>

#### Astra — 2026-12-13 07:06:49 UTC

I found a way to handle distant approaches. I can charge the path only from its first visit to a modified box, then compare its earlier cost with an original path by joining them farther ahead. I’ll write out the proof, including why the two incoming paths have to use their assigned crossings.

*Tool call — 2026-12-13 07:07:00*

````text
exec
let s=await eval(load("readEP"))("channels.tex")
s=s.slice(0,s.indexOf("\\title{")).replaceAll("Prescribing crossing costs","Matching arrival values")+String.raw`\newcommand{\Lamb}{\Lambda}
\newcommand{\ov}{\overline}
\newcommand{\area}{\mathcal D}
\newcommand{\XX}{\mathcal X}
\newcommand{\pair}{\mathcal P}
\title{Matching arrival values around two encounters\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent We consider two samples in layered strips. In each, paths from two groups of starts approach one another near a specified site. We give a change of weights in four intervals around each site. After this change the central regions can be interchanged, preserving the local quantities of~\cite{marks}. The change is made using information in the whole sample. The conclusion about interchange holds even with further changes in a smaller region, subject to bounds on the costs there. We prove exact identities for differences of arrival values, including the secondary costs used in the presence of ties. The proof uses the proposed estimates of the companion papers, in particular~\cite{layers,enc,marks,chan}. This paper concerns one radius. A separate argument is needed to show that an interchange is available with sufficiently high probability under the original laws.

\section{Setting}\label{intro}
`+s.slice(s.indexOf("On the unoriented edges"),s.indexOf("Take a large integer"))
await eval(load("epfile"))('gates.tex',s.trimEnd(),'>')
store("gtn",`async(data)=>await eval(load("epfile"))("gates.tex",data)`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:07:01</summary>

````text
<current_time_reminder>It is 2026-12-13 07:07:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:07:50*

````text
exec
await eval(load("gtn"))(String.raw`
\subsection{Two samples}

Use the data of~\cite[Sections~1--2]{marks}. We recall what we need. For a large integer~$k$ put
\[
 n=k^{20},\qquad L=k^{19},\qquad d=\lfloor W_L\rfloor,\qquad
 N=mL,\qquad n^{1+\zeta}\le N\le 3 n^{1+\zeta}.
\]
Take~$0<h_0<10^{-4}$ as there, $\zeta=h_0/100$, $0<a<\zeta/100$, and a tilt~$q$ with~$|q-p|\le 1/Q_n$ and~$q=g'(t')$ for~$|t'|\le1$. In each sample there are two problems~$J=A,B$. Use separate initial prices~$f_J(y)+(q-p)y$ and common terminal price~$-(q-p)y$ at height~$y$. The initial prices are finite on nonempty subsets of~$[-n^a W_n,n^a W_n]\cap\Z$ with all starts of~$A$ below those of~$B$ and a gap of at least~$n^{-a}W_n$. Use infinite initial prices elsewhere. Add these prices to the reduced cost~$A(\pi)$, using the letter~$A$ with an argument for costs.

Write~$D^J$ for the minimum arrival values, including initial price, and~$H$ for the minimum continuation values including terminal price. Write~$M_J$ for the full minimum and~$\Delta=M_A-M_B$. Ordinary edges have additional independent continuous secondary costs uniform on~$[1,2]$, with no secondary prices. Use lexicographic minimization when specifying both coordinates of a value. Conditions on sizes and slacks always concern primary costs. Initial sets, prices, $N$ and~$q$ may differ in the two samples. The same~$n,t$ are used throughout.

In each sample specify one site
\[
 o=(iL,jd),\qquad n^{1-h_0/16}\le iL<N/2,\qquad |jd|\le n^3/2 .
\]
An \emph{option} is one of the following choices from~\cite{marks}, made without any restriction by class labels.
\begin{enumerate}
\item Keep the ordinary walks.
\item Allow a downward displacement of~$d$ at cut~$i+1$.
\item Allow a downward displacement of~$d$ at cut~$i$, and use the modified layer between cuts~$i,i+1$ with any integer cutoff~$z\in[jd,(j+1)d)$. Translate down by~$d$ the edges of this layer with midpoint~$v$ satisfying~$P(v-o)\le z-jd+1/2$. Keep the other edges and fill the gap from an auxiliary independent field.
\end{enumerate}
In the third choice one can also omit the displacement while using the modified layer. The displacement itself has zero cost. Use the same auxiliary field for every cutoff. We need the following class of walks, with~$B_0$ as in~\cite{marks},
\begin{equation}\label{short}
 \text{any option for }J,\qquad
 \text{priced cost at most }M_J+4 b_L,\qquad b_L=(\log n)^{B_0}Q_L .
\end{equation}
The comparison level~$M_J$ is always ordinary in the environment in question.

\paragraph{Coordinates.}
Use a common radius
\begin{equation}\label{radii}
 r=2^j L\in[n^{1-h_0/4},n^{1-h_0/8}]
\end{equation}
with an integer exponent independent of the index in~$o$. Identify the two samples by integer translation sending one specified site to the other. From now on use coordinates
\[
 u=(v_1-o_1)/r,\qquad y=P(v-o)/W_r .
\]
A height on a cut is given in these coordinates unless otherwise indicated. \emph{All primary costs and prices below, including~$M_J,D^J,H,\Delta$, are divided by~$Q_r$}, except when physical units are explicit. Use a smaller fixed dyadic number~$h=2^{-l}<1/16$, a large number~$D$, and windows
\begin{equation}\label{win}
 \mathcal W_\pm=\{u=\pm h,\ |y|\le b\},\qquad 0<b<1/4 .
\end{equation}
All fixed dyadic times in this proof are cuts for sufficiently large~$n$. A site specified by a real transverse coordinate uses nearest-integer rounding in physical units.

\paragraph{Assignments.}
Use indices~$e,f\in\{1,2\}$. In assignment~$(e,f)$ keep sample~$e$ with its problems, taking from sample~$f$ the weights with midpoint in
\[
 \mathcal C=\{|u|\le1,\ |y|\le D\}.
\]
This includes primary, secondary and auxiliary weights. No midpoint ambiguity at a time boundary occurs since vertical edges there have been omitted. The \emph{hole} is~$\mathcal H=\mathcal C\cap\{|u|\le h\}$. We allow replacement of the data in the two holes before making the assignments. Such replacements will be called completions. Precise energy conditions on these completions are given below. The entire two original samples are available in making an initial change of weights, which is outside the holes.

\subsection{What has to agree}

For an assignment~$(e,f)$ made after the change, require the following two properties.
\begin{enumerate}
\item[(i)] All walks in~\eqref{short} visit~$\mathcal W_-,\mathcal W_+$ at their transitions and stay in~$|y|<D/2$ between them. The primary minima in this assignment satisfy
\begin{equation}\label{drop}
 |M_J^{ef}-(M_J^e-S_*)|\le 1
\end{equation}
for a common~$S_*$, using the original values on the right, before any changes or completions.
\item[(ii)] On~$\mathcal W_-$ the function~$D^J$ equals the original one of~$f$ plus a constant, for each~$J$ separately. On~$\mathcal W_+$ the function~$H$ equals the original one of~$f$ plus a constant. These equalities hold also for lexicographic values, with additional secondary constants.
\end{enumerate}
The arrays in (ii) do not use weights in the time interval between the two windows. For the assignments with the same second index the fields there agree within~$|y|\le D$, including any completion. For the optional changes of a layer this gives agreement on walks staying in~$|y|<D/2$ since~$d/W_r=o(1)$. Thus (i)--(ii) give the conditions of~\cite[Proposition~7.1]{marks} for comparing such assignments. Formula~\eqref{drop} also bounds the change in~$\Delta$ at fixed first index by four in scaled units.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:07:50</summary>

````text
<current_time_reminder>It is 2026-12-13 07:07:50 UTC.</current_time_reminder>
````

</details>


---

[index](README.md) · [previous](part-005.md) · [next](part-007.md)
