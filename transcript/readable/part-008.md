# Astra session, part 8 of 15 (2026-12-13 08:38:07 – 2026-12-13 10:22:15 UTC)

[index](README.md) · [previous](part-007.md) · [next](part-009.md)

*Tool call — 2026-12-13 08:38:07*

````text
exec
await eval(load("tx"))("balance",String.raw`
\subsection{The cost at equal centers}\label{u:central}

Fix the penalty parameters and a limit of~$U_N$ with~$N/(\Lambda n)\to h>0$. Write the limit as~$H(b-a)$. We claim that
\begin{equation}\label{u:value}
 H(0)\le 2\lambda_\infty\,.
\end{equation}
We will use long paths to bound this one value. The rest of the function can remain unknown.

Let~$k$ be a fixed integer with~$kh\ge2$. Consider the free cost from zero to the site at longitudinal coordinate~$l=k N$ with height nearest to~$t kN/\Lambda$. Subtract~$\zeta$ on this displacement and divide by~$Q$, denoting the result by~$Y_k$. By~\eqref{u:pair} in the original coordinates and boundedness of~$x$ on the present sequence,
\begin{equation}\label{u:sublinear}
 \limsup_{n\to\infty}\E Y_k\le C(kh)^\gamma\,,
\end{equation}
with uniform integrability at each fixed~$k$. The rounding error from the exact central direction is~$O(1/Q)$. The transverse coordinates at cuts between the two longitudinal faces of a free geodesic are tight by Lemma~\ref{u:local} and its consequence for visits.

Cut at successive first hits of the~$k-1$ intermediate faces. Write~$X_j$ for the adapted transverse coordinate on the~$j$th face, including~$X_0=0$ and~$X_k=o(1)$. By~\eqref{u:trim} with penalty centers at the actual cut positions, the reduced cost of each resulting piece is bounded below by
\begin{equation*}
 U_N^{(j)}(X_{j-1},X_j)-2\lambda_N-o_\PP(1)\,.
\end{equation*}
Here the penalty functionals of the~$k$ strips have the law of~$U_N$ up to a common translation in the two arguments of size~$O(1/w')$ from the grid phase. This follows by translation by the integer part of the reference height at the left of each strip. They converge locally uniformly in probability to the same deterministic function of the difference. Since the cut positions are tight, convexity gives
\begin{align*}
 Y_k&\ge \sum_{j=1}^k H(X_j-X_{j-1})-2k\lambda_\infty-o_\PP(1)\\
    &\ge k H(X_k/k)-2k\lambda_\infty-o_\PP(1)\,.
\end{align*}
Using uniform integrability,~\eqref{u:sublinear} implies~$k(H(0)-2\lambda_\infty)\le C(kh)^\gamma$. This proves~\eqref{u:value} on letting~$k$ tend to infinity.

\subsection{Return to the prescribed endpoints}

\begin{proof}[Proof of Theorem~\ref{u:upper}]
First suppose~$Q/w\to0$. Use the penalties~\eqref{u:sympen}. Put two cuts at longitudinal distances~$s=\lfloor\tau\Lambda n\rfloor$ from either end of the chord for small fixed~$\tau>0$. The full longitudinal length~$\Lambda n$ is integral since~$(n,nt)$ is a lattice vector. Apply~\eqref{u:penmin} in the middle strip with~$N=\Lambda n-2s$ and the two centers on the reference chord. Rounding the initial reference height has only the~$O(1/w')$ common translation effect above. From tightness and~\eqref{u:value}, at fixed~$M,\lambda,\tau$ the reduced crossing cost between the selected endpoints is at most~$2M\lambda+o_\PP(1)$ in the sense that the positive part of its excess tends to zero in probability. This follows by taking a subsequence for any alleged violation and using Proposition~\ref{u:det}.

Fix a small probability tolerance~$\epsilon_0>0$. By~\eqref{u:collapse}, for any fixed~$\tau$ we may take~$M$ sufficiently large and then~$\lambda$ sufficiently small so both endpoints are within transverse distance~$c\theta\tau$ of the reference chord in scaled units with probability at least~$1-\epsilon_0$ for large~$n$. Here~$\theta$ is fixed as in Lemma~\ref{u:connect} and~$c$ sufficiently small. The quantity~$2M\lambda$ can be made arbitrarily small. Connect these endpoints to the original ones by two free paths. Since~$w'/n$ is bounded, the change to the original time coordinate shifts each point by at most~$C c\theta\tau$. Both selected endpoints therefore lie in the squares of Lemma~\ref{u:connect} with~$a=s/(\Lambda n)$. The lemma bounds the sum of their reduced connection costs by
\begin{equation*}
 C\theta\tau+C\tau^\rho\Psi(v_0/x)
\end{equation*}
outside probability~$C e^{-v_0}$. Take~$v_0$ large in terms of~$\epsilon_0$ and~$\tau$ sufficiently small before fixing~$M,\lambda$ as above. The linear subtractions telescope. Thus
\begin{equation}\label{u:posvanish}
 Q^{-1}(T_{n,t}-ng(t))_+\longrightarrow0
 \qquad\text{in probability}\,.
\end{equation}

Now suppose~$Q/w\to d_*>0$. Use the full ordinary strip with~$N=n$ and the penalties~\eqref{u:asympen}. At fixed~$\lambda,\delta$, every subsequential limit of~$U_n(0,0)$ is at most~$2\lambda_\infty$ by~\eqref{u:value}. For minimizing~$X,Y$ connect the original endpoints by free paths on the two ends of the route, with vertical displacements~$wX,-wY$. On bounded windows the two free costs are at most~$\mv w(|X|+|Y|)+o_\PP(Q)$ in sum, uniformly by Proposition~\ref{b:ordinary} since~$w=O(Q)$ and~$Q\ge c n^\rho$. Thus the reduced costs of these connections are at most
\begin{equation*}
 \varphi_1(X)+\varphi_2(Y)+(\delta w/Q)(|X|+|Y|)+o_\PP(1)\,.
\end{equation*}
The two endpoint positions are bounded in probability uniformly as~$\lambda,\delta$ decrease, with~$n$ tending to infinity first, by the proof of Lemma~\ref{u:tight}. For any probability tolerance choose a fixed window giving that tolerance, then~$\delta$ small and~$\lambda$ small. The bound~\eqref{u:posvanish} follows again.

In both cases the signed quantities before taking the positive part in~\eqref{u:posvanish} are uniformly integrable by~\eqref{u:trial} and~\eqref{u:ampl}. They have nonnegative expectation by subadditivity. Consequently they tend to zero in~$L^1$. This contradicts~\eqref{u:fail} for bounded~$x$, the only remaining case by Lemma~\ref{u:bounded}. Thus~$A(s)$ is bounded, proving the theorem.
\end{proof}
`)
await eval(load("build"))(load("b1"));await eval(load("checkbk"))("upper trials balance")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.9 seconds
Output:


test words 15655 lines 1491 labels 158
unused 49 b:D, b:heavysec, b:strictest, basics, c:J, c:contact, c:def, c:flat, c:int, c:integration, c:move, c:regular, c:top, d:gain, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, r:finite, r:one, r:rate, th:bm, th:coll, th:main, th:tails, th:wander, u:Z, u:adapt, u:avg, u:bal, u:cell, u:central, u:comp, u:dd, u:grow, u:large, u:orient, u:pen, u:record, u:scales, u:shift, u:short, u:sym, u:width
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
Output written on test.pdf (36 pages, 511801 bytes).
Pages:           36
File size:       511801 bytes

shape: 9 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 3 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:38:10</summary>

````text
<current_time_reminder>It is 2026-12-13 08:38:10 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:38:17 UTC

The upper-bound proof is now in the manuscript. Reversing the strip gives a shorter argument than the earlier draft used. The identities from the two ends add to a negative square, forcing the two penalty derivatives to cancel. I’m now writing out how that estimate gives the first regularity bound on the shape.

*Tool call — 2026-12-13 08:38:56*

````text
exec
await eval(load("tx"))("firstsmooth",String.raw`\section{The upper bound rules out corners}\label{u:smooth}

Theorem~\ref{u:upper} has a geometric consequence. A sharply bending shape gives a small bound for the fluctuations and confines the path to a narrow strip. But then the passage time depends substantially on a small set of edges, which gives a lower bound for its variance. Comparing the two bounds limits the second differences of the shape.

\begin{theorem}\label{u:regshape}
Under~\eqref{U}, for each~$0<\rho<1/3$,
\begin{equation}\label{u:forces}
 n\le C R(n,t)B(n,t)^3\qquad (n\ge1,\ |t|\le1)\,.
\end{equation}
For each~$0<\epsilon<1/2$ we have
\begin{equation}\label{u:smoothness}
 \dd_t(u)\le C_\epsilon u^{3/2-\epsilon}
 \qquad(|t|\le1,\ 0<u\le1)\,.
\end{equation}
In particular the norm on the Euclidean unit circle is of class~$C^{1,1/2-\epsilon}$.
\end{theorem}

\begin{proof}
\step{Localization at the scale of the upper bound}
Take the endpoints zero and~$(n,[nt])$ with any real~$|t|\le1$. Set
\begin{equation*}
 Q=B(n,t)\,,\qquad n\dd_t(w/n)=Q\,,\qquad R=R(n,t)\,.
\end{equation*}
Since~$Q\ge R$, convexity and~\eqref{u:R} give
\begin{equation}\label{u:wactual}
 c Q\le w\le R Q\le Q^2\,,\qquad
 c n^\rho\le Q\le C\sqrt n\,.
\end{equation}
Indeed dilate the argument~$R^2/n$ by~$Q/R$. By Theorem~\ref{u:upper}, $\sd T_{n,t}\le C Q$.

We may repeat the pair and cell bounds~\eqref{u:pair}, \eqref{u:cap} and~\eqref{u:extend} with~$x=1$ and~$Z=1$. The proof uses the boundedness of~$A(s)$ now established, so~\eqref{u:reg} holds with a fixed constant in place of~$A$. In~\eqref{u:factor} we use~$\sqrt w\le Q$, and the errors at rounded endpoints use~$1/Q\le C n^{-\rho}$. Choose~$p$ by~\eqref{u:width} and the faces by~\eqref{u:orient}, using~$\sigma=0$ if~$|p|\le7\mu(e_2)/8$ and~$\sigma=\sign t$ otherwise. Then~\eqref{u:strict} holds with uniform constants. Thus Lemma~\ref{u:local} applies directly. Its proof only uses these bounds, $w=O(n)$ and~\eqref{u:coerc}.

Here the two endpoints have bounded transverse coordinates and their reduced free cost is bounded in probability by~\eqref{u:tail}. Consequently, with probability at least~$3/4$, every minimizing path has every vertex between the two faces in
\begin{equation}\label{u:tube}
 \{(l,j):0\le l\le n+\sigma[nt]\,,\ |j-tl/\Lambda|\le C_0 w\}
\end{equation}
for a fixed large~$C_0$ and all sufficiently large~$n$. The longitudinal length of this region is between~$n$ and~$2n$.

\step{A variance lower bound}
Fix a measurable choice~$\pi$ of geodesic. Take its portion from the last visit to~$l=\lfloor n/4\rfloor$ before its first visit to~$l=\lfloor3n/4\rfloor$, to that latter visit. With probability at least~$1/2$ this portion lies in~\eqref{u:tube} and contains at least~$c n$ heavy edges. Indeed if its endpoints are~$u_1,u_2$ the number of such edges is at least~$T^+(u_1,u_2)-T(u_1,u_2)$ by Lemma~\ref{b:strict}. Their Euclidean separation is at least~$c n$. By~\eqref{b:strictest} and Proposition~\ref{b:ordinary} for both laws, with probability tending to one the difference is at least~$c n$ simultaneously for every possible pair of these endpoints in~\eqref{u:tube}.

For each edge~$e$,
\begin{equation}\label{u:cov}
 \Cov(T_{n,t},\one_{\{\tau_e\ge v_*\}})
 \ge c\PP(e\in\pi,\ \tau_e\ge v_*)\,.
\end{equation}
Indeed condition on all other weights and use the two-sample covariance identity in this coordinate. The products of differences are nonnegative. On the event on the right, if the second weight is at most~$(\Tmin+v_*)/2$, the passage time decreases by at least~$(v_*-\Tmin)/2$ by testing~$\pi$. This proves the bound. Sum over the at most~$C n w$ edges in~\eqref{u:tube}. By Cauchy--Schwarz and independence of their indicators,
\begin{equation*}
 c n\le C\sqrt{n w}\,\sd T_{n,t}\le C\sqrt{n w}\,Q\,.
\end{equation*}
Thus~$n\le C w Q^2\le C R Q^3$ as claimed.

\step{Inverting the scale equation}
By~\eqref{u:Rbound}, \eqref{u:forces} implies
\begin{equation*}
 R(n,t)\ge c n^\beta\,,\qquad \beta=\frac{1-3\rho}{4-6\rho}\,.
\end{equation*}
This passes to real lengths by~\eqref{u:timeR}. If~$\dd_t(u)>0$ take~$s=u/\dd_t(u)^2$, tending to infinity uniformly as~$u\downarrow0$ by the Lipschitz bound on~$g$. By~\eqref{u:R}, $R(s,t)=u/\dd_t(u)$, so
\begin{equation*}
 \dd_t(u)\le C u^{(1-\beta)/(1-2\beta)}= C u^{3/2-3\rho/2}\,.
\end{equation*}
This inequality includes the case~$\dd_t(u)=0$. Take~$\rho=2\epsilon/3$ and enlarge the constant for all~$u\le1$ to get~\eqref{u:smoothness}.

Finally the difference of the right and left secants of length~$u$ at~$t$ is~$2\dd_t(u)/u$, so~$g$ is differentiable. At~$t$ and~$t+u$ in~$[-1,1]$ the common secant lies between the two derivatives. The difference between each derivative and that secant is bounded by the difference of the right and left secants at its point. This gives the claimed H\"older bound in the slope charts, which cover the unit circle after lattice symmetries.
\end{proof}

For the next argument we use only the exponent~$1/4$ on the first derivative. Write
\begin{equation}\label{u:gradmu}
 \zeta(e)=\nabla\mu(e)\quad (e\ne0)\,,\qquad
 p=g'(t)\,,\qquad \ell_t(v)=g(t)v_1+p(v_2-tv_1)\,.
\end{equation}
Thus~$\ell_t$ is the supporting form~$\zeta(1,t)$ acting on~$v$. From here on~$p$ denotes this derivative whenever~$t$ is fixed, replacing the symmetric secant of~\eqref{u:width}. Unless stated otherwise we return to ordinary strips, with~$\mv=\mu(e_2)$. Uniformly for~$|t|\le1$,
\begin{equation}\label{u:vert}
 |g'(t)|\le \mv-4\kappa
\end{equation}
for some~$\kappa>0$. Indeed differentiability at the coordinate axes implies~$\mu(1,1)<2\mv$, since equality would give the support~$(\mv,\mv)$ at~$e_1$ as well as~$(\mv,0)$. By symmetry~$g'(1)=\mu(1,1)/2$. Use monotonicity and reflection.
`,">")
await eval(load("build"))(load("b1")+" firstsmooth")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.8 seconds
Output:


test words 16321 lines 1568 labels 167
unused 52 b:D, b:heavysec, basics, c:J, c:contact, c:def, c:flat, c:int, c:integration, c:move, c:regular, c:top, d:gain, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, r:finite, r:one, r:rate, th:bm, th:coll, th:main, th:tails, th:wander, u:Z, u:adapt, u:avg, u:bal, u:cell, u:central, u:comp, u:cov, u:dd, u:gradmu, u:grow, u:large, u:pen, u:record, u:regshape, u:scales, u:shift, u:short, u:smooth, u:sym, u:vert, u:wactual
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
Output written on test.pdf (38 pages, 523970 bytes).
Pages:           38
File size:       523970 bytes

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:39:00</summary>

````text
<current_time_reminder>It is 2026-12-13 08:39:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:39:03*

````text
exec
await eval(load("b"))("nl -ba ../../power.tex | sed -n '220,484p'",7332)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 8330)
Total output lines: 265

   220	\section{Direction control at a contact}\label{geometry}
   221	
   222	\subsection{Local estimates}
   223	For large dyadic~$r$, a vertex~$x$, and~$r^{-1/10}\le\delta\le\delta_0$ with~$\delta_0$ a sufficiently small fixed constant, we may require the following tests within distance~$r$ of~$x$.
   224	\begin{enumerate}
   225	\item All free distances between these vertices differ from the norm by at most~$C\delta r$. In particular this gives the lower bound in the strip.
   226	\item In the strip, all pairs~$u,v$ in the ball have prescribed connections of length in edges~$\le C(|v-u|+1)$ and cost at most~$C(|v-u|+\delta r)$. These can use monotone coordinate steps except for bounded adjustments at the faces. If~$n\ge10\delta r$, then~$|d(u,v)-\mu(v-u)|\le C\delta r$.
   227	\end{enumerate}
   228	Use maximum norm balls for the tests, allowing Euclidean balls inside them. Include the coarse tests for~\eqref{erase}. The failure event is determined inside the square of radius~$C_*r$, and its probability is at most
   229	\begin{equation}\label{failprob}
   230	 C\exp(-c_1\delta^4 r).
   231	\end{equation}
   232	Indeed, for free costs use~\eqref{basic}, testing in the enlarged square and excluding low-cost paths to its boundary by the length bound. The free bounds may be imposed on a square of twice the radius. To get the strip comparison move the endpoints inward by at most~$2\delta r+2$ to have distance at least~$\delta r$ from both faces. Cut the chord into at most~$C/\delta$ steps of length at most~$c_2\delta r$ and round the vertices. Use the same free estimates on these steps with errors~$\delta^2 r$. Their geodesics stay off the faces by the length bound for~$c_2$ small and then~$\delta_0$ small. The failure probability has the form~\eqref{failprob} even after the polynomial union bounds. Add the prescribed short connections and the~$O(1/\delta)$ norm rounding cost. The tests certify the assertions simultaneously, including the free upper bounds in the plane if off-strip edges are needed.
   233	
   234	Suppose~$\cts_a$ holds. Put~$b=a/10$ and use
   235	\[
   236	 \delta_r=(\log r)^{-b}
   237	\]
   238	in the tests, starting at sufficiently large radii. Call a vertex regular from~$l$ if it passes the tests at every dyadic radius~$r\ge l$. For large~$l$ and every fixed~$C_0$,
   239	\begin{equation}\label{bad}
   240	 \int_\R\sum_x\PP(E_x(C_0 l,c),\ x\text{ is not regular from }l)\,\diff c
   241	 \le C\exp\!\left(-\frac{c_1 l}{(\log l)^{4b}}\right).
   242	\end{equation}
   243	To see this, choose a dyadic~$l_1$ between~$(1+C_0)l$ and~$2(1+C_0)l$. For failures at or above~$l_1$ use~\eqref{erase} at the largest failing radius, almost surely finite at every vertex. For the other failures erase their union at~$l_1$. Since~$4b<a$, \eqref{failprob} absorbs the majorant in~$\cts_a$. The same argument for a local s
… [26478 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:39:03</summary>

````text
<current_time_reminder>It is 2026-12-13 08:39:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:39:09*

````text
exec
await eval(load("b"))("sed -n '359,389p;484,664p' ../../power.tex; cat ../power-check.md",6000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\subsection{The cost of transferring a route}

Let~$U=\min(F_i(y_0),F_j(y_0)+c)$, with the arrival times and types defined above. Explore in order of increasing arrival~$D$, reading the weight on an edge when its first endpoint is finalized. Use a fixed order in ties. For edges first reached by~$A$ send the weight to the edge translated down by~$m$ units and for edges first reached by~$B_0$ leave it in place. Discard if that destination has already been used, and at the end fill unused destinations independently. As in~\cite[Section~9]{cor}, the label and proposed destination are known before revealing the weight. One can first sample the destination array and read its value at each unused destination when requested, reading a fresh independent value otherwise. The exploration then has the correct old law, proving the new array has the original product distribution. Equivalently, given the old field the unused destinations are filled by independent fresh values.

Use the new field for the minimum
\[
 U'=\min(F^{\rm new}_{i-m}(y_0-m),F^{\rm new}_j(y_0)+c).
\]
There are now two terminal penalties in the new problem. Only the old problem uses the common penalty for exploration. A route of strict type~$A$ throughout can be translated down by~$m$ and the adjustment terms are unchanged. A route of type~$B_0$ throughout can be left in place.

\begin{lemma}\label{loss}
There is a nonnegative charge~$L_m(c)$ from the old field, bounding the transfer expense on any subset of the edges of any such route of adjusted cost at most~$U+3$ and with at most two visits per vertex. In the first choice of~$m$,
\begin{equation}\label{Loss}
 \int_\R \E L_m(c)\,\diff c=o(1).
\end{equation}
In the second choice the upper limit of this integral as~$n\to\infty$ tends to zero as~$m\to\infty$. In particular~$U'\le U+L_m(c)$.
\end{lemma}

\begin{proof}
A path from the upper start to a vertex~$z$ disjoint from a route from the lower start to the right face requires that the downward vertical ray from~$z$ intersect that route. Otherwise extend the path by this ray to the bottom of a large rectangle. The two pairs of boundary points alternate, which forces an intersection. Paths can be extended a step beyond the left and right faces to handle contacts with the boundary. The assertion holds for walks by loop removal. There is a reversed assertion with an upward ray. Vertical rays are geometric and need not be allowed paths.

If the edge to be copied from an~$A$ route, starting at~$x$ in route order, is lost, some endpoint of the edge~$m$ below has a strict~$B_0$ prefix. It is disjoint from the entire original route. The observation shows that a vertex on the route has first coordinate within one of~$x_1$ and second coordinate at least~$m-1$ below~$x_2$. This contradicts Lemma~\ref{orient} at~$x$ under the regularity and event there. The same proof applies to a lost~$B_0$ edge with the other orientation.

Take~$H_x$ to be ten plus th
… [16055 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:39:09</summary>

````text
<current_time_reminder>It is 2026-12-13 08:39:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:39:16*

````text
exec
await eval(load("b"))("nl -ba ../../intrinsic.tex | sed -n '179,300p'; cat ../review/localG.md",4160)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.9 seconds
Output:

Warning: truncated output (original token count: 5790)
Total output lines: 129

   179	\end{equation}
   180	for points on the opposite faces at longitudinal distance~$s$ and slope of absolute value at most two, except with probability smaller than any inverse power of~$s$. We also use the ordinary estimates of~\cite[Section~2]{pow}, including
   181	\begin{equation}\label{ordinary}
   182	 0\le\E T(0,z)-\mu(z)\le C\sqrt{|z|}\log(2+|z|),\qquad
   183	 \PP\big(|T(0,z)-\E T(0,z)|>C(\sqrt{|z| x}+x)\big)\le e^{-x}
   184	\end{equation}
   185	for~$x\ge1$ and nonzero~$z$. A self-avoiding path from a specified vertex of length at least~$l$ and cost at most~$c_1 l$ exists with probability at most~$C e^{-c_2 l}$. Sums of weights on prescribed simple paths have the usual exponential upper bound above a large multiple of their length.
   186	
   187	\subsection{Coordinate conventions}
   188	Consider a sequence with~$n\to\infty$ integral, $|t|\le1$, and
   189	\begin{equation}\label{natural}
   190	 R(n,t)\le Q\le C_* R(n,t),\qquad B(n,t)\le C_* Q .
   191	\end{equation}
   192	For a later use we also give the estimates for~$R(n,t)\le Q\le C_* B(n,t)$ with~$B(n,t)\le C_* Q$. In both cases define~$w$ by
   193	\begin{equation}\label{coords}
   194	 n d_t(w/n)=Q,\quad u=w/n,\quad
   195	 p=\frac{g(t+u)-g(t-u)}{2u},\quad
   196	 \ell(z)=z_1 g(t)+p(z_2-t z_1).
   197	\end{equation}
   198	Then
   199	\begin{equation}\label{wbound}
   200	 R(n,t)^2\le w\le Q R(n,t)\le Q^2,\qquad
   201	 |p-g'(t)|\le Q/w .
   202	\end{equation}
   203	The first pair follows from convexity and~\eqref{scale} and the second from the one-sided secants. In particular~$u\to0$ and~$Q/w\to0$ at power rates by~\eqref{powers}, \eqref{rough} and~\eqref{coords}. The last conclusion follows also directly from~$d_t(u)/u\le C u^{1/4}$.
   204	
   205	A point~$(r,x)$ in the chosen coordinates has physical position
   206	\[
   207	 (nr,tnr+w x).
   208	\]
   209	Anchors at given real coordinates can be rounded to nearest lattice vertices. Subtract~$\ell$ of the actual displacement and divide costs by~$Q$. We call the result the reduced cost. The reduced norm for a forward displacement~$(r,x)$ equals~$r f(x/r)$ where
   210	\[
   211	 f(v)=\frac nQ\big(g(t+u v)-g(t)-p u v\big),\qquad
   212	 f(\pm1)=1,\quad f(0)=0.
   213	\]
   214	By convexity
   215	\begin{equation}\label{normbound}
   216	 |f(v)|\le |v|\quad(|v|\le1),\qquad
   217	 f(v)\ge |v|\quad(|v|\ge1),\qquad r f(x/r)\ge |x|-2r .
   218	\end{equation}
   219	
   220	Write~$\COST^n_h(x,y)$ for the reduced strip cost from the vertex at transverse coordinate~$x$ on the first face to that at~$y$ on the last face of the strip of length~$[hn]$, $h>0$. The vertices have heights~$wx$ and~$t[hn]+wy$, required to be integers. Other arguments are assigned value~$+\infty$. We can use different rounding of the longitudinal length within a bounded distance for fixed~$h$. This does not affect the limits o
… [13608 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:39:17</summary>

````text
<current_time_reminder>It is 2026-12-13 08:39:17 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 08:39:36</summary>

**Formulating transfer lemma**

</details>

*Tool call — 2026-12-13 08:39:37*

````text
exec
await eval(load("b"))("nl -ba ../../intrinsic.tex | sed -n '276,394p'",4193)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 4444)
Total output lines: 119

   276	\begin{enumerate}
   277	\item On a route within~$3$ of~$U$, using at most two visits per vertex and made up entirely of vertices reached strictly first by its own population, the expense of transferring any subset of its edges is at most~$L_m(c)$, with
   278	\begin{equation}\label{loss}
   279	 \limsup_{n\to\infty}\int_\R \E L_m(c)\,\diff c\le e_m,\qquad
   280	 e_m\longrightarrow0\quad(m\to\infty).
   281	\end{equation}
   282	Transfer means translating the first population down by~$m$ and leaving the second in place. Changes in offers and terminal penalties are accounted for separately.
   283	\item Let~$\Delta$ be the difference of the two minima before adding~$c$. On~$\Delta+1<c<\Delta+2$ suppose there is a minimizing route of the first population and a route of the second, within one of its own minimum, that meet. Take the second route minimizing between its own endpoints and suppose it starts at a strict second type. Suppose also that the switch to first type on the second route is far from the initial face. Then, up to an arbitrarily small exception in integrated probability, one can save at least two in physical cost relative to~$U$, apart from~$L_m(c)$ and changes in offers and terminal penalties. This saving has a fixed positive conditional probability given the old field. The exception can be chosen first, then the lower bound on the probability and then the cutoff for~$m$. Both assertions hold for all fixed~$m$ above this cutoff.
   284	\end{enumerate}
   285	
   286	We detail the hypotheses behind these facts for the present uses, in particular when there is a population of starting points. The offers apart from the linear terms have Lipschitz constants either~$O(1/Q)$ or, for a pinned terminal, a sufficiently small fixed~$\lambda$. All source heights are~$o(n)$ and terminal penalty centers are~$tN+o(n)$. On each participating route the portion from its actual starting site to the terminal face is within~$3$ of its own minimum for the terminal cost. A direct competitor of slope~$t$ is available there. Thus the proof of the direction estimate of~\cite[Section~3]{pow} with the second choice of~$m$ applies to these routes. The discrepancy~$O(1/Q)$ in the linear coefficient costs~$o(n)$ in the comparison at scale~$n$ and can be included in the small Lipschitz perturbation for comparisons at a fixed scale near the terminal face. In particular at a vertex passing the local tests from~$m/100$ onward, displacements from or to it of length at least~$m/4$, in route order, have first component at least one third of their length.
   287	
   288	For the loss bound a conflicting translated edge on such a strict route would give a strict prefix of the opposite population on the wrong side of it. Its initial site is ordered relative to that of the route, since the difference in offers is increasing. Extending by a 
… [13922 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:39:37</summary>

````text
<current_time_reminder>It is 2026-12-13 08:39:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:39:42*

````text
exec
await eval(load("b"))("grep -n -E 'pin|lambda' ../../intrinsic.tex | tail -12; cat ../review/facet.md | tail -14",1631)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3752)
Total output lines: 26

348:Use starts~$i<0$ and zero, with~$-rW/2\le i\le-rW/4$. The common-endpoint event supplies the intersection in the saving assertion. For~$|\Delta|\le H/2$ and~$\Delta+1<c<\Delta+2$, the initial second vertex is of strict second type with probability tending to one by the vertical lower bound, since the separation is much larger than~$H$. The switch is far from the initial face outside the integrated exceptions, by the separation of the two starts. Choose the fixed local scale for a lag-integrated exceptional probability below~$0.1$, then~$m$ so large that~\eqref{loss} costs less than half the resulting integrated saving for large~$n$. These choices can be made uniformly for~$\lambda$ below a fixed small constant as in~\cite{pow}. We take~$\lambda$ sufficiently small after fixing~$m$.
355:Use the new first start~$i-m$ and pin~$a-m$ in the new field, leaving the other start and pin fixed. This cancels all endpoint changes of a transferred route. Clipping is increasing and one-Lipschitz. On the event~$|F_i(a)|,|F_0(a)|\le H/4$, of probability at least~$0.9$, the saving in the unit lag interval still gives
364:Write~$k=i-m$. The change due to moving the pin from~$a$ to~$a-m$ in the first entry on the left has the form
366: L_a\big(\psi(F_k(a-m))-\psi(F_k(a))\big)+O(\lambda^2 m^2),
370:Indeed~$|F_k(a-m)-F_k(a)|\le\lambda m$, so the formula is exact in the integrand except on a set of lags of length at most~$\lambda m$ where the error is at most~$2\lambda m$. By planarity and convexity of the pinning penalty~$F_k(a)-F_0(a)$ is nondecreasing. This is the Monge inequality, preserved under composition with the penalty by taking the minimum over the intermediate heights. Thus~$L_a$ is monotone and between zero and~$2H$. Each partial sum over consecutive~$a$ of the clipped difference is bounded by~$2mH$. Summation by parts gives an absolute bound on the average pin change over the indicated interval of~$a$ of
372: C mH^2/(rW)+2\lambda^2m^2.
374:Average~\eqref{clipgain} also over consecutive~$i$ in the stated range with step~$-m$. The remaining differences telescope with average bounded by~$C mH^2/(rW)$ since~$K$ is bounded. Taking~$\lambda$ so that~$2\lambda^2m^2<b_*/2$ proves the lemma.
531:Fix a small~$r>0$ and set~$v_0=v+4\sigma r$. Choose a positive rational~$\tau<1/4$ sufficiently small depending on~$r$ and use the pinned problem of Lemma~\ref{pin} at~$h=1+2\tau$ and center displacement~$v_0$. We claim that for a constant~$C_2$ independent of~$r$ and for all large~$n$,
532:\begin{equation}\label{pinclaim}
537:For uniformity consider any choice of these indices, taking a subsequence so that their transverse locations converge to~$x,y$. The displacement belongs to~$v+\sigma[2r,6r]$. By~\eqref{small} and Markov's inequality,~$\cA_1(x,y)\le C_3 r$ with probability at least~$0.995$, taking a fixed large~$C_3$. Use a middle strip o
… [3585 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:39:42</summary>

````text
<current_time_reminder>It is 2026-12-13 08:39:42 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 08:40:02</summary>

**Checking angular regularity**

**Simplifying cone geometry**

**Checking terminal projection bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 08:40:22</summary>

**Controlling low occupied neighbors**

**Imposing one giant event**

**Choosing deterministic m_n**

</details>

<details><summary>Reasoning summary — 2026-12-13 08:40:29</summary>

**Defining transfer assumptions**

</details>

*Tool call — 2026-12-13 08:40:29*

````text
exec
await eval(load("b"))("cat layout; du -h src | tail -1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

front
# Results and proof
intro
road
# Competition in a strip
basic
contact
rate
change
# Fluctuations before curvature
upper
trials
balance
firstsmooth
separate
flatness
negative
natural
# Geometry at the fluctuation scale
doubling
profiles
crossings
stability
# From two groups of starts to curvature
response
smoothing
# The first common cut
identity
layers
approach
encounters
marks
channels
match
exchange
# Consequences
deviations
paths
collision
brownian
# Other hypotheses
local
moments
rays
bibliography
152K	src

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:40:29</summary>

````text
<current_time_reminder>It is 2026-12-13 08:40:29 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:40:34 UTC

The first regularity argument is written through \(C^{1,1/2-\varepsilon}\). I’m now working on the other direction, which asks how flat the shape can be. The next proof has to allow a whole interval of directions to share a supporting line until it has ruled that possibility out.

*Tool call — 2026-12-13 08:40:59*

````text
exec
await eval(load("be"))("layout",s=>s.replace("firstsmooth\nseparate","firstsmooth\norient\nseparate\npin"))
await eval(load("bf"))("notes/movement.md",`08:40 UTC. Orient, separate, pin, flatness from power §§3-7, Intrinsic §4, Outward §§3-7 and appendix localG. Crucial new: see ../review/facet.md. Replace strictness or inverse gradient by positive first component β for all unit e with ζ(e) close to ζ(1,t), |g'|≤μ_v−κ. Take common event G_n both types incl all near walks within Cn (all starts |i|≤C_0 n; terminal f=−p y+ε_n(y) with Lip o(1)), local tests all scales ≥r0. Charge exceptional via erasure using strip-only local tests and polynomial via G_n complement. m=ceil(log n/(loglog n)^4) first vs large constant second. Statements transfer lag c and L_m(c) integrated uniform; switch at last strict B before A passage; P A winner from optimal prefix to z', suffix common; assume physical starting separation ≥m log? use ≥m log n -> distance first face >D S for fixed scaled window; for soft checked. Prove geometry via compactness contrary sequence in S→∞, n≫m≫S, no G_n exception. Q incoming, A incoming at AS, all q cones; strip touches terminal use q global. v minimizing η on q·v=μ(v)=1. ε shift left of incoming supports, x-depth; signed intersection; exclude outside portion from A S ball; all δ S width strict B. translated below m by orientation both labels A. Low fresh on tube chord, connectors on old plus δ per edge. Uniform strict saving. Thin local W via G directions in appendix implies same geometry assuming q=t0 all local incoming and out, common diff, m|v|<1. 
λ=(log n)^−3 for clipped pin ensures common endpoint uniformly near <log^−50 slope discrepancy, loss o(1) even m_n first. Include Φ_H expectation as stronger alternative. No need L1 sup tree for terminal change but include. H→∞,o(w), physical n^-δ slope pin W+G later. V_q contraction for derivative sublevel width e^−l, log n∼l etc as previous, fix ε uniformly, choose M(l)=l/(log l)^4, L=10 log l, gives at least exp(−c(log l)^3) from one half iteration sufficient. Then R_K all K via improved thin cover. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:40:59</summary>

````text
<current_time_reminder>It is 2026-12-13 08:40:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:41:53*

````text
exec
await eval(load("tx"))("orient",String.raw`\section{The direction of a path at a contact}\label{s:orient}

We now turn the comparison of Section~\ref{contacts} around. There we moved two starts closer together and paid for the edges that were lost. Now we will move them apart and look for a strict saving on the edges that become available. Two facts are needed. First, a loss in this outward movement requires that a route double back near a contact. Second, near the place where a route changes type we can find a region in which all the translated edges are fresh. We deal with the first fact here and the second in Section~\ref{s:separate}.

At this stage a supporting line may touch a whole segment of the limit shape. What can be compared along a path is the supporting vector. Two displacements with almost the same supporting vector can still point in different directions, but they point into a common half-plane with a uniform angular margin.

\subsection{Comparison of supporting vectors}

For unit vectors~$e,e'$,
\begin{equation}\label{s:dual}
 |\zeta(e)-\zeta(e')|
 \le C\big(\mu(e)-\zeta(e')\cdot e\big)^{1/5}\,.
\end{equation}
Indeed put~$d_0=\mu(e)-\zeta(e')\cdot e$. The nonnegative function~$\mu-\zeta(e')\cdot(\,\cdot\,)$ is~$C^{1,1/4}$ on the annulus~$1/2\le |x|\le2$ by Theorem~\ref{u:regshape}. Test at~$e$ moved a distance~$s\le1/2$ in the direction opposite to its gradient. This gives a gradient bound~$d_0/s+C s^{1/4}$. Optimize or use boundedness for large~$d_0$.

Fix~$\kappa>0$ small. If~$|p|\le\mv-\kappa$, there is~$t$ with~$g'(t)=p$, since~$g'$ tends to~$\pm\mv$ at the two ends of the line by convexity and~$g(s)/|s|\to\mv$. All such~$t$ are in a fixed bounded interval. There exists~$\beta>0$ such that
\begin{equation}\label{s:forward}
 |e|=1\,,\quad |\zeta(e)-\zeta(1,t)|\le \beta\,,\quad |g'(t)|\le\mv-\kappa
 \quad\Longrightarrow\quad e_1\ge\beta\,.
\end{equation}
It suffices by compactness to check positivity when the supporting vectors coincide. The first entry of~$\zeta(1,t)$ is positive since~$g(t)\ge\mv |t|$ and~$|g'(t)|<\mv$. A negative~$e_1$ is impossible by reflection and~$e_1=0$ would require~$|p|=\mv$.

Here is how we apply~\eqref{s:dual}. Take a walk each of whose subwalks is within~$3$ of the distance of its endpoints, and a vertex~$x$ on it. Orient all displacements in the order of the walk. Consider two displacements of lengths between~$r$ and~$3r$, from~$x$ to later vertices or from earlier vertices to~$x$. Suppose distance estimates with errors~$C\delta r$ hold for the relevant pairs, with~$\delta r\ge1$. On the same side of~$x$ one subwalk is contained in the other, say that of~$v_1$ in that of~$v_2$. Then
\begin{equation}\label{s:angle}
 \mu(v_1)+\mu(v_2-v_1)-\mu(v_2)\le C\delta r+3\,.
\end{equation}
Subtract the support at~$v_2$. By~\eqref{s:dual} the supporting vectors of the two displacements differ by at most~$C\delta^{1/5}$. On opposite sides use the triangle for their sum, comparing both vectors to the support of the sum. If the sum is zero then the small triangle error itself is impossible for sufficiently small~$\delta$. We can use any fixed ratios of lengths here, changing the constant.

\subsection{Local estimates in a strip}\label{s:tests}

Consider the ordinary strip of length~$n$. For large dyadic~$r$, a vertex~$x$, and~$r^{-1/10}\le\delta\le\delta_0$ with~$\delta_0$ small, we use the following tests within the square~$B(x,r)$.
\begin{enumerate}
\item Every pair~$u,v$ has~$d(u,v)\ge\mu(v-u)-C\delta r$ and a prescribed connection of length at most~$C(|v-u|+1)$ and cost at most~$C(|v-u|+\delta r)$.
\item If~$n\ge10\delta r$, every such pair has~$d(u,v)\le\mu(v-u)+C\delta r$.
\end{enumerate}
Include also the tests of~\eqref{c:coarse}. These requirements can be imposed on a local event determined within~$B(x,C_*r)$ with failure probability at most
\begin{equation}\label{s:fail}
 C\exp(-c_1\delta^4 r)\,.
\end{equation}
For the lower bound use~\eqref{b:tail}, testing in the enlarged square and excluding low-cost paths to its boundary by~\eqref{b:length}. Use~\eqref{b:pres} for prescribed connections. For the upper bound in the second assertion, use the construction for~\eqref{d:rare}. Move endpoints inward by at most~$2\delta r+2$ to have distance at least~$\delta r$ from both faces. Cut the chord into at most~$C/\delta$ steps of length at most~$c_2\delta r$ and round the vertices. Require paths for these steps inside the strip and the enlarged square, with errors at most~$\delta^2 r$. Their existence follows with the stated probability from Proposition~\ref{b:ordinary} and~\eqref{b:length} for~$c_2$ small and then~$\delta_0$ small. The bound~\eqref{s:fail} absorbs the polynomial union bounds. Add the prescribed short connections and the~$O(1/\delta)$ norm rounding cost. For the full plane the analogous two-sided test holds without the condition on~$n$.

One immediate consequence concerns the cost of confinement at a fixed pair of endpoints. It will save us from having to impose a strip constraint on short connections near the ends of a crossing.

\begin{lemma}\label{s:strip}
Uniformly for pairs on opposite faces satisfying~$|g'((j-i)/n)|\le\mv-\kappa$, with overwhelming probability
\begin{equation}\label{s:stripbd}
 0\le D_n(i,j)-T(s_i,z_j)\le C(\log n)^C\,.
\end{equation}
\end{lemma}

\begin{proof}
Impose the full-plane tests at each endpoint above all radii~$(\log n)^D$ with~$\delta=r^{-1/10}$, $D$ sufficiently large. With overwhelming probability the geodesic lies within~$C n$ of both endpoints by~\eqref{b:length} and~\eqref{b:pres}. For a displacement from an endpoint of length~$r$ between the cutoff and~$n/3$, use successive displacements of doubled length up to rounding until reaching at least~$n/3$. They exist since the path reaches the other endpoint. Compare displacements at comparable radii by~\eqref{s:angle}, orienting each toward the final end. At lengths of order~$n$ compare to the full chord by its triangle with the two portions of the
… [2324 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:41:53</summary>

````text
<current_time_reminder>It is 2026-12-13 08:41:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:42:24*

````text
exec
await eval(load("tx"))("orient",String.raw`
\subsection{Two distances for the movement}\label{s:m}

Use either of the two systems of starts in Section~\ref{c:def}, all within~$[-C_0 n,C_0 n]$, and terminal price
\begin{equation}\label{s:terminal}
 f_0(y)=-p y+f_1(y)\,,\qquad |p|\le\mv-2\kappa\,,\qquad \Lip f_1=o(1)\,.
\end{equation}
We will use two choices of an integer~$m$.
\begin{enumerate}
\item Assuming~$\cts_a$ for any fixed~$a>0$, take
\begin{equation}\label{s:firstm}
 m=\left\lceil\frac{\log n}{(\log\log n)^4}\right\rceil\,.
\end{equation}
\item Assuming~$\cts_{200}$, take~$m$ a sufficiently large constant, independent of~$n$.
\end{enumerate}
We have the hypothesis in the first case by Theorem~\ref{c:main}. The second choice will be justified after one application of the first.

\begin{lemma}\label{s:orientlem}
For either choice there is an event~$\mathcal G_n$ of overwhelming probability on which the following holds for all large~$n$. Consider a route of cost at most~$U+3$ and a vertex~$x$ on it satisfying~$\mathcal L_x(m/100)$. Every displacement between~$x$ and another vertex on that route at distance at least~$m/4$, in route order, has first component at least~$\beta$ times its length. Here~$\beta>0$ is fixed, and in the second choice we take~$m$ sufficiently large.
\end{lemma}

\begin{proof}
Every such route is within~$3$ of optimal for its own start and terminal price, and each subwalk is within~$3$ of the distance of its endpoints. Uniformly for the possible starts there is a nonnegative~$Y$ with~$\PP(Y>s)\le C e^{-c_1 s}$ such that all vertices of any route within~$h$ of optimal for its own start have distance at most
\begin{equation}\label{s:radius}
 C(n+h+Y)
\end{equation}
from the origin. This is the argument for~\eqref{c:apriori}, now with~$O(n)$ possible starts, absorbing this factor into the exponential bounds at distances above~$C n$. In particular include in~$\mathcal G_n$ the assertion that all the routes in the lemma stay in~$[-C n,C n]^2$ for a fixed large~$C$.

Also include the local tests at all vertices of this box for dyadic
\begin{equation*}
 r\ge r_0=(\log n)(\log\log n)^{10}\,,\qquad
 \delta=(\log n/r)^{1/10}\,.
\end{equation*}
By~\eqref{s:fail} this still gives overwhelming probability. In the applications of the strip tests below the radii do not exceed a fixed multiple of~$n$, so the width requirement~$n\ge10\delta r$ holds at the scales used for all sufficiently large~$n$.

Take any~$t$ with~$g'(t)=p$. Compare a route starting at~$s_i$ with a strip path to height nearest to~$i+nt$. The tests at radius comparable to~$n$ give norm accuracy~$o(n)$ and~$f_1$ varies by~$o(n)$ on the box. Thus the original route, before endpoint prices, has cost minus~$\ell_t$ of its displacement at most~$o(n)$. On a decomposition at~$x$ and another vertex the three norm costs minus the supporting form are nonnegative with sum~$o(n)$ by the lower tests. Thus all displacements from or to~$x$ of length at least~$n/3$ have supporting vector within~$o(1)$ of~$\zeta(1,t)$ by~\eqref{s:dual}.

One side of the route from~$x$ reaches at least distance~$n/2$. For a vertex on this side at a smaller radius~$r\ge m/4$ use the successive comparisons of supporting vectors in~\eqref{s:angle}, choosing vertices at doubled radii up to rounding until reaching~$n/3$. If the next doubling is unavailable use a vertex at distance at least~$n/2$ on the same side. The vertex at larger distance might come earlier in the traversal away from~$x$. In either order use the support of the displacement of the containing subwalk. A displacement on the opposite side at such a scale is compared with one of the same length up to rounding on the long side. Test squares may be taken at dyadic radii between~$4r$ and~$8r$.

For the constant choice of~$m$ we may use the local estimates of~$\mathcal L_x(m/100)$ throughout. The accumulated errors in supporting vectors are bounded by a constant times
\begin{equation*}
 \sum_{j\ge\log_2(m/100)} j^{-b/5}=o(1)\qquad(m\to\infty)\,,
\end{equation*}
since~$b=20$. For~\eqref{s:firstm}, above~$r_0$ use~$\mathcal G_n$, giving a sum of~$O((\log n/r_0)^{1/50})$. Between~$m/100$ and a fixed multiple of~$r_0$ the sum is at most
\begin{equation*}
 C\big(1+\log\log\log n\big)(\log\log n)^{-b/5}=o(1)\,.
\end{equation*}
In either case apply~\eqref{s:forward} to conclude.
\end{proof}
`)
await eval(load("build"))("intro basic orient");await eval(load("checkbk"))("orient")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.4 seconds
Output:


test words 4821 lines 501 labels 47
undefined 11 c:apriori, c:bound, c:coarse, c:def, c:erase, c:integrable, c:main, contacts, d:rare, s:separate, u:regshape
unused 32 b:D, b:heavysec, b:monge, b:oblique, b:product, b:strict, b:strictest, b:strips, basics, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, s:big, s:m, s:orient, s:orientlem, s:radius, s:strip, s:stripbd, s:terminal, s:tests, th:bm, th:coll, th:main, th:tails, th:wander
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
LaTeX Warning: There were undefined references.
Output written on test.pdf (11 pages, 308870 bytes).
Pages:           11
File size:       308870 bytes

shape: 2 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:42:27</summary>

````text
<current_time_reminder>It is 2026-12-13 08:42:27 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:42:36 UTC

The direction argument now compares supporting vectors along a path. This gives enough control to bound the cost of moving the starts apart, even if several directions share the same supporting vector. The more delicate step is proving that the movement creates a genuine saving.

*Tool call — 2026-12-13 08:43:17*

````text
exec
await eval(load("tx"))("separate",String.raw`\section{A gain from separating the starts}\label{s:separate}

Keep the hypotheses and choices of Section~\ref{s:m}. For the same lag~$c$, use the coupling of Proposition~\ref{c:shift} with displacement~$-m$ for family~$1$ and zero for family~$2$. In the new field allow at least the translated starts with their old offers and the old terminal prices at the corresponding translated heights, separately for the two families. More generally, suppose that on each such transferred route the new endpoint terms exceed the old ones by at most~$e\ge0$ in total. Denote the minimum in the new field by~$U'$.

We first estimate the cost of the missing edges. We then show how a path that changes type gives a strict saving with positive probability. The two estimates have different orders of choices. We will first arrange a saving on a fixed length scale. The transfer expense can then be made smaller than that saving by increasing~$m$.

\subsection{The transfer expense}\label{s:loss}

\begin{lemma}\label{s:losslem}
There is a nonnegative~$L_m(c)$ from the old field bounding the increase of edge costs on any subset of the traversals of a route of cost at most~$U+3$ that has its own strict type throughout and visits each vertex at most twice. In particular~$U'\le U+e+L_m(c)$ for almost every lag, almost surely. For the growing choice of~$m$,
\begin{equation}\label{s:lossbd}
 \int_\R \E L_m(c)\,\diff c=o(1)\,.
\end{equation}
For the constant choice the upper limit as~$n\to\infty$ of this integral tends to zero as~$m\to\infty$.
\end{lemma}

\begin{proof}
A path from the upper start to a vertex~$z$ disjoint from a route from the lower start to the right face requires that the downward vertical ray from~$z$ intersect that route. Otherwise extend the path by this ray to the bottom of a large rectangle. The two pairs of boundary points alternate, forcing an intersection. Paths can be extended a step beyond the left and right faces to handle contacts with the boundary. The assertion holds for walks by loop removal. There is a reversed assertion with an upward ray. Vertical rays are geometric and need not be allowed paths.

If an edge to be copied from a route of type~$1$, starting at~$x$ in route order, is lost, some endpoint of the edge~$m$ below has a strict prefix of type~$2$. Its start is higher by the ordering of the offers, and the prefix is disjoint from the entire original route. The observation shows that a vertex on the route has first coordinate within one of~$x_1$ and second coordinate at least~$m-1$ below~$x_2$. This contradicts Lemma~\ref{s:orientlem} at~$x$ under the tests there, for~$m$ large. The proof for a lost edge of type~$2$ uses the other orientation.

Take~$H_x$ to be ten plus the sum of strip weights incident to vertices of horizontal distance at most three and vertical distance at most~$m+3$ from~$x$. This bounds the conflicting weight and the distance in passage time to the strict opposite vertex by a prescribed connection, even at either face. A sufficient bound for the expense is therefore
\begin{equation}\label{s:lossdef}
 L_m(c)=2\sum_x H_x\one_{E_x(H_x,c)}
 \big(\one_{\mathcal L_x(m/100)^c}+\one_{\mathcal G_n^c}\big)\,.
\end{equation}
Indeed~$D(x)+V(x)\le U+3$ and the route itself supplies the other strict type. A winning path has its own strict type throughout since the terminal price is common. This proves the assertion about~$U'$.

For~$H_x>C_1 m$ use~\eqref{s:big}. For the remaining terms apply~\eqref{s:bad} at~$l=m/100$, taking~$C_0$ sufficiently large. On~$\mathcal G_n^c$ note that the integral of the count of contacts at allowance~$C_1 m$ has polynomial second moment in~$n$. Each contact implies~$|u_1-u_2-c|\le3C_1 m$ by~\eqref{c:band} and gives a route via~$x$ within~$3C_1 m$ of optimal for its own start. Use~\eqref{s:radius} to count possible sites. Cauchy--Schwarz handles this event. These estimates give~\eqref{s:lossbd} and its second version.
\end{proof}

\subsection{A change of type}\label{s:switch}

Write~$\Delta=u_1-u_2$. For the saving we use the interval of lags
\begin{equation}\label{s:interval}
 \Delta+1<c<\Delta+2\,.
\end{equation}
Family~$1$ wins. Suppose that a path~$\pi_2$ from family~$2$ starts at a vertex of strict type~$2$, ends on the right face and meets a vertex of strict type~$1$. Require its cost including prices to be at most~$U+3$, and require every prefix to realize the arrival from family~$2$ alone. The latter holds for an optimizer of this family, or for a geodesic between its endpoints if it has just one possible start.

Along~$\pi_2$ the difference~$A_1-A_2$ is nonincreasing by the triangle inequality. Ignoring the null set of ties, let~$z$ be the last vertex of strict type~$2$, with next vertex~$z'$ of strict type~$1$. Take a minimizing prefix of family~$1$ to~$z'$ and then follow~$\pi_2$ to its end, obtaining~$\pi_1$. This walk has strict type~$1$ throughout, has cost at most~$U+3$ and uses each vertex at most twice. In particular
\begin{equation}\label{s:contact}
 E_z(3+\tau_{\{z,z'\}},c)\quad\text{holds.}
\end{equation}
We call this a switch separated at the start if the starting heights of~$\pi_1,\pi_2$ differ by at least~$m\log n$. In applications the difference will be at least a power of~$n$. Write~$\mathcal S(c)$ for the event~\eqref{s:interval} with such a switch.

\begin{proposition}[Saving at a switch]\label{s:save}
For each~$\epsilon>0$ there is~$p_*>0$ with the following property, for all sufficiently large~$n$ and, in the constant case, all sufficiently large fixed~$m$. There are events~$\mathcal S_0(c)\subseteq\mathcal S(c)$ in the old field with
\begin{equation}\label{s:except}
 \int_\R\PP(\mathcal S(c)\setminus\mathcal S_0(c))\,\diff c\le\epsilon\,.
\end{equation}
On~$\mathcal S_0(c)$, conditionally on the old field, with probability at least~$p_*$,
\begin{equation}\label{s:saving}
 U'\le U+e+L_m(c)-2\,.
\end{equation}
The constant~$p_*$ is independent of~$m$ above the cutoff.
… [1653 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:43:18</summary>

````text
<current_time_reminder>It is 2026-12-13 08:43:18 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 08:43:38</summary>

**Formulating switch lemma**

**Choosing tangent connectors**

</details>

<details><summary>Reasoning summary — 2026-12-13 08:43:57</summary>

**Defining contour coordinates**

**Checking the single crossing**

</details>

*Tool call — 2026-12-13 08:44:02*

````text
exec
await eval(load("bf"))("notes/figures.md",`
Fig s:cone. Question: why can the gain use a fresh path even on a flat side? Idea: at q-depth −s the incoming paths lie in a wedge, the chord −sv+δν along its upper edge lies strictly to the left, while long prefixes can reach it at tangent price. Schematic normalized ξ=q·X, η=ν·X with wedge slope 0.4, cut s between 1,2. Blue solid first thin prefix to z', red dashed second, green thick segment offset, generic traversal vertical. Face omitted; label all. Need ensure orientations and price signs. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:44:02</summary>

````text
<current_time_reminder>It is 2026-12-13 08:44:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:45:03*

````text
exec
await eval(load("tx"))("separate",String.raw`
\subsection{The geometry near a switch}\label{s:cone}

To obtain a saving we need a path of type~$2$ which can be used, after translation, by family~$1$. If the shape were known to be strictly convex we could argue with a single local direction. In the present argument the incoming displacements may occupy a cone. We will place the path along an extreme direction of this cone. Differentiability alone will allow us to reach it at the required cost.

\begin{lemma}\label{s:detour}
There are constants~$D<\infty$ and~$c_*>0$ with the following property at a switch satisfying the preceding tests. For~$S$ large, then~$m$ sufficiently large depending on~$S$ and~$n$ sufficiently large, a portion of the prefix of~$\pi_1$ ending at~$z'$ has a replacement in~$B(z,D S)$ consisting of three paths. The middle path has strict type~$2$ throughout. Charging~$\Tmin$ per edge on this middle path and the old costs on the other two, the replacement saves at least~$c_* S$.
\end{lemma}

\begin{proof}
Use coordinates~$X=(x-z)/S$, with the origin at the switch. We give the compactness argument, so that no continuity of the extreme directions of a supporting segment is required. If the assertion fails, take counterexamples with~$S\to\infty$, $m/S\to\infty$, $n/m\to\infty$ and~$z_1/S\to\infty$. We can do this for the growing choice by taking~$n$ large after~$S$, and for the constant choice by taking the fixed~$m$ large after~$S$ and then~$n$ large after~$m$. All constants in the construction of~$D,c_*$ will be uniform. On each fixed bounded set in the~$X$ coordinates the strip distances divided by~$S$ differ from the norm by~$o(1)$, by~$\mathcal L_z(\sqrt S)$ and the local tests. Pass to subsequences as needed.

\step{A common supporting vector}
Set~$z_1'=z'$ and~$z_2'=z$ for the ends of the two incoming portions in this proof. There is a vector~$q$ supporting~$\mu$ such that all limits of bounded incoming displacements~$(z_i'-x)/S$ along the two prefixes, and of bounded outgoing displacements~$(x-z)/S$ along the common continuation, belong to
\begin{equation}\label{s:coneform}
 \mathcal K=\{v:\mu(v)=q\cdot v\}\,.
\end{equation}
We justify this at both possible distances to the right face.

If~$(n-z_1)/S\to\infty$, take a vertex on the common suffix at distance~$S$ from~$z$ up to rounding. Its limiting displacement in scaled coordinates is a unit vector~$e$. For either route, a subwalk from an incoming vertex to this vertex is within~$3$ of optimal between its endpoints. The distance bounds give equality in the triangle inequality for the limiting incoming displacement and~$e$. A support for their sum supports both summands, and differentiability at~$e$ forces this support to be~$q=\zeta(e)$. The displacement between~$z$ and~$z'$ disappears in the scaling. Using in turn one incoming displacement of limiting length one gives the assertion for the outgoing displacements as well.

Otherwise take a subsequence on which the distance to the right face divided by~$S$ is bounded. Choose~$t$ with~$g'(t)=p$ in~\eqref{s:terminal} and let~$q$ be a subsequential limit of~$\zeta(1,t)$. For any vertex in a fixed scaled ball on either route the remaining part is within~$3$ of the best continuation with terminal price. Its terminal height~$y$ satisfies~$|y-x_2|=O(S)$ for a vertex~$x$ there. Indeed compare with a horizontal continuation costing~$O(S)$, bound the decrease of the terminal price by~$(\mv-\kappa)|y-x_2|$, and use the lower test at radius comparable to~$S+|y-x_2|$. Its error is~$o(S+|y-x_2|)$.

Now compare with the exit of slope~$t$ rounded to the lattice. It is at bounded scaled distance, so the local strip tests give cost minus~$\ell_t$ at most~$o(S)$. The perturbation~$f_1$ changes by~$o(S)$ as well. Hence the remaining portion of the route, before terminal prices, has cost minus~$\ell_t$ at most~$o(S)$. Split at the switch if~$x$ is earlier, or use this comparison from the switch and split at~$x$ if~$x$ is later. Nonnegativity of the norm minus the support proves~\eqref{s:coneform} in this case. Also~$q_1>0$, and every unit vector in~$\mathcal K$ has first component at least~$\beta$ by~\eqref{s:forward}.

\step{Placing the middle path}
Let~$\nu_q$ be the counterclockwise unit normal to~$q$, and use the positively oriented coordinates
\begin{equation*}
 \xi=q\cdot X\,,\qquad \eta=\nu_q\cdot X\,.
\end{equation*}
Choose~$v$ minimizing~$\nu_q\cdot v$ on the compact nonempty set~$\{\mu(v)=q\cdot v=1\}$. At~$\xi=-s<0$ every limiting incoming position has~$\eta\le-s\nu_q\cdot v$. Thus, for small fixed~$\delta>0$, the band
\begin{equation}\label{s:band}
 X=-s v+d\nu_q\,,\qquad 3/4\le s\le9/4\,,\quad \delta/2\le d\le 2\delta
\end{equation}
lies strictly above those positions. It is disjoint from the interpolated~$\pi_2$ for all large indices by compactness, since outgoing positions have~$\xi\ge0$ in the limit. The band is inside the strip. This is immediate when both faces recede. Near the terminal face use~$v_1\ge\beta|v|$ and take~$\delta$ small. The bounds on~$|v|$ and~$|q|$ from above and away from zero are uniform.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=2.55cm,y=1.62cm,font=\small]
 \fill[window] (0,0) -- (-2.82,-1.13) -- (-2.82,1.13) -- cycle;
 \draw[trace] (-2.82,1.13) -- (0,0) -- (-2.82,-1.13);
 \draw[guide,flow] (-2.91,0) -- (1.04,0) node[right] {$\xi$};
 \draw[guide,flow] (0,-1.3) -- (0,1.51) node[above] {$\eta$};
 \draw[pathA] (-2.82,-.81) -- (-2.36,-.72) -- (-2.12,-.38) -- (-1.64,-.33) -- (-1.26,-.37) -- (-.57,-.14) -- (-.25,-.16) -- (0,0);
 \draw[pathB] (-2.82,.48) -- (-2.26,.34) -- (-2.16,.52) -- (-1.60,.31) -- (-1.34,.34) -- (-.79,.15) -- (-.53,.20) -- (0,0);
 \draw[line width=1.05pt] (0,0)--(.29,.06)--(.43,.16)--(.94,.21);
 \draw[saving,line width=5.5pt,opacity=.19] (-2.25,1.14) -- (-.75,.54);
 \draw[saving,flow,line width=1.35pt] (-2,1.04) -- (-1,.64);
 \draw[guide,flow,densely dotted] (-1.5,-1.1) -- (-1.5,.84);
 \node[markpoint,label=below righ
… [2762 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:45:03</summary>

````text
<current_time_reminder>It is 2026-12-13 08:45:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:45:31*

````text
exec
await eval(load("tx"))("separate",String.raw`
\step{Reaching the band}
On each prefix choose~$a_i$ on its last approach from distance~$A S$ to~$z_i'$, up to rounding. By~\eqref{s:coneform} and differentiability, $\zeta(z_i'-a_i)\to q$. For~$x$ in the band we have, uniformly,
\begin{equation}\label{s:reach}
 d(a_i,x)\le d(a_i,z_i')+q\cdot(x-z)+C A^{-1/4}S+o(S)\,.
\end{equation}
Indeed expand~$\mu(x-a_i)$ about~$z_i'-a_i$, using~$C^{1,1/4}$ regularity at unit scale and~$|x-z_i'|\le C S$. Replace the norms by strip distances with the local estimates. Here the constant in the displayed error is independent of~$A$, while~$o(S)$ is for fixed~$A$.

Use~\eqref{s:reach} first for~$i=2$. All vertices in the band have~$D(x)\le D(z)-S/2$ for~$A$ large, since~$\xi\le-3/4$. A strict prefix of type~$1$ to such a vertex must meet~$\pi_2$ by the side assertion. It cannot meet the strict prefix of type~$2$. Nor can it meet the suffix, since there~$D\ge D(z)-3$ by the cost bound~$U+3$ and nonnegativity of the weights after~$z$. The strict prefix has nondecreasing arrival. Thus every vertex in the band has strict type~$2$.

\step{The replacement}
Join the lattice vertices nearest the scaled positions~$-2v+\delta\nu_q$ and~$-v+\delta\nu_q$ by a shortest coordinate path staying a bounded physical distance from their segment. This can be done by rounding the linear interpolation along the larger coordinate and inserting single steps in the other coordinate. It lies inside the band for all large~$S$ and has~$S|v|_1+O(1)$ edges.

Connect from~$a_1$ to the first of these vertices by a minimizing strip path and from the second back to~$z'$ by another. By~\eqref{s:reach} the first connection costs at most
\begin{equation*}
 d(a_1,z')-2S+C A^{-1/4}S+o(S)\,.
\end{equation*}
The second costs at most~$S+C\delta S+o(S)$, since~$\mu(v)=1$. Both paths lie in~$B(z,D S)$ for~$D$ a large fixed multiple of~$A$. An exit would cost more than these bounds by the local lower test at radius comparable to~$D S$.

By~\eqref{b:strictest}, $1-\Tmin|v|_1$ has a uniform positive lower bound on~$\{\mu(v)=1\}$. Take~$\delta$ small and~$A$ large. Charging~$\Tmin$ per edge on the middle path, the total saving is at least a fixed positive multiple of~$S$. The constants~$\delta,A,D$ and this multiple depend only on the norm, the lower bound in~\eqref{b:strictest} and~$\kappa$. This contradicts the choice of counterexamples and proves the lemma.
\end{proof}

\begin{proof}[Proof of Proposition~\ref{s:save}]
Choose~$S$ so large that the exceptions preceding Lemma~\ref{s:detour} cost less than~$\epsilon$ in~\eqref{s:except} for large~$n$ and~$c_* S>6$. Take~$m$ sufficiently large after~$S$. Use the detour on the translated route~$\pi_1$. All the translated destinations of its middle path are unused. Everywhere on the two connecting paths a transferred edge has either its own copy or a fresh independent value. Require every fresh destination used in this detour to have value at most~$\Tmin+\eta_S$. There are at most~$C_D S^2$ traversals since the three paths are simple and confined to the indicated square. Choose~$\eta_S>0$ with~$C_D S^2\eta_S\le1$. Any fresh edge in the connecting paths increases the old weight by at most~$\eta_S$, and on the middle path the cost exceeds the one used in the lemma by at most~$\eta_S$ per edge.

Conditionally on the old field the required event has probability at least~$\nu([\Tmin,\Tmin+\eta_S])^{C_D S^2}=:p_*>0$. The saving exceeds five. All other traversals transfer at expense at most~$L_m(c)$, and~$\pi_1$ cost at most~$U+3$. The changed endpoint terms cost at most~$e$. This proves~\eqref{s:saving}.
\end{proof}
`)
await eval(load("te"))("separate",s=>s.replaceAll("z_i'",'z^{(i)}').replaceAll("z_1'=z'", "z^{(1)}=z'").replaceAll("z_2'=z$", "z^{(2)}=z$"))
store("b2","intro basic contact firstsmooth orient separate")
await eval(load("build"))(load("b2"));await eval(load("checkbk"))("orient separate")
await eval(load("b"))("grep 'fig:cone' out/test.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.0 seconds
Output:



test words 10922 lines 953 labels 101
undefined 18 d:rare, rates, redraw, u:R, u:Rbound, u:cap, u:coerc, u:extend, u:factor, u:local, u:orient, u:pair, u:reg, u:strict, u:tail, u:timeR, u:upper, u:width
unused 43 b:D, b:heavysec, b:monge, b:oblique, b:product, basics, c:J, c:contact, c:flat, c:int, c:integration, c:move, c:order, c:regular, c:top, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, s:band, s:cone, s:loss, s:lossdef, s:orient, s:strip, s:stripbd, s:switch, s:tests, th:bm, th:coll, th:main, th:tails, th:wander, u:cov, u:gradmu, u:smooth, u:vert, u:wactual
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
LaTeX Warning: There were undefined references.
Output written on test.pdf (24 pages, 424090 bytes).
Pages:           24
File size:       424090 bytes

shape: 5 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 2 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

\newlabel{fig:cone}{{2}{21}{A switch in scaled coordinates, schematically. The two incoming paths approach the shaded cone. The short directed segment lies beyond its upper edge. The dotted traversal has net crossing number one with~$\pi _2$, putting this segment on the left of the oriented path.\relax }{figure.caption.115}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:45:34</summary>

````text
<current_time_reminder>It is 2026-12-13 08:45:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:45:38*

````text
exec
await eval(load("bv"))([21],875)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:45:38</summary>

````text
<current_time_reminder>It is 2026-12-13 08:45:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:45:48*

````text
exec
await eval(load("te"))("separate",s=>s.replace("(-.25,-.16)","(-.25,-.055)").replace("(-.53,.20)","(-.53,.115)").replace("(-.93,-.33)","(-.96,-.50)").replace("(-2.31,-.92)","(-2.33,-.96)").replace("(-1.5,-1.1)","(-1.5,-1.18)").replace("(-1.60,.31)","(-1.60,.25)"))
await eval(load("bf"))("notes/figures.md",`Rendered c:arms at width 830; labels legible, caption matches exact K2,3. Rendered u:tilt at 860, exact contacts no overlaps. s:cone test p21 875, found initial last blue vertex too low, moved up to -.055 and red to .115 to ensure cone location, text moved. Later recheck final.
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:45:48</summary>

````text
<current_time_reminder>It is 2026-12-13 08:45:48 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:46:00 UTC

The new argument for a saving is on the page. It places a short detour just outside the cone of possible incoming directions. The key check is that both competing paths can reach that detour at the cost predicted by the same supporting line. I’ve also drawn the geometry and corrected a path in the figure after checking its coordinates.

*Tool call — 2026-12-13 08:46:34*

````text
exec
await eval(load("tx"))("pin",String.raw`\section{Pinning the destination}\label{s:pin}

To use the saving at a switch we want the two paths to meet. We arrange this by a small penalty for distance from a common terminal height. The strength of the penalty tends to zero. This permits small changes of the terminal height in the comparison, but still ensures that an optimal terminal vertex for one path is nearly optimal for the other.

Fix~$c_0>0$ and~$C_0<\infty$. Use an interval of starts of radius~$l$, an interval of terminal heights of the same radius about~$a_0$, and a slope~$p$ with
\begin{equation}\label{p:regime}
 \begin{gathered}
 n^{c_0}\le l\le C_0 n\,,\qquad |a_0|\le C_0 n\,,\qquad
 |p|\le\mv-2\kappa\,,\\
 \sup_{|y-a_0|\le3l}|g'(y/n)-p|\le(\log n)^{-40}\,.
 \end{gathered}
\end{equation}
For an arbitrary deterministic centering~$b_0$ let
\begin{equation}\label{p:pin}
 F_i(a)=\min_{y\in\Z}\{D_n(i,y)-p(y-i)+\lambda|y-a|\}-b_0\,,
 \qquad \lambda=(\log n)^{-3}\,.
\end{equation}
We suppress~$n,p,\lambda$ in these costs. In contrast with~\eqref{c:flat}, the argument~$a$ is the terminal height preferred by the penalty, called the pin.

\begin{proposition}\label{p:small}
Use either choice of~$m$ in Section~\ref{s:m}, fixing one sufficiently large constant in the second choice. Suppose~$H\to\infty$, $H=o(l)$ and
\begin{equation}\label{p:hyp}
 \PP(|F_i(a)|\le H/4)\ge0.95
 \qquad\text{for all }|i|\le l\,,\quad |a-a_0|\le l
\end{equation}
with integer~$i,a$. Then for all sufficiently large~$n$,
\begin{equation}\label{p:concl}
 H^2\ge c l/m\,.
\end{equation}
The constant is uniform in~$l,a_0,p,b_0$ in the indicated ranges.
\end{proposition}

This estimate concerns probability only. No moment bound on the exceptional part of the costs in~\eqref{p:hyp} is needed.

\subsection{Using the same terminal vertex}

\begin{lemma}\label{p:same}
For any~$i<j$ in~$[-l,l]$ and~$|a-a_0|\le l$, with probability tending to one an optimal terminal vertex for~$F_i(a)$ can be used for~$F_j(a)$ at additional cost at most one. Convergence is uniform in the indicated indices.
\end{lemma}

\begin{proof}
\step{Two comparisons with flat costs}
For~$q=p\pm\lambda/2$ put
\begin{equation*}
 Z_q(y)=\min_{k\in\Z}\{D_n(k,y)+q(k-y)\}\,.
\end{equation*}
These have the law of~$F_{n,q}(-y)$ as processes in~$y$, by rotation of the strip. Take first~$q=p-\lambda/2$. With probability tending to one any optimizing start~$k_+$ in~$Z_q(a)$ lies above both~$i,j$. Indeed at~$s=(a-j)/n$ we have~$g'(s)\ge q+\lambda/3$ by~\eqref{p:regime}. Thus~$g(v)-qv$ is increasing for~$v\ge s$, and taking~$v=s-c_1\lambda^4$ decreases it below its value at~$s$ by at least~$c_2\lambda^5$, by the~$1/4$-H\"older bound. The advantage~$c_2 n\lambda^5$ beats rounding and the simultaneous errors from Proposition~\ref{b:ordinary} and~\eqref{s:stripbd} on bounded slope ranges. The strip upper bound is needed only at the competitor, where~$|g'|\le\mv-\kappa$. For the other starts the free lower bound suffices. Slopes outside a sufficiently large bounded range are excluded by~$|q|\le\mv-\kappa$ and~\eqref{b:tail}, summing the exponential bounds. Similarly for~$q=p+\lambda/2$ an optimizer is below both sources.

For~$y>a$, use~$q=p-\lambda/2$. Planarity gives for~$k=i,j$
\begin{align*}
 D_n(k,y)-D_n(k,a)
 &\ge D_n(k_+,y)-D_n(k_+,a)\\
 &\ge Z_q(y)-Z_q(a)+q(y-a)\,.
\end{align*}
Thus the net deterministic increase after the linear subtraction and the penalty is~$\lambda(y-a)/2$. By Theorem~\ref{c:stat},
\begin{equation*}
 \left\|\max_{0\le h\le D}|Z_q(a+h)-Z_q(a)|\right\|_2
 \le C\sqrt D\log(2D)\qquad(D\ge1)\,.
\end{equation*}
Indeed round~$D$ up to a power of two and telescope each difference on the dyadic grid. At each level the maximum increment is bounded in~$L^2$ by the square root of the sum of the second moments, at most~$C\sqrt D$. The penalty therefore excludes all~$y>a+L$ from both minimizations except with probability
\begin{equation*}
 o(1)+C(\log L)^2/(\lambda^2 L)
\end{equation*}
by summing over ranges~$[2^j L,2^{j+1}L]$. Apply the reversed argument below~$a$ and use~$L=\lceil(\log n)^{16}\rceil$.

\step{The difference varies little near the pin}
By~\eqref{b:monge} the difference~$D_n(i,y)-D_n(j,y)$ is nondecreasing in~$y$. We show that its expected oscillation on~$[a-L,a+L]$ tends to zero. The sequence~$d_n(y)=\E D_n(0,y)$ is convex by the same planar inequality at adjacent starts and translation invariance. Also
\begin{equation}\label{p:mean}
 |d_n(y)-ng(y/n)|\le C\sqrt n\log(2+n)
 \qquad\text{if }|g'(y/n)|\le\mv-\kappa
\end{equation}
by Proposition~\ref{b:ordinary} and~\eqref{s:stripbd}, with the exceptional contribution controlled by the prescribed path second moment. Each adjacent difference in the region~$|g'(y/n)|\le\mv-3\kappa/2$ is therefore within~$C n^{-1/16}$ of~$g'(y/n)$ by testing the two secants of length~$\lceil n^{3/4}\rceil$ in~$y$ and using~$C^{1,1/4}$ regularity.

Apply~\eqref{p:regime} at the arguments shifted by~$i,j$, using~$L=o(l)$. By monotonicity of the random difference, the expected oscillation is bounded by
\begin{equation*}
 C L\big(n^{-1/16}+(\log n)^{-40}\big)=o(1)\,.
\end{equation*}
Thus with probability tending to one this difference varies by at most one. Since the terminal penalty is common and the starting adjustments are constant in~$y$, this proves the claim.
\end{proof}
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:46:34</summary>

````text
<current_time_reminder>It is 2026-12-13 08:46:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:47:08*

````text
exec
await eval(load("tx"))("pin",String.raw`
\subsection{Integration and summation by parts}

Use two starts~$i<j$ in~$[-l,l]$ at distance at least~$l/10$, and the same pin~$a$ for both. In the new field for the outward comparison take starts~$i-m$ and~$j$ and pins~$a-m$ and~$a$, respectively. Then the endpoint terms on transferred routes are unchanged, so~$e=0$ in Proposition~\ref{s:save}. The use of a common pin in the old field is essential for the comparison there. The two pins can differ in the new field.

Here is first the integrated inequality without truncating the costs. Put
\begin{equation*}
 \Phi_H(v)=\int_0^v\clip_H(s)\,\diff s\,,\qquad
 \clip_H(s)=\max(-H,\min(s,H))\,.
\end{equation*}
Whenever~$10\le H=o(l)$ and~$\PP(|F_i(a)-F_j(a)|\le H-3)\ge3/4$, we have
\begin{equation}\label{p:rawgain}
 \E\Phi_H(F_{i-m}(a-m)-F_j(a))
 \ \ge\ \E\Phi_H(F_i(a)-F_j(a))+b_*
\end{equation}
for some fixed~$b_*>0$ and all large~$n$. Each expectation here uses a single ordinary strip field.

To see this, put~$\Delta=F_i(a)-F_j(a)$ and use~$\Delta+1<c<\Delta+2$ on the event in question, so~$c\in[-H,H]$ and~$U=F_i(a)$. With probability tending to one the upper source starts at a strict vertex of type~$2$ for all such lags. Indeed~$d(s_i,s_j)\ge\mv(j-i)-o(l)$ in probability by~\eqref{b:tail}, and~$|p|\le\mv-2\kappa$. Take a geodesic of family~$2$ to the optimal terminal vertex for family~$1$ given by Lemma~\ref{p:same}. Its cost with the lag is at most~$U+3$, and the terminal vertex has strict type~$1$. Thus the switch event has integrated probability at least~$3/4-o(1)$ over~$[-H,H]$. This is an integral over a unit interval in each favorable field, so the exceptional probabilities are paid only once.

Use Proposition~\ref{s:save} with~$\epsilon=1/10$ and Lemma~\ref{s:losslem}, taking the fixed~$m$ large after the saving probability is fixed in the second choice. We get
\begin{equation*}
 \int_{-H}^H\E(U'-U)\,\diff c\le-b_*
\end{equation*}
for some~$b_*>0$. Formula~\eqref{c:int} reads
\begin{equation*}
 \int_{-H}^H\min(f,g+c)\,\diff c=H(f+g)-H^2/2-\Phi_H(f-g)\,.
\end{equation*}
The new field has the ordinary law for each lag, and~$F_{i-m}(a-m)$ and~$F_i(a)$ have the same marginal law by translation invariance. Apply the identity in expectation in the two fields to get~\eqref{p:rawgain}.

\begin{proof}[Proof of Proposition~\ref{p:small}]
We give a bounded version of the argument. Use starts~$i<0$ and zero, with~$-l/2\le i\le-l/4$. Set
\begin{equation*}
 K(f,g)=\int_{-H}^{H}\clip_H(\min(f,g+c))\,\diff c\,,
 \qquad |K(f,g)|\le 2H^2\,.
\end{equation*}
Clipping is increasing and one-Lipschitz. On the event~$|F_i(a)|,|F_0(a)|\le H/4$, of probability at least~$0.9$, the saving in the unit lag interval still gives
\begin{equation*}
 \clip_H(U')\le\clip_H(U)+L_m(c)-2
\end{equation*}
on success, since~$U=F_i(a)$ is at least two above the lower cutoff. Elsewhere we have the same bound without the saving term. Taking expectations as above proves, for a fixed~$b_*>0$,
\begin{equation}\label{p:clipgain}
 \E K(F_{i-m}(a-m),F_0(a))\le \E K(F_i(a),F_0(a))-b_*\,.
\end{equation}

Write~$k=i-m$. We need the left side with the original pin~$a$. The change due to moving the pin from~$a$ to~$a-m$ in its first entry has the form, before expectation,
\begin{equation}\label{p:pinchange}
 L_a\big(\clip_H(F_k(a-m))-\clip_H(F_k(a))\big)+O(\lambda^2 m^2)\,,
 \qquad
 L_a=\int_{-H}^{H}\one_{\{F_k(a)\le F_0(a)+c\}}\,\diff c\,.
\end{equation}
Indeed~$|F_k(a-m)-F_k(a)|\le\lambda m$, so the formula is exact in the integrand except on a set of lags of length at most~$\lambda m$ where the error is at most~$2\lambda m$.

By planarity and convexity of the penalty, $F_k(a)-F_0(a)$ is nondecreasing. This is the Monge inequality~\eqref{b:monge}, preserved under composition with the penalty by taking the minimum over the intermediate heights. Thus~$L_a$ is monotone and between zero and~$2H$. Each partial sum over consecutive~$a$ of the clipped difference is bounded by~$2mH$ by cancellation. Summation by parts gives an absolute bound on the average pin change over the indicated interval of~$a$ of
\begin{equation*}
 C mH^2/l+2\lambda^2m^2\,.
\end{equation*}
Average~\eqref{p:clipgain} also over consecutive~$i$ in the stated range with step~$-m$. The remaining differences telescope with average bounded by~$C mH^2/l$ since~$K$ is bounded. We obtain~$b_*\le C mH^2/l+2\lambda^2m^2$. Since~$\lambda m\to0$, this proves the proposition.
\end{proof}
`)
await eval(load("build"))(load("b2")+" pin");await eval(load("checkbk"))("pin")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.6 seconds
Output:


test words 12060 lines 1091 labels 112
undefined 18 d:rare, rates, redraw, u:R, u:Rbound, u:cap, u:coerc, u:extend, u:factor, u:local, u:orient, u:pair, u:reg, u:strict, u:tail, u:timeR, u:upper, u:width
unused 44 b:D, b:heavysec, b:oblique, b:product, basics, c:J, c:contact, c:integration, c:move, c:order, c:regular, c:top, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, p:concl, p:mean, p:pin, p:pinchange, s:band, s:cone, s:loss, s:lossdef, s:orient, s:pin, s:strip, s:switch, s:tests, th:bm, th:coll, th:main, th:tails, th:wander, u:cov, u:gradmu, u:smooth, u:vert, u:wactual
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
LaTeX Warning: There were undefined references.
Output written on test.pdf (27 pages, 443231 bytes).
Pages:           27
File size:       443231 bytes

shape: 2 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:47:11</summary>

````text
<current_time_reminder>It is 2026-12-13 08:47:11 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 08:47:29</summary>

**Testing tree-free majorant**

</details>

#### Astra — 2026-12-13 08:47:31 UTC

I found a way to shorten the argument against flat sides. The earlier proof controlled all destinations at once using a branching construction. The new comparison only needs a probability estimate for each fixed destination. Two chords, one in each endpoint direction of the slope interval, should suffice. I’ll check the rounding and lower-tail estimates explicitly.

*Tool call — 2026-12-13 08:48:09*

````text
exec
await eval(load("bf"))("notes/movement.md",`08:47 new simplification after clipping. No need for sup H_0 over all pins, so no tree nor angular lower bound beyond w/3. For each fixed (i,a), |i|,|a−nt|≤w/8, y=a is displacement at fraction θ∈[1/4,3/4] of [t−,t+], two macroscopic chords suffice, R+ interpolation shift, d-T, upper positive part expectation H0. Lower negative part via E X≥0 immediate. Lemma p:same confines optimizers to L=(log n)^16 uniformly per pair, cost X(a)+O(log^16 n) with high prob from prescribed connection. Pin H→∞ enough. Covers w=O(n) and all conditions. Deterministic V inequality derivative widths may discontinuous, choose j=log(4e^{l-L}u/v) for v≥4u, clamp to l0. 
`,">>")
await eval(load("tx"))("flatness",String.raw`\section{How flat can the shape be?}\label{f:flat}

We have seen that the shape cannot bend too sharply. We next show that it cannot be too flat. The two sides of the argument are probabilistic. A nearly constant derivative on an interval lets us estimate the passage times there using only the two extreme slopes. If the derivative rises quickly just outside this interval, these extreme slopes have small fluctuations by Theorem~\ref{u:upper}. But then the passage times in the whole interval would be too concentrated for Proposition~\ref{p:small}.

\begin{theorem}\label{f:shape}
Under~\eqref{U}, for some~$2\le P<\infty$ and~$c>0$,
\begin{equation}\label{f:power}
 g(t+v)-g(t)-g'(t)v\ge c|v|^P
 \qquad(|t|\le1,\ |v|\le1)\,.
\end{equation}
In particular the unit ball of~$\mu$ is strictly convex, and~$\mu$ and its dual norm are both~$C^{1,\alpha}$ on the unit circle for some~$\alpha>0$.
\end{theorem}

A consequence at this point of the proof is a uniform improvement by a power over the square root scale. We set~$\rho=1/10$ in~\eqref{u:R} for the rest of the argument, unless indicated otherwise. Theorem~\ref{u:regshape} with~$\epsilon=1/4$ gives~$\dd_t(v)\le C|v|^{5/4}$, and~\eqref{f:power} will give the reverse bound with exponent~$P$. Hence, by substitution in~\eqref{u:R},
\begin{equation}\label{f:rough}
 c n^{1/6}\le R(n,t)\le B(n,t)\le C n^{1/2-\xi}\,,
 \qquad \xi=\frac1{4P-2}\,,\quad |t|\le1\,.
\end{equation}
The same holds on any fixed bounded slope interval by~\eqref{u:change} and symmetry. Theorem~\ref{u:upper} then gives an upper bound~$C n^{1/2-\xi}$ on the standard deviation and mean error in all directions. In later sections we will return to~$R$ itself.

\subsection{Using only the extreme slopes}\label{f:extremes}

Suppose~$n^{c_0}\le w\le C_0 n$, with~$c_0>0$ fixed. For a bounded slope~$t$ take
\begin{equation}\label{f:interval}
 t_\pm=t\pm\frac{w}{2n}\,,\qquad p=g'(t)\,,\qquad
 |p|\le\mv-2\kappa\,,\qquad
 \max_\pm |g'(t_\pm)-p|\le(\log n)^{-40}\,.
\end{equation}
Set
\begin{equation}\label{f:H}
 E=n\max_\pm\big(g(t_\pm)-g(t)-p(t_\pm-t)\big)\,,\qquad
 H_0=E+B(n,t_-)+B(n,t_+)\,.
\end{equation}

\begin{lemma}\label{f:obst}
Under~\eqref{f:interval}, for either choice in Section~\ref{s:m}, with one sufficiently large constant~$m$ in the second choice,
\begin{equation}\label{f:obstruction}
 H_0^2\ge c w/m
\end{equation}
for all sufficiently large~$n$. The constant is uniform over the indicated parameters for fixed~$c_0,C_0,\kappa$ and slope bound.
\end{lemma}

\begin{proof}
It suffices to treat~$H_0\le\sqrt w$. Use~\eqref{p:pin} with~$a_0=nt$, $l=w/8$, $b_0=n(g(t)-pt)$. We can decrease~$c_0$ in~\eqref{p:regime} to account for the factor eight. Fix any~$|i|\le l$ and~$|a-nt|\le l$. First we show that
\begin{equation}\label{f:two}
 X=D_n(i,a)-\ell_t(z_a-s_i)
 \qquad\text{satisfies}\qquad \E|X|\le C H_0\,.
\end{equation}
The slope~$(a-i)/n$ is a convex combination of~$t_-$ and~$t_+$ with both coefficients in~$[1/4,3/4]$. Use two successive chords with these slopes and the corresponding fractions of the length~$n$, rounding the intermediate vertex. The sum of the two norms minus~$\ell_t$ of the total displacement is at most~$E+C$. The positive parts of the errors of the free costs from these norms have expectations bounded by~$C(B(n,t_-)+B(n,t_+))$ by Theorem~\ref{u:upper}, \eqref{u:timeB} and~\eqref{u:change}, since rounding changes the slopes by~$O(1/n)$.

Use paths in the two substrips between the successive columns. The cost of this restriction has expectation at most~$C(\log n)^C$ by~\eqref{s:stripbd}, \eqref{f:interval} and the prescribed path second moment on the exceptional event. This is~$o(H_0)$ since~$H_0\ge c n^\rho$. The two paths bound~$\E X_+$ by~$C H_0$. On the other hand~$\E X\ge0$ by subadditivity and support, proving~\eqref{f:two}.

The proof of Lemma~\ref{p:same} confines the optimizer of~$F_i(a)$ to within~$L=\lceil(\log n)^{16}\rceil$ of~$a$, with probability tending to one uniformly in the chosen indices. A prescribed connection between these two terminal vertices costs at most~$C L$ with probability tending to one, simultaneously over these possibilities, by~\eqref{b:pres}. Consequently~$X-C L\le F_i(a)\le X$ with probability tending to one. The estimates are uniform for each fixed pair. No simultaneous bound over all pairs is needed in~\eqref{p:hyp}.

Take~$H=C_1 H_0$ with~$C_1$ sufficiently large. Equation~\eqref{f:two} and Markov's inequality give~\eqref{p:hyp}, and~$H\to\infty$ with~$H=o(l)$. Proposition~\ref{p:small} proves~\eqref{f:obstruction}.
\end{proof}
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:48:09</summary>

````text
<current_time_reminder>It is 2026-12-13 08:48:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:49:00*

````text
exec
await eval(load("tx"))("flatness",String.raw`
\subsection{Intervals cut out by the derivative}\label{f:widths}

Choose~$q=g'(s_0)$ for~$|s_0|\le1$. For real~$l\ge l_0$ let
\begin{equation}\label{f:West}
 \begin{aligned}
 [t_-(l),t_+(l)]&=\{s:|g'(s)-q|\le e^{-l}\}\,,\\
 U_q(l)&=t_+(l)-t_-(l)\,,\qquad
 V_q(l)=\sup_{l_0\le j\le l}e^{-(l-j)} U_q(j)\,.
 \end{aligned}
\end{equation}
By~\eqref{u:vert}, taking~$l_0$ large enough, the slopes are uniformly bounded and all derivatives on these intervals have absolute value at most~$\mv-3\kappa$. Since~$g'$ is continuous and nondecreasing we have~$g'(t_\pm(l))=q\pm e^{-l}$. For now the inverse of~$g'$ may be multivalued. Both~$U_q$ and~$V_q$ are nonincreasing, and by~$C^{1,1/4}$ regularity
\begin{equation}\label{f:widthbd}
 c e^{-4l}\le U_q(l)\le C\,.
\end{equation}

The next lemma shows that the interval must shrink as the tolerance in the derivative decreases. We use~$V_q$ to retain control over the scales~$B(n,t_\pm)$ coming from earlier, wider intervals.

\begin{lemma}\label{f:shrink}
For some~$\epsilon>0$ and all sufficiently large~$l$, uniformly in~$q$,
\begin{equation}\label{f:shrinkbd}
 U_q(l)\le (1-\epsilon/M(l))V_q(l-L(l))
\end{equation}
with the following choices.
\begin{enumerate}
\item Assuming~$\cts_a$ for any fixed~$a>0$, take~$M(l)=l/(\log l)^4$ and~$L(l)=10\log l$.
\item Assuming~$\cts_{200}$, take~$M(l)=1$ and~$L(l)$ a sufficiently large fixed constant.
\end{enumerate}
\end{lemma}

\begin{proof}
Write~$L=L(l)$, $M=M(l)$ and~$u=U_q(l)$. Suppose~\eqref{f:shrinkbd} fails at arbitrarily large~$l$, with~$\epsilon\in(0,1/10)$ to be chosen. Then for~$\eta=2\epsilon/M$,
\begin{equation}\label{f:early}
 U_q(l-L)-u\le\eta u\,,\qquad
 U_q(j)\le 2 e^{l-L-j} u\quad (l_0\le j\le l-L)\,.
\end{equation}
Take~$L\ge2$. At either slope~$s=t_\pm(l)$ and for~$v\ge 2\eta u$,
\begin{equation}\label{f:rise}
 \dd_s(v)/v\ge c e^{-l+L}\,.
\end{equation}
Indeed on the outward side of~$s$ within distance~$\eta u$ the derivative has changed by at least~$e^{-l+L}-e^{-l}$. Integrate the difference from~$g'(s)$ over the remaining part of that half-interval, using nonnegativity of the tangent remainder on the other side. More generally, if~$l_0\le j\le l-L$ and~$v\ge 2U_q(j)$, then~$\dd_s(v)/v\ge c e^{-j}$ by the same argument.

Choose
\begin{equation}\label{f:select}
 n=\left\lceil e^{2l-L}/u\right\rceil\,,\qquad
 w=nu\,,\qquad Q=\sqrt w\,,\qquad t=\tfrac12(t_+(l)+t_-(l))\,.
\end{equation}
By~\eqref{f:widthbd}, $\log n$ is between~$l$ and~$7l$ for all large~$l$, and~$n^{1/8}\le w\le Cn$. The slopes in~\eqref{f:interval} are exactly~$t_\pm(l)$ and~\eqref{f:interval} holds since their derivatives differ by~$2e^{-l}$. The term~$E$ in~\eqref{f:H} is bounded by~$2nue^{-l}\le C Q e^{-L/2}$.

We bound~$B(n,s)$ at each of these two slopes. At any length~$1\le r\le n$, let~$v=R(r,s)^2/r$, so
\begin{equation}\label{f:rv}
 R(r,s)=\frac{v}{\dd_s(v)}\,,\qquad
 (n/r)^\rho R(r,s)=(nv)^\rho R(r,s)^{1-2\rho}\,.
\end{equation}
If~$v\le2\eta u$, the left side in the second identity is at most~$\sqrt{2\eta}\,Q$, since~$R(r,s)=\sqrt{rv}$. For~$2\eta u<v\le4u$, \eqref{f:rise} bounds it by~$C(nu)^\rho e^{(l-L)(1-2\rho)}$.

For~$v>4u$ take
\begin{equation*}
 j=\max\{l_0,\,l-L+\log(4u/v)\}\,.
\end{equation*}
Then~$j\le l-L$ and~$2U_q(j)\le v$ by~\eqref{f:early}. Thus
\begin{equation*}
 R(r,s)\le C e^j\le C e^{l-L} u/v\,.
\end{equation*}
The last inequality also holds at the cutoff~$l_0$, since~$v\le C$ by~\eqref{u:rough} and~$e^{l-L}u$ is bounded below by~\eqref{f:early} and~\eqref{f:widthbd} at~$l_0$. Equation~\eqref{f:rv} now gives the same bound as for~$v\le4u$ with the extra factor~$(u/v)^{1-3\rho}\le1$. This argument allows jumps of~$U_q$.

Taking the supremum and recalling~$Q\asymp e^{l-L/2}$ gives
\begin{equation}\label{f:smallB}
 H_0/Q\le C\big(\sqrt\eta+e^{-(1-2\rho)L/2}\big)\,.
\end{equation}
In the first case~$m$ in~\eqref{s:firstm} is at most~$C M$ and~$M e^{-(1-2\rho)L}\to0$. Thus~\eqref{f:smallB} contradicts~\eqref{f:obstruction} for~$\epsilon$ sufficiently small. In the second case first fix the constant~$m$ in Lemma~\ref{f:obst}. Take~$\epsilon$ small enough and~$L$ large enough in terms of it and the constants in~\eqref{f:obstruction} and~\eqref{f:smallB}. This again contradicts~\eqref{f:obstruction}.
\end{proof}

\begin{corollary}\label{f:firstwidth}
Under~\eqref{U}, uniformly in~$q$ as above,
\begin{equation}\label{f:initial}
 U_q(l)\le C\exp\big(-c(\log l)^3\big)\,.
\end{equation}
Under~$\cts_{200}$ we have, for some~$\alpha>0$,
\begin{equation}\label{f:finalW}
 U_q(l)\le C e^{-\alpha l}\,.
\end{equation}
\end{corollary}

\begin{proof}
By Theorem~\ref{c:main} the first choice in Lemma~\ref{f:shrink} is available. In either case
\begin{equation*}
 V_q(l+1)\le\max(e^{-1}V_q(l),U_q(l))
 \le(1-\epsilon/M(l))V_q(l-L(l))
\end{equation*}
for large~$l$. In the first case iterate at arguments between~$l/2$ and~$l$. There are at least~$c l/\log l$ factors, each bounded by~$1-c(\log l)^4/l$. This proves~\eqref{f:initial}. In the second case the factors and step lengths are constant, giving~\eqref{f:finalW}.
\end{proof}

In particular the unit ball is strictly convex. Any straight segment would contain a smaller segment in one of the charts~$|t|\le1$ after a lattice symmetry, with~$g'$ constant on an interval, contradicting~\eqref{f:initial}. A quantitative consequence we need is that for each fixed~$\gamma>0$ and~$K>0$, unit vectors~$e,e'$ satisfy for all large~$s$
\begin{equation}\label{f:angle}
 \mu(e)-\zeta(e')\cdot e\le s^{-\gamma}
 \quad\Longrightarrow\quad
 |e-e'|\le(\log s)^{-K}\,.
\end{equation}
Indeed by~\eqref{s:dual} the supporting vectors differ by at most~$C s^{-\gamma/5}$. By strict convexity the map~$e\mapsto\zeta(e)$ on the circle has a uniformly continuous inverse on its image. Map~$e'$ by lattice symmetries to the slope chart with slope~$s_0$ of absolute value at most one. For large~$s$ the other vector is in the same chart with slope of absolute value belo
… [121 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:49:00</summary>

````text
<current_time_reminder>It is 2026-12-13 08:49:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:49:30*

````text
exec
await eval(load("tx"))("flatness",String.raw`
\subsection{Improving the estimate for contacts}\label{f:rate}

We now have enough control to follow a geodesic by chords \emph{at a prescribed scale}. This sharpens the probability estimate of Section~\ref{rates}, allowing a fixed displacement~$m$ in the second application of Lemma~\ref{f:shrink}.

\begin{proposition}\label{f:allC}
Under~\eqref{U}, $\mathcal R_K$ holds for every fixed~$K>0$. Consequently~$\cts_a$ holds for every fixed~$a>0$.
\end{proposition}

\begin{proof}
Use either choice of coordinates in Section~\ref{b:strips} for the rate in~\eqref{r:I}, but measure Euclidean lengths in physical coordinates. Put~$N=s^5$ and take~$z$ nearest to~$Nv$. Consider a geodesic from zero to~$z$. With probability at least~$1/2$ it has the properties required in Lemma~\ref{r:tilt}, and on the entire ball of radius~$C N$ about the origin, distances between vertices at Euclidean distance at most~$4s$ differ from the norm by at most~$s^{3/4}$. This follows from Proposition~\ref{b:ordinary}, Lemma~\ref{b:strict} and~\eqref{b:length}, using a polynomial union bound.

Cut the geodesic successively at first distance~$s$ from the previous cut up to rounding, retaining the last possibly shorter piece. Every nonfinal piece stays within distance~$s/(\log s)^M$ of its chord, for any fixed~$M>0$ and all sufficiently large~$s$. Indeed at any intermediate vertex the triangle of displacements has norm excess at most~$3s^{3/4}$. Subtract the supporting plane of the full chord. For the first displacement of length at least~$s^{9/10}$ the hypothesis of~\eqref{f:angle} holds with~$\gamma=1/10$, and we can take the exponent there larger than~$M+2$. Shorter displacements already satisfy the claim. The first-exit property ensures the projection along the chord is no farther than the far endpoint up to rounding.

The list of cuts has at most~$C N/s+1$ entries apart from the first and at most~$\exp(C (N/s)\log s)$ possibilities by specifying the integral displacements. Cover a nonfinal piece by the indicated tube about the chord with two units added, and the final one by a ball of radius~$2s$. These sets depend only on the list. Thus some deterministic set satisfies the hypotheses of Lemma~\ref{r:tilt} at length~$N$ with
\begin{equation*}
 H\le C (N/s)\log s\,,\qquad V\le C N s/(\log s)^M\,,
\end{equation*}
since the~$O(s^2)$ edges for the last piece are absorbed. Choose~$J>K+2$, $M>2J$ and~$\alpha=(\log s)^J/s$. Then~$V\alpha^2\le C N/s$, so~$I_v(c_3\alpha)\le C(\log s)/s$. By convexity and nonnegativity, all secants on~$[0,1/s]$ have slope at most~$C(\log s)^{1-J}$. This proves~\eqref{r:flat}. Apply Proposition~\ref{d:imp} for the second assertion.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{f:shape}]
We have proved~\eqref{f:initial} using only Theorem~\ref{c:main}. Now Proposition~\ref{f:allC} gives~$\cts_{200}$, so~\eqref{f:finalW} holds. Thus for~$|t|\le1$ and~$|v|\le1$,
\begin{equation*}
 |g'(t+v)-g'(t)|\ge c |v|^{1/\alpha}\,.
\end{equation*}
Indeed take~$q=g'(t)$ and~$e^{-l}$ equal to the difference on the left when this is small and positive. The interval in~\eqref{f:West} contains both slopes. For larger differences use~$|v|\le1$. Decrease~$\alpha$ to at most one if necessary. Integration gives~\eqref{f:power} with~$P=1+1/\alpha$.

For the assertion about the dual norm~$\mu^*(q)=\sup_{\mu(v)\le1} q\cdot v$, the last estimate and symmetry give a H\"older inverse to~$e\mapsto\zeta(e)$ on its image on the unit circle. For nearby vectors use a common chart with the first slope of absolute value at most one, as in~\eqref{f:angle}. Strict convexity makes the maximizer unique at each~$q\ne0$, hence it is~$\nabla\mu^*(q)$. Its unit direction corresponds to~$q/\mu^*(q)$ under this inverse. Rescaling to norm one preserves H\"older continuity.
\end{proof}

From now on every bounded interval of slopes has~$|g'|\le\mv-\kappa$ for some~$\kappa>0$, by strict convexity. In particular~\eqref{s:stripbd} is available on every such interval.
`)
store("b3","intro basic contact rate change upper trials balance firstsmooth orient separate pin flatness")
await eval(load("checkbk"))("firstsmooth flatness");await eval(load("build"))(load("b3"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.6 seconds
Output:


shape: 6 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 2 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

test words 23496 lines 2174 labels 236
unused 66 b:D, b:heavysec, basics, c:J, c:contact, c:integration, c:move, c:regular, c:top, d:gain, f:extremes, f:firstwidth, f:flat, f:rate, f:rough, f:select, f:widths, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, p:concl, p:mean, p:pinchange, r:finite, r:one, r:rate, s:band, s:cone, s:loss, s:lossdef, s:orient, s:pin, s:strip, s:switch, s:tests, th:bm, th:coll, th:main, th:tails, th:wander, u:Z, u:adapt, u:avg, u:bal, u:cell, u:central, u:comp, u:cov, u:dd, u:gradmu, u:grow, u:large, u:pen, u:record, u:scales, u:shift, u:short, u:smooth, u:sym, u:wactual
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
Output written on test.pdf (54 pages, 624912 bytes).
Pages:           54
File size:       624912 bytes

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:49:34</summary>

````text
<current_time_reminder>It is 2026-12-13 08:49:34 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:49:41 UTC

The two-chord argument works in the draft. The lower-tail step comes from the nonnegative mean after subtracting the supporting line, so the positive-part estimate controls the absolute error too. The first 54 pages now compile together, through the proposed strict-convexity and power bounds. I’ll next check where the upper and lower fluctuation scales meet.

*Tool call — 2026-12-13 08:49:43*

````text
exec
await eval(load("b"))("wc -l src/*.tex; ls ../review; cat ../intrinsic-check.md; sed -n '119,180p;264,275p;313,325p' ../../intrinsic.tex",3099)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3668)
Total output lines: 165

    93 src/00.tex
   268 src/balance.tex
   127 src/basic.tex
    41 src/bibliography.tex
   169 src/change.tex
   220 src/contact.tex
    76 src/firstsmooth.tex
   188 src/flatness.tex
     7 src/front.tex
   110 src/intro.tex
   124 src/orient.tex
   137 src/pin.tex
   167 src/rate.tex
   153 src/separate.tex
   113 src/trials.tex
   172 src/upper.tex
  2165 total
aperture
aperture-log.txt
brownian.md
channels
channels-log.txt
cites.py
core.md
corridors
corridors-log.txt
crowding
crowding-log.txt
directions
encounters
encounters-log.txt
errata.md
exchange
exchange-log.txt
facet.md
gates
gates-log.txt
intrinsic
intrinsic-log.txt
lattice
lattice-log.txt
layers
layers-log.txt
local.md
localG.md
marks
marks-log.txt
outward
outward-log.txt
peano
peano-log.txt
portal
portal-log.txt
power
power-log.txt
pressure.md
profiles
profiles-log.txt
regularity
regularity-log.txt
response
response-log.txt
scales
scales-log.txt
scope.md
support
support-log.txt
tails.md
ties
ties-log.txt
useful
useful-log.txt
2026-12-13 03:06 v1 frozen, proposed. Own review only. /timestamps/20261213T030608Z-intrinsic-v1, V8 load("otsintrinsic"). Depends on corridors v2, scales v2, power v1. 
- Applications of shift from power with population starts use G1,G2 physical slope p'=secant+γ/Q+O(1/Q), difference made strictly increasing by ±n^-4 i, truncated starts |i|≤n^{1−ξ/2}, omitted margin cost o(n^−A) via Q≤n^.5−ξ. Correct labels and erasure for all intervals from corridors. Activation extends to weak penalties; rough cone via comparison at each actual start, O(n^−c) tilt perturbation. Lag |c|≤3δQ and neighborhood events guarantee first reaches upper start late, strict prefixes lower by cW for any optimal starting site by comparing offers at own site. Integrated loss small fixed m, cost per lag O(m/Q), intersection goes to zero. Singletons pinned λ fixed terminal: first proba common optimizer ≤1 slack via power estimated Monge. Truncate ψ(U) before lag integration yields bound m H² /w via summation by parts even without L². 
- Independent epigraph strip subsequences at rational h, topology one-point compactification, all estimates via scales. No true central negative at any fixed h ⇒ deterministic linear support γ via arbitrary finite combos, positive probability via Harris connectors, rational caps and integer counts after scaling, bounded return duration. Slope ≤1 via h large f(±1)=1. Nonnegative A_h epigraph; zero existence events FKG. Common Y interval hit from separated I,J independent via BK + no intersection of optimizing paths at vanishing costs with soft penalties M fixed high slope M/Q. If no deterministic zero, local finiteness via pairwise independence and Chebyshev on neighborhoods with positive empty prob, singleton impossible via enlarged Y. Independent slabs no common zero. But cheap chain total ≤C√k from uniform pair bound, total variatio
… [9484 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:49:43</summary>

````text
<current_time_reminder>It is 2026-12-13 08:49:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:50:04*

````text
exec
await eval(load("bf"))("notes/start.md",`08:49:45 UTC first 54 pp compiled with no warnings in scratch out/test.pdf "intro basic contact rate change upper trials balance firstsmooth orient separate pin flatness" = load("b3"), 236 labels, vocabulary checks clean (research draft front/title intentional). No stamped version until full manuscript integrated new version. See src, layout, BRIEF.md,SPINE.md,STYLE.md,NOTATION.md,notes/figures.md,notes/contact.md,notes/upper.md,notes/movement.md. All own review only. New unified proofs through power law under U standalone Kesten+Jacquet, no ABG even for C1 or strict convexity. t bounded unless |t|≤1 explicit, μ_v=μ(e₂). ρ=1/10 fixed henceforth. Namespaced labels \\eqref{u:...} etc. 3 diagrams TikZ checked drafts, recheck final. New \\dd_t for symmetric difference, D_n(i,j) strip face costs, \\mx{x} max norm, |x| Euclidean, T_{n,t}=T(0,(n,[nt])), [u]=floor(u+1/2), F_{n,q}(i)=min_j(D_n(i,j)−q(j−i)) flat. p=g'(t) unless expressly symmetric. \\ell_t(v)=g(t)v1+p(v2−tv1), P(v). \\cts_a integrated contact estimate (all a now). 1.54− etc read source. Crucial new: Lemma s:losslem, Prop s:save apply to ANY starting interval bounded prices strict increasing difference first minus second with common terminal price -p y+f1(y), Lip f1=o(1), |p|≤μ_v−2κ arbitrary plus |starts|≤C_0 n. m sufficiently large fixed via \\cts_200, separation condition m log n for switch. Lemma p:small clipped pin upper obstruction \\eqref{p:hyp} H=o(l)→∞, all pins |a−a0|≤l and starts |i|≤l with ≥0.95 chance |F_i(a)|≤H/4 imply H²≥ c l/m; F_i(a)=min(D_n(i,y)-p(y-i)+λ |y-a|)−b_0 any, λ=(log n)^−3, slope discrepancy ≤(log n)^−40 on |y−a0|≤3l suffices. Lemma p:same pins within log^16 n. No tree needed. \\eqref{f:rough} R≥cn^1/6 and B≤C n^.5−ξ. t arbitrarily bounded slopes, \\eqref{s:stripbd} D_n−T≤polylog n overwhelming. 
V8 tools b,br,bf,te,tx,build,bs,bv per above. eval(load("checkbk"))("names space") or () for all. First part all built. Next write negative and natural from intrinsic.tex plus regularity.tex using same hypotheses, no skip, try to simplify. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:50:05</summary>

````text
<current_time_reminder>It is 2026-12-13 08:50:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:50:09*

````text
exec
await eval(load("b"))("sed -n '378,647p' ../../intrinsic.tex",7621)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 9080)
Total output lines: 270

\section{Absence of negative returns}\label{zero}

\begin{prop}\label{negativeprop}
Fix~$C_*$. Along any sequence~$n\to\infty$ with~$|t|\le1$ and~$B(n,t)\le C_*R(n,t)$, there are a further subsequence, a fixed rational~$h>0$, and~$\eta>0$ such that
\begin{equation}\label{cheap}
 \PP(T_{[hn],t}<[hn]g(t)-\eta Q)\ge\eta,\qquad Q=R(n,t).
\end{equation}
\end{prop}

Suppose the contrary. Then we have a sequence on which for all fixed rational~$h>0$ and all~$\eta>0$ the probability in~\eqref{cheap} tends to zero. Use~$Q,W$ in~\eqref{Q}, postponing the choice of~$\gamma$.

\subsection{Limiting sets of available costs}

For each such~$h$ consider the random closed set in~$\R^3$
\[
 \{(x,y,z):\COST^n_h(x,y)\le z\}.
\]
Take a subsequence giving convergence in law of these sets for each~$h$, using the topology of closed subsets of the one-point compactification with the point at infinity included. This is just the Hausdorff topology on nonempty compact sets there, a compact metric space. We use its two elementary properties. Any finite limit of points of the sets belongs to the limiting set, and every finite point of the limiting set can be approached by points of the sets. When needed one can realize the convergence almost surely by the representation theorem for weak convergence on metric spaces. The limiting sets, omitting infinity, are upward closed in the last coordinate. They define lower semicontinuous extended costs~$\COST_h(x,y)$ by their epigraphs. They have finite lower bounds on compact sets almost surely by Lemma~\ref{cell}. At some points they may take value~$+\infty$.

The laws are invariant under simultaneous translations of~$x,y$, since the grid spacings tend to zero. Copies for disjoint consecutive strips can be taken independent. This follows by independence for every~$n$ and the phase and rounding observation after~\eqref{normbound}. The lower estimates of Lemma~\ref{cell} pass to the limits, enlarging cell windows by one if necessary. For example, on a realization of closed-set convergence, the existence of a pair of finite limiting cost strictly below a threshold in a cell requires such a pair in the enlarged cells for all sufficiently large~$n$. The stretched exponential bounds then apply.

We will use positive association for events that a compact rectangle of endpoint positions contains some pair of cost at most a given level, including after a continuous linear subtraction. We give details of passing this property to the limit. For a fixed compact set in the three coordinates, the distance from the random closed set to the compact set in the compactification is a continuous functional, and is increasing with respect to the weights before taking limits. Thus any finite number of events of hitting compact sets, and also of missing them, obey the corresponding positive association inequalities. Use continuous 
… [27635 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:50:09</summary>

````text
<current_time_reminder>It is 2026-12-13 08:50:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:50:19*

````text
exec
await eval(load("b"))("nl -ba ../../intrinsic.tex | sed -n '488,550p'",2683)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

   488	Under the assumption of absence of negative returns there is a deterministic~$v\in\R$ such that almost surely
   489	\begin{equation}\label{detzero}
   490	 \cA_1(x,x+v)=0\qquad\text{for all }x\in\R.
   491	\end{equation}
   492	\end{prop}
   493	
   494	\begin{proof}
   495	Let~$k$ be a large even integer and let~$\COST_1^{(j)}$ be independent copies of the limit for~$j=1,\dots,k$. Put~$\cA_1^{(j)}=\COST_1^{(j)}-\gamma(y-x)$. With probability at least~$3/4$ there is a sequence of real numbers~$x_0,\dots,x_k$, $x_0=x_k=0$, with
   496	\begin{equation}\label{chain}
   497	 \sum_{j=1}^k\cA_1^{(j)}(x_{j-1},x_j)\le C\sqrt k,
   498	\end{equation}
   499	for a constant independent of~$k$. To see this take a free path minimizing the central cost at length~$kn$. Its reduced cost is bounded above by~$C\sqrt k$ with probability at least~$0.95$ for large~$n$ by~\eqref{pair}. Cut at the first hits of the successive intermediate faces. For fixed~$k$ the cut positions are tight in the units~$W$ by the endpoint extension estimates of Lemma~\ref{cell}, applied to the two portions at each cut with lengths between~$1$ and~$k$. The cuts are at the indicated times even if the path later backtracks. We can retain a deterministic compact window depending on~$k$ with loss in probability below~$0.05$. Each piece costs at least the free distance of its endpoints, and hence at least the corresponding strip cost minus~$o_{\PP}(1)$ in reduced units, simultaneously for all these endpoints by~\eqref{strip}. The corrections with~$\gamma$ telescope to~$o(1)$. Now take closed-set limits for the independent strips. On the compact window, individual costs are bounded below in probability by Lemma~\ref{cell}, so we may restrict all of them to a compact interval at a further probability cost below~$0.05$, enlarging the constant in~\eqref{chain} if necessary. Existence of a chain in these compact sets passes to the limit by closedness. This proves~\eqref{chain} with the stated probability.
   500	
   501	By~\eqref{celllower} for the limiting costs, with high probability every such sequence satisfies
   502	\[
   503	 \sum_{j=1}^k|i_j-i_{j-1}|\le C_0 k,\qquad i_j=\lfloor x_j\rfloor .
   504	\]
   505	Indeed the total~$\gamma$ term vanishes, and one applies Lemma~\ref{sparse} with~$\epsilon<c_1/2$ for the coefficient in~\eqref{celllower}. The number of these integer lists is at most~$C_1^k$ by counting signs and compositions. At least~$k/3$ of the pairs of steps~$(2j-1,2j)$ have both step sizes in the integer list bounded by~$12C_0+1$.
   506	
   507	Suppose there were no deterministic zero pair. In two independent consecutive layers, almost surely there is no common position at which one zero path ends and another starts. This follows by conditioning on the locally finite terminal projection of the first layer for each bounded starting interval, and applying the singleton assertion of Lemma~\ref{locfinite} to the independent seco
… [6238 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:50:19</summary>

````text
<current_time_reminder>It is 2026-12-13 08:50:19 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 08:50:41</summary>

**Formulating general strip-scale conditions**

**Refining strip-scale conditions**

</details>

*Tool call — 2026-12-13 08:50:57*

````text
exec
await eval(load("be"))("layout",s=>s.replace("flatness\nnegative\nnatural","flatness\nwindows\nnegative\nzero\nnatural"))
await eval(load("bf"))("notes/intrinsic.md",`08:50. Intrinsic v1 §§2-7. Same order results with new simplifications. \\dd_t, R,B etc. Setup cell estimates at Q≈B≥R arbitrary, w solving n dd=Q, p_* sec secant vs p=g'(t), ℓ_* physical, w. Then Q=R, W=w=Q². Negative cheap sequence for rational dur h. For localG reuse exact lemmas with list of ingredients: s=unit n, Q between n^c and n^.5−c, W=Q²; |t| bounded, |p_*|≤μ_v−2κ; compact strip d−T≤o(Q) all powers on slopes t+O(W/n); cell lower ∀ fixed h partial in anchored unit incl sublinear Z_i, stretched tails, caps simultaneous strip/free C a^ρ→0, h=1 displacement 0,±.5 bounded moments, h integer central O(k^θ) with θ<1. s:save,s:losslem for soft, p:small clipped pin for fixed centers including O(W) shifts, uniform γ bounded thin. Sequence contradicts no negatives using epigraph at rationals with γ bounded by ±1/2 (can take C via point upper). Soft penalties M>10(1+C), truncate at n (N=[hn]) rather than A_n, shift plus m via moment-tail growth n/W≥n^{2ξ}. Use \\eqref{u:global}-like bounds and central upper directly, confirm layer independence. Use FKG + BK. Planar spatial superadditivity at diagonal and cap pass. Read Intrinsic lines 378-644 etc. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:50:57</summary>

````text
<current_time_reminder>It is 2026-12-13 08:50:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:51:55*

````text
exec
await eval(load("tx"))("windows",String.raw`\section{Fluctuations at the scale of a single second difference}\label{w:intrinsic}

The bound in Theorem~\ref{u:upper} uses an entire interval of lengths. We now show that the length at which the cost is measured suffices, and obtain a matching lower bound. We keep~$\rho=1/10$ and~$|t|\le1$.

\begin{theorem}\label{w:natural}
Under~\eqref{U}, uniformly for~$n\ge1$,
\begin{equation}\label{w:eqv}
 B(n,t)\asymp R(n,t)\asymp\sd T_{n,t}\,.
\end{equation}
For some~$\eta>0$ and all sufficiently large~$n$,
\begin{equation}\label{w:neg}
 \PP\big(T_{n,t}<ng(t)-\eta R(n,t)\big)\ge\eta\,.
\end{equation}
For all real~$s\ge r\ge1$,
\begin{equation}\label{w:growth}
 c(s/r)^\rho\le R(s,t)/R(r,t)\le\sqrt{s/r}\,,\qquad R(s,t)\ge c s^{1/4}\,.
\end{equation}
The norm on the unit circle is of class~$C^{1,1/2}$.
\end{theorem}

Consequently, a two-sided quadratic bound on the symmetric second difference at a single slope is equivalent to fluctuations of order~$n^{1/3}$ there. More generally, if~$\dd_t(u)\asymp u^p$ for small~$u>0$ then~$\sd T_{n,t}\asymp n^{(p-1)/(2p-1)}$. These follow from~\eqref{u:R} and~\eqref{w:eqv}. For the converse use~$s=u/\dd_t(u)^2$, so~$R(s,t)=u/\dd_t(u)$. This equivalence gives a way to ask which properties of the shape force an exponent, before deciding whether the other exponents can occur.

The main task is to get a positive probability of beating the time constant. We first prove the following at lengths for which the maximum over shorter lengths in~\eqref{u:R} is already controlled.
\begin{proposition}\label{w:cheap}
Fix~$C_*<\infty$. Along any sequence~$n\to\infty$, $|t|\le1$ with~$B(n,t)\le C_*R(n,t)$, there are a further subsequence, a fixed rational~$h>0$ and~$\eta>0$ such that
\begin{equation}\label{w:cheapbd}
 \PP\big(T_{[hn],t}<[hn]g(t)-\eta R(n,t)\big)\ge\eta\,.
\end{equation}
\end{proposition}

Here is the argument. If a negative cost after subtraction of the time constant were impossible in the limit, every limiting crossing cost would lie above a common linear function. After subtracting it, long paths of small total cost require consecutive strips to admit crossings of cost zero that join up. We will use the outward movement to show that such zeros are either too sparse to join up or so numerous that they violate the pinning estimate. Then, if~$B$ greatly exceeds~$R$ somewhere, the scale~$B$ must grow as slowly as~$s^\rho$ over a long range of lengths. We will use the cheap crossings from Proposition~\ref{w:cheap} to show this is impossible by a variance lower bound.

\subsection{Coordinates before the comparison of scales}\label{w:coord}

It will be convenient to have estimates also at lengths where~$B/R$ may be large. Suppose
\begin{equation}\label{w:regime}
 R(n,t)\le Q\,,\qquad C_*^{-1}B(n,t)\le Q\le C_*B(n,t)\,.
\end{equation}
Use the symmetric choice
\begin{equation}\label{w:sec}
 n\dd_t(w/n)=Q\,,\qquad
 p_*=\frac{g(t+w/n)-g(t-w/n)}{2w/n}\,,\qquad
 \ell_*(v)=g(t)v_1+p_*P(v)\,,
\end{equation}
where~$P(v)=v_2-tv_1$. As in~\eqref{u:wactual},
\begin{equation}\label{w:bounds}
 R(n,t)^2\le w\le Q R(n,t)\le Q^2\,,\qquad
 |p_*-g'(t)|\le Q/w\,.
\end{equation}
Now~$w/n$ tends to zero at a power rate by~\eqref{f:rough}. So does~$Q/w$, since~$\dd_t(u)/u\le C u^{1/4}$ for small~$u>0$.

Use~$(r,x)$ for a point with physical coordinates~$(nr,tnr+w x)$. In this and the next three sections, a reduced cost means that we subtract~$\ell_*$ on the actual displacement and divide by~$Q$. In particular the reduced norm at~$(r,x)$, $r>0$, equals~$r f(x/r)$ where~$f$ is the function of~\eqref{u:coerc} formed using~\eqref{w:sec}. Recall
\begin{equation}\label{w:f}
 |f(v)|\le |v|\quad(|v|\le1)\,,\qquad
 f(v)\ge |v|\quad(|v|\ge1)\,,\qquad r f(x/r)\ge|x|-2r\,.
\end{equation}
Write~$\COST^n_h(x,y)$ for the reduced cost in a strip of length~$N=[hn]$ from transverse position~$x$ on the first face to~$y$ on the last. The heights are~$wx$ and~$tN+wy$, required to be integers. Other arguments are assigned value~$+\infty$.

For fixed~$h>0$ we can change~$N$ by a bounded amount. On bounded transverse windows this changes costs by~$o_\PP(1)$ after rounding to the corresponding nearest vertices, by~\eqref{s:stripbd}, the triangle inequality for free costs and~\eqref{b:pres} for polynomially many bounded-length connections. The same applies to a common change of grid phase by~$O(1/w)$. In consecutive strips we center on the same line of slope~$t$, subtracting the first-face phase by integer translation when comparing laws. The omitted face edges give independence of the strip fields.

\subsection{Estimates on cells}\label{w:cell}

By~\eqref{u:tail}, \eqref{u:timeB} and~\eqref{u:change}, the error from the norm of the free cost for a fixed displacement~$(r,x)$ with bounded physical slope, in units of~$Q$, is at most
\begin{equation}\label{w:pair}
 C v^2\big(P_0(r)+\sqrt{|x|}\big)\,,\qquad
 P_0(r)=\begin{cases}r^\rho&0<r\le1\,,\\ \sqrt r&r\ge1\,,\end{cases}
\end{equation}
outside probability~$e^{-v}$ for~$v\ge1$. Indeed the term for changing slope by~$wx/(nr)$ is~$C\sqrt{w|x|}\le C Q\sqrt{|x|}$. For a rounding error of bounded size in the physical heights, the additional term before dividing by~$Q$ is bounded by~$C v^2$, even at the last scales. We record three consequences.

\begin{lemma}\label{w:caps}
From an anchor to a square of side~$\theta a$ centered directly ahead of it at time~$a$, $0<a\le1$, the free reduced costs to all lattice vertices of that square are at most
\begin{equation}\label{w:cap}
 C a^\rho v^2
\end{equation}
outside probability~$C e^{-v}$ for~$v\ge1$ and~$n$ sufficiently large depending on~$a$. Here~$\theta>0$ is fixed and small. This holds also in reverse, and for endpoints on opposite strip faces at distance~$[an]$ it holds for strip costs up to a further event of probability tending to zero.
\end{lemma}

\begin{proof}
Use exactly the nested squares of Lemma~\ref{u:connect} with~\eqref{w:pair} in place of~\eqref{u:pair}. The de
… [2463 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:51:55</summary>

````text
<current_time_reminder>It is 2026-12-13 08:51:55 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:51:59 UTC

I’ve separated the argument for the fluctuation scale into two questions. First, can a crossing beat the time constant by a fixed fraction of that scale with positive probability? Second, can a shorter length force a larger fluctuation bound? The draft will give each question its own proof.

*Tool call — 2026-12-13 08:52:37*

````text
exec
await eval(load("tx"))("negative",String.raw`\section{If no central crossing is cheap}\label{n:negative}

We start the proof of Proposition~\ref{w:cheap}. Suppose the assertion fails. There is then a sequence with~$B(n,t)\le C_*R(n,t)$ along which, for every fixed rational~$h>0$ and every~$\eta>0$, the probability in~\eqref{w:cheapbd} tends to zero. Set
\begin{equation}\label{n:scale}
 Q=R(n,t)\,,\qquad W=Q^2=w\,.
\end{equation}
Use the coordinates and centering of~\eqref{w:sec}. In particular~$|p_*-g'(t)|\le 1/Q$. We will study the limiting costs on this scale.

Even though the central costs are tight, at this point the shape could make some transverse displacements prohibitively expensive. We therefore take limits of the sets of available costs, permitting endpoints and values to vary together. This gives exactly the two properties needed for the proof. A limit of connections is available, and every available connection can be approximated.

\subsection{Limiting crossing costs}\label{n:epi}

For each rational~$h>0$ consider the random closed set in~$\R^3$
\begin{equation*}
 \epi\COST^n_h=\{(x,y,z):\COST^n_h(x,y)\le z\}\,.
\end{equation*}
Take a subsequence giving convergence in law of these sets for each~$h$. Use the space of closed subsets of the one-point compactification with the point at infinity included. It is a compact metric space in the Hausdorff distance for a compatible metric on the compactification. For deterministic convergence any finite limit of points of the sets belongs to the limiting set, and every finite point of the limiting set can be approached by points of the sets. When needed one can realize the convergence almost surely by the Skorokhod representation theorem.

The limiting sets, omitting infinity, are upward closed in the last coordinate. They define lower semicontinuous extended costs~$\COST_h(x,y)$ by their epigraphs. They have finite lower bounds on compact endpoint windows almost surely by Lemma~\ref{w:cells}. At some points they may take value~$+\infty$. The bounds~\eqref{w:low} pass to the limits, enlarging cell windows by one if necessary. For example, on a realization of closed-set convergence, the existence of a pair of finite limiting cost strictly below a given level in a cell requires such a pair in the enlarged cells for all sufficiently large~$n$. The stretched exponential bounds then apply. Conversely at a prescribed pair the limiting cost is bounded above by any subsequential limit of the costs at a sequence of rounded pairs, in a joint realization of convergence. In particular~$\COST_1(0,y)$ has finite moments for each~$|y|\le1$, by~\eqref{w:f}, \eqref{w:pair} and~\eqref{s:stripbd}.

The laws are invariant under simultaneous translations of~$x,y$, since the grid spacings tend to zero. Copies for disjoint consecutive strips can be taken independent. This follows by independence for every~$n$ and the phase and rounding observation in Section~\ref{w:coord}. Rotation by~$\pi$ preserves the law with the two arguments replaced by~$-y,-x$.

We will use positive association for events that a compact rectangle of endpoint positions contains some pair of cost at most a given level, including after a continuous linear subtraction. For a fixed compact set in the three coordinates, the distance from the random closed set to the compact set in the compactification is a continuous functional, increasing in the weights before taking limits. Thus any finite number of events of hitting compact sets, and also of missing them, obey the corresponding positive association inequalities. Use continuous monotone approximations of the distance tests. For cost intervals unbounded below, use increasing unions of bounded intervals. These arguments apply also to arbitrary compact endpoint sets. Disjoint occurrence will always be used before taking limits.

\subsection{A common linear lower bound}

\begin{lemma}\label{n:support}
There is a single deterministic~$\gamma\in[-1,1]$ such that for every rational~$h>0$,
\begin{equation}\label{n:nonneg}
 \mathcal A_h(x,y):=\COST_h(x,y)-\gamma(y-x)\ge0
 \qquad\text{for all }x,y,\quad\text{almost surely.}
\end{equation}
\end{lemma}

\begin{proof}
For each rational~$h>0$ take every finite point~$(x,y,z)$ of every epigraph in the topological support of its law. Record the pair~$(d,z)$ where~$d=y-x$. An open neighborhood of that point is hit with positive probability. Hence, after translating the start to zero, a discrete strip with probability bounded below as~$n\to\infty$ has a connection between arbitrarily small fixed neighborhoods of~$0,d$ at cost at most~$z+\epsilon$, for every fixed~$\epsilon>0$. This follows from the open-set inequality for weak convergence and simultaneous translation invariance in the limit.

No finite nonnegative linear combination of the recorded pairs with total first coordinate zero can have strictly negative second coordinate. Suppose a combination with coefficients~$\alpha_i>0$ had negative second coordinate~$-b$. Round a large multiple~$k\alpha_i$ down to integers. Then the displacement left to correct has absolute value at most~$\sum_i |d_i|$, and the target cost is~$-kb+O(1)$. Choose the per-piece error small enough relative to~$b/(1+\sum_i\alpha_i)$.

Turn each connection into a point-to-point connection by adding two short end pieces of fixed rational duration~$a$, from and to prescribed points on the lines through its intended endpoints with physical slope~$t$. By Lemma~\ref{w:caps} these costs are less than the chosen error with probability at least~$1/2$, for~$a$ sufficiently small and the neighborhoods sufficiently small after choosing~$a$. Take these end pieces in the free metric. The events of cheap connections and of cheap end pieces uniformly on the endpoint squares are decreasing in the weights. Thus their joint probability is bounded below by the product of their individual probabilities, even when the regions used overlap. This avoids any dependence of the choice of neighborhoods 
… [1799 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:52:37</summary>

````text
<current_time_reminder>It is 2026-12-13 08:52:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:53:32*

````text
exec
await eval(load("tx"))("negative",String.raw`
\subsection{Separation at small costs}\label{n:soft}

Write~$\mathcal A^n_h(x,y)=\COST^n_h(x,y)-\gamma(y-x)$. This last subtraction in physical units changes the vertical coefficient to~$p'=p_*+\gamma/Q$, using~$W=Q^2$. The new coefficient remains within~$2/Q$ of~$g'(t)$, and~$|p'|\le\mv-2\kappa$ for all large~$n$. We work at~$h=1$.

Fix nonempty compact intervals~$I,J,Y$ in the scaled coordinates with~$\max I<\min J$, allowing singletons. Take~$M\ge10$ and consider the minimum
\begin{equation}\label{n:pen}
 S^n(I,Y)=\min_{x,y}\big\{\mathcal A^n_1(x,y)+M\dist(x,I)+M\dist(y,Y)+n^{-4}i/Q\big\}
\end{equation}
where the start has height~$i=W x$ with~$|i|\le n$. For~$J$ take the same minimum with the sign of~$n^{-4}i$ reversed. This small perturbation orders the offers strictly. Choose one minimizing path for each problem by any fixed measurable rule.

\begin{lemma}\label{n:nomeet}
Consider the event on which the two minima lie in~$[-\delta,\delta]$ and both paths start within distance~$(\min J-\max I)/8$ of their respective intervals. The upper limit as~$n\to\infty$ of the probability of this event together with an intersection of the paths tends to zero as~$\delta\downarrow0$.
\end{lemma}

\begin{proof}
Use physical costs. Apart from constants, the first starting offer is~$p'i+M Q\dist(i/W,I)+n^{-4}i$ with the corresponding expression for~$J$. Their difference is strictly increasing by the order of the intervals. The common terminal cost is
\begin{equation*}
 -p'j+M Q\dist((j-tn)/W,Y)\,.
\end{equation*}
The slopes apart from the linear terms are bounded in absolute value by~$M/Q+n^{-4}$. This gives~\eqref{c:lip} and~\eqref{s:terminal}.

Use a sufficiently large fixed~$m$ in the outward comparison, and in the new field allow both starts throughout~$[-n-m,n+m]$ with the same offers. We first check that the expected difference of the two overall minima on the two domains in the ordinary field is smaller in absolute value than any inverse power of~$n$, uniformly for~$|c|\le 3\delta Q$, $0<\delta\le1$. In reduced units and on unit cells of indices~$i_1,i_2$, a lower bound for either objective including the lag is
\begin{equation}\label{n:coerc}
 (M-|\gamma|)(|i_1|+|i_2|)-C_{I,J,Y,M}-Z_{i_1}
\end{equation}
by~\eqref{w:low}. Here~$\sup_{i_1}(Z_{i_1}-|i_1|)$ has a stretched exponential upper tail uniformly in~$n$, by summation. A central test pair gives an upper bound with every fixed moment bounded by~\eqref{w:pair}, \eqref{s:stripbd} and the prescribed path moments on exceptions. For the added starts~$|i_1|\ge n/W-1\ge c n^{2\xi}-1$ by~\eqref{f:rough}. Markov's inequality at arbitrarily high fixed moments and Cauchy--Schwarz give the claim, even after multiplying by~$Q$.

On the event in the lemma, the difference~$\Delta$ in physical minima has absolute value at most~$2\delta Q$. Use the unit interval~$\Delta+1<c<\Delta+2$, inside~$[-3\delta Q,3\delta Q]$ for large~$n$ at fixed~$\delta$. At the second starting vertex the first offer exceeds the second by at least~$c_1 Q$ for sufficiently small~$\delta$. The arrival there from family~$1$ cannot be earlier except with probability tending to zero. Indeed simultaneous free lower bounds along the first face give distances at least~$(\mv-\kappa/2)$ times separation minus~$C(\log n)^2$, by~\eqref{b:tail} and a union bound. The Lipschitz bound therefore limits any benefit from changing the starting site to this logarithmic error. Furthermore every possible optimal strict prefix of family~$1$ starts a distance~$\ge c_2 W$ below the chosen second start, by comparison of the two offers at its own start. Thus an intersection gives a switch separated at the start. The prefix condition for~$\pi_2$ holds by optimality in its family, and every vertex of the winning path has strict type~$1$ for almost every lag.

Moving a route of type~$1$ changes the two endpoint terms in total by at most~$e=2M m/Q+m n^{-4}$ since the linear terms cancel. Suppose the event in the lemma with intersection had probability bounded below by~$\epsilon>0$ for arbitrarily small fixed~$\delta$ along subsequences. Apply Proposition~\ref{s:save} with exceptional integral at most~$\epsilon/4$. The lag interval used for a switch has length one in every favorable field. Thus for all sufficiently large fixed~$m$ we obtain a saving in the integral of the expected difference of minima of at least~$c_\epsilon>0$ along those subsequences. More precisely, by Lemma~\ref{s:losslem} and~\eqref{s:saving},
\begin{equation*}
 \int_{-3\delta Q}^{3\delta Q}\E(U'-U)\,\diff c
 \le -c_\epsilon+C M m\delta+\int_\R\E L_m(c)\,\diff c+o(1)\,.
\end{equation*}
The left side tends to zero by the domain comparison and equality of the field laws for each lag. Choose~$m$ large after~$c_\epsilon$ is fixed, then~$\delta$ small after~$m$. This contradiction proves the assertion.
\end{proof}

\subsection{The projection of the set of zeros}\label{n:projection}

For a compact interval~$Y$ let
\begin{equation*}
 \mathcal Z_Y=\{x:\mathcal A_1(x,y)=0\text{ for some }y\in Y\}\,.
\end{equation*}
This is a random closed subset of the line by~\eqref{n:nonneg} and compactness of~$Y$. The next lemma is where positive association, disjoint occurrence and movement of the two families are used together.

\begin{lemma}\label{n:ind}
For two separated compact intervals~$I,J$ the events of~$\mathcal Z_Y$ hitting~$I,J$, respectively, are independent.
\end{lemma}

\begin{proof}
The minima in~\eqref{n:pen} converge jointly in law to
\begin{equation*}
 S(I,Y)=\min_{x,y}\big\{\mathcal A_1(x,y)+M\dist(x,I)+M\dist(y,Y)\big\}
\end{equation*}
and its counterpart for~$J$. Indeed~\eqref{n:coerc} gives tightness of the minimizing endpoints. On compact sets the two properties of closed-set convergence, with the continuous penalties, give the lower bound for subsequential minimizers and the matching upper bound by approximation of each candidate. One can first enlarge any fixed window slightly to allow t
… [3368 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:53:32</summary>

````text
<current_time_reminder>It is 2026-12-13 08:53:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:53:36*

````text
exec
store("b4","intro basic windows negative")
await eval(load("build"))(load("b4"));await eval(load("checkbk"))("windows negative")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.1 seconds
Output:

test words 6481 lines 611 labels 63
undefined 18 c:lip, f:rough, s:losslem, s:save, s:saving, s:stripbd, s:terminal, u:R, u:change, u:coerc, u:connect, u:extend, u:local, u:pair, u:tail, u:timeB, u:upper, u:wactual
unused 40 b:D, b:heavysec, b:monge, b:oblique, b:ordinary, b:product, b:strict, b:strictest, b:strips, basics, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, n:epi, n:finite, n:negative, n:projection, n:scale, n:soft, n:support, th:bm, th:coll, th:main, th:tails, th:wander, w:bounds, w:cap, w:cell, w:growth, w:intrinsic, w:loc, w:natural, w:neg, w:regime
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
LaTeX Warning: There were undefined references.
Output written on test.pdf (15 pages, 335453 bytes).
Pages:           15
File size:       335453 bytes

shape: 9 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 2 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:53:38</summary>

````text
<current_time_reminder>It is 2026-12-13 08:53:38 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:53:44 UTC

I’ve written the limiting-cost argument to allow some transverse displacements to have infinite cost. That lets the proof use compactness without presuming a quadratic shape. The next step checks whether zero-cost crossings in two independent strips can actually join at the same point.

*Tool call — 2026-12-13 08:54:32*

````text
exec
await eval(load("tx"))("zero",String.raw`\section{Zero costs in consecutive strips}\label{z:zero}

A locally finite set of possible endpoints without fixed atoms cannot meet an independent set with the same properties. On the other hand, if central crossings are never cheap, a long geodesic must be able to join many nearly zero costs in consecutive strips. We make the second statement precise by controlling the total motion of the path.

\subsection{A counting estimate for large errors}\label{z:sparse}

The following estimate uses only independence between successive strips. Inside a strip the dependence can be arbitrary.

\begin{lemma}\label{z:count}
Suppose~$Z_j(i)\ge0$, $i\in\Z$, are independent across~$j=1,\ldots,k$ and satisfy~$\PP(Z_j(i)>v)\le C e^{-c_1 v^\omega}$ for~$v\ge1$. For every~$\epsilon>0$ there is~$C_\epsilon$ such that with probability tending to one as~$k\to\infty$ the following holds for all integer sequences starting at~$i_0=0$,
\begin{equation}\label{z:sparsebd}
 \sum_{j=1}^k Z_j(i_{j-1})
 \le C_\epsilon k+\epsilon\sum_{j=1}^k|i_j-i_{j-1}|\,.
\end{equation}
The probability bound depends only on the tail constants and~$\epsilon$.
\end{lemma}

\begin{proof}
Bound~$k+\sum|i_j-i_{j-1}|$ by a dyadic number~$D\ge k$. For any~$l$ specified visits in increasing time, the list of visited positions has total variation from zero at most~$D$. By choosing times, signs and nonnegative displacements with sum at most~$D$, there are at most~$(C D/l)^{C l}$ such lists of times and positions. The probability of~$l$ values above~$v$ along one of them is thus bounded by
\begin{equation*}
 (C D/l)^{C l}\exp(-c_1 l v^\omega)
\end{equation*}
for~$v$ large. Take dyadic~$v\ge v_0$ and~$l=\lceil D/v^3\rceil$, omitting~$l>k$. The bound is at most~$\exp(-c_2 l v^\omega)$ by increasing~$v_0$. These probabilities sum to~$o(1)$ over dyadic~$D\ge k$ and~$v\ge v_0$ as~$k\to\infty$. For example take~$\omega\le1$ and split at~$v=D^{1/3}$ to obtain the bound~$C\log(2D)\exp(-c_3 D^{\omega/3})$ for each~$D$. In the absence of these events the sum of the large terms along any path is at most~$\sum_{v\ge v_0}2v D/v^3$, with dyadic summation. Take~$D$ the first dyadic bound on the actual total and increase~$v_0$ depending on~$\epsilon$. The remaining terms are bounded by~$v_0 k$.
\end{proof}

\subsection{A deterministic line of zeros}

\begin{proposition}\label{z:fixed}
Under the assumption at the start of Section~\ref{n:negative} there is a deterministic~$v\in\R$ such that almost surely
\begin{equation}\label{z:detzero}
 \mathcal A_1(x,x+v)=0\qquad\text{for all }x\in\R\,.
\end{equation}
\end{proposition}

\begin{proof}
Let~$k$ be a large even integer and let~$\COST_1^{(j)}$ be independent copies of the limit for~$j=1,\dots,k$. Put~$\mathcal A_1^{(j)}(x,y)=\COST_1^{(j)}(x,y)-\gamma(y-x)$. With probability at least~$3/4$ there is a sequence of real numbers~$x_0,\dots,x_k$, $x_0=x_k=0$, with
\begin{equation}\label{z:chain}
 \sum_{j=1}^k\mathcal A_1^{(j)}(x_{j-1},x_j)\le C\sqrt k
\end{equation}
for a constant independent of~$k$.

To see this take a free geodesic realizing the central cost at length~$kn$. Its reduced cost is bounded above by~$C\sqrt k$ with probability at least~$0.95$ for large~$n$ by~\eqref{w:pair}. Cut at the first hits of the successive intermediate faces. For fixed~$k$ the cut positions are tight in the units~$W$ by Corollary~\ref{w:loc}. Retain a deterministic compact window depending on~$k$ with loss in probability below~$0.05$. Even if the path returns to earlier strips, each piece costs at least the free distance of its endpoints, and hence at least the corresponding strip cost minus~$o_\PP(1)$ in reduced units, simultaneously for these endpoints by~\eqref{s:stripbd}. The corrections with~$\gamma$ telescope to~$o(1)$.

Take closed-set limits for the independent strips. On the compact window, individual costs are bounded below in probability by Lemma~\ref{w:cells}. Together with the upper bound on the sum, this allows restriction of all the individual costs to a compact interval at a further probability cost below~$0.05$. Existence of a chain in these compact sets passes to the limit by closedness. This proves~\eqref{z:chain} with the stated probability, enlarging the constant if necessary.

By~\eqref{w:low} for the limiting costs, with probability tending to one as~$k\to\infty$ every such sequence satisfies
\begin{equation*}
 \sum_{j=1}^k |i_j-i_{j-1}|\le C_0 k\,,\qquad i_j=\lfloor x_j\rfloor\,.
\end{equation*}
Indeed the total~$\gamma$ term vanishes, and one applies Lemma~\ref{z:count} with~$\epsilon<c_1/2$ for the coefficient in~\eqref{w:low}. The number of these integer lists is at most~$C_1^k$ by counting signs and compositions. At least~$k/3$ of the pairs of steps~$(2j-1,2j)$ have both step sizes in the integer list bounded by~$12C_0+1$.

Suppose there were no deterministic zero pair. In two independent consecutive strips, almost surely there is no common position at which one zero ends and another starts. This follows by conditioning on the locally finite terminal projection of the first strip for each bounded starting interval, applying the singleton assertion of Lemma~\ref{n:finite} to the independent second strip with a bounded terminal interval, and then using a countable union. Consequently, for any three fixed compact unit cells of the three positions, the probability of finding a two-step connection with both~$\mathcal A$ costs at most~$\delta$ tends to zero as~$\delta\downarrow0$. This uses compactness, lower semicontinuity and nonnegativity. The bound is uniform for the indicated bounded step sizes, by translation invariance and finitely many relative cell positions.

Choose~$\delta>0$ so small that this probability is at most~$\eta$ with~$2C_1\eta^{1/4}<1$. In~\eqref{z:chain} at most~$C\sqrt k/\delta$ steps have cost greater than~$\delta$, by~\eqref{n:nonneg}. Thus at least~$k/4$ of the disjoint pairs of steps have both costs at most~$\delta$ and bounded step sizes,
… [2084 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:54:32</summary>

````text
<current_time_reminder>It is 2026-12-13 08:54:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:54:56*

````text
exec
await eval(load("tx"))("zero",String.raw`
\begin{proof}[Conclusion of the proof of Proposition~\ref{w:cheap}]
Fix a small~$r>0$ and set~$v_0=v+4\sigma r$. Choose a positive rational~$\tau<1/4$ sufficiently small depending on~$r$, and use the pinned problem~\eqref{p:pin} at length~$N=[(1+2\tau)n]$ with
\begin{equation*}
 p'=p_*+\gamma/Q\,,\qquad
 b_0=N(g(t)-p't)\,,\qquad
 a_0=tN+v_0 W\,,\qquad l=rW\,.
\end{equation*}
Use~$p'$ as the linear coefficient and~$\lambda=(\log N)^{-3}$. These choices satisfy~\eqref{p:regime} with fixed constants independent of small~$r,\tau$, for all sufficiently large~$n$ depending on~$r$. Indeed~$|p'-g'(t)|\le2/Q$ and the derivative on the pin window differs from~$g'(t)$ by~$O((W/n)^{1/4})$, tending to zero at a power rate by~\eqref{f:rough}. We can take~$c_0=1/4$ there.

We claim that for a constant~$C_2$ independent of~$r$ and for all large~$n$,
\begin{equation}\label{z:pinclaim}
 \PP(|F_i(a)|\le C_2 r Q)\ge0.95
 \qquad(|i|\le r W,\quad |a-tN-v_0 W|\le rW)\,.
\end{equation}
For uniformity consider any choice of these indices, taking a subsequence so that their transverse locations converge to~$x,y$. The displacement belongs to~$v+\sigma[2r,6r]$. By~\eqref{z:small} and Markov's inequality,~$\mathcal A_1(x,y)\le C_3 r$ with probability at least~$0.995$, taking a fixed large~$C_3$.

Use a middle strip of length~$n$, leaving short strips of lengths~$\tau n$ up to rounding at each end. By epigraph approximation and the grid phase observation there is with lower limiting probability at least~$0.995$ a pair in the middle strip within~$\theta\tau/8$ of the desired two transverse positions and cost at most~$(C_3+1)r$ after the additional linear subtraction. Use~$\theta$ as in Lemma~\ref{w:caps}. Connect to the actual endpoints by the two short strips, using that lemma. Uniformly the two connection costs after both linear subtractions sum to at most~$C\tau^\rho$ outside probability~$0.01$ for large~$n$, taking a fixed large probability parameter. This covers the~$O(\tau)$ additional transverse linear costs. Choose~$\tau$ so small that~$C\tau^\rho\le r$. This proves the upper part of~\eqref{z:pinclaim}, since at the actual endpoint there is no penalty.

On the other side, any candidate with cost below~$-rQ$ including the penalty must, with probability tending to one, have terminal position in a fixed bounded scaled window. Indeed the free lower bound~\eqref{w:low} and the extra subtraction of~$\gamma$ lose at most a constant times one plus the absolute transverse displacement, apart from a tight error for the bounded start cells. The pin costs~$\lambda W/Q=\lambda Q\to\infty$ per unit of scaled offset. On compact windows such a negative value contradicts~\eqref{n:nonneg} for the epigraph at~$h=1+2\tau$, since the penalty is nonnegative. This proves~\eqref{z:pinclaim} by the subsequence criterion.

Take~$H=4C_2 r Q$. By Proposition~\ref{f:allC} we may use the constant choice of~$m$ in Proposition~\ref{p:small}. It gives~$16 C_2^2 r^2 W\ge c r W$ with~$c$ independent of~$r$. This is impossible for~$r$ small enough, proving Proposition~\ref{w:cheap}.
\end{proof}
`)
await eval(load("build"))(load("b4")+" zero")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.3 seconds
Output:


test words 7888 lines 710 labels 75
undefined 22 c:lip, f:allC, f:rough, p:pin, p:regime, p:small, s:losslem, s:save, s:saving, s:stripbd, s:terminal, u:R, u:change, u:coerc, u:connect, u:extend, u:local, u:pair, u:tail, u:timeB, u:upper, u:wactual
unused 40 b:D, b:heavysec, b:monge, b:oblique, b:ordinary, b:product, b:strict, b:strictest, b:strips, basics, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, n:projection, n:scale, n:soft, n:support, th:bm, th:coll, th:main, th:tails, th:wander, w:bounds, w:cap, w:cell, w:growth, w:intrinsic, w:natural, w:neg, w:regime, z:diagonal, z:sparse, z:sparsebd, z:zero
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
LaTeX Warning: There were undefined references.
Output written on test.pdf (18 pages, 356300 bytes).
Pages:           18
File size:       356300 bytes

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:54:58</summary>

````text
<current_time_reminder>It is 2026-12-13 08:54:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:55:53*

````text
exec
await eval(load("tx"))("natural",String.raw`\section{Removing the supremum over shorter lengths}\label{q:natural}

We prove
\begin{equation}\label{q:compare}
 B(s,t)\le C R(s,t) \qquad(|t|\le1,\ s\ge1)\,.
\end{equation}
Suppose this fails along~$(s,t)$ with~$B(s,t)/R(s,t)\to\infty$. Take a maximizing real~$m$ in~\eqref{u:R}, which exists by continuity of the positive root. Then
\begin{equation*}
 B(r,t)=(r/m)^\rho R(m,t)\quad(m\le r\le s)\,,\qquad s/m\to\infty\,.
\end{equation*}
Also~$m\to\infty$, since~$R(r,t)\ge c r^{1/6}$ uniformly and~$\rho=1/10$. Set~$n=\lceil m\rceil$, $Q=R(n,t)$ and~$W=Q^2$. Thus
\begin{equation}\label{q:interval}
 Q\le B(n,t)\le2Q\,,\qquad
 B(k n,t)=k^\rho B(n,t)
\end{equation}
for each fixed real~$k\ge1$ and all sufficiently large terms of the sequence, depending on~$k$.

By Proposition~\ref{w:cheap} take a subsequence and fixed~$h,\eta>0$ giving~\eqref{w:cheapbd}. By~\eqref{s:stripbd}, decreasing~$\eta$ if necessary, the same event holds for the strip costs at these fixed endpoints. It can also be required that the cheap crossing stays in a fixed bounded transverse window in units~$W$, by Corollary~\ref{w:loc}. We use a witnessing path confined to this larger window, so the resulting event is decreasing and determined by the weights there. Rounding heights within bounded distance causes~$o(Q)$ error in probability for these tests by~\eqref{s:stripbd} and the free comparison.

Here is the purpose of this crossing. By repeating it a large fixed number of times we can make a whole cell of endpoints favorable, more than compensating for the extra cost of reaching those endpoints. In a long path made up of~$k$ steps of this larger length, a positive fraction of the steps can use such a saving if their local field is changed. The number of cells to be tested per step is at most~$C k^{2\rho}$ by~\eqref{q:interval}. Thus the variance test of Section~\ref{u:smooth}, now with cells in place of edges, gives a standard deviation growing at least as~$k^{1/2-\rho}$. This contradicts growth as~$k^\rho$.

\subsection{Steps on a longer fixed scale}\label{q:steps}

Let~$L$ be a large fixed integer to be chosen and put
\begin{equation*}
 N=L n\,,\qquad Q_L=B(N,t)\,,\qquad N\dd_t(w_L/N)=Q_L\,.
\end{equation*}
Define~$p_L,\ell_L$ as in~\eqref{w:sec} at~$N,Q_L,w_L$. We have
\begin{equation}\label{q:WL}
 L^\rho Q\le Q_L\le2 L^\rho Q\,,\qquad
 L^\rho W\le w_L\le4 L^{2\rho} W\,,\qquad
 |p_L-p_*|\le C/Q\,.
\end{equation}
For the lower bound on~$w_L$ test~$L^\rho W$ in its equation and use convexity of~$\dd_t$ at zero. The upper bound follows from~\eqref{w:bounds} at~$N$. The slopes differ by at most~$Q/W+Q_L/w_L$. The estimates of Section~\ref{w:cell} apply at~$N,Q_L,w_L$ with constants independent of~$L$. On every face use half-open unit cells~$[i,i+1)$ for the transverse coordinate relative to the line of slope~$t$ in these units.

Consider~$k$ successive strips of length~$N$ and the free passage time~$T_*=T_{kN,t}$, taking~$n\to\infty$ first at fixed~$L,k$. Cut a selected geodesic at first visits to the successive intermediate faces. Write~$x_j$ for the transverse positions of the cuts including the endpoints. Write~$T_j$ for the cost of the~$j$th piece and~$v_j$ for its displacement.

\begin{lemma}\label{q:typ}
With probability at least~$1/2$ for all large~$k$ and then all large~$n$,
\begin{align}
 &\max_{0\le j\le k}|x_j|\le C_L k^{2\rho}\,,\label{q:cutbound}\\
 &|x_j-x_{j-1}|\le C_1\quad\text{and}\quad
 T_j-\ell_L(v_j)\ge-C_1 Q_L\quad\text{for at least }k/2\text{ indices }j\,.\label{q:many}
\end{align}
The constant~$C_1$ is independent of~$L,k$.
\end{lemma}

\begin{proof}
Apply Corollary~\ref{w:loc} at length~$kN$ with cost scale~$B(kN,t)=k^\rho Q_L$, which holds for all large~$n$ by~\eqref{q:interval}. By~\eqref{u:tail} the total reduced cost is bounded in probability uniformly. By~\eqref{w:bounds} at~$kN$ and~\eqref{q:WL} the width at that scale is at most~$4 k^{2\rho} L^\rho w_L$. This proves~\eqref{q:cutbound} with probability at least~$0.9$ for large enough~$C_L$.

The sum of the reduced costs of the pieces in units~$Q_L$ with centering~$\ell_L$ is at most~$C\sqrt k$ with probability at least~$0.95$ for a fixed~$C$, by~\eqref{u:timeB} and~\eqref{u:tail}. Each piece is bounded below by the strip cost for the cut positions up to~$o_\PP(1)$ for fixed~$k,L$, using~\eqref{s:stripbd} and~\eqref{q:cutbound}. The possible endpoints on this window give polynomially many pairs. For~$i_j=\lfloor x_j\rfloor$ the strip lower bound~\eqref{w:low} gives
\begin{equation*}
 \frac{T_j-\ell_L(v_j)}{Q_L}\ge c_1|i_j-i_{j-1}|-Z_j(i_{j-1})-o_\PP(1)\,,
\end{equation*}
using error variables measurable in the respective independent strips. Apply Lemma~\ref{z:count} with~$\epsilon<c_1/2$. By summing, with the indicated high probability both the total variation of the integer indices and the sum of the error variables along the path are at most~$C k$. Thus~\eqref{q:many} holds with~$C_1$ sufficiently large. The constants for these two sums do not depend on the choice of~$C_L$.
\end{proof}

\subsection{A favorable event for a whole cell}

\begin{lemma}\label{q:event}
For each of these strips and each entrance cell~$i$ there is a decreasing event of probability at least~$b_L>0$ on which all pairs with first endpoint in~$i$ and second endpoint within~$C_1$ of it have a path across the strip of cost at most
\begin{equation}\label{q:verylow}
 \ell_L(\text{displacement})-(C_1+2)Q_L\,.
\end{equation}
The event uses only strip weights in a window of width~$C'_L w_L$ centered along the slope~$t$ from the entrance cell. This holds for~$L$ sufficiently large and fixed, then~$n$ sufficiently large.
\end{lemma}

\begin{proof}
Use the original units~$n,Q,W$. The two endpoint intervals are within~$C L^{2\rho}$ of the reference line through the entrance cell center by~\eqref{q:WL}. Reserve at each end a duration between~$A L^{2\rho}$ and~$A L^{2\rho}+2h+2$ in these units, where~$A$ is large depending on~$C_1$. Fill
… [2345 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:55:53</summary>

````text
<current_time_reminder>It is 2026-12-13 08:55:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:56:27*

````text
exec
await eval(load("tx"))("natural",String.raw`
\subsection{The covariance test}\label{q:test}

Write~$G_{ji}$ for the events in Lemma~\ref{q:event} for the~$j$th strip and~$i$th entrance cell, and put
\begin{equation*}
 X=\sum_{1\le j\le k}\ \sum_{|i|\le C_L k^{2\rho}+2}
   \left(\frac{\one_{G_{ji}}}{\PP(G_{ji})}-1\right)\,.
\end{equation*}
The bounded overlap of the windows within each strip and independence across strips give~$\E X^2\le C''_L k^{1+2\rho}$.

For each summand the negative covariance with~$T_*$ is the drop in its mean on conditioning on~$G_{ji}$. We will use the following coupling also later. The conditioned field can be coupled to be coordinatewise at most the original field. Indeed on a finite set of independent weights, successively sample the conditional law with the same uniforms as for the original weights. Given each partial history the density in the next coordinate relative to the original law is proportional to the conditional probability of the decreasing event, a nonincreasing function. The quantile under this conditional law is therefore no larger. Keep the exterior fixed. This proves the claimed coupling including for atoms.

In this coupling the cost cannot increase. On every old realization where the geodesic uses a step in~\eqref{q:many} starting in the indicated cell, the cost decreases by at least~$2 Q_L$ by using~\eqref{q:verylow} between the old endpoints. The rest of the old geodesic can be kept even if it leaves and reenters the strip or the new walk has loops. Summing these bounds and using Lemma~\ref{q:typ} gives
\begin{equation*}
 c k Q_L\le -\Cov(T_*,X)
    \le C_L k^{1/2+\rho}\sd T_*\,.
\end{equation*}
On the other hand~\eqref{u:tail} gives~$\sd T_*\le C k^\rho Q_L$ by~\eqref{q:interval}. Taking~$k$ arbitrarily large, with~$n$ sufficiently large for each fixed~$k$, contradicts~$1/2+2\rho<1$. This proves~\eqref{q:compare}.

\subsection{All lengths}

\begin{proof}[Proof of Theorem~\ref{w:natural}]
The upper bound follows from~\eqref{q:compare} and~\eqref{u:tail}. By~\eqref{q:compare} we can choose a fixed~$C_*$ for Proposition~\ref{w:cheap} covering all lengths and slopes in the theorem. Thus there are finitely many positive rationals~$h_1,\ldots,h_J$ and~$\eta>0$ such that at every large~$n$ and every such~$t$ at least one of these durations satisfies~\eqref{w:cheapbd}. Otherwise enumerate the rationals, and for each~$j$ choose~$n_j\ge j$ and~$t_j$ failing the assertion for the first~$j$ rationals with~$\eta=1/j$. This contradicts the proposition on any further subsequence.

Fix a large integer~$M$, and for a prescribed large length~$N$ use~$n=\lfloor N/M\rfloor$. For a successful duration~$h$ concatenate~$k=\lfloor N/[hn]\rfloor$ central cheap pieces, followed by the remaining central piece of length below~$[hn]$. Use endpoints on the line of slope~$t$, rounding at cumulative lengths. The rounding changes the displacements by bounded amounts. By an extra connection of bounded length and the exponential weight tail, each of the first~$k$ events with saving reduced to~$\eta Q/2$, $Q=R(n,t)$, has probability at least~$\eta/2$ for large~$n$. The remainder has cost above its central shape value by at most~$C_{\{h_i\}} Q$ with probability at least~$1/2$ by~\eqref{u:tail}, \eqref{u:timeB} and~\eqref{q:compare}, including bounded lengths or zero remainder. All events are decreasing so their intersection has probability at least~$(\eta/2)^k/2$. Take~$M$ sufficiently large depending on this finite list and~$\eta$, so the net saving is at least~$Q$ in every case. The number~$k$ is bounded above by a constant depending on~$M$ and the list. Since~$R(N,t)\le\sqrt{2M}\,Q$, this proves~\eqref{w:neg} at~$N$.

Subadditivity gives~$\E T_{N,t}\ge N g(t)-O(1)$, so~\eqref{w:neg} gives the lower bound on the standard deviation for large~$N$. For bounded lengths there are only finitely many endpoints. For each nonzero endpoint the passage time is nonconstant. To see this take two disjoint intervals of positive weight probability, the first strictly below the second. Requiring a shortest coordinate path to have weights in the first gives an upper bound strictly below the lower bound obtained by requiring all edges within coordinate sum distance~$|z|_1$ of the start to have weights in the second. The first~$|z|_1$ steps of any path to~$z$ use such edges. This proves~\eqref{w:eqv}.

The two ratio estimates in~\eqref{w:growth} follow from~\eqref{q:compare}, \eqref{u:R} and~\eqref{u:timeR}. By~\eqref{u:forces} at our choice~$\rho=1/10$ we have~$R(n,t)B(n,t)^3\ge c n$. Therefore~\eqref{q:compare} gives~$R(n,t)\ge c n^{1/4}$, and the same holds for real lengths by monotonicity and the rough bounds at bounded lengths. For small~$u>0$ set~$s=u/\dd_t(u)^2$. Substituting~$R(s,t)=u/\dd_t(u)$ gives
\begin{equation*}
 \frac u{\dd_t(u)}\ge c\left(\frac{u}{\dd_t(u)^2}\right)^{1/4}
 \qquad\Longrightarrow\qquad \dd_t(u)\le C u^{3/2}\,.
\end{equation*}
The common secant argument at the end of the proof of Theorem~\ref{u:regshape} gives the claimed~$1/2$-H\"older continuity.
\end{proof}
`)
await eval(load("build"))(load("b4")+" zero natural");await eval(load("checkbk"))("windows negative zero natural")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.6 seconds
Output:


test words 9610 lines 820 labels 86
undefined 26 c:lip, f:allC, f:rough, p:pin, p:regime, p:small, s:losslem, s:save, s:saving, s:stripbd, s:terminal, u:R, u:change, u:coerc, u:connect, u:extend, u:forces, u:local, u:pair, u:regshape, u:smooth, u:tail, u:timeB, u:timeR, u:upper, u:wactual
unused 38 b:D, b:heavysec, b:monge, b:oblique, b:ordinary, b:product, b:strict, b:strictest, b:strips, basics, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, n:projection, n:scale, n:soft, n:support, q:natural, q:steps, q:test, th:bm, th:coll, th:main, th:tails, th:wander, w:cap, w:intrinsic, w:regime, z:diagonal, z:sparse, z:sparsebd, z:zero
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
LaTeX Warning: There were undefined references.
Output written on test.pdf (21 pages, 380888 bytes).
Pages:           21
File size:       380888 bytes

shape: 13 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 4 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:56:30</summary>

````text
<current_time_reminder>It is 2026-12-13 08:56:30 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:56:35 UTC

The draft now reaches the proposed two-sided estimate in terms of a single second difference of the shape. It explains both directions of the equivalence between quadratic bending at a slope and \(n^{1/3}\) fluctuations there. I’ll build the first three parts together and check the references across those arguments.

*Tool call — 2026-12-13 08:56:36*

````text
exec
store("b5",load("b3")+" windows negative zero natural");await eval(load("build"))(load("b5"));await eval(load("b"))("wc -w src/*.tex; git status --short 2>/dev/null | head; cat /home/scott/.codex/skills/cross-section-consistency/SKILL.md | head -55",1306)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 5.8 seconds
Output:

test words 29931 lines 2618 labels 290
unused 77 b:D, b:heavysec, basics, c:J, c:contact, c:integration, c:move, c:regular, c:top, d:gain, f:extremes, f:firstwidth, f:flat, f:rate, f:select, f:widths, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, n:projection, n:scale, n:soft, n:support, p:concl, p:mean, p:pinchange, q:natural, q:steps, q:test, r:finite, r:one, r:rate, s:band, s:cone, s:loss, s:lossdef, s:orient, s:pin, s:strip, s:switch, s:tests, th:bm, th:coll, th:main, th:tails, th:wander, u:Z, u:adapt, u:avg, u:bal, u:cell, u:central, u:comp, u:cov, u:dd, u:gradmu, u:grow, u:large, u:pen, u:record, u:scales, u:shift, u:short, u:sym, w:cap, w:intrinsic, w:regime, z:diagonal, z:sparse, z:sparsebd, z:zero
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
Output written on test.pdf (67 pages, 708621 bytes).
Pages:           67
File size:       708621 bytes

   133 src/00.tex
  2781 src/balance.tex
  2017 src/basic.tex
   312 src/bibliography.tex
  2034 src/change.tex
  2702 src/contact.tex
   666 src/firstsmooth.tex
  1658 src/flatness.tex
   152 src/front.tex
   712 src/intro.tex
  1722 src/natural.tex
  2271 src/negative.tex
  1646 src/orient.tex
  1138 src/pin.tex
  1815 src/rate.tex
  2733 src/separate.tex
  1835 src/trials.tex
  1313 src/upper.tex
  1035 src/windows.tex
  1407 src/zero.tex
 30082 total
---
name: cross-section-consistency
description: Make sections or statement groups written in parallel agree where they cite each other, on every route - write handoff contracts, route requests for missing results between sections, inventory every citation of one section's statements by another, compare what each citing proof uses with what the cited statement says (MATCH or MISMATCH), clear or confirm citation cycles, repair both sides, re-check the repair sites, and finish with one full sweep. Use after parallel sections are integrated, after any round that restates statements, and while sections are being written to route requests through inboxes.
---

# Cross-section consistency

Sections written in parallel cite each other for more than the cited statements say. This skill finds every such
place and closes it. **Compare what the citing proof uses with what the cited statement says, never with what the
cited proof gives; repair both sides in the same round; repairs create new mismatches, so every re-check includes the
repair sites and one full sweep ends the work.**

## When to use it, and when not

Use it while proof sections are being written (requests between sections), after a draft of all sections is
integrated, after every round that restates statements (repairs, referee changes), and before the proof part is
delivered as a whole.

Not for one section's internal correctness: that is the mathematical review of
[`writing-workflow`](../writing-workflow/SKILL.md). Not for comparing a statement with its Lean 
… [2947 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:56:42</summary>

````text
<current_time_reminder>It is 2026-12-13 08:56:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:56:47*

````text
exec
await eval(load("b"))("python3 /home/scott/.codex/skills/cross-section-consistency/scripts/cross_refs.py --help; ls ../review/intrinsic; cat ../review/intrinsic-log.txt | head -20; cat /home/scott/.codex/skills/latex-math-writing/references/banned-words.md | tail -15",1801)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

usage: cross_refs.py [-h] --out OUT [--aux AUX]
                     [--unit {file,section,chapter,part}]
                     [--unit-map UNIT_MAP] [--all]
                     [--statement-envs STATEMENT_ENVS]
                     [--nonlogical-envs NONLOGICAL_ENVS]
                     [--proof-envs PROOF_ENVS] [--max-cycles MAX_CYCLES]
                     [--max-cycle-len MAX_CYCLE_LEN]
                     main

Inventory citations between sections (routed inputs): TSV tables, range citations, the lemma-level citation graph and its cycles.

positional arguments:
  main                  main .tex file

options:
  -h, --help            show this help message and exit
  --out OUT             output directory
  --aux AUX             the .aux file of a compiled build (printed numbers)
  --unit {file,section,chapter,part}
                        what counts as one section (default: one input file)
  --unit-map UNIT_MAP   TSV of 'file glob<TAB>unit name' merging files into
                        units (file mode)
  --all                 list citations inside a unit too
  --statement-envs STATEMENT_ENVS
                        extra theorem-like environment names, comma-separated
  --nonlogical-envs NONLOGICAL_ENVS
                        theorem-like environments that give no graph edges
                        (default: remark,rem,example,ex,exmp,note,notation,con
                        jecture,question,problem,exercise,convention)
  --proof-envs PROOF_ENVS
                        proof environments, comma-separated (default: proof)
  --max-cycles MAX_CYCLES
                        cap on the cycles listed (default 200); reaching it
                        fails the run (CYCLES-TRUNCATED)
  --max-cycle-len MAX_CYCLE_LEN
                        longest cycle searched (default 12); a cut fails the
                        run (CYCLES-TRUNCATED)

examples:
  cross_refs.py manuscript/main.tex --aux manuscript/main.aux --out xref/
  cross_refs.py main.tex --out xref/ --unit-map units.tsv     (units.tsv: 'part2/E-*.tex<TAB>14')
  cross_refs.py main.tex --out xref/ --unit section
by-pair
citations.tsv
cites.tsv
cycles.tsv
edges.tsv
labels.tsv
pairs.tsv
ranges.tsv
unresolved.tsv
cross_refs: 86 cross-unit citations (51 in proofs) over 15 unit pairs; 0 range citation(s); 0 candidate cycle(s) in 0 component(s); 0 undefined, 0 duplicate label(s), 0 missing input(s); 59 labels; aux read; tables in checks/review/intrinsic
Run this on the changed TeX files before accepting a draft. Then judge every
hit: absolute and unqualified entries must go, and a qualified entry goes when
it is used in the banned sense.

```bash
grep -n -i -w -E "ledgers?|certif[a-z]*|bridg[a-z]*|budget[a-z]*|champion[a-z]*|clock[a-z]*|collar[a-z]*|comprehensive[a-z]*|consumers?|crank[a-z]*|cutting-edge|deep[ -]dives?|delv[a-z]*|driv(er|ers|ing)|extinction|foster[a-z]*|game-changers?|gaps?|garner[a-z]*|gat(e|es|ed|ing|ekeepers?)|groundbreakin
… [696 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:56:47</summary>

````text
<current_time_reminder>It is 2026-12-13 08:56:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:56:51*

````text
exec
store("xrefbook",`async (name='test',out='test')=>await eval(load('b'))("python3 /home/scott/.codex/skills/cross-section-consistency/scripts/cross_refs.py out/"+name+".tex --aux out/"+name+".aux --unit section --statement-envs maintheorem --out out/xref-"+out+"; head out/xref-"+out+"/cycles.tsv; head -3 out/xref-"+out+"/citations.tsv; cp out/"+name+".json out/xref-"+out+"/spans.json")`)
await eval(load("xrefbook"))("test","pre1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

cross_refs: 329 cross-unit citations (173 in proofs) over 71 unit pairs; 0 range citation(s); 0 candidate cycle(s) in 0 component(s); 0 undefined, 0 duplicate label(s), 0 missing input(s); 290 labels; aux read; tables in out/xref-pre1
cycle	length	cycle_path	units	crosses_units	edge_contexts
id	citing_unit	citing_file	citing_line	context	citing_statement	command	cited_label	cited_kind	cited_where	cited_owner	cited_unit	cited_file	cited_line	printed	range
C1	basics	test.tex	210	env:document		eqref	U	equation	text		intro	test.tex	105	U	
C2	basics	test.tex	277	env:document		eqref	U	equation	text		intro	test.tex	105	U	

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:56:51</summary>

````text
<current_time_reminder>It is 2026-12-13 08:56:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:56:55*

````text
exec
await eval(load("b"))("python3 - <<'PY'\nimport csv,itertools\nfor k,vs in itertools.groupby(csv.DictReader(open('out/xref-pre1/citations.tsv'),delimiter='\\t'),lambda x:x['citing_unit']):print(k, ' '.join(v['id']+v['cited_label'] for v in vs))\nPY")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

basics C1U C2U C3U
contacts C4b:strips C5U C6U C7rates C8redraw C9b:tail C10b:length C11b:length C12b:pres C13b:tail C14b:length C15b:pres C16b:length
rates C17redraw C18b:strict C19b:ordinary C20b:tail C21U C22b:length C23b:ordinary C24b:strict C25b:ordinary C26b:length C27b:product
redraw C28U C29r:initial C30c:main C31c:stat C32r:choice C33c:coarse C34b:tail C35b:length C36b:ordinary C37b:length C38r:onevstwo C39r:onevstwo C40r:onevstwo C41c:coarse C42c:coarse C43c:apriori C44c:order C45c:band C46c:coarse C47c:coarse C48c:band C49r:choice C50c:erase C51c:erase C52r:choice C53c:apriori C54c:bound
u:scales C55contacts C56U C57U C58b:ordinary C59b:ordinary
u:short C60u:reg C61u:fail C62u:coord C63u:trial C64u:reg C65u:ampl C66u:trial C67u:change C68u:timeB C69u:ampl C70u:change C71u:timeB C72u:ampl C73u:wbd C74u:Rbound C75u:coord C76u:coerc C77b:pres C78u:fail C79b:product C80b:length C81b:pres C82u:coord C83u:support C84b:tail C85u:coerc C86u:fail
u:pen C87u:fail C88c:shift C89u:wbd C90b:oblique C91u:coerc C92u:wbd C93u:support C94u:coord C95u:linear C96u:coord C97u:extend C98u:coerc C99u:extend C100b:tail C101u:wbd C102b:tail C103b:length C104b:pres C105u:pair C106u:wbd C107c:lip C108c:shift C109c:integrable C110b:monge C111u:pair C112u:connect C113u:connect C114b:ordinary C115u:trial C116u:ampl C117u:fail C118u:bounded
u:smooth C119u:upper C120U C121u:R C122u:upper C123u:pair C124u:cap C125u:extend C126u:reg C127u:factor C128u:width C129u:orient C130u:strict C131u:local C132u:coerc C133u:tail C134b:strict C135b:strictest C136b:ordinary C137u:Rbound C138u:timeR C139u:R C140u:width
s:orient C141contacts C142s:separate C143u:regshape C144c:coarse C145b:tail C146b:length C147b:pres C148d:rare C149b:ordinary C150b:length C151b:length C152b:pres C153b:pres C154c:bound C155c:erase C156c:coarse C157c:erase C158c:integrable C159c:def C160c:main C161c:apriori
s:separate C162s:m C163c:shift C164s:orientlem C165s:big C166s:bad C167c:band C168s:radius C169s:bad C170s:big C171s:orientlem C172s:terminal C173s:forward C174b:strictest C175b:strictest
s:pin C176c:flat C177s:m C178b:ordinary C179s:stripbd C180b:tail C181c:stat C182b:monge C183b:ordinary C184s:stripbd C185s:save C186b:tail C187s:save C188s:losslem C189c:int C190b:monge
f:flat C191u:upper C192p:small C193U C194u:R C195u:regshape C196u:R C197u:change C198u:upper C199s:m C200p:pin C201p:regime C202u:upper C203u:timeB C204u:change C205s:stripbd C206p:same C207b:pres C208p:hyp C209p:hyp C210p:small C211u:vert C212u:rough C213s:firstm C214U C215c:main C216s:dual C217rates C218U C219b:strips C220r:I C221r:tilt C222b:ordinary C223b:strict C224b:length C225r:tilt C226r:flat C227d:imp C228c:main C229s:stripbd
w:intrinsic C230u:upper C231U C232u:R C233u:R C234u:wactual C235f:rough C236u:coerc C237s:stripbd C238b:pres C239u:tail C240u:timeB C241u:change C242u:connect C243u:pair C244s:stripbd C245u:local C246u:extend C247b:tail C248u:local
n:negative C249w:cheap
… [947 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:56:55</summary>

````text
<current_time_reminder>It is 2026-12-13 08:56:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:57:10*

````text
exec
await eval(load("b"))("head -8 out/xref-pre1/labels.tsv; cat src/00.tex | tail -54; ls -a")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

label	kind	unit	file	line	where	owner	printed
intro	section	intro	test.tex	95	text		1
U	equation	intro	test.tex	105	text		U
th:main	maintheorem	intro	test.tex	115	statement	th:main	A
main:size	equation	intro	test.tex	117	statement	th:main	1.1
main:shape	equation	intro	test.tex	121	statement	th:main	1.2
th:tails	maintheorem	intro	test.tex	134	statement	th:tails	B
main:fast	equation	intro	test.tex	137	statement	th:tails	1.3
\setcounter{tocdepth}{1}
\setcounter{secnumdepth}{2}
\newtheorem{maintheorem}{Theorem}
\renewcommand{\themaintheorem}{\Alph{maintheorem}}
\newtheorem{proposition}{Proposition}[section]
\newtheorem{lemma}[proposition]{Lemma}
\newtheorem{corollary}[proposition]{Corollary}
\newtheorem{theorem}[proposition]{Theorem}
\theoremstyle{definition}
\newtheorem{definition}[proposition]{Definition}
\theoremstyle{remark}
\newtheorem{remark}[proposition]{Remark}
\numberwithin{equation}{section}
\allowdisplaybreaks[1]
\interfootnotelinepenalty=10000
\clubpenalty=5000
\widowpenalty=5000
\displaywidowpenalty=4000
\raggedbottom

\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\N}{\mathbb N}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\one}{\mathbf 1}
\newcommand{\diff}{\mathop{}\!\mathrm d}
\newcommand{\eps}{\varepsilon}
\newcommand{\Tmin}{\tau_*}
\newcommand{\mv}{\mu_{\mathrm v}}
\newcommand{\mx}[1]{|#1|_\infty}
\newcommand{\dd}{\mathfrak d}
\newcommand{\Bw}{\mathcal B}
\newcommand{\cts}{\mathsf C}
\newcommand{\COST}{\mathsf D}
\newcommand{\step}[1]{\smallskip\noindent\emph{#1.}\enspace}
\newcommand{\proofpart}[1]{\clearpage\part{#1}\markboth{#1}{}}
\DeclareMathOperator{\sd}{sd}
\DeclareMathOperator{\Cov}{Cov}
\DeclareMathOperator{\Var}{Var}
\DeclareMathOperator{\Lip}{Lip}
\DeclareMathOperator{\diam}{diam}
\DeclareMathOperator{\dist}{dist}
\DeclareMathOperator{\osc}{osc}
\DeclareMathOperator{\supp}{supp}
\DeclareMathOperator{\Ent}{Ent}
\DeclareMathOperator{\sign}{sgn}
\DeclareMathOperator{\clip}{clip}
\DeclareMathOperator{\epi}{epi}
\DeclareMathOperator{\sgn}{sgn}
\DeclareMathOperator{\vol}{vol}
\date{}
\begin{document}
\markboth{Fluctuations and curvature in planar first-passage percolation}{}
.
..
BRIEF.md
NOTATION.md
SPINE.md
STYLE.md
assemble.py
layout
notes
out
run.sh
src
tests

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:57:10</summary>

````text
<current_time_reminder>It is 2026-12-13 08:57:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:57:15*

````text
exec
await eval(load("b"))("cat ../regularity-check.md; nl -ba ../../regularity.tex | sed -n '81,354p'",5778)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 6692)
Total output lines: 279

2026-12-13 03:23 v1 frozen. Proposed, own review. archive load("otsreg")=timestamps/20261213T032255Z-regularity-v1.
- Underlying proposed intrinsic v1 (power v1 etc). True p=g' tilt. Flat greedy lower EX≥0 by independent translated strips and free ordinary. Small one-sided e_t(u) means R(n,t+u/2)≥√(nu/2), n≈δ² u/e², cheap central forces R(n,t) comparable since E X+≤CQ. Hence d_t(au)≤Ce. Short mass iteration over translated intervals yields doubling, bilateral and length scaling strict β0,β1.
- Cut BK skeleton: stop also when reduced cost nears −a, bounded overshoot via nonnegative τ. Bad piece certifies cheap disjoint path on prescribed cells. 10a good vertical and backward, −2a other, good forward count ≤2k+b+g+1. Choices CD per cell, bounded by tail D^.1 using point errors O(D^.7) and θ-caps. Crude ordinary large k. Gives uniform exponential negative moments for tilted strip costs including spatial penalty.
- Positive mean by k consecutive independent point→free greedy costs, nonnegative EX, upper Var k^{2β1} vs lower k. Mark M|x|/W soft start positive by cap and second moments; independent disjoint past annuli with omissions. Main mark on outside of each segment, inner penalties cancel via q_{j+1}/q_j large. At actual first hit, use strip/free comparison over polynomially many endpoints via direction on all scales above log^D; expectation telescope segment costs, entropy Jensen.
- Var test conditional two-sample inequality multiplied by p_i(y) measurable without box. ℓ² price b^4 by martingale differences in disjoint column groups and spatial overlap ≤Cb. Gain b using high-weight density all long middle portions and direction. Positive finite z via explicit event. No flaw identified on first review. Compiled cleanly and inspected p1,12.
    81	\newcommand{\flooring}{\mathcal G}
    82	\title{Curvature and conditional crossings\\in planar first-passage percolation}
    83	\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
    84	\date{}
    85	\begin{document}
    86	\maketitle
    87	\vspace{-1em}
    88	
    89	\noindent This draft uses the proposed two-sided fluctuation estimate of~\cite{int}. We first deduce that the second derivative measure of the shape in a slope chart is doubling. We then show how the past weights at several scales give information about the present location of the geodesic. This yields a power improvement on a lower bound for conditional collisions. As a consequence we obtain a uniform lower bound on the standard deviation with an exponent strictly above~$1/4$, and a H\"older exponent strictly above~$1/2$ for the derivative of the shape.
    90	
    91	\section{Results}
    92	
    93	On the unoriented edges of the square lattice take independent nonnegative weights of common law~$\nu$ with essential infimum~$\Tmin$. Write~$T$ for passage time, $\mu$ for the 
… [20229 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:00:08</summary>

````text
<current_time_reminder>It is 2026-12-13 09:00:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:00:11*

````text
exec
text([load("b"),load("tx"),load("bs"),load("build"),load("checkbk")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(cmd,max_output_tokens=3800,wait=10000)=>{let r=await tools.exec_command({cmd,workdir:load(\"bdir\"),max_output_tokens,yield_time_ms:wait});text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}","async (name,s,mode=\">>\")=>await eval(load(\"bf\"))(\"src/\"+name+\".tex\",s,mode)","async (dest,src,start,end,trans=(s=>s),how=\">>\")=>{let s=await eval(load(\"br\"))(\"../../\"+src+\".tex\");let i=typeof start===\"string\"?s.indexOf(start):s.split(\"\\n\").slice(0,start-1).join(\"\\n\").length+1,j=typeof end===\"string\"?s.indexOf(end,i+1):s.split(\"\\n\").slice(0,end).join(\"\\n\").length;if(i<0||j<=i)throw Error('ranges '+i+' '+j);s=trans(s.slice(i,j).trim());await eval(load(\"tx\"))(dest,\"\\n\"+s,how)}","async (parts=\"all\",max=2000)=>await eval(load(\"b\"))(\"bash run.sh \"+parts,max,30000)","async (names=\"*\")=>await eval(load(\"b\"))(\"f=/home/scott/.codex/skills/exposition-standards/scripts; files=\\\"\"+names.split(\" \").map(w=>\"src/\"+w+\".tex\").join(' ')+\"\\\"; python3 $f/check_shape.py $files | grep -vE '  ok  |within' | tail -22; python3 $f/check_vocabulary.py $files | head -24\")"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:00:11</summary>

````text
<current_time_reminder>It is 2026-12-13 09:00:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:00:14*

````text
exec
await eval(load("b"))("cat notes/start.md SPINE.md layout; cat ../regularity-check.md; nl -ba ../../regularity.tex | sed -n '81,354p'",10650)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

08:15:30. Self-review report pushed to main cff839f, 50/50 anchors 4b4e60c. Preliminary 5 statements front intro (all latter numbers at n=[nt], sharp tail and dual-end BM NEW from ../review/{tails,brownian}.md) tested 3pp. Template Latin Modern CM & article as house style. All figures editable TikZ in src templates. Aim single page title + compact 2-col ToC, main theorem next page. Need decide once full manuscript. No second reader per request. No formal certification. User notices: manuscript-audit, latex-math-writing, build-proof-dependency-graph (only generic ideas), cross-section-consistency, statement-spine, exposition-standards, math-figures, visual-paper (not applicable website, no deployment) and math-paper-campaign all informed and read. Keep editorial notes in this folder. See BRIEF, SPINE, STYLE, NOTATION, layout. 
V8 current helpers b(cmd,max=3800,ms=10000), bf(file,data,how='>'), br(file)=read, be(file,s=>transform), tx('name',String.raw content,how='>>') writes src/name.tex, te('name',s=>transform), bs(dest,srcDraftWithoutExt,linestartOrStringIncl,lineendInclOrStringExcl,transform,how) RAW source slice, build('front intro' or default all, max=2000) sets out/test.pdf or planar.pdf; bv([1,2],width=910,name='test') raster view. Draft what we can from scratch and adapt with care proof-by-proof. Existing labels indexed in checks/review and references. All working builds are scratch fragments. No stamped major issue until full PRECHECKS. 
Main paper v1 target. Plan formal closure of front A in Part V via exact R proved later Part VI in logical order. Later theorem proofs in Part VII and VIII. Capital letter system. Mark self-review only. Commands invoked using await eval(load("tx"))(...), etc.
08:49:45 UTC first 54 pp compiled with no warnings in scratch out/test.pdf "intro basic contact rate change upper trials balance firstsmooth orient separate pin flatness" = load("b3"), 236 labels, vocabulary checks clean (research draft front/title intentional). No stamped version until full manuscript integrated new version. See src, layout, BRIEF.md,SPINE.md,STYLE.md,NOTATION.md,notes/figures.md,notes/contact.md,notes/upper.md,notes/movement.md. All own review only. New unified proofs through power law under U standalone Kesten+Jacquet, no ABG even for C1 or strict convexity. t bounded unless |t|≤1 explicit, μ_v=μ(e₂). ρ=1/10 fixed henceforth. Namespaced labels \eqref{u:...} etc. 3 diagrams TikZ checked drafts, recheck final. New \dd_t for symmetric difference, D_n(i,j) strip face costs, \mx{x} max norm, |x| Euclidean, T_{n,t}=T(0,(n,[nt])), [u]=floor(u+1/2), F_{n,q}(i)=min_j(D_n(i,j)−q(j−i)) flat. p=g'(t) unless expressly symmetric. \ell_t(v)=g(t)v1+p(v2−tv1), P(v). \cts_a integrated contact estimate (all a now). 1.54− etc read source. Crucial new: Lemma s:losslem, Prop s:save apply to ANY starting interval bounded prices strict increasing difference first minus second with common terminal price -p 
… [33794 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:00:14</summary>

````text
<current_time_reminder>It is 2026-12-13 09:00:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:00:17*

````text
exec
await eval(load("b"))("cat STYLE.md NOTATION.md BRIEF.md src/00.tex src/intro.tex src/natural.tex; cat ../review/errata.md",7105)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:

Warning: truncated output (original token count: 8058)
Total output lines: 331

House style article, letter 11pt Latin Modern CM, microtype, 1.05in margins, dark blue links, compact abstract with source status, table of contents by section after title. Part I statement, deduction and proof ideas, Parts II onwards details, consequences, appendices. Place headline theorem at opening. Short opening paragraphs at parts and sections. Standard heading sizes. Global numbers by section. A few useful vector figures and tables. Color only as additional key in diagrams. Running title and page header with thin rule. Keep theorem statements short, test shape and vocabulary. No long lists except tests, inductions, and hypotheses. Short names grounded in probability and geometry, exact proof addresses. Prose as in developer instructions, no semicolons or explanatory colons. No page quota.
Detailed reader. Probabilist who knows subadditivity, elementary percolation and measure theory, standard compactness and weak convergence machinery. Can state classical named results with citations, write out transports incl BK quantization, entropy bound, probability exponents and uniformity. Every choice that could be stochastic explained before use, no conditioning on unknown optimal paths. Dyadic orders of limits at objectionable steps, old field and fresh separated throughout. Show the factor 1/2 in integrated minimum, flip sign in response, inward slope conventions, coefficient common in all tilts and prices. Include mathematical figures where they reduce risk of misunderstanding, schematic labels exact on proofs. Mark paper as proposed proof needing independent scrutiny throughout.
Checks. Use src/00.tex preamble with build script. tex single source paragraphs, dollar inline, display environments equation[*] align[*] multline, not backslash bracket, tie reference numbers and inline math; display final punctuation with thin space. Draft alternate letters for the same object only if explicit. Prevent empty headings and stranded proof starts. Check every rendered page before release plus all changed pages during writing. Aim statements ≤100 words, ≤4 references; all hypotheses survive. No Lean claims, agent vocabulary or nicknames in math. Commands b and tx etc stored in V8. 
Exemplar. AB CurvatureVariance lines 17–73 main proof outline and theorem position, IsotropicVariance lines 16–53 definition before theorem, ABG contents lines 16–70 and arguments; retain mechanism clarity and emphasis on exact hypotheses including thresholds. Adopt one paper's own proof organization. 
User calibration. Beautiful long research paper with thorough proofs and an engaging introduction. Author-assigned checks alone. This is a new presentation, no author names supplied. Use research draft heading with no personal attribution, compact date in version file only.
Common symbols. ν common law τ_e nonnegative iid; τ_* inf supp; T, μ; |z| Euclidea
… [25505 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:00:17</summary>

````text
<current_time_reminder>It is 2026-12-13 09:00:17 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:00:21 UTC

The first 67 pages compile cleanly. The reference check found no missing labels, duplicates or apparent circular dependencies. I’m now writing the argument that compares bending on the two sides of a slope, which is what lets us use the same spatial scale for paths displaced in either direction.

*Tool call — 2026-12-13 09:00:22*

````text
exec
await eval(load("b"))("cat src/windows.tex; cat notes/{intrinsic,upper}.md; cat ../review/pressure.md",6100)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\section{Fluctuations at the scale of a single second difference}\label{w:intrinsic}

The bound in Theorem~\ref{u:upper} uses an entire interval of lengths. We now show that the length at which the cost is measured suffices, and obtain a matching lower bound. We keep~$\rho=1/10$ and~$|t|\le1$.

\begin{theorem}\label{w:natural}
Under~\eqref{U}, uniformly for~$n\ge1$,
\begin{equation}\label{w:eqv}
 B(n,t)\asymp R(n,t)\asymp\sd T_{n,t}\,.
\end{equation}
For some~$\eta>0$ and all sufficiently large~$n$,
\begin{equation}\label{w:neg}
 \PP\big(T_{n,t}<ng(t)-\eta R(n,t)\big)\ge\eta\,.
\end{equation}
For all real~$s\ge r\ge1$,
\begin{equation}\label{w:growth}
 c(s/r)^\rho\le R(s,t)/R(r,t)\le\sqrt{s/r}\,,\qquad R(s,t)\ge c s^{1/4}\,.
\end{equation}
The norm on the unit circle is of class~$C^{1,1/2}$.
\end{theorem}

Consequently, a two-sided quadratic bound on the symmetric second difference at a single slope is equivalent to fluctuations of order~$n^{1/3}$ there. More generally, if~$\dd_t(u)\asymp u^p$ for small~$u>0$ then~$\sd T_{n,t}\asymp n^{(p-1)/(2p-1)}$. These follow from~\eqref{u:R} and~\eqref{w:eqv}. For the converse use~$s=u/\dd_t(u)^2$, so~$R(s,t)=u/\dd_t(u)$. This equivalence gives a way to ask which properties of the shape force an exponent, before deciding whether the other exponents can occur.

The main task is to get a positive probability of beating the time constant. We first prove the following at lengths for which the maximum over shorter lengths in~\eqref{u:R} is already controlled.
\begin{proposition}\label{w:cheap}
Fix~$C_*<\infty$. Along any sequence~$n\to\infty$, $|t|\le1$ with~$B(n,t)\le C_*R(n,t)$, there are a further subsequence, a fixed rational~$h>0$ and~$\eta>0$ such that
\begin{equation}\label{w:cheapbd}
 \PP\big(T_{[hn],t}<[hn]g(t)-\eta R(n,t)\big)\ge\eta\,.
\end{equation}
\end{proposition}

Here is the argument. If a negative cost after subtraction of the time constant were impossible in the limit, every limiting crossing cost would lie above a common linear function. After subtracting it, long paths of small total cost require consecutive strips to admit crossings of cost zero that join up. We will use the outward movement to show that such zeros are either too sparse to join up or so numerous that they violate the pinning estimate. Then, if~$B$ greatly exceeds~$R$ somewhere, the scale~$B$ must grow as slowly as~$s^\rho$ over a long range of lengths. We will use the cheap crossings from Proposition~\ref{w:cheap} to show this is impossible by a variance lower bound.

\subsection{Coordinates before the comparison of scales}\label{w:coord}

It will be convenient to have estimates also at lengths where~$B/R$ may be large. Suppose
\begin{equation}\label{w:regime}
 R(n,t)\le Q\,,\qquad C_*^{-1}B(n,t)\le Q\le C_*B(n,t)\,.
\end{equation}
Use the symmetric choice
\begin{equation}\label{w:sec}
 n\dd_t(w/n)=Q\,,\qquad
 p_*=\frac{g(t+w/n)-g(t-w/n)}{2w/n}\,,\qquad
 \ell_*(v)=g(t)v_1+p_*P
… [11658 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:00:22</summary>

````text
<current_time_reminder>It is 2026-12-13 09:00:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:00:29*

````text
exec
await eval(load("b"))("rg -B3 -A4 'label\\{(u:change|u:timeR|u:tail|b:tail|b:pres|b:ordinary|s:stripbd|u:rec|u:R|f:rough)' src/{basic,upper,orient,flatness}.tex; head -95 src/basic.tex; cat notes/figures.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 4427)
Total output lines: 204

src/flatness.tex-\end{theorem}
src/flatness.tex-
src/flatness.tex-A consequence at this point of the proof is a uniform improvement by a power over the square root scale. We set~$\rho=1/10$ in~\eqref{u:R} for the rest of the argument, unless indicated otherwise. Theorem~\ref{u:regshape} with~$\epsilon=1/4$ gives~$\dd_t(v)\le C|v|^{5/4}$, and~\eqref{f:power} will give the reverse bound with exponent~$P$. Hence, by substitution in~\eqref{u:R},
src/flatness.tex:\begin{equation}\label{f:rough}
src/flatness.tex- c n^{1/6}\le R(n,t)\le B(n,t)\le C n^{1/2-\xi}\,,
src/flatness.tex- \qquad \xi=\frac1{4P-2}\,,\quad |t|\le1\,.
src/flatness.tex-\end{equation}
src/flatness.tex-The same holds on any fixed bounded slope interval by~\eqref{u:change} and symmetry. Theorem~\ref{u:upper} then gives an upper bound~$C n^{1/2-\xi}$ on the standard deviation and mean error in all directions. In later sections we will return to~$R$ itself.
--
src/orient.tex-
src/orient.tex-\begin{lemma}\label{s:strip}
src/orient.tex-Uniformly for pairs on opposite faces satisfying~$|g'((j-i)/n)|\le\mv-\kappa$, with overwhelming probability
src/orient.tex:\begin{equation}\label{s:stripbd}
src/orient.tex- 0\le D_n(i,j)-T(s_i,z_j)\le C(\log n)^C\,.
src/orient.tex-\end{equation}
src/orient.tex-\end{lemma}
src/orient.tex-
--
src/basic.tex- \le C e^{-c r}\qquad(r\ge1)\,.
src/basic.tex-\end{equation}
src/basic.tex-One can use~$c\,\#\pi$ in the cost test by summing the estimate over the possible lengths. For a prescribed path with~$l$ edges the exponential moment gives
src/basic.tex:\begin{equation}\label{b:pres}
src/basic.tex- \PP(T(\pi)>C l+u)\le C\exp(-c(l+u))\qquad(u\ge0)\,.
src/basic.tex-\end{equation}
src/basic.tex-In particular minima are attained in every connected subgraph, almost surely simultaneously for all such subgraphs. Indeed from any fixed start there are only finitely many paths below each fixed cost.
src/basic.tex-
src/basic.tex-Let~$a(z)=\E T(0,z)$. Stationarity and the triangle inequality give subadditivity, and~$a(z)\le |z|_1\E\tau_e$. Thus the limit defining~$\mu$ exists on~$\Z^2$, agrees with the infimum over~$k$, and extends first to rational and then to real arguments by homogeneity and the Lipschitz bound. The lower bound~\eqref{b:length} gives~$\mu(z)\ge c|z|$. This proves that~$\mu$ is a norm. It has all the symmetries of the square.
src/basic.tex-
src/basic.tex:\begin{proposition}\label{b:ordinary}
src/basic.tex-Assume~\eqref{W}. For~$z\ne0$, $n=|z|$, and~$u\ge1$,
src/basic.tex-\begin{align}
src/basic.tex: \PP\big(|T(0,z)-a(z)|>C(\sqrt{nu}+u)\big)&\le e^{-u}\,,\label{b:tail}\\
src/basic.tex- 0\le a(z)-\mu(z)&\le C\sqrt{n\log(2+n)}\,.\label{b:mean}
src/basic.tex-\end{align}
src/basic.tex-\end{proposition}
src/basic.tex-
--
src/upper.tex-This expression makes sense even when a tangent at~$t$ has yet to be found. The comparison of Section~\re
… [12332 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:00:29</summary>

````text
<current_time_reminder>It is 2026-12-13 09:00:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:00:34*

````text
exec
await eval(load("b"))("nl -ba ../../portal.tex | sed -n '81,210p'; sed -n '91,140p' src/basic.tex",4406)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 5108)
Total output lines: 167

    81	\[
    82	 \Qz=\{v: u\le v_1\le u+r,\ |P(v-z)|\le 4W_r\},
    83	\]
    84	using just the layers in this time range. Boxes refer to the ordinary edges with both endpoints in the box. We can fix all weights outside the union of the boxes arbitrarily, and use any prices fixed given these outside data. All probability statements of Theorem~\ref{mom} are for independent weights of law~$\nu$ on the union of the boxes, with the other data fixed. The infima in~\eqref{cost} are assumed finite under this law.
    85	
    86	\paragraph{Approaches with local bounds.}
    87	Fix~$C_0\ge10$. Let~$E_z(C_0)$ require two walks, one for each problem, with all the following properties.
    88	\begin{enumerate}
    89	\item They have slack~$C_0 Q_r$. Their initial parts up to the cut at~$u-4r$ have no common ordinary edge.
    90	\item In the layers of the time interval~$[u-20r,u+20r]$ both walks lie in~$|P(v-z)|\le C_0 W_r$.
    91	\item On either walk write~$a_J,b_J$ for its sites at the cuts~$u-2r,u+2r$. The part between them has reduced cost at least~$-C_0 Q_r$. There are walks from~$a_J$ to every site~$v$ of~$\Qz$ and from~$v$ to~$b_J$, each of reduced cost at most~$C_0 Q_r$ and staying in~$|P(\cdot-z)|\le C_0 W_r$. The sites in the box include the layer copies used in its definition.
    92	\end{enumerate}
    93	
    94	\begin{thm}\label{mom}
    95	Assume~\eqref{U}. Given an integer~$j\ge1$ and~$\eps>0$, there are events~$G_z$, each using only the weights of~$\Qz$, such that
    96	\begin{equation}\label{moments}
    97	 \PP(G_z)\ge 1-\eps,\qquad
    98	 \E\left(\sum_{z\in\mathcal Z}\one_{E_z(C_0)\cap G_z}\right)^j\le C .
    99	\end{equation}
   100	The events can be chosen independently of the prices, the other boxes and the weights outside them. The bound, the length thresholds and~$C_*$ may depend on~$C_0,\nu,D_0,j,\eps$.
   101	\end{thm}
   102	
   103	In particular the bound is independent of the number of layers in the whole problem. We keep the test~$G_z$ in the statement. A union bound over the exceptional probabilities of these tests need not be useful. We give an application based on conditional expectation in Section~\ref{apply}.
   104	
   105	\paragraph{Idea of the proof.}
   106	A short part of~$\Qz$ can occasionally offer a saving much larger than~$Q_r$. At a suitable threshold the probability of two disjoint savings close to this threshold is very small compared with the probability of one. A monotone conditional change of weights can then make such a saving available. We arrange that it is required by every nearly optimal path, yet the two old initial pieces ending at~$u-4r$ can still be used. This distinguishes~$z$ among all locations, up to bounded multiplicity. For higher moments it matters that the witnesses at other boxes are preserved with a larger tolerance.
   107	
   108	
   109	\section{Savings in
… [14774 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:00:35</summary>

````text
<current_time_reminder>It is 2026-12-13 09:00:35 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 09:00:56</summary>

**Unifying the starting-cell theorem**

</details>

*Tool call — 2026-12-13 09:00:57*

````text
exec
text(load("bf"));await eval(load("b"))("rg 'F_\\{|F\\^' src/{contact,change,flatness}.tex | head -23; cat src/intro.tex | tail -54")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

async (file,t,mode=">")=>{if(!/^[a-zA-Z0-9._\/-]+$/.test(file))throw Error(file);await eval(load('b'))('cat '+mode+' '+file+" <<'__B_END__'\n"+t.trimEnd()+'\n__B_END__')}
src/contact.tex: F_{N,q}(i)=\min_{j\in\Z}\{D_N(i,j)-q(j-i)\}\,.
src/contact.tex: \E\big(F_{N,q}(i)-F_{N,q}(j)\big)^2\le C_\kappa |i-j|\,.
src/contact.tex:Indeed, the two affine costs cross at~$c=f-g$. The last term accounts for a crossing outside the interval. Take~$f=F_{N,q}(i)$ and~$g=F_{N,q}(j)$, for~$i<j$. If we raise the lower start by one and write~$f'=F_{N,q}(i+1)$, stationarity cancels the term linear in~$M$. Thus
\begin{equation*}
 z_n=(n,[nt])\,,\qquad P(v)=v_2-tv_1\,.
\end{equation*}
Here~$[u]=\lfloor u+1/2\rfloor$. A geodesic is a simple path of minimum weight. We include all visits to a column, even when a path returns to it. Fix~$0<\alpha<1/2$. Constants in statements about the interior of a crossing can depend on~$\alpha$.

\begin{maintheorem}[Transverse wandering]\label{th:wander}
Assume~\eqref{U}. For~$x\ge1$,
\begin{equation}\label{main:wandu}
 \PP\big(\exists\,\pi:0\to z_n\text{ geodesic},\ \max_{v\in\pi}|P(v)|\ge x n^{2/3}\big)
 \le C\exp\big(-c\min\{x^3,x n^{2/3}\}\big)\,.
\end{equation}
For every integer~$i\in[\alpha n,(1-\alpha)n]$, each sign~$\epsilon=\pm1$ and~$1\le x\le c_\alpha n^{1/3}$,
\begin{equation}\label{main:wandl}
 \PP\left(
 \begin{array}{c}
 \epsilon P(v)\ge x n^{2/3}\ \text{at every visit to column }i\\
 \text{by every geodesic from }0\text{ to }z_n
 \end{array}\right)\ge c_\alpha\exp(-C_\alpha x^3)\,.
\end{equation}
\end{maintheorem}

Choose a geodesic from~$0$ to~$z_n$ by any measurable rule and let~$Y_i$ be the height of its first visit to column~$i$. Keep all the edges with both endpoints in~$\{v_1\le i\}$ and replace the rest by independent copies. What is the probability that the new geodesic first visits this column at the same vertex? If~$\mathcal F_i$ is generated by the retained weights and~$p_i(y)=\PP(Y_i=y\mid\mathcal F_i)$, this probability is~$\sum_y\E p_i(y)^2$. Any additional independent randomness in the selection is also resampled.

\begin{maintheorem}[Conditional collisions]\label{th:coll}
Under~\eqref{U}, for each~$0<a<b<1$ and all sufficiently large~$n$,
\begin{equation}\label{main:coll}
 c_{a,b} n^{2/3}\le
 \sum_{a n\le i\le b n}\sum_{y\in\Z}\E p_i(y)^2
 \le \sum_{i=1}^{n}\sum_{y\in\Z}\E p_i(y)^2
 \le C n^{2/3}\,.
\end{equation}
\end{maintheorem}

Thus the mean probability of a collision in a fixed interior interval of columns is of order~$n^{-1/3}$. Two independent fields give a different answer. For the common selection by secondary weights specified below, even the most likely height of a first visit in the interior has probability of order~$n^{-2/3}$.

\subsection{Local changes of the endpoints}

Write~$p=g'(t)$. For~$w>0$ define a random field on~$w^{-1}\Z^2$ by
\begin{equation}\label{main:proc}
 Z_{n,w}(i/w,j/w)=
 \frac{T((0,i),z_n+(0,j))-T(0,z_n)-p(j-i)}{\sqrt w}\,.
… [948 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:00:57</summary>

````text
<current_time_reminder>It is 2026-12-13 09:00:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:01:51*

````text
exec
await eval(load("tx"))("doubling",String.raw`\section{The mass of adjacent intervals}\label{d:sec}

We have so far related a random scale to a \emph{symmetric} second difference. In applications to a path displaced to one side of the line, we need the corresponding \emph{one-sided} estimate. The key is that a point on one face of a strip is free to choose its partner on the opposite face. Even with this advantage the mean cost, properly centered, cannot be negative.

We will use Theorem~\ref{w:natural} on arbitrary fixed bounded slope intervals. For~$1<|t|\le C_0$, reflect to positive slope, interchange axes and take length~$[n|t|]$ and slope~$1/|t|$. The rounding changes the displacement by a bounded amount and the centering by~$O(1)$. By~\eqref{u:timeR} and~\eqref{u:change} the scales are comparable. In particular~\eqref{w:neg} transfers by the triangle inequality and~\eqref{b:pres}, decreasing~$\eta$. We use the notation
\begin{equation}\label{d:units}
 Q_s=R(s,t)\,,\qquad W_s=Q_s^2\,,\qquad u_s=W_s/s\,,
 \qquad s\dd_t(u_s)=Q_s\,.
\end{equation}
Unless otherwise specified,~$|t|\le1$. Constants can depend on the chosen interval when it is enlarged. From now on we use the tangent
\begin{equation}\label{d:tangent}
 p=g'(t)\,,\qquad \ell_t(v)=g(t)v_1+p P(v)\,,\qquad
 e_t(u)=g(t+u)-g(t)-pu\,.
\end{equation}
The reduced cost of a walk of displacement~$z$ is
\begin{equation}\label{d:red}
 A(\pi)=T(\pi)-\ell_t(z)\,.
\end{equation}
Thus~$A$ is in the original cost units. We use \emph{time} for the first coordinate, including on a walk which visits some columns more than once. We write~$\varsigma=\diff g'$ for the second derivative measure.

\begin{theorem}\label{d:doubling}
The measure~$\varsigma$ gives comparable masses to any two adjacent intervals of equal length in a fixed bounded interval. In particular it is doubling there.
\end{theorem}

\subsection{Comparison with a free endpoint}

By strict convexity,~$|p|\le\mv-\kappa$ for some~$\kappa>0$ uniformly on the chosen interval. For integral~$s\ge2$ write
\begin{equation}\label{d:flat}
 X_s=\min_j\{D_s(0,j)-\ell_t(s,j)\}
     =F_{s,p}(0)-s(g(t)-pt)\,.
\end{equation}
We will use both orientations of this problem. Rotation by~$\pi$ and interchange of the two ends preserve the forward displacement. In particular the cost from a free starting point to a specified endpoint has the same law after reduction.

\begin{lemma}\label{d:nonnegative}
For~$s\ge2$ we have
\begin{equation}\label{d:mean0}
 0\le \E X_s\,,\qquad \E (X_s)_+\le C Q_s\,.
\end{equation}
\end{lemma}

\begin{proof}
For fixed~$s$ the minimum and a chosen minimizing height have all moments. Indeed, for~$|j|\ge C_1s$ the norm exceeds the linear form by at least~$c|j|$. Use~\eqref{b:tail}, a prescribed competitor and~\eqref{b:pres}. Concatenate minimizing crossings in consecutive independent strips, each time starting from the previous endpoint, using an integer translation of the same selection rule. The reduced costs and displacements of the crossings form independent identically distributed pairs. After~$k$ crossings the endpoint divided by~$k$ converges almost surely to a vector~$v$ with first coordinate~$s$. By~\eqref{b:tail}, the free costs from zero to all sites within distance~$C_0 k$ are at least the norm minus~$o(k)$ almost surely for each fixed~$C_0$. Thus the limit of the reduced cost per crossing is at least~$\mu(v)-\ell_t(v)\ge0$. This limit equals~$\E X_s$.

Use the endpoint~$[st]$ for the upper bound. The cost there is controlled by~\eqref{u:tail}, \eqref{w:eqv} and~\eqref{s:stripbd}. On the exceptional event of the last estimate, apply Cauchy--Schwarz and use a prescribed path. Bounded lengths are included by choosing the constant sufficiently large.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{d:doubling}]
For small~$u>0$ put~$e=e_t(u)$ and~$t'=t+u/2$. We use a length at which travel in direction~$t'$ costs little extra on the scale of the fluctuations in that direction. More precisely fix a small~$\delta>0$ and take
\begin{equation*}
 n=\left\lceil\frac{\delta^2 u}{e^2}\right\rceil\,,\qquad H=\sqrt{nu}\,.
\end{equation*}
Both tend uniformly to infinity by strict convexity and uniform differentiability. Since~$e_t\ge0$, we have~$\dd_{t'}(u/2)\le e/2$. Hence
\begin{equation*}
 n\dd_{t'}(u/2)\le ne/2\le\delta H\,,
 \qquad R(n,t')\ge H/\sqrt2\,,
\end{equation*}
by testing~$H/\sqrt2$ in~\eqref{u:R}. Use~\eqref{w:neg} in direction~$t'$ and transfer to the strip by~\eqref{s:stripbd}. The error is~$o(R(n,t'))$ by~\eqref{w:growth}. With probability bounded below we obtain
\begin{equation*}
 X_n\le n e_t(u/2)-c R(n,t')+O(1)\le -c_1H
\end{equation*}
for~$\delta$ small enough. The first estimate in~\eqref{d:mean0} forces the positive part of~$X_n$ to compensate for this. The second gives~$R(n,t)\ge c_2 H$.

Test~$\sqrt a H$ in~\eqref{u:R} at~$t$, with~$a>0$ fixed sufficiently small. We find
\begin{equation*}
 e_t(-a u)\le 2\dd_t(a u)\le 2\sqrt a H/n\le C e_t(u)\,.
\end{equation*}
The left side is at least~$(a u/2)\varsigma([t-au/2,t])$ and the right side at most~$C u\varsigma([t,t+u])$. We have proved
\begin{equation*}
 \varsigma([t-au/2,t])\le C'\varsigma([t,t+u])\,.
\end{equation*}
Move the common endpoint to the left by~$au/2$ and apply the inequality again. The new interval on the right is covered by the two already controlled. After at most~$\lceil2/a\rceil$ steps we have covered~$[t-u,t]$. Reflection gives the reverse inequality. The proof on a fixed bounded interval uses estimates on a slightly larger one. For lengths bounded away from zero use compactness, since~$\varsigma$ has no atoms and charges every nonempty open interval.
\end{proof}

\begin{corollary}\label{d:scale}
There are~$1<p_0\le P_0<\infty$, $0<\beta_0\le\beta_1<1/2$ and~$u_0>0$ such that
\begin{align}
 e_t(\pm u)&\asymp \dd_t(u)\asymp u\,\varsigma([t-u,t+u])\qquad (0<u\le u_0)\,,\label{d:both}\\
 c(v/u)^{p_0}\le \dd_t(v)/\dd_t(u)&\le C(v/u)^{P_0}\qquad (0<u\le v\le u_0)\,,\label{d:power}\\
 c(s/r)^
… [932 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:01:51</summary>

````text
<current_time_reminder>It is 2026-12-13 09:01:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:02:02*

````text
exec
await eval(load("b"))("rg -n 'P_0\\b|\\bp_0\\b' src | head -40; cat run.sh")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

src/negative.tex:121:If a fixed point belongs with probability~$p_0\in(0,1)$, take a sequence of distinct points converging to it from one side. The hitting probabilities of singletons need not be the same because of~$Y$. Enlarge~$Y$ to~$Y+[-1,1]$. By simultaneous translation invariance the probabilities for this enlarged interval at all the points of the sequence sufficiently close to the fixed point are at least~$p_0$. Lemma~\ref{n:ind} gives pairwise independence. By the second moment bound, arbitrarily close points are then hit almost surely. Closedness forces the fixed point to be hit almost surely for the enlarged interval, contrary to the preceding paragraph.
src/windows.tex:65: C v^2\big(P_0(r)+\sqrt{|x|}\big)\,,\qquad
src/windows.tex:66: P_0(r)=\begin{cases}r^\rho&0<r\le1\,,\\ \sqrt r&r\ge1\,,\end{cases}
src/balance.tex:18:for a fixed~$\kappa_0>0$. Indeed in the second case~$|p-p_0|\le Q/w\le m/8$ by~\eqref{u:coerc} and~\eqref{u:wbd}. Thus~$|p_0|\ge3m/4$ and~$(\zeta_0)_1\ge3m/4$ by~\eqref{u:support}. Also~$(\zeta_0)_1\le m$. It follows that~$5m/8\le\zeta_1\le9m/8$, and~$p$ has the sign of~$t$ by evenness and convexity. Hence~$|p_v|\le3m/8$ while~$\mu(v)\ge m$. This argument works with~$\sigma=0$ whenever~$|p|\le7m/8$, without taking any limit.
src/doubling.tex:75:There are~$1<p_0\le P_0<\infty$, $0<\beta_0\le\beta_1<1/2$ and~$u_0>0$ such that
src/doubling.tex:78: c(v/u)^{p_0}\le \dd_t(v)/\dd_t(u)&\le C(v/u)^{P_0}\qquad (0<u\le v\le u_0)\,,\label{d:power}\\
src/doubling.tex:90:For sufficiently large~$r$, this gives~\eqref{d:ratio} with exponents~$(p_0-1)/(2p_0-1)$ and~$(P_0-1)/(2P_0-1)$. Use~\eqref{w:growth} also for the stated lower exponent and enlarge constants for bounded smaller lengths.
src/upper.tex:160:Thus~$f(0)=0$, $f(\pm1)=1$ and, for any~$p_0\in\partial g(t)$,
src/upper.tex:164: |p-p_0|w/Q\le1\,.
src/upper.tex:166:These follow by convexity and the slopes of the two secants. For~$r>0$ the reduced shape equals~$r f(y/r)$, always at least~$|y|-2r$. With~$p_0$ in place of~$p$ the reduced shape is nonnegative.
src/upper.tex:168:We will use a particular support~$\zeta_0=(g(t)-tp_0,p_0)$ satisfying
src/upper.tex:170: (\zeta_0)_1\ge |p_0|\,,\qquad (\zeta_0)_1\ge\mu(e_2)/2\,.
src/upper.tex:172:To see this, reflect to take~$0\le t\le1$. At~$t=0$ take~$p_0=0$. Otherwise a supporting vector has nonnegative entries by reflection. For~$t<1$ compare its action on~$(1,t)$ and on~$(t,1)$, which have the same norm. At~$t=1$ average a support with its reflection about the diagonal. In either case~$g(t)\ge\mu(e_1)=\mu(e_2)$ gives the second assertion. Here and below a line supporting~$g$ gives a supporting vector of~$\mu$ by homogeneity and convexity, first locally around~$(1,t)$, hence globally.
src/trials.tex:7:Put~$\Psi(v)=\max(v,v^2)$ for~$v>0$ and~$P_0(r)=r^\rho$ when~$0<r\le1$, $P_0(r)=r^\gamma$ when~$r>1$. Consider vertices whose displacement is~$(r,y)$ in~\eqref{u:coord}, with~$s=nr\ge1$ and
… [2701 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:02:02</summary>

````text
<current_time_reminder>It is 2026-12-13 09:02:02 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:02:12 UTC

The comparison now has a short proof. If one side of the shape bends very little, a path aimed slightly to that side has a positive chance of beating the tangent by a large amount. The mean cost to a freely chosen endpoint has to stay nonnegative. That forces a comparable fluctuation scale at the original slope and bounds how sharply the other side can bend.

*Tool call — 2026-12-13 09:03:08*

````text
exec
await eval(load("te"))("doubling",s=>s.replaceAll("P_0","p_1"))
await eval(load("tx"))("doubling",String.raw`
\subsection{An estimate for all walks from a cell}\label{d:all}

We next prove an estimate in which the initial point can vary in a cell and the final point is arbitrary. It will be used at many different lengths, including lengths much shorter than the duration of a walk. For~$z\in\R$ write~$z^\pm=\max\{\pm z,0\}$.

\begin{proposition}\label{d:allwalk}
Fix~$m\ge1$ and a rectangle of side lengths~$m,W_m$ in coordinates~$(v_1,P(v))$. For each~$v\ge1$, outside probability~$C e^{-c v}$ every walk starting in that rectangle, with displacement~$z$, satisfies
\begin{equation}\label{d:amp}
 A(\pi)\ge c\,\frac{|P(z)|}{Q_m}
       +c\,\frac{z_1^-}{m}Q_m-C\left(v+\frac{z_1^+}{m}\right)Q_m\,.
\end{equation}
One can instead prescribe the rectangle containing the final point, with the same forward displacement in the estimate.
\end{proposition}

\begin{proof}
We first treat large integral~$m$. Use coordinates~$(r,x)=(z_1/m,P(z)/W_m)$ for displacements and divide reduced costs by~$Q_m$. The reduced norm for~$r>0$ in these units is
\begin{equation}\label{d:price}
 \frac{mr}{Q_m}e_t(xu_m/r)\,.
\end{equation}
It is bounded by~$2r$ for~$|x|\le r$ by convexity and~\eqref{d:units}. For~$1\le r\le 10$, $|x|\ge10$, $|x|u_m/r\le u_0$, it is at least~$c|x|^{p_0}$ by~\eqref{d:both}--\eqref{d:power}.

\step{One step}
Fix~$D$ large and put~$a=D^{4/5}$. Partition the scaled plane into squares of some small fixed side. For the initial point in a fixed such square and for
\begin{equation*}
 |r|\le1\,,\qquad |x|\le D+1\,,
\end{equation*}
all free costs after reduction and scaling are at least~$-a/2$, and at least~$20a$ if~$|x|\ge D$ or~$r=-1$. This holds except with probability~$C\exp(-c D^\omega)$, $\omega>0$, for~$m$ sufficiently large depending on~$D$.

To check this, the possible second points use~$O(D)$ squares. For each pair of squares extend the chord on both ends to anchors two units of time outside the respective squares using Lemma~\ref{w:caps}. This lemma applies to the tangent by~\eqref{w:bounds}, with an extra error~$C$ in our units, and a connection of duration two follows also by taking~$2m$ as the reference length. The transverse displacement between anchors is~$x+O(1)$ and the time is between two and six. The triangle inequality and~\eqref{w:pair} bound the free cost from below by the reduced norm between anchors minus
\begin{equation*}
 C D^{1/5}(1+\sqrt D)
\end{equation*}
outside probability~$C e^{-D^{1/10}}$ per pair, by taking parameter~$D^{1/10}$. For fixed~$D$ all required slope restrictions hold for large~$m$. The error is~$o(a)$ as~$D\to\infty$ and the reduced norm is nonnegative, at least~$c D^{p_0}$ for~$|x|\ge D$. For~$r=-1$ simply use nonnegativity of the weights. This gives a lower bound~$(mg(t)-C(D+1)W_m)/Q_m$ which tends to infinity by~\eqref{f:rough}.

\step{Stopping the pieces}
It suffices to prove~\eqref{d:amp} for simple paths by erasing loops. From each cut, stop at the first vertex where one of the following occurs, measuring displacement and cost since that cut.
\begin{enumerate}
\item The absolute time displacement reaches~$1$ or the absolute transverse displacement reaches or exceeds~$D$.
\item The reduced cost in our units is at most~$-a$.
\item The path ends.
\end{enumerate}
The second stopping rule bounds the possible benefit of a single very cheap piece. Indeed no edge can reduce the accumulated cost by more than~$C/Q_m$. Thus every piece costs at least~$-2a$ in our units. Its absolute transverse displacement is at most~$D+1$.

Call a piece bad if its cost is at most~$-a$ or if it exits transversely or at time~$-1$ with cost below~$10a$. From its starting square the one-step estimate bounds the probability of such a path by~$C\exp(-cD^\omega)$. Use just the specified endpoint restrictions and the upper cost bound for the alternative in question. In particular we omit any restriction on the earlier partial costs. A bad piece witnesses this decreasing event on its own edges.

Write~$j$ for the number of pieces, $b$ for the bad pieces and~$l$ for the good transverse or backward exits. All remaining pieces except possibly the last advance by one unit of time. Since all advance by at least~$-1$,
\begin{equation*}
 j\le z_1/m+2l+2b+2\,,\qquad
 A(\pi)/Q_m\ge 10a l-2a(j-l)\,,\qquad
 |P(z)|\le j(D+1)W_m\,.
\end{equation*}
If~$b\le(j+v)/100$, substitution gives
\begin{equation*}
 A(\pi)/Q_m\ge 3a j-6a z_1/m-C a v\,,
\end{equation*}
which yields~\eqref{d:amp}. There are a bounded number of first squares, at most~$C D$ choices of each subsequent square, and at most~$2^j$ lists of the bad indices. Their witnesses are disjoint. By the product inequality of Section~\ref{b:product} the probability of an exception for any~$j$ is at most
\begin{equation*}
 C\sum_{j\ge1}(C D)^j\big(C\exp(-cD^\omega)\big)^{(j+v)/100}
 \le C'e^{-c'v}
\end{equation*}
by fixing~$D$ sufficiently large and then taking~$m\ge m_0(D)$.

For any real~$m\ge1$ apply the result at length~$\max\{m_0,\lceil m\rceil\}$ and use~\eqref{w:growth} to adjust the constants. Rotation and reversal prove the other orientation.
\end{proof}

We give three uses of this estimate. In each, a statement about all unrestricted walks also applies to the walks confined to a strip. When their weights alone are required, one can take the actual largest shortfall in the estimate for these walks, a variable measurable inside the strip.

\begin{corollary}\label{d:region}
Suppose~$s\ge1$, $k,D,v\ge1$. In a fixed region of side lengths~$ks,DkW_s$ in coordinates~$(v_1,P)$, except with probability~$C(1+D)k^2 e^{-c v k}$, every walk in the region satisfies
\begin{equation}\label{d:span}
 A(\pi)\ge c\,\frac{\operatorname{span}_P(\pi)}{Q_s}-C v k Q_s\,,
\end{equation}
where the span is the range of~$P$ on the vertices of~$\pi$.
\end{corollary}

\begin{proof}
Cover by~$C(1+D)k^2$ rectangles as in Proposition~\ref{d:allwalk} and take parameter~
… [2754 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:03:09</summary>

````text
<current_time_reminder>It is 2026-12-13 09:03:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:03:15*

````text
exec
text(load("b5")); await eval(load("checkbk"))("doubling")
await eval(load("b"))("nl -ba ../../profiles.tex | sed -n '61,302p'",6031)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

intro basic contact rate change upper trials balance firstsmooth orient separate pin flatness windows negative zero natural
shape: 7 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

    61	\]
    62	Thus~$h$ is concave with~$h'(p)=-t_p$. On bounded slope ranges~$|p|<\mu(e_2)$ with a uniform gap, by strict convexity.
    63	
    64	In a vertical strip of integer length~$N$ omit the vertical edges on its two faces. Let~$d_N(x,y)$ be the resulting passage distance between height~$x$ on the initial face and height~$y$ on the other, taking~$+\infty$ for disconnected pairs at~$N=1$. Define the random profile
    65	\begin{equation}\label{F}
    66	 F_{N,p}(x)=\min_{y\in\Z}\{d_N(x,y)-p(y-x)\}\qquad(x\in\Z).
    67	\end{equation}
    68	It is stationary under integer translations of~$x$. We use linear interpolation between integers. Constants in all estimates are uniform on the indicated slope ranges and can depend on the law. Write~$[v]$ for nearest integer rounding.
    69	
    70	\begin{thm}\label{root}
    71	Under~\eqref{use}, there are~$C,c,\omega>0$ such that, uniformly for~$|t_p|\le5/4$, $N\ge1$ and integers~$x\ne y$,
    72	\begin{equation}\label{rough}
    73	 \PP\big(|F_{N,p}(x)-F_{N,p}(y)|>v\sqrt{|x-y|}\big)
    74	       \le C e^{-c v^\omega}\qquad (v\ge1).
    75	\end{equation}
    76	\end{thm}
    77	
    78	In particular the bound on second moments in~\cite[Section~9]{cor} extends to all moments. We will also obtain uniform bounds on the location of the first hit of an intermediate column by a minimizing path in~\eqref{F}, including when~$N$ is much longer than the distance to the column.
    79	
    80	\subsection{The profile test}
    81	
    82	Use the deterministic scales of~\cite{int}
    83	\begin{equation}\label{scale}
    84	 d_t(u)=\tfrac12(g(t+u)+g(t-u))-g(t),\qquad
    85	 s d_t(R(s,t)^2/s)=R(s,t)>0,\quad s\ge1 .
    86	\end{equation}
    87	Fix~$|t|\le1$, $p=g'(t)$ and a large integer~$n$. Set
    88	\[
    89	 Q=R(n,t),\qquad W=Q^2,\qquad p_x=p+x/Q\quad(|x|\le1).
    90	\]
    91	Sample~$N$ uniformly from the integers~$n^4,\ldots,2n^4-1$, independently of the weights. This averaging avoids the need to take an infinite-strip limit. Consider, for each~$x$, the continuous process
    92	\begin{equation}\label{profile}
    93	 B_{n,t,x}(Y)=Q^{-1}\big(F_{N,p_x}(WY)-F_{N,p_x}(0)\big)
    94	      \qquad(Y\in\R).
    95	\end{equation}
    96	We use upper-case~$Y$ for a spatial coordinate here. The parameter~$x$ changes the tilt. All these tilts are in the range of Theorem~\ref{root} for large~$n$ by the continuity of the inverse of~$g'$.
    97	
    98	Let~$\Bw$ be standard two-sided Brownian motion starting at zero, with independent halves. For continuous processes define
    99	\[
   100	 \DW_L(A,B)=
   10
… [20369 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:03:15</summary>

````text
<current_time_reminder>It is 2026-12-13 09:03:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:03:21*

````text
exec
await eval(load("b"))("cat src/orient.tex; nl -ba ../../ties.tex | sed -n '119,201p'; rg 'omega|v\\^\\{' ../../layers.tex | head -27",5179)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 5927)
Total output lines: 212

\section{The direction of a path at a contact}\label{s:orient}

We now turn the comparison of Section~\ref{contacts} around. There we moved two starts closer together and paid for the edges that were lost. Now we will move them apart and look for a strict saving on the edges that become available. Two facts are needed. First, a loss in this outward movement requires that a route double back near a contact. Second, near the place where a route changes type we can find a region in which all the translated edges are fresh. We deal with the first fact here and the second in Section~\ref{s:separate}.

At this stage a supporting line may touch a whole segment of the limit shape. What can be compared along a path is the supporting vector. Two displacements with almost the same supporting vector can still point in different directions, but they point into a common half-plane with a uniform angular margin.

\subsection{Comparison of supporting vectors}

For unit vectors~$e,e'$,
\begin{equation}\label{s:dual}
 |\zeta(e)-\zeta(e')|
 \le C\big(\mu(e)-\zeta(e')\cdot e\big)^{1/5}\,.
\end{equation}
Indeed put~$d_0=\mu(e)-\zeta(e')\cdot e$. The nonnegative function~$\mu-\zeta(e')\cdot(\,\cdot\,)$ is~$C^{1,1/4}$ on the annulus~$1/2\le |x|\le2$ by Theorem~\ref{u:regshape}. Test at~$e$ moved a distance~$s\le1/2$ in the direction opposite to its gradient. This gives a gradient bound~$d_0/s+C s^{1/4}$. Optimize or use boundedness for large~$d_0$.

Fix~$\kappa>0$ small. If~$|p|\le\mv-\kappa$, there is~$t$ with~$g'(t)=p$, since~$g'$ tends to~$\pm\mv$ at the two ends of the line by convexity and~$g(s)/|s|\to\mv$. All such~$t$ are in a fixed bounded interval. There exists~$\beta>0$ such that
\begin{equation}\label{s:forward}
 |e|=1\,,\quad |\zeta(e)-\zeta(1,t)|\le \beta\,,\quad |g'(t)|\le\mv-\kappa
 \quad\Longrightarrow\quad e_1\ge\beta\,.
\end{equation}
It suffices by compactness to check positivity when the supporting vectors coincide. The first entry of~$\zeta(1,t)$ is positive since~$g(t)\ge\mv |t|$ and~$|g'(t)|<\mv$. A negative~$e_1$ is impossible by reflection and~$e_1=0$ would require~$|p|=\mv$.

Here is how we apply~\eqref{s:dual}. Take a walk each of whose subwalks is within~$3$ of the distance of its endpoints, and a vertex~$x$ on it. Orient all displacements in the order of the walk. Consider two displacements of lengths between~$r$ and~$3r$, from~$x$ to later vertices or from earlier vertices to~$x$. Suppose distance estimates with errors~$C\delta r$ hold for the relevant pairs, with~$\delta r\ge1$. On the same side of~$x$ one subwalk is contained in the other, say that of~$v_1$ in that of~$v_2$. Then
\begin{equation}\label{s:angle}
 \mu(v_1)+\mu(v_2-v_1)-\mu(v_2)\le C\delta r+3\,.
\end{equation}
Subtract the support at~$v_2$. By~\eqref{s:dual} the supporting vectors of the two displacements differ by at most~$C\delta^{1/5}$. On oppo
… [17866 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:03:22</summary>

````text
<current_time_reminder>It is 2026-12-13 09:03:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:03:28*

````text
exec
await eval(load("b"))("nl -ba ../../layers.tex | sed -n '55,286p'",5954)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

    55	The thresholds are for ordinary and oriented bond percolation. Write~$\mu$ for the time constant, set~$g(t)=\mu(1,t)$, fix~$|t|\le1$, and use
    56	\[
    57	 p=g'(t),\quad P(v)=v_2-tv_1,\quad \ell(v)=g(t)v_1+p P(v),\quad
    58	 e(v)=g(t+v)-g(t)-pv .
    59	\]
    60	Thus a displacement with time component~$s>0$ and transverse component~$y$ has norm minus support
    61	\[
    62	 K(s,y)=s e(y/s).
    63	\]
    64	Here time means the first coordinate. Use the scales
    65	\begin{equation}\label{scales}
    66	 d_t(u)=\tfrac12(g(t+u)+g(t-u))-g(t),\qquad
    67	 s d_t(Q_s^2/s)=Q_s>0,\qquad W_s=Q_s^2,\quad u_s=W_s/s .
    68	\end{equation}
    69	These conventions, including the use of strict convexity and differentiability from~\cite{use}, agree with~\cite{ties,portal}.
    70	
    71	\paragraph{Layers.}
    72	For a large integer~$k$ take
    73	\[
    74	 n=k^{20},\qquad L=k^{19},\qquad N_*=4 n^{1.01}.
    75	\]
    76	Divide the lattice into vertical strips of length~$L$ called layers. Omit vertical edges on their faces. Use separate copies of the layers, and zero-cost directed transitions at every joining column from the exit sites of a layer to the corresponding entrance sites of the next. Walks cross the layers in order with arbitrary motion inside each one. The ordinary edges can be traversed in either direction. A cut is at a joining column. Cutting a walk there means cutting at its transition. A walk between cuts uses the intervening layers only. In notation for sites at cuts we suppress the distinction between the copies, using the entrance site to go forward and the exit site to come from the past. For a walk~$\pi$ between vertices~$a,b$ put
    77	\[
    78	 A(\pi)=\sum_{e\in\pi}\tau_e-\ell(b-a),
    79	\]
    80	using physical displacements and counting multiplicities. Write~$S(a,b)$ for the minimum of~$A$ from~$a$ to~$b$ between cuts at distinct times in forward order. It is finite and attained almost surely by the usual bound on lengths of cheap simple paths, applied on the countable set of endpoint pairs. For pinned endpoints, slack is the excess of the reduced cost above~$S$.
    81	
    82	\paragraph{Notation for constants.}
    83	All bounds are uniform on the slope chart, with constants allowed to depend on~$\nu$. A polynomial in a specified variable will always have fixed finite degree. By a polylogarithmic bound we mean a bound of the form~$C(\log n)^C$. Overwhelming probability means a probability at least~$1-C_D n^{-D}$ for every fixed~$D>0$, with the bound in the event independent of~$D$. Rounding of sites is to nearest integers.
    84	
    85	\subsection{Results}
    86	
    87	Here are consequences of the more precise estimates below. For a cut site~$o$ put~$P_o(v)=P(v-o)$. Use the coordinates
    88	\[
    89	 \left(\frac{v_1-o_1}{r},\frac{P_o(v)}{W_r}\right)
    90	\]
    91	at length~$r$, and divide reduced costs by~$Q_r$. Call these the coordinates and costs a
… [17967 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:03:28</summary>

````text
<current_time_reminder>It is 2026-12-13 09:03:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 09:03:45</summary>

**Strengthening uniform strip test**

</details>

*Tool call — 2026-12-13 09:03:46*

````text
exec
await eval(load("b"))("cat ../review/brownian.md",2400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 08:07. New section after curvature; actually obtain the Brownian approximation as a theorem from Propositions 4.2 + Lemma 3.1 Response at ordinary horizon S=mL with m∈[M,2M). Normalize n=k^20,Q=Q_n,W=Q²~n^2/3 after curvature, p=g'(t). 
1. Variance parameter. Let κ=κ_{n,t} after (R), bounded between c,C by pressure at 0. For every m, q on inward side or equal p, use Gaussian replacement for two prices u=0,v=0 at - or +[W] and 0, plus ordinary profile approximation (join). For centered diff, E|F_{S,q}(w)-F_{S,q}(0)|=2 sqrt(κ w/π)+O(n^-β Q) at that and all w~W. Coupling horizons for nearby n=k^20 windows: S divisible by two L impossible! Use ordinary profiles at different horizons via tilt sandwich at common earlier r using monge, below. Thus compare κ_{n,t} also with limit D(t) using same underlying sequence of tilt p. Uniform dyadic ratios give convergence at rate. Lipschitz comparison in p at same horizon: for q≥p, G_{N,q}(j)-G_{N,q}(i) ≤ G_{N,p}(j)-G_{N,p}(i), i<j, G_{N,p}=F_{N,p}−p·. By Monge optimal terminal q(i) high relative p(j) gives interchange; otherwise directly compare own endpoints to optimize with other's slope to bound G_q(j)-G_p(j)≤−(q−p)y_{p,j}≤−(q−p)y_{q,i}≤G_q(i)-G_p(i). E gap exact (q-p)(j-i) via stationarity. Hence |E|F_{S,p}(w)-F_{S,p}(0)|−E|F_{S,q}(w)-F_{S,q}(0)||≤2|q-p|w. Choose n depending |p−q| balancing n^−β and √W |p−q| giving Hölder continuous variance parameter D(t)=2 lim κ_{n,t}. 
2. Coupled horizon comparison. Fix S large, |t|≤1, w≤c S^{2/3}. Compare G^±=G_{S,p±δ}, δ=S^-1/3 log^D S, bracketing G_N at larger horizon N≥2S or pinned strip point to (N,y), |y−Nt|≤D1 N^2/3. Use common field for both strips. First hits of N paths at S satisfy rootloc lemma for tilted. Same proof holds for fixed endpoint (at final known, any central slope shift absorbed into A) via comparing minimizing prefixes to strip distances. Thus uniformly for |i|≤w every long first hit lies between both deterministic outer lines tS±cδ S with prob ≥1−C_A S^−A for D large enough. Same for short hits of p±δ tilted on other side. Uniform curvature gives |t_{p±δ}−t|≥cδ on larger chart |t|≤5/4. Use this simultaneously for all |i|≤w by union, or use order in each. For i<j in this interval, first-hit crossings in [0,S] give by swapping prefixes including at common site 
 G^+(j)−G^+(i) ≤ G_N(j)−G_N(i) ≤ G^−(j)−G^−(i).
Planarity forces since start i < j and short terminal high vs long lower; slopes of endpoint data irrelevant. Prefix up to first visit valid within shorter strip with omitted boundary, no restriction on later continuation. G_{S,p} obeys same sandwich by monotonicity in p. Therefore expected maximum absolute difference in increments across these windows (for same p adjustment) ≤ 4 δ w + negligible by taking gap of two extremes and using E gap stationarity. Exceptional events absorbed by detour moments O(w+log S) depending only on starting region, both extremes and all pairs. Coupled S,S' 
… [5814 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:03:46</summary>

````text
<current_time_reminder>It is 2026-12-13 09:03:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:03:54*

````text
exec
await eval(load("b"))("head -26 src/upper.tex; rg 'overwhelming|stretched' src/basic.tex; cat ../crowding-check.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\section{How a second difference sets a scale}\label{u:scales}

Consider a chord of displacement~$(s,st)$. Moving its far end up and down by~$w$ changes the average of the two shape costs by
\begin{equation}\label{u:dd}
 s\dd_t(w/s)\,,\qquad
 \dd_t(u)=\frac{g(t+u)+g(t-u)}{2}-g(t)\,.
\end{equation}
This expression makes sense even when a tangent at~$t$ has yet to be found. The comparison of Section~\ref{contacts} singles out~$\sqrt w$ as a scale for the random change of the cost. Equating the two gives a candidate~$R$ for the fluctuations and~$R^2$ for the transverse distance.

For real~$s\ge1$ define~$R(s,t)>0$ and, for fixed~$0<\rho<1/2$, its increasing majorant~$B(s,t)$ by
\begin{equation}\label{u:R}
 s\dd_t\left(\frac{R(s,t)^2}{s}\right)=R(s,t)\,,\qquad
 B(s,t)=\sup_{1\le m\le s}(s/m)^\rho R(m,t)\,.
\end{equation}
We use the majorant to ensure a decrease at smaller lengths. Later we will show that one may dispense with it. Write~$T_{n,t}=T(0,(n,[nt]))$.

\begin{theorem}\label{u:upper}
Under~\eqref{U}, uniformly on every bounded interval of slopes, for integer~$n\ge1$ and~$x\ge1$,
\begin{equation}\label{u:tail}
 \PP\big(|T_{n,t}-n g(t)|> C x^2 B(n,t)\big)\le e^{-x}\,.
\end{equation}
The constant can depend on the interval and~$\rho$.
\end{theorem}

For example, if~$\dd_t(u)$ is comparable to~$u^2$ at small~$u$ then~$R(s,t)\asymp s^{1/3}$, and the same holds for~$B(s,t)$ if~$\rho\le1/3$. For the corresponding upper bound on the fluctuations we only need the lower bound on~$\dd_t$.

We use~$c,C$ for positive constants which can change from line to line. Where~$c$ denotes a time lag we use~$c_1,c_2,\ldots$ for small constants. Bounds are uniform in translations and in the indicated ranges of the directions. We say an event has overwhelming probability at length~$n$ if its complement has probability~$O_D(n^{-D})$ for each~$D>0$.
The distinction between~$T$ and~$T^+$ permits a useful extension. Suppose~$x,y$ are a distance of order~$r$ apart and a path joining them has cost at most~$\mu(y-x)+o(r)$. A lower bound~$T^+(x,y)\ge\mu^+(y-x)-o(r)$ alone guarantees order~$r$ heavy edges on the path. By~\eqref{b:tail} this lower bound, even with error~$r^{3/4}$, holds simultaneously for polynomially many prescribed pairs with overwhelming probability.
05:07 initial review and 05:01 build of crowding v1. U uses regularity, intrinsic, profiles estimates, no Brownian hypothesis. Issues examined:
* δ cell positive free tilted minimum uses regularity 4.2 soft-start with both endpoints free, compares to strip by simultaneous d−T o(Q) over compact and tilted line lower coercivity even in free plane with arbitrary backtracking. The exponential transform with η|P|/W perturbation uses negative exponential moment and second positive. Smaller δ improves; comparison of lengths l,l+1 with common units repeats estimate with bounded changes.
* Ordered array cut heights: simple vertex-disjoint crossing prefixes from initial fac
… [2356 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:03:54</summary>

````text
<current_time_reminder>It is 2026-12-13 09:03:54 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:04:00 UTC

I’ve combined two path estimates into one bound for walks with arbitrary endpoints, including walks that backtrack. This also addresses the earlier span correction. The proof first controls endpoint displacement, then cuts a walk at its two transverse extremes to control its entire range.

*Tool call — 2026-12-13 09:04:47*

````text
exec
await eval(load("tx"))("profiles",String.raw`\section{Costs and paths near one end of a long crossing}\label{g:profiles}

Fix a bounded slope interval. At length~$s$ use~$s,W_s,Q_s$ as the time, transverse and cost units. We will see that even for a path going much farther, these are the right units for the first~$s$ columns. A consequence is a bound of order~$\sqrt w$ for the effect of moving its initial point by~$w$ sites, in every moment.

\subsection{Uniform comparison with the norm}

Set
\begin{equation}\label{g:shape}
 K(l,y)=l e_t(y/l)\,,\qquad E_s(B)=s\dd_t(Bu_s)\qquad(l>0,\ B\ge1)\,.
\end{equation}
Thus~$K$ is the reduced norm when time increases by~$l$ and the transverse coordinate changes by~$y$. We record three deterministic consequences of Corollary~\ref{d:scale}.

First, there exists~$\rho_1<1$ such that
\begin{equation}\label{g:shrink}
 u_{s'}/u_s\le\rho_1\quad (s'\ge2s)
\end{equation}
for large~$s$. Indeed~$u_{s'}\le u_s$ and~$\dd_t(u_{s'})/\dd_t(u_s)\le1/\sqrt2$ by~\eqref{w:growth}. The derivative of~$\dd_t$ on~$[0,u_s]$ is bounded by~$\dd_t(2u_s)/u_s\le C\dd_t(u_s)/u_s$, proving the claim.

Second,
\begin{align}
 c B^{p_0}Q_s\le E_s(B)&\le C B^{p_1}Q_s\qquad(Bu_s\le u_0)\,,\label{g:power}\\
 0\le K(s,y)&\le C(1+|y|/W_s)^{p_1}Q_s\qquad(y\in\R)\,.\label{g:upper}
\end{align}
For~$|y|/s>u_0$ use~$K(s,y)\le C|y|$ and~$Q_s\le C u_s^{1-p_1}$, the latter by~\eqref{d:power} at~$u_s,u_0$ since~$\dd_t(u_s)=u_s/Q_s$. Bounded lengths are included by increasing the constant. Third, let~$s/2\le l\le5s$, $|y|\le C_0 B W_s$ and take~$Bu_s$ sufficiently small depending on~$C_0$. Then a change in~$l$ by at most~$a s$ and in~$y$ by at most~$a B W_s$, $0<a<1/10$, changes~$K(l,y)$ by at most
\begin{equation}\label{g:lip}
 C_{C_0}a E_s(B)\,.
\end{equation}
Indeed on the enlarged slope interval~$|e_t'|$ is bounded by~$C_{C_0}\dd_t(B u_s)/(B u_s)$, by the secant estimate just used and~\eqref{d:both}--\eqref{d:power}.

We say that a nonnegative variable~$Z$ has a uniform stretched exponential tail if
\begin{equation*}
 \PP(Z>v)\le C\exp(-c v^\omega)\qquad(v\ge1)
\end{equation*}
for fixed~$C,c,\omega>0$. We may decrease~$\omega$ at different uses. For vertices~$a,b$ with~$l=b_1-a_1\ge2$ write~$D(a,b)$ for the cost in the strip with faces through~$a,b$. We first sharpen Lemma~\ref{s:strip}.

\begin{lemma}\label{g:strip}
Uniformly over pairs with bounded physical slope, the difference~$D(a,b)-T(a,b)$ has a uniform stretched exponential tail.
\end{lemma}

\begin{proof}
For large~$v$ and~$l\ge C_1 v$ repeat the proof of Lemma~\ref{s:strip} starting at radius~$v$ at both ends. Use~\eqref{s:fail} with~$\delta=r^{-1/10}$ in the plane and sum over dyadic~$r\ge c v$. On the length event with bound~$C_2 l$ and these tests, the free path lies strictly between the faces outside the two endpoint balls. The last exit and first entrance are in the required order, since returning across distance~$l-2v$ would contradict a cost bound~$O(v)$ between visits to the same ball when~$C_1$ is large. The prescribed end connections cost at most~$C v$ by~\eqref{b:pres} and a union bound over the~$O(v^2)$ possible vertices, with an exponentially small exception. If~$l<C_1 v$, use a prescribed path for the entire strip.
\end{proof}

Fix a reference line of slope~$t$ and denote by~$Y(x)$ the vertical offset of a site~$x$ from the line. In particular~$Y(y)-Y(x)=P(y-x)$. For~$s\ge2$ set
\begin{equation}\label{g:H}
 H_s(x,y)=2+(|Y(x)|+|Y(y)|)/W_s\,.
\end{equation}

\begin{lemma}\label{g:cost}
Fix~$\epsilon>0$ and a time interval of length~$8s$. There is~$Z\ge1$ with a uniform stretched exponential tail such that for every pair~$x,y$ there with~$s\le l=y_1-x_1\le4s$, $w=P(y-x)$, one has
\begin{align}
 T(x,y)-\ell_t(y-x)&\ge(1-\epsilon)K(l,w)-E\,,\label{g:below}\\
 D(x,y)-\ell_t(y-x)&\le(1+\epsilon)K(l,w)+E\quad (|w|\le u_* l)\,,\label{g:above}\\
 E&=C_\epsilon\big(Z+\log H_s(x,y)\big)^{C_\epsilon}Q_s\,.\nonumber
\end{align}
Here~$u_*>0$ is fixed and sufficiently small. The upper bound holds also for free costs.
\end{lemma}

\begin{proof}
First suppose~$|w|\le u_* l$ and~$s$ large. Group pairs by the unit index~$i=\lfloor Y(x)/W_s\rfloor$ and the least dyadic~$B\ge1$ with~$|w|\le B W_s$. Then~$Bu_s\le8u_*+u_s$. For~$B>1$,
\begin{equation*}
 K(l,w)\ge c E_s(B)
\end{equation*}
by~\eqref{d:both}--\eqref{d:power}. We first compare the free costs to~$K(l,w)$ after reduction.

Use time and transverse units~$s,W_s$. Cover the endpoint regions by squares of side~$\theta a$, with~$a$ a small constant to be fixed. There are~$O_a((1+B)^2)$ pairs of squares. For each square of initial points use two anchors, one at time~$a$ after its center and the other at time~$a$ before it, at the same transverse coordinate, rounded to the lattice. Do the same at the terminal square. Lemma~\ref{w:caps}, with the change to tangent subtraction by~\eqref{w:bounds}, gives all the connections between anchors and their squares with reduced costs at most~$C_a v^2 Q_s$, except with probability~$C_a e^{-v}$ per square. One can use~$\lceil s\rceil$ in that lemma with a slightly smaller~$\theta$. Apply~\eqref{w:pair} at the two chords between the inside and the outside anchors, respectively. Their errors from the norm are at most~$C v^2\sqrt B\,Q_s$ with the same exception. For the upper estimate connect through the inner anchors. For the lower estimate extend every walk to the outer anchors. By~\eqref{g:lip} the resulting error in either estimate is bounded by
\begin{equation*}
 C a E_s(B)+C_a v^2\sqrt B\,Q_s\,.
\end{equation*}
Take~$a$ sufficiently small depending on~$\epsilon$, and~$s$ sufficiently large. For~$B>1$ absorb the first term and part of the second into~$\epsilon K(l,w)$ by~\eqref{g:power}. The remainder is at most~$C_\epsilon v^{C_\epsilon} Q_s$ since~$p_0>1$. For~$B=1$ the full error has this bound. Take~$v=z+C_1\log(2+|i|+B)$ with~$C_1$ large and sum over~$i,B$ and the squares, using~$2+|i|+B\le C H_s(x,y)$.

For the strip upper bound apply Lemma
… [992 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:04:47</summary>

````text
<current_time_reminder>It is 2026-12-13 09:04:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:04:55*

````text
exec
await eval(load("b"))("wc -l src/*.tex; cat notes/{movement,contact}.md | head -15")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

    93 src/00.tex
   268 src/balance.tex
   127 src/basic.tex
    41 src/bibliography.tex
   169 src/change.tex
   220 src/contact.tex
   209 src/doubling.tex
    76 src/firstsmooth.tex
   188 src/flatness.tex
     7 src/front.tex
   110 src/intro.tex
   109 src/natural.tex
   128 src/negative.tex
   124 src/orient.tex
   137 src/pin.tex
    75 src/profiles.tex
   167 src/rate.tex
   153 src/separate.tex
   113 src/trials.tex
   172 src/upper.tex
   105 src/windows.tex
    98 src/zero.tex
  2889 total
08:40 UTC. Orient, separate, pin, flatness from power §§3-7, Intrinsic §4, Outward §§3-7 and appendix localG. Crucial new: see ../review/facet.md. Replace strictness or inverse gradient by positive first component β for all unit e with ζ(e) close to ζ(1,t), |g'|≤μ_v−κ. Take common event G_n both types incl all near walks within Cn (all starts |i|≤C_0 n; terminal f=−p y+ε_n(y) with Lip o(1)), local tests all scales ≥r0. Charge exceptional via erasure using strip-only local tests and polynomial via G_n complement. m=ceil(log n/(loglog n)^4) first vs large constant second. Statements transfer lag c and L_m(c) integrated uniform; switch at last strict B before A passage; P A winner from optimal prefix to z', suffix common; assume physical starting separation ≥m log? use ≥m log n -> distance first face >D S for fixed scaled window; for soft checked. Prove geometry via compactness contrary sequence in S→∞, n≫m≫S, no G_n exception. Q incoming, A incoming at AS, all q cones; strip touches terminal use q global. v minimizing η on q·v=μ(v)=1. ε shift left of incoming supports, x-depth; signed intersection; exclude outside portion from A S ball; all δ S width strict B. translated below m by orientation both labels A. Low fresh on tube chord, connectors on old plus δ per edge. Uniform strict saving. Thin local W via G directions in appendix implies same geometry assuming q=t0 all local incoming and out, common diff, m|v|<1. 
λ=(log n)^−3 for clipped pin ensures common endpoint uniformly near <log^−50 slope discrepancy, loss o(1) even m_n first. Include Φ_H expectation as stronger alternative. No need L1 sup tree for terminal change but include. H→∞,o(w), physical n^-δ slope pin W+G later. V_q contraction for derivative sublevel width e^−l, log n∼l etc as previous, fix ε uniformly, choose M(l)=l/(log l)^4, L=10 log l, gives at least exp(−c(log l)^3) from one half iteration sufficient. Then R_K all K via improved thin cover.
08:47 new simplification after clipping. No need for sup H_0 over all pins, so no tree nor angular lower bound beyond w/3. For each fixed (i,a), |i|,|a−nt|≤w/8, y=a is displacement at fraction θ∈[1/4,3/4] of [t−,t+], two macroscopic chords suffice, R+ interpolation shift, d-T, upper positive part expectation H0. Lower negative part via E X≥0 immediate. Lemma p:same confines optimizers to L=(log n)^16 uniformly per pair, cost X(a)+O(log^16 n) with high prob from prescribed connection. Pin H→∞ eno
… [996 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:04:55</summary>

````text
<current_time_reminder>It is 2026-12-13 09:04:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:04:58*

````text
exec
store("b6",load("b5")+" doubling profiles")
await eval(load("build"))(load("b6"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.8 seconds
Output:

test words 32700 lines 2904 labels 323
unused 95 b:D, b:heavysec, basics, c:J, c:contact, c:integration, c:move, c:regular, c:top, d:all, d:fast, d:flat, d:gain, d:mean, d:positive, d:price, d:red, d:region, d:sec, d:span, d:tangent, f:extremes, f:firstwidth, f:flat, f:rate, f:select, f:widths, g:H, g:above, g:below, g:cost, g:profiles, g:shape, g:shrink, g:upper, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, n:projection, n:scale, n:soft, n:support, p:concl, p:mean, p:pinchange, q:natural, q:steps, q:test, r:finite, r:one, r:rate, s:band, s:cone, s:loss, s:lossdef, s:orient, s:pin, s:switch, s:tests, th:bm, th:coll, th:main, th:tails, th:wander, u:Z, u:adapt, u:avg, u:bal, u:cell, u:central, u:comp, u:cov, u:dd, u:gradmu, u:grow, u:large, u:pen, u:record, u:scales, u:shift, u:short, u:sy
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
Output written on test.pdf (74 pages, 749425 bytes).
Pages:           74
File size:       749425 bytes

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:05:02</summary>

````text
<current_time_reminder>It is 2026-12-13 09:05:02 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:05:07 UTC

The draft now proves a positive mean excess even when the path can choose its endpoint on the far face. The argument compares independent greedy crossings with the best crossing of their union. It also settles the mean estimate in the main theorem for short lattice vectors by subadditivity.

*Tool call — 2026-12-13 09:06:00*

````text
exec
await eval(load("tx"))("profiles",String.raw`
Here are two convenient conventions for using this lemma. First, the estimates hold with changed constants for any fixed positive range of~$l/s$, by taking a finite sequence of comparable base lengths. Second, on compact windows the comparison has a simpler form. For every fixed~$B$ and integral~$s\ge2$,
\begin{equation}\label{g:compact}
 \sup_{\substack{|Y(x)|,|Y(y)|\le B W_s\\ x_1=0,\ y_1=s}}
 \frac{|D(x,y)-\ell_t(y-x)|+|T(x,y)-\ell_t(y-x)|}{Q_s}
\end{equation}
has a uniform stretched exponential tail. Indeed apply~\eqref{g:upper} and Lemma~\ref{g:cost} for large~$s$, using~$u_s\to0$, then prescribed paths for bounded~$s$. Moreover between rounded sites on the reference line, for all sufficiently large~$s$,
\begin{equation}\label{g:trial}
 \PP\big(D(x,y)-\ell_t(y-x)<-c Q_s\big)\ge c
\end{equation}
by~\eqref{w:neg} and Lemma~\ref{g:strip}. A bounded change in rounding costs a bounded amount in probability for the free metrics by~\eqref{b:pres}.

\subsection{Uniformity in the remaining length}

For~$|p|<\mv$ write
\begin{equation}\label{g:dual}
 h(p)=\min_{t\in\R}(g(t)-pt)\,,\qquad g'(t_p)=p\,,\qquad h'(p)=-t_p\,.
\end{equation}
Strict convexity and differentiability of~$g$ give a continuous inverse~$p\mapsto t_p$ and the derivative formula by testing the minimum at the two neighboring minimizers. As before~$t=t_p$. We consider a minimizing path from zero for~$F_{N,p}(0)$ in the strip, or a geodesic from zero to~$(N,[Nt])$ in the strip or in the full plane. In the fixed endpoint strip problem take~$N\ge2$. The slope interval is fixed and bounded.

\begin{proposition}\label{g:root}
Uniformly in~$N$ and~$1\le s\le N$, for~$B\ge1$,
\begin{equation}\label{g:hits}
 \PP\left(
 \begin{array}{c}
 \text{some such path visits a site }z\text{ with}\\
 s\le z_1\le\min(2s,N)\,,\quad |P(z)|>B W_s
 \end{array}\right)\le C e^{-c B^\omega}\,.
\end{equation}
All visits are included. Also
\begin{equation}\label{g:flat}
 \PP\big(|F_{N,p}(0)-Nh(p)|>B Q_N\big)\le C e^{-c B^\omega}\,.
\end{equation}
\end{proposition}

\begin{proof}
The reduced cost to the free endpoint is~$X_N$. For~$N\ge2$ its upper tail follows by using the rounded central endpoint in~\eqref{g:compact}, and the lower tail follows from Corollary~\ref{d:many}. This proves~\eqref{g:flat}. At~$N=1$ the tilted cost is the single horizontal weight.

\step{Fixed angular tolerance}
For any~$\delta>0$ the probability of a visit with~$|z|\ge r$ and angle to~$(1,t)$ greater than~$\delta$ is at most~$C_\delta e^{-c_\delta r^\omega}$. Indeed the paths have length at most~$C_0 N+v$ except with probability~$C e^{-c(N+v)}$, $v\ge0$. Use a prescribed competitor and~\eqref{b:length}. For the tilted paths, first bound the probability of terminal height above~$C_1 N+c_1 v$ in absolute value by the same form of estimate, using the margin~$\mv-|p|$ as in Lemma~\ref{d:nonnegative}, taking~$C_1$ large and~$c_1$ small. The bound on height bounds the raw cost by the comparator plus~$C_2N+C c_1v$, as needed in~\eqref{b:length}.

For~$r>2 C_0 N$ this length estimate suffices. Otherwise impose the tests of Section~\ref{s:tests} at zero with tolerance~$l^{-1/10}$ for dyadic radii~$l$ from~$c_2 r$ to~$C_3 N$, including a radius containing the paths. The width requirement in the strip holds for large~$N$ and the exceptions sum to the required bound. The terminal displacement of a tilted path has norm minus support at most~$C N^{9/10}$ by comparison with the rounded central chord. Thus the terminal direction approaches~$(1,t)/|(1,t)|$ uniformly by strict convexity. In the fixed endpoint problems this is immediate. Starting at any visit of distance at least~$r$, compare to the whole chord by successively doubled radii as in Lemma~\ref{s:strip}. The errors of the supporting vectors sum to~$O(r^{-1/50})$. The support map on the unit circle is now one-to-one, with uniformly continuous inverse. This proves the angular assertion, adjusting constants for bounded~$r$.

\step{A large displacement forces a change of slope}
We show the pointwise-in-time argument simultaneously for the range of columns in~\eqref{g:hits}. Start at a visit in that range and take that column~$l_0$ and subsequent columns along the path with
\begin{equation*}
 l_0<l_1<\cdots<l_k=N\,,\qquad 2\le l_{j+1}/l_j\le4\,,
\end{equation*}
whenever~$l_0\le N/2$. Double until the last step and use first visits after the previous point, except that we always use the true endpoint at~$N$. In particular the order is defined even for walks going back and forth. Write~$y_j$ for the physical heights at these sites.

We first dispense with visits in~$[N/2,N]$. At length~$N$, for any~$b\ge1$ use Proposition~\ref{d:allwalk} at the initial point and for the remaining walk started in each cell of transverse index~$i$ and of time range~$[0,N]$. Use parameters~$b$ and~$b+C_4\log(2+|i|)$, respectively. All estimates hold except with probability~$C e^{-c b}$. For a visit~$z$ in this time range, drop the displacement term after that visit and absorb the logarithm in half the displacement term up to the visit. The total reduced cost is at least~$c|P(z)|/Q_N-C b Q_N$. By~\eqref{g:compact} the cost of the rounded central competitor exceeds~$b Q_N$ with probability at most~$C e^{-c b^\omega}$. Hence all visits with~$0\le z_1\le N$ have~$|P(z)|\le C b W_N$ with this exception. This proves~\eqref{g:hits} for~$s\ge N/4$ by~\eqref{w:growth}, and bounds the terminal error at length~$N$.

Suppose now that~$s<N/4$. Choose~$\lambda>1$ with~$\lambda\rho_1<1$ in~\eqref{g:shrink}. For any violation of~\eqref{g:hits}, let~$j$ be the last index with
\begin{equation*}
 |y_j-t l_j|>\tfrac12 B\lambda^j W_{l_j}\,.
\end{equation*}
Such an index exists by~\eqref{w:growth}. The case~$j=k$ is covered by the terminal estimate just proved at parameter~$cB$. Otherwise put~$l=l_j$, $l'=l_{j+1}$, and choose~$b=2^i B\lambda^j/2$, $i\ge0$, such that
\begin{equation*}
 b W_l<|y_j-tl|\le2b W_l\,.
\end{equation*}
We ca
… [1962 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:06:00</summary>

````text
<current_time_reminder>It is 2026-12-13 09:06:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:06:06*

````text
exec
await eval(load("b"))("rg 'c:L2|c:stat|F_' src/contact.tex -B4 -A2 | head -39; head -49 ../../crowding.tex; nl -ba ../../crowding.tex | sed -n '55,258p'",4248)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 5988)
Total output lines: 292

\section{Two competing families of paths}\label{contacts}

Choose a real number~$q$ with~$|q|\le\mv-\kappa$, where~$\kappa>0$ is fixed. Give a path from~$s_i$ to~$z_j$ a credit of~$q(j-i)$ for its vertical displacement. The minimum cost after this credit is
\begin{equation}\label{c:flat}
 F_{N,q}(i)=\min_{j\in\Z}\{D_N(i,j)-q(j-i)\}\,.
\end{equation}
We call this the flat cost at tilt~$q$. As a function of~$i$ it is stationary. We will prove the following bound, valid in both choices of coordinates in Section~\ref{b:strips}.

\begin{theorem}\label{c:stat}
Under~\eqref{U}, uniformly in~$N\ge2$ and~$|q|\le\mv-\kappa$,
\begin{equation}\label{c:L2}
 \E\big(F_{N,q}(i)-F_{N,q}(j)\big)^2\le C_\kappa |i-j|\,.
\end{equation}
\end{theorem}

A path moving from one start to the next gives a bound of order~$|i-j|^2$. To gain a power, we compare the costs of two starts by letting them compete for the same destination set. The competition changes as one start is delayed. Integrating the winning cost over the delay gives precisely the square of the difference needed in~\eqref{c:L2}.

\subsection{Integration over the starting time}\label{c:integration}
--
 \int_{-M}^M\min(f,g+c)\,\diff c
 =M(f+g)-\frac{M^2}2-\frac{(f-g)^2}2
   +\frac{\big(|f-g|-M\big)_+^2}2\,.
\end{equation}
Indeed, the two affine costs cross at~$c=f-g$. The last term accounts for a crossing outside the interval. Take~$f=F_{N,q}(i)$ and~$g=F_{N,q}(j)$, for~$i<j$. If we raise the lower start by one and write~$f'=F_{N,q}(i+1)$, stationarity cancels the term linear in~$M$. Thus
\begin{multline}\label{c:onediff}
 \lim_{M\to\infty}\int_{-M}^M
--
\end{equation}
The constants are uniform in the two strip conventions, the lengths and the offers above. They can depend on~$\kappa$ and the law.
\end{theorem}

Sections~\ref{rates} and~\ref{redraw} will prove this theorem. The fact that~$\log J(h)=o(h)$ as an upper bound will suffice for Theorem~\ref{c:stat}. We retain the logarithmic factor because later we must move starts by a distance which grows with the length of the strip.

\paragraph{Finiteness.}
--
\end{proof}

\subsection{Moving the starting points}\label{c:move}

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
\newcommand{\Z}{\m
… [14143 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:06:06</summary>

````text
<current_time_reminder>It is 2026-12-13 09:06:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:06:30*

````text
exec
await eval(load("tx"))("profiles",String.raw`
\subsection{The profile as the start varies}

Extend~$F_{N,p}$ by linear interpolation. The next bound improves~\eqref{c:L2} in ordinary strips. Its uniformity in~$N$ will allow us to compare fluctuations at widely separated lengths.

\begin{theorem}\label{g:rough}
Uniformly for~$N\ge1$, for all~$x\ne y$ and~$v\ge1$,
\begin{equation}\label{g:rootinc}
 \PP\big(|F_{N,p}(x)-F_{N,p}(y)|>v\sqrt{|x-y|}\big)
 \le C e^{-c v^\omega}\,.
\end{equation}
For~$0<\alpha<1/2$ and any interval~$I$ of length~$w>0$ the variable
\begin{equation}\label{g:holder}
 w^{\alpha-1/2}\sup_{\substack{x,y\in I\\x\ne y}}
 \frac{|F_{N,p}(x)-F_{N,p}(y)|}{|x-y|^\alpha}
\end{equation}
has a uniform stretched exponential tail.
\end{theorem}

\begin{proof}
Begin with two integer starting sites at heights~$0,w$, $w>0$. If~$w\ge W_N$ use~\eqref{g:flat} twice. There is also a direct comparison. Replace the first edge by an initial edge from the other site and travel vertically in the first interior column. Including the change of~$p w$ in the starting price and comparing in both directions gives
\begin{equation}\label{g:detour}
 \PP\big(|F_{N,p}(w)-F_{N,p}(0)|>C(w+v)\big)\le C e^{-c v}
\end{equation}
by~\eqref{b:pres}. For~$N=1$ the two values are horizontal weights.

If~$w<W_N$ and~$w$ is large, choose an integer~$s\le N$ with~$W_s\asymp w$ by monotonicity and~\eqref{w:growth}. Take~$B=C_0 v$ with~$C_0$ large. Except with probability~$C e^{-c v^\omega}$ the first visits to column~$s$ by both paths are within~$B W_s$ of the line of slope~$t$ from zero by Proposition~\ref{g:root}. From the second start take a strip connection to the hit of the first path, then use its suffix. Compare this with the free lower bound for the old prefix. The linear part cancels exactly, including the tilt correction in~\eqref{c:flat}. Apply the reverse comparison as well. If~$B u_s$ is smaller than a fixed constant, Lemma~\ref{g:cost} and~\eqref{g:upper} give
\begin{equation*}
 |F_{N,p}(w)-F_{N,p}(0)|\le C v^C Q_s\le C' v^C \sqrt w
\end{equation*}
with the same kind of exception. Otherwise~$v\ge c_1 s^{2\xi}$ by~\eqref{f:rough}, so~\eqref{g:detour} gives the claim with a changed power. This last estimate also deals with bounded~$w$. Changing the tail exponent yields~\eqref{g:rootinc}.

Linear interpolation preserves the increment estimate up to constants, since on an interval of length below one lattice mesh the increment is a sum of at most two fractions of unit increments. On the dyadic grid at level~$j$ of~$I$, bound adjacent increments by~$v\sqrt w\,2^{-j\alpha}$. Apply~\eqref{g:rootinc} and sum over~$2^j$ intervals and all~$j\ge0$. Since~$\alpha<1/2$ the exceptions sum to at most~$C_\alpha e^{-c_\alpha v^\omega}$. Decomposing any subinterval into dyadic intervals, at most two of each length, gives~\eqref{g:holder}.
\end{proof}

The proof of~\eqref{g:holder} only needs the increment estimate, and in particular gives the same bound for any fixed bounded multiple of standard Brownian motion. In later sections we use profiles rescaled horizontally by~$w$ and vertically by~$\sqrt w$. The bounds are unchanged by this rescaling.`)
await eval(load("checkbk"))("profiles")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:


shape: 4 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:06:30</summary>

````text
<current_time_reminder>It is 2026-12-13 09:06:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:06:34*

````text
exec
await eval(load("b"))("nl -ba ../../crowding.tex | sed -n '260,363p'; nl -ba ../../ties.tex | sed -n '76,132p;196,447p'",6421)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 10951)
Total output lines: 378

   260	\section{Covering all cheap paths}\label{cover}
   261	
   262	We now pass from a bound on disjoint paths to a bound valid for the whole family of paths under consideration. A vertex cover with fractional weights for a family of simple paths in a finite graph means nonnegative numbers~$a(x)$ at the vertices with
   263	\[
   264	 \sum_{x\in\pi}a(x)\ge1
   265	\]
   266	for every path in the family. Its mass is~$\sum_x a(x)$.
   267	
   268	\begin{lemma}\label{dual}
   269	In any finite subgraph of a strip consider simple crossings from a specified subset of the initial face and with arbitrary terminal point on the other face. Suppose no~$k$ vertex-disjoint such crossings have total reduced cost at most~$k H$. Then the family of such crossings of reduced cost at most~$H$ admits a fractional vertex cover of mass below~$k$.
   270	\end{lemma}
   271	
   272	\begin{proof}
   273	By finite linear programming duality the least cover mass equals the greatest total weight of a fractional packing of the cheap paths, meaning nonnegative coefficients with sum at most one over paths using any given vertex. If this weight is at least~$k$, reduce the coefficients proportionally to obtain weight~$k$. This defines a flow of value~$k$, with unit capacities on vertices, of cost at most~$kH$. Use a source joined to the allowed starts and a sink receiving from all permitted ends. The directed arc from~$x$ to~$y$ along edge~$e$ has cost~$\tau_e-\ell(y-x)$. Both orientations are available, and every directed cycle has nonnegative cost.
   274	
   275	Split each vertex into an entrance and an exit joined by an arc of capacity one and cost zero. Give all other arcs capacity~$k$. The flow can be replaced by an integral flow with no greater cost. Indeed, as long as there are nonintegral arcs, these arcs contain an undirected cycle, allowing a pair of parallel edges as a cycle. Every vertex incident to a nonintegral arc must be incident to at least two by integer divergence. Send a perturbation around this cycle, using either sign according to arc orientation. Choose the overall sign with nonpositive cost change and continue until the first arc reaches an integer in the chosen direction. This keeps all capacities and strictly decreases the number of nonintegral arcs. Finally remove cycles and decompose the integral flow into~$k$ paths. These are vertex-disjoint by the unit capacities and have total cost at most~$kH$, a contradiction.
   276	\end{proof}
   277	
   278	The use of total cost in Theorem~\ref{crowd} is important. An integral flow of small total cost need not consist of paths which are all cheap separately.
   279	
   280	
   281	\begin{lemma}\label{mass}
   282	Consider any finite subgraph of a strip of length~$s$. Fix a deterministic interval of initial heights of length~$H W_s$, $H\ge1$. For crossings starting there, of reduc
… [22836 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:06:34</summary>

````text
<current_time_reminder>It is 2026-12-13 09:06:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:06:44*

````text
exec
await eval(load("b"))("cat ../review/tails.md; sed -n '30,75p' ../../ties.tex; cat ../ties-check.md",3695)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 3987)
Total output lines: 72

2026-12-13 07:55 NEW strong corollary for U, after full proof: two-sided KPZ tail exponents, asymmetric.
Let n horizontal, |t|≤1, nt integer, Q=n^1/3, W=n^2/3, D=T−ng(t). For 1≤x≤c n^2/3 
   c exp(−C x^1.5) ≤ P(D<−xQ) ≤ C exp(−c x^1.5)  (upper all x)
   c exp(−C x^3) ≤ P(D>xQ) ≤ C exp(−c min(x^3,xQ)) (upper all x).
For bounded law upper slow exp(−c x^3); if ν([u,∞))≥e^−C u for all u≥1 get matching minimum exponent lower for slow, via independence/event every one of edges at start high conditioned on outside T from its neighbors to target high by lower tail and FKG (force additive xQ). Uniform constants. Give all as one theorem, no false claim of universal slow cubic for exp. 
Proof. First general exponential upper mgf via tightness induction: for integer strips length s≥2 with endpoints |P(v)|≤B W_s (B fixed, t slope), costs d^{tube} restricted within D W_s of chord, face edges omitted, positive part X=(d^{tube}−ℓ_t(v))_+/Q_s. Uniform tightness from cell localization and strip costs as D→∞. For induction assume E exp(λ X_l)≤2 for l<s. Split into J fixed equal chords lengths about s/J, round nearest sites. For W_s=s^2/3 ratio, child endpoint offsets ≤B W_l for J large, nested child tubes fit in parent, for all large s. For general intrinsic Q_s powers, W_s/W_l≤C J^{1−η}, Q_l/Q_s≤C J^-ρ, likewise for large fixed J; choose J so Q_l/Q_s≤1/2 uniformly. Then X_s≤.5 sum child X_l with independent fields. Thus E exp(2λ X_s)≤2^J. Choose D so large, C0 then large, P(X_s>C0)≤2^{−J−4} uniformly (using unconditioned tightness and location by large D); Hölder splits E exp(λX_s)≤exp(λC0)+1/4≤2 for λ small, handle finitely many base lengths by deterministic connections fitting in tube, choosing D or C0 larger if necessary and λ small. s≥2 crucial. This also applies to W+G upper via uniform ψ1/2 tightness for displacement tilt small D≤s^-1/3, without any transverse offset only constant rounding, take wide Cs tube, or any |t|≤2 with exponential weight envelope A(s,t) (s^{1/3}+s^{8/15}|t−t0|^{3/5}) using balls of Cs (not strips) for dependence residue classes. For moments small additive rounding use centered physical cost T−μ of each child.
Upper negative direct by amplified BK stopping (Reg) after C² where Q_{n/k}~(n/k)^1/3. Lower negative concatenate some k ~ C x^1.5 steps direct FKG fixed near chords with negative probability uniformly positive via Intrinsic cheap, rounding O(1) absorbed and k≤cn via x≤c0 n^2/3. 
Slow upper fan in strip. Take k integer in [1,n/C0], r=n/k, a_j=floor(r/(4*2^j)) down to last J with a_j≥s0 fixed large, so s0≤a_J≤2s0+1. For i=0,...,k−1 take anchors at both cuts k a_j and n−k a_j at transverse offset nearest i a_j^{2/3}. Join toward middle from each end across each slab length k(a_j−a_{j+1}) by k equal chords of length l≈a_j. Middle slab length n−2k a_0≈2k a0 split into k almost equal integer chords of length 
… [11584 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:06:44</summary>

````text
<current_time_reminder>It is 2026-12-13 09:06:44 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 09:07:06</summary>

**Refining disjoint-path costs**

**Spacing disjoint tracks**

**Bounding per-path costs**

</details>

<details><summary>Reasoning summary — 2026-12-13 09:07:13</summary>

**Setting up tilt-perturbation proof**

</details>

*Tool call — 2026-12-13 09:07:41*

````text
exec
await eval(load("bf"))("notes/fan.md",`09:07 UTC. New improvements. Use the stopping proof d:amp for general Q even before curvature. 1. Unified exponential tube costs by tightness induction from ../review/tails.md. D fixed big, B say 4, absolute slope |t|≤2, chord |P|≤4W_l. Balls width D W_l about own chord. Tightness tails from g:compact on faces and d:allwalk both ends. Uniform positive exponential moment positive part all l≥2 via splitting into M≈fixed large pieces Q_j≤Q_s/2 by d:ratio, children offsets |P|≤4W_l by W_s/W_l≤C M^(1-η), W_l large, children fit within larger tube by W_l/W_s≤CM^−2ρ and rounding, independent. Handle bounded lengths by prescribed. 2. NEW matching k-disjoint theorem for k0≤k≤c0 W_n arbitrary interval length W_n on initial face, terminal in corresponding interval about same height+tn (or no restriction). Old crowding lower bound with e^-ck². Complementary upper with e^-ck²: existence of k vertex-disjoint paths each with A≤C k Q_{n/k}, and even k crossings all with A≤−H k Q_{n/k} for any fixed H with probability ≥exp(−C_H k²) for sufficiently large n depending on H. Use 2k disjoint lanes. D from moment, choose A1≥100D times fixed scale ratios; M0≥100 A1 much larger. Set a0=floor(n/(8 M0 k)), a_j=floor(a0/2^j) until last s0≤a_J<2s0 (s0 fixed large). Stage j∈{0..J-1} at time cuts M0 k(a_j−a_J) to M0 k(a_{j+1}−a_J) reversed. Locations i A1 W_{a_j} nearest relative center for i=0..2k−1 there, same at n−... . Time slab difference M0 k (a_j−a_{j+1}) split exactly M0 k equal steps length l=a_j−a_{j+1}≈a_j/2≥s0. Round linearly, displacement per step ≤(2A1/M0)W_{a_j}+O(1)≤4W_l. Middle n−2M0 k(a0−aJ)≈n split into nearly equal steps of length l∈[a0,2a0] (e.g. m=floor(rem/a0)), so J mid size ~ M0 k, constant transverse location i A1 W_{a0}, rounding ±1. Spacing at every location ≥A1 W_l/2−C, D tubes disjoint; on common time faces deterministic distinct vertices. Path concatenation simple, since each single strip has degree 1 at faces. Initial and terminal fit in W_n if k≤cW_n. All step costs independent; probability sum of all positive parts over 2k lanes in stage j > C (j+1) k² Q_{a_j} ≤e^−c(j+1)k², same mid, sum by Q_{a_j}≤C 2^-ρj Q_{a0}. Retain k by counting. Negative lower: on each of k lanes independently two outer ends cost ≤C k Q_{a0} with prob ≥1/2 by expectation. Middle per step choose prescribed rounded central endpoint crossing with arbitrarily large saving C' Q_l by repeating elementary negative trial using fixed subdivision into J0 large pieces, tubes stay inside (g:trial, d:allwalk), positive fixed probability. Require on O(M0 k²) central steps, total prob ≥exp(-C_H k²). Works all n large since n/k grows for k≤cW_n. Therefore e^−Θ(k²) sharp threshold. 
3. Same fan for slow passage upper point→point (direct n,[nt] or integer tn), use k lanes, no bound k≤c W_n now because only first/last positions spread O(k) at time C k; replace a_j−a_J by a_j, initial segments length M0 k a_J to lane starts and last, O(k) prescribed paths, union failure C exp(−c k Q_{n/k}) with large C or bounded weights deterministic; all else same proof. Get sharp tails d:amp and W uniform for x=const k Q_{n/k}, v=k W_{n/k} without curvature assumption; after curvature specialize to x,y. Slow lower FKG e^−Ck² via positive short intervals + d:amp at m=n/k parameter k for first-hit offset outside D kW_{n/k} (all visits, anchored at endpoints), hence no need cell quadratic. Transverse upper d:amp with m=n/k at each endpoint (or cochoose major); for times outside [−n,2n] fixed angle failure e^−cn by ordinary shape. Transverse sharp lower still use quadratic proof ../review/tails.md. Position fan theorem after proof Part VI at deviations for expositional connection to slow tail. Include sharp threshold in Part IV as forward reference but no dependency. Could instead present fan proof before Part V to unify scale-free. Apply scalar results including k=1 with constants, x min. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:07:41</summary>

````text
<current_time_reminder>It is 2026-12-13 09:07:41 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:07:55 UTC

I found a matching construction for the disjoint-path bound. The counting argument makes it exponentially unlikely in \(k^2\) that \(k\) disjoint crossings are all unusually cheap. By spreading \(k\) paths apart in stages and bringing them back together, I can also construct that event with probability at least \(\exp(-Ck^2)\) when the starting window has room. I’ll include both directions and check the construction against the passage-time tail proof.

*Tool call — 2026-12-13 09:08:00*

````text
exec
await eval(load("b"))("cat src/bibliography.tex; sed -n '110,118p' ../../ties.tex; rg 'i,j|v\\^\\+' ../../ties.tex | head -10; wc -l ./notes/figures.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\clearpage
\phantomsection
\addcontentsline{toc}{section}{References}
\begin{thebibliography}{99}
\raggedright
\bibitem{Ale} K.~S.~Alexander, \emph{Geodesics, bigeodesics, and coalescence in first passage percolation in general dimension}, \href{https://arxiv.org/abs/2001.08736}{arXiv:2001.08736}.

\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/CurvatureVariance.pdf}{version at \texttt{95ee324}}.

\bibitem{ABI} S.~Armstrong and A.~Bou-Rabee, \emph{Fluctuation bounds for rotationally invariant first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf}{version at \texttt{95ee324}}.

\bibitem{AD} A.~Auffinger and M.~Damron, \emph{Differentiability at the edge of the percolation cone and related results in first-passage percolation}, \href{https://arxiv.org/abs/1105.4172}{arXiv:1105.4172}.

\bibitem{Elb} D.~Elboim, \emph{Small ball probabilities for the passage time in planar first-passage percolation}, \href{https://arxiv.org/abs/2406.10971}{arXiv:2406.10971}.

\bibitem{ADH} A.~Auffinger, M.~Damron and J.~Hanson, \emph{50 years of first-passage percolation}, \href{https://arxiv.org/abs/1511.03262}{arXiv:1511.03262}.

\bibitem{BGHH} R.~Basu, S.~Ganguly, A.~Hammond and M.~Hegde, \emph{Interlacing and scaling exponents for the geodesic watermelon in last passage percolation}, \href{https://arxiv.org/abs/2006.11448}{arXiv:2006.11448}.

\bibitem{J} A.~Jacquet, \emph{Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times}, \href{https://arxiv.org/abs/2310.04091}{arXiv:2310.04091}.

\bibitem{K86} H.~Kesten, \emph{Aspects of first passage percolation}, in \'Ecole d'\'Et\'e de Probabilit\'es de Saint-Flour XIV--1984, Lecture Notes in Math. \textbf{1180}, Springer, 1986, 125--264.

\bibitem{vBK} J.~van den Berg and H.~Kesten, \emph{Inequalities for the time constant in first-passage percolation}, Ann. Appl. Probab. \textbf{3} (1993), 56--80.

\bibitem{BK} J.~van den Berg and H.~Kesten, \emph{Inequalities with applications to percolation and reliability}, J. Appl. Probab. \textbf{22} (1985), 556--569.

\bibitem{Mar} R.~Marchand, \emph{Strict inequalities for the time constant in first passage percolation}, Ann. Appl. Probab. \textbf{12} (2002), 1001--1038.

\bibitem{DEP} B.~Dembin, D.~Elboim and R.~Peled, \emph{Coalescence of geodesics and the BKS midpoint problem in planar first-passage percolation}, \href{https://arxiv.org/abs/2204.02332}{arXiv:2204.02332}.

\bibitem{HR} C.~R.~Hobby and J.~R.~Rice, \emph{A moment problem in $L_1$ approximation}, Proc. Amer. Math. Soc. \textbf{16} (1965), 665--670.

\bibitem{DCTT} H.~Duminil-Copin, V.~Tassion and A.~Teixeira, \emph{The box-cross
… [2023 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:08:00</summary>

````text
<current_time_reminder>It is 2026-12-13 09:08:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:08:55*

````text
exec
await eval(load("tx"))("crossings",String.raw`\section{How many disjoint crossings can be cheap?}\label{k:many}

There is a useful way to exploit the positivity in Proposition~\ref{d:positive}. Cut~$k$ disjoint crossings into pieces at consecutive columns a distance of order~$s/k$ apart. The columns must be far enough apart for each piece to cost a positive amount even after the initial point is allowed to vary slightly. They must be close enough together to make the probability of a cheap family small. The reason these requirements can be met simultaneously is the order of the~$k$ heights at each cut.

\begin{theorem}\label{k:crowd}
For a specified interval~$I$ of heights of length~$W_s$ on the initial face of a strip of length~$s$, and integers~$k_0\le k\le\epsilon s$,
\begin{equation}\label{k:sum}
 \PP\left(
 \begin{array}{c}
 \text{there are }k\text{ vertex-disjoint strip crossings }\pi_i\text{ from }I\\
 \text{with }\sum_{i=1}^k A(\pi_i)\le c k^2 Q_{s/k}
 \end{array}\right)\le e^{-c k^2}
\end{equation}
for some~$c,\epsilon>0$ and~$k_0<\infty$. The terminal points are arbitrary.
\end{theorem}

On substituting~$Q_s\asymp s^{1/3}$ the total cost scale here is~$k^{5/3}s^{1/3}$. Related estimates for disjoint upright paths in last-passage percolation are studied by Basu, Ganguly, Hammond and Hegde~\cite{BGHH}. We give a converse construction later. The proof of~\eqref{k:sum} and its applications to near minimizers do not require the value of the fluctuation exponent.

\subsection{The price of a short piece}

\begin{lemma}\label{k:positive}
There are~$\delta,\eta,\lambda,b>0$ such that for any sufficiently large~$l$, any~$l'\in\{l,l+1\}$ and a specified interval of initial heights of length~$\delta W_l$,
\begin{equation}\label{k:pos}
 \E\exp\left(-\lambda\inf_\pi
     \left\{\frac{A(\pi)}{Q_l}-\eta\frac{|P(z)|}{W_l}\right\}\right)\le e^{-b}\,.
\end{equation}
The infimum uses paths in the full plane with the given starts, ending~$l'$ columns to the right, with arbitrary terminal height and displacement~$z$. The estimate holds also on decreasing~$\delta$.
\end{lemma}

\begin{proof}
First restrict to the strip and put~$\eta=0$. From one start the mean in units~$Q_l$ is at least~$c_1$ by Proposition~\ref{d:positive}. Minimizing over the interval decreases this mean by at most~$C\sqrt\delta$ by the profile bound~\eqref{g:holder}, since the reduced cost from that start is~$F_{l',p}-l'h(p)$. Fix~$\delta$ small enough to leave a lower bound~$c_1/2$. Empty intervals may be discarded.

Let~$Z_\eta$ be the free infimum in~\eqref{k:pos}. For~$\eta\ge0$ sufficiently small the expression inside braces is bounded below by
\begin{equation*}
 c_2\,|P(z)|/W_l-V
\end{equation*}
where~$V$ has a uniform exponential tail by Proposition~\ref{d:allwalk}. Hence a minimizing displacement exists. The positive parts of the strip and free minima have bounded second moments by a single rounded central competitor and~\eqref{g:compact}. In particular the minimizing displacement satisfies~$|P(z)|\le H W_l$ with probability tending to one uniformly as~$H\to\infty$. For fixed~$H$ all relevant chords then have bounded slope for large~$l$ and Lemma~\ref{g:strip} holds simultaneously with error~$o(Q_l)$ in probability by a polynomial union bound. Thus~$Z_0$ and the strip minimum differ by~$o(1)$ in probability, hence also in mean by the second moments. We obtain~$\E Z_0\ge c_1/3$ for all large~$l$.

The lower bound just proved gives~$|P(z)|/W_l\le C((Z_\eta)_++V)$ at the minimizer. Thus~$\E Z_\eta\ge\E Z_0-C\eta$. Choose~$\eta>0$ small enough to leave a positive lower bound. Now use
\begin{equation*}
 e^{-\lambda u}\le1-\lambda u+\tfrac12\lambda^2 u^2 e^{\lambda(-u)_+}
\end{equation*}
with the negative exponential moment and positive second moment to choose~$\lambda>0$ small. Reducing the interval only increases the infimum.
\end{proof}

We will repeatedly apply the product inequality of Section~\ref{b:product} in integral form. Let~$\mathcal A_i$ be deterministic families of walks, and assign to each walk~$\pi\in\mathcal A_i$ a nonnegative function~$f_i(\pi)$ nonincreasing in its cost, with deterministic dependence on the walk. Then
\begin{equation}\label{k:prod}
 \E\sup_{\substack{\pi_i\in\mathcal A_i\\\text{edge-disjoint}}}\prod_i f_i(\pi_i)
 \le\prod_i\E\sup_{\pi\in\mathcal A_i} f_i(\pi)\,,
\end{equation}
with empty supremum zero and finitely many indices. Indeed write the product as the integral over the positive orthant of the indicator of~$f_i(\pi_i)>u_i$ for all~$i$. Move the supremum inside. The resulting simultaneous event has disjoint witnesses on the edges of the walks. Apply the product inequality and integrate.

\subsection{Counting ordered lists}

\begin{proof}[Proof of Theorem~\ref{k:crowd}]
Use~$m=\lfloor\gamma k\rfloor$ time intervals, with~$\gamma>0$ small and fixed at the end. Take~$k_0$ large enough that~$m\ge\gamma k/2$. Let~$l=\lfloor s/m\rfloor$ and take~$m$ successive lengths~$l_j$ in~$\{l,l+1\}$ with sum~$s$. Write~$s_0=0$ and~$s_j=l_1+\cdots+l_j$. Take~$\epsilon$ small enough for Lemma~\ref{k:positive} to apply. List the crossings in increasing order of their starting heights.

At each cut~$s_j$ take the first visit by each crossing. The heights there are strictly ordered. Indeed the portions up to that first visit lie between columns zero and~$s_j$. Two disjoint paths joining the two sides in reversed order would cross by planarity. The initial face has no vertical edges and each starting vertex has degree one. The same argument applies to the terminal face. Between two successive first visits paths can backtrack. This is the reason for using full-plane costs in Lemma~\ref{k:positive}.

Let~$y_0$ be the center of~$I$ and~$y_{ij}$ the height of crossing~$i$ at cut~$s_j$. Record
\begin{equation*}
 h_{ij}=\left\lfloor\frac{y_{ij}-y_0-ts_j}{\delta W_l}\right\rfloor
 \quad(1\le i\le k,\ 0\le j\le m)\,,\qquad
 V(h)=\sum_{j=1}^m\sum_{i=1}^k|h_{ij}-h_{i,j-1}|\,.
\end{equation*}
The records are nondecr
… [2394 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:08:55</summary>

````text
<current_time_reminder>It is 2026-12-13 09:08:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:08:59*

````text
exec
await eval(load("b"))("nl -ba ../../ties.tex | sed -n '217,332p'",3746)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 4194)
Total output lines: 116

   217	
   218	\begin{proof}
   219	Reserve a quarter of the length at each end for connections from all the allowed sites to a central anchor on the inner face of that quarter, with all connections oriented in the forward direction. All longitudinal lengths can be rounded to integers, adjusting the final step of each subdivision. Each of the two requirements with reduced cost at most~$C_B Q_l$ has probability at least~$3/4$ by the strip upper bound in Section~\ref{inputs}. Divide the middle into~$k$ successive lengths differing by at most one, with anchors at the rounded points on the reference line. On each require the negative crossing of Section~\ref{inputs}. For fixed~$k$ and large~$l$ each requirement has probability bounded below and the total saving is at least~$c\sqrt k Q_l$ by~\eqref{rat}. Take~$k$ large enough to give the asserted cost after adding both end connections.
   220	
   221	The events of existence of the stated connections are decreasing. By positive association their intersection has probability at least a constant~$p_*>0$. For fixed~$B,k$, all the chosen connections stay in~$|P|\le L_0 W_l$ except on an event of probability below~$p_*/2$ if~$L_0$ is large, by Lemma~\ref{control} at the respective lengths. This proves the claim.
   222	\end{proof}
   223	
   224	\subsection{The local comparison}
   225	
   226	Consider a band of~$s$ columns in the longitudinal direction, from column~$d$ to column~$d+s$. Let~$P_*(z)=P(z)-u$ for a fixed real~$u$. Call
   227	\[
   228	 \mathcal B=\{d\le z_1\le d+s,\ |P_*(z)|\le 2R W_s\},\qquad R\ge1,
   229	\]
   230	the box. We use its internal edges, excluding the vertical edges on the end columns. Conditional on all other weights these edges still have their product law.
   231	
   232	Let~$U$ denote the minimum of path costs plus endpoint prices. The costs may include a linear subtraction. The admissible graph contains the edges of the box and paths can be replaced inside the box with the same endpoints. In particular one may erase loops, which can only lower cost. The graph and prices can depend on the conditioning but must stay fixed when the weights in the box change. We take finite minima in the sense that their values are finite and attained. The argument works with any countable family of candidates satisfying the replacement condition.
   233	
   234	\begin{prop}\label{local}
   235	There exist~$0<\gamma<1/4$ and~$C_0<\infty$ as follows. Suppose~$m$ is sufficiently large, $s\ge C_0 m$, $1\le R\le m^\gamma$ and
   236	\[
   237	 0<d_0\le \frac{Q_s}{20\sqrt m}.
   238	\]
   239	For any real~$Z$ measurable outside the box, the conditional probability of the following event is at most~$C m^{-\gamma}$.
   240	\begin{enumerate}
   241	\item $|U-Z|\le d_0$.
   242	\item A path of value at most~$U+d_0$ contains a simple crossing of the band from left to right with
… [12134 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:08:59</summary>

````text
<current_time_reminder>It is 2026-12-13 09:08:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:09:06*

````text
exec
await eval(load("b"))("nl -ba ../../ties.tex | sed -n '101,114p;193,218p;276,294p'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

   101	One can replace the central slab in the second assertion by any prescribed interval of positive fractional length strictly inside the crossing, changing constants. We prove this version as well. In particular at zero slack the estimate applies to \emph{all} optimal paths of the given problem, even without a secondary tie rule. It does not assert uniqueness at lattice resolution.
   102	
   103	We state the estimate underlying the second assertion separately. A crossing of a strip is a path from the initial face to the terminal face staying in the strip, with the convention above on its edges. The following result does not require the paths to be minimizers, and the endpoints are arbitrary within the two specified windows.
   104	
   105	\begin{thm}\label{twin}
   106	There exist~$\gamma,c,C>0$ under~\eqref{U} with the following property. For integers~$m$ sufficiently large and~$n\ge C m^2$, consider strip crossings with
   107	\[
   108	 |P(a)|, |P(b)|\le m^\gamma W_n,\qquad A(\pi)\le m^\gamma Q_n.
   109	\]
   110	The probability that two such crossings are edge-disjoint and satisfy
   111	\begin{equation}\label{close}
   112	 \operatorname{diam}\big(S_i(\pi)\cup S_i(\pi')\big)
   113	         \le m^{-2} W_n\qquad\text{for every }0\le i\le n
   114	\end{equation}
   193	with~$b>0$ small. By~\eqref{explow} and~\eqref{rat}, the supremum of~$\exp(\lambda V(\sigma)_+)$, over segments from any given initial cell of length~$W_l$, has expectation bounded by a fixed constant for sufficiently small~$\lambda>0$. The same is true with the restriction to any deterministic graph.
   194	
   195	For a fixed height array~$h$ consider all families of edge-disjoint segments with the given initial cells and column increments. As in~\cite[Section~3]{crowd}, the expected supremum of the products of~$\exp(\lambda V_+)$ over such families is bounded by~$C^m$. Indeed write each product as the volume of a rectangle with those side lengths in the positive orthant. Move the supremum under the integral. The resulting events are disjoint occurrences of decreasing exceedance events, with the path edges as certificates. The van den Berg--Kesten inequality~\cite{BK} and integration give the claim. One may first restrict to finite boxes and round weights upwards, using strict exceedances, then exhaust and take limits. For finite-valued independent inputs the increasing-event inequality applies after reversing order, or by encoding the variables monotonically with independent bits.
   196	
   197	Write~$V_h=\sum_j|h_j-h_{j-1}|$ and~$N_\pi=\sum_j(-A(\pi_j))_+/Q_l$. For the actual pieces, which are edge-disjoint,
   198	\[
   199	 \sum_j V(\pi_j)_+\ge N_\pi,\qquad
   200	 \sum_j V(\pi_j)_+\ge b(V_h-m)-C m^{3/4}.
   201	\]
   202	The last bound uses~$Q_n/Q_l\le C\sqrt m$. Thus if~$V_h+N_\pi>B_0m$ then this sum is at least~$c_1 B_0 m+c_1 V_h-C_1 m$ for fixed~$c_1>0$. The probability for this array is at most~$\exp(C_2m-c_2B_0m-
… [3487 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:09:06</summary>

````text
<current_time_reminder>It is 2026-12-13 09:09:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:09:50*

````text
exec
await eval(load("tx"))("crossings",String.raw`
\subsection{Covering the whole family}\label{k:cover}

A fractional vertex cover of a family of paths in a finite graph consists of nonnegative weights~$a(x)$ at the vertices such that~$\sum_{x\in\pi}a(x)\ge1$ for every path~$\pi$ in the family. Its mass is~$\sum_x a(x)$.

\begin{lemma}\label{k:dual}
In any finite subgraph of a strip consider crossings from a specified subset of the initial face and with arbitrary terminal point on the other face. Suppose no~$k$ vertex-disjoint such crossings have total reduced cost at most~$kH$. Then those of reduced cost at most~$H$ admit a fractional vertex cover of mass below~$k$.
\end{lemma}

\begin{proof}
By finite linear programming duality the least cover mass equals the greatest total weight of a fractional packing of the cheap paths. These are nonnegative coefficients with sum at most one over paths using any given vertex. If the total weight is at least~$k$, reduce the coefficients proportionally to obtain weight~$k$. This defines a flow of value~$k$, with unit capacities on vertices, of cost at most~$kH$. Use a source joined to the allowed starts and a sink receiving from all permitted ends. The directed arc from~$x$ to~$y$ along edge~$e$ has cost~$\tau_e-\ell_t(y-x)$. Both orientations are available, and every directed cycle has nonnegative cost.

Split each vertex into an entrance and an exit joined by an arc of capacity one and cost zero. Give all other arcs capacity~$k$. The flow can be replaced by an integral flow with no greater cost. Indeed, as long as there are nonintegral arcs, these arcs contain an undirected cycle, allowing parallel arcs as a cycle. Every vertex incident to a nonintegral arc must be incident to at least two by integer divergence. Send a perturbation around this cycle, using either sign according to arc orientation. Choose the overall sign with nonpositive cost change and continue until the first arc reaches an integer in the chosen direction. This keeps all capacities and strictly decreases the number of nonintegral arcs. Finally remove cycles and decompose the integral flow into~$k$ paths. These are vertex-disjoint by the unit capacities and have total cost at most~$kH$, a contradiction.
\end{proof}

This explains the use of total cost in Theorem~\ref{k:crowd}. Rounding the flow controls the sum even if some individual crossings become more expensive.

\begin{corollary}\label{k:mass}
Fix a deterministic interval of initial heights of length~$H W_s$, $H\ge1$. For strip crossings starting there, of reduced cost at most~$H Q_s$, the minimum fractional cover mass~$M$ in any finite subgraph satisfies
\begin{equation}\label{k:mom}
 \E\big(\sup M\big)^d\le C_d(1+H)^{3d}\qquad(1\le d<\infty)\,,
\end{equation}
where the supremum is over finite subgraphs.
\end{corollary}

\begin{proof}
First restrict the starts to one interval of length~$W_s$. By~\eqref{w:growth}, $k Q_{s/k}\ge\sqrt k\, Q_s$. For~$k\ge C(1+H)^2$, if~$k\le\epsilon s$ then the existence of a finite subgraph needing mass at least~$k$ implies the event in~\eqref{k:sum} by Lemma~\ref{k:dual}. The mass is always at most~$W_s+1$ by covering the initial vertices. This is less than~$\epsilon s$ for large~$s$ by~\eqref{f:rough}. Bounded lengths can be included by increasing~$C$. The supremum over finite subgraphs is measurable and its~$d$th moment is at most~$C_d(1+H)^{2d}$. Cover the full interval by at most~$2+H$ such intervals and add their covers, using the triangle inequality in~$L^d$.
\end{proof}

We describe how we will use a pair of such covers. On each path take two disjoint pieces, the first preceding the second, with fractional covers~$a$ and~$b$ for the respective families of pieces. For each path take the set of ordered pairs~$(x,y)$ with~$x$ on its first piece and~$y$ on its second. This set has mass at least one for the measure~$a\otimes b$. For paths selected by the common secondary weights, a shared pair forces the same selected subpath between the two vertices. If all visits to a middle region occur between the pieces, it follows that
\begin{equation}\label{k:product}
 \#\{\text{distinct ordered lists of visits to the middle region}\}
 \le\left(\sum_x a(x)\right)\left(\sum_y b(y)\right)\,.
\end{equation}
Indeed take one representative per list. The corresponding sets of pairs are disjoint. We will also use this argument for paths which only nearly minimize cost, where a common pair forces approximate agreement with high probability.

\subsection{A bound on the variation at successive cuts}

For one path we will use a second counting argument which allows an initial interval wider than~$W_s$. Let~$m$ be a large integer with~$l=\lfloor s/m\rfloor\ge2$. Use strip lengths~$l_j$ in~$\{l,l+1\}$ and column locations~$s_j$ as in the proof of Theorem~\ref{k:crowd}. For a crossing~$\pi$ write~$z_j$ for its first visit to column~$s_j$, $\pi_j$ for the piece from~$z_{j-1}$ to~$z_j$, and~$h_j=\lfloor P(z_j)/W_l\rfloor$. The reference line for these heights can be translated vertically.

\begin{lemma}\label{k:variation}
Outside probability~$C e^{-c m}$, simultaneously for every simple crossing~$\pi$ with~$|P(z_0)|\le m^{1/4} W_s$ and~$A(\pi)\le m^{1/4} Q_s$,
\begin{equation}\label{k:var}
 \sum_{j=1}^m\left(|h_j-h_{j-1}|+
       \frac{(-A(\pi_j))_+}{Q_l}\right)\le B_0 m
\end{equation}
for a fixed~$B_0$. One may test this assertion just for crossings in any deterministic subgraph, using only the weights there.
\end{lemma}

\begin{proof}
For a full-plane path segment~$\pi'$ of displacement~$z$ between columns at distance~$l$ or~$l+1$, set
\begin{equation*}
 V(\pi')=-A(\pi')/Q_l+b|P(z)|/W_l
\end{equation*}
with~$b>0$ small. By Proposition~\ref{d:allwalk}, the supremum of~$\exp(\lambda V(\pi')_+)$ over segments from any given initial cell of length~$W_l$ has expectation bounded by a fixed constant for small~$\lambda>0$. For fixed~$h$ the expected supremum of the product over~$m$ disjoint pieces with the specified ini
… [944 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:


shape: 5 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:09:51</summary>

````text
<current_time_reminder>It is 2026-12-13 09:09:51 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:10:02 UTC

The disjoint-crossing argument now also controls a whole family of paths through two narrow strips. This lets the proof count distinct middle segments without assuming that optimal paths are unique when the weight law has atoms. I’m working through the extra argument needed when paths are only nearly optimal.

*Tool call — 2026-12-13 09:10:03*

````text
exec
await eval(load("b"))("nl -ba ../../encounters.tex | sed -n '139,190p'; rg 'ties|small|diam|slack' ../../encounters.tex | head -23; cat ../review/local.md | head -26",2436)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 5897)
Total output lines: 91

   139	Use the scale bounds of~\cite[Section~2]{layers} with~$\rho=1/10$ and some~$\eta>0$,
   140	\begin{equation}\label{rat}
   141	 c_2 s^{1/4}\le Q_s,\qquad
   142	 c_2(s/l)^\rho\le Q_s/Q_l\le
   143	 \min\big(\sqrt{s/l},C(s/l)^{(1-\eta)/2}\big)
   144	 \qquad(1\le l\le s).
   145	\end{equation}
   146	All descriptions by scaled coordinates at length~$s$ use time, transverse and cost units~$s,W_s,Q_s$. Time intervals for constrained crossings start and end at cuts. A cylinder is specified by a time interval and a transverse interval about a line of slope~$t$. Its ordinary edges have both endpoints in the cylinder and belong to its layers. A walk in the cylinder stays there. We allow rounding of reference heights. Write~$Y$ for the physical transverse offset from the line.
   147	
   148	\begin{lemma}\label{min}
   149	Use a cylinder of time length~$s$ and transverse range~$|Y|\le D W_s$, where~$s/L\to\infty$ and~$s\le 3 n^{1.01}$. Minimize between the time faces, imposing separate or joint deterministic endpoint prices and the cylinder restriction. Fix~$M>0$, $0<b<D$ and~$0<\alpha<1/4$. Among walks with
   150	\[
   151	 |Y|\le (D-b) W_s\ \text{throughout},\qquad A(\pi)\le M Q_s
   152	\]
   153	consider all those within~$v Q_s$ of the restricted infimum, taking none if there is no finite priced crossing. Given~$\xi>0$, for all sufficiently small fixed~$v>0$ and all sufficiently large~$n,s/L$, except with probability at most~$\xi$,
   154	\begin{enumerate}
   155	\item the diameter of all cut heights at each cut in the middle half is at most~$\alpha W_s$,
   156	\item each pair has an ordinary edge in common in every subinterval of whole layers in the middle half of length at least~$\alpha s$.
   157	\end{enumerate}
   158	The bound is uniform over the prices, and applies conditionally on all exterior weights that determine such prices. One can use any fixed smaller margins at the ends. One can also use ranges for~$D,b,M$ in fixed compact subsets of their admissible ranges.
   159	\end{lemma}
   160	
   161	\begin{proof}
   162	We detail how to use~\cite[Sections~3,4,6]{ties} with the cylinder restriction and layer crossings. In a layer erase loops first. Extra visits to a face in the same layer cannot occur in a simple piece since the sites have only a single incident edge within that layer. The resulting walk projects to a simple ordinary strip crossing with the same cut heights. It is enough to prove the assertions for these crossings. If needed in probability estimates, extend the independent weights to the rest of the plane with fresh weights, regardless of the exterior that supplied the prices. All constrained minima still use only the cylinder.
   163	
   164	First consider a band of whole layers of length~$l$ and a box inside the cylinder in this band with~$|Y-y|\le2R W_l$ for some transverse center~$y$. Let~$
… [6837 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:10:03</summary>

````text
<current_time_reminder>It is 2026-12-13 09:10:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 09:10:17</summary>

**Introducing admissible-bands graph**

</details>

*Tool call — 2026-12-13 09:10:20*

````text
exec
await eval(load("te"))("crossings",s=>s.replace("Use strip lengths~$l_j$ in~$\\{l,l+1\\}$ and column locations~$s_j$ as in the proof of Theorem~\\ref{k:crowd}.","Here we allow any prescribed integer lengths~$s/(2m)\\le l_j\\le2s/m$ with sum~$s$, using the corresponding column locations~$s_j$.").replace("between columns at distance~$l$ or~$l+1$","between columns at one of the distances~$l_j$"))
await eval(load("b"))("nl -ba ../../encounters.tex | sed -n '179,211p' ")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


   179	\]
   180	at threshold~$B m$. In fact the sum of the positive parts bounds the negative costs and also bounds~$c_3\sum|\Delta i|-C m$, since~$R Q_l/q\le C m^{\gamma+1/2}$. Here~$i$ denotes the successive cell index. Summing from polynomially many initial cells gives~\eqref{usual} for large~$B,C_3$. The tested pieces are confined to the box, so the estimate uses only its weights.
   181	
   182	In each part a box of transverse half width~$C_4 w$ has probability at least~$p_*>0$ of supplying crossings of cost at most~$-(C_3+1)q$ for all pairs at its ends within~$(C_3+2)w$ of the center line. Take~$C_4$ sufficiently large. To verify this, use outer quarters to connect the allowed endpoints to central sites, and a large fixed number of short successive negative trials in the middle. Round times at cuts. The outer connections with bounded costs and bounded transverse ranges in units of the part have probability at least~$1/2$ by~\cite[Theorem~A]{layers}. Use~\cite[Lemma~2.1]{portal} on each short interval, and~\eqref{rat} to make the total saving as large as required. The hypotheses on~$L$ in that lemma hold for large~$n$ since~$s\le3 n^{1.01}$. All these trials can use independent successive intervals. The resulting event requiring existence of cheap crossings in the box is decreasing.
   183	
   184	
   185	Use an independently translated grid of transverse centers of spacing~$4 C_4 w$ on each part. Keep just the boxes that fit in the original box. Their number is bounded by~$N_0=C m R W_l/w\le C' m^{2-\eta+\gamma}$. By~\eqref{rat}, each good part of a witness chosen before the random grids has probability bounded below of having its initial point within~$w$ of a retained center. Independently with probability~$\theta=m^{-\gamma}/\sqrt{N_0}$ change the weights of each retained box to their law conditional on the cheap crossing event, using the monotone coupling of~\cite[Section~3]{portal}. The probability given a witness with~\eqref{usual} that there is no saving of at least~$q$ by replacing some part is at most~$\exp(-c_5 m\theta)$, since the crossings can be substituted at cuts. A saving of~$q$ lowers~$U$ from at least~$Z-d_1$ to strictly below~$Z-d_1$. With the grids fixed, averaging the independent choices gives a density of second moment at most
   186	\[
   187	 (1+\theta^2/p_*)^{N_0}\le \exp(m^{-2\gamma}/p_*).
   188	\]
   189	The conditional total variation is thus at most~$C m^{-\gamma}$. Since the minimum never increases, this bounds the threshold crossing probability. Take~$\gamma<\min(1/4,\eta/4)$ so that~$m\theta$ grows as a positive power. This proves~\eqref{smallbox}.
   190	
   191	Now use a large fixed~$H$ and~$M_1=\lceil H^{40}\rceil$. By~\cite[Lemma~2.1]{ties} the walks in question, after erasure, have subpiece costs at most~$C H Q_s$ and motion over time~$2s/M_1$ at most~$C H M_1^{-\rho} W_s<W_s/(100H)$, except with a probability tending to zero as~$H$ grows. Use the indepen
… [3765 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:10:20</summary>

````text
<current_time_reminder>It is 2026-12-13 09:10:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:11:29*

````text
exec
await eval(load("tx"))("stability",String.raw`\section{Small intervals and nearly optimal paths}\label{a:sec}

We have allowed the edge law to have atoms. We now show that ties at distances comparable to the transverse scale are unlikely. The proof has two parts. A sparse change of weights separates the costs of paths which are far apart. For paths which stay close but have no edge in common, we compare to two independent fields.

Fix~$D\ge1$ and put~$Q=Q_n$, $W=W_n$. The ambient graph can be the strip of length~$n\ge2$ or the full lattice. Allow starting sites~$a$ on column zero and terminal sites~$b$ on column~$n$ with~$|P(a)|,|P(b)|\le D W$, allowing a common vertical translation of the reference line. Give each pair a deterministic price~$f(a,b)\in\R\cup\{+\infty\}$, finite for at least one pair. Put
\begin{equation}\label{a:problem}
 U=\min_{a,b,\,\pi:a\to b}\{f(a,b)+A(\pi)\}\,,\qquad
 \mathcal P_\epsilon=\{\pi:a\to b,\ f(a,b)+A(\pi)\le U+\epsilon Q\}\,.
\end{equation}
We call the amount by which a value exceeds its minimum the \emph{slack}. Write~$S_i(\pi)$ for the set of heights visited in column~$i$, counting all visits. Constants in the next theorem may depend on~$D$ and the law, uniformly over the prices.

\begin{theorem}\label{a:main}
For~$0\le\epsilon\le1$,
\begin{equation}\label{a:small}
 \sup_{u\in\R}\PP\big(U\in[u,u+\epsilon Q]\big)
 \le C(\epsilon+n^{-1})^c\,.
\end{equation}
Fix~$0<u<v<1$. With probability at least~$1-C_{u,v}(\epsilon+n^{-1})^c$, every pair~$\pi,\pi'\in\mathcal P_\epsilon$ has an edge in common in the slab~$[un,vn]$ and satisfies
\begin{equation}\label{a:diam}
 \diam\big(S_i(\pi)\cup S_i(\pi')\big)
  \le C_{u,v}(\epsilon+n^{-1})^c W
 \quad\text{for every }un\le i\le vn\,.
\end{equation}
The exponent may depend on~$u,v$.
\end{theorem}

Taking a single pair of endpoints in~\eqref{a:small} gives a power upper bound on the mass of intervals of length one. For comparison, Elboim~\cite{Elb} obtains a bound of order~$(\log n)^{-1/2}$ under absolute continuity of the edge law. The proof here uses the results of the preceding sections, in particular both strict inequalities between the exponents in~\eqref{d:ratio} and the endpoints~$0,1/2$.

\subsection{Control of all visits}

We first give an estimate for walks with endpoints~$a,b$ anywhere between columns~$0,n$, in the plane. For~$H\ge1$ require
\begin{equation}\label{a:basic}
 |P(a)|,|P(b)|\le H W\,,\qquad A(\pi)\le H Q\,.
\end{equation}

\begin{lemma}\label{a:control}
For~$2\le M\le n$, outside probability~$C e^{-c H}$ the following hold for every such walk. All visits~$z$ between the columns satisfy~$|P(z)|\le C H W$. Every subwalk between two such visits has reduced cost at most~$C H Q$. If~$|z_1-z_1'|\le 2n/M$ then
\begin{equation}\label{a:mod}
 |P(z)-P(z')|\le C H M^{-\rho}W\,.
\end{equation}
\end{lemma}

\begin{proof}
Apply Proposition~\ref{d:allwalk} at length~$n$ from the initial and to the final windows, using~$O(H)$ rectangles and parameter~$H$. Every part up to a visit~$z$ in the given time range has reduced cost at least~$c|P(z)|/Q-C H Q$, as does the remaining part. Splitting at one visit gives the position bound. Subtracting the initial and final parts gives the upper bound for any subwalk between the specified visits.

The resulting region can be covered by polynomially many rectangles in~$H,M$ at length~$s=n/M$ by~\eqref{w:growth}. Apply~\eqref{d:amp} there with parameter~$C_1(H+\log M)$ and sum over these rectangles, taking~$C_1$ sufficiently large. Comparing with the upper bound on the cost of the subwalk gives
\begin{equation*}
 |P(z)-P(z')|\le C H Q Q_s+C(H+\log M)W_s\,.
\end{equation*}
Use~\eqref{w:growth} and boundedness of~$M^{-\rho}\log M$.
\end{proof}

\subsection{A sparse change of weights}\label{a:sparse}

Choose~$\eta>0$ with~$2\beta_1\le1-\eta$ in~\eqref{d:ratio}, decreasing it so that~$\eta<1/2$. Then
\begin{equation}\label{a:ratio}
 W_s/W_l\le C(s/l)^{1-\eta}\qquad(s\ge l\ge1)\,.
\end{equation}
Take~$B$ from~\eqref{k:typ}. We first describe a change available in a single short strip.

\begin{lemma}\label{a:box}
There are~$L_0>B+3$ and~$p_*>0$ with the following property. For~$l$ large and length~$l'$ between~$l/2$ and~$3l$, with probability at least~$p_*$ every pair on opposite faces within transverse distance~$(B+2)W_l$ of a specified line of slope~$t$ has a strip crossing of reduced cost at most~$-(B+1)Q_l$ staying within~$L_0 W_l$ of that line.
\end{lemma}

\begin{proof}
Reserve a quarter of the length at each end for connections from all the allowed sites to a rounded central anchor on the inner face of that quarter, oriented in the forward direction. Each of the two requirements with reduced cost at most~$C_B Q_l$ has probability at least~$3/4$ by~\eqref{g:compact}. Divide the middle into~$k$ successive lengths differing by at most one, with anchors rounded on the reference line. On each require the negative crossing of~\eqref{g:trial}. For fixed~$k$ and large~$l$ each requirement has probability bounded below and the total saving is at least~$c\sqrt k Q_l$ by~\eqref{w:growth}. Fix~$k$ large enough to give the asserted cost after adding both end connections.

The events of existence of the stated connections are decreasing. By positive association their intersection has probability at least a constant~$p_1>0$. For fixed~$B,k$, all these connections can be taken within~$L_0 W_l$ of the line except on an event of probability below~$p_1/2$ if~$L_0$ is large, by Lemma~\ref{a:control} at the respective lengths. This proves the claim.
\end{proof}

Consider a band from column~$d$ to column~$d+s$. Let~$P_*(z)=P(z)-y_*$ for a fixed center~$y_*$. Call
\begin{equation*}
 \mathcal R=\{d\le z_1\le d+s\,,\ |P_*(z)|\le2R W_s\}
\end{equation*}
the box. Use its internal edges with the vertical edges on its end columns omitted. Conditional on all other weights these edges still have their product law. Take a minimum~$U$ of path costs plus endpoint prices. The values can include linear sub
… [4979 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:11:29</summary>

````text
<current_time_reminder>It is 2026-12-13 09:11:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:11:33*

````text
exec
await eval(load("checkbk"))("stability")
await eval(load("b"))("cat assemble.py; rg 's:cone|u:tilt' src/{balance,separate}.tex -B4 -A2")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

shape: 4 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

from pathlib import Path
import collections, sys, re, hashlib, json
from itertools import chain
src=Path('src')
out=Path('out')
layout=Path('layout').read_text().splitlines()
select=sys.argv[1:]
if not select:select=['all']
main='all' in select
parts=['00']
s=(src/'00.tex').read_text()+'\n'
spans={}
for row in layout:
    if row.startswith('# '):
        if main:s+='\n\\proofpart{'+row[2:]+'}\n'
        continue
    f=src/(row+'.tex')
    if not f.exists() or not (main or row in select or row=='bibliography'): continue
    parts.append(row)
    data=f.read_text()
    a=s.count('\n')+1
    s+=data+'\n'
    spans[row]=[a,a+data.count('\n')-1,hashlib.sha256(data.encode()).hexdigest()]
s+='\\end{document}\n'
name='planar' if main else 'test'
assert all(x in parts for x in select if x!='all')
dest=out/(name+'.tex')
dest.write_text(s)
(out/(name+'.json')).write_text(json.dumps(spans,indent=2))
labels=re.findall(r'\\label\{([^}]+)\}',s)
dup=[x for x,c in collections.Counter(labels).items() if c>1]
refs=set(re.findall(r'\\(?:ref|eqref|pageref|autoref)\{([^}]+)\}',s))
cit=set(chain.from_iterable(x.split(',') for x in re.findall(r'\\cite(?:\[[^\]]+\])?\{([^}]+)\}',s)))
bib=set(re.findall(r'\\bibitem\{([^}]+)\}',s))
if re.search(r'[\x00-\x08\x0b-\x1f]',s) or dup:print('invalid',dup);sys.exit(1)
print(name,'words',len(s.split()),'lines',s.count('\n'),'labels',len(labels))
for role,items in [('undefined',refs-set(labels)),('unused',set(labels)-refs),('unknown source',cit-bib),('unused source',bib-cit)]:
    if items:print(role,len(items),', '.join(sorted(items))[:800])
src/separate.tex-Here and below the assertion for fixed~$m$ takes~$n$ sufficiently large depending on~$m$. We prepare the proof. Fix a large integer~$S$. By~\eqref{s:contact}, \eqref{s:bad} and~\eqref{s:big} we can impose~$\mathcal L_z(\sqrt S)$ with an exception in integrated probability tending to zero as~$S\to\infty$. Use three plus the sum of weights incident to~$z$ for the allowance, splitting at~$C\sqrt S$ and summing over every possible~$z$. We can also impose~$\mathcal G_n$ with an exception tending to zero as~$n\to\infty$, since the lag interval~\eqref{s:interval} has length one in every field. Choose the paths measurably among the possibilities.
src/separate.tex-
src/separate.tex-For each fixed~$D$ the switch lies at distance greater than~$D S$ from the initial face for large~$n$. Indeed the two starts differ by at least~$m\log n$, so at least one of the corresponding displacements to~$z$ or~$z'$ has length at least~$(m\log n-1)/2$. Apply Lemma~\ref{s:orientlem} there, taking~$m/100\ge\sqrt S$. This lemma also gives an important conclusion for the transfer. For~$m$ larger than a sufficiently large multi
… [7149 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:11:33</summary>

````text
<current_time_reminder>It is 2026-12-13 09:11:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:12:50*

````text
exec
await eval(load("bf"))("notes/figures.md",`Fig a:pairs. Question: why can the union over ALL endpoints be handled by expected mass for a fixed pair? Idea: two paths with very different middle visits overlap an early and a late cover only on exceptional (x,y) pairs; error mass small. Exact geometry of bands for n scaled to 12, 1.5..2.4 and 9.6..10.5, independent middle half 3..9, sample points x,y outside. Distinct near paths may meet twice and split; show forbidden once pair good. Use label M for W/H? show brace >W/H. Check units, avoid visual cross and labels.`,">>")
await eval(load("tx"))("stability",String.raw`
\subsection{Separation in a middle slab}

We first prove~\eqref{a:diam} in a form that permits random boundary data. Suppose we minimize between sites in the first and last quarters of the strip, with a price depending on the pair, in either the full lattice or the strip. Let~$J$ be a fixed closed interval in~$(1/4,3/4)$ of positive length. Denote by~$\mathcal G$ all information outside the middle half, leaving independent weights on the edges internal to the middle half. We allow any prices measurable in~$\mathcal G$, including the choice of a fixed pair. We assume the minimum~$U$ is finite and attained.

\begin{lemma}\label{a:separate}
Given~$d_1>0$, take~$H$ large, $n\ge H^{L}$ and~$0\le\lambda\le H^{-L}$ for a sufficiently large fixed~$L$. On the event in Lemma~\ref{a:control} for~$H$ and~$M=\lceil H^{40}\rceil$, except on an event of conditional probability at most~$H^{-d_1}$ given~$\mathcal G$, the following holds. Among paths with slack at most~$\lambda Q$ and satisfying~\eqref{a:basic}, the union of their visits in each column~$i\in nJ$ has diameter at most~$W/H$.
\end{lemma}

The conditional estimate concerns the intersection of failure with the event in Lemma~\ref{a:control}. We use the same event for all choices of endpoint pairs. The argument works with any smaller fixed margins at the ends and the corresponding enlargement of the independent central region.

\begin{proof}
Cover~$nJ$ by~$O(M)$ bands of lengths~$s\asymp n/M$ contained in the middle half and at most~$2n/M$ long. In a band containing the column of a hypothetical failure, take one path of the offending pair. All its visits to the band are within transverse distance~$CH M^{-\rho}W$ of the specified visit by~\eqref{a:mod}. This is at most~$W/(100H)$ for large~$H$. The same holds for the other path. In particular these must be two different paths.

Choose a transverse center from a grid of spacing~$W/(100H)$ within that distance of the first visit. Only~$O(H^2)$ choices are needed by Lemma~\ref{a:control}. Use the box of Proposition~\ref{a:compare} with~$R W_s=W/(10H)$. By~\eqref{w:growth}, for large~$H$,
\begin{equation*}
 1\le R\le C M\,,\qquad R Q_s=Q^2/(10H Q_s)\ge C_1 H Q\,,
\end{equation*}
where~$C_1$ can exceed the constant in Lemma~\ref{a:control}, since~$Q/Q_s\ge c M^\rho$. The first path has a crossing from the last visit to the left column before its first visit to the right column, up to that first visit. This crossing meets the cost and location bounds of the local comparison. The other path avoids the entire box, including its outer half.

Let~$Z$ be the infimum of priced values among paths avoiding the internal edges of this box. It is determined outside the box and~$U\le Z\le U+\lambda Q$ in the case under consideration. If the avoiding family is empty we can set~$Z$ to zero. Apply Proposition~\ref{a:compare} with~$m=\lceil H^{D_1}\rceil$, where~$D_1$ is fixed large enough for~$R\le m^\gamma$ and for the error summed over bands and centers to be below~$H^{-d_1}$. Take~$L$ sufficiently large for~$s\ge C_0 m$ and~$\lambda Q\le Q_s/(20\sqrt m)$, by~\eqref{w:growth}. The comparison with~$d_0=Q_s/(20\sqrt m)$ is uniform given everything outside the box. Conditioning back on~$\mathcal G$ and summing proves the lemma.
\end{proof}

\begin{proof}[Proof of~\eqref{a:diam}]
For~\eqref{a:problem} use the region strictly between~$un/2$ and~$(1+v)n/2$ in place of the middle half in Lemma~\ref{a:separate}. As in the proof of~\eqref{a:small}, outside probability~$C_D e^{-c_D H^\omega}$, all paths in~$\mathcal P_\epsilon$ satisfy~\eqref{a:basic} for large~$H$. Indeed a fixed pair minimizing~$f$ has a crossing with reduced cost at most~$(H-1)Q$ with that exception. Set~$H=(\epsilon+n^{-1})^{-1/(2L)}$ and use Lemmas~\ref{a:control} and~\ref{a:separate}. Bounded~$H$ require only an increase of the constant.
\end{proof}

\subsection{All endpoint pairs at once}\label{a:all}

We now work in the strip. For fixed~$D\ge1$ let~$\mathcal Y_n(D,\lambda)$ be the set of heights at the middle column~$\lfloor n/2\rfloor$ of paths with endpoints in the windows~$|P|\le D W$ on the faces, whose cost exceeds the strip minimum \emph{for their own endpoints} by at most~$\lambda Q$. Include all visits to the column. We need a covering number independent of how fine the cover is, in a limit of small slack and large length.

\begin{lemma}\label{a:net}
For every~$\delta>0$ there is an integer~$K_0=K_0(D,\delta)$ such that for every~$r>0$, all sufficiently large~$n$ and sufficiently small~$\lambda\ge0$, with probability at least~$1-\delta$, the set~$\mathcal Y_n(D,\lambda)$ is covered by~$K_0$ intervals of length~$r W$.
\end{lemma}

\begin{figure}[tb]
\centering
\begin{tikzpicture}[x=1.03cm,y=.94cm,font=\small]
 \foreach \a/\b in {1.5/2.4,9.6/10.5}{
  \fill[window] (\a,-1.45) rectangle (\b,1.45);
  \draw[trace] (\a,-1.45)--(\a,1.45) (\b,-1.45)--(\b,1.45);}
 \draw[guide] (0,-1.45)--(0,1.45) (12,-1.45)--(12,1.45);
 \draw[guide,densely dotted] (6,-1.45)--(6,1.45);
 \draw[guide,thin] (3,-1.6)--(3,-1.78)--(9,-1.78)--(9,-1.6);
 \node[below] at (6,-1.78) {independent middle half};
 \draw[pathA] (0,-1.18)--(.45,-1.12)--(.85,-.7)--(1.43,-.86)--(1.95,-.34)--(2.35,.04)--(2.77,.12)--(3.38,.83)--(3.9,.65)--(4.7,1.14)--(5.15,.85)--(5.58,.89)--(6,1.12)--(6.6,.79)--(7.21,1)--(7.78,.53)--(8.61,.71)--(9.37,.33)--(10.03,.22)--(10.4,.74)--(11,.68)--
… [5373 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:12:50</summary>

````text
<current_time_reminder>It is 2026-12-13 09:12:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:12:54*

````text
exec
await eval(load("b"))("wc -l src/*.tex | tail; rg 'diameter|heights' ../review/errata.md || true")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

   137 src/pin.tex
   183 src/profiles.tex
   167 src/rate.tex
   153 src/separate.tex
   196 src/stability.tex
   113 src/trials.tex
   172 src/upper.tex
   105 src/windows.tex
    98 src/zero.tex
  3361 total
2. Ties v1 line 141, upper connection in any strip for arbitrary two opposite heights requires s≥2 (when s=1 and vertical face edges omitted, distinct heights are disconnected). Used only at large s. State s≥2 explicitly. Other uses involving prescribed costs at s bounded check this.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:12:54</summary>

````text
<current_time_reminder>It is 2026-12-13 09:12:54 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:12:57 UTC

The small-interval proof now spells out what can be conditioned on before changing the weights. This matters when the endpoint prices themselves are random. I’ve also added a figure showing how two paths with different middle visits can be tested using a shared pair of vertices in the outer strips.

*Tool call — 2026-12-13 09:13:45*

````text
exec
await eval(load("tx"))("stability",String.raw`
\subsection{Two disjoint paths confined together}

\begin{proposition}\label{a:twin}
For integers~$m$ sufficiently large and~$n\ge C m^2$, consider strip crossings with
\begin{equation*}
 |P(a)|,|P(b)|\le m^\gamma W_n\,,\qquad A(\pi)\le m^\gamma Q_n
\end{equation*}
with~$\gamma=\eta/10$. The probability that two such crossings are edge-disjoint and satisfy
\begin{equation}\label{a:close}
 \diam\big(S_i(\pi)\cup S_i(\pi')\big)
         \le m^{-2} W_n\qquad(0\le i\le n)
\end{equation}
is at most~$C\exp(-c m^c)$.
\end{proposition}

The closeness requirement involves the two paths jointly. The next comparison preserves such restrictions when we give the two paths independent fields.

\begin{lemma}\label{a:decouple}
Consider any deterministic collection of ordered pairs of edge-disjoint finite paths. The probability that some pair has both costs below given thresholds in a common independent edge environment is at most the probability of the same event with the two costs taken in independent environments. The thresholds can depend on the pair, and weak inequalities are permitted.
\end{lemma}

\begin{proof}
First take finitely many pairs. Separate the two copies of each edge weight one edge at a time. Given all the other variables, each pair uses the current edge in at most one path. The union event is therefore an event in the first copy or an event in the second copy, each a lower interval, allowing empty and full intervals. With a common variable the union probability is the larger of the two probabilities, which is at most the union probability with independent variables. This proves each step. An increasing exhaustion proves the countable case.
\end{proof}

\begin{proof}[Proof of Proposition~\ref{a:twin}]
The disjointness, endpoints and location condition~\eqref{a:close} specify a deterministic collection of pairs, and the reduced cost conditions are thresholds for the two path costs. By Lemma~\ref{a:decouple} it suffices to bound the probability in two independent environments. There we can also drop the disjointness constraint.

Cut both paths in the same~$m$ strips as in Lemma~\ref{k:variation}, with~$l=\lfloor n/m\rfloor$ and~$l_j\in\{l,l+1\}$. Use superscripts for the paths. Outside probability~$C e^{-c m}$ their two arrays of heights in units~$W_l$ satisfy~\eqref{k:var}. In particular the first array has at most~$\exp(C_3 m)$ possibilities, with a fixed~$C_3$. Indeed its initial entry has polynomially many choices, and one can sum the exponential of minus the sum of absolute increments, multiplying afterwards by~$e^{B_0 m}$. On at least~$9m/10$ indices of any such first array,
\begin{equation}\label{a:good}
 |h_j^1-h_{j-1}^1|\le 10 B_0\,.
\end{equation}
For these indices take on each path the crossing from its last visit to the left column of the short strip before its first visit to the right column, up to that first visit to the right. All four endpoints belong to the windows of some fixed parameter~$D_0$ at length~$l_j$ about the line~$P=h_{j-1}^1 W_l$. This uses~\eqref{a:close} at the two bounding columns, including for different visits by a single path, and~$m^{-2}W\le 2W_l/m$ by~\eqref{w:growth}. The two crossings also have middle visits within~$2W_l/m$ of one another.

We check that on most of these indices both crossings are nearly optimal within their own short strips. In each of the two full-length strips the reduced cost of every crossing from the allowed initial window is at least~$-C m^\gamma Q$ except with probability~$C e^{-c m^\gamma}$, by Corollary~\ref{d:many} and covering the window. On this event the sum of the excesses of the chosen short crossings over their respective strip minima for their own endpoints is at most~$C' m^\gamma Q$ on either path. Indeed the crossing pieces are disjoint in the traversal order. Replace all of them simultaneously by cheaper strip crossings, leaving all other parts unchanged. This gives a walk in the original strip, and the same lower bound applies by erasing loops. Linear reductions telescope. Consequently on at least~$m/2$ indices satisfying~\eqref{a:good} both excesses are at most
\begin{equation*}
 C_4 m^{\gamma-1} Q\le C_5 m^{\gamma-1/2} Q_{l_j}
\end{equation*}
by choosing~$C_4$ large enough.

For a fixed first array these requirements imply on each of those indices the event in Corollary~\ref{a:ind} with~$D_0$, $\lambda=C_5 m^{\gamma-1/2}$ and~$r=2/m$. Denote by~$p_m$ the supremum of its probabilities for lengths at least~$\lfloor n/m\rfloor$ with~$n\ge C m^2$, over the stated directions and reference lines. Then~$p_m\to0$. These events are defined using only the two independent short strips at that index, so they are independent across indices. They refer to existence of suitable crossings, and independence is used before any paths are selected. Thus, besides the exceptions already stated, the probability of interest is bounded by
\begin{equation*}
 \exp(C_3 m)\,2^m\,p_m^{m/2}\le e^{-m}
\end{equation*}
for all sufficiently large~$m$.
\end{proof}

\begin{proof}[Completion of Theorem~\ref{a:main}]
Write~$\theta=\epsilon+n^{-1}$. Fix~$[u,v]\subset(0,1)$ as in the theorem. Take~$m$ comparable to~$\theta^{-\kappa}$ for a sufficiently small fixed~$\kappa>0$. We need only treat small~$\theta$. Extract from each path the crossing of the band from~$\lceil un\rceil$ to~$\lfloor vn\rfloor$ by taking the last visit to the left column before the first visit to the right column. Write~$s\asymp n$ for the band length. We have~$s\ge C m^2$ for small~$\kappa$.

Except with probability~$C\exp(-c m^c)$, all the extracted crossings have reduced cost at most~$m^\gamma Q_s$ and both endpoints satisfy~$|P|\le m^\gamma W_s$. Indeed use~\eqref{g:compact}, comparison with a pair minimizing~$f$, and Lemma~\ref{a:control} with~$H$ a sufficiently small fixed multiple of~$m^\gamma$. Moreover, apply~\eqref{a:diam} on this same interval. Outside probability~$C\theta^{c_1}$ this gives~\eqref{a:close} in t
… [2417 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.8 seconds
Output:


shape: 82 environments, 0 over word cap, 0 over reference cap, 0 over target
src/00.tex:26:process-words:draft
src/front.tex:2:process-words:draft
vocabulary: 2 hit(s) in 24 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

test words 39951 lines 3449 labels 372
unused 99 a:all, a:count, a:margin, a:sec, a:sparse, b:D, b:heavysec, basics, c:J, c:contact, c:integration, c:move, c:regular, c:top, d:all, d:fast, d:flat, d:gain, d:mean, d:price, d:red, d:region, d:sec, d:span, d:tangent, f:extremes, f:firstwidth, f:flat, f:rate, f:select, f:widths, g:H, g:below, g:dual, g:profiles, g:rough, g:shape, intro, k:cover, k:many, k:mom, k:product, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, n:projection, n:scale, n:soft, n:support, p:concl, p:mean, p:pinchange, q:natural, q:steps, r:finite, r:one, r:rate, s:band, s:cone, s:loss, s:lossdef, s:orient, s:pin, s:switch, th:bm, th:coll, th:main, th:tails, th:wander, u:Z, u:adapt, u:avg, u:bal, u:cell, u:central, u:comp, u:cov, u:dd, u:gradmu, u:grow, u:large, u:pen, u:record, u:
unused source 11 AB, ABG, ABI, AD, Ale, DCTT, DEP, Mar, RSZZ, vBK, zhang
Output written on test.pdf (89 pages, 844741 bytes).
Pages:           89
File size:       844741 bytes

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:13:49</summary>

````text
<current_time_reminder>It is 2026-12-13 09:13:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:13:53*

````text
exec
await eval(load("b"))("rg 'fig:pairs|g:root|a:decouple' out/test.aux")
text(load("xrefbook"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\newlabel{g:root}{{19.3}{74}{}{proposition.375}{}}
\newlabel{g:rootinc}{{19.15}{75}{}{equation.381}{}}
\newlabel{fig:pairs}{{4}{85}{A pair charged by both paths. If the two middle visits are far apart, the common pair~$(x,y)$ is exceptional for the problem from~$x$ to~$y$. We can condition on both covers before estimating the mass of exceptional pairs.\relax }{figure.caption.422}{}}
\newlabel{a:decouple}{{21.9}{86}{}{proposition.427}{}}

async (name='test',out='test')=>await eval(load('b'))("python3 /home/scott/.codex/skills/cross-section-consistency/scripts/cross_refs.py out/"+name+".tex --aux out/"+name+".aux --unit section --statement-envs maintheorem --out out/xref-"+out+"; head out/xref-"+out+"/cycles.tsv; head -3 out/xref-"+out+"/citations.tsv; cp out/"+name+".json out/xref-"+out+"/spans.json")
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:13:53</summary>

````text
<current_time_reminder>It is 2026-12-13 09:13:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:13:55*

````text
exec
await eval(load("bv"))([85,73,79],853)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.9 seconds
Output:




````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:13:56</summary>

````text
<current_time_reminder>It is 2026-12-13 09:13:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:14:02*

````text
exec
await eval(load("te"))("stability",s=>s.replace('(6.2,-.92)--(6.2,.9)','(6,-.90)--(6,1.10)').replace('then take~$r$ small, ~$n$', 'then take~$r$ small,~$n$'))
await eval(load("xrefbook"))("test","pre2")
await eval(load("b"))("wc -l out/xref-pre2/{cycles,citations}.tsv; sed -n '1,160p' ../../response.tex | tail -111",2659)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


cross_refs: 432 cross-unit citations (257 in proofs) over 93 unit pairs; 3 range citation(s); 0 candidate cycle(s) in 0 component(s); 0 undefined, 0 duplicate label(s), 0 missing input(s); 372 labels; aux read; tables in out/xref-pre2
cycle	length	cycle_path	units	crosses_units	edge_contexts
id	citing_unit	citing_file	citing_line	context	citing_statement	command	cited_label	cited_kind	cited_where	cited_owner	cited_unit	cited_file	cited_line	printed	range
C1	basics	test.tex	210	env:document		eqref	U	equation	text		intro	test.tex	105	U	
C2	basics	test.tex	277	env:document		eqref	U	equation	text		intro	test.tex	105	U	

    1 out/xref-pre2/cycles.tsv
  433 out/xref-pre2/citations.tsv
  434 total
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
In particular,~$|t_q|\le1$ for large~$n$. The one-sided choice will suffice even on the diagonals.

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
The path may backtrack in each strip. It crosses the joining columns exactly onc
… [4076 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:14:02</summary>

````text
<current_time_reminder>It is 2026-12-13 09:14:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:14:08*

````text
exec
await eval(load("b"))("nl -ba ../../response.tex | sed -n '160,430p'",6246)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

   160	\begin{equation}\label{constant}
   161	 \mathcal R(1)=\frac{\E\Delta_d^2-\E\Delta^2}{2d}.
   162	\end{equation}
   163	By~\eqref{crude} the integral over~$|c|>n^4/2$ in~\eqref{resp} is bounded in absolute value by~$C_D n^{-D}$ for any fixed~$D>0$, also with the absolute value inside.
   164	
   165	\subsection{Propagation with a displaced lower class}
   166	
   167	Use the common reference tilt~$p$ and write~$\delta=q-p$. In layer~$i$ set
   168	\[
   169	 K_i(y,z)=d_L^{(i)}(y,z)-Lh(p)-p(z-y),\qquad 0\le i<m .
   170	\]
   171	Start two arrays~$D_0^J(y)=f_J(y)+\delta y$ on~$I_J$, $+\infty$ elsewhere, for~$J=A,B$. Propagate them forward and a terminal array backward by
   172	\begin{align}
   173	 D_{i+1}^J(z)&=\min_y\{D_i^J(y)+K_i(y,z)\},\label{D}\\
   174	 H_m(y)&=-\delta y,\qquad H_i(y)=\min_z\{K_i(y,z)+H_{i+1}(z)\}.\label{H}
   175	\end{align}
   176	In particular
   177	\begin{equation}\label{level}
   178	 \min_y(D_i^J(y)+H_i(y))=U_J-Nh(p).
   179	\end{equation}
   180	All arrays after a positive propagation distance are finite. The same growth comparisons as for~\eqref{crude} justify attainment and integrability here. For example, an unbounded intermediate height would have to be reached by a path with linearly growing cost after subtraction of the tilt, whereas the remaining tilted costs are bounded below up to a logarithm in the starting height almost surely. The same argument applies when the intermediate height is shifted by at most~$d$.
   181	
   182	For a new lag~$b$ put
   183	\[
   184	 C_i(y;b)=\min(D_i^A(y),D_i^B(y)+b),\qquad
   185	 \alpha_i(y;b)=\one_{\{D_i^A(y)<D_i^B(y)+b\}} .
   186	\]
   187	At~$i=0$ we set~$\alpha_0$ on missing sites so that its ones are exactly the heights at most~$\lfloor(\max I_A+\min I_B)/2\rfloor$. At all later columns the ones form a lower interval, allowing the empty or full interval. Indeed $K_i$ is Monge. Two strip paths with reversed endpoint order meet, so exchanging tails cannot raise the sum of their optimal costs. This gives
   188	\[
   189	 K_i(y,z)+K_i(y',z')\le K_i(y,z')+K_i(y',z)
   190	    \qquad(y<y',\ z<z').
   191	\]
   192	The same inequality holds after composition by minimization over intermediate heights, by ordering the two intermediate heights at each step. Minimizing from the ordered sets gives that~$D_i^A-D_i^B$ is nondecreasing. Write~$z_i(b)$ for the last height with label one, using~$\pm\infty$ as appropriate.
   193	
   194	Define the random values
   195	\begin{equation}\label{seamcost}
   196	 P_i(b)=\min_y\{C_i(y;b)+H_i(y-d\alpha_i(y;b))\}.
   197	\end{equation}
   198	To compare consecutive values we change the environment of just layer~$i$. In its own coordinates, let~$(u,v)$ be the midpoint of an edge. For a finite cutoff~$z=z_i(b)$ translate all the old edges with~$v-tu\le z+1/2$ down by~$d$. Keep the other edges in place and fill the gap with independent new weights. Use one auxiliary independent field for al
… [20322 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:14:08</summary>

````text
<current_time_reminder>It is 2026-12-13 09:14:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:14:12*

````text
exec
await eval(load("b"))("nl -ba ../../profiles.tex | sed -n '303,493p'",4560)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

   303	\]
   304	On the grid~$\GG=W^{-1}\Z$, set
   305	\begin{equation}\label{K}
   306	 \LK(Y)=Q^{-1}\big(d_n(0,y)-n h(p)-p y\big),
   307	      \qquad y=[nt]+WY.
   308	\end{equation}
   309	The processes in the following functionals are always independent of~$\LK$. For~$L\in[1,\infty]$ define
   310	\[
   311	 J_L(x,B)=-\E\min_{Y\in\GG,\ |Y|\le L}
   312	         \{\LK(Y)-xY+B(Y)\}.
   313	\]
   314	
   315	
   316	\begin{lemma}\label{local}
   317	Consider~$B=B_{n,t,x}$ or~$B=\sigma\Bw$ for~$\sigma\in[c_*,C_*]$. For any~$|a|\le2$, write~$V(Y)=\LK(Y)-aY+B(Y)$. For~$n$ sufficiently large, $r<\infty$, $r\ge1$ and~$L\ge1$,
   318	\begin{align}
   319	 \|\LK(0)\|_{L^r}+\left\|\min_{\GG\cap[-L,L]}V\right\|_{L^r}
   320	    &\le C_r,\label{V}\\
   321	 \left\|\min_{\GG\cap[-L,L]}V-\min_{\GG}V\right\|_{L^r}
   322	 +\PP\big(\text{some minimizer lies outside }[-L,L]\big)
   323	    &\le C_r e^{-c_r L^\omega}.\label{V2}
   324	\end{align}
   325	The same holds for any centered process starting at zero satisfying~\eqref{holder} with fixed constants.
   326	\end{lemma}
   327	
   328	\begin{proof}
   329	The first term follows by~\eqref{point}, \eqref{strip}, and prescribed path moments on exceptions. We give bounds on~$A\le |Y|\le2A$, with~$A$ larger than a fixed constant. When~$A u_n\le c_0$, the reduced norm in~\eqref{K} divided by~$Q$ is at least~$c_1 E_n(A)/Q\ge c_2 A^{p_0}$ throughout the annulus. By Lemma~\ref{cells} with small~$\eta$ and~$v=A^\gamma$, $2\gamma+1/2<p_0$, with probability at least~$1-C e^{-c_3 A^\omega}$ we have
   330	\[
   331	  \inf_{A\le |Y|\le2A} V(Y)\ge c_4 A^{p_0}.
   332	\]
   333	Here we used~\eqref{holder} to control~$\sup |B|$, and~$p_0>1$. The negative part of the infimum has~$L^{2r}$ norm at most~$C_r (1+A)^{C_r}$. For example, integrate the estimate of Lemma~\ref{cells} for~$v$ from~$1+C\log(2+A)$ to~$n$. The term~$e^{-c_1 n^\omega}$ contributes a bounded amount. On the final exception use~$d_n\ge0$, giving a deterministic polynomial bound in~$n$ on the negative part of~$\inf\LK$. Use~\eqref{holder} separately for~$B$.
   334	
   335	If~$A u_n>c_0$, the displacement length is comparable to~$A W$, and its direction stays away from~$(1,t)$, so the reduced norm divided by~$Q$ is at least~$c_5 A Q$. The ordinary free lower bound, a union over~$O(A W)$ choices, and~\eqref{holder} give~$\inf V\ge c_6 A Q$ outside probability~$C e^{-c_7 A^\omega}$ for large~$n$. The crude negative bound in this case has norm at most~$C_r A Q$. To use it for the tail estimate one can retain the stronger exceptional probability~$C e^{-c_8(AQ)^\omega}$ here, by the very same bounds.
   336	
   337	In the moderate range we must also control the upper tail of~$\LK(0)$ at~$c_4 A^{p_0}$. Its probability is bounded by~$C e^{-c_9 A^\omega}$ from~\eqref{point} and~\eqref{strip} since~$A\le C n$. In the remote range the analogous bound at~$c_6 A Q$ follows as well. If~$A W\le C_0 n$ use the same estimate
… [12526 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:14:12</summary>

````text
<current_time_reminder>It is 2026-12-13 09:14:12 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 09:14:25</summary>

**Auditing the proof structure**

</details>

*Tool call — 2026-12-13 09:14:27*

````text
exec
await eval(load("b"))("for t in layers portal marks gates exchange encounters channels; do echo $t; rg -n -F -e 'iota' -e 't_q' -e 'inward' -e 't_p' -e 'le1$' ../../$t.tex |head -9; done",1888)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2383)
Total output lines: 41

layers
55:The thresholds are for ordinary and oriented bond percolation. Write~$\mu$ for the time constant, set~$g(t)=\mu(1,t)$, fix~$|t|\le1$, and use
96:\item All minimum costs between cuts in the square at scaled time separation at least~$1/B$ are bounded in absolute value by the random constant. Changing either of the transverse endpoint coordinates by at most~$v\le1$, keeping the times and remaining in the square, changes the minimum by at most
101:\item Every walk between these cuts with endpoints in the square and scaled cost at most~$B$ has all transverse coordinates bounded by~$C_B(\omega)$. Any two visits separated in time by at most~$v\le1$ in scaled coordinates differ transversely by at most~$C_B(\omega)(v+L/r)^\alpha$. Each of its subwalks has scaled cost bounded in absolute value by~$C_B(\omega)$.
326:By~\eqref{rat} this is at most~$C_B(1+Z)^{C_B} W(v+L/r)^\rho$ when~$0\le v\le1$. This proves the walk estimates.
381:Take~$N\le 3 n^{1.01}$ divisible by~$L$ and~$q=g'(t')$ with~$|t'|\le1$. Write~$P',\ell',Q_s',W_s'$ for the analogous data at~$t'$. In any interval of whole layers in~$[0,N]$ consider walks from a prescribed site at its initial cut to any height at its terminal cut. Minimize cost minus~$\ell'$ of the displacement. Faces at~$0,N$ are interpreted as cuts on the appropriate sides. This is equivalent to using terminal price~$-q y$ at height~$y$ with a common constant at a given start.
398:If~$q=p+x/Q_n$ with~$|x|\le1$ and~$|t'|\le1$, we can use the unprimed form of~\eqref{globalest} for every portion of length~$s\le n$. In fact~$|t'-t|\le C u_n$ as in~\cite[Section~3]{resp}, and~$u_n\le u_s$ by~\eqref{rat}. The mass comparison for adjacent intervals then gives~$Q_s'\asymp Q_s$ as in that same argument. The displacement bound follows by adding~$s|t'-t|$. The difference of the two linear forms on the displacement is bounded by
portal
51:The thresholds are for ordinary and oriented bond percolation. Write~$\mu$ for the time constant, set~$g(t)=\mu(1,t)$, fix~$|t|\le1$, and put
marks
64:The thresholds are for ordinary and oriented bond percolation. Write~$T$ for passage time, $\mu$ for the time constant and $g(t)=\mu(1,t)$. We use strict convexity and differentiability from~\cite{use}. Given~$|t|\le1$ let
67: \qquad t_p=t.
69:Thus $h'(p)=-t_p$. For $s\ge1$ put
88: q=p+x/Q,\qquad 0\le \iota x\le1,\qquad
89: \iota=\begin{cases}-1 & p\ge0,\\1 & p<0.\end{cases}
91:In particular,~$|t_q|\le1$ for large~$n$. The one-sided choice will suffice even on the diagonals.
125:for real functions~$\phi$ with $|\phi|\le1$ and $\Lip(\phi)\le1$. This integral is absolutely convergent, as checked below.
245:As in~\cite{layers}, a polylogarithmic factor is at most~$C(\log n)^C$, and an event holds with overwhelming probability if its complement has probability~$O_D(n^{-D})$ for each~$D>0$ with no change to the event. In this s
… [4701 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:14:27</summary>

````text
<current_time_reminder>It is 2026-12-13 09:14:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:14:51*

````text
exec
await eval(load("bf"))("notes/geometry.md",`09:14. Integrated Parts II–IV. d:units, d:tangent A physical (always forward), ϛ=varsigma=dg', exponents \`p_0,p_1\`, β0≥ρ=.1, β1<.5. d:amp stronger one cell all walks any endpoints any lengths, v≥1, w.p. 1−Ce^-cv, all walks starting anywhere in m,W_m have ≥c|P(z)|/Q_m+c z1^- Q_m/m−C (v+z1^+/m) Q_m. d:span (Portal correction), d:fast (denominator Q_{s/k}), d:positive. g:shape K(l,w)=l e_t(w/l), E_s(B)=s dd_t(Bu_s), g:lip. g:cost proves all free + opposite strip D, simultaneous 8s×R, s..4s, lower (1−ε)K−C(Z+log H)^C Q_s all slopes and upper (1+ε)K+same when |w|≤u_* l. H=2+(|Y(x)|+|Y(y)|)/W_s, g:H. g:strip d−T uniform stretched exponential, g:compact sup, g:trial elementary negative, g:root uniform g:hits tilted and pinned (ordinary strip or full plane) all visits simultaneously [s,min(2s,N)] with C exp(−c B^ω) for B W_s. g:flat, g:dual defines h, g:rough + g:holder all slopes ordinary. k:positive short interval free exponential positive via g:holder so no soft needed; k:sum,k:prod,k:mass,k:product (2 covers), k:variation+k:typ lengths [s/(2m),2s/m]. New matching disjoint construction to do notes/fan.md. a:main small and near, a:control stronger any walk with endpoints time somewhere [0,n] and |P|≤H W_n and A≤H Q_n: all visits 0..n in |P|≤C H W, subwalk A≤CHQ, mod C H M^−ρ W; exception e^-cH. a:ratio η≤1−2β1 and γ=η/10 for a:compare and twin only. a:box uniform cheap. a:compare conditional allows restricted substitutions if a:box and k:var, see after proof for layering. a:separate conditional on same control, a:net plus a:ind via product, a:twin, a:margin. 
All originally |t|≤1 extend to bounded charts. Simplification: full two-sided q=p+x/Q for |x|≤1 (possibly t_q beyond diagonal) now use |t_q|≤5/4 always and allow intermediate t' up to 3/2. All estimates conditional on larger slope interval. Shape proof use symmetric h second difference and smoothness across p=0; at outer positive endpoint use reciprocity. Can also work |t|≤5/4 as base throughout. 89pp compiled cleanly scratch b7 excludes front road and part marks. xref-pre2 zero cycles and missing, 372 labels, 432 cross-cites, 257 in proofs. Raster sample incl diagram. Page references placeholders for later final. 
`)
await eval(load("bf"))("notes/figures.md","Fig a:pairs viewed at p85 test 853, tweaked dimension arrow to center exactly on column 6. Check final.",">>")
await eval(load("b"))("cat layout; cat src/front.tex; cat ../response-check.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:



front
# Results and proof
intro
road
# Competition in a strip
basic
contact
rate
change
# Fluctuations before curvature
upper
trials
balance
firstsmooth
orient
separate
pin
flatness
windows
negative
zero
natural
# Geometry at the fluctuation scale
doubling
profiles
crossings
stability
# From two groups of starts to curvature
response
smoothing
# The first common cut
identity
layers
approach
encounters
marks
channels
match
exchange
# Consequences
deviations
paths
collision
brownian
# Other hypotheses
local
moments
rays
bibliography
\title{Fluctuations and curvature in planar\\[2pt] first-passage percolation}
\author{\normalsize Research draft \enspace$\cdot$\enspace Proposed proofs for scrutiny}
\maketitle
\begin{abstract}
We study first-passage percolation with independent identically distributed edge weights on the square lattice. We propose a proof that for useful laws with an exponential moment the standard deviation of passage time over distance~$n$ is of order~$n^{1/3}$ in every direction, and that the limit shape has positive H\"older continuous curvature. The two conclusions are linked. The first step identifies the fluctuation scale through a second difference of the time constant. To determine that difference we ask how much the expected cost of an optimal path changes when two groups of starting points are moved apart. An exchange of the environments around the places where paths meet leads to a comparison with Brownian motion. We also study deviations of passage times, transverse wandering, coalescence and the effect of resampling the environment beyond a column.
\end{abstract}
\tableofcontents
2026-12-13 05:59 response v1. Self review. This is a sufficient condition, not an unconditional conclusion. 
1. P0 and Pm recomputed at base p with N h(p) correction, δ=q-p and b=c+δ d. Pm must choose at b then charge at c. Terminal error in integral ≤2δ² d; signed difference cancels in tails by U_A translation, no integrability claim on random layer differences over infinite lag. Every mark integrated over bounded lag only.
2. Product coupling at z_i uses old past only. Imposing real price functions, no absence of atoms needed. Exact invariance at common lag shift checked.
3. Layer reshaping costs m L^1/64=o(n^1/12), all directions via N^.75=o(L) approximation on O(N) ball. Q_N(t_q)≤C√(N/n)Q from doubling and support window. Averaging multiples of L chosen to telescope exactly N→N+n.
4. Sign in spacing v Gaussian derivative from V0''=-Law(Δ); translation changes tested lag; smoothing existing price on that same gap stays throughout. κ−≤C n^-a0. Gaussian fourth error d²(ε Q)^−3, total divided Q ≤C n^β ε^-3 d/W, uses d/W≤n^−.01. Post-shortening gaps stay ≥s_*. Independent price drops OK conditional on all other noises. First common value has mean zero even with correlations.
5. Pressure estimate references Profiles 3.1, 4.1/4.2 (proof uses length gain n^ζ), 5.1 and Regularity 4.1. Positive coeffic
… [279 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:14:51</summary>

````text
<current_time_reminder>It is 2026-12-13 09:14:51 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:14:58 UTC

The first four parts now compile to 89 pages, with 372 labels and no missing references or apparent dependency cycles. I’m moving to the step that turns the path estimates into curvature. The earlier results now cover a slightly larger range of slopes, so the proof can compare tilts on both sides of the diagonal.

*Tool call — 2026-12-13 09:15:01*

````text
exec
await eval(load("b"))("rg -n 'gap|funnel|process' /home/scott/.codex/skills/exposition-standards/references -g'*.md' | head -15; rg 'label\\{h:|label\\{j:' src")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

/home/scott/.codex/skills/exposition-standards/references/detail-and-exemplar.md:73:([L14](../../enslopify/references/lessons-learned.md#l14).) In campaign B a revision and its reviews missed gaps in the
/home/scott/.codex/skills/exposition-standards/references/style-rules.md:84:- **Routes L and LS: no Lean names, Lean syntax, declarations, "formalized", file paths or process words in the TeX,
/home/scott/.codex/skills/exposition-standards/references/style-rules.md:95:- **Route S:** the same gate with the source manuscript's nicknames and process words as the pattern list.
/home/scott/.codex/skills/exposition-standards/references/automatic-checks.md:11:| vocabulary (the trace gate) | `check_vocabulary.py` | a banned word, habitual phrase, process word, file path, Lean name or source nickname; a bad exception region |
/home/scott/.codex/skills/exposition-standards/references/automatic-checks.md:45:  of `latex-math-writing`; keep it in sync), `habitual-phrasing`, `process-words`, `file-paths`, `lean-names`. Add the
/home/scott/.codex/skills/exposition-standards/references/automatic-checks.md:47:  words of the terminology table, the names of the models and tools in the process record.
/home/scott/.codex/skills/exposition-standards/references/automatic-checks.md:49:  lists and the namespaces do it. **Route S variant:** add the source manuscript's nicknames and process words as
/home/scott/.codex/skills/exposition-standards/references/automatic-checks.md:51:- **Allowed phrases** (`allow.txt`) drop a hit that lies inside them, such as "spectral gap" or "lens space". Each
/home/scott/.codex/skills/exposition-standards/references/automatic-checks.md:53:  (who, when). Some listed words are terms of art in some fields (a gap in a spectrum, a bridge of a graph, a
/home/scott/.codex/skills/exposition-standards/references/automatic-checks.md:59:  process words) are exempt; Lean names and banned words are not. A region fails the check if it is unterminated,
/home/scott/.codex/skills/exposition-standards/references/terminology.md:10:The banned-word list forbids words for schedules, budgets, clocks, gates, certificates, ledgers, bridges and gaps

1
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:15:02</summary>

````text
<current_time_reminder>It is 2026-12-13 09:15:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:16:06*

````text
exec
await eval(load("tx"))("response",String.raw`\section{The response to separating two groups of starts}\label{h:sec}

We return to the integrated comparison of Section~\ref{contacts}. A constant test in the lag variable told us how fast the variance could grow when two points were moved apart. We now insert a function of the lag and move a whole group of points at once. The result will say that, to leading order, the change in the expected minimum is the same as if we had added a single Gaussian increment to the prices of that group. We explain the deduction of the curvature estimate before proving this comparison.

\subsection{Layers and tilts}

We keep~$|t|\le1$, $p=g'(t)$ and the notation of~\eqref{d:units}, \eqref{d:tangent} and~\eqref{g:dual}. For a large integer~$k$ set
\begin{equation}\label{h:sizes}
 n=k^{20}\,,\qquad L=k^{19}\,,\qquad Q=Q_n\,,\qquad W=W_n\,,\qquad
 d=\lfloor W_L\rfloor\,.
\end{equation}
From now on~$d$ denotes this displacement. For some~$0<\zeta<1/100$ we take
\begin{equation}\label{h:long}
 N=mL\,,\qquad M=\lceil n^{1+\zeta}/L\rceil\,,\qquad M\le m<2M\,.
\end{equation}
We will use tilts on the window
\begin{equation}\label{h:window}
 q=p+x/Q\,,\qquad |x|\le1\,.
\end{equation}
We write~$Q_s(t')=R(s,t')$, $W_s(t')=Q_s(t')^2$ when the slope differs from~$t$. Uniformly for these tilts, for large~$n$,
\begin{equation}\label{h:tilts}
 |t_q-t|\le C u_n\,,\qquad
 Q_s(t_q)\asymp Q_s\quad(1\le s\le n)\,,\qquad
 Q_s(t_q)\le C\sqrt{s/n}\,Q\quad(s\ge n)\,.
\end{equation}
Indeed, by~\eqref{d:both} each of the intervals of length~$u_n$ to the right and left of~$t$ has~$\varsigma$ mass comparable to~$1/Q$. Each doubling away from~$t$ increases that mass by a factor bounded away from one by Theorem~\ref{d:doubling}. This proves the first assertion. In particular~$|t_q|\le5/4$ for large~$n$. Since~$u_n\le u_s$ for~$s\le n$, the masses of the intervals of radius~$u_s$ about~$t_q$ and~$t$ are comparable by finitely many doublings. Hence~$s\dd_{t_q}(u_s)\asymp Q_s$ for large~$s$. Convexity at zero in the scale equation gives the middle comparison, and bounded lengths follow by compactness. Use~\eqref{u:timeR} from length~$n$ onward for the last assertion.

Divide the strip of length~$N$ into~$m$ independent strips of length~$L$, called layers. Each joining column has two copies, one for each layer, with all vertical edges there omitted. Allow a directed transition of cost zero from each exit site to the entrance site at the same height in the next layer. Ordinary edges can be traversed in either direction. A \emph{cut} is a joining column, with the transition specifying where we cut a walk. We also call the exterior faces cuts. Walks between cuts use just the intervening layers. At the ends of the interval use the appropriate copies, entering on the left and exiting on the right. Omitting transitions projects a walk to an ordinary lattice walk with the same cost and displacement.

Write~$D_L^{(i)}$ for the distance across layer~$i$, $0\le i<m$. The layered profile is
\begin{equation}\label{h:layer}
 F(y)=\min_{y_0=y,\,y_1,\ldots,y_m}
 \ \sum_{i=0}^{m-1}\big(D_L^{(i)}(y_i,y_{i+1})-q(y_{i+1}-y_i)\big)\,.
\end{equation}
The cut heights are integers. The profile is stationary under integer translations of its argument. Both~$F$ and the ordinary profile~$F_{N,q}$ are bounded above at each start by a prescribed horizontal path and below by the free minimum with this tilt. The latter has a linearly growing lower bound at remote heights, outside exponentially small exceptions by~\eqref{b:tail} and~$\mv-|q|\ge c_1$. Thus minima are attained, and the profiles have moments of every order. More explicitly, for any fixed~$C_0$ the probability of an exit at vertical distance greater than~$C N+v$ from the starting height with tilted cost at most~$C_0 N+c_2 v$ is at most~$C e^{-c_3(N+v)}$, taking~$C$ large and~$c_2$ small. Use also~\eqref{b:length} for the finiteness of the set of simple candidates.

\subsection{The comparison}

Take an exponent~$a>0$, two nonempty subsets~$I_A,I_B$ of the integers in~$[-n^aW,n^aW]$ with
\begin{equation}\label{h:spacing}
 \min I_B-\max I_A\ge n^{-a}W\,,
\end{equation}
and any real prices~$f_A,f_B$ on these sets. Put
\begin{align}
 U_A&=\min_{y\in I_A}\{f_A(y)+F(y)\}\,,&
 U_B&=\min_{y\in I_B}\{f_B(y)+F(y)\}\,,\label{h:U}\\
 U_A^d&=\min_{y\in I_A}\{f_A(y)+F(y-d)\}\,,&
 \Delta&=U_A-U_B\,.\nonumber
\end{align}
Thus~$U_A^d$ uses the same prices after moving the lower group down by~$d$. For a real lag~$c$ define
\begin{equation*}
 V_0(c)=\E\min(U_A,U_B+c)\,,\qquad V_d(c)=\E\min(U_A^d,U_B+c)\,.
\end{equation*}
The expectations are at fixed length~$N$. Define the response for~$\phi:\R\to\R$ with~$|\phi|\le1$ and~$\Lip\phi\le1$ by
\begin{equation}\label{h:resp}
 \mathcal R(\phi)=\frac1d\int_\R \phi(c/Q)\big(V_0(c)-V_d(c)\big)\,\diff c\,.
\end{equation}

\begin{theorem}[Response]\label{h:response}
Under~\eqref{U} there exist~$\zeta$ as in~\eqref{h:long} and~$a,\theta>0$ such that for each~$n,t$ there is a number~$\kappa_{n,t}\in\R$ satisfying
\begin{equation}\tag{R}\label{R}
 \left|\mathcal R(\phi)-\kappa_{n,t}\E\phi(\Delta/Q)\right|\le C n^{-\theta}
\end{equation}
uniformly over the groups, prices, tests, lengths and tilts above.
\end{theorem}

The coefficient is the same for all the tilts in~\eqref{h:window}, even though the profiles can have different laws there. We will prove this theorem in the next part of the paper. In this part we assume~\eqref{R} and establish all of Theorem~\ref{th:main} from it. Neither the value nor the sign of~$\kappa_{n,t}$ needs to be assumed.

To justify the definition we can normalize~$\min f_A=\min f_B=0$. Subtracting these minima only translates the lag and the argument of~$\phi$, with matching translation in~$\Delta$. For these data
\begin{equation}\label{h:crude}
 \|U_A\|_{L^r}+\|U_A^d\|_{L^r}+\|U_B\|_{L^r}\le C_r N\qquad(1\le r<\infty)\,,
\end{equation}
using a site of price zero for upper bounds and the remote exit estimate over 
… [3256 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:16:06</summary>

````text
<current_time_reminder>It is 2026-12-13 09:16:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:16:11*

````text
exec
await eval(load("b"))("wc -l src/response.tex; cat ../review/pressure.md | tail -7")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

99 src/response.tex
- response-1,2,3 + profiles-1,2,3,4 qualitative inputs, ordinary bounds. Only need strict convexity+C1 and useful law prior. Profile citation to corridors as history only. 4-7, response regularity vs enlarged chart comparison, profiles-5:10 scale estimates rely on Intrinsic A,B, Power B + Regularity §§2-4 (Theorem A remainder not needed). R positive unique by strict convexity and d(u)~μ_v|u| at infinity. Shift reciprocal comparison at t=±1 and in [1,2] via swapping and rounding: |[s|t|]/|t|−s|<1/2 for integral s and |t|>1. r real comparisons follow d centred mass, bounded lengths compact. Shrink u_{2s} uniform gives power ratio <.5. 
- profiles-11:15 estimates adapted in situ. Coarse estimates at each dyadic scale use ordinary stretched tail and length bound. Triangle at intermediate point z on primal geodesic w.r.t. distant y forces defect μ(z)−ℓ_y(z)=O(r^.9) by supporting inequality and approximating all pairs. C1,1/4 -> support continuity at rate O(r^-.02), sums along doubled radii, inverse continuous by strict convexity. Free at endpoint local controls only needed in plane; strip at start for tilted free. Simple minimizing path cannot enter final column earlier, each site deg1. Profile simultaneous estimates fixed faces. Connecting tree height spread ∼W_s/2^j at length s/2^j: slope perturb O(u_s) except rounding, fluctuations scale ≤C 2^−.1j Q_s by slope comparison + growth; exponential union over O(2^j) edges. Uniform v exception at bounded scales direct exponential. 
- response-8:11 and esp. 12-14 use Profiles 2,3,4.2 for m≤2 n^(1+ζ)/L vs n^4 there, redo concatenation explicitly §5. L^1/64 m=O(n^(.05+ζ+.95/64))≤n^(1/12). Chord slope ≤2 uniformly as cost error o(L). Tilt averaging telescope k/M ~ n^-ζ times Q_N/Q≤C n^(ζ/2). Seam final charged lag sign computed independently, exact as given. α boundary counts harmless, product layer shift depends on past only. Assignment change integrated with φ uses c=b−δd for lower start moved down; suffix residual price −δY. 
- Gaussian movement transfers j ordered gaps with original fixed Gaussian attached to each gap, conditioned on all other old and fresh noises, kept additive original price data. Width stays in domain, gap s≥ceil n^-a0 W. Space change positive by (R) in signed integral; derivative V_0''=−Law U_A−U_B with parentheses, cancels, fourth derivative bound by sup φ''. Total n^(7β−a0)+n^(10β−.01)≤Cn^-β. Common values subtracted at end need mean zero only, not independence. 
- response-15:18 Profiles 4.1 allows any centered Hӧlder-process with fixed constants, including σ=0. Piecewise linear interpolation. Localizations on small annuli A u_n≤c and remote A W>cn: negative lower tails absorb O(n+AW) by uniform polynomial or stretched exponent at A Q. Mean negativity J(0,0) from Regularity 4.1. Gaussian derivative proof for J_σ via constant direction on [−L,L], directional RN exponent correct, maximizing location unique for each x
… [913 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:16:11</summary>

````text
<current_time_reminder>It is 2026-12-13 09:16:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:16:48*

````text
exec
await eval(load("tx"))("response",String.raw`
\subsection{Exchanging distance for Gaussian variance}\label{h:exchange}

Assume~\eqref{R} and put
\begin{equation}\label{h:beta}
 a_0=\min(a,\theta,1/200)\,,\qquad s_*=\lceil W n^{-a_0}\rceil\,,
 \qquad\beta=a_0/20\,.
\end{equation}
By~\eqref{w:growth}, $d/W\le C n^{-1/100}$, so~$d=o(s_*)$.

\begin{lemma}\label{h:kappa}
Uniformly in~$n,t$ we have~$-C n^{-a_0}\le\kappa_{n,t}\le C$.
\end{lemma}

\begin{proof}
Use two singletons of price zero separated by~$s_*+jd$, for integers~$j\ge0$. By~\eqref{h:constant}, the constant test in~\eqref{R} estimates the increment of
\begin{equation*}
 G(s)=\tfrac12\E(F(s)-F(0))^2
\end{equation*}
from~$s$ to~$s+d$ by~$d(\kappa_{n,t}+O(n^{-\theta}))$. By~\eqref{g:rootinc} and~\eqref{h:join}, $0\le G(s)\le C(s+n^{1/6})$ for~$s\le W$. Sum up to the largest grid point at most~$W$. This point differs from~$s_*$ by at least~$W/2$ for large~$n$. Use nonnegativity at the final point for the lower bound and at the initial point for the upper bound, recalling~$W\ge c n^{1/2}$.
\end{proof}

Set~$\kappa=\max(0,\kappa_{n,t})$. We may replace~$\kappa_{n,t}$ by~$\kappa$ in~\eqref{R} with error~$C n^{-a_0}$. Let~$\Bw$ be standard two-sided Brownian motion. The expected minimum against arbitrary prices is the quantity that can be compared particularly well to Brownian motion.

\begin{proposition}\label{h:gauss}
Take~$j\le n^\beta$ integer sites~$y_1<\cdots<y_j$ in~$[-n^\beta W,n^\beta W]$ with successive spacings at least~$s_*$. For arbitrary real prices~$u_i$,
\begin{multline}\label{h:minima}
 \left|\E\min_i\{u_i+F(y_i)-F(0)\}
   -\E\min_i\{u_i+\sqrt{2\kappa}\,\Bw(y_i)\}\right|\\
 \le C n^{-\beta}Q\,.
\end{multline}
This holds also for the ordinary profile~$F_{N,q}$ in place of~$F$.
\end{proposition}

\begin{proof}
For each interval between successive sites take an independent Gaussian variable of mean zero and standard deviation~$\epsilon Q$ with~$\epsilon=n^{-3\beta}$. Add it to the prices at all sites to the right of that interval. This changes either expectation by at most~$C j\epsilon Q$. During the proof the sites move and all these noises stay attached to their intervals.

\step{One move}
Shorten an interval by~$d$ by moving all sites to its left up by~$d$, provided its resulting length is at least~$s_*$. At the same time add a fresh Gaussian of mean zero and variance~$2\kappa d$ to all prices to its right. All the Gaussians are independent of the strip. To compute the change in the expectation of the minimum, condition on every existing noise except the original noise on this interval. At the new positions, the left and right groups with the conditioned prices give~$U_A,U_B$ of~\eqref{h:U}. Before the move the corresponding variables are~$U_A^d,U_B$. The common centering~$F(0)$ cancels upon taking expectations. With~$\varrho$ the density of the remaining original noise, the gain from the spatial move alone is
\begin{equation}\label{h:move}
 \int_\R\varrho(c)(V_0(c)-V_d(c))\,\diff c
   =d\kappa\,\E\varrho(\Delta)
          +O\big(d Q^{-1}\epsilon^{-2}n^{-a_0}\big)\,.
\end{equation}
Indeed the supremum norm plus the Lipschitz constant of~$Q\varrho(Q\,\cdot)$ is bounded by~$C\epsilon^{-2}$. The positions stay inside the original range.

The distributional second derivative of~$V_0$ is~$-\operatorname{Law}(\Delta)$ by the piecewise linear minimum formula. Hence~$V_0*\varrho$ has second derivative~$-\E\varrho(\,\cdot-\Delta)$ and fourth derivative bounded by~$\|\varrho''\|_\infty\le C(\epsilon Q)^{-3}$. Taking the new Gaussian increment amounts to evaluating this smooth function at a centered normal variable of variance~$2\kappa d$ instead of zero. Taylor expansion through order three and Gaussian symmetry give the change
\begin{equation}\label{h:noise}
 -d\kappa\,\E\varrho(\Delta)+O\big(d^2(\epsilon Q)^{-3}\big)\,.
\end{equation}
These computations apply to arbitrary conditioned prices, including ties in the original problem.

\step{Accumulating the increments}
The leading terms in~\eqref{h:move} and~\eqref{h:noise} cancel. Shorten every interval until its length is below~$s_*+d$. This takes at most~$2 n^\beta W/d$ moves. The total error divided by~$Q$ is at most
\begin{equation*}
 C n^\beta\big(\epsilon^{-2} n^{-a_0}+\epsilon^{-3}d/W\big)\le C n^{-\beta}\,,
\end{equation*}
using~\eqref{h:beta} and~$d/W\le C n^{-1/100}$. On the whole remaining span we can replace the profile by its value at one site with expected error at most
\begin{equation*}
 C\big(\sqrt{j(s_*+d)}+n^{1/12}\big)\le C n^{-\beta}Q
\end{equation*}
by~\eqref{g:holder} and~\eqref{h:join}. The remaining common value minus~$F(0)$ has mean zero.

The accumulated fresh Gaussian variables give independent increments with variance~$2\kappa$ times the removed length on each interval. Completing these increments for the residual lengths costs at most~$C j\sqrt{s_*+d}\le C n^{-\beta}Q$ in the expected minimum, by the triangle inequality. These increments have the law of the Brownian differences in~\eqref{h:minima}. We can subtract the value at the first site since it has mean zero. Removing the original smoothing noises proves the claim. Use~\eqref{h:join} once more to pass to the ordinary profile.
\end{proof}`)
await eval(load("checkbk"))("response")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:


shape: 4 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:16:49</summary>

````text
<current_time_reminder>It is 2026-12-13 09:16:49 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:16:53 UTC

The new section shows exactly where the Gaussian comparison enters. It puts the effect of moving the starting points beside the effect of adding a Gaussian increment to their prices. The leading terms cancel. The paper states the response estimate needed for that cancellation separately, so a reader can check the deduction before tackling its proof.

*Tool call — 2026-12-13 09:17:51*

````text
exec
await eval(load("tx"))("smoothing",String.raw`\section{Brownian boundary data and the second derivative}\label{j:sec}

The law of a profile at a large but finite distance enters the time constant by a simple concatenation. The first strip of length~$n$ produces random costs to the joining column. Independently, the remaining strip produces a random price as a function of the height there. When that price is Brownian, changing the tilt in the first strip is a shift of a Gaussian variable. This makes the expectation smooth even for discrete weights.

On~$\mathcal H=W^{-1}\Z$ define
\begin{equation}\label{j:cost}
 \mathcal K(Y)=\frac{D_n(0,z)-nh(p)-p z}{Q}\,,\qquad z=[nt]+WY\,.
\end{equation}
For an independent continuous process~$B$ with~$B(0)=0$ put
\begin{align}
 J_R(x,B)&=-\E\min_{Y\in\mathcal H,\ |Y|\le R}
           \big\{\mathcal K(Y)-xY+B(Y)\big\}\,,\qquad 1\le R\le\infty\,,\label{j:value}\\
 \mathcal H_n(x)&=\frac nQ\left(h(p)-h(p+x/Q)-\frac{t x}{Q}\right)\,.\label{j:dual}
\end{align}
Write~$J(x,B)=J_\infty(x,B)$. The function~$\mathcal H_n$ is convex, with value and derivative zero at zero. We use both the deterministic length~$N$ and the length averaged uniformly over~\eqref{h:long}. For the process
\begin{equation}\label{j:profile}
 B_q(Y)=Q^{-1}\big(F_{N,q}(WY)-F_{N,q}(0)\big)
\end{equation}
use an independent strip, also independent of the choice of~$N$. Linear interpolation is understood. We first give a bound for the error in restricting where the minimum in~\eqref{j:value} is taken.

\begin{lemma}\label{j:loc}
Let~$B=B_q$ or~$B=\sigma\Bw$ for~$0\le\sigma\le C_*$, or more generally let~$B(0)=0$ and assume the tail bound in~\eqref{g:holder} with fixed constants. Write~$V(Y)=\mathcal K(Y)-xY+B(Y)$ and~$V_R=\min_{\mathcal H\cap[-R,R]} V$. Uniformly for~$|x|\le2$, large~$n$, $1\le R<\infty$ and~$1\le r<\infty$,
\begin{align}
 \|\mathcal K(0)\|_{L^r}+\|V_R\|_{L^r}&\le C_r\,,\label{j:bound}\\
 \|V_R-V_\infty\|_{L^r}
 +\PP\big(\text{some minimizer lies outside }[-R,R]\big)
 &\le C_r e^{-c_r R^\omega}\,.\label{j:out}
\end{align}
\end{lemma}

\begin{proof}
By~\eqref{g:compact} the central cost has a uniform stretched exponential tail. By~\eqref{g:below}, for all~$Y$ simultaneously,
\begin{equation*}
 \mathcal K(Y)\ge \frac1{2Q}K(n,WY+[nt]-nt)
       -C(Z+\log(2+|Y|))^C
\end{equation*}
with such a tail for~$Z$. On~$A\le|Y|\le2A$ for~$A$ larger than a fixed constant, the first term on the right is bounded below by
\begin{equation*}
 c A\min\{A^{p_0-1},Q\}\,.
\end{equation*}
For~$A u_n\le u_0/3$ this follows from~\eqref{d:both}--\eqref{d:power} and the scale equation. For larger~$A u_n$ strict convexity gives~$K\ge c A W$. In particular the first term exceeds~$8A$ for~$A,n$ sufficiently large. The supremum of~$|B|/\sqrt A$ on this annulus has a uniform stretched exponential tail by~\eqref{g:holder}. Thus there is probability at most~$C e^{-c A^\omega}$ that the infimum of~$V$ there is below~$2A$ or that~$\mathcal K(0)\ge2A$. The negative part of this infimum has~$L^{2r}$ norm at most~$C_r(1+A)$ by the same estimates, dropping the nonnegative shape term. The bounded central region is controlled directly. Sum over dyadic annuli, using Cauchy--Schwarz on the exceptional events, to get~\eqref{j:bound}--\eqref{j:out} and existence of the global minimum.
\end{proof}

\subsection{The cost at one joining column}

In this subsection we may take any large integer~$n$ and integer~$n\le N\le 2n^4$, using the same definitions of~$Q,W,p,q$. Put~$m_s(q)=\E F_{s,q}(0)$ for deterministic lengths. By~\eqref{g:flat},
\begin{equation}\label{j:mean}
 |m_s(q)-s h(q)|\le C Q_s(t_q)\,.
\end{equation}

\begin{lemma}\label{j:join}
For a length~$n$ strip followed by an independent length~$N$ strip, put
\begin{equation*}
 V_N^*=\min_z\big\{D_n(0,z)-q z+F_{N,q}(z)\big\}\,.
\end{equation*}
At every such deterministic~$N$,
\begin{equation}\label{j:single}
 m_{n+N}(q)\le \E V_N^*\le m_{n+N}(q)+ C n^{1/16}\,.
\end{equation}
\end{lemma}

\begin{proof}
The full strip permits additional paths, proving the first inequality. Use a minimizing ordinary path in the full strip, of tilt~$q$. By Proposition~\ref{g:root} its height at first hit of column~$n$ differs from~$nt_q$ by at most~$n/8$, and its endpoint is within~$(n+N)/8$ of~$(n+N)t_q$, outside probability~$C e^{-c n^\omega}$. Indeed~$W_s(t_q)/s$ tends to zero at a power rate. The two chord slopes are bounded. Compare the costs of both pieces from below by their free costs, and then use Lemma~\ref{g:strip} simultaneously for all these possible endpoints. The total price of the strip constraints is at most~$C n^{1/16}$ except with a stretched exponentially small probability. On the exceptions compare with the full minimum from below and test~$z=0$ from above, using~\eqref{g:flat} and prescribed path moments.
\end{proof}

Let~$b$ be a positive integer dividing~$n$, $M b\ge n$ and~$M b\le n^4$. Take~$N$ uniform on~$\{mb:M\le m<2M\}$. This includes both~\eqref{h:long} and the choice~$b=1$, $M=n^4$. We have
\begin{equation}\label{j:match}
 |\mathcal H_n(x)-J(x,B_q)|\le C\big((n/(M b))^{1/2}+n^{-1/8}\big)
 \qquad(|x|\le1)\,.
\end{equation}
Indeed, with~$j_*=n/b$, telescoping gives
\begin{align*}
 \E_N[m_{n+N}(q)-m_N(q)]
 &=\frac1M\sum_{j=0}^{j_*-1}
       \big(m_{(2M+j)b}(q)-m_{(M+j)b}(q)\big)\\
 &=nh(q)+O\big((j_*/M)\sqrt{M b/n}\,Q\big)
\end{align*}
by~\eqref{j:mean} and~\eqref{h:tilts}. On the other hand subtracting~$F_{N,q}([nt])$ inside the minimum and using stationarity gives
\begin{equation*}
 \E[V_N^*-F_{N,q}([nt])]=nh(p)-x[nt]/Q-Q J(x,B_q)\,.
\end{equation*}
Combine these identities with~\eqref{j:single} and divide by~$Q\ge c n^{1/4}$. Rounding contributes at most~$C/Q^2$. This proves~\eqref{j:match}. Averaging the length avoids any assumption about the existence of an infinite-strip limit.

\subsection{A common Brownian comparison}

\begin{proposition}\label{j:BM}
Assume~\eqref{R} and return to the lengths~\eqref{h:sizes}--\eqref{h:long}. For some~$\chi>0$ unifor
… [1958 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:17:51</summary>

````text
<current_time_reminder>It is 2026-12-13 09:17:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:17:57*

````text
exec
await eval(load("b"))("rg 'mathcal H' src |head -18; sed -n '145,170p' src/response.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

src/change.tex:Let~$y$ be the first subsequent vertex at distance~$\ell$ from~$x$ and put~$z=y-x$. Translate the chord~$[x,y]$ horizontally by an integer of absolute value at most~$2h+3$ so that the resulting tube of radius~$h$ stays strictly inside the strip. This is possible since~$N\ge4R$. Denote the translated endpoints by~$\bar x,\bar y$, the translated tube by~$\mathcal H$, and its internal edges by~$A$. They are contained in~$B_x$. Redraw the weights internal to~$B_x$, using primes for the new field. Let~$S$ be as in Proposition~\ref{r:onevstwo}. We choose~$K_0$ and then~$M$ sufficiently large, independently of~$b,h,R$.
src/change.tex:Consider any new route satisfying~\eqref{d:threshold}. On a subwalk avoiding~$A$ we can go back to the old field with an increase of at most~$(C_0+1)h$. Indeed between first and last visits to~$B_x$ the new lower test~$\mathcal D_x^{\setminus A}$ and the old upper test~$\mathcal U_x$ give exactly this comparison, using loop erasure if needed. The increase is zero if there is no visit. Thus the route must hit~$\mathcal H$ for large~$M$, since otherwise its old cost would be less than~$U$.
src/change.tex:Let~$v_1,v_2$ be the first and last visits to~$\mathcal H$. Apply the comparison on the portions before and after those visits. Join~$v_1,v_2$ in the old field at cost at most~$\mu(v_2-v_1)+C_0 h$. Since the resulting old route costs at least~$U$, the new middle portion has cost at most
src/change.tex:For any visit to~$\mathcal H$ on such a route the time~$t$ including the starting offer satisfies, at its vertex~$v$,
src/smoothing.tex:On~$\mathcal H=W^{-1}\Z$ define
src/smoothing.tex: J_R(x,B)&=-\E\min_{Y\in\mathcal H,\ |Y|\le R}
src/smoothing.tex: \mathcal H_n(x)&=\frac nQ\left(h(p)-h(p+x/Q)-\frac{t x}{Q}\right)\,.\label{j:dual}
src/smoothing.tex:Write~$J(x,B)=J_\infty(x,B)$. The function~$\mathcal H_n$ is convex, with value and derivative zero at zero. We use both the deterministic length~$N$ and the length averaged uniformly over~\eqref{h:long}. For the process
src/smoothing.tex:Let~$B=B_q$ or~$B=\sigma\Bw$ for~$0\le\sigma\le C_*$, or more generally let~$B(0)=0$ and assume the tail bound in~\eqref{g:holder} with fixed constants. Write~$V(Y)=\mathcal K(Y)-xY+B(Y)$ and~$V_R=\min_{\mathcal H\cap[-R,R]} V$. Uniformly for~$|x|\le2$, large~$n$, $1\le R<\infty$ and~$1\le r<\infty$,
src/smoothing.tex: |\mathcal H_n(x)-J(x,B_q)|\le C\big((n/(M b))^{1/2}+n^{-1/8}\big)
src/smoothing.tex: \left|\mathcal H_n(x)-J(x,\sqrt{2\kappa}\,\Bw)\right|\le C n^{-\chi}\,,
src/smoothing.tex:At~$x=0$ the function~$\mathcal H_n$ vanishes and

The distributional second derivative of~$V_0$ is~$-\operatorname{Law}(\Delta)$ by the piecewise linear minimum formula. Hence~$V_0*\varrho$ has second derivative~$-\E\varrho(\,\cdot-\Delta)$ and fourth derivative bounded by~$\|\varrho''\|_\infty\le C(\epsilon Q)^{-3}$. Taking the new Gaussian increment amounts to evaluating this smooth function at a 
… [1614 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:17:57</summary>

````text
<current_time_reminder>It is 2026-12-13 09:17:57 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:18:01 UTC

The argument now gets a strictly positive Brownian variance from the earlier free-endpoint estimate. I’ve also separated the comparison at one joining column from the later averaging over lengths. That makes clear which estimates hold at a fixed distance and where averaging is needed.

*Tool call — 2026-12-13 09:18:53*

````text
exec
await eval(load("te"))("smoothing",s=>s.replace(/\\mathcal H(?!_n)/g,'\\mathcal G_W'))
await eval(load("tx"))("smoothing",String.raw`
\subsection{Smoothing with a single normal coordinate}

\begin{proposition}\label{j:CM}
Fix~$0<c_*<C_*<\infty$ and set~$J(x)=J(x,\sigma\Bw)$ with~$\sigma\in[c_*,C_*]$. Uniformly for sufficiently large~$n$, $|t|\le1$ and~$|x|\le1$,
\begin{equation}\label{j:curv}
 0<c\le J''(x)\le C\,,\qquad |J'''(x)|\le C\,.
\end{equation}
\end{proposition}

\begin{proof}
First work on~$[-R,R]$, $R\ge2$, and write~$J_R(x)=J_R(x,\sigma\Bw)$. Put
\begin{equation*}
 Z_R=-\frac{\Bw(R)-\Bw(-R)}{\sigma}\,,\qquad
 D_R(x)=\max_{Y\in\mathcal G_W\cap[-R,R]}
    \{xY-\mathcal K(Y)-\sigma\Bw(Y)\}\,.
\end{equation*}
The elementary Gaussian shift formula gives
\begin{equation}\label{j:shift}
 J_R(x+b)=\E[D_R(x)\exp(b Z_R-b^2 R/\sigma^2)]\,.
\end{equation}
Indeed~$\Var Z_R=2R/\sigma^2$ and~$\Cov(-\sigma\Bw(Y),Z_R)=Y$ on the interval. A shift of this one normal coordinate with the orthogonal variables held fixed adds~$bY$ to the objective. Conditioning on~$\mathcal K$ is permitted by independence.

Derivatives exist to every order and at order~$j$ are obtained by multiplying~$D_R$ by a polynomial in~$Z_R$ with~$L^2$ norm at most~$C_j R^{j/2}$. The formula with~$Z_{2R}$ and the corresponding compensator applies to both~$R$ and~$2R$. Thus by~\eqref{j:out} all derivatives through order three of~$J_{2R}-J_R$ are bounded on~$[-2,2]$ by
\begin{equation*}
 C(1+R)^{3/2}e^{-c_1 R^\omega}\,.
\end{equation*}
Summing along dyadic radii gives smoothness through order three and the upper bounds by~\eqref{j:bound} at the first radius.

To obtain a strictly positive second derivative consider the maximizing location~$U$ in~$D_R(x)$. It is almost surely unique for each fixed~$x$, since the grid is finite and all Brownian differences between distinct sites have continuous distributions independent of~$\mathcal K$. Then~$J_R'(x)=\E U$ by bounded convergence at fixed~$R$. The same shift formula applied to this expectation gives
\begin{equation*}
 J_R''(x)=\E[U Z_R]\,.
\end{equation*}
Split~$[-R,R]$ into~$[-1,1]$ and its complement. For either set~$I$ write~$G_I$ for the negative sum of Brownian increments over its constituent intervals, divided by~$\sqrt{|I|}$. Thus the two~$G_I$ are standard normal and~$Z_R$ is their sum with coefficients~$\sqrt{|I|}/\sigma$. With the other orthogonal coordinates fixed,~$G_I$ enters the objective with coefficient
\begin{equation*}
 \frac{\sigma}{\sqrt{|I|}}\int_0^Y \one_I(s)\,\diff s\,.
\end{equation*}
This is nondecreasing. Taking the largest maximizer in ties,~$U$ is nondecreasing in~$G_I$ by comparison of the two optimizers. The conditional covariance with~$G_I$ is therefore nonnegative.

For~$I=[-1,1]$ the coefficient equals~$\sigma\max(-1,\min(Y,1))/\sqrt2$. Remove this term times~$G_I$ from the objective and denote the remainder by~$V_0(Y)$. With probability at least~$1/2$ over the remaining variables, uniformly in all parameters, one has
\begin{equation*}
 \sup_{\mathcal G_W\cap[-R,R]} V_0\le C_0\,,\qquad
 V_0(Y_+),\,V_0(Y_-)\ge-C_0\,,
\end{equation*}
where~$Y_\pm$ are nearest grid points to~$\pm1$. The upper bound follows from~\eqref{j:bound} and bounded moments of the removed term. For the lower bounds use~\eqref{g:compact} at the two fixed displacements and the Gaussian moments. For large~$n$, $\pm Y_\pm\ge3/4$. On this event a sufficiently large fixed~$M_0$ gives~$U>1/2$ for~$G_I\ge M_0$ and~$U<-1/2$ for~$G_I\le-M_0$. Consequently the conditional covariance is bounded below by a positive constant there, by writing it as half the expectation of the product of differences using two independent values of~$G_I$. This gives~$J_R''(x)\ge c_2$ uniformly. Let~$R$ tend to infinity through the dyadics.
\end{proof}

\subsection{Comparison on successive tilt intervals}\label{j:iterate}

We give the last step in a form that also describes how much accuracy is needed in the Brownian comparison. Put
\begin{equation*}
 A(p,\lambda)=
 \frac{2h(p)-h(p-\lambda)-h(p+\lambda)}{\lambda^2}\,,\qquad
 p=g'(t)\,,\quad |t|\le1\,.
\end{equation*}
It is strictly positive by strict concavity. Here and below~$\lambda>0$ is sufficiently small that all tilts used are in the derivative range on the larger chart.

Suppose that at every large~$n=k^{20}$ and every~$t$ we have a comparison function~$J$ satisfying~\eqref{j:curv} and
\begin{equation}\label{j:error}
 \sup_{|x|\le1}|\mathcal H_n(x)-J(x)|\le\epsilon_n\,.
\end{equation}
For~$0<u<1/8$ with~$u/\lambda$ large, choose the least~$n=k^{20}$ with~$Q_n\ge u/\lambda$. Then
\begin{equation*}
 u\le w:=Q_n\lambda\le2u\,,\qquad n\ge c_1 (u/\lambda)^2
\end{equation*}
by~\eqref{w:growth} applied also to consecutive twentieth powers. At that same length and for every~$1\le r\le2$, Taylor expansion gives
\begin{align}
 \frac{A(p,r\lambda)}{n/Q^3}
 &=\frac{\mathcal H_n(-r w)+\mathcal H_n(r w)-2\mathcal H_n(0)}{(r w)^2}\nonumber\\
 &=J''(0)+O(u+\epsilon_n u^{-2})\,.\label{j:dyadic}
\end{align}
The important point is that the two scales use the \emph{same} second derivative and normalization. By the positive lower bound in~\eqref{j:curv}, whenever the error is small enough,
\begin{equation}\label{j:log}
 \left|\log\frac{A(p,r\lambda)}{A(p,\lambda)}\right|
       \le C(u+\epsilon_n u^{-2})\qquad(1\le r\le2)\,.
\end{equation}

\begin{proof}[Proof of Theorem~\ref{th:main} given Theorem~\ref{h:response}]
Propositions~\ref{j:BM} and~\ref{j:CM} give~\eqref{j:error} with~$\epsilon_n=C n^{-\chi}$. Fix~$b_0=\min(1/4,\chi/4)$ and take~$u=\lambda^{b_0}$. Since~$n\ge c_1(u/\lambda)^2$, the right side in~\eqref{j:log} is at most~$C\lambda^{b_0}$.

On a fixed interval~$[\lambda_0/2,\lambda_0]$ of sufficiently small lags the second differences are bounded above and below by positive constants by compactness. Sum~\eqref{j:log} over successive doublings, including the final factor in~$[1,2]$. This first bounds the logarithms uniformly and then makes them uniformly Cauchy 
… [1696 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:



shape: 4 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:18:53</summary>

````text
<current_time_reminder>It is 2026-12-13 09:18:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:19:20*

````text
exec
await eval(load("tx"))("smoothing",String.raw`
\subsection{What a qualitative comparison would give}\label{j:weak}

The preceding deduction used an error decaying as a power. It is useful to isolate two weaker implications, which also indicate where summability first matters. These use only the results through Section~\ref{g:profiles} and the one-column calculation and smoothing above.

Take~$N$ uniform on~$\{n^4,\ldots,2n^4-1\}$. Write~$\mathcal W_R$ for the distance between two process laws obtained by taking the supremum of differences of expectations over functions on~$C([-R,R])$ with Lipschitz constant at most one for the uniform norm. Fix~$0<c_*<C_*<\infty$ and put
\begin{equation*}
 a_n(R)=\sup_{|t|\le1}\ \inf_{c_*\le\sigma\le C_*}
       \ \sup_{|x|\le1}\mathcal W_R(B_{p+x/Q},\sigma\Bw)\,.
\end{equation*}
The parameter~$\sigma$ is common over the tilt window. Only the marginal laws for each tilt enter this expression.

\begin{proposition}\label{j:weakthm}
If~$a_n(R)\to0$ for every fixed~$R$, then~$\sd T_{n,t}=n^{1/3+o(1)}$ uniformly in~$|t|\le1$. If for every fixed~$D>0$ we have~$a_n((\log n)^D)\le C_D(\log n)^{-5}$, then~$g$ has a continuous, strictly positive second derivative on this chart and~$\sd T_{n,t}\asymp n^{1/3}$ uniformly.
\end{proposition}

\begin{proof}
Choose~$\sigma$ within~$n^{-1}$ of the infimum in the definition of~$a_n(R)$ for the particular~$n,t$. In~\eqref{j:value} the truncated minimum is 1-Lipschitz in the profile at fixed~$\mathcal K$. Condition on~$\mathcal K$, and use~\eqref{j:out}, \eqref{j:match} and Proposition~\ref{j:CM}. We obtain~\eqref{j:error} with
\begin{equation*}
 \epsilon_n\le C n^{-1/8}+a_n(R)+C e^{-c R^\omega}\,.
\end{equation*}
In the quantitative case take~$R=(\log n)^D$ with~$D$ sufficiently large. In~\eqref{j:log} set~$u=(\log(1/\lambda))^{-5/3}$. Then~$\log n\asymp\log(1/\lambda)$ by~\eqref{w:growth}, and the right side is at most~$C(\log(1/\lambda))^{-5/3}$. This is summable along dyadic scales, so~$A(p,\lambda)$ has a uniform positive continuous limit as before. Inversion proves the claim.

In the qualitative case take~$u$ arbitrarily small and fixed in~\eqref{j:log}, then~$R$ large and finally~$\lambda$ small. The logarithm on the left tends uniformly to zero. Iteration from a fixed scale gives~$A(p,\lambda)=\lambda^{o(1)}$. But
\begin{equation*}
 A(p,1/Q_n)\asymp Q_n^3/n\,.
\end{equation*}
Indeed the displacements of~$t_{p\pm v}$ from~$t$ for~$1/(2Q_n)\le v\le1/Q_n$ are comparable to~$u_n$, by the same adjacent mass comparison as in~\eqref{h:tilts}, halving the interval as well as doubling it. Integrate their sum of absolute values over~$0\le v\le 1/Q_n$ to obtain the numerator in~$A$. This proves the display and hence~$Q_n=n^{1/3+o(1)}$ by~\eqref{w:growth}. Use~\eqref{w:eqv} to finish.
\end{proof}

We turn next to the proof of Theorem~\ref{h:response}. Throughout that proof we return to the estimates in terms of~$Q_s,W_s$. In particular no part of~\eqref{j:third} will be used.`)
store("b8",load("b7")+" response smoothing")
await eval(load("build"))(load("b8"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.7 seconds
Output:


test words 43746 lines 3854 labels 420
unused 107 a:all, a:count, a:margin, a:sec, a:sparse, b:D, b:heavysec, basics, c:J, c:contact, c:integration, c:move, c:regular, c:top, d:all, d:fast, d:flat, d:gain, d:price, d:red, d:region, d:sec, d:span, f:extremes, f:firstwidth, f:flat, f:rate, f:select, f:widths, g:H, g:rough, g:shape, h:cuts, h:exchange, h:repair, h:sec, h:spacing, intro, j:cost, j:dual, j:dyadic, j:iterate, j:join, j:loc, j:profile, j:sec, j:shift, j:weak, j:weakthm, k:cover, k:many, k:mom, k:product, main:bm, main:coll, main:fast, main:proc, main:wandl, main:wandu, n:projection, n:scale, n:soft, n:support, p:concl, p:mean, p:pinchange, q:natural, q:steps, r:finite, r:one, r:rate, s:band, s:cone, s:loss, s:lossdef, s:orient, s:pin, s:switch, th:bm, th:coll, th:tails, th:wander, u:Z, u:adapt, u:avg, u:bal, u:cell, u:central, u
unused source 11 AB, ABG, ABI, AD, Ale, DCTT, DEP, Mar, RSZZ, vBK, zhang
Output written on test.pdf (99 pages, 905234 bytes).
Pages:           99
File size:       905234 bytes

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:19:24</summary>

````text
<current_time_reminder>It is 2026-12-13 09:19:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:19:29*

````text
exec
await eval(load("b"))("cat ../{marks,exchange}-check.md; wc -l ../../{marks,exchange,layers,channels,gates,portal,encounters}.tex; sed -n '137,245p' ../../marks.tex",3519)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 06:51 own review. X,Xabs,Y uses Response 2.1 telescoping, all at bounded lags, distant z clipped only in choice of coupling. Exact invariance and sufficient condition conditional. 
1. P+,P− charged prices fixed y,w options lower via relaxed translations (common q gauge residual ≤δd). Upper via first layer of continuation and motion. Strict success opposing labels in no-gain alternative require two nearby predecessors, else translated crossing transfers with identical costs. z and z+1 realized by repairing both neighboring layers; strict labels at cut ⇒ disjoint prefixes via exchange. 
2. Global near test via ordinary Ties even for shrinking end margins: H=n^h, M=H^40, H chosen tiny after e and probability parameters, s≈N/M; large costs and heights controlled first. Late comparison uses union of prices normalized, Δ centered via Profiles increments. 
3. Early margin excludes first n^(1-h/16); late Ties cost small, terminal fewer layers summation directly. Earlier late region use Encounters rare corollary with available total margin n^(.95+tiny), interior encounters with disjoint old prefixes survive at least N/3. Central competing path global aperture exclusion via same corollary, remote alternative avoids child cylinder by overwhelming old speed and survives untouched with enlarged slack ≤n^−.001Q_N. Width ratio and choices of h,zeta,a checked. 
4. Corrected optional walks keep height before i jump via one-layer repair, restored slack polylog Q_L, during chosen radii remain in fixed window by Layers 4.4. Initial width condition extension to W_{r/B} uses only displacement threshold in that proof. 
5. Exact transfer Proposition 7.1 handles lag correction, matching sublevel values for relaxed label test incl rival prefix with exact same suffix even if ordinarily ineligible. Threshold margins b_L vs 4b_L. Y determined from selected heights at two neighboring cuts via lex uniqueness. Independent reference product yields (7.2). Open estimate.
6. Clean 13 pages, visually inspected pp4,12.
2026-12-13 07:21 own review, Exchange v1.
- Theorem B exactly matches Response (R) with ζ=h0/100, a<ζ/100, uniform tilt and gap. Theorem A conditional on all earlier proposed results; no independent checks requested.
- Subsets of concentric masks restrict to ≤C(1+r/s) possibilities per time interval; weighted Z tail and frequency independent of D, modified layer s=L threshold beats all polynomial union bounds. E=A∩B with A all time intervals within ±h, every arrangement, B exterior. D fixed after Z, diameter parameter after intersection tolerance, input tests η before choice of B.
- G_ext uses conditional probability of failure given outside of both holes, requires zero only with A. Current swap toggles assignments, earlier tests preserved by smaller swaps. G ⇒ J a.s. under original or after bounded-density changes. Paired assignments use translated sites, exact integer multiple of d, auxiliary/secondary fields
… [9176 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:19:29</summary>

````text
<current_time_reminder>It is 2026-12-13 09:19:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:19:42*

````text
exec
await eval(load("b"))("nl -ba ../../marks.tex | sed -n '245,449p'",5841)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 7361)
Total output lines: 205

   245	As in~\cite{layers}, a polylogarithmic factor is at most~$C(\log n)^C$, and an event holds with overwhelming probability if its complement has probability~$O_D(n^{-D})$ for each~$D>0$ with no change to the event. In this section we use~$P_*$ for polylogarithmic factors which can increase between uses. Put~$t'=t_q$, and use primes on the scales and on the linear form to mean evaluation at~$t'$. The estimates of~\cite[Section~2]{layers} and~\cite[Section~3]{resp} give
   246	\begin{align}
   247	 c_3 s^{1/4}\le Q_s,\qquad
   248	 c_3(s/l)^{1/10}\le Q_s/Q_l&\le \sqrt{s/l}
   249	                 \qquad(1\le l\le s),\label{rat}\\
   250	 |t'-t|\le C W/n,\qquad Q_s'&\asymp Q_s\quad(s\le n),\qquad
   251	 Q_N'\le C \sqrt{N/n}\,Q .\label{near}
   252	\end{align}
   253	The first display holds at both slopes. In particular~$d/W\le C n^{-1/100}$ and~$Q_L/Q\le C n^{-1/200}$.
   254	
   255	\begin{lemma}\label{optional}
   256	With overwhelming probability the following hold simultaneously in all layers and for all finite~$|z|\le n^3$ and both infinite cutoffs in the optional choices.
   257	\begin{enumerate}
   258	\item Every minimum for one class in any of the fixed optional choices differs from~$M_J$ by at most~$P_* Q_L$. At any lag,
   259	\begin{equation}\label{uniform}
   260	 |V_i^\pm(b)-V(b)|\le P_* Q_L .
   261	\end{equation}
   262	\item For any fixed~$B_1$ and within~$(\log n)^{B_1}Q_L$ above~$M_J$, every such walk has all sites within height~$n^2$. Within layer~$i$ its transverse displacement at every visit from its initial site there is at most~$P_* W_L$. It can be made into an ordinary walk of slack~$P_* Q_L$ for~$J$ using the same cuts outside this layer, the same height before any displacement at~$i$, and the same height after any displacement at~$i+1$. The factors here may depend on~$B_1$.
   263	\end{enumerate}
   264	\end{lemma}
   265	
   266	\begin{proof}
   267	For each fixed option the only changes are a product layer and possibly a shift at one joining column. Remove the shift by translating the future vertically. The resulting environment again has the independent product law. In reduced coordinates this translation changes the terminal price by at most~$|\delta|d\le C Q_L$. This observation applies to a fixed option for an entire group, and does not impose its label. In each resulting environment the optimal walks and those within any fixed polylogarithmic multiple of~$Q_L$ of the corresponding minimum satisfy~\cite[Proposition~5.1]{layers}, simultaneously by a polynomial union bound. Indeed each one is within that same amount of the optimum for its own starting point. This gives the stated height and layer motion bounds in view of~\eqref{near}, first relative to the minimum of each option. In any one layer and in any of the fields under consideration, all endpoint pairs in the stated polynomial he
… [20515 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:19:42</summary>

````text
<current_time_reminder>It is 2026-12-13 09:19:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:19:50*

````text
exec
await eval(load("b"))("nl -ba ../../exchange.tex | sed -n '145,239p'; nl -ba ../../gates.tex | sed -n '70,169p'",4143)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 4658)
Total output lines: 195

   145	\end{equation}
   146	for real functions~$\phi$ with $|\phi|\le1$ and $\Lip(\phi)\le1$. Absolute convergence is checked in~\cite[Section~2]{resp}.
   147	
   148	\begin{thm}\label{response}
   149	Assume~\eqref{use}. There are~$\zeta,a,\theta>0$ with~$\zeta<1/100$ and numbers~$\kappa_{n,t}$ such that
   150	\begin{equation}\tag{R}\label{R}
   151	 \left|\mathcal R(\phi)-\kappa_{n,t}\E\phi(\Delta/Q)\right|\le C n^{-\theta}
   152	\end{equation}
   153	for all the data, lag tests, lengths and tilts above.
   154	\end{thm}
   155	
   156	By~\cite[Theorem~A]{resp}, Theorem~\ref{response} implies Theorem~\ref{main}. In particular we need the \emph{same} $\kappa_{n,t}$ for all tilts and all prices on this range. The displacement is always computed at~$t$.
   157	
   158	\paragraph{Strategy.}
   159	The paper~\cite{marks} supplies two local quantities. One records the contribution of a layer to the response. The other records where two selected paths first join. It suffices to compare one quantity in one sample with the other in an independent sample, using their product as a weight. We will exchange the environments around the two locations, with the following requirements.
   160	\begin{enumerate}
   161	\item The exchange must preserve the law, swap both quantities and change~$\Delta/Q$ by at most a negative power of~$n$.
   162	\item The weight on pairs where an exchange fails is bounded by a negative power of~$n$.
   163	\end{enumerate}
   164	For the first requirement we test nested regions from the outside inward. We define a success test using only exterior information and an invariant condition on the smaller region. For the second, we use the changes of~\cite{gates} to pass from a failure to a success with exactly the same weight. These changes have bounded density cost. We count the opportunities before the first success with a geometric weight. The changes used to count failures are separate from the law-preserving exchange.
   165	
   166	\section{Comparison to be proved}\label{marks}
   167	
   168	We specify the inputs from earlier papers. Choose the fixed small~$h_0>0$ of~\cite[Section~2]{marks} and put~$\zeta=h_0/100$, $0<a<\zeta/100$. We can assume~$\min f_A=\min f_B=0$ by translating the lag and the test. Use sites and radii
   169	\begin{align}
   170	 \OO&=\{o=(iL,jd): n^{1-h_0/16}\le iL<N/2,\quad |jd|\le n^3/2\},\label{sites}\\
   171	 \RR_*&=\{r=2^l L:n^{1-h_0/4}\le r\le n^{1-h_0/8}\},\label{rr}
   172	\end{align}
   173	with integer indices. We use physical cost units in this paper unless explicitly scaled.
   174	
   175	For each~$o$ take~$X_o,X_o^{\rm abs},Y_o,\Lambda_o$ defined in~\cite[Section~2]{marks}. These are functions of the product edge weights including the independent secondary and auxiliary fields. To recall the definitions,~$Y_o$ indicates a first common cut at~$i+1$ for the lexicog
… [13722 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:19:50</summary>

````text
<current_time_reminder>It is 2026-12-13 09:19:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:20:10*

````text
exec
await eval(load("bf"))("notes/pressure.md",`09:20. src/response,smoothing. h:response is Theorem (R) with full 2-sided x since all t covered on bounded charts; n=k^20, L=k^19, N=mL, M=ceil(n^{1+ζ}/L), M≤m<2M, N_* =4n^1.01. d=floor(W_L). \`h:tilts\` simultaneous estimates tilt t' = t_q ≤5/4 primed units all s≤n, N. q=p+x/Q for |x|≤1. h:U for U_A,B,Δ, V0,Vd fixed expectations, mathcal R=h:resp, h:crude norms 0 normalized, h:constant. h:layer, S(x,y) layered A min. h:repair h:pinned gives absolute diff ≤C(s/L)L^1/64 for layered S+ℓ−T at any |absolute slope|≤2 and s ≤ N_* (extends to 4 N_*) probability 1−Ce^-cn^ω. h:join strong coupling norm approximation profile y all polynomial heights. h:gauss for ordinary and layered profiles, s_* ceil(n^−a0 W), j≤n^β. j:single general n≤N≤2n^4. j:match. j:curv via single Gaussian increment Z_R, j:third obtained in conditional proof of Theorem A (th:main) given Theorem h:response. No one-sided tilt complications. j:weakthm if log^-5 get continuous positive curvature. 
09:19:24 UTC scratch b8 99pp 420 labels first five parts except front/road and part headings complete no warnings. Need full own check later. N.B. d:* labels for doubling and earlier change check no duplicates, prefixes h: j: etc. 
`)
await eval(load("bf"))("notes/figures.md",`Fig i:cut. Question: what does it mean to move a downward displacement from cut i to i+1? Idea: two panels for computing V_i^- (modified, lower part of weights translated) and V_i^+ (ordinary) for a prefix deep below the cut line, exact matching of beginning and ending physical vertices after jump. Coordinates scaled to own layer t-sheared (horizontal). Cutoff z+1/2 horizontal. Auxiliary stripe colored. Labels y→y−d→w−d vs y→w→w−d. No claim shown layer is optimizing. Distinguish ordinary and modified fields. Show same prefix y and same suffix from w−d.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:20:10</summary>

````text
<current_time_reminder>It is 2026-12-13 09:20:10 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:20:15 UTC

The draft now reaches the main theorem conditionally on the response estimate. I also found that the weaker logarithmic error considered in the earlier notes would already give a continuous, strictly positive second derivative. The remaining core work is to prove the response estimate using only the earlier bounds, without relying on the \(1/3\) conclusion.

*Tool call — 2026-12-13 09:21:09*

````text
exec
await eval(load("tx"))("identity",String.raw`\section{Moving the displacement through the layers}\label{i:sec}

This part proves~\eqref{R}. We compare two experiments. In the first we move the two groups of starts apart by~$d$ and measure the resulting change in expected cost. In the second we leave the starts fixed and record where the two optimal paths first agree at a cut. The first experiment leads to a signed sum of contributions at individual layers. In the second, just one layer contributes, provided the paths agree before the end. The main idea is to exchange pieces of two independent environments so as to interchange these contributions. This will give a coefficient which is independent of the exterior data, in particular of the tilt.

We retain the setting of Section~\ref{h:sec}. Normalize~$\min f_A=\min f_B=0$. We will choose~$h_0\in(0,10^{-4})$ sufficiently small depending only on the law, and take
\begin{equation}\label{i:choice}
 \zeta=h_0/100\,,\qquad 0<a<\zeta/100\,.
\end{equation}
All estimates are uniform for the data of Theorem~\ref{h:response} with these fixed exponents. We write \emph{polylogarithmic} for bounds of the form~$C(\log n)^C$. When only this property matters we use~$P_*$ for such a factor, which can increase between uses.

\subsection{Arrivals and continuations}

Use the support at~$t$ for \emph{every} tilt in~\eqref{h:window}. Put~$\delta=q-p$ and
\begin{equation}\label{i:K}
 K_i(y,w)=D_L^{(i)}(y,w)-Lh(p)-p(w-y)\,,\qquad 0\le i<m\,.
\end{equation}
The kernels~$K_i$ are random, in contrast to the reduced norm~$K(l,w)$ of~\eqref{g:shape}. Move the effect of~$\delta$ entirely to the two exterior prices. Specifically for~$J=A,B$ define arrival and continuation values at each cut by
\begin{align}
 D_0^J(y)&=f_J(y)+\delta y\quad(y\in I_J)\,,&
 D_{i+1}^J(w)&=\min_y\{D_i^J(y)+K_i(y,w)\}\,,\label{i:D}\\
 H_m(y)&=-\delta y\,,&
 H_i(y)&=\min_w\{K_i(y,w)+H_{i+1}(w)\}\,.\label{i:H}
\end{align}
Use~$+\infty$ at missing initial sites. Thus
\begin{equation}\label{i:level}
 M_J=\min_y(D_i^J(y)+H_i(y))=U_J-Nh(p)\,,\qquad
 \Delta=M_A-M_B\,.
\end{equation}
Here~$D_i^J,H_i$ include only the layers before and after the cut, respectively. All arrays after a positive propagation distance are finite. The bounds following~\eqref{h:layer} give attainment and integrability. For example, an unbounded intermediate height would cost a linearly growing amount in the prefix after tilt, while the remaining tilted costs are bounded below up to a logarithm in the starting height almost surely.

At lag~$b$ put
\begin{equation}\label{i:C}
 \begin{split}
 V(b)&=\min(M_A,M_B+b)\,,\\
 C_i(y)&=\min(D_i^A(y),D_i^B(y)+b)\,,\qquad
 \alpha_i(y)=\one_{\{D_i^A(y)<D_i^B(y)+b\}}\,.
 \end{split}
\end{equation}
At~$i\ge1$ the sites with label one form a lower interval, allowing the empty or full interval. In fact~$K_i$ satisfies~\eqref{b:monge}, as does every composition by minimization over intermediate heights. Minimizing from the ordered sets gives that~$D_i^A-D_i^B$ is nondecreasing. Let~$z_i(b)$ be the last height with label one, using~$\pm\infty$ as appropriate. At~$i=0$ extend the labels across the missing sites using the cutoff halfway between~$\max I_A$ and~$\min I_B$ rounded down. For~$i\ge1$, outside a countable set of lags in each sample, all comparisons are strict.

\subsection{A comparison of two neighboring cuts}

Allow a displacement of~$-d$ at cut~$i$ precisely at sites with label one. Its cost is zero. In particular there is no linear subtraction for this displacement. The resulting minimum is
\begin{equation*}
 P_i(b)=\min_y\{C_i(y)+H_i(y-d\alpha_i(y))\}\,.
\end{equation*}
To compare it with~$P_{i+1}(b)$ we will change the environment of just layer~$i$. The coupling is chosen so that a path far from the line of slope~$t$ through the cutoff pays exactly the same amount in either position of the displacement, unless its label changes.

For layer~$i$, write the midpoint of an edge as~$(iL+u,v)$. At a finite integer cutoff~$z$ translate down by~$d$ all old edges with~$v-tu\le z+1/2$. Keep the other edges in place and fill the vacant strip from an independent auxiliary field of the same law. Use the same auxiliary field throughout each layer for all choices of cutoff. For~$z=+\infty$ translate everything, and for~$z=-\infty$ translate nothing. Denote the resulting reduced cost by~$\widetilde K_i^z$. In the coupling only, use the corresponding infinite cutoff if~$|z|>n^3$. For fixed~$b$, the cutoff~$z_i(b)$ depends just on the past, so conditionally on all other layers this changed layer has the original product law. In particular no random ordering of the weights within that layer is required.

Compare the following two values.
\begin{align}
 V_i^+(b)&=P_{i+1}(b)
   =\min_w\{C_{i+1}(w)+H_{i+1}(w-d\alpha_{i+1}(w))\}\,,\label{i:plus}\\
 V_i^-(b)&=\min_{y,w}\{C_i(y)+
       \widetilde K_i^{z_i(b)}(y-d\alpha_i(y),w)+H_{i+1}(w)\}\,,\label{i:minus}\\
 D_i^*(b)&=V_i^+(b)-V_i^-(b)\,.\label{i:star}
\end{align}
The first uses the original layer in~$C_{i+1}$. The second has the same expectation as~$P_i(b)$, by the conditional distribution just described.

\begin{figure}[tb]
\centering
\begin{tikzpicture}[x=1cm,y=1cm,font=\small]
 \foreach \x/\titletext in {0/{Displacement at cut $i$},7.4/{Displacement at cut $i+1$}}{
  \begin{scope}[xshift=\x cm]
   \node at (2.35,1.22) {\titletext};
   \draw[thin,guide] (0,-2.35)--(0,.82) (4.7,-2.35)--(4.7,.82);
   \draw[trace] (-.15,0)--(4.85,0);
   \node[above right,inner sep=2pt] at (0,0) {$z+\tfrac12$};
   \node[markpoint] at (0,-1.23) {};
   \node[markpoint] at (4.7,-1.82) {};
   \node[left] at (0,-1.23) {$y$};
   \node[right] at (4.7,-1.82) {$w-d$};
  \end{scope}}
 \fill[window] (.015,-.86) rectangle (4.685,-.02);
 \draw[guide,densely dotted] (0,-.87)--(4.7,-.87);
 \node at (2.35,-.43) {auxiliary weights};
 \draw[flow,upperline] (0,-1.3)--(0,-2.08);
 \draw[flow,upperline] (12.1,-.99)--(12.1,-1.78);
 \node[markpoint] at (0,-2.1) {};
 \node[left] at (0,-2.1) 
… [2460 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:21:10</summary>

````text
<current_time_reminder>It is 2026-12-13 09:21:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:21:13*

````text
exec
await eval(load("b"))("nl -ba ../../marks.tex | sed -n '416,455p'",1381)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 1506)
Total output lines: 40

   416	We state a deterministic observation. Use two instances, denoting the second by bars. They use the same~$n,t$ and thus~$p,d$ but may have different tilts, lengths and prices. Identify a neighborhood of~$o$ in the first with one of~$\bar o$ in the second by integer translation in both coordinates, sending~$o$ to~$\bar o$. Take a region between two matched cuts, the first strictly earlier than layer~$i$, the other strictly later than this layer. Specify windows on both cuts. Assume the following conditions.
   417	\begin{enumerate}
   418	\item All ordinary and optional walks in the definition of Theorem~\ref{good}, item~2, with their indicated cost bound, pass through these windows and stay within the matched region between the cuts, in each instance. This condition includes all cutoffs in the respective cell.
   419	\item Within the region the interior costs of all allowed pieces agree after translation, including the translated-layer costs on corresponding edges for each cutoff in the cell. The secondary costs also agree on ordinary edges.
   420	\item On the earlier window the arrival values for~$J$ in the second instance equal those in the first plus a constant~$a_J$, and on the later window the continuation values have the analogous relation with constant~$a_H$. For lexicographically minimal costs the same assertion holds with additional constants for the secondary coordinates.
   421	\end{enumerate}
   422	Here equality of interior costs means equality on walks confined to the region. All displacements have the same size, and a translated cutoff is shifted by the vertical translation. The optional family includes all choices without regard to class labels.
   423	
   424	\begin{prop}\label{equal}
   425	With these conditions and unique lexicographic minimizing walks, we have
   426	\begin{equation}\label{invariance}
   427	 \bar M_J=M_J+a_J+a_H,\qquad
   428	 (\bar X_{\bar o},\bar X_{\bar o}^{\rm abs},\bar Y_{\bar o})
   429	             =(X_o,X_o^{\rm abs},Y_o).
   430	\end{equation}
   431	\end{prop}
   432	
   433	\begin{proof}
   434	Both ordinary minima can be calculated with the windows and interior restriction, giving the first equality. The same comparison of lexicographic minima identifies the selected interior walks and proves equality of~$Y$. In particular~$\bar\Delta=\Delta+a_A-a_B$. Match the two lags~$b=\Delta+v$ and~$\bar b=\bar\Delta+v$. For a fixed class, any ordinary or optional value through specified interior sites or using specified interior pieces, minimized at both exterior ends, agrees up to~$a_J+a_H$ if it is within~$4b_L$ above the corresponding~$M_J$ in one instance. Indeed first transfer the minimizing walk using the matched windows. Then any smaller competitor in the other…125 tokens truncated…ontinuation. Any competing prefix at or below the charged value there gives a full compar
… [2673 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:21:13</summary>

````text
<current_time_reminder>It is 2026-12-13 09:21:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:22:15*

````text
exec
await eval(load("tx"))("identity",String.raw`
\subsection{Two quantities at a site}

Put~$b_L=(\log n)^{B_0}Q_L$ for a large fixed exponent~$B_0$. Index possible contributions by sites~$o=(iL,jd)$ with integer~$i,j$, and write~$J_o=[jd,(j+1)d)\cap\Z$. For now allow~$1\le i<m$ and~$|jd|\le n^3/2$. We will eventually keep only
\begin{equation}\label{i:sites}
 \mathcal O=\{o=(iL,jd):n^{1-h_0/16}\le iL<N/2,\ |jd|\le n^3/2\}\,.
\end{equation}

The first quantity assigns the change of cost in~\eqref{i:star} to the site whose interval contains the cutoff. We restrict it to comparisons near the minimum for both groups. More precisely, for~$|v|\le b_L$ set~$b=\Delta+v$. Require that the following hold.
\begin{enumerate}
\item The cutoff~$z=z_i(b)$ lies in~$J_o$, with all comparisons at cuts~$i,i+1$ strict.
\item Both~$|V_i^\pm(b)-V(b)|$ are at most~$b_L$.
\item The ordinary costs through the two sites on opposite sides of the cutoff satisfy
\begin{equation}\label{i:near}
 D_i^A(z)+H_i(z)\le M_A+b_L\,,\qquad
 D_i^B(z+1)+H_i(z+1)\le M_B+b_L\,.
\end{equation}
\end{enumerate}
Write~$R_o(v)=D_i^*(b)$ if these conditions hold, and zero otherwise. Strictness conditions can always be taken up to null sets of the lag. Put
\begin{equation}\label{i:X}
 X_o=d^{-1}\int_{-b_L}^{b_L}R_o(v)\,\diff v\,,\qquad
 X_o^{\rm abs}=d^{-1}\int_{-b_L}^{b_L}|R_o(v)|\,\diff v\,.
\end{equation}
The subscript~$o$ distinguishes this signed quantity from the minimum~$X_s$ in~\eqref{d:flat}.

For the second quantity use the common secondary weights of Section~\ref{b:strips}. The transition between copies at a cut costs zero also in the secondary coordinate. For each of~$A,B$ select a lexicographically optimal walk for the unmodified problem. It is simple in each layer. Distinct simple layered crossings have distinct sets of ordinary edges. In particular the selected walks are almost surely unique and they share their continuation from every common vertex in a layer copy. Define
\begin{equation}\label{i:Y}
 Y_o=\one_{\left\{
 \begin{array}{c}
 \text{the first common cut is }i+1\,,\\
 \text{the selected }A\text{ walk has height in }J_o\text{ at cut }i
 \end{array}\right\}}\,,\qquad
 \Lambda_o=X_o^{\rm abs}+Y_o\,.
\end{equation}
A common cut means equality of the two transition sites, including equality of the final sites at~$m$. Equivalently for the event here, the sites differ at~$i$ and agree at~$i+1$. At each lag there is just one cutoff. Consequently for every layer
\begin{equation}\label{i:det}
 \sum_{o:\,o_1=iL}\Lambda_o\le1+4b_L^2/d\le C(\log n)^C\,.
\end{equation}

\subsection{Exact agreement after a change of exterior data}\label{i:match}

The definitions above involve a comparison of prefixes at a site. In transferring such a comparison it is important to allow a competing prefix to use the same suffix even if it would have a different label. We define a larger family of walks for this purpose.

\begin{definition}\label{i:options}
An \emph{option} at~$o$ for class~$J$ is any one of the following choices without a label constraint or a lag.
\begin{enumerate}
\item Use the ordinary layered walks.
\item Use a displacement of~$-d$ at cut~$i+1$.
\item Use the modified layer~$\widetilde K_i^z$ for any~$z\in J_o$ with or without a displacement of~$-d$ at cut~$i$.
\end{enumerate}
Here ordinary means with the original weights and no displacement. The displacements cost zero. Use~$A$ on actual walk pieces and prices~$D_0^J,H_m$ at the two ends.
\end{definition}

The walks to be tested at~$o$ will be all these options with priced cost
\begin{equation}\label{i:short}
 \text{value}\le M_J+4 b_L\,,\qquad J=A,B\,.
\end{equation}
The comparison level~$M_J$ is always the ordinary minimum in the environment in question, including when some of the weights have been changed.

Consider two instances, denoting the second by bars. They use the same~$n,t$ and thus~$p,d$ but may have different tilts, lengths and prices. Identify a neighborhood of~$o$ in the first with one of~$\bar o$ in the second by the integer translation sending~$o$ to~$\bar o$. Take a region between two matched cuts, the first strictly earlier than layer~$i$, the other strictly later than this layer, and specify corresponding height windows on both cuts. Suppose that the following hold.
\begin{enumerate}
\item All walks in~\eqref{i:short} pass through these windows and stay within the matched region between the cuts, in each instance.
\item The interior costs of all allowed pieces in the region agree, including the modified costs on corresponding edges for each cutoff in the cell. The secondary costs also agree on ordinary edges.
\item On the earlier window the arrival values for~$J$ in the second instance equal those in the first plus a constant~$a_J$, and on the later window the continuation values have the analogous relation with constant~$a_H$. For lexicographically minimal costs the same assertion holds with additional constants for the secondary coordinates.
\end{enumerate}
All interior comparisons are after translation, with the same displacement and the translated cutoff. The third condition involves only weights exterior to the time interval between the windows.

\begin{proposition}\label{i:equal}
With these conditions and unique lexicographic minimizing walks, we have
\begin{equation}\label{i:invariance}
 \bar M_J=M_J+a_J+a_H\,,\qquad
 (\bar X_{\bar o},\bar X_{\bar o}^{\rm abs},\bar Y_{\bar o})
             =(X_o,X_o^{\rm abs},Y_o)\,.
\end{equation}
\end{proposition}

\begin{proof}
Both ordinary minima can be calculated with the windows and interior restriction, giving the first equality. The same comparison of lexicographic minima identifies the selected interior walks and proves equality of~$Y$. In particular~$\bar\Delta=\Delta+a_A-a_B$. Match the two lags~$b=\Delta+v$ and~$\bar b=\bar\Delta+v$. For a fixed class, any ordinary or optional value through specified interior sites or using specified interior pieces, minimized at both exterior ends, agrees up to~$
… [3981 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 4.1 seconds
Output:


shape: 3 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

test words 46015 lines 4072 labels 449
unused 122 a:all, a:count, a:margin, a:sec, a:sparse, b:D, b:heavysec, basics, c:J, c:contact, c:integration, c:move, c:regular, c:top, d:all, d:fast, d:gain, d:price, d:red, d:region, d:sec, d:span, f:extremes, f:firstwidth, f:flat, f:rate, f:select, f:widths, fig:jump, g:H, g:rough, h:cuts, h:exchange, h:repair, h:spacing, i:C, i:D, i:H, i:K, i:Y, i:choice, i:coefficient, i:det, i:goal, i:level, i:match, i:options, i:sec, i:sites, i:sum, i:sumY, i:tel, intro, j:cost, j:dual, j:dyadic, j:iterate, j:join, j:loc, j:profile, j:sec, j:shift, j:weak, j:weakthm, k:cover, k:many, k:mom, k:product, main:bm, main:coll, main:fast, main:proc, main:wandl, main:wandu, n:projection, n:scale, n:soft, n:support, p:concl, p:mean, p:pinchange, q:natural, q:steps, r:finite, r:one, r:rate, s:band, s:cone, s:loss, s:los
unused source 11 AB, ABG, ABI, AD, Ale, DCTT, DEP, Mar, RSZZ, vBK, zhang
Output written on test.pdf (104 pages, 934556 bytes).
Pages:           104
File size:       934556 bytes

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:22:19</summary>

````text
<current_time_reminder>It is 2026-12-13 09:22:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:22:21*

````text
exec
await eval(load("b"))("rg 'fig:jump' out/test.aux; cat ../layers-check.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\newlabel{fig:jump}{{5}{100}{The same piece in the two layers, drawn after subtracting the slope~$t$. If both labels are one and the original piece stays below the cutoff line, the modified piece on the left has exactly its old cost. The two exterior walks can be kept.\relax }{figure.caption.497}{}}
2026-12-13 06:34 layers v1. Self review. Depends on Profiles Sections 2-3, Ties 2.1, Intrinsic caps and Regularity. No response hypothesis. 
* Uniform free estimates with moving cut faces via finite scaled squares, anchor chord perturbed O(a) relative high-angle cost; sum transverse offsets with logarithmic penalties. For layer upper restrict to n^10 region. (N*/L)L^1/64 ≤C n^.075, absorption by Q_L ≥c n^.2375. Whole support tilt t' controls repairing arbitrary chords of slope <2 bounded away from 2. Lower tests hold on all heights. 
* Dyadic radial sum subtract errors with log cumulative variation absorbed by fraction relative convexity or linear cost. Shell variable uses only layers of interval because it is defined by layered tests, even though proved by comparison with free plane. At most two partial shell intervals; widths of whole portions distinct by factor 2 up to multiplicity four. Frequency for every possible site via exponential moments of log(positive tail threshold). 
* Absolute scaled movement using both lower pieces, including backward partial layer and true cuts. Recursion contraction uses asymmetric Jensen gap whenever first normalized displacement is ≥rho2 times larger scale normalized displacement; works also backwards. Uniform moduli using small-time replacements to same endpoint; two-ended comparisons in sequence. Chose gamma initially small enough for rho3*2^(2gamma)<1. 
* Theorem B part 2 uses first polylog general comparison then fixed-radius weighted tests as powers. First/last partial layer to arbitrary vertices uses interior-column detour at length one. Prop 5.1 extends arbitrary cut portion to ≥1/3 whole by doubling either side. For q tilt compare with t at s≤n by |t_q−t|≤C W_n/n. 
* Clean 12-page PDF. Inspected pages 3 and 10.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:22:22</summary>

````text
<current_time_reminder>It is 2026-12-13 09:22:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:22:24*

````text
exec
await eval(load("bv"))([100],925)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:22:24</summary>

````text
<current_time_reminder>It is 2026-12-13 09:22:24 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:22:29 UTC

The displacement calculation is now in the paper with a side-by-side diagram. The new text tracks the small change in lag caused by the terminal tilt and spells out when changing the exterior preserves the local contribution exactly. Those are the two details the later exchange argument will use.

*Tool call — 2026-12-13 09:22:31*

````text
exec
await eval(load("te"))("identity",s=>s.replace("unless its label changes.","unless its label changes. See Figure~\\ref{fig:jump}.").replace("X_o,X_o^{\\rm abs}","X_o,X_o^{\\rm abs}"))
await eval(load("bf"))("notes/figures.md","Figure i:cut rendered p100 of scratch b9. Labels legible and exact shift. Added in-text mention.",">>")
await eval(load("b"))("nl -ba ../../layers.tex | sed -n '286,416p'",4719)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:



   286	
   287	\section{Endpoint changes and motion}\label{direc}
   288	
   289	We use Lemma~\ref{joined} with fixed small~$\epsilon$ specified just below and with
   290	\[
   291	 0<\gamma<\frac{\rho}{10(P_0+2)}.
   292	\]
   293	We may decrease~$\gamma$ further depending on the law. This choice is made before using Lemma~\ref{freq}.
   294	
   295	\subsection{Comparing two successive increments}
   296	
   297	Take three visits at cuts in path order, with time gaps~$l,l$, $l\ge L$. Consider the transverse displacements~$w_1,w_2$ in forward order. Write
   298	\[
   299	 X=|w_1|/W_l,\qquad X'=|w_1+w_2|/W_{2l}.
   300	\]
   301	Suppose the two individual slopes relative to~$t$ are small enough (at most a fixed~$u_{**}\le u_*/2$ in absolute value). Fix~$\rho_1<\rho_2<\rho_3<1$ as in~\eqref{strict}. If~$X\ge1$ and~$X\ge\rho_2 X'$, then
   302	\begin{equation}\label{jensen}
   303	 K(l,w_1)+K(l,w_2)-K(2l,w_1+w_2)\ge c_8 \Ee_l(X) .
   304	\end{equation}
   305	In fact the total relative slope has absolute value at most~$(\rho_1/\rho_2)X u_l$, whereas the first has absolute value~$X u_l$. The two slopes differ by at least~$2(1-\rho_1/\rho_2) X u_l$ and both are within~$3X u_l$ of~$t$ in physical slope. The midpoint convexity gap of~$g$ is the integral against~$\dd g'$ of a triangular function on the two slopes, with height at least~$c_9 X u_l$ on the middle third. The mass of this third is at least a fixed proportion of the mass in~$[t-X u_l,t+X u_l]$ by adjacent-interval comparability. Use~$d_t(v)$ comparable to~$v$ times that mass at radius~$v$. This proves~\eqref{jensen}. All three shape costs are at most~$C\Ee_l(X)$ by~\eqref{power}, choosing~$u_{**}$ small. Take~$\epsilon$ small enough to spend at most half the right side in the relative errors.
   306	
   307	If the walk has slack~$b$ for its own endpoints, the cost of each part between cuts is at most the minimum for that part plus~$b$, by replacement. Hence from lower tests for the two parts and an upper test for the combined displacement we obtain
   308	\begin{equation}\label{iterate}
   309	 X\le \rho_2 X'+C\big(1+(b+E_1+E_2+E_3)/Q_l\big).
   310	\end{equation}
   311	Here~$E_i$ are the three additive errors. Indeed in the case of~\eqref{jensen} use~$\Ee_l(X)\ge c_{10} X Q_l$ and in the remaining cases the bound holds directly. We may instead take~$X=|w_2|/W_l$ with the same conclusion. This convention handles the two directions of travel from a specified visit. Fix~$\gamma$ small enough also that~$2^\gamma\rho_3<1$.
   312	
   313	\subsection{Proof at a single scale}
   314	
   315	\begin{proof}[Proof of Theorem~\ref{single}]
   316	Write~$Q=Q_r$, $W=W_r$ and use~$Z=Z_r$ from~\eqref{weight}. In estimates at this scale~$C_B(1+Z)^{C_B}$ denotes an arbitrary fixed polynomial bound, whose constants can change. If useful for complete layers, increase the time radius~$B r$ by~$L$, staying within~$N_*$. The minimum costs in the statement are bou
… [13963 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:22:32</summary>

````text
<current_time_reminder>It is 2026-12-13 09:22:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:22:40*

````text
exec
await eval(load("b"))("nl -ba ../../gates.tex | sed -n '169,239p;363,400p'",2739)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4437)
Total output lines: 109

   169	\end{enumerate}
   170	Require item~3 also for a visit to~$|y|\le1$ at any one cut in~$|u|\le1/16$, with a separate constant~$D_1$ depending only on~$Z$ and the law. The fixed~$R,D_0$ will be specified in the proof. We explain below why the last condition follows from~\eqref{Z} and estimates with overwhelming probability, for every fixed~$R$ on taking~$D_0$ sufficiently large. The first is supplied by~\cite[Lemma~3.1]{marks}. Throughout the paper an~$o(1)$ in an input estimate can be taken to be a fixed polylogarithmic multiple of~$Q_L/Q_r$ or~$W_L/W_r$ as appropriate, tending to zero uniformly in~\eqref{radii}.
   171	
   172	\paragraph{Approaching paths.}
   173	In each original sample there are two ordinary walks~$\pi_A,\pi_B$, one for each problem, of slack~$o(1)$, with~$|y|=o(1)$ at the central transition and no common ordinary edge before that transition. Use also two tests in the original sample, with~$0<\xi,\xi'\le1$.
   174	\begin{enumerate}
   175	\item[(a)] Any two ordinary walks for the same problem of slack at most~$\xi$, staying in~$|y|\le D_0$ in~$|u|\le8$, share an ordinary edge in every interval of whole layers of length at least~$1/16$ in~$|u|\le4$.
   176	\item[(b)] Among the same walks with slack at most~$\xi'$ the heights at the central transition have diameter at most~$b/10$.
   177	\end{enumerate}
   178	These are instances of the tests of~\cite[Section~1]{enc}. We choose~$b$ after~$\xi$ and before~$\xi'$. In particular no relation between the size of the slack for a test and its requested accuracy is presumed.
   179	
   180	\begin{thm}\label{main}
   181	Assume~\eqref{U}. Given~$Z$ there are~$R,D_0,D$ as above. For any~$\xi$ there is~$b$ as in~\eqref{win}. For any~$\xi'$ there is a dyadic~$h$ as above. Given also~$\eta>0$, there are tests on the four intervals
   182	\begin{equation}\label{four}
   183	 [-2,-1],\quad [-1,-1/2],\quad [1/2,1],\quad [1,2]
   184	\end{equation}
   185	and a random change of primary weights within these intervals in~$|y|<D-1$ with the following conclusions.
   186	\begin{enumerate}
   187	\item In the original product law for two independent samples the extra tests on~\eqref{four} pass with probability at least~$1-\eta$. There is a fixed finite list of random changes depending only on the weights in those intervals and fresh randomness. For each change the output law has density at most a fixed constant with respect to the input product law.
   188	\item For every pair satisfying the hypotheses of this section and the extra tests, a uniformly chosen member of the list, with its fresh randomness, gives (i)--(ii) simultaneously for every admissible completion and all four assignments with probability at least~$p_*>0$.
   189	\end{enumerate}
   190	The constants, including the length of the list, are uniform in the data for large~$n$. The quantity~$S_*$ is determi
… [8107 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:22:41</summary>

````text
<current_time_reminder>It is 2026-12-13 09:22:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:22:44*

````text
exec
await eval(load("b"))("nl -ba ../../gates.tex | sed -n '209,358p'",4402)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 5536)
Total output lines: 150

   209	\item For ordinary minimum costs between cuts with bounded endpoints and time difference bounded below by a fixed positive number, the absolute value is bounded. An endpoint change of size~$v\le1$ at the same time changes the value by at most~$C(v+L/r)^\alpha$. Between the cuts~$-h,h$ at equal bounded transverse coordinates there is an ordinary crossing costing at most~$C(h+L/r)^\alpha$, uniformly as~$h$ decreases with~$hr\ge L$.
   210	\end{enumerate}
   211	One can take~$\alpha>0$ depending only on the law. If time is restricted to an interval of unaltered layers, the estimates on that interval apply also after arbitrary changes in other layers.
   212	\end{lemma}
   213	
   214	\begin{proof}
   215	Use~\cite[Lemma~3.1]{layers}, a deterministic consequence of~\eqref{Z}. Its lower bound for a subwalk with endpoints~$x,z$ in the scaled coordinates in a fixed time range, for~$l$ the physical length of a time interval of whole layers containing the piece, gives
   216	\begin{align}
   217	 A(\pi)&\ge c |y(z)-y(x)| Q_r/Q_l \notag\\
   218	 &\hspace{1.5em}
   219	 -C(1+\log(2+|y(x)|+|y(z)|))^C(1+r/l)^\gamma Q_l/Q_r ,
   220	 \label{linear}
   221	\end{align}
   222	in scaled units, where~$\gamma<\rho/4$. We can use~$L\le l\le (v+2L/r)r$ when the time difference is at most~$v$. For a modified layer the proof by joining intervals is identical. If a displacement is used, split at it. To verify the first two conclusions, one can first take~$l$ comparable to~$r$ with an appropriate fixed enlargement, splitting also at a visit of maximum absolute height. The sum of the positive terms controls this maximum up to a constant by the triangle inequality, since~$d/W_r=o(1)$. The logarithmic errors can be absorbed into half that linear bound plus a constant. This gives a constant lower bound and, under the upper budget, bounded heights. In the latter case apply the same inequalities before, on and after a subwalk for its absolute cost, then~\eqref{linear} on short pieces for the motion. If the displacement occurs in a short piece, its size~$d/W_r\le C(L/r)^{2\rho}$ is absorbed. For the lower bound on short pieces without an upper budget we may assume the cost is nonpositive to obtain the height bound first. This gives the first two items by~\eqref{rat}.
   223	
   224	The third item follows from the proof of~\cite[Theorem~A]{layers} with bounded~\eqref{Z}, and the upper cost bound of its Lemma~3.1 at length~$2hr$ for the last assertion. In that case the rounding error in physical cost is bounded and the remaining additive error in scaled units is at most~$C h^{-\gamma}Q_{2hr}/Q_r$. One can decrease~$\alpha$ throughout. All estimates on a given piece refer to the unaltered environment in that time interval, so they persist as stated.
   225	\end{proof}
   226	
   227	In what follows a constant depending on a bound for time separati
… [14759 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:22:44</summary>

````text
<current_time_reminder>It is 2026-12-13 09:22:44 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 09:23:07</summary>

**Checking gate denominator**

**Designing independent layers**

</details>

*Tool call — 2026-12-13 09:23:13*

````text
exec
await eval(load("b"))("wc -w src/*.tex | tail; rg 'lambda|mask|P\\_' ../../exchange.tex | head -21",1457)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 1631)
Total output lines: 31

  1815 src/rate.tex
  1757 src/response.tex
  2733 src/separate.tex
  2039 src/smoothing.tex
  3936 src/stability.tex
  1835 src/trials.tex
  1313 src/upper.tex
  1035 src/windows.tex
  1407 src/zero.tex
 46168 total
from the center on either side, covering distances through~$4 n^{1.01}$. The identifications of the two samples always preserve these intervals. Let~$s_I$ be its length, $d(s,r)=\max(s/r,r/s)$, distinguishing this function from the displacement~$d$. Take the variables~$Z_I$ and exponent~$\lambda>0$ of~\cite[(2.1)]{gates}. Each variable uses only its interval. On an ordinary product input in this interval,
 Z_I\le Z d(s_I,r)^\lambda .
For every~$\delta,P_0>0$ there is~$Z$ such that with probability at least~$1-C n^{-P_0}$ every pair of sites in~\eqref{sites} passes~$E_r$ on at least a fraction~$1-\delta$ of~\eqref{rr}. The choice of~$Z$ is independent of the fixed transverse bound~$D$.
 U_I=\sup_{r\in\RR_*}d(s_I,r)^{-\lambda/2}
By~\eqref{tailZ} and the count just made this variable has a uniform stretched exponential tail. Indeed the sum of~$C(1+r/s_I)\exp(-c z^\alpha d(s_I,r)^{\lambda\alpha/2})$ over the dyadic radii is bounded by~$C'\exp(-c' z^\alpha)$ for~$z\ge1$. The~$U_I$ for different~$I$ are independent.
 V_I=\one_{\{U_I>Z\}}\big(2+4\lambda^{-1}\log_2(U_I/Z)\big)
failures, since any failure requires~$U_I>Z d(s_I,r)^{\lambda/2}$. For any fixed~$a_1>0$, $\E e^{a_1 V_I}\to1$ uniformly as~$Z\to\infty$. There are at most~$C\log n$ intervals and at least~$c(h_0)\log n$ radii. Apply the exponential moment bound to the sum, choosing~$a_1$ large first and then~$Z$. This gives an arbitrarily high negative power at one pair and hence the indicated estimate by a polynomial union.
For~$s_I=L$ the threshold in~\eqref{energyI} is at least~$n^{\lambda(1/20-h_0/4)}$. The number of modifications, arrangements and sites under consideration is polynomial, and each modified version in a fixed arrangement has product law. The extra failures are thus excluded with overwhelming probability by~\eqref{tailZ}. No tail constant used the value of~$D$.
We fix a small exceptional fraction, say~$\delta=1/200$, using smaller fractions for intersections of tests when needed. Take~$P_0$ large enough that an event of probability~$C n^{-P_0}$ has~$\MM$ measure at most~$C n^{-2}$ if imposed for all site pairs simultaneously. This is possible by~\eqref{sites} and the deterministic bound in~\eqref{control}. Choose~$Z$ by Lemma~\ref{freqZ}. With~$Z$ fixed take~$R,D_0,D$ of~\cite[Theorem~A]{gates}. Use~\cite[Theorem~B]{marks} for test (a) of~\cite[Section~2]{gates}, obtaining~$\xi$. This uses time parameter~4, confinement~$D_0$ and band length~$1/16$ in~\cite[Section~1]{enc}. Next choose~$b$ by the theorem of~\cite{gates}, and use the theorem of~\cite{marks} for the diameter test (b) at~$b/10$, obtaining~$\xi'$. Take~$h$ sufficiently small as i
… [2977 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:23:13</summary>

````text
<current_time_reminder>It is 2026-12-13 09:23:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:24:13*

````text
exec
await eval(load("tx"))("layers",String.raw`\section{Geometry on many nested intervals}\label{l:sec}

We need estimates which are uniform over points chosen using the optimal walks themselves. An estimate with failure probability~$10^{-6}$ at each given point need not be of any use at such a point. Instead we look at many radii at each point. We will arrange that most radii satisfy the same estimates with a \emph{fixed} constant, simultaneously for all the points of interest.

There are two steps. The first is a probability estimate for independent intervals of layers on either side of a cut. The second is deterministic. We join estimates on these intervals, allowing larger errors very close to the given cut or very far from it. A contraction from one scale to the next will still give bounded errors at the desired radius.

\subsection{One interval of layers}

Extend the environments beyond their end cuts by independent layers as needed. Throughout this section~$|t|\le5/4$. We use the notation of~\eqref{g:shape}, \eqref{g:H} and Lemma~\ref{h:repair}, with~$Y$ the offset from a fixed line of slope~$t$. Let~$I$ be an interval of whole layers of total length~$h_I\le2N_*$, where~$N_*=4 n^{1.01}$. We consider the following three estimates, with fixed small~$\epsilon>0$.
\begin{enumerate}
\item For every walk from~$x$ to~$y$ staying in a subinterval of~$I$ of length~$l\ge L$, including portions of layers, require
\begin{equation}\label{l:lin}
 A(\pi)\ge c_1 |P(y-x)|/Q_l-E\,.
\end{equation}
The endpoints need not be in increasing time order.
\item For all cut pairs in~$I$ with~$l=y_1-x_1\ge L$, $w=P(y-x)$, require
\begin{equation}\label{l:shape}
 S(x,y)\ge (1-\epsilon)K(l,w)-E\,.
\end{equation}
\item For the same pairs with~$|w|\le u_* l$ require
\begin{equation}\label{l:up}
 S(x,y)\le (1+\epsilon)K(l,w)+E\,.
\end{equation}
\end{enumerate}
Here~$u_*$ is as in~\eqref{g:above}, taken at most~$1/4$.

\begin{lemma}\label{l:one}
One can take in~\eqref{l:lin}--\eqref{l:up} the common error
\begin{equation}\label{l:sub}
 E=C_\epsilon\left(Z_I+\log(2+h_I/l)+\log H_l(x,y)\right)^{C_\epsilon} Q_l
\end{equation}
with a variable~$Z_I\ge1$ having a uniform stretched exponential tail and measurable using only the ordinary weights of the layers in~$I$.
\end{lemma}

\begin{proof}
First test in a time interval of length at most~$8s$ for~$L\le s\le 2N_*$. For~\eqref{l:lin} consider all walks in it, using~$s$ in the units, and for~\eqref{l:shape}--\eqref{l:up} take~$s\le l\le4s$. The desired error for these tests is~$C_\epsilon(z+\log H_s(x,y))^{C_\epsilon}Q_s$, with failure probability~$C_\epsilon e^{-c_\epsilon z^\omega}$ for~$z\ge1$.

For~\eqref{l:lin}, apply~\eqref{d:amp} to the projections in the plane from each initial cell of side lengths~$s,W_s$ at parameter~$z+C_1\log(2+|i|)$, where~$i$ is its transverse index. Sum over the cells. For~\eqref{l:shape} use~\eqref{g:below}. In both cases an independent extension can supply the free distances for the probability estimate. The tests themselves involve only walks using the indicated layers.

For~\eqref{l:up} first apply the free version of~\eqref{g:above}. For any such pair we have
\begin{equation}\label{l:price}
 \PP\big(S(x,y)+\ell_t(y-x)-T(x,y)>v Q_s\big)
       \le C e^{-c(n+v)^\omega}\qquad(v\ge1)\,.
\end{equation}
For~$v\le n$ use~\eqref{h:pinned}, whose proof is unchanged with any fixed multiple of~$N_*$ in place of~$N_*$. Its error is~$O(n^{1/12})=o(Q_L)$. For~$v>n$ use a prescribed layered walk of length~$O(s)$ along the chord rounded at the cuts and the exponential moment, since~$n Q_L\gg N_*$. For each initial transverse cell the number of pairs is at most polynomial in~$n$ by the slope bound. Apply~\eqref{l:price} with~$v=C(z+\log(2+|i|))^C$ and sum over all~$i$, taking the exponent sufficiently large.

Finally use dyadic sizes~$s=2^j L$ and cover~$I$ by intervals of length at most~$8s$ of step~$s$, intersecting with~$I$ at its ends. Every subinterval of length in~$[s,2s]$ lies in one test interval, and the units at these lengths are comparable by~\eqref{w:growth}. Sum the failure probabilities with parameters enlarged by~$C(\log(2+h_I/s))^{2/\omega}$, increasing the power in~\eqref{l:sub}. We can take~$Z_I$ to be the first positive integer at which the asserted simultaneous bounds hold.
\end{proof}

\subsection{Joining the intervals at a cut}

Fix a cut site~$o$ and use~$Y(x)=P_o(x)=P(x-o)$. On either side of its time cut take independent intervals of layers at time distances
\begin{equation}\label{l:shell}
 [0,L]\,,\quad [L,2L]\,,\quad[2L,4L]\,,\quad \ldots
\end{equation}
stopping after covering distances~$N_*$. Put
\begin{equation}\label{l:weight}
 \chi(s,r)=\max(s/r,r/s)\,,\qquad
 Z_r=\max_I Z_I\,\chi(h_I,r)^{-\lambda}\,,
\end{equation}
where~$\lambda>0$ is fixed and sufficiently small. The subscript~$r$ denotes a radius about~$o$, and~$I$ always an interval in~\eqref{l:shell}. For each~$L\le r\le N_*$ this maximum has a uniform stretched exponential tail by summation.

\begin{lemma}\label{l:joined}
Fix~$0<\gamma<\rho/4$, $0<\epsilon<1/10$ and use a sufficiently small relative tolerance in Lemma~\ref{l:one}. There is~$\lambda>0$ such that~\eqref{l:lin}--\eqref{l:up} hold within time distance~$s$ of~$o$, for~$L\le s\le N_*$ and~$L\le l\le 2s$, with error
\begin{equation}\label{l:joint}
 E_*(x,y)=C(Z_r+\log H_s(x,y))^C
      \chi(s,r)^\gamma(1+s/l)^\gamma Q_l\,.
\end{equation}
Use whole layers inside the range and replace~$u_*$ by~$u_*/2$ for the upper estimate.
\end{lemma}

\begin{proof}
Cut at the boundaries of~\eqref{l:shell}. Let~$b_i$ be the time lengths of the portions in the individual intervals~$I_i$. In the walk estimate, use the number of layers occupied times~$L$ for a portion with ends inside layers, thus using at most~$l+2L$ in all. A walk cannot return across a directed transition. The list consists of whole intervals except for at most two end portions. Consequently for every fixed~$\theta>0$,
\begin{equation}\label{l:geom}
 \su
… [2250 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:24:13</summary>

````text
<current_time_reminder>It is 2026-12-13 09:24:13 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:24:21 UTC

I’ve strengthened the estimates for layered paths so they cover every transverse height. The previous proof used a large cutoff on the heights being tested. A logarithmic error in the height now makes the exceptional probabilities summable, which removes that cutoff from the argument.

*Tool call — 2026-12-13 09:25:13*

````text
exec
await eval(load("tx"))("layers",String.raw`
\subsection{How often the bound holds}\label{l:freqsec}

For fixed~$0<\lambda_1<\lambda_2<1/20$ consider the set
\begin{equation}\label{l:radii}
 \mathcal D(\lambda_1,\lambda_2)=
 \{r=2^j L:n^{1-\lambda_2}\le r\le n^{1-\lambda_1}\}
\end{equation}
of radii with integer indices. In particular~$r/L$ grows at a power rate.

\begin{lemma}\label{l:freq}
Given~$\delta_0,D>0$, there is~$Z$ such that outside probability~$C n^{-D}$ every cut site~$o$ in~$[-n^3,n^3]^2$ has~$Z_r\le Z$ on at least a fraction~$1-\delta_0$ of~\eqref{l:radii}.
\end{lemma}

\begin{proof}
A single interval~$I$ can contribute at most
\begin{equation*}
 V_I=\one_{\{Z_I>Z\}}\big(2+2\lambda^{-1}\log_2(Z_I/Z)\big)
\end{equation*}
to the number of exceptional radii. For every fixed~$a>0$, $\E e^{aV_I}\to1$ uniformly as~$Z\to\infty$ by the stretched exponential tail. There are~$O(\log n)$ independent intervals and at least~$c(\lambda_1,\lambda_2)\log n$ radii. Apply the exponential moment bound to the sum, choosing~$a$ sufficiently large first and then~$Z$. This gives an arbitrarily high negative power at one site and hence the indicated estimate by a polynomial union.
\end{proof}

\subsection{From one time length to half that length}\label{l:contract}

The next inequality will convert the estimates just proved into a bound on local motion. Use three visits to cuts in path order, with time increments~$l,l$, $l\ge L$. Denote the two transverse displacements by~$w_1,w_2$ and set
\begin{equation*}
 X=|w_1|/W_l\,,\qquad X'=|w_1+w_2|/W_{2l}\,.
\end{equation*}
Assume~$|w_j|/l\le u_{**}$ for a fixed sufficiently small~$u_{**}<u_*/2$. Take
\begin{equation*}
 \rho_1<\rho_2<\rho_3<1
\end{equation*}
with~$\rho_1$ from~\eqref{g:shrink}. If~$X\ge1$ and~$X\ge\rho_2 X'$, then
\begin{equation}\label{l:jensen}
 K(l,w_1)+K(l,w_2)-K(2l,w_1+w_2)\ge c_4 E_l(X)\,.
\end{equation}
Indeed the average relative slope has absolute value at most~$(\rho_1/\rho_2)X u_l$, whereas the first one has absolute value~$X u_l$. The slopes differ by at least~$2(1-\rho_1/\rho_2)X u_l$ and both are within~$3X u_l$ of~$t$ in physical slope. Apply the triangular integration argument of~\eqref{g:jensen}. All three shape costs are at most~$C E_l(X)$ by~\eqref{d:power} for sufficiently small~$u_{**}$. Fix~$\epsilon$ small enough to spend at most half the right side in relative errors.

If the walk has slack~$b$ for its own endpoints, each portion between cuts costs at most the minimum for that portion plus~$b$, by replacement. Hence from lower tests for the two parts and an upper test for the combined displacement we obtain
\begin{equation}\label{l:iterate}
 X\le \rho_2 X'+C\big(1+(b+E_1+E_2+E_3)/Q_l\big)\,,
\end{equation}
where~$E_i$ are the three additive errors. In the case of~\eqref{l:jensen} use~$E_l(X)\ge c X Q_l$ and in the remaining cases the bound holds directly. We may instead take~$X=|w_2|/W_l$, which handles the reverse direction of travel from a specified visit. Fix~$\gamma$ for Lemma~\ref{l:joined} so small that
\begin{equation}\label{l:gamma}
 0<\gamma<\frac{\rho}{10(p_1+2)}\,,\qquad 2^{2\gamma}\rho_3<1\,,
\end{equation}
and then fix~$\lambda$ in~\eqref{l:weight}. These choices use just the law and the slope range.

\subsection{Motion and continuity at one radius}

For a cut site~$o$ write
\begin{equation}\label{l:coords}
 u(x)=(x_1-o_1)/r\,,\qquad y(x)=P_o(x)/W_r\,.
\end{equation}
We call these the coordinates at scale~$r$. Costs at that scale are reduced costs divided by~$Q_r$. A bound depending polynomially on~$1+Z_r$ has a uniform stretched exponential tail and is bounded by a fixed constant when~$Z_r$ is bounded. The next estimates are deterministic consequences of the interval tests.

\begin{proposition}\label{l:compact}
Fix~$B\ge2$ and take~$L\le r\le N_*/(2B)$. In the square~$[-B,B]^2$ at scale~$r$ the following estimates hold with~$C_B^*=C_B(1+Z_r)^{C_B}$ and~$\alpha=\rho/2$.
\begin{enumerate}
\item All minimum costs between cuts in the square at scaled time separation at least~$1/B$ are bounded in absolute value by~$C_B^*$. Changing a transverse endpoint by at most~$v\le1$ at the same time within the square changes the minimum by at most~$C_B^*(v+L/r)^\alpha$.
\item Every walk with endpoints in the square and scaled cost at most~$B$ has all transverse coordinates and absolute scaled subwalk costs bounded by~$C_B^*$. Any two visits separated in time by at most~$v\le1$ in scaled coordinates differ transversely by at most~$C_B^*(v+L/r)^\alpha$.
\end{enumerate}
\end{proposition}

\begin{proof}
A polynomial in~$1+Z_r$ below can change at different uses. Increase the time radius by~$L$ if needed to include complete layers. The first absolute cost bound follows from Lemma~\ref{l:joined} and~\eqref{g:upper}. All indicated displacements have small relative slope for sufficiently large~$n$. In the second assertion we can allow any fixed polynomial in~$1+Z_r$ for the upper bound on the cost.

Split a walk at a visit realizing its largest absolute scaled height~$M_0$. Apply~\eqref{l:lin} with lengths comparable to~$B r$ to the parts before and after the visit. By~\eqref{l:joint} the two lower bounds sum to at least
\begin{equation*}
 c_B M_0-C_B(Z_r+\log(2+M_0))^{C_B}
\end{equation*}
in scaled units. Hence~$M_0\le C_B(1+Z_r)^{C_B}$. Apply the same lower tests before and after an arbitrary subwalk, and on it, to bound its absolute scaled cost. For two visits within time~$v r$ the subwalk stays within an interval of length~$L\le l\le v r+2L$, since it advances in layer order. Applying~\eqref{l:lin} at that length gives the bound
\begin{equation*}
 C_B(1+Z_r)^{C_B}\big(Q_r Q_l+(1+r/l)^\gamma W_l\big)
\end{equation*}
on the physical transverse change. By~\eqref{w:growth} this is at most~$C_B(1+Z_r)^{C_B} W_r(v+L/r)^\rho$ when~$0\le v\le1$.

For the comparison of endpoint changes consider a minimizing walk. We can assume~$1+Z_r\le n^{c_*}$ with~$c_*>0$ sufficiently small depending on the law and~$B$. In the complementa
… [1860 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:25:13</summary>

````text
<current_time_reminder>It is 2026-12-13 09:25:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:25:18*

````text
exec
await eval(load("b"))("wc -l src/layers.tex; cat ../encounters-check.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

196 src/layers.tex
2026-12-13 06:43 encounters v1. Own review. Theorem A counts encounters failing on many radii in expectation; no combining arbitrary witnesses by assuming independence.
- Cylinder near-minimizers have body bounded explicitly; no unrestricted to constrained cost comparison needed. Erase within layers to ordinary crossing, marks of cuts preserved. Sparse trial independent bands length l/m±L, m fixed before n, localized despite conditioning on exterior, upper transition probability via total variation from monotone quantile screening. Ties Theorem C on ordinary enlarged iid field only for disjoint close paths.
- Original and recombined radial tests via Layers (3.2). Sup over candidate radius with half exponent per arm block, independence across blocks. Fubini to assert conditional success probability at most radii, all locations by n^{-D} union. 
- Fixed D after old scaled transverse bounds, rough estimates at greater enlargements use same fixed shell variable. E_z at scale T r fits whole test box inside refresh (W_{Tr}≤T W_r). Rewiring any witness uses only touch-to-far-anchor connector on one side and original witness on that side. Separate prices. Diameter at central cut inside replaced band moved using original modulus, untouched piece detected before or after.
- Order of constants C8 independent of extreme Ties tolerance and spacing. Conditional probability of B_z uniformly small given exterior including price lists, covers all possible p within that grid location. Tower from child conditional probabilities despite overlap of siblings. Count last tiny scale separately to avoid circular constants. Terminal λ and ν ensure large-scale motions available. 
- PDF 12pp clean. Checked rendered pages 3 and 10, citations and reference numbers.

````

</details>

---

### Scott — 2026-12-13 09:28:30 UTC

Once you are done with the paper you are writing, I want you to go back and rewrite growth.tex so that it's more nicely written. In both papers please remove the "Research draft• Proposed proof for checking" from the title block. Use picture liberally if they help with the reader's understanding of an argument. These will be the two pinned papers in hte eventual public release repo, so make public-facing papers.

<details><summary>Context added by the Codex harness — 2026-12-13 09:28:31</summary>

````text
<current_time_reminder>It is 2026-12-13 09:28:31 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:28:34 UTC

I’ll finish the unified lattice paper first, then rewrite `growth.tex`. I’ll remove the draft line from both title blocks and use figures where they help readers follow a proof. I’ll keep the review record and Bitcoin timestamps in the research directory.

*Tool call — 2026-12-13 09:28:34*

````text
exec
text([load("b"),load("tx"),load("build"),load("b9"),load("checkbk")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(cmd,max_output_tokens=3800,wait=10000)=>{let r=await tools.exec_command({cmd,workdir:load(\"bdir\"),max_output_tokens,yield_time_ms:wait});text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}","async (name,s,mode=\">>\")=>await eval(load(\"bf\"))(\"src/\"+name+\".tex\",s,mode)","async (parts=\"all\",max=2000)=>await eval(load(\"b\"))(\"bash run.sh \"+parts,max,30000)","intro basic contact rate change upper trials balance firstsmooth orient separate pin flatness windows negative zero natural doubling profiles crossings stability response smoothing identity","async (names=\"*\")=>await eval(load(\"b\"))(\"f=/home/scott/.codex/skills/exposition-standards/scripts; files=\\\"\"+names.split(\" \").map(w=>\"src/\"+w+\".tex\").join(' ')+\"\\\"; python3 $f/check_shape.py $files | grep -vE '  ok  |within' | tail -22; python3 $f/check_vocabulary.py $files | head -24\")"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:28:35</summary>

````text
<current_time_reminder>It is 2026-12-13 09:28:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:28:38*

````text
exec
await eval(load("b"))("cat notes/{geometry,pressure}.md layout; cat src/layers.tex; nl -ba ../../layers.tex | sed -n '349,403p'; nl -ba ../../gates.tex | sed -n '212,244p'; cat ../review/errata.md",10200)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

09:14. Integrated Parts II–IV. d:units, d:tangent A physical (always forward), ϛ=varsigma=dg', exponents `p_0,p_1`, β0≥ρ=.1, β1<.5. d:amp stronger one cell all walks any endpoints any lengths, v≥1, w.p. 1−Ce^-cv, all walks starting anywhere in m,W_m have ≥c|P(z)|/Q_m+c z1^- Q_m/m−C (v+z1^+/m) Q_m. d:span (Portal correction), d:fast (denominator Q_{s/k}), d:positive. g:shape K(l,w)=l e_t(w/l), E_s(B)=s dd_t(Bu_s), g:lip. g:cost proves all free + opposite strip D, simultaneous 8s×R, s..4s, lower (1−ε)K−C(Z+log H)^C Q_s all slopes and upper (1+ε)K+same when |w|≤u_* l. H=2+(|Y(x)|+|Y(y)|)/W_s, g:H. g:strip d−T uniform stretched exponential, g:compact sup, g:trial elementary negative, g:root uniform g:hits tilted and pinned (ordinary strip or full plane) all visits simultaneously [s,min(2s,N)] with C exp(−c B^ω) for B W_s. g:flat, g:dual defines h, g:rough + g:holder all slopes ordinary. k:positive short interval free exponential positive via g:holder so no soft needed; k:sum,k:prod,k:mass,k:product (2 covers), k:variation+k:typ lengths [s/(2m),2s/m]. New matching disjoint construction to do notes/fan.md. a:main small and near, a:control stronger any walk with endpoints time somewhere [0,n] and |P|≤H W_n and A≤H Q_n: all visits 0..n in |P|≤C H W, subwalk A≤CHQ, mod C H M^−ρ W; exception e^-cH. a:ratio η≤1−2β1 and γ=η/10 for a:compare and twin only. a:box uniform cheap. a:compare conditional allows restricted substitutions if a:box and k:var, see after proof for layering. a:separate conditional on same control, a:net plus a:ind via product, a:twin, a:margin. 
All originally |t|≤1 extend to bounded charts. Simplification: full two-sided q=p+x/Q for |x|≤1 (possibly t_q beyond diagonal) now use |t_q|≤5/4 always and allow intermediate t' up to 3/2. All estimates conditional on larger slope interval. Shape proof use symmetric h second difference and smoothness across p=0; at outer positive endpoint use reciprocity. Can also work |t|≤5/4 as base throughout. 89pp compiled cleanly scratch b7 excludes front road and part marks. xref-pre2 zero cycles and missing, 372 labels, 432 cross-cites, 257 in proofs. Raster sample incl diagram. Page references placeholders for later final.
09:20. src/response,smoothing. h:response is Theorem (R) with full 2-sided x since all t covered on bounded charts; n=k^20, L=k^19, N=mL, M=ceil(n^{1+ζ}/L), M≤m<2M, N_* =4n^1.01. d=floor(W_L). `h:tilts` simultaneous estimates tilt t' = t_q ≤5/4 primed units all s≤n, N. q=p+x/Q for |x|≤1. h:U for U_A,B,Δ, V0,Vd fixed expectations, mathcal R=h:resp, h:crude norms 0 normalized, h:constant. h:layer, S(x,y) layered A min. h:repair h:pinned gives absolute diff ≤C(s/L)L^1/64 for layered S+ℓ−T at any |absolute slope|≤2 and s ≤ N_* (extends to 4 N_*) probability 1−Ce^-cn^ω. h:join strong coupling norm approximation profile y all polynomial heights. h:gauss for ordinary and layered profiles, s_* ceil(n^−a0 W), j≤n^β. j:single general n≤N≤2n^4. j:matc
… [33131 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:28:39</summary>

````text
<current_time_reminder>It is 2026-12-13 09:28:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:28:41*

````text
exec
await eval(load("b"))("cat src/00.tex src/front.tex STYLE.md NOTATION.md BRIEF.md; cat src/identity.tex",7808)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern}
\usepackage{amsmath,amsthm,amssymb,mathtools,bm}
\usepackage[margin=1.05in]{geometry}
\usepackage{microtype}
\usepackage{booktabs,array,enumitem}
\usepackage{xcolor,tikz}
\usetikzlibrary{arrows.meta,calc,positioning,decorations.pathreplacing,patterns}
\usepackage[font=small,labelfont=bf,labelsep=period]{caption}
\usepackage{fancyhdr,needspace}
\definecolor{paperlink}{RGB}{0,0,114}
\definecolor{lowerline}{RGB}{23,73,125}
\definecolor{upperline}{RGB}{169,68,31}
\definecolor{guide}{RGB}{100,106,115}
\definecolor{saving}{RGB}{0,104,89}
\definecolor{window}{RGB}{214,231,236}
\tikzset{flow/.style={-{Stealth[length=2.1mm]},line width=.73pt},
 pathA/.style={draw=lowerline,line width=1.25pt,line join=round},
 pathB/.style={draw=upperline,line width=1.25pt,line join=round,dash pattern=on 5pt off 1.8pt},
 trace/.style={draw=guide,densely dashed},markpoint/.style={fill=black,circle,inner sep=1.25pt}}
\usepackage[hypertexnames=false]{hyperref}
\hypersetup{colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,
 urlcolor=paperlink,pdfstartview=FitH,bookmarksopen=true,bookmarksopenlevel=0,
 pdftitle={Fluctuations and curvature in planar first-passage percolation},
 pdfsubject={Research draft. Proposed proofs for scrutiny.}}
\usepackage{bookmark}
\setlist[itemize]{leftmargin=2em,itemsep=.25em,topsep=.35em}
\setlist[enumerate]{leftmargin=2.25em,itemsep=.25em,topsep=.35em}
\setlength{\parindent}{1.25em}
\setlength{\parskip}{0pt}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\small\nouppercase{\leftmark}}
\fancyhead[R]{\small\thepage}
\renewcommand{\sectionmark}[1]{\markboth{\thesection\enspace #1}{}}
\renewcommand{\headrulewidth}{.35pt}
\setcounter{tocdepth}{1}
\setcounter{secnumdepth}{2}
\newtheorem{maintheorem}{Theorem}
\renewcommand{\themaintheorem}{\Alph{maintheorem}}
\newtheorem{proposition}{Proposition}[section]
\newtheorem{lemma}[proposition]{Lemma}
\newtheorem{corollary}[proposition]{Corollary}
\newtheorem{theorem}[proposition]{Theorem}
\theoremstyle{definition}
\newtheorem{definition}[proposition]{Definition}
\theoremstyle{remark}
\newtheorem{remark}[proposition]{Remark}
\numberwithin{equation}{section}
\allowdisplaybreaks[1]
\interfootnotelinepenalty=10000
\clubpenalty=5000
\widowpenalty=5000
\displaywidowpenalty=4000
\raggedbottom

\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\N}{\mathbb N}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\one}{\mathbf 1}
\newcommand{\diff}{\mathop{}\!\mathrm d}
\newcommand{\eps}{\varepsilon}
\newcommand{\Tmin}{\tau_*}
\newcommand{\mv}{\mu_{\mathrm v}}
\newcommand{\mx}[1]{|#1|_\infty}
\newcommand{\dd}{\mathfrak d}
\newcommand{\Bw}{\mathcal B}
\newcommand{\cts}{\mathsf C}
\newcommand{\COST}{\mathsf D}
\newcommand{\step}[1]{\smallskip\noindent\emph{#1.}\enspace}
\newcommand{\p
… [27589 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:28:42</summary>

````text
<current_time_reminder>It is 2026-12-13 09:28:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:28:48*

````text
exec
await eval(load("b"))("pwd; cat run.sh; grep -n -Ei 'draft|proposed|author\\{|title\\{' ../../../growth.tex ../../growth.tex src/*.tex; cat ../review/scope.md; grep -n -E '(\\b(B|L|c|I|s)[[:digit:]]|remark|hypotheses|equation|theorem)' ../../gates.tex | head -100")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

/home/scott/FPP-exponents/endpoint/checks/book
#!/bin/bash
set -eu
name=test
if test $# -eq 0 || test "$1" = all; then name=planar; fi
python3 assemble.py "$@"
cd out
nice -n 12 latexmk -silent -pdf -pdflatex="pdflatex -interaction=nonstopmode -halt-on-error -file-line-error %O %S" "$name.tex" > "$name-build.txt" 2>&1 || { tail -30 "$name.log";exit 1; }
grep -E 'Warning:|Overfull|^!|Output written' "$name.log" | grep -vE 'Reference .*undefined|Citation .*undefined'|head -18 || true
pdfinfo "$name.pdf" | grep -E '^Pages|^File size'
grep: ../../../growth.tex: No such file or directory
../../growth.tex:42:\title{Two sources and the fluctuation scale\\in planar first-passage percolation}
../../growth.tex:43:\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
../../growth.tex:49:\noindent This draft proposes an upper bound at scale~$n^{1/3}$ under the hypotheses of Armstrong and Bou-Rabee for the isotropic scalar metric in the plane. We grow two regions from different starting points, allowing a difference between the starting times. The expected number of times the boundary between the regions comes close to an optimal route, integrated over the time difference, controls the spatial increments of point-to-line costs. We estimate this integral by changing a portion of the metric so as to prescribe the approximate location of the last such encounter.
../../growth.tex:82:\item Sometimes the original metric has poor estimates in the region of the proposed change. We test many scales. Failure at all of them is rare enough to pay for replacing a whole ball. By following both types backwards before entering that ball, we recover a contact at the same location with a larger allowance even after arbitrary replacement.
../../growth.tex:458:Take a finite~$\eta$-net of the unit disk with points strictly inside and no three collinear, and draw the finitely many segments between them. Dilate by~$r$. On each segment remove constant-length neighborhoods of its endpoints and its intersections with the other segments. The constants can be chosen, depending on the net and~$s$, so that the retained pieces admit disjoint rectangles of the required width inside~$B(0,r)$, for large~$r$. Indeed the nonzero intersection angles are fixed, and disjoint compact segments before dilation have positive distance. Require the favorable events along all retained pieces. This has positive probability and gives the proposed bound between net points with an additive constant depending on~$\eta,s$. Connecting arbitrary endpoints to the net costs at most~$2M(\eta r+2)$ and changes their Euclidean distance by at most~$2(\eta r+2)$. Choose~$\eta$ small in terms of~$\delta$, then~$r$ large. This proves~\eqref{fastball}.
src/00.tex:26: pdfsubject={Research draft. Proposed proofs for scrutiny.}}
src/front.tex:1:\title{Fluctuations and curvature in planar\\[2pt] first-passage percolation}
src/front.tex:2:\author{\
… [7973 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:28:48</summary>

````text
<current_time_reminder>It is 2026-12-13 09:28:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:29:00*

````text
exec
await eval(load("te"))("00",s=>s.replace("Research draft. Proposed proofs for scrutiny.","Passage times, geodesics and regularity of the limit shape on the square lattice."))
await eval(load("te"))("front",s=>s.replace(/^\\author.*$/m,"\\author{}").replace("We propose a proof that","We give an argument that"))
await eval(load("be"))("STYLE.md",s=>s.replace('Mark paper as proposed proof needing independent scrutiny throughout.','No claim of review in paper. Record self-check and status in research/README.md.').replace("Use research draft heading with no personal attribution, compact date in version file only.","Use plain title without subtitle, author or date. No personal attribution supplied."))
await eval(load("bf"))("BRIEF.md",`\n09:28:31 UTC new user steering: Once done with lattice, rewrite growth.tex as well (isotropic paper). Remove draft title line in both. Public-facing pinned papers, liberal explanatory illustrations. No actual pin update or public release. Keep all review/version information outside the paper, in research/. Make two obvious links + TeX in README. Growth on user discussion includes all isotropic details as useful (consider lower and overlap too). Write research-only, never touch /paper or /lean. Before growth refer to 09:28:31 exact user message. At 09:28 deadline ~20h away.\n`,">>")
await eval(load("b"))("nl -ba ../../gates.tex|sed -n '139,216p'; grep -n -E 'h:tilts|W_s|h:window' src/response.tex | head -15; grep -n -E 'g:compact|g:upper|g:hits' src/profiles.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:





   139	The arrays in (ii) do not use weights in the time interval between the two windows. For the assignments with the same second index the fields there agree within~$|y|\le D$, including any completion. For the optional changes of a layer this gives agreement on walks staying in~$|y|<D/2$ since~$d/W_r=o(1)$. Thus (i)--(ii) give the conditions of~\cite[Proposition~7.1]{marks} for comparing such assignments. Formula~\eqref{drop} also bounds the change in~$\Delta$ at fixed first index by four in scaled units.
   140	
   141	
   142	\section{Hypotheses for the change}\label{inputs}
   143	
   144	Extend the environments beyond their end cuts by independent layers as needed for geometric tests. In each sample center these tests at~$o$ with slope~$t$.
   145	
   146	\paragraph{Energy bounds.}
   147	Use the intervals of layers~$I$ of~\cite[Section~3]{layers} with physical time distances
   148	\[
   149	 [0,L],\ [L,2L],\ [2L,4L],\ \ldots
   150	\]
   151	on either side, covering distances through~$4n^{1.01}$. For a fixed~$Z\ge1$ use the condition
   152	\begin{equation}\label{Z}
   153	 Z_I\le Z\max(s/r,r/s)^\lambda,\qquad s=\text{length of }I,
   154	\end{equation}
   155	where~$Z_I$ is the variable of~\cite[(2.9)]{layers} and~$\lambda$ is chosen as in its Sections~3--4. It controls costs in all subintervals of~$I$. For the layer at cut~$i$, require this also in every modified layer of the options. Use~\eqref{Z} on the original samples throughout, and on the assignments before the change at least in~$|u|\le1$. In these last tests use the original holes. Conditions at the other times for the assignments are automatic from those of the original samples.
   156	
   157	A completion is admissible if~\eqref{Z} holds in~$|u|\le h$ for all assignments, including the modified layers. These are conditions on whole intervals~$I$, including the weights at~$|y|>D$. We only need completions for which the relevant minima are attained and the stated secondary minimizations are available. These conditions hold almost surely under product laws, also for each fixed interchange. Our arguments apply pointwise when they hold.
   158	
   159	\paragraph{Global estimates on the originals.}
   160	Use the following extra conditions only on the two original samples.
   161	\begin{enumerate}
   162	\item All options have minima at least~$M_J-o(1)$ for the corresponding class.
   163	\item The estimates for end portions inside a layer of~\cite[Section~4.3]{layers} hold throughout the polynomial location range there, both on ordinary and on the specified modified layers.
   164	\item Every ordinary walk of slack one or less for either problem which visits~$|y|\le R$ at the central transition stays within~$|y|\le D_0$ in~$|u|\le 8$. On this part all its subwalks have absolute reduced costs at most~$D_0$ and its transverse changes over time differences at most~$v\le 1$ are at most
   165	\begin{equation}\label{motion}
   166	 D
… [9086 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:29:00</summary>

````text
<current_time_reminder>It is 2026-12-13 09:29:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:29:05*

````text
exec
await eval(load("b"))("head -42 src/response.tex; sed -n '30,88p' src/profiles.tex; grep -n -E 'w:growth|label\\{w:natural' src/natural.tex; grep -n 'layer' ../../encounters.tex|head -18")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4701)
Total output lines: 120

\section{The response to separating two groups of starts}\label{h:sec}

We return to the integrated comparison of Section~\ref{contacts}. A constant test in the lag variable told us how fast the variance could grow when two points were moved apart. We now insert a function of the lag and move a whole group of points at once. The result will say that, to leading order, the change in the expected minimum is the same as if we had added a single Gaussian increment to the prices of that group. We explain the deduction of the curvature estimate before proving this comparison.

\subsection{Layers and tilts}

We keep~$|t|\le1$, $p=g'(t)$ and the notation of~\eqref{d:units}, \eqref{d:tangent} and~\eqref{g:dual}. For a large integer~$k$ set
\begin{equation}\label{h:sizes}
 n=k^{20}\,,\qquad L=k^{19}\,,\qquad Q=Q_n\,,\qquad W=W_n\,,\qquad
 d=\lfloor W_L\rfloor\,.
\end{equation}
From now on~$d$ denotes this displacement. For some~$0<\zeta<1/100$ we take
\begin{equation}\label{h:long}
 N=mL\,,\qquad M=\lceil n^{1+\zeta}/L\rceil\,,\qquad M\le m<2M\,.
\end{equation}
We will use tilts on the window
\begin{equation}\label{h:window}
 q=p+x/Q\,,\qquad |x|\le1\,.
\end{equation}
We write~$Q_s(t')=R(s,t')$, $W_s(t')=Q_s(t')^2$ when the slope differs from~$t$. Uniformly for these tilts, for large~$n$,
\begin{equation}\label{h:tilts}
 |t_q-t|\le C u_n\,,\qquad
 Q_s(t_q)\asymp Q_s\quad(1\le s\le n)\,,\qquad
 Q_s(t_q)\le C\sqrt{s/n}\,Q\quad(s\ge n)\,.
\end{equation}
Indeed, by~\eqref{d:both} each of the intervals of length~$u_n$ to the right and left of~$t$ has~$\varsigma$ mass comparable to~$1/Q$. Each doubling away from~$t$ increases that mass by a factor bounded away from one by Theorem~\ref{d:doubling}. This proves the first assertion. In particular~$|t_q|\le5/4$ for large~$n$. Since~$u_n\le u_s$ for~$s\le n$, the masses of the intervals of radius~$u_s$ about~$t_q$ and~$t$ are comparable by finitely many doublings. Hence~$s\dd_{t_q}(u_s)\asymp Q_s$ for large~$s$. Convexity at zero in the scale equation gives the middle comparison, and bounded lengths follow by compactness. Use~\eqref{u:timeR} from length~$n$ onward for the last assertion.

Divide the strip of length~$N$ into~$m$ independent strips of length~$L$, called layers. Each joining column has two copies, one for each layer, with all vertical edges there omitted. Allow a directed transition of cost zero from each exit site to the entrance site at the same height in the next layer. Ordinary edges can be traversed in either direction. A \emph{cut} is a joining column, with the transition specifying where we cut a walk. We also call the exterior faces cuts. Walks between cuts use just the intervening layers. At the ends of the interval use the appropriate copies, entering on the left and exiting on the right. Omitting transitions projects a walk to an ordinary lattice walk with the same c
… [12350 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:29:05</summary>

````text
<current_time_reminder>It is 2026-12-13 09:29:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:30:16*

````text
exec
await eval(load("tx"))("layers",String.raw`
Here are three further consequences which will be useful when we change the environment near~$o$. Throughout, enlarge~$B$ by any fixed amount before applying the proposition.
\begin{enumerate}
\item All walks with endpoints in the square, with no bound on cost, have scaled cost at least~$-C_B^*$. For endpoints within time~$v\le1$ of one another the bound improves to
\begin{equation}\label{l:short}
 -C_B^*(v+L/r)^\alpha\,.
\end{equation}
Use~\eqref{l:lin}, \eqref{l:joint} on the whole walk with~$l$ between~$L$ and~$vr+2L$. For two cuts within this time difference there is also an upper bound~$C_B^*(v+L/r)^\alpha$ on the ordinary minimum if the transverse coordinates agree up to rounding. Use~\eqref{l:up} and~\eqref{l:joint}.
\item For a modified layer as in Definition~\ref{i:options} use the same interval tests with the modified weights, taking the larger~$Z_r$. The walk bounds and~\eqref{l:short} allow also the displacement at zero cost. Split at the displacement when applying~\eqref{l:lin}. When bounding the maximum height, include both heights at the split in that maximum. The sum of the linear terms still bounds the maximum up to an additive constant in the inequality for~$M_0$, since~$d/W_r\le C(L/r)^{2\rho}$. The motion bound absorbs this term also. To get~\eqref{l:short} with the split, one may first assume the cost is nonpositive to bound the height at the split.
\item All bounds on pieces in a given time interval of whole layers persist under arbitrary changes in other layers. In fact the minimum between its cuts and every walk cost there depend only on weights in the interval.
\end{enumerate}

\subsection{Connections inside a layer}\label{l:ends}

With overwhelming probability, the following holds for all sites in~$[-n^4,n^4]^2$ in either layer copy. Connect to such a site from the initial face of its layer and from it to the final face, using on each face the rounded intersection with the line of slope~$t$ through the site. Each connection can be taken with reduced cost at most~$P_* Q_L$ and transverse distance from the line at most~$P_* W_L$. The assertion holds also for any polynomial list of fixed modifications of layers as above.

Indeed at time differences~$l\ge2$ use~\eqref{g:compact} in the shorter strip with the two vertical faces omitted. When~$l=1$ use a horizontal edge and a bounded vertical piece in the interior column. At~$l=0$ take the empty connection. To bound transverse distances split each connection at a visit of maximum absolute offset and use~\eqref{l:lin} with~\eqref{l:sub} at length~$L$ on the two parts, absorbing the logarithm. The uniformity follows by polynomial unions, since for each fixed choice the modified layer has the original law.

In particular, at the radii~\eqref{l:radii} these connections have upper cost and transverse change~$o(1)$ in scaled units. In a bounded square about~$o$ with~$Z_r$ bounded we can therefore join even sites inside layers at a fixed positive scaled time separation, with both cost and transverse range bounded. Complete the end portions and apply Proposition~\ref{l:compact} between the resulting cuts.

\subsection{Walks with a tilted free terminal}

Use now the tilt~$q$ of~\eqref{h:window}, and set~$t'=t_q$. Denote the quantities defined using~$t'$ by primes. On any interval of whole layers in~$[0,N]$ consider the problem with fixed start at the initial cut and any height at the terminal cut, minimizing~$A'$. This is equivalent to using the terminal price in~\eqref{i:H} and minimizing~$A$, up to an additive constant at each start.

\begin{proposition}\label{l:whole}
Fix~$A_0>0$. With overwhelming probability the following holds simultaneously on all such intervals, at every starting height of absolute value at most~$n^3$ and every~$s_0\in[L,N]$ up to the length of the interval. For every walk of slack~$(\log n)^{A_0}Q'_{s_0}$ and every portion~$\pi$ between cuts at time distance~$s\ge s_0$, with displacement~$w$,
\begin{equation}\label{l:all}
 |P'(w)|\le P_* W_s'\,,\qquad |A'(\pi)|\le P_* Q_s'\,.
\end{equation}
For~$s_0=L$ all visits in a layer are within transverse distance~$P_* W_L'$ of its starting line of slope~$t'$. These conclusions also hold in unprimed units at lengths at most~$n$.
\end{proposition}

\begin{proof}
Use~\eqref{l:sub} in primed units on the whole interval~$[0,N]$, with line through the given start, and take a polynomial union with polylogarithmic parameters. At the full length~$l$ of a problem the central competitor has cost at most~$P_* Q_l'$ by~\eqref{l:up}. The same bound with a larger power applies to the walk. Thus~\eqref{l:lin} controls the terminal displacement in units~$W_l'$ up to a polylogarithmic factor, absorbing the logarithm as before. Splitting at any visit gives the corresponding position and absolute subwalk cost bounds in units of~$l$. By~\eqref{l:shape}, all portions between cuts have slopes within~$u_{**}$ of~$t'$, since~$P_* Q_N'=o(L)$.

Starting with a portion as in the statement, double its length by adjoining the same length at either end as long as possible within the walk. When this stops, each remaining piece is shorter than the enlarged portion, so it has reached at least a third of the whole length. Apply~\eqref{l:iterate} in reverse order. At each step the errors in~\eqref{l:sub} divided by the unit at that length are bounded by a polylogarithm, since all the locations are polynomially bounded. This holds for the slack as well by monotonicity of~$Q_s'$. This proves the displacement bound. Apply~\eqref{l:shape}, \eqref{l:up} and replacement for the cost. Split the crossing of a single layer as above to control all its visits when~$s_0=L$.

Finally use~\eqref{h:tilts} and~$u_n\le u_s$ for~$s\le n$. The additional displacement is at most~$Cs u_n\le C W_s$, and the change in the linear form on the displacement is at most
\begin{equation*}
 s e_t(t'-t)+|q-p|\,|P'(w)|\le P_* Q_s
\end{equation*}
by~\eqref{g:upper}. This proves th
… [5033 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:30:16</summary>

````text
<current_time_reminder>It is 2026-12-13 09:30:16 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:30:22 UTC

The lattice manuscript now gives a single proof of the local motion estimate used in several later arguments. It shows how to turn a logarithmic bound on a long path into a fixed bound near a chosen point. I’ve also removed the draft line from its title page.

*Tool call — 2026-12-13 09:30:22*

````text
exec
store("b10",load("b9")+" layers")
await eval(load("build"))(load("b10"))
await eval(load("checkbk"))("layers")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.1 seconds
Output:

test words 49523 lines 4351 labels 479
unused 125 a:all, a:count, a:margin, a:sec, a:sparse, b:D, b:heavysec, basics, c:J, c:contact, c:integration, c:move, c:regular, c:top, d:all, d:fast, d:gain, d:price, d:red, d:region, d:sec, d:span, f:extremes, f:firstwidth, f:flat, f:rate, f:select, f:widths, g:rough, h:cuts, h:exchange, h:spacing, i:C, i:D, i:K, i:Y, i:choice, i:coefficient, i:det, i:goal, i:level, i:match, i:sites, i:sum, i:sumY, i:tel, intro, j:cost, j:dual, j:dyadic, j:iterate, j:join, j:loc, j:profile, j:sec, j:shift, j:weak, j:weakthm, k:cover, k:many, k:mom, k:product, l:center, l:contract, l:coords, l:ends, l:freq, l:freqsec, l:local, l:motion, l:sec, main:bm, main:coll, main:fast, main:proc, main:wandl, main:wandu, n:projection, n:scale, n:soft, n:support, p:concl, p:mean, p:pinchange, q:natural, q:steps, r:finite, r:one, 
unused source 11 AB, ABG, ABI, AD, Ale, DCTT, DEP, Mar, RSZZ, vBK, zhang
Output written on test.pdf (112 pages, 981687 bytes).
Pages:           112
File size:       981687 bytes

over target  src/layers.tex:157 proposition []: 138 words (target 100)
over target  src/layers.tex:221 proposition []: 118 words (target 100)
over target  src/layers.tex:247 lemma []: 150 words (target 100)
shape: 6 environments, 0 over word cap, 0 over reference cap, 3 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:30:25</summary>

````text
<current_time_reminder>It is 2026-12-13 09:30:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:30:28*

````text
exec
await eval(load("b"))("nl -ba ../../portal.tex|sed -n '47,310p'; cat ../portal-check.md",6901)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 7390)
Total output lines: 270

    47	  \nu(\{0\})<p_c &\text{if }\tau_*=0,\\
    48	  \nu(\{\tau_*\})<\vec p_c &\text{if }\tau_*>0 .
    49	 \end{cases}
    50	\end{equation}
    51	The thresholds are for ordinary and oriented bond percolation. Write~$\mu$ for the time constant, set~$g(t)=\mu(1,t)$, fix~$|t|\le1$, and put
    52	\[
    53	 P(v)=v_2-tv_1,\qquad \ell(v)=g(t)v_1+g'(t)P(v).
    54	\]
    55	For a walk from~$x$ to~$y$ use the reduced cost
    56	\[
    57	 A(\pi)=\sum_{e\in\pi}\tau_e-\ell(y-x)
    58	\]
    59	with multiplicities in the sum. The estimates use the scales
    60	\begin{equation}\label{scales}
    61	 d_t(u)=\tfrac12(g(t+u)+g(t-u))-g(t),\qquad
    62	 s d_t(Q_s^2/s)=Q_s>0,\qquad W_s=Q_s^2 .
    63	\end{equation}
    64	We use the strict convexity and differentiability result of~\cite{use}. Constants here are uniform in the indicated slopes.
    65	
    66	\paragraph{Layers.}
    67	Time is the first coordinate. Divide a vertical strip of length~$N$ into layers of integer length~$L$ dividing~$N$, omitting the vertical edges on each of their faces. Walks cross the layers in order with arbitrary motion inside each one. More precisely, use separate copies of the layers, and a directed transition of cost zero from each exit site to the identical entrance site of the next layer. All ordinary edges can be traversed in either direction. A walk can visit a face in its own layer more than once. We count common edges only among ordinary edges. Subwalks can begin and end at arbitrary sites in the appropriate layer copies. The reduced cost uses the physical displacement. All transitions have zero displacement.
    68	
    69	Consider two problems~$J=1,2$ across the full strip, with values
    70	\begin{equation}\label{cost}
    71	 U_J=\inf_{\pi:a\to b}\{f_J(a)+A(\pi)+g_J(b)\},
    72	\end{equation}
    73	where~$a,b$ lie on the two outside faces. The initial and terminal functions~$f_J,g_J$ can be arbitrary real or~$+\infty$ prices. They are charged separately. We require the infima to be finite almost surely. We call a walk for problem~$J$ within~$v$ of its infimum a walk of slack~$v$. Cutting a walk at a layer boundary means cutting at its directed transition there. The two copies of a site at the cut have the same location and their connecting transition costs zero.
    74	
    75	\paragraph{Potential locations.}
    76	Take an integer~$r$ divisible by~$L$, with~$r$ sufficiently large and
    77	\begin{equation}\label{lengths}
    78	 r^{9/10}\le L\le r/C_* .
    79	\end{equation}
    80	The constant~$C_*$ can be taken sufficiently large depending on the fixed parameters of the result. Take a finite family~$\mathcal Z$ of lattice points~$z=(u,y)$ on joining columns, at least~$20r$ in time from either end. Require at most~$D_0$ points in any rectangle of lengths~$r,W_r$ in coordinates~$(v_1,P(v))$. Put
    81	\[
    82	 \Qz=\{v: u\le 
… [24750 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:30:28</summary>

````text
<current_time_reminder>It is 2026-12-13 09:30:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:30:35*

````text
exec
await eval(load("b"))("sed -n '181,208p' ../../portal.tex; grep -A8 -B8 -n -E '\\\\label\\{d:span\\}|\\\\label\\{d:amp\\}|\\\\label\\{d:units\\}' src/doubling.tex; grep -A7 -B3 -n '\\\\label{g:trial}' src/profiles.tex; grep -n -E 'monotone|quantile|b:bk|s:bk|one.*moment' src/{basic,stability,pin}.tex | head -32")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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
1-\section{The mass of adjacent intervals}\label{d:sec}
2-
3-We have so far related a random scale to
… [6110 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:30:35</summary>

````text
<current_time_reminder>It is 2026-12-13 09:30:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:30:41*

````text
exec
await eval(load("b"))("grep -hEo '\\\\label\\{[^}]*' src/*.tex|cut -d'{' -f2|cut -d: -f1|sort | uniq -c; sed -n '92,103p' src/basic.tex; grep -n -Ei 'coupl|quantile|decreasing event' src/{negative,zero,stability}.tex; cat notes/figures.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

      1 R
      1 U
      1 W
     22 a
     13 b
      1 basics
     26 c
      1 contacts
     36 d
     26 f
      5 fig
     22 g
     23 h
     28 i
      1 intro
     24 j
     15 k
     30 l
     10 main
     12 n
     10 p
     11 q
     13 r
      1 rates
      1 redraw
     32 s
      5 th
     77 u
     19 w
     12 z

The distinction between~$T$ and~$T^+$ permits a useful extension. Suppose~$x,y$ are a distance of order~$r$ apart and a path joining them has cost at most~$\mu(y-x)+o(r)$. A lower bound~$T^+(x,y)\ge\mu^+(y-x)-o(r)$ alone guarantees order~$r$ heavy edges on the path. By~\eqref{b:tail} this lower bound, even with error~$r^{3/4}$, holds simultaneously for polynomially many prescribed pairs with overwhelming probability.

\subsection{Two product inequalities}\label{b:product}

We use positive association for increasing events and also for decreasing events, always with respect to the edge weights. For two increasing functions the statement follows for one coordinate by taking the expected product of the differences on two independent copies. Iterating conditional expectations gives the finite product statement. Approximation by conditional expectations on increasing finite sets of coordinates gives the countable case. In particular we may concatenate events of cheap connections at deterministic locations at a probability at least the product, even where the sets of edges overlap.

In the other direction we use the van den Berg--Kesten inequality~\cite{BK}. Suppose each of finitely many events asks for a path satisfying an upper bound on its cost. The allowed paths and the bound on each are deterministic. The probability of witnessing all the events on edge-disjoint paths is at most the product of their probabilities. Different paths can visit the same vertex. The statement also applies to a walk, with the whole set of edges used by that walk serving as its witness.

Here are details for general weights. It suffices to treat finite lists of possible walks and non-strict inequalities, by exhaustion and approximation of strict bounds from below. Represent the weights by quantiles of independent uniform variables. Approximate each uniform variable from below by its first~$l$ binary digits, using the lower endpoint of the support for quantile zero. The resulting variables increase to the given weights almost surely, since the quantile function has at most countably many discontinuities. The events for these approximations are decreasing in independent bits. Disjoint paths use disjoint sets of bits. Apply~\cite{BK} with the order of the bits reversed, iterating the inequality since disjoint occurrence of increasing events is increasing. Then let~$l\to\infty$. This argument allows the same event to appear several times.

\subsection{Strip conventions and planarity}\label{b:strips}
src/stability.tex:99:Independently mark each retained box with probability~$\theta=m^{-\gamma}/\sqrt{N_0}
… [3985 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:30:41</summary>

````text
<current_time_reminder>It is 2026-12-13 09:30:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:31:54*

````text
exec
await eval(load("bf"))("notes/figures.md",`Fig e:forcing. Question. How can one mark a location while preserving the original disjoint prefixes? Draw two types a_J→b_J within time [-2,2] connected through one common segment of saving H in new band [0,1/2], within expanded P_1, endpoints in P_0. Original paths dotted gray, new lower solid/upper dashed share green (show using common segment). Left ends u−4r, a cut −2, region [u,u+r], outside [−20,20] omitted. Geometric ratios horizontal exact, vertical bounded by 5 with location 10; terminal paths may differ because prices allowed. Caption states existence and universal cut. 
`,">>")
await eval(load("tx"))("approach",String.raw`\section{How many places can two paths approach?}\label{e:sec}

We now have enough control of motion to study where two paths first meet. A pair of optimal paths may approach many times before meeting. More importantly the paths involved in~\eqref{i:X} can vary with the lag and with the layer we are looking at. We will count all locations at which \emph{some} pair of nearly optimal paths can approach, with an added test of high probability in the box being counted.

Our method is to change the weights inside a short strip so that every pair of nearly optimal paths must meet there. We can still use the old disjoint initial pieces of the paths. These two properties together identify the strip up to a bounded number of choices. We will also see why it helps to distinguish a large saving from two disjoint savings in the same box.

\subsection{The count at a single scale}

For this section and the next take two layered problems of the form
\begin{equation}\label{e:value}
 U_J^*=\inf_{\pi:a\to b}\{f_J(a)+A(\pi)+g_J(b)\}\,,\qquad J=1,2\,.
\end{equation}
The endpoints lie on the two exterior faces, and the prices can be any real or~$+\infty$ functions with both infima finite almost surely. We charge the two ends separately. The problems of~\eqref{i:level} are particular cases. The slack of a walk is measured from the infimum of its own problem.

Let~$r\le N_*$ be a multiple of~$L$. In estimates for large~$n$ we will take~$r/L$ larger than a sufficiently large constant. Let~$\mathcal Z$ be a finite family of sites~$z=(u,y)$ on cuts at least~$20r$ in time from either end. Require at most~$D_*$ sites in any rectangle of lengths~$r,W_r$ in coordinates~$(v_1,P(v))$. Put
\begin{equation}\label{e:box}
 \mathcal B_z=\{v:u\le v_1\le u+r,\ |P_z(v)|\le4 W_r\}\,,\qquad
 P_z(v)=P(v-z)\,.
\end{equation}
A box uses just the layers of the indicated time range, with ordinary edges having both endpoints in the box. In particular at the ends it uses the appropriate layer copies. A walk in the box stays there and uses the transitions in their prescribed order. A segment may start and end at arbitrary sites in their given layer copies. Intersections of walks counted below mean common ordinary edges.

Fix~$C_0\ge10$. Let~$E_z(C_0)$ require two walks, one for each problem, as follows.
\begin{enumerate}
\item They have slack at most~$C_0 Q_r$. They have no common ordinary edge before the cut at~$u-4r$.
\item In the layers of~$[u-20r,u+20r]$ both walks lie in~$|P_z|\le C_0 W_r$.
\item On either walk write~$a_J,b_J$ for its sites at cuts~$u-2r,u+2r$. The part between them has reduced cost at least~$-C_0 Q_r$. There are walks from~$a_J$ to every site~$v$ of~$\mathcal B_z$ and from~$v$ to~$b_J$, each of reduced cost at most~$C_0 Q_r$ and staying in~$|P_z|\le C_0 W_r$.
\end{enumerate}

We may fix arbitrary nonnegative weights outside the union of the boxes, and prices given these outside data. Use independent weights of law~$\nu$ on the union of the boxes, requiring finiteness of the two infima under this law.

\begin{proposition}\label{e:moment}
For every integer~$j\ge1$ and~$\epsilon>0$ there are events~$G_z$, each using only the ordinary weights of~$\mathcal B_z$, such that
\begin{equation}\label{e:mom}
 \PP(G_z)\ge1-\epsilon\,,\qquad
 \E\left(\sum_{z\in\mathcal Z}\one_{E_z(C_0)\cap G_z}\right)^j\le C\,.
\end{equation}
The tests are independent of the prices, the choice of other boxes and the fixed data. The bound and the lower thresholds for~$n,r/L$ depend only on~$C_0,D_*,j,\epsilon$ and the law.
\end{proposition}

In particular the bound is independent of the number of layers in the whole problem. We will use the estimate for~$j=2$ conditionally on the weights outside a larger box. We first construct the local change, then calculate its effect on the two infima.

\subsection{One saving in a short strip}

For a segment write its saving as~$-A(\pi)$. We first note that for~$L\le l\le N_*$ a multiple of~$L$, a layered crossing between given sites within one vertical unit of a line of slope~$t$ has probability at least~$c_1>0$ of being possible with
\begin{equation}\label{e:trial}
 A(\pi)\le -c_1 Q_l\,,\qquad \text{vertical distance from the line}\le C_1 W_l\,.
\end{equation}
Indeed use~\eqref{g:trial} for the cost and~\eqref{h:pinned} to pass to layers, with an error~$o(Q_l)$. Proposition~\ref{l:compact} at a fixed comparable scale gives the range bound, or one can split at an extreme visit and use~\eqref{l:lin}, \eqref{l:sub} in the crossing interval. By first taking~$C_1$ large this loses as little probability as desired.

Use a band of whole layers starting at~$u$ with length at most~$r/2$, to be specified. Within this band put
\begin{equation}\label{e:bands}
 P_0=\{|P_z|\le W_r\}\,,\qquad P_1=\{|P_z|\le3 W_r\}\,.
\end{equation}
These two sets are used only in this section. We want a change of weights in the smaller set. It will take the product law to a law of bounded density relative to that same law. It will never increase any weight.

\begin{lemma}\label{e:make}
Given~$M_0\ge1$, $\xi>0$, there are such a band and a random change using only~$P_0$ and fresh randomness, a constant~$H_{\max}$ and a deterministic~$h$ with~$2 M_0 Q_r\le h\le H_{\max} Q_r$ with the following properties. On inputs in an event~$G_z^*$ tested in~$P_1$ of probabili
… [5328 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:31:54</summary>

````text
<current_time_reminder>It is 2026-12-13 09:31:54 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:31:59 UTC

I’ve written the argument that makes a meeting likely in a chosen box. It uses a threshold at which one unusually cheap crossing is much more likely than two disjoint ones. The proof allows atoms in the weight distribution. I’ll illustrate how the change preserves the two paths’ disjoint initial pieces.

*Tool call — 2026-12-13 09:32:49*

````text
exec
await eval(load("tx"))("approach",String.raw`
\subsection{Forcing an intersection while keeping the prefixes}

Apply Lemma~\ref{e:make} with~$M_0=100 C_0$. Write~$F_z(C_0)$ for the following two conditions in a given environment.
\begin{enumerate}
\item Some pair of walks, one for each problem, has slack at most~$8 C_0 Q_r$, has no common ordinary edge before~$u-4r$ and satisfies the location bound of item~2 of~$E_z(C_0)$.
\item Every pair of walks, one for each problem, with slack at most~$8 C_0 Q_r$ has a common ordinary edge in~$\mathcal B_z$.
\end{enumerate}
The advantage of this event is the deterministic bound
\begin{equation}\label{e:mult}
 \sum_{z\in\mathcal Z}\one_{F_z(C_0)}\le C(C_0,D_*)\,.
\end{equation}
Indeed, if it holds at two points with times~$u\le u'$, then~$u'-u\le5r$. Otherwise the disjoint pair for the later point would have to meet in the earlier box before the cut where disjointness is required. The pair for the earlier point must use an edge of the later box within its location bound. The transverse coordinates of the points therefore differ by at most~$(C_0+4)W_r$. Use the packing assumption.

\begin{lemma}\label{e:effect}
Suppose~$E_z(C_0)$ holds before the change and all three conclusions of Lemma~\ref{e:make} hold after it. Then~$F_z(C_0)$ holds after the change. The drop of either infimum is at most~$(H_{\max}+4C_0) Q_r$. Moreover every old event~$E_w(C_0)$ implies the new event~$E_w(C'_0)$ with~$C'_0=H_{\max}+10 C_0$.
\end{lemma}

\begin{figure}[tb]
\centering
\begin{tikzpicture}[x=1.85cm,y=.334cm,font=\small]
 \fill[window!45] (0,-4) rectangle (1,4);
 \draw[thin,guide] (0,-4) rectangle (1,4);
 \fill[window] (0,-3) rectangle (.5,3);
 \draw[thin,guide,dotted] (0,-3) rectangle (.5,3);
 \fill[saving!18] (0,-1) rectangle (.5,1);
 \draw[thin,guide] (0,-1) rectangle (.5,1);
 \node at (.74,3.3) {$\mathcal B_z$};
 \node at (.24,2.14) {$P_1$};
 \node at (.23,-2.14) {$P_0$};
 \draw[thin,guide] (.23,-1.69)--(.23,-.83);
 \foreach \a/\h in {-4/{u-4r},-2/{u-2r},0/u,1/{u+r},2/{u+2r}}{
   \draw[trace] (\a,-5.2)--(\a,-4) (\a,4)--(\a,5);
   \node[below] at (\a,-5.2){$\h$};}
 \foreach \a in {-4,-2,2}{\draw[trace] (\a,-4)--(\a,4);}
 \draw[guide,densely dotted,thick] (-2,-2.6)--(-1.32,-2.42)--(-.6,-3.23)--(.74,-3.61)--(1.46,-2.17)--(2,-2.85);
 \draw[guide,densely dotted,thick] (-2,2.74)--(-1.46,3.27)--(-.67,2.74)--(.77,3.67)--(1.35,2.16)--(2,2.98);
 \draw[pathA] (-4.55,-4.18)--(-3.74,-3.42)--(-3.14,-3.82)--(-2.51,-3.02)--(-2,-2.6)--(-1.4,-1.22)--(-.86,-1.53)--(-.27,-.55)--(.048,-.24) (.453,.33)--(.77,-.73)--(1.12,-.38)--(1.61,-2)--(2,-2.85)--(2.42,-3.42);
 \draw[pathB] (-4.55,3.15)--(-3.62,4.17)--(-3.07,2.62)--(-2.65,3.36)--(-2,2.74)--(-1.58,1.71)--(-1,1.83)--(-.48,.57)--(-.26,.94)--(.048,-.24) (.453,.33)--(.86,1.51)--(1.31,1.28)--(1.62,2.47)--(2,2.98)--(2.42,3.76);
 \draw[saving,line width=2pt,line join=round] (.048,-.24)--(.13,.21)--(.23,.05)--(.29,.52)--(.36,.14)--(.453,.33);
 \foreach \a/\b/\Name in {-2/-2.6/a_1,-2/2.74/a_2,2/-2.85/b_1,2/2.98/b_2}{
    \node[markpoint] at (\a,\b) {};
    \ifdim\b pt<0pt \node[below,fill=white,inner sep=1.5pt] at (\a,\b-.35) {$\Name$};
    \else \node[above,fill=white,inner sep=1.5pt] at (\a,\b+.35) {$\Name$};\fi}
 \draw[flow,guide] (1.14,0)--(.44,.16);
 \node[right] at (1.08,0) {saving $H$};
\end{tikzpicture}
\caption{A pair witnessing the first condition of~$F_z(C_0)$. The dotted parts of the old walks can be replaced by connections through the same segment of saving~$H$. Other nearly optimal walks may use different segments. The second condition follows because two disjoint large savings are excluded in~$P_1$.}\label{fig:forcing}
\end{figure}

\begin{proof}
Put~$B_0=C_0 Q_r$ and, locally in this proof, write~$U_J$ and~$U'_J$ for the infima before and after the change. For each of the two old walks let~$l_J$ be its initial cost through~$a_J$ including its initial price, and~$r_J$ its final cost from~$b_J$ including its terminal price. By the lower bound on the intervening cost,
\begin{equation}\label{e:outside}
 l_J+r_J\le U_J+2 B_0\,.
\end{equation}
Any old prefix ending at any~$v$ of~$\mathcal B_z$ has cost including the initial price at least~$U_J-r_J-B_0$, by continuing from~$v$ to~$b_J$ along the given connection. Similarly any old suffix starting at any~$w$ of the box has cost including the terminal price at least~$U_J-l_J-B_0$. Adding gives a lower bound of~$U_J-4 B_0$ for the sum of any such prefix and suffix. This is where the separate prices enter. Also, every old segment between any two sites of~$\mathcal B_z$, even if it leaves the box, has reduced cost at least~$-4B_0$. Insert it between the two connections from and to the witnesses and use~\eqref{e:outside}.

Let~$H$ be the greatest saving after the change among segments from~$P_0$ to~$P_0$ in~$P_1$. This maximum exists by erasing loops, and
\begin{equation}\label{e:H}
 200 B_0\le h\le H\le H_{\max} Q_r\,.
\end{equation}
We claim that any segment between sites of~$P_0$ in the band that leaves~$P_1$ has nonnegative reduced cost after the change. List in order its visits to~$P_0$. Between successive visits, mark each part that leaves~$P_1$. On a marked part take the initial piece to the site just before the first exit and the final piece from the site just after the last return. Each costs at least~$4H_{\max} Q_r$ by Lemma~\ref{e:make}, since the sites at the side have~$|P_z|\ge3W_r-2$. The middle piece uses no changed edge and costs at least~$-4 B_0$ by the old bound. For~$j\ge1$ marked parts the remainder consists of at most~$j+1$ segments confined to~$P_1$, each costing at least~$-H_{\max} Q_r$. This proves the claim, allowing any number of exits.

Now a new walk through~$P_0$ has unchanged prefix to its first visit and unchanged suffix from its last. The piece in between stays in the band by the order of the layers, and costs at least~$-H$ by the claim. Walks avoiding~$P_0$ are unchanged. Conversely we may use the two original walks up to~$a_J$ and after~$b_J$, connecti
… [1235 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:32:50</summary>

````text
<current_time_reminder>It is 2026-12-13 09:32:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:33:10*

````text
exec
await eval(load("tx"))("approach",String.raw`
\subsection{Higher moments}

\begin{proof}[Proof of Proposition~\ref{e:moment}]
Induct on~$j$, counting the zeroth moment as one with no test. Fix~$C_0$ and use Lemma~\ref{e:make} with~$M_0=100 C_0$, $\xi=\epsilon/2$. Apply the induction hypothesis for moment~$j-1$ with~$C'_0$ of Lemma~\ref{e:effect} and exceptional probability~$\epsilon/2$. Write its tests as~$G_z^-$. Take
\begin{equation*}
 G_z=G_z^*\cap G_z^-\,,\qquad
 Z=\sum_z\one_{E_z(C_0)\cap G_z}\,,\qquad
 Z^-=\sum_z\one_{E_z(C'_0)\cap G_z^-}\,.
\end{equation*}
The thresholds are satisfied for sufficiently large~$r/L,n$. The probability of~$G_z$ has the asserted lower bound.

Use the change separately for each~$z$. On the old event~$E_z(C_0)\cap G_z$ the conclusions of Lemma~\ref{e:effect} hold with conditional probability at least~$1/2$. On this success the new value of~$Z^-$ is at least the old~$Z$ minus a constant~$C_4$ depending only on the packing. Indeed all the tests~$G_w^-$ in boxes disjoint from~$\mathcal B_z$ are unchanged and the approach conditions are preserved with the increased tolerance. The remaining boxes are bounded in number. Consequently
\begin{align*}
 \E Z^j
 &=\sum_z\E\big[\one_{E_z(C_0)\cap G_z} Z^{j-1}\big]\\
 &\le C \sum_z \E\big[\one_{F_z(C_0)}(C_4+Z^-)^{j-1}\big]\\
 &\le C'\E(C_4+Z^-)^{j-1}\le C''\,.
\end{align*}
The second line uses the conditional probability of success and the bounded density of the output law for each~$z$, dropping the old event. The last line uses~\eqref{e:mult} and induction. In particular we need no invariance of the old test under changes in its own box. All comparisons take place inside the specified independent edge set.
\end{proof}

Here is the conditional consequence we will use. Let~$\mathcal H$ represent exterior data as in the proposition, and suppose~$\mathcal H_z\supset\mathcal H$. For an event~$B$ and a fixed~$\theta>0$ put
\begin{equation*}
 D_z=\{\PP(E_z(C_0)\cap G_z\cap B\mid\mathcal H_z)\ge\theta\}\,.
\end{equation*}
Then
\begin{equation}\label{e:project}
 \sum_z\PP(D_z\mid\mathcal H)
 \le C\theta^{-1} \PP(B\mid\mathcal H)^{1/2}\,.
\end{equation}
Indeed, by the tower property the left side is at most~$\theta^{-1}\E[Z\one_B\mid\mathcal H]$. Use Cauchy--Schwarz and~\eqref{e:mom} with~$j=2$. In particular the cost of summing over the various boxes is a fixed factor even if we take the boxes much smaller than the region left random by~$\mathcal H$. The event~$B$ is common to all these boxes.
`)
store("b11",load("b10")+" approach")
await eval(load("build"))(load("b11"))
await eval(load("checkbk"))("approach")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 4.0 seconds
Output:


test words 52172 lines 4565 labels 499
unused 128 a:all, a:count, a:margin, a:sec, a:sparse, b:D, b:heavysec, basics, c:J, c:contact, c:integration, c:move, c:regular, c:top, d:all, d:fast, d:gain, d:price, d:red, d:region, d:sec, e:bands, e:box, e:project, e:sec, e:value, f:extremes, f:firstwidth, f:flat, f:rate, f:select, f:widths, g:rough, h:cuts, h:exchange, h:spacing, i:C, i:D, i:K, i:Y, i:choice, i:coefficient, i:det, i:goal, i:match, i:sites, i:sum, i:sumY, i:tel, intro, j:cost, j:dual, j:dyadic, j:iterate, j:join, j:loc, j:profile, j:sec, j:shift, j:weak, j:weakthm, k:cover, k:many, k:mom, k:product, l:center, l:contract, l:coords, l:ends, l:freq, l:freqsec, l:local, l:motion, l:sec, main:bm, main:coll, main:fast, main:proc, main:wandl, main:wandu, n:projection, n:scale, n:soft, n:support, p:concl, p:mean, p:pinchange, q:natural, 
unused source 11 AB, ABG, ABI, AD, Ale, DCTT, DEP, Mar, RSZZ, vBK, zhang
Output written on test.pdf (117 pages, 1015360 bytes).
Pages:           117
File size:       1015360 bytes

OVER CAP  src/approach.tex:56 lemma []: 170 words (cap 150)
shape: 3 environments, 1 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:33:14</summary>

````text
<current_time_reminder>It is 2026-12-13 09:33:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:33:18*

````text
exec
await eval(load("b"))("python3 - <<'PY'\nimport fitz\nfor i,p in enumerate(fitz.open('out/test.pdf')):\n if 'Figure 6.' in p.get_text(): print(i+1)\nPY")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ModuleNotFoundError: No module named 'fitz'

1
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:33:18</summary>

````text
<current_time_reminder>It is 2026-12-13 09:33:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:33:20*

````text
exec
await eval(load("b"))("grep 'fig:forcing' out/test.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\newlabel{fig:forcing}{{6}{115}{A pair witnessing the first condition of~$F_z(C_0)$. The dotted parts of the old walks can be replaced by connections through the same segment of saving~$H$. Other nearly optimal walks may use different segments. The second condition follows because two disjoint large savings are excluded in~$P_1$.\relax }{figure.caption.594}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:33:20</summary>

````text
<current_time_reminder>It is 2026-12-13 09:33:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:33:22*

````text
exec
await eval(load("bv"))([115],918)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:33:23</summary>

````text
<current_time_reminder>It is 2026-12-13 09:33:23 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:33:27 UTC

The new figure shows which pieces of the old walks survive and where the two replacements meet. The accompanying proof now separates the deterministic counting argument from the probability estimate, so readers can see why the bound is independent of the total length of the strip.

*Tool call — 2026-12-13 09:33:31*

````text
exec
await eval(load("te"))("approach",s=>s.replace("(.74,3.3)","(.75,2.54)").replace("These two sets are used only in this section. We want a change of weights in the smaller set. It will take the product law to a law of bounded density relative to that same law. It will never increase any weight.",String.raw`These two sets are used only in this section. We seek a random change using only weights of~$P_0$ and fresh randomness, taking the product law to a law of bounded density relative to it, and never increasing a weight. In the next lemma all constants, including the density bound and lower thresholds for~$n,r/L$, may depend on~$M_0,\xi$ and the law only.`).replace("such a band and a random change using only~$P_0$ and fresh randomness","a band and change as above").replace("All constants, the density bound and the lower thresholds for~$n,r/L$ can depend on~$M_0,\\xi$ and the law only.\n",""))
await eval(load("checkbk"))("approach")
await eval(load("b"))("nl -ba ../../encounters.tex|sed -n '83,388p'; cat ../encounters-check.md",8517)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


over target  src/approach.tex:56 lemma []: 142 words (target 100)
shape: 3 environments, 0 over word cap, 0 over reference cap, 1 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

Warning: truncated output (original token count: 9765)
Total output lines: 310

    83	Here the prices are deterministic. For a cut site~$o$ write~$P_o(v)=P(v-o)$. Take
    84	\[
    85	 n=k^{20},\qquad L=k^{19},\qquad N\le3 n^{1.01}
    86	\]
    87	as in~\cite{layers}, for large integer~$k$. Use~$d=\lfloor W_L\rfloor$. The locations we count are the points~$o=(iL,jd)$ with integer~$i,j$ and~$|jd|\le n^3$. Fix~$0<\lambda_1<\lambda_2<1/20$, $0<\upsilon<\lambda_1/2$ and~$A_0\ge1$. Let
    88	\begin{equation}\label{radii}
    89	 \RR=\{2^a L: a\in\Z,\ n^{1-\lambda_2}\le 2^a L\le n^{1-\lambda_1}\},
    90	 \qquad R_*=2 n^{1-\lambda_1+\upsilon}.
    91	\end{equation}
    92	Only locations at time distance at least~$R_*$ from the two ends are used. Set~$P_n^*=(\log n)^{A_0}$.
    93	
    94	\paragraph{Encounters.}
    95	Let~$\EE$ be the set of counted locations~$o$ admitting two walks, one for each problem, with all the following properties.
    96	\begin{enumerate}
    97	\item They have slack~$P_n^* Q_L$, and their prefixes through the cut at~$o_1$ have no common ordinary edge.
    98	\item Their sites at this cut have~$|P_o|\le P_n^* W_L$.
    99	\item At each cut at time distance~$s\le R_*$ from~$o_1$, $s\ge L$, both have~$|P_o|\le P_n^* W_s$.
   100	\end{enumerate}
   101	For witnesses with a previously fixed polylogarithmic slack factor, the last bound is available for tilted free terminals by~\cite[Proposition~5.1]{layers}, with the indicated change of slope there, taking~$A_0$ sufficiently large. It is included explicitly here. Membership is by existence, and we do not select one pair in advance.
   102	
   103	\paragraph{Near minimizers at a location.}
   104	Fix an integer~$T_0\ge 4$, $D_0\ge1$ and~$0<\tau<1/4$. For~$o\in\EE$, $r\in\RR$, and~$J=1,2$ consider all walks for problem~$J$ with
   105	\begin{equation}\label{testwalk}
   106	 \text{slack }\sigma Q_r,\qquad
   107	 |P_o|\le D_0 W_r\ \text{in the layers between }o_1-(T_0+4)r,\ o_1+(T_0+4)r .
   108	\end{equation}
   109	Here~$\sigma>0$ is a fixed small number to be chosen. Say that~$r$ passes if for each~$J$ the following hold in the central interval~$[o_1-T_0r,o_1+T_0r]$.
   110	\begin{enumerate}
   111	\item In every cut of this interval the diameter of the heights of these walks is at most~$\tau W_r$.
   112	\item Each two of these walks share an ordinary edge in every subinterval of whole layers of time length at least~$\tau r$ in this interval.
   113	\end{enumerate}
   114	The two paths in a comparison have the \emph{same} problem~$J$. The disjoint prefixes defining~$\EE$ are for different problems.
   115	
   116	\begin{thm}\lab
… [31520 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:33:32</summary>

````text
<current_time_reminder>It is 2026-12-13 09:33:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:33:36*

````text
exec
await eval(load("b"))("sed -n '220,247p' ../../encounters.tex; cat src/stability.tex|sed -n '1,151p'; grep -n -E 'label\\{a:twin\\}|label\\{a:net\\}|label\\{a:margin\\}' src/stability.tex -A12",5817)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 5877)
Total output lines: 220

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
The maximum over all dyadic radii considered here still has a uniform stretched exponential tail by summation. The variables~$V_I$ are independent for distinct~$I$, since only the restrictions of the two samples to~$I$ are read. Apply the proof of~\cite[Lemma~3.2]{layers} to~$V_I$ with exponent~$\lambda/2$. This gives the required bounds in the joint sample at most radii by~\cite[Lemma~3.1 and Section~4]{layers}, using the same fixed enlargements. The overwhelming probability bounds on connections inside a layer hold in every~$\omega_r$ by the polynomial union.

For a prescribed fr
… [20417 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:33:36</summary>

````text
<current_time_reminder>It is 2026-12-13 09:33:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:33:45*

````text
exec
await eval(load("b"))("grep -n -E 'k:variation|k:typ|first visits' src/crossings.tex -A12 -B4; grep -n -E '(rare|weighted|approach|geometry|enc\\}|regular radius|renew)' ../../marks.tex -B2 -A3")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

54-
55-\begin{proof}[Proof of Theorem~\ref{k:crowd}]
56-Use~$m=\lfloor\gamma k\rfloor$ time intervals, with~$\gamma>0$ small and fixed at the end. Take~$k_0$ large enough that~$m\ge\gamma k/2$. Let~$l=\lfloor s/m\rfloor$ and take~$m$ successive lengths~$l_j$ in~$\{l,l+1\}$ with sum~$s$. Write~$s_0=0$ and~$s_j=l_1+\cdots+l_j$. Take~$\epsilon$ small enough for Lemma~\ref{k:positive} to apply. List the crossings in increasing order of their starting heights.
57-
58:At each cut~$s_j$ take the first visit by each crossing. The heights there are strictly ordered. Indeed the portions up to that first visit lie between columns zero and~$s_j$. Two disjoint paths joining the two sides in reversed order would cross by planarity. The initial face has no vertical edges and each starting vertex has degree one. The same argument applies to the terminal face. Between two successive first visits paths can backtrack. This is the reason for using full-plane costs in Lemma~\ref{k:positive}.
59-
60-Let~$y_0$ be the center of~$I$ and~$y_{ij}$ the height of crossing~$i$ at cut~$s_j$. Record
61-\begin{equation*}
62- h_{ij}=\left\lfloor\frac{y_{ij}-y_0-ts_j}{\delta W_l}\right\rfloor
63- \quad(1\le i\le k,\ 0\le j\le m)\,,\qquad
64- V(h)=\sum_{j=1}^m\sum_{i=1}^k|h_{ij}-h_{i,j-1}|\,.
65-\end{equation*}
66-The records are nondecreasing in~$i$ for every~$j$. Their initial absolute values are at most~$C_\delta m$ by~\eqref{w:growth}. For a deterministic array~$h$ the possible starting cells for all the pieces are fixed. To each piece~$\pi$ of displacement~$z$ assign
67-\begin{equation*}
68- f(\pi)=\exp\left(-\lambda\left(\frac{A(\pi)}{Q_l}
69-                    -\eta\frac{|P(z)|}{W_l}\right)\right)\,.
70-\end{equation*}
--
136-\subsection{A bound on the variation at successive cuts}
137-
138-For one path we will use a second counting argument which allows an initial interval wider than~$W_s$. Let~$m$ be a large integer with~$l=\lfloor s/m\rfloor\ge2$. Here we allow any prescribed integer lengths~$s/(2m)\le l_j\le2s/m$ with sum~$s$, using the corresponding column locations~$s_j$. For a crossing~$\pi$ write~$z_j$ for its first visit to column~$s_j$, $\pi_j$ for the piece from~$z_{j-1}$ to~$z_j$, and~$h_j=\lfloor P(z_j)/W_l\rfloor$. The reference line for these heights can be translated vertically.
139-
140:\begin{lemma}\label{k:variation}
141-Outside probability~$C e^{-c m}$, simultaneously for every simple crossing~$\pi$ with~$|P(z_0)|\le m^{1/4} W_s$ and~$A(\pi)\le m^{1/4} Q_s$,
142-\begin{equation}\label{k:var}
143- \sum_{j=1}^m\left(|h_j-h_{j-1}|+
144-       \frac{(-A(\pi_j))_+}{Q_l}\right)\le B_0 m
145-\end{equation}
146-for a fixed~$B_0$. One may test this assertion just for crossings in any deterministic subgraph, using only the weights there.
147-\end{lemma}
148-
149-\begin{proof}
150-For a full-plane path segment~$\pi'$ of displacement~$z$ between columns at one of the distances~$l_j$, set
151-\begin{equation*}
152- V(\p
… [8056 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:33:45</summary>

````text
<current_time_reminder>It is 2026-12-13 09:33:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 09:34:07</summary>

**Simplifying refresh step**

</details>

*Tool call — 2026-12-13 09:34:08*

````text
exec
await eval(load("b"))("cat notes/geometry.md; sed -n '220,230p' ../../encounters.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

09:14. Integrated Parts II–IV. d:units, d:tangent A physical (always forward), ϛ=varsigma=dg', exponents `p_0,p_1`, β0≥ρ=.1, β1<.5. d:amp stronger one cell all walks any endpoints any lengths, v≥1, w.p. 1−Ce^-cv, all walks starting anywhere in m,W_m have ≥c|P(z)|/Q_m+c z1^- Q_m/m−C (v+z1^+/m) Q_m. d:span (Portal correction), d:fast (denominator Q_{s/k}), d:positive. g:shape K(l,w)=l e_t(w/l), E_s(B)=s dd_t(Bu_s), g:lip. g:cost proves all free + opposite strip D, simultaneous 8s×R, s..4s, lower (1−ε)K−C(Z+log H)^C Q_s all slopes and upper (1+ε)K+same when |w|≤u_* l. H=2+(|Y(x)|+|Y(y)|)/W_s, g:H. g:strip d−T uniform stretched exponential, g:compact sup, g:trial elementary negative, g:root uniform g:hits tilted and pinned (ordinary strip or full plane) all visits simultaneously [s,min(2s,N)] with C exp(−c B^ω) for B W_s. g:flat, g:dual defines h, g:rough + g:holder all slopes ordinary. k:positive short interval free exponential positive via g:holder so no soft needed; k:sum,k:prod,k:mass,k:product (2 covers), k:variation+k:typ lengths [s/(2m),2s/m]. New matching disjoint construction to do notes/fan.md. a:main small and near, a:control stronger any walk with endpoints time somewhere [0,n] and |P|≤H W_n and A≤H Q_n: all visits 0..n in |P|≤C H W, subwalk A≤CHQ, mod C H M^−ρ W; exception e^-cH. a:ratio η≤1−2β1 and γ=η/10 for a:compare and twin only. a:box uniform cheap. a:compare conditional allows restricted substitutions if a:box and k:var, see after proof for layering. a:separate conditional on same control, a:net plus a:ind via product, a:twin, a:margin. 
All originally |t|≤1 extend to bounded charts. Simplification: full two-sided q=p+x/Q for |x|≤1 (possibly t_q beyond diagonal) now use |t_q|≤5/4 always and allow intermediate t' up to 3/2. All estimates conditional on larger slope interval. Shape proof use symmetric h second difference and smoothness across p=0; at outer positive endpoint use reciprocity. Can also work |t|≤5/4 as base throughout. 89pp compiled cleanly scratch b7 excludes front road and part marks. xref-pre2 zero cycles and missing, 372 labels, 432 cross-cites, 257 in proofs. Raster sample incl diagram. Page references placeholders for later final.
These estimates use fixed enlargements in the scaled coordinates around~$o$. Choose~$D$ once and for all, larger than~$10T$, $D_0+10$ and ten times the bounds on the transverse coordinates in the two items. At these same radii, the estimates from~\cite{layers} apply on any further fixed enlargement, with possibly larger constants. In particular for either witness, from its site at~$u-2Tr$ there are connections to every site of~$\BB_z$, and from all these sites to its site at~$u+2Tr$, with costs at most~$C_D Q_r$ and transverse offsets at most~$C_D W_r$. Here the connections can use the entire lattice between the indicated times in layer order. These larger bounds are not used in choosing~$D$. To see the order of choices, the shell variable 
… [1480 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:34:08</summary>

````text
<current_time_reminder>It is 2026-12-13 09:34:08 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 09:34:31</summary>

**Checking witness preservation**

**Checking offset witness tests**

**Checking conditional restoration**

</details>

*Tool call — 2026-12-13 09:34:52*

````text
exec
await eval(load("bf"))("notes/count.md",`09:34 UTC. New observation improving Encounters v1 Theorem B. To bound E|E|^j ≤ n^epsilon for ALL fixed j, offset each terminal grid z by u=r ceil(o_1/r)+2r in [o_1+2r,o_1+3r), still u−4r≤o_1. Transverse coordinate multiple floor W_r nearest line through o; use all z. Original witnesses satisfy E_z(C0) at good radius by l:center and l:ends with fixed C0. Choose test G_z in e:moment after C0 at arbitrarily small fixed failure probability. Per given o the weight sets for tests G_z at dyadic r are disjoint [o1+2r,o1+4r], independence. Union/fraction over o with arbitrarily high n^−D. Use terminal range n^{.95+θ/10}..n^{.95+θ/5}, θ small after j,ε and original λ; Z frequency holds with required constants and poly log motion etc. Therefore E|E|^j≤C_j (n^{2θ/5}log n)^j+o(1). Uniform prices. This removes old rare event and moving geometry to terminal range. For o:many first show probability of any encounter with δ many failures ≤ n^−c by same C8 chain as original (without terminal level). Apply Cauchy. For Marks late, diameter and other rare events simply apply Cauchy times |E| to arbitrary events of polynomially small probability. No restoration needed at finest scales. Conditional estimates for parent->child unchanged. Need adjust encounter formulation φ R_* motion bound endpoint when s_*=r n^υ+cut small and 2 s_* ≤R_*. 
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:34:52</summary>

````text
<current_time_reminder>It is 2026-12-13 09:34:52 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:34:59 UTC

I found a stronger counting argument while rewriting. Moving each test box two to three radii ahead of a possible meeting puts the tests at successive scales in disjoint layers. That gives control of every fixed moment of the encounter count. It also simplifies how the proof handles rare events. I’ll check the shift against the path and boundary conditions before relying on it.

<details><summary>Reasoning summary — 2026-12-13 09:35:16</summary>

**Analyzing disjoint shifted boxes**

</details>

*Tool call — 2026-12-13 09:36:09*

````text
exec
await eval(load("bf"))("notes/figures.md",`Fig o:offset. Question. Why choose a grid point later than the actual encounter? Idea. Show three disjoint test intervals [u,u+r] at radii r,2r,4r belonging to [2r,4r], [4r,8r], [8r,16r] from o. Choose o1/r=.6 giving u−o1=2.4,5.4,11.4 and u−4r negative. On stacked rows rectangles, arrow motion for test in positive time only, boundary of disjoint prefixes u−4r. Diagram initial domain [−5,16], all fit. Exact coordinates. 
`,">>")
await eval(load("tx"))("encounters",String.raw`\section{Encounters at a fine cut}\label{o:sec}

We now return from test boxes of width~$W_r$ to individual layers and heights known to within~$W_L$. There are two difficulties. The region in which the walks can approach is very large. And even at a fixed point, the comparisons between nearly optimal walks at different radii are dependent through the rest of the environment. We use the count of Section~\ref{e:sec} twice. A shift of the boxes in time will deal with the number of possible locations. A conditional count inside a larger box will deal with the dependence.

Take the two problems of~\eqref{e:value} with deterministic prices, $N\le3 n^{1.01}$ a multiple of~$L$, and all the weights independent with law~$\nu$. Use~$\mathcal D=\mathcal D(\lambda_1,\lambda_2)$ of~\eqref{l:radii} and take
\begin{equation}\label{o:scale}
 0<\upsilon<\lambda_1/2\,,\qquad R_*=2 n^{1-\lambda_1+\upsilon}\,,\qquad
 P_n^*=(\log n)^{A_0}\,,\quad A_0\ge1\,.
\end{equation}
Consider fine locations~$o=(iL,jd)$ with integer~$i,j$, $|jd|\le n^3$ and time distance at least~$R_*$ from the two ends. We call such an~$o$ an \emph{encounter} if there are walks, one for each problem, with all the following properties.
\begin{enumerate}
\item They have slack at most~$P_n^* Q_L$, and their prefixes through the cut at~$o_1$ have no common ordinary edge.
\item Their sites at this cut have~$|P_o|\le P_n^* W_L$.
\item At each cut at time distance~$s\in[L,R_*]$ from~$o_1$, both have~$|P_o|\le P_n^* W_s$.
\end{enumerate}
Write~$\mathcal E$ for the random set of encounters. The last condition is included explicitly to allow arbitrary prices. For the tilted terminal it comes from Proposition~\ref{l:whole}, taking~$A_0$ large enough after the polylogarithmic slack factor has been specified.

Fix an integer~$T_0\ge4$, $D_0\ge1$ and~$0<\tau<1/4$. For a location~$o$, $r\in\mathcal D$, consider all walks of a given problem with
\begin{equation}\label{o:walks}
 \text{slack at most }\sigma Q_r\,,\qquad
 |P_o|\le D_0 W_r\quad\text{in the layers with }|v_1-o_1|\le(T_0+4)r\,.
\end{equation}
Here~$\sigma>0$ is a fixed small number to be chosen. Say that~$r$ \emph{passes} at~$o$ if for each problem separately the following hold in~$[o_1-T_0r,o_1+T_0r]$.
\begin{enumerate}
\item At each cut in this interval the diameter of the heights of these walks is at most~$\tau W_r$.
\item Every pair of these walks shares an ordinary edge in every subinterval of whole layers of length at least~$\tau r$ in this interval.
\end{enumerate}
Thus the near minimizers compared at a radius are from the \emph{same} problem. The disjoint prefixes in the definition of~$\mathcal E$ come from different problems.

\begin{theorem}\label{o:count}
Uniformly over the prices, for every fixed integer~$j\ge1$ and~$\epsilon>0$,
\begin{equation}\label{o:total}
 \E|\mathcal E|^j\le C_{j,\epsilon} n^\epsilon\,.
\end{equation}
Given any~$\delta>0$, there exist~$\sigma,c_1>0$ such that
\begin{equation}\label{o:many}
 \E\#\{o\in\mathcal E:\text{more than }\delta|\mathcal D|\text{ radii fail at }o\}
       \le C n^{-c_1}\,.
\end{equation}
\end{theorem}

One consequence of~\eqref{o:total} is worth recording. For an arbitrary event~$B$ of probability at most~$C n^{-b}$ with fixed~$b>0$, Cauchy--Schwarz gives
\begin{equation}\label{o:rare}
 \E\left[|\mathcal E|\one_B\right]\le C_b n^{-b/4}\,.
\end{equation}
We will use this even when~$B$ depends on all the variables used to define~$\mathcal E$.

\subsection{Shifting the test boxes}

\begin{proof}[Proof of~\eqref{o:total}]
Take an arbitrarily small exponent~$\theta>0$ and use a further set of dyadic radii
\begin{equation}\label{o:fine}
 \mathcal D_*=\{2^a L:n^{19/20+\theta/10}\le 2^a L
                                  \le n^{19/20+\theta/5}\}\,,
\end{equation}
where~$a$ is an integer. Take~$\theta$ small enough that this range is below~$n^{1-\lambda_2}$ by a power. At each radius~$r\in\mathcal D_*$ associate to~$o$ the grid point~$z=(u,y)$ with
\begin{equation}\label{o:move}
 u=r\lceil o_1/r\rceil+2r\,,\qquad
 y\ \text{a nearest multiple of }\lfloor W_r\rfloor
             \text{ to }o_2+t(u-o_1)\,.
\end{equation}
Fix the rounding once and for all. The grid satisfies the packing condition of Proposition~\ref{e:moment} at length~$r$. The set of grid points used is finite and their time distances from the two ends exceed~$20r$.

For any~$D'>0$ impose Lemma~\ref{l:freq} simultaneously for all fine locations at these radii, with at least three quarters of them having~$Z_r\le Z$. Use also Section~\ref{l:ends}. The exceptional probability is at most~$C n^{-D'}$. We claim that if~$o\in\mathcal E$, then at each of these radii with~$Z_r\le Z$ we have~$E_z(C_0)$ for a fixed~$C_0$.

Indeed the old witnesses have disjoint prefixes up to~$u-4r\le o_1$. Their slack is~$o(Q_r)$ and their offsets at~$o_1$ are~$o(W_r)$, by~\eqref{w:growth} and the separation between~$r$ and~$L$. On both sides of the cut the displacement requirement of Lemma~\ref{l:center} follows from the definition of an encounter, increasing the logarithmic exponent by one. The range through~$2r n^\upsilon$ is available by~\eqref{o:scale}. Thus the heights relative to~$z$ and all subwalk costs throughout~$[u-20r,u+20r]$ are bounded in units~$W_r,Q_r$. The connections from and to the outer cuts~$u\pm2r$ are available with fixed bounds by Section~\ref{l:ends} and Proposition~\ref{l:compact} in a fixed enlargement. This proves the claim.

\begin{figure}[tb]
\centering
\beg
… [2586 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:36:09</summary>

````text
<current_time_reminder>It is 2026-12-13 09:36:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:36:14*

````text
exec
store("b12",load("b11")+" encounters")
await eval(load("build"))(load("b12"),380)
await eval(load("b"))("grep 'fig:offset\\|fig:forcing' out/test.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 4.4 seconds
Output:

test words 53152 lines 4670 labels 510
unused 130 a:all, a:count, a:margin, a:sec, a:sparse, b:D, b:heavysec, basics, c:J, c:contact, c:integration, c:move, c:regular, c:top, d:all, d:fast, d:gain, d:price, d:red, d:region, d:sec, e:bands, e:box, e:project, f:extremes, f:firstwidth, f:flat, f:rate, f:select, f:widths, g:rough, h:cuts, h:exchange, h:spacing, i:C, i:D, i:K, i:Y, i:choice, i:coefficient, i:det, i:goal, i:match, i:sites, i:sum, i:sumY, i:tel, intro, j:cost, j:dual, j:dyadic, j:iterate, j:join, j:loc, j:profile, j:sec, j:shift, j:weak, j:weakthm, k:cover, k:many, k:mom, k:product, l:contract, l:coords, l:freqsec, l:local, l:motion, l:sec, main:bm, main:coll, main:fast, main:proc, main:wandl, main:wandu, n:projection, n:scale, n:soft, n:support, o:count, o:fine, o:many, o:number, o:rare, o:sec, o:walks, p:concl, p:mean, p:pinch
unused source 11 AB, ABG, ABI, AD, Ale, DCTT, DEP, Mar, RSZZ, vBK, zhang
Output written on test.pdf (120 pages, 1028779 bytes).
Pages:           120
File size:       1028779 bytes

\newlabel{fig:forcing}{{6}{115}{A pair witnessing the first condition of~$F_z(C_0)$. The dotted parts of the old walks can be replaced by connections through the same segment of saving~$H$. Other nearly optimal walks may use different segments. The second condition follows because two disjoint large savings are excluded in~$P_1$.\relax }{figure.caption.594}{}}
\newlabel{fig:offset}{{7}{118}{Three choices of radius in~\eqref {o:move}. Time below the diagram is measured from the encounter. Each required disjoint prefix ends at the dot to the left of the encounter. The shaded intervals used to test the weights are disjoint, even for consecutive dyadic radii.\relax }{figure.caption.615}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:36:18</summary>

````text
<current_time_reminder>It is 2026-12-13 09:36:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:36:21*

````text
exec
await eval(load("bv"))([118],845)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:36:22</summary>

````text
<current_time_reminder>It is 2026-12-13 09:36:22 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:36:26 UTC

The shift works with both constraints. The disjoint prefixes still end before the encounter, and the boxes stay inside the range where the path estimates apply. I added a diagram of three successive scales and checked the rendered page. The stronger moment bound now handles rare events even when they depend on the same weights as the paths.

*Tool call — 2026-12-13 09:36:59*

````text
exec
await eval(load("tx"))("encounters",String.raw`
\subsection{The comparison inside a fixed cylinder}

To prove~\eqref{o:many} we first need a version of the argument of Section~\ref{a:sec} inside a cylinder. Use a time interval of whole layers of length~$s\le N_*$ and a transverse range~$|Y|\le D W_s$ about a given line of slope~$t$. Here~$Y$ is the signed vertical offset. As in~\eqref{e:box}, use the edges with both endpoints in the cylinder and belonging to its layers. Minimize between the time faces with any deterministic price on the pair of endpoints, subject to the cylinder restriction. If there is no crossing with finite price the tests below are empty.

Fix~$M>0$, $0<b<D$ and a closed subinterval of positive length strictly inside the scaled time interval~$(0,1)$. Consider all walks within~$v Q_s$ of the restricted minimum and satisfying
\begin{equation}\label{o:inside}
 |Y|\le(D-b)W_s\quad\text{throughout}\,,\qquad A(\pi)\le M Q_s\,.
\end{equation}

\begin{lemma}\label{o:cylinder}
Given~$\xi,\alpha>0$, for all sufficiently small fixed~$v>0$ and all sufficiently large~$n,s/L$, the following hold with probability at least~$1-\xi$ in the indicated subinterval.
\begin{enumerate}
\item The diameter of the heights of these walks at every cut is at most~$\alpha W_s$.
\item Each pair has an ordinary edge in common in every interval of whole layers there of length at least~$\alpha s$.
\end{enumerate}
The estimate is uniform over the prices. It applies conditionally on any exterior weights that determine them.
\end{lemma}

\begin{proof}
Erase loops within each layer. The resulting pieces cannot visit their own faces except at their endpoints, since all face vertices have degree one in the layer. The projection is now an ordinary simple strip crossing with the same cut heights. It has no greater cost. Any common edge after erasure was common before erasure. In probability bounds we may extend the internal weights to a fresh independent plane, regardless of the exterior that supplied the prices. The restricted minima themselves are computed using only the cylinder.

First, the sparse comparison of Proposition~\ref{a:compare} holds for a band of whole layers of length~$l$ and a box of transverse half width~$2R W_l$ contained in this cylinder. Use the restricted minimum and a crossing from cut to cut in the witness, with~$m$ in the proposition fixed and~$l/L$ sufficiently large after~$m$. Here are the verifications.
\begin{enumerate}
\item Divide the band at cuts into~$m$ parts with lengths within~$L$ of~$l/m$. For the projected crossing, first visits to these cuts are exactly the indicated layer transitions. Lemma~\ref{k:variation} therefore gives~\eqref{k:typ} for at least half the parts, with the same exceptional probability, for the witnesses tested inside the box. In that lemma the lengths can vary by a factor two.
\item For the short boxes of Lemma~\ref{a:box} use the same end quarters and fixed number of consecutive trials, rounding the time divisions at cuts. Use Proposition~\ref{l:compact} for the end connections with both costs and ranges bounded, and~\eqref{e:trial} for the middle. One can equivalently apply~\eqref{l:sub} to each end quarter to obtain these connections, using~\eqref{l:up} for the cost and splitting at a transverse extreme for the range. As in the proof of Lemma~\ref{a:box}, this gives the stated decreasing event with probability bounded below for these restricted crossings.
\item The new pieces can be substituted at cuts, staying in the cylinder. All the boxes in the change are inside the original box. The density comparison and the uniform bound~$C m^{-\gamma}$ thus apply conditionally on everything outside the box.
\end{enumerate}

We give details of the choice of constants to make the two conclusions simultaneous. First seek the diameter conclusion at all columns of the projections after erasure, with tolerance~$W_s/H$ for any large fixed~$H$. Apply Lemma~\ref{a:control} to these walks at length~$s$ with~$M_1=\lceil H^{40}\rceil$ subdivisions. Take~$H$ larger than the fixed window and cost bounds. Except with probability~$C e^{-cH}$ the motion over time~$2s/M_1$ is at most~$C H M_1^{-\rho}W_s<W_s/(100H)$, and all subwalk costs are at most~$C H Q_s$.

As in Lemma~\ref{a:separate}, cover the indicated interval by bands between cuts of lengths~$l$ between~$s/(2M_1)$ and~$2s/M_1$. If a pair is separated by more than~$W_s/H$ at any column inside, choose a box in its band with~$R W_l=W_s/(10H)$, on a transverse grid of spacing~$W_s/(100H)$. One crossing is in its inner part, the other avoids the box. The box fits inside the cylinder since the walks have margin~$b W_s$. We have~$R\ge1$ and~$R Q_l\ge C H Q_s$ for large~$H$ by~\eqref{w:growth}. Use for~$Z$ of Proposition~\ref{a:compare} the avoiding minimum, finite in this case. Choose~$m$ large after~$H$ for~$R\le m^\gamma$ and to make the error small after summing over the bounded list of bands and centers. Then take~$v$ so small that~$v Q_s\le Q_l/(20\sqrt m)$, and~$s/L$ sufficiently large. This proves the diameter bound with arbitrarily high probability.

For the second conclusion, use a fixed finite list of subintervals between cuts, of lengths comparable to~$\alpha s$, so that every interval in question contains one. In one such subinterval two erased paths without a shared edge give edge-disjoint ordinary crossings. Their costs in units of its length are bounded above by a fixed constant with probability arbitrarily close to one by Lemma~\ref{a:control} at a fixed large parameter. The endpoint offsets obey a fixed bound as well. Choose the integer parameter of Proposition~\ref{a:twin} so large that these bounds fit that proposition and its exception is small after the finite union. Choose the diameter tolerance above sufficiently small by increasing~$H$ \emph{after} this choice, so that~\eqref{a:close} holds throughout the subinterval. This excludes the disjoint crossings with the asserted probability.
\end{pr
… [8 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:36:59</summary>

````text
<current_time_reminder>It is 2026-12-13 09:36:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:37:33*

````text
exec
await eval(load("tx"))("encounters",String.raw`
\subsection{Resampling a smaller cylinder}\label{o:resample}

We describe the second use of the count of Section~\ref{e:sec}. Suppose at some radius we see two nearly optimal paths which are too far apart or which avoid each other on a time interval. If we resample a much smaller cylinder near the encounter, we can still see the failure to one side of that cylinder. We will use the new weights to make two events hold at once. There will be a counted approach in the smaller cylinder and a failure of a fixed test in the larger one. The conditional probability of this conjunction, given the exterior of the smaller cylinder, can be estimated along a nested sequence.

Put~$T=T_0+2$ in this argument. For each~$r\in\mathcal D$ use sites~$z=(u,y)$ on the grid with~$u$ a multiple of~$r$ and~$y$ a multiple of~$\lfloor W_r\rfloor$. This time use the nearest choices so that~$z=z_r(o)$ satisfies
\begin{equation}\label{o:grid}
 |u-o_1|\le r/2\,,\qquad |P_z(o)|\le W_r\,.
\end{equation}
Only the sites obtained from fine locations in this way are used. Set
\begin{equation}\label{o:box}
 \mathcal C_z=\{v:|v_1-u|\le T r,\ |P_z(v)|\le D W_r\}
\end{equation}
in the layers of this time range, with~$D>10T$ fixed below. Use the approach test~$E_z(C_0)\cap G_z$ of Section~\ref{e:sec} at length~$Tr$, with~$C_0$ to be fixed. The box~$\mathcal B_z$ of that test lies in~$\mathcal C_z$ by~$W_{Tr}\le T W_r$. The grid obeys the required packing bound in units~$Tr,W_{Tr}$ and the distances to the ends exceed~$20Tr$. Write~$\mathcal H_z$ for the information outside~$\mathcal C_z$.

\step{The old weights}
Throughout the following construction we can require properties at all but an arbitrarily small fixed fraction of~$\mathcal D$, simultaneously for every fine location, except with probability~$C n^{-20}$. The constants can depend on that fraction, as well as on the fixed parameters~$T_0,D_0,\tau$ and~\eqref{o:scale}. Take first the radii where~$Z_r$ is bounded, using Lemma~\ref{l:freq}. Impose also the bounds of Section~\ref{l:ends}. At these radii we have the following estimates with a fixed~$C$.
\begin{enumerate}
\item All encounter witnesses in the time range~$[u-30Tr,u+30Tr]$ stay in~$|P_z|\le C W_r$. Every part within this time range has absolute reduced cost at most~$C Q_r$. Apply Lemma~\ref{l:center} on both sides as in the proof of~\eqref{o:total}.
\item On the layers of~$[u-Tr,u+Tr]$ any walk as in~\eqref{o:walks} with~$\sigma\le1$ stays in~$|P_z|\le(D_0+2)W_r$. All subwalks there have absolute reduced costs at most~$C Q_r$, and its motion between cuts at time distances~$v r\le r$ is bounded by~$C(v+L/r)^\alpha W_r$. Use Proposition~\ref{l:compact} for the minimum with those endpoints, then for the walk, since the total slack bounds the gain from replacement.
\end{enumerate}
Choose~$D$ exceeding~$10T$, $D_0+10$ and ten times the bounds on the transverse coordinates in the two items. The same~$Z_r$ bounds apply on any further fixed enlargement, with possibly larger constants. In particular there are connections from \emph{any} site at~$u-2Tr$ in the transverse range of item~1 to every site of~$\mathcal C_z$, and from all these sites to any such site at~$u+2Tr$. Their reduced costs are at most~$C_D Q_r$ and transverse offsets at most~$C_D W_r$. The connections can use all of the corresponding layers. Use Section~\ref{l:ends} also at sites inside a layer.

\step{Independent replacement}
Resample all the ordinary weights in~$\mathcal C_z$, leaving the rest fixed. At all but a small fixed fraction of the radii we can further require the following two properties with conditional probability at least~$9/10$ over this resampling.
\begin{enumerate}
\item[(i)] The same upper connection and range bounds between the two indicated cuts and all sites of~$\mathcal C_z$ hold for the new weights.
\item[(ii)] Every segment in the layers of~$[u-Tr,u+Tr]$ between two sites in~$\mathcal C_z$ has reduced cost at least~$-C_D Q_r$, even if it leaves and returns. The same lower bound holds for segments between~$u-2Tr$ and~$u+2Tr$ with endpoint offsets at most~$C W_r$.
\end{enumerate}
Increase~$C_D$ as needed. We verify the simultaneous assertion about conditional probabilities.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:37:33</summary>

````text
<current_time_reminder>It is 2026-12-13 09:37:33 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:37:37 UTC

I’m checking the part where different scales remain dependent. The proof now says exactly which weights are resampled, which exterior prices stay fixed, and how a failure in a large region can still be detected after a smaller region is redrawn.

*Tool call — 2026-12-13 09:38:27*

````text
exec
await eval(load("tx"))("encounters",String.raw`
Supply fresh variables from a second independent field. For a fixed~$o$ denote by~$\omega_r$ the field with the replacement in~$\mathcal C_{z_r(o)}$. It has the product law. In the independent time intervals~$I$ of~\eqref{l:shell} about the cut of~$o$, consider
\begin{equation*}
 V_I=\max_{r\in\mathcal D}\chi(h_I,r)^{-\lambda/2} Z_I(\omega_r)\,.
\end{equation*}
Each variable still has a uniform stretched exponential tail by summation. The variables are independent for distinct~$I$, since only the restrictions of the two fields to~$I$ are read. Apply the proof of Lemma~\ref{l:freq} to~$V_I$ with exponent~$\lambda/2$. This gives the required bounds on~$Z_r(\omega_r)$ at most radii, since
\begin{equation*}
 Z_r(\omega_r)\le\max_I \chi(h_I,r)^{-\lambda/2}V_I\,.
\end{equation*}
The end portion estimates hold in every~$\omega_r$ with overwhelming probability by polynomial unions. Thus Proposition~\ref{l:compact} and~\eqref{l:short} give (i)--(ii) in the joint sample at all but the prescribed fraction of the radii.

For a fixed~$\delta_1>0$, if in the old sample more than a fraction~$\delta_1$ of the radii have conditional failure probability greater than~$1/10$, the conditional expected fraction of failures in the joint test is greater than~$\delta_1/10$. Thus with conditional probability at least~$\delta_1/20$ their fraction exceeds~$\delta_1/20$. Apply the joint bound at this smaller fraction, taking a sufficiently large exponent for the exceptional probability and summing over~$o$. This proves the claimed conditional statement. In particular we have obtained it before specifying whether an encounter occurs.

Call the radii satisfying the preceding original and conditional bounds \emph{regular} at~$o$. Choose the fractions small enough in both arguments to give the prescribed total exception. We record how the witnesses can be restored at these radii.

\begin{lemma}\label{o:renew}
Suppose~$o\in\mathcal E$ and~$r$ is regular there. On a replacement satisfying (i)--(ii), the two infima change by at most~$C_1 Q_r$, and~$E_z(C_0)$ holds in the new sample for a fixed sufficiently large~$C_0$. An arbitrary old walk of slack~$b$ can be restored to slack at most~$b+C_2 Q_r$ retaining its prefix to the first visit to the cylinder, or instead retaining its suffix from the last visit. A walk avoiding the cylinder can be kept as is. These constants are independent of~$\sigma$ in~\eqref{o:walks}.
\end{lemma}

\begin{proof}
For either old encounter witness let~$l_J,r_J$ be its costs, including the respective prices, up to~$u-2Tr$ and from~$u+2Tr$. By the old portion bound and~$P_n^* Q_L=o(Q_r)$,
\begin{equation*}
 |l_J+r_J-U_J^*|\le C Q_r\,.
\end{equation*}
An old prefix ending at any site of the cylinder has priced cost at least~$U_J^*-r_J-C_D Q_r$, by the continuation from that site. Similarly every old suffix from such a site has priced cost at least~$U_J^*-l_J-C_D Q_r$. Here we use the original upper connections. A new walk visiting the cylinder has unchanged prefix to the first visit and unchanged suffix from the last. Its intervening part has cost at least~$-C_D Q_r$ by (ii). This gives the lower bound on the new infimum.

For an upper bound retain both exterior parts of each old witness and connect them through the same chosen site of the test box by (i). The new walks obey all the conditions of~$E_z(C_0)$ with fixed~$C_0$ by (i)--(ii) and the original witness bounds. In particular disjointness persists up to~$u-4Tr$ because the old witnesses were disjoint up to~$o_1$. This proves the first assertion. Finally retain an arbitrary old prefix to the first visit and attach by (i) to the old witness at~$u+2Tr$. The new continuation costs at most~$r_J+C_D Q_r$, and the discarded continuation cost at least~$U_J^*-l_J-C_D Q_r$. The restoration assertion follows since we have bounded the change of infimum. Interchange the sides to retain a suffix.
\end{proof}

Now fix~$C_0$ and use the tests of Proposition~\ref{e:moment} with second moment and exception~$1/10$. Put
\begin{equation*}
 I_z=\one_{E_z(C_0)\cap G_z}\,.
\end{equation*}
The box~$\mathcal B_z$ is wholly resampled, so~$G_z$ holds with conditional probability at least~$9/10$. Its intersection with (i)--(ii) has conditional probability at least~$4/5$. In particular, if~$o\in\mathcal E$ and~$r$ is regular at~$o$,
\begin{equation}\label{o:out}
 \E[I_{z_r(o)}\mid\mathcal H_{z_r(o)}]\ge 1/2\,.
\end{equation}
Conditional expectations over finite regions here and below are given by direct integration in the product variables there. This fixes versions simultaneously.

\subsection{Detecting a failure from the outside}

For each grid site~$z$ define a single exceptional event~$B_z$. Given~$\mathcal H_z$, price a crossing of~$\mathcal C_z$ for problem~$J$ by the arrival costs from the initial data to its first site and the continuation costs from its last site to the terminal data. These values use the layers before and after the cylinder. They are finite almost surely on the relevant faces. Indeed both full infima are finite and all cut heights can be connected in a positive number of layers. A prefix infimum of~$-\infty$ would contradict finiteness by appending any one finite continuation, and likewise for a suffix. The priced infimum constrained to~$\mathcal C_z$ is at least~$U_J^*$.

For either problem take all crossings within~$2\sigma Q_r$ of its constrained infimum, with reduced cost at most~$M_0 Q_r$ and~$|P_z|\le(D-1)W_r$ throughout. In the time interval
\begin{equation}\label{o:middle}
 [u-(T_0+1)r,u+(T_0+1)r]
\end{equation}
require cut diameter at most~$\tau W_r/2$ and a common edge for each pair in every subinterval of whole layers of length at least~$\tau r/5$. Let~$B_z$ be the event of failure for at least one of the problems. For any fixed~$M_0$ and~$\xi>0$, by Lemma~\ref{o:cylinder} we may take~$0<\sigma\le1$ small enough to have
\begin{equation}\label{o:prob}
 \PP(B_z\mid\mathcal H_z)\le\xi

… [2654 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:38:27</summary>

````text
<current_time_reminder>It is 2026-12-13 09:38:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:38:52*

````text
exec
await eval(load("tx"))("encounters",String.raw`
\subsection{The sum over nested cylinders}

\begin{proof}[Proof of~\eqref{o:many}]
It suffices to take~$0<\delta<1$. Use Section~\ref{o:resample} with fewer than a fraction~$\delta/4$ of the radii irregular. This fixes the constants in the resampling estimates independently of~$\sigma$ and~$B_*$.

Use~$D_z$ for the indicator of the test in~\eqref{o:out} at a first grid level. Use~$D_{z,w}$ for the indicator of~\eqref{o:child} at a pair of nested cylinders. For any fixed first radius and any fixed smaller radius respectively we have
\begin{equation}\label{o:chain}
 \sum_z\E D_z\le C_3\,,\qquad
 \sum_{w:\,\mathcal C_w\subset\mathcal C_z}\E[D_{z,w}\mid\mathcal H_z]
                    \le C_3\sqrt{\xi}\,,
\end{equation}
where~$C_3$ is independent of~$\sigma$ and~$B_*$. Indeed the first inequality uses the unconditional first moment of~$\sum I_z$. For the second, apply~\eqref{e:project} with~$\mathcal H=\mathcal H_z$ and~$B=B_z$, using~\eqref{o:prob}. The conditional second moment is bounded since the test boxes for all the smaller sites lie in~$\mathcal C_z$ and have the same packing bound in their own units. To see the conditioning precisely, first condition outside their union, apply~\eqref{e:mom}, then condition back on~$\mathcal H_z$. It is essential that one event~$B_z$ works for all the smaller sites.

For any decreasing list of radii, the expected number of nested sequences of corresponding grid sites~$z_1,\ldots,z_{m+1}$ satisfying the first test at~$z_1$ and the successive pair tests is bounded by
\begin{equation}\label{o:seq}
 C_3(C_3\sqrt\xi)^m\,.
\end{equation}
Indeed, fix a prefix and condition on the exterior of its last cylinder. Every test in the prefix is measurable there, because we took conditional expectations in~\eqref{o:out} and~\eqref{o:child}. Sum over the next site and apply~\eqref{o:chain}, then iterate. Skipping any number of intermediate radii does not affect the argument.

Choose~$\xi>0$ so small that~$2(C_3\sqrt\xi)^{\delta/4}<1/2$. Then choose~$\sigma$ by~\eqref{o:prob}, followed by~$B_*$ of Lemma~\ref{o:project}. Divide the dyadic indices of~$\mathcal D$ into residue classes modulo a fixed positive integer~$b$ with~$2^b\ge B_*$. At an encounter counted in~\eqref{o:many}, some class of length~$j$ has at least~$\delta j/2$ regular failing radii, where~$j\ge c_b\log n$ for large~$n$. The choices of positions of this subsequence number at most~$2^j$. Each actual subsequence, ordered from largest radius to smallest, yields the first and successive tests in~\eqref{o:seq}, with~$m\ge\delta j/4$ for large~$n$. The union only counts positions in the fixed class. The conditional expectation handles the spatial locations.

Thus the probability of even one such encounter is at most
\begin{equation*}
 C n^{-20}+C\sum_{\text{residue classes}}2^j(C_3\sqrt\xi)^{\delta j/4}
 \le C n^{-20}+C b\,2^{-c_b\log n}\,,
\end{equation*}
where the first term accounts for the simultaneous geometric estimates. Apply~\eqref{o:rare} to this event.
\end{proof}
`)
await eval(load("checkbk"))("encounters")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


shape: 4 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:38:52</summary>

````text
<current_time_reminder>It is 2026-12-13 09:38:52 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:38:58 UTC

The proof across nested cylinders now uses a single failure event for all the smaller boxes inside a larger one. That lets the conditional moment bound absorb the number of smaller boxes. I’ve written out the order of the choices, since the argument depends on fixing the counting constant before shrinking the tolerance.

*Tool call — 2026-12-13 09:38:59*

````text
exec
await eval(load("b"))("cat ../marks-check.md; nl -ba ../../marks.tex|sed -n '209,413p'",7145)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 7253)
Total output lines: 212

2026-12-13 06:51 own review. X,Xabs,Y uses Response 2.1 telescoping, all at bounded lags, distant z clipped only in choice of coupling. Exact invariance and sufficient condition conditional. 
1. P+,P− charged prices fixed y,w options lower via relaxed translations (common q gauge residual ≤δd). Upper via first layer of continuation and motion. Strict success opposing labels in no-gain alternative require two nearby predecessors, else translated crossing transfers with identical costs. z and z+1 realized by repairing both neighboring layers; strict labels at cut ⇒ disjoint prefixes via exchange. 
2. Global near test via ordinary Ties even for shrinking end margins: H=n^h, M=H^40, H chosen tiny after e and probability parameters, s≈N/M; large costs and heights controlled first. Late comparison uses union of prices normalized, Δ centered via Profiles increments. 
3. Early margin excludes first n^(1-h/16); late Ties cost small, terminal fewer layers summation directly. Earlier late region use Encounters rare corollary with available total margin n^(.95+tiny), interior encounters with disjoint old prefixes survive at least N/3. Central competing path global aperture exclusion via same corollary, remote alternative avoids child cylinder by overwhelming old speed and survives untouched with enlarged slack ≤n^−.001Q_N. Width ratio and choices of h,zeta,a checked. 
4. Corrected optional walks keep height before i jump via one-layer repair, restored slack polylog Q_L, during chosen radii remain in fixed window by Layers 4.4. Initial width condition extension to W_{r/B} uses only displacement threshold in that proof. 
5. Exact transfer Proposition 7.1 handles lag correction, matching sublevel values for relaxed label test incl rival prefix with exact same suffix even if ordinarily ineligible. Threshold margins b_L vs 4b_L. Y determined from selected heights at two neighboring cuts via lex uniqueness. Independent reference product yields (7.2). Open estimate.
6. Clean 13 pages, visually inspected pp4,12.
   209	Here a common cut means equal sites at the two transitions, including equality of the final sites at~$m$. Equivalently, the sites differ at~$i$ and agree at~$i+1$. Put~$\Lambda_o=X_o^{\rm abs}+Y_o$.
   210	
   211	\begin{thm}\label{mass}
   212	Under~\eqref{use} with the choices above, for~$B_0$ sufficiently large and some~$c_1>0$, uniformly in the data,
   213	\begin{align}
   214	 \RR(\phi)&=\sum_{o\in\OO}\E[X_o\phi(\Delta/Q)]+O(n^{-c_1}),\label{sumX}\\
   215	 \E\phi(\Delta/Q)&=\sum_{o\in\OO}\E[Y_o\phi(\Delta/Q)]+O(n^{-c_1}),\label{sumY}\\
   216	 \sum_{o\in\OO}\E\Lambda_o&\le C_\theta n^\theta\quad\text{for every }\theta>0 .
   217	 \label{absmass}
   218	\end{align}
   219	\end{thm}
   220	
   221	Write~$P_o(y)=P(y-o)$ for a physical vertex~$y$. A useful range of radii is
   222	\begin{equation}\label{range}
   223	 r=2^
… [25716 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:38:59</summary>

````text
<current_time_reminder>It is 2026-12-13 09:38:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:39:04*

````text
exec
await eval(load("b"))("nl -ba ../../exchange.tex|sed -n '119,336p'",4878)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 5597)
Total output lines: 218

   119	Unless indicated otherwise face heights are integers. To form a layered profile~$F$ at length~$N$, use~$m$ independent such strips of length~$L$ and take
   120	\begin{equation}\label{layer}
   121	 F(y)=\min_{y_0=y,\,y_1,\dots,y_m}
   122	 \ \sum_{i=0}^{m-1}\big(d_L^{(i)}(y_i,y_{i+1})-q(y_{i+1}-y_i)\big).
   123	\end{equation}
   124	The path may backtrack in each strip. It crosses the joining columns exactly once. Both profiles are stationary under integer translations of their argument.
   125	
   126	\paragraph{Initial data.}
   127	Fix an exponent $a>0$. Take nonempty sets $I_A,I_B$ of integers in $[-n^aW,n^aW]$ with
   128	\begin{equation}\label{gap}
   129	 \min I_B-\max I_A\ge n^{-a}W.
   130	\end{equation}
   131	Take any real functions~$f_A,f_B$ on these sets. Put
   132	\begin{align*}
   133	 U_A&=\min_{y\in I_A}\{f_A(y)+F(y)\},
   134	 &U_B&=\min_{y\in I_B}\{f_B(y)+F(y)\},\\
   135	 U_A^d&=\min_{y\in I_A}\{f_A(y)+F(y-d)\},
   136	 &\Delta&=U_A-U_B .
   137	\end{align*}
   138	For a real lag~$c$ define
   139	\[
   140	 V_0(c)=\E\min(U_A,U_B+c),\qquad V_d(c)=\E\min(U_A^d,U_B+c).
   141	\]
   142	Expectations here are at fixed length~$N$. Define
   143	\begin{equation}\label{resp}
   144	 \mathcal R(\phi)=\frac1d\int_\R \phi(c/Q)\big(V_0(c)-V_d(c)\big)\diff c
   145	\end{equation}
   146	for real functions~$\phi$ with $|\phi|\le1$ and $\Lip(\phi)\le1$. Absolute convergence is checked in~\cite[Section~2]{resp}.
   147	
   148	\begin{thm}\label{response}
   149	Assume~\eqref{use}. There are~$\zeta,a,\theta>0$ with~$\zeta<1/100$ and numbers~$\kappa_{n,t}$ such that
   150	\begin{equation}\tag{R}\label{R}
   151	 \left|\mathcal R(\phi)-\kappa_{n,t}\E\phi(\Delta/Q)\right|\le C n^{-\theta}
   152	\end{equation}
   153	for all the data, lag tests, lengths and tilts above.
   154	\end{thm}
   155	
   156	By~\cite[Theorem~A]{resp}, Theorem~\ref{response} implies Theorem~\ref{main}. In particular we need the \emph{same} $\kappa_{n,t}$ for all tilts and all prices on this range. The displacement is always computed at~$t$.
   157	
   158	\paragraph{Strategy.}
   159	The paper~\cite{marks} supplies two local quantities. One records the contribution of a layer to the response. The other records where two selected paths first join. It suffices to compare one quantity in one sample with the other in an independent sample, using their product as a weight. We will exchange the environments around the two locations, with the following requirements.
   160	\begin{enumerate}
   161	\item The exchange must preserve the law, swap both quantities and change~$\Delta/Q$ by at most a negative power of~$n$.
   162	\item The weight on pairs where an exchange fails is bounded by a negative power of~$n$.
   163	\end{enumerate}
   164	For the first requirement we test nested regions from the outside inward. We define a success test usi
… [16662 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:39:04</summary>

````text
<current_time_reminder>It is 2026-12-13 09:39:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:39:09*

````text
exec
await eval(load("b"))("sed -n '292,335p' ../../marks.tex; grep -n -E 'h:join|h:pinned|h:repair' src/response.tex -B8 -A14 | head -90; grep -n '\\\\label{g:holder}' src/profiles.tex -A9; grep -n -E '\\\\label\\{h:U|h:crude' src/response.tex -A8")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3822)
Total output lines: 152

Now suppose~$V_i^-< V_i^+$. Start the modified layer at~$y-d\alpha_i(y)$ and end at~$w$. Far from the cutoff the layer path can be put back in the original environment exactly, ending at~$w'=w+d\alpha_i(y)$. If~$\alpha_{i+1}(w')=\alpha_i(y)$, the first minimum is no greater than the second, a contradiction. Otherwise take an ordinary prefix minimizing~$C_{i+1}(w')$ and continue with the ordinary optimal suffix there. Its charged value is at most~$V(b)+P_* Q_L$ by the continuation change bound in Lemma~\ref{optional}. Its height~$y'$ at cut~$i$ has label opposite to that of~$y$, and~$|y'-y|\le P_* W_L$ by the two layer motion bounds. This proves~\eqref{cutnear} in all cases. For~$i=0$ it is impossible since every initial site is at distance at least~$n^{-a}W/2-1\gg P_*W_L$ from that cutoff.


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
\end{l
… [12349 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:39:09</summary>

````text
<current_time_reminder>It is 2026-12-13 09:39:09 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 09:39:28</summary>

**Strengthening the cylinder lemma**

</details>

*Tool call — 2026-12-13 09:39:28*

````text
exec
text(load("te"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async (name,s)=>await eval(load("be"))("src/"+name+".tex",s)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:39:28</summary>

````text
<current_time_reminder>It is 2026-12-13 09:39:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:40:09*

````text
exec
let s=await eval(load("br"))("src/encounters.tex")
s=s.slice(0,s.indexOf("To prove~\\eqref{o:many}"))+String.raw`We need a version of the argument of Section~\ref{a:sec} inside a cylinder. We give a quantitative statement, since later we will use it also on the entire strip with shrinking margins at the ends. Allow~$|t|\le5/4$. Use an interval of whole layers of length~$s\le N_*$, identified with~$[0,s]$, and a transverse range~$|Y|\le D W_s$ about a given line of slope~$t$, with~$Y$ the signed vertical offset. As in~\eqref{e:box} use the edges with both endpoints in the cylinder and belonging to its layers. Allow~$D=+\infty$.

Minimize between the time faces with any deterministic price on the pair of endpoints, subject to the cylinder restriction. We assume a finite minimum attained almost surely, allowing also the case of no available crossing, in which the tests are empty. Among walks within~$v Q_s$ of the restricted minimum consider all those satisfying
\begin{equation}\label{o:inside}
 |Y|\le \min(H,D-H^{-1})W_s\quad\text{throughout}\,,\qquad A(\pi)\le H Q_s\,.
\end{equation}

\begin{lemma}\label{o:cylinder}
There is a fixed~$\Gamma$ such that for~$H$ sufficiently large, $s/L\ge H^\Gamma$ and~$0\le v\le H^{-\Gamma}$, the following hold with probability at least~$1-C/H$ in~$[s/H,s-s/H]$.
\begin{enumerate}
\item The diameter of the heights of these walks at every cut is at most~$W_s/H$.
\item Each pair has an ordinary edge in common in every interval of whole layers there of length at least~$s/H$.
\end{enumerate}
The estimate is uniform over the prices. It applies conditionally on any exterior weights that determine them.
\end{lemma}

`+s.slice(s.indexOf("\\begin{proof}\nErase loops within each layer"))
s=s.replace("with~$m$ in the proposition fixed and~$l/L$ sufficiently large after~$m$","with~$m$ sufficiently large and~$l/L\\ge C_0 m$ for a sufficiently large fixed~$C_0$").replace("item Divide the band","item Divide the band")
s=s.slice(0,s.indexOf("We give details of the choice of constants to make"))+String.raw`Choose a large constant~$G>4/\gamma$ with~$\gamma$ from Proposition~\ref{a:compare} and set
\begin{equation*}
 m_2=\lceil H^G\rceil\,,\qquad J=H^{2G+3}\,,\qquad
 M_1=\lceil J^{40}\rceil\,.
\end{equation*}
We prove the stronger diameter bound~$W_s/J$ at \emph{all columns} of the projected paths after erasure in the indicated interval. Take~$\Gamma$ sufficiently large in terms of these exponents and the choices below. Apply Lemma~\ref{a:control} to these paths at length~$s$ with parameter~$H$ and~$M_1$ subdivisions. Except with probability~$C e^{-cH}$ the motion over time~$2s/M_1$ is at most~$C H M_1^{-\rho}W_s<W_s/(100J)$ and all subwalk costs are at most~$C H Q_s$.

As in Lemma~\ref{a:separate}, cover the indicated interval by~$O(M_1)$ bands between cuts of lengths~$l$ between~$s/(2M_1)$ and~$2s/M_1$. If a pair is separated by more than~$W_s/J$ at any column inside, choose a box in its band with~$R W_l=W_s/(10J)$, on a transverse grid of spacing~$W_s/(100J)$. Only~$O(HJ)$ centers are needed. One crossing is in its inner part and the other avoids the box. It fits inside the cylinder since the walks have margin~$W_s/H$. By~\eqref{w:growth},
\begin{equation*}
 1\le R\le C M_1\,,\qquad R Q_l=\frac{Q_s}{10J Q_l} Q_s
                 \ge c J^3 Q_s\gg H Q_s\,.
\end{equation*}
Use for~$Z$ of Proposition~\ref{a:compare} the avoiding infimum, finite in this case. Take~$m=\lceil J^{C_1}\rceil$ with~$C_1$ sufficiently large for~$R\le m^\gamma$ and for the error summed over bands and centers to be below~$H^{-1}$. Then choose~$\Gamma$ large enough for~$l/L\ge C_0 m$ and~$v Q_s\le Q_l/(20\sqrt m)$, using~$Q_s/Q_l\le C\sqrt{M_1}$. This proves the diameter bound including at all transitions of the original walks.

For the second conclusion use~$O(H)$ subintervals between cuts of lengths~$l$ comparable to~$s/H$ and contained in~$[s/H,s-s/H]$, so that every interval in question contains one. In one such subinterval two erased paths without a shared edge give edge-disjoint ordinary crossings. Their costs in units~$Q_l$ are at most~$C H^{3/2}$ and endpoint offsets in units~$W_l$ at most~$C H^2$ by the same control and~\eqref{w:growth}. Both are at most~$m_2^\gamma$ for large~$H$. Also
\begin{equation*}
 W_s/J\le C H W_l/J\le m_2^{-2} W_l\,,
\end{equation*}
and we can require~$l\ge C m_2^2$. Apply Proposition~\ref{a:twin} at length~$l$ with parameter~$m_2$, translating the reference line and rounding at bounded cost in the window bound if necessary. After summing, the additional exceptional probability is at most~$C H\exp(-c m_2^c)$. This proves the lemma.
\end{proof}

`+s.slice(s.indexOf("\\subsection{Resampling a smaller cylinder}"))
s=s.replace("Indeed the transverse and cost units differ from those at~$2Tr$ by bounded factors by~\\eqref{w:growth}, and the tests have a fixed positive time margin.",String.raw`Indeed the transverse and cost units differ from those at~$2Tr$ by bounded factors by~\eqref{w:growth}, and the tests have fixed positive margins in space and time. First choose~$H$ large enough for the probability, diameter and time bounds, including the union over the two problems. Then take~$2\sigma\le H^{-\Gamma}$.`)
await eval(load("bf"))("src/encounters.tex",s)
await eval(load("checkbk"))("encounters")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


shape: 4 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:40:10</summary>

````text
<current_time_reminder>It is 2026-12-13 09:40:10 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:40:14 UTC

I’ve strengthened the estimate for nearly optimal walks so it still works as the margins at the ends shrink. This lets the same lemma cover a small cylinder and the entire strip. I’ll use it to replace a second proof that repeated much of the argument.

*Tool call — 2026-12-13 09:40:25*

````text
exec
await eval(load("b"))("grep -n 'h:tilts\\|g:rootinc\\|g:rough' src/profiles.tex -A7; grep -n -E '\\\\label\\{i:|V_i^' src/identity.tex|head -60; cat notes/pressure.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

153:\begin{theorem}\label{g:rough}
154-Uniformly for~$N\ge1$, for all~$x\ne y$ and~$v\ge1$,
155:\begin{equation}\label{g:rootinc}
156- \PP\big(|F_{N,p}(x)-F_{N,p}(y)|>v\sqrt{|x-y|}\big)
157- \le C e^{-c v^\omega}\,.
158-\end{equation}
159-For~$0<\alpha<1/2$ and any interval~$I$ of length~$w>0$ the variable
160-\begin{equation}\label{g:holder}
161- w^{\alpha-1/2}\sup_{\substack{x,y\in I\\x\ne y}}
162- \frac{|F_{N,p}(x)-F_{N,p}(y)|}{|x-y|^\alpha}
--
178:with the same kind of exception. Otherwise~$v\ge c_1 s^{2\xi}$ by~\eqref{f:rough}, so~\eqref{g:detour} gives the claim with a changed power. This last estimate also deals with bounded~$w$. Changing the tail exponent yields~\eqref{g:rootinc}.
179-
180:Linear interpolation preserves the increment estimate up to constants, since on an interval of length below one lattice mesh the increment is a sum of at most two fractions of unit increments. On the dyadic grid at level~$j$ of~$I$, bound adjacent increments by~$v\sqrt w\,2^{-j\alpha}$. Apply~\eqref{g:rootinc} and sum over~$2^j$ intervals and all~$j\ge0$. Since~$\alpha<1/2$ the exceptions sum to at most~$C_\alpha e^{-c_\alpha v^\omega}$. Decomposing any subinterval into dyadic intervals, at most two of each length, gives~\eqref{g:holder}.
181-\end{proof}
182-
183-The proof of~\eqref{g:holder} only needs the increment estimate, and in particular gives the same bound for any fixed bounded multiple of standard Brownian motion. In later sections we use profiles rescaled horizontally by~$w$ and vertically by~$\sqrt w$. The bounds are unchanged by this rescaling.
1:\section{Moving the displacement through the layers}\label{i:sec}
6:\begin{equation}\label{i:choice}
14:\begin{equation}\label{i:K}
20: D_{i+1}^J(w)&=\min_y\{D_i^J(y)+K_i(y,w)\}\,,\label{i:D}\\
22: H_i(y)&=\min_w\{K_i(y,w)+H_{i+1}(w)\}\,.\label{i:H}
25:\begin{equation}\label{i:level}
32:\begin{equation}\label{i:C}
54:   =\min_w\{C_{i+1}(w)+H_{i+1}(w-d\alpha_{i+1}(w))\}\,,\label{i:plus}\\
56:       \widetilde K_i^{z_i(b)}(y-d\alpha_i(y),w)+H_{i+1}(w)\}\,,\label{i:minus}\\
57: D_i^*(b)&=V_i^+(b)-V_i^-(b)\,.\label{i:star}
92:\begin{proposition}\label{i:tel}
94:\begin{equation}\label{i:sum}
114:\begin{equation}\label{i:sites}
123:\begin{equation}\label{i:near}
129:\begin{equation}\label{i:X}
136:\begin{equation}\label{i:Y}
145:\begin{equation}\label{i:det}
149:\subsection{Exact agreement after a change of exterior data}\label{i:match}
153:\begin{definition}\label{i:options}
164:\begin{equation}\label{i:short}
177:\begin{proposition}\label{i:equal}
179:\begin{equation}\label{i:invariance}
194:\subsection{The two estimates to be proved}\label{i:goal}
198: \mathcal R(\phi)&=\sum_{o\in\mathcal O}\E[X_o\phi(\Delta/Q)]+O(n^{-c_1})\,,\label{i:sumX}\\
199: \E\phi(\Delta/Q)&=\sum_{o\in\mathcal O}\E[Y_o\phi(\Delta/Q)]+O(n^{-c_1})\,,\label{i:sumY}\\
200: \sum_{o\in\mathcal O}\E\Lambda_o&\le C_\epsilon n^\epsilon\qquad\text{for every }\epsilon>0\,.\label{i:mass}
205:
… [1279 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:40:26</summary>

````text
<current_time_reminder>It is 2026-12-13 09:40:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:40:51*

````text
exec
await eval(load("bf"))("notes/count.md",`09:40. src/layers, approach, encounters written. Earlier label references exactly b:product e:trial for layered at all s multiple L between L,N_*, use g:trial and h:pinned. l:lin,...up costs for interval h_I≤2N_* with l:sub all offsets log H, Z_I local stretched exp. l:shell, l:weight Z_r about o, l:freq all sites with q fraction at l:radii choose Z after D,δ,λ1,λ2. l:joined and l:joint for lengths in any fixed enlargement when Z_r bounded and beyond center, proof sum cross annuli uses γ. l:compact fixed B square, α=ρ/2, L≤r≤N_*/(2B) all heights & motion, holder min at separation ≥1/B (incl change endpoint). l:short deterministic extension just after Lemma holds optional shift and short negative arbitrary visits within time v; ordinary minimum equal rounded bounded y upper via short, neighborhoods unchanged. l:ends polynomial locations bounded-cost connections polylog Q_L. l:whole q-terminal all s0≤l at ordinary walks slack polylog Q_s0 primed; unprimed up to n. l:center deterministic contraction using Z_r alone, with input displacement polylog W_{s_*} at visits within R W_r and |u'|≤1 at distances s_*=r n^upsilon to 2s_*, gives all motions and cost bound up to B r, slack B Q_r with fixed constant, applies globally over all sites and radii on Z_r≤Z with tilted prescribed start via l:whole.
e:moment proof old Portal shifted and d:span corrected, conditional. o:count o:total o:rare new proof ALL MOMENTS negligible and o:many improved with no terminal step. o:cylinder **new polynomial quantitative** allows any prices, admissible subinterval s/L≥H^Gamma and slack ≤H^−Γ Q_s with bounded square D=∞ allowed require all offsets≤H W_s and A≤H Q_s. Then in [s/H,s−s/H] simultaneous diameter W_s/H and all pairs share edge in every subinterval of length s/H, each except ≤C/H. Verified proof via a:compare with powers J=H^{2G+3} M1=J^40, l ratios and count for part box; k:variation handles rounding time to layer, m=J^C1 ≤l/(C0 L); raise Γ universal to cover all constants. Covers BOTH encounter cylinder and global long at tilted free terminal, replaces old Marks Lemma long by 8 lines using l:whole or l:sub. o:scale P_n^* R_* and o:walks fixed T0,D0,τ. 120 pp compiled through first 1000 words of src/encounters, scratch b12. Fig e:forcing adjusted B_z and fig o:offset viewed. No subagents.
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:40:51</summary>

````text
<current_time_reminder>It is 2026-12-13 09:40:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:41:23*

````text
exec
await eval(load("tx"))("marks",String.raw`\section{Where a layer contributes}\label{m:sec}

We return to the two classes~$A,B$ of Section~\ref{i:sec}. We show that both the change of cost and the first common cut are carried by encounters, proving~\eqref{i:sumX}--\eqref{i:mass}. We also locate \emph{all} the competing walks in~\eqref{i:short} near these encounters. Recall that the options in this definition are allowed even at sites where a comparison of the two prices would forbid them.

Use primes for units at~$t'=t_q$, and recall~\eqref{h:tilts}. We will repeatedly use
\begin{equation}\label{m:units}
 Q_L/Q\le C n^{-1/200}\,,\qquad d/W\le C n^{-1/100}\,,\qquad
 c n^{\zeta/10}Q\le Q_N'\le C n^{\zeta/2}Q\,,
\end{equation}
by~\eqref{w:growth} at both slopes. In particular~$|\delta|d\le C Q_L$ for~$\delta=q-p$.

\subsection{Repair in one layer}

For the next lemma use the options of Definition~\ref{i:options} in any layer~$i$, extending the choices to all cutoffs~$|z|\le n^3$ and both infinite cutoffs. The statements are simultaneous for all these choices.

\begin{lemma}\label{m:optional}
With overwhelming probability every fixed option minimum for one class differs from~$M_J$ by at most~$P_* Q_L$. At any lag,
\begin{equation}\label{m:uniform}
 |V_i^\pm(b)-V(b)|\le P_* Q_L\,.
\end{equation}
For fixed~$B_1$ every optional walk of value at most~$M_J+(\log n)^{B_1}Q_L$ has all heights within~$[-n^2,n^2]$. It can be made ordinary with slack~$P_* Q_L$ by replacing layer~$i$ and removing any displacement, keeping the height before any displacement at~$i$ and after any displacement at~$i+1$. Its original transverse motion in this layer is at most~$P_* W_L$.
\end{lemma}

\begin{proof}
Undo the displacement in each fixed option by translating the future as after Proposition~\ref{l:whole}. This yields a product law with a shift of the terminal price by at most~$|\delta|d$. Optimal walks and those within any fixed polylogarithmic multiple of~$Q_L$ of the corresponding option minimum satisfy Proposition~\ref{l:whole} with~$s_0=L$, simultaneously by polynomial unions. Indeed each is within the same amount of the optimum for its own starting point. This gives the height and motion bounds, for now relative to the minimum of each option. In every single layer in each field under consideration, all endpoint pairs in this height range with transverse displacement at most~$P_* W_L$ have minimum reduced cost of absolute value at most~$P_*' Q_L$ by~\eqref{l:sub} and~\eqref{g:upper}. Increase the height range temporarily by~$2d$ to include the shifts.

An optimal walk in either problem, ordinary or optional for a fixed class, can therefore be repaired in the other by replacing the one layer and retaining both neighboring pieces. The required change of displacement within the layer is at most~$d$. The old piece has cost bounded below by the same uniform lower estimate. This proves the assertion about the minima. Apply the motion bound again with an enlarged polylogarithmic tolerance to get the repair statement for all the indicated walks.

For the lower bound in~\eqref{m:uniform} drop the label restrictions and use the minimum estimates. For the upper bound in~\eqref{i:minus} take an ordinary minimizing site for~$C_i+H_i$. With its assigned label use the modified layer from the required new height to the old next cut height, then continue unchanged. For~\eqref{i:plus} take an ordinary minimizing site of~$C_{i+1}+H_{i+1}$. A shift at this site changes the continuation cost by at most~$P_* Q_L$. More generally
\begin{equation}\label{m:continuation}
 |H_{i+1}(w)-H_{i+1}(w+d)|\le P_* Q_L\qquad(|w|\le 2n^2)\,.
\end{equation}
Indeed, for each of the two heights repair the first layer of the minimizing continuation to the same next height, using the motion bounds for tilted optima at all these starts. At~$i+1=m$ the change is at most~$|\delta|d$. These choices give the upper bound.
\end{proof}

\subsection{The two strict labels}

Recall the difference~$D_i^*(b)$ of~\eqref{i:star}, the two labels~$\alpha_i$ and the cutoff~$z_i(b)$ of~\eqref{i:C}.

\begin{lemma}\label{m:strict}
With overwhelming probability, for every layer~$i$ and almost every lag~$b$, if~$D_i^*(b)\ne0$ then~$i\ge1$, the cutoff~$z=z_i(b)$ is finite with~$|z|\le2n^2$, and
\begin{equation}\label{m:lag}
 \begin{split}
 |b-\Delta|&\le P_* Q_L\,,\\
 D_i^A(z)+H_i(z)&\le M_A+P_* Q_L\,,\\
 D_i^B(z+1)+H_i(z+1)&\le M_B+P_* Q_L\,.
 \end{split}
\end{equation}
The two ordinary minimizing walks through the indicated sites have edge-disjoint prefixes up to cut~$i$.
\end{lemma}
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:41:23</summary>

````text
<current_time_reminder>It is 2026-12-13 09:41:23 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:41:28 UTC

I’m now connecting the counting estimate to the change in expected passage time. The key check is that if moving a displacement by one layer actually changes the minimum, two nearly optimal paths must arrive at neighboring heights with disjoint prefixes. I’m treating both directions of the comparison explicitly.

*Tool call — 2026-12-13 09:42:00*

````text
exec
await eval(load("tx"))("marks",String.raw`
\begin{proof}
Fix a lag with strict comparisons. Each minimizing walk in~\eqref{i:plus} or~\eqref{i:minus} is within~$P_* Q_L$ above the ordinary minimum for its own class after removing any lag. Indeed its charged value is at most~$V(b)+P_* Q_L$, which is at most the ordinary minimum of its class plus its lag and this error. The motion and repair conclusions of Lemma~\ref{m:optional} therefore apply uniformly. We claim that for a walk attaining the strictly smaller minimum, its height~$y$ at cut~$i$, before displacement, satisfies
\begin{equation}\label{m:cut}
 |y-z_i(b)|\le P_* W_L\,.
\end{equation}

\step{The smaller value uses the displacement at the later cut}
Suppose~$V_i^+< V_i^-$. Use a minimizing prefix to height~$w$ at~$i+1$ through~$y$ at~$i$. It has the same label at both cuts. Indeed a cheaper charged prefix at~$y$ would give a cheaper one at~$w$, and we have excluded ties. At~$i=0$ the label is prescribed at each start. If~$y$ is sufficiently far below the cutoff, the whole layer path lies below its separating line by the motion bound. It can be translated down by~$d$ in the modified layer with identical cost, as in Figure~\ref{fig:jump}. Its end is precisely the required site for the same continuation. If~$y$ is sufficiently far above the cutoff the path already works unchanged. The statements also hold for infinite cutoffs and the clipping of remote cutoffs, by the height bounds. Either case would contradict strict improvement.

\step{The smaller value uses the modified layer}
Suppose~$V_i^-< V_i^+$. Start the modified layer at~$y-d\alpha_i(y)$ and end at~$w$. Far from the cutoff the layer path can be put back in the original environment exactly, ending at~$w'=w+d\alpha_i(y)$. If~$\alpha_{i+1}(w')=\alpha_i(y)$, this would give~$V_i^+\le V_i^-$, a contradiction. Otherwise take an ordinary prefix minimizing~$C_{i+1}(w')$ and continue with the ordinary optimal suffix there. Its charged value is at most
\begin{equation*}
 V_i^-(b)+H_{i+1}(w')-H_{i+1}(w)\le V(b)+P_* Q_L
\end{equation*}
by~\eqref{m:continuation}. Its height~$y'$ at cut~$i$ has label opposite to that of~$y$, and~$|y'-y|\le P_* W_L$ by the two layer motion bounds. This proves~\eqref{m:cut} in this case as well.

The cutoff is thus finite and~$|z|\le2 n^2$. At~$i=0$ this situation is impossible, since every initial site is at distance at least~$n^{-a}W/2-1\gg P_* W_L$ from that cutoff.

\step{Comparing the neighbors}
By repair there is now an ordinary charged walk through~$y$ with value at most~$V(b)+P_* Q_L$. Replace the layers immediately before and after the cut to go through~$z$ or~$z+1$ instead. The cost increase is at most~$P_* Q_L$ by~\eqref{m:cut} and the same uniform bounds. Minimizing the prefix there can only lower the cost, so
\begin{equation*}
 \max\{D_i^A(z)+H_i(z),\,D_i^B(z+1)+b+H_i(z+1)\}\le V(b)+P_* Q_L\,.
\end{equation*}
The two terms are at least~$M_A,M_B+b$ respectively, giving~\eqref{m:lag}. If the two optimal prefixes met at a vertex in the same layer, exchanging their remaining portions to the two heights would give competitors with the same sum of charged costs. This contradicts the two strict inequalities at~$z,z+1$.
\end{proof}

All factors in~\eqref{m:uniform} and~\eqref{m:lag} can be chosen before~$B_0$. Fix~$B_0$ large enough in~$b_L=(\log n)^{B_0}Q_L$ to dominate them. A second application of Lemma~\ref{m:optional} at tolerance~$4b_L$ can use larger polylogarithmic factors.

\subsection{Comparison on the entire strip}

Let~$f$ be any prices on a nonempty finite set of initial heights in~$[-W_N',W_N']$, with minimum zero, and no other starts. Use the reduced cost for~$\ell'$ and a free terminal, adding~$f$ at the start. In this normalization our original problems use~$f_A,f_B$ respectively, up to a common deterministic constant. Indeed
\begin{equation*}
 f_J(y_0)+\delta y_0+A(\pi)-\delta y_m
       = f_J(y_0)+A'(\pi)+N(h(q)-h(p))\,.
\end{equation*}
Their supports are in this window by~\eqref{i:choice} and~\eqref{m:units}.

\begin{corollary}\label{m:long}
Given~$e>0$ there is~$h_e>0$ depending only on the law and~$e$ such that outside probability~$C n^{-h_e}$ the following hold for all walks of slack~$n^{-e}Q_N'$ for these prices.
\begin{enumerate}
\item Their heights at each cut in~$[N n^{-h_e}, N-N n^{-h_e}]$ have diameter at most~$n^{-h_e}W_N'$.
\item Each pair has a common ordinary edge between times~$N/4$ and~$N/3$.
\end{enumerate}
\end{corollary}

\begin{proof}
For each such walk the slack for its own start is no larger. Proposition~\ref{l:whole} with~$s_0=N$ gives the terminal displacement and cost bounds by polylogarithmic multiples of~$W_N',Q_N'$. The same position bound at all visits follows from the proof there, by splitting at a visit and using~\eqref{l:lin}. The exceptional probability is smaller than any power. Choose~$H=n^{h_e}$ with~$\Gamma h_e<\min(e,1/20)$ in Lemma~\ref{o:cylinder} and apply it with~$D=+\infty$ at slope~$t'$. We have~$N/L\ge n^{1/20}$ and the required slack bound. A subinterval of whole layers of length at least~$N/H$ fits between~$N/4$ and~$N/3$ for large~$n$.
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

<details><summary>Context added by the Codex harness — 2026-12-13 09:42:00</summary>

````text
<current_time_reminder>It is 2026-12-13 09:42:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:42:32*

````text
exec
await eval(load("tx"))("marks",String.raw`
\subsection{Excluding the ends of the strip}\label{m:ends}

Choose~$0<h_0<10^{-4}$ less than the exponent~$h_e$ of Corollary~\ref{m:long} at~$e=1/1000$. This fixes~$\zeta,a$ by~\eqref{i:choice}, taking for instance~$a=\zeta/200$. Also, with overwhelming probability,
\begin{equation}\label{m:delta}
 |\Delta|\le P_* n^{a/2} Q\,.
\end{equation}
In fact each of the two minima in~\eqref{h:U} lies between the smallest and largest values of~$F$ on the union of the initial sets. Use~\eqref{g:holder} at tilt~$q$ and the comparison of the two profiles in the proof of~\eqref{h:join}, whose error of order~$n^{1/12}$ is smaller than~$Q$.

Temporarily consider the definitions of~$X_o^{\rm abs},Y_o$ without the time restriction on~$\mathcal O$, retaining~$|jd|\le n^3/2$. In the initial layer take the cost comparison to be zero by Lemma~\ref{m:strict} on its good event, allowing the definition of~$Y_o$ at~$i=0$. The height restriction loses no contributions on the good events of Lemmas~\ref{m:optional} and~\ref{m:strict}.

Whenever~$\Lambda_o>0$, we have two walks, one for each problem, with slack at most~$b_L$, disjoint prefixes up to cut~$i$ and sites within~$P_* W_L$ of~$o$ at this cut, with overwhelming probability simultaneously. For~$X_o^{\rm abs}>0$ use~\eqref{i:near} and Lemma~\ref{m:strict}. For~$Y_o=1$ the two selected walks have disjoint prefixes by the common continuation property. Their heights at cut~$i$ differ by at most~$P_* W_L$ by Proposition~\ref{l:whole}, since they coincide at cut~$i+1$. In both cases Proposition~\ref{l:whole} also gives the remaining motion condition in the encounter definition wherever the required cuts are available. Fix~$A_0$ in~\eqref{o:scale} large enough for these statements, including the addition of the location error to the motion bounds. This gives encounters in either range used below, subject only to the distance from the ends.

\step{Early layers}
If~$iL<n^{1-h_0/16}$ the two walks just described would start at distance at least~$n^{-a}W$ and reach distance at most~$P_* W_L$. But by the same motion bounds each would have transverse change at most
\begin{equation*}
 P_* W_{\max(L,iL)}\le C P_* n^{-h_0/80}W=o(n^{-a}W)\,.
\end{equation*}
Thus with overwhelming probability the early layers make no contribution, including to~$Y$.

\step{One common problem for late layers}
Use the union of the two starting sets with their given prices as a single problem with the same free tilted terminal in the primed units of Corollary~\ref{m:long}. Put~$e_1=\zeta/40$. By~\eqref{m:units} and~\eqref{m:delta}, with overwhelming probability any walk of either problem of slack at most~$b_L$ has slack at most
\begin{equation*}
 |\Delta|+b_L\le n^{-e_1}Q_N'
\end{equation*}
in the common problem. By Corollary~\ref{m:long} at~$e_1$ there is some~$c_3>0$ such that
\begin{equation}\label{m:late}
 \PP(B_{\rm late})\le C n^{-c_3}\,,
\end{equation}
where~$B_{\rm late}$ means there are two walks of slack~$n^{-e_1}Q_N'$ for the common problem with no shared edge between~$N/4$ and~$N/3$. Thus the selected paths have a common cut before time~$N/2$ except on this event and negligible exceptions. A common edge gives a common vertex in a layer copy and a common exit at the next cut. With these exceptions exactly one~$Y_o$ in~$\mathcal O$ equals one. This proves~\eqref{i:sumY} since their sum is always at most one.

\step{The weight of the late terms}
On the simultaneous good events any positive mass at time~$iL\ge N/2$ supplies disjoint prefixes through time~$N/2$, so implies~$B_{\rm late}$. To sum with the mass, take~$0<\epsilon_1<\min(c_3/4,1/100)$ fixed. If~$N-iL<n^{19/20+\epsilon_1}$, the number of such layers is at most~$C n^{\epsilon_1}$. Use the deterministic polylogarithmic bound~\eqref{i:det} per layer and~\eqref{m:late}. This gives a negative power bound on the expected sum in these layers.

For the other layers with~$iL\ge N/2$, use the encounter definition with
\begin{equation*}
 19/20<1-\lambda_2<1-\lambda_1<19/20+\epsilon_1/2
\end{equation*}
and~$\upsilon>0$ small enough for~$R_*<n^{19/20+\epsilon_1}$. Each location carrying mass is now an encounter. Use~\eqref{o:rare} with~$B=B_{\rm late}$ and the polylogarithmic bound per site. This proves for some~$c_4>0$ that
\begin{equation}\label{m:discard}
 \E\sum_{o\text{ outside the retained time range}}\Lambda_o\le C n^{-c_4}\,.
\end{equation}
Overwhelming exceptions are harmless here because of the deterministic bounds and the polynomial number of layers.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:42:32</summary>

````text
<current_time_reminder>It is 2026-12-13 09:42:32 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:42:36 UTC

The new moment bound has already shortened two steps. The proof can now discard late contributions using the probability that the paths remain disjoint, and it can control the weight of exceptional encounters without a separate resampling argument for each case.

*Tool call — 2026-12-13 09:43:11*

````text
exec
await eval(load("tx"))("marks",String.raw`
\subsection{The mass bounds and the remaining walks}

Use henceforth
\begin{equation}\label{m:radii}
 \lambda_1=h_0/8\,,\qquad \lambda_2=h_0/4\,,\qquad \upsilon=h_0/32\,,
 \qquad \mathcal D=\{r=2^jL:n^{1-h_0/4}\le r\le n^{1-h_0/8}\}\,.
\end{equation}
The required time margin for encounters is~$2n^{1-3h_0/32}$, smaller than the available margin on~$\mathcal O$. In particular every~$o\in\mathcal O$ with~$\Lambda_o>0$ is an encounter with overwhelming probability simultaneously. We use the common reduced form with separate endpoint prices~$D_0^J,H_m$, which preserves all slacks. By~\eqref{i:det} and~\eqref{o:total} for every fixed integer~$j\ge1$ and~$\epsilon>0$,
\begin{equation}\label{m:mass}
 \E\left(\sum_{o\in\mathcal O}\Lambda_o\right)^j\le C_{j,\epsilon}n^\epsilon\,.
\end{equation}
Indeed take a smaller exponent in~\eqref{o:total} to absorb the logarithms. This proves~\eqref{i:mass}.

\begin{proof}[Proof of~\eqref{i:sumX}]
In~\eqref{i:sum} the integrands in the bounded lag interval have moments of every fixed order bounded polynomially in~$n$, uniformly in the prices after normalization, by the proof of Proposition~\ref{i:tel}. In particular we may use the good events of Lemmas~\ref{m:optional} and~\ref{m:strict} with negligible error after summation and integration, by Cauchy--Schwarz. On them every nonzero contribution meets the requirements in~\eqref{i:X} by~\eqref{m:uniform} and~\eqref{m:lag}. Conversely~$[\Delta-b_L,\Delta+b_L]\subset[-n^4,n^4]$ by~\eqref{m:delta} with overwhelming probability. Discard the end terms by~\eqref{m:discard}. We can replace~$\phi((b-\delta d)/Q)$ by~$\phi(\Delta/Q)$ in the remaining sum with absolute error bounded by
\begin{equation*}
 \left(\frac{b_L}Q+\frac dW\right)\sum_{o\in\mathcal O}\E X_o^{\rm abs}\,.
\end{equation*}
This is bounded by a negative power by~\eqref{m:mass} and~\eqref{m:units}. This completes the proof of~\eqref{i:sumX}--\eqref{i:mass}.
\end{proof}

For the exchange in~\eqref{i:exchange} we need two further conclusions. We say that a property holds \emph{up to mass~$\eta$} if
\begin{equation}\label{m:measure}
 \sum_{o\in\mathcal O}\E\big[\Lambda_o\,\one_{\{\text{property fails at }o\}}\big]\le\eta\,.
\end{equation}
The property can concern both the sample and the location.

\begin{proposition}\label{m:good}
Fix~$T_0,D_0,\tau$ as in Section~\ref{o:sec} and any~$\omega_0>0$. There exist~$\sigma,c_5>0$ such that up to mass~$C n^{-c_5}$ the following hold at locations of positive mass.
\begin{enumerate}
\item The encounter condition holds, and at least a fraction~$1-\omega_0$ of~\eqref{m:radii} pass the two tests for~\eqref{o:walks} with tolerance~$\sigma Q_r$.
\item All walks in~\eqref{i:short}, for both classes and every option at~$o$, have sites at cut~$i$ within
\begin{equation}\label{m:close}
 n^{-h_0/2} W_r
\end{equation}
of~$o$ for \emph{every} radius in~\eqref{m:radii}. This holds on both sides of any displacement there.
\end{enumerate}
\end{proposition}

\begin{proof}
The first assertion follows from~\eqref{o:many} and the polylogarithmic bound per site. For the second, apply Corollary~\ref{m:long} separately to the two classes with~$e=1/1000$. We can use the larger diameter~$n^{-h_0}W_N'$ and smaller time interval with margins~$N n^{-h_0}$. Our retained interval lies in this time range for large~$n$ by~\eqref{i:choice}. The exceptional event has probability bounded by a negative power. By~\eqref{m:mass} and Cauchy--Schwarz it has mass bounded by a negative power as well.

At each location of positive mass we have the two ordinary witnesses of Section~\ref{m:ends}, within~$P_* W_L$ of~$o$. Repair each of the optional walks by Lemma~\ref{m:optional} at tolerance~$4b_L$. They now have ordinary slack~$P_* Q_L\le n^{-1/1000}Q_N'$ by~\eqref{m:units}. Thus every repaired height at cut~$i$ lies within~$n^{-h_0}W_N'$ of the witness height of the same class. The repair keeps the height just before the displacement, and the change to the other side is at most~$d$. Finally
\begin{equation*}
 \frac{W_N'}{W_r}\le C n^{\zeta+h_0/4}\,,\qquad
 n^{-h_0}W_N'+P_* W_L+d\le n^{-h_0/2} W_r
\end{equation*}
by~\eqref{m:units}, \eqref{h:tilts} and~\eqref{w:growth}. This proves~\eqref{m:close}.
\end{proof}

The neighborhood in~\eqref{m:close} need not be of order~$W_L$. Its purpose is to control the paths under changes of the exterior at much larger radii. For example, fix~$Z$ and use~\eqref{l:coords} at a radius of~\eqref{m:radii} with~$Z_r\le Z$. By Lemma~\ref{l:center} and the observation following it, at a location satisfying the second assertion, all the ordinary walks in~\eqref{i:short} and the repairs obey
\begin{equation}\label{m:window}
 |y|\le n^{-h_0/2}+C_Z(2h+L/r)^\alpha
                  \qquad (|u|\le h,\quad 0<h\le1/16)
\end{equation}
on the same simultaneous estimates of overwhelming probability. Their slack is~$o(Q_r)$ and both time margins exceed~$3r n^\upsilon$. For an optional walk the additional error within the one replaced layer is at most~$P_* W_L/W_r=o(1)$ by Lemma~\ref{m:optional}. In particular by first fixing~$h$ small and then taking~$n$ large, these walks stay in an arbitrarily narrow fixed window in the indicated time range.
`)
store("b13",load("b12")+" marks")
await eval(load("checkbk"))("marks")
await eval(load("build"))(load("b13"),510)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 4.7 seconds
Output:


over target  src/marks.tex:16 lemma []: 110 words (target 100)
over target  src/marks.tex:171 proposition []: 103 words (target 100)
TOO MANY REFERENCES  src/marks.tex:171 proposition []: 5 (cap 4): a statement must state, not list
shape: 4 environments, 0 over word cap, 1 over reference cap, 2 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

test words 58659 lines 5043 labels 542
unused 122 a:all, a:count, a:margin, a:sparse, b:D, b:heavysec, basics, c:J, c:contact, c:integration, c:move, c:regular, c:top, d:all, d:fast, d:gain, d:price, d:red, d:region, d:sec, e:bands, f:extremes, f:firstwidth, f:flat, f:rate, f:select, f:widths, g:rough, h:cuts, h:exchange, h:spacing, i:D, i:K, i:Y, i:coefficient, i:goal, i:match, i:sites, intro, j:cost, j:dual, j:dyadic, j:iterate, j:join, j:loc, j:profile, j:sec, j:shift, j:weak, j:weakthm, k:cover, k:many, k:mom, k:product, l:contract, l:freqsec, l:local, l:motion, l:sec, m:good, m:measure, m:sec, m:window, main:bm, main:coll, main:fast, main:proc, main:wandl, main:wandu, n:projection, n:scale, n:soft, n:support, o:box, o:count, o:fine, o:inside, o:number, p:concl, p:mean, p:pinchange, q:natural, q:steps, r:finite, r:one, r:rate, s:band,
unused source 11 AB, ABG, ABI, AD, Ale, DCTT, DEP, Mar, RSZZ, vBK, zhang
Output written on test.pdf (131 pages, 1099792 bytes).
Pages:           131
File size:       1099792 bytes

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:43:16</summary>

````text
<current_time_reminder>It is 2026-12-13 09:43:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:43:29*

````text
exec
await eval(load("te"))("marks",s=>s.replace("of~$o$ for \\emph{every} radius in~\\eqref{m:radii}.","of~$o$ for \\emph{every}~$r\\in\\mathcal D$."))
await eval(load("bf"))("notes/count.md",`09:43. b13 scratch compiled 131 pages through Marks m:sec. m:units Q_L/Q ≤ C n^-1/200, Q_N'∈[c n^{ζ/10}, C n^{ζ/2}]Q. m:optional repair option before cut i after i+1, minimum differs at most P_* Q_L. m:long derived from quantified o:cylinder. h0 fixed section m:ends, b_L B0 fixed after m:strict before other polylogs. m:radii λ1=h0/8,λ2=h0/4, υ=h0/32. All i:sumY i:sumX i:mass PROVED. In fact m:mass E[(ΣΛ)^j]≤C_{j,ε}n^ε for all fixed, simpler via o:total. m:good up to mass (m:measure) C n^−c locations of positive mass satisfy encounter + near tests (o:walks) most radii, all option location at o m:close n^−h0/2 W_r every r even failed. m:window near visits |u|≤h≤1/16 at Z_r≤Z simultaneous all tested ordinary, repairs and options error o(1) from l:center. i:exchange only remains to prove in VI. Next channels, match, exchange. 
`,">>")
await eval(load("b"))("nl -ba ../../channels.tex|sed -n '56,343p'; cat ../channels-check.md",5897)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:



Warning: truncated output (original token count: 6751)
Total output lines: 241

    56	\[
    57	 P(v)=v_2-tv_1,\qquad \ell(v)=g(t)v_1+g'(t)P(v).
    58	\]
    59	For a walk from~$x$ to~$y$ use the reduced cost
    60	\[
    61	 A(\pi)=\sum_{e\in\pi}\tau_e-\ell(y-x)
    62	\]
    63	with multiplicities in the sum. The estimates use the scales
    64	\begin{equation}\label{scales}
    65	 d_t(u)=\tfrac12(g(t+u)+g(t-u))-g(t),\qquad
    66	 s d_t(Q_s^2/s)=Q_s>0,\qquad W_s=Q_s^2 .
    67	\end{equation}
    68	We use the strict convexity and differentiability result of~\cite{use}. Constants here are uniform in the indicated slopes.
    69	
    70	\paragraph{Layers.}
    71	Time is the first coordinate. Divide a vertical strip of length~$N$ into layers of integer length~$L$ dividing~$N$, omitting the vertical edges on each of their faces. Walks cross the layers in order with arbitrary motion inside each one. More precisely, use separate copies of the layers, and a directed transition of cost zero from each exit site to the identical entrance site of the next layer. All ordinary edges can be traversed in either direction. A walk can visit a face in its own layer more than once. We count common edges only among ordinary edges. Subwalks can begin and end at arbitrary sites in the appropriate layer copies. The reduced cost uses the physical displacement. All transitions have zero displacement.
    72	
    73	
    74	Take a large integer~$k$, put~$n=k^{20}$ and~$L=k^{19}$, and use
    75	\[
    76	 r=2^m L,\qquad n^{19/20+\xi_0}\le r\le n,\qquad
    77	 \xi_0>0\ \text{fixed}.
    78	\]
    79	We work on an interval of whole layers of time length~$\alpha r$ for~$\alpha=1$ or~$1/2$. Center at its initial time and a given height, and use normalized coordinates and costs
    80	\[
    81	 a=v_1/r,\qquad y=P(v)/W_r,\qquad \mathcal A(\pi)=A(\pi)/Q_r ,
    82	\]
    83	where the physical vertex coordinates~$v$ are relative to the center. In particular~$0\le a\le\alpha$. The construction is invariant under integer translations of the reference system.
    84	
    85	\paragraph{Data.}
    86	Fix~$D\ge2$ and~$0<\delta_0<1$. Take one or two real functions~$f_l$ on~$[0,\alpha]$ with
    87	\[
    88	 |f_l|\le D,\qquad \operatorname{Lip}(f_l)\le D,\qquad
    89	 f_2-f_1\ge\delta_0\quad\text{in the two-curve case}.
    90	\]
    91	At either end use the site nearest the prescribed value of~$f_l$ in normalized height, with a fixed rounding rule. These sites will be called anchors. Specify also numbers~$b_l\in[-D,D]$. We will give a crossing near curve~$l$ with normalized cost close to~$-S+b_l$ for the same large deterministic~$S$.
    92	
    93	We may work with a fixed finite number of environments on the same interval. Each has the product law, and they agree in~$|y|\le D+1$. The ordinary edge variables in this common region are independent of all remaining variables. The remaining variables may be coupled arbitrarily ac
… [20716 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:43:29</summary>

````text
<current_time_reminder>It is 2026-12-13 09:43:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:43:35*

````text
exec
await eval(load("b"))("nl -ba ../../channels.tex| sed -n '151,219p'; sed -n '144,157p' src/doubling.tex; grep -n -Ei 'instr|curve|match|channels' ../review/local.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

   151	To check the first assertion apply the minimum and walk estimates of~\cite[Theorem~A]{layers} at length~$s$ around every menu center. For sites inside a layer, complete the end portion along slope~$t$ to a neighboring cut by~\cite[Section~4.3]{layers}. The extra cost is bounded above by~$C(\log n)^C Q_L=o(q)$, and the transverse displacement relative to~$t$ is~$o(w)$ for fixed~$K$. All centers are in a fixed multiple of~$W$ from the reference line, and we may translate the whole system before applying the estimates. There are polynomially many tests in~$K$, so the stretched exponential tails give a power of~$\log K$ for the bound. For~\eqref{old} use the subinterval lower bound~\cite[(2.5),(2.9)]{layers} at~$ms$. In this bound the logarithm of the endpoint offsets in units of~$W_{ms}$ is bounded by
   152	\[
   153	 C_D\log(2K)+C\log(2+|\Delta P|/W_{ms}).
   154	\]
   155	Absorb a fixed power of the latter logarithm into half the linear lower bound and a constant. Then use~$Q_{ms}\le \sqrt m\, q$. The estimates hold for all endpoints, with no upper restriction on the second height.
   156	
   157	\subsection{A choice of strength}
   158	
   159	Let~$H_i\ge1$ denote a requested saving in units of~$q$. In a menu box condition on the existence of a walk in it between the two prescribed sites at its time ends nearest its center line, with reduced cost at most~$-H_i q$. This event is decreasing and has probability at least
   160	\begin{equation}\label{price}
   161	 \exp(-C_3 H_i^2)
   162	\end{equation}
   163	for fixed~$K,H_i$ and large~$n$. In fact divide the middle quarter of the slot into~$J$ parts where~$J$ is the least power of two above~$C_4 H_i^2$ for a sufficiently large~$C_4$. Use consecutive trials of~\cite[Lemma~2.1]{portal} on the central line. The saving on success is at least~$c_3 J Q_{s/(4J)}\ge c_3\sqrt J\, q/2$ by~\eqref{rat}. The confined trials fit for a single fixed~$D_1$ independent of~$H_i$, and are independent. This proves~\eqref{price}.
   164	
   165	Use the monotone conditional change of~\cite[Section~3]{portal} in that box, implemented with independent auxiliary variables at atoms. For a test with just this change, we require
   166	\begin{equation}\label{boxlow}
   167	 A_{\rm new}(\pi)\ge -B_i q
   168	\end{equation}
   169	for every segment of the slot with both endpoints in this box. It may leave and return. This test can use any one of the environments for which the inputs agree on the common region. We impose it in all of them. In the product law before the change the probability of violating the corresponding inequality is at most~$C e^{-c_4 B_i^\omega}$ for some~$\omega>0$ by~\cite[Lemma~2.1]{layers}, centering on the menu line and using its linear lower test with bounded endpoint offsets. In the changed law the bound is at most
   170	\begin{equation}\label{inputfail}
   171	 C\exp(C_3 H_i^2-c_4 B_i^\omega)
   172	\end{equation}
   173	by~\eqref{price}. The c
… [7804 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:43:35</summary>

````text
<current_time_reminder>It is 2026-12-13 09:43:35 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 09:44:01</summary>

**Testing adaptive strength schedule**

**Formulating finite list lemma**

**Preparing finite-list diagram**

</details>

*Tool call — 2026-12-13 09:45:31*

````text
exec
await eval(load("bf"))("notes/figures.md",`Fig v:targets. Question. How can many small local changes prescribe a continuous range of costs even for a two-point law? Idea. One bounded curve with eight intervals, selected boxes in each middle quarter, anchors. Below, plot U_j−t_j in schematic cost units with sequence 0,3,−5,−2,1,−7,−4,−1,2, representing increments +3,−8. Strong changes when previous U−t>0 at intervals 2,5. Different shading/marking for two strengths. No probabilistic claim on those numbers, slopes stylized. 
`,">>")
await eval(load("tx"))("channels",String.raw`\section{Prescribing a cost along a curve}\label{v:sec}

There are two tasks in making the exterior data agree as in Proposition~\ref{i:equal}. The first is to bring paths with different exterior data close together in a region where they can be compared. The second is to make them intersect there. For the first task we will arrange a path of prescribed cost near each of two given curves, with enough precision to offset the difference in the prices of reaching the curves. The second task, which requires an exact equality, will use unchanged layers.

A difficulty with the first task is that the weight law could have just two atoms. We use a large number of short intervals and a choice of only two changes in each. We measure the actual minimum up to the end of one interval before deciding which change to use in the next. The saving accumulated in this way will have a small error, uniformly along the curve.

\subsection{The prescribed data and the conclusion}

Take~$r$ as in~\eqref{m:radii} and an interval of whole layers of time length~$\alpha r$, where~$\alpha=1$ or~$1/2$. Center at its initial time and a given height, and use coordinates
\begin{equation}\label{v:coord}
 a=v_1/r\,,\qquad y=P(v)/W_r\,,\qquad
 \mathcal A(\pi)=A(\pi)/Q_r\,,
\end{equation}
where the physical vertex coordinates~$v$ are relative to the center. In particular~$0\le a\le\alpha$. The construction is invariant under integer translations of the reference system.

Fix~$D\ge2$ and~$0<\delta_0<1$. Take one or two real functions~$f_l$ on~$[0,\alpha]$ with
\begin{equation}\label{v:curves}
 |f_l|\le D\,,\qquad \Lip(f_l)\le D\,,\qquad
 f_2-f_1\ge\delta_0\quad\text{in the two-curve case}\,.
\end{equation}
At either end use the site nearest the prescribed value of~$f_l$ in scaled height, with a fixed rounding rule. These sites will be called anchors. Specify also numbers~$b_l\in[-D,D]$. We will give a crossing near curve~$l$ with scaled cost close to~$-S+b_l$ for the same large deterministic~$S$.

We may work with a fixed finite number of environments on the same interval. Each has the product law, and they agree in~$|y|\le D+1$, using midpoints for membership of edges. The edge variables in this common region are independent of all remaining variables. The remaining variables may be coupled arbitrarily across the environments. This will allow different continuations outside the region of the curves. One environment is permitted. The data~$f_l,b_l$ can be specified using the full original sample, including additional information outside the interval.

Fix~$H\ge D+1$ and~$0<\epsilon<\delta_0/20$. We seek a change of weights, confined to a specified union of boxes in the common region, with the following conclusions simultaneously in the given environments.
\begin{enumerate}
\item[(a)] For each~$l$ there is a walk through the interval between its anchors staying within~$\epsilon$ of~$f_l$, of scaled cost at most~$-S+b_l+\epsilon$.
\item[(b)] Any walk within the interval that visits a box and has scaled cost at most~$-S+H$ has initial time at most~$\epsilon$, final time at least~$\alpha-\epsilon$ and for one index~$l$ satisfies
\begin{equation}\label{v:force}
 |y-f_l(a)|\le\epsilon\quad\text{at every visit}\,,\qquad
 \mathcal A(\pi)\ge -S+b_l-\epsilon\,.
\end{equation}
\end{enumerate}
A visit means a visit to a vertex in one of the specified boxes in its layer copy. Walks may begin or stop in a box. In particular every segment visiting the boxes has scaled cost at least~$-S-D-\epsilon$. A walk visiting no box uses its original weights.

\begin{proposition}\label{v:main}
For any~$\eta_0>0$ there is an input test on the interval with probability at least~$1-\eta_0$ of passing, a number~$10H\le S\le C$ and a list of at most~$C$ random changes, all independent of the prescribed data. Each change weakly decreases weights and takes the joint law to one of density at most~$C$ relative to the original law. On every passing input, with conditional probability at least~$1/2$ over fresh randomness, for every admissible choice of data some member of the list gives (a)--(b).
\end{proposition}

Here~$S$ can depend on~$r,t,\alpha$ and the fixed parameters, and can be required to exceed any given fixed bound. All estimates are uniform for sufficiently large~$n$. The threshold for~$n$ and the constant~$C$ may depend on all fixed parameters, including the number of environments. To interpret the simultaneous statement, we will specify a single measurable event in the fresh randomness on which the asserted existence holds for every choice. The change in each member uses only the common weights and fresh randomness. For any measurable selection from this list, even one using the full data, the density bound still holds with a larger constant, by summing the bounds for its members.
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:45:31</summary>

````text
<current_time_reminder>It is 2026-12-13 09:45:31 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:45:37 UTC

The manuscript now proves the bounds on the total contribution of the layers. I’m writing the next step around a question readers may have about discrete weights. How can two possible edge weights produce a prescribed cost to high accuracy? The construction chooses between two local changes after measuring the error so far. I’ll show that choice in a figure.

*Tool call — 2026-12-13 09:45:57*

````text
exec
await eval(load("tx"))("channels",String.raw`
\subsection{The small boxes}

Let~$K$ be a large power of two, fixed independently of~$n$. Use~$K$ equal time intervals, with units
\begin{equation}\label{v:small}
 s=\alpha r/K\,,\qquad q_s=Q_s\,,\qquad w=W_s\,,\qquad
 Q=Q_r\,,\quad W=W_r\,.
\end{equation}
In this section~$Q,W$ always refer to~$r$. All indicated dyadic time cuts are whole layer cuts for sufficiently large~$n$. By~\eqref{w:growth},
\begin{equation}\label{v:rat}
 q_s/Q\le C K^{-\rho}\,,\qquad K q_s/Q\ge\sqrt{\alpha K}\,.
\end{equation}
Bounds as~$K$ grows are uniform for all~$n$ sufficiently large depending on~$K$. We use~$P_K$ for a fixed sufficiently large power of~$\log K$. In particular~$P_K q_s/Q$ tends to zero in this order.

Place anchors at the rounded curve positions at each division time. In each interval for each curve choose a line of physical slope~$t$ whose transverse coordinate is within~$w$ of the curve's physical transverse position at the middle of the interval. Use a fixed grid of spacing~$\lfloor w\rfloor$ so that there are at most~$C_D K$ possible centers per interval, by~\eqref{w:growth}. The corresponding box consists of the middle quarter of the interval and the sites within transverse distance~$D_1 w$ of this line, with~$D_1$ a fixed large constant below. Only edges with both endpoints there in those layers are used for changes. Put
\begin{equation*}
 \mathcal T_l=\{(a,y):|y-f_l(a)|\le\delta_0/10\}\,.
\end{equation*}
Each box lies inside the tube of its curve, and the tubes are disjoint. Indeed the variation of the transverse position of a curve over one interval is at most~$D W/K\le2D w$. The total distance of box sites from the curve in units of~$W$ tends to zero. The same observations apply to the rounded anchors. The specified union in (b) consists of the chosen boxes.

\step{Tests on the original environment}
Require the following in all environments.
\begin{enumerate}
\item From any initial anchor of one short interval there are connections to every site of the box and from there to the final anchor of the interval, of reduced cost at most~$P_K q_s$ each. These can be taken within transverse range~$P_K w$ of the line of the box, hence inside~$\mathcal T_l$.
\item For every segment of the original walk graph staying within~$m$ successive intervals with at least one endpoint in~$|y|\le D+1$, writing~$\Delta P$ for its physical transverse displacement,
\begin{equation}\label{v:old}
 A(\pi)\ge c_1|\Delta P|/Q_{ms}-P_K Q_{ms}\,,\qquad 1\le m\le K\,.
\end{equation}
\end{enumerate}
In the first test use every candidate box and every anchor within~$(2D+3)w$ of its line at the corresponding end of the short interval. Thus neither test uses the choice of curves.

These tests fail with probability at most~$\eta_0/3$ for large~$K,n$. For the first assertion apply~\eqref{l:sub} in each short interval with line through each possible center. Between cuts at separation comparable to~$s$ use~\eqref{l:up} for the cost and~\eqref{l:lin} split at a transverse extreme for the range. For sites inside a layer, complete the end portion along slope~$t$ to a neighboring cut by Section~\ref{l:ends}. The extra cost is at most~$C(\log n)^C Q_L=o(q_s)$ and the transverse displacement relative to~$t$ is~$o(w)$ for fixed~$K$. Translate the system before applying the estimates if necessary. Since there are polynomially many tests in~$K$, the stretched exponential tails give a power of~$\log K$ for the bound. For~\eqref{v:old} one can apply~\eqref{d:amp} from either endpoint to the projections, covering the possible endpoint range by~$O_D(K)$ cells at each length and time position, and summing the errors in probability. We always test only walks staying in the indicated intervals. The other endpoint is allowed to be arbitrarily far away.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:45:57</summary>

````text
<current_time_reminder>It is 2026-12-13 09:45:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:46:19*

````text
exec
await eval(load("tx"))("channels",String.raw`
\step{Two strengths of change}
Let~$H_i\ge1$ denote a requested saving in units of~$q_s$. In a candidate box condition on the existence of a walk in it between the two prescribed sites at its time ends nearest its center line, with reduced cost at most~$-H_i q_s$. This event is decreasing and has probability at least
\begin{equation}\label{v:price}
 \exp(-C_2 H_i^2)
\end{equation}
for fixed~$K,H_i$ and large~$n$. Indeed divide the middle quarter into~$J$ parts where~$J$ is the least power of two above~$C_3 H_i^2$ for a sufficiently large~$C_3$. Use consecutive trials of~\eqref{e:trial} on the central line. The saving on success is at least~$c_2 J Q_{s/(4J)}\ge c_2\sqrt J\, q_s/2$ by~\eqref{w:growth}. The confined trials fit for a single fixed~$D_1$ independent of~$H_i$ and are independent. This proves~\eqref{v:price} and fixes the box widths used in the original tests.

Use the monotone conditional change of Section~\ref{q:test} in that box, implemented with independent uniform variables at atoms. For a test with just this change require
\begin{equation}\label{v:boxlow}
 A_{\rm new}(\pi)\ge -B_i q_s
\end{equation}
for every segment of the short interval with both endpoints in this box. The segment may leave and return. Impose this in each environment. In the product law before the change the probability of violating the corresponding inequality is at most~$C e^{-c_3 B_i}$ for large~$B_i$, by~\eqref{d:amp} at length~$s$ with a bounded number of starting cells. In the changed law the bound is at most
\begin{equation}\label{v:prob}
 C\exp(C_2 H_i^2-c_3 B_i)
\end{equation}
by~\eqref{v:price}. The constants include the fixed number of environments.

Take four numbers~$H_1,B_1,H_2,B_2$ as follows, all bounded by fixed powers of~$\log K$. Choose~$H_1$ with~$H_1/P_K\to\infty$, then~$B_1\ge H_1$ large enough to make~\eqref{v:prob} at most~$K^{-20}$. Put~$H_2=20 B_1$ and choose~$B_2\ge H_2$ with the corresponding bound~$K^{-20}$. The index~$i$ on these constants refers to strength, independently of the interval number.

\step{The list of changes}
For every candidate box and strength sample its fresh randomness in advance. Require all hypothetical single-box changes to satisfy~\eqref{v:boxlow} and achieve their indicated saving. There are~$O_D(K^2)$ choices. The probability of failure in the joint sample is at most~$C_D K^{-18}$. Add to the test of the original fields the requirement that the conditional probability of this simultaneous success given those fields be at least~$1/2$. By averaging, the additional failure probability is at most~$2C_D K^{-18}$. Thus the full input test passes with probability at least~$1-\eta_0$. Many hypothetical changes may overlap. We used no independence of their success events.

Use all fixed lists of disjoint chosen boxes in the common region and strengths, at most two boxes in each short interval, including the empty choice. For each fixed list the output law is the product conditioning on the disjoint chosen events, with all other variables left in place. Its density relative to the original law is at most~$\exp(2 C_2 K H_2^2)$. The number of lists is bounded by a constant depending on~$K,D$. This proves the density assertion in Proposition~\ref{v:main}.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:46:19</summary>

````text
<current_time_reminder>It is 2026-12-13 09:46:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:46:40*

````text
exec
await eval(load("tx"))("channels",String.raw`
\subsection{Controlling the accumulated error}

Assume the input tests and simultaneous success. Work first with a single curve, suppressing its index. Let~$U_j$ denote the minimum reduced cost from its first anchor to its anchor at the end of interval~$j$, restricted to~$\mathcal T_l$, with the changes made through this interval and~$U_0=0$. This value agrees for all environments since the tube is in their common region. It depends only on the changes in that tube and through interval~$j$. In particular the other curve's choices cannot change this minimum.

\begin{lemma}\label{v:diff}
If the strength in interval~$j$ is~$i$, then independently of the previous choices,
\begin{equation}\label{v:increment}
 -(B_i+C_4 P_K) q_s\le U_j-U_{j-1}\le -(H_i-2P_K) q_s\,.
\end{equation}
\end{lemma}

\begin{proof}
For the upper bound use the original connections and the new central walk, keeping the previous optimal part. The original connections cost no more under the new weights. In particular every step saves at least~$H_1 q_s/2$ for large~$K$.

For the other direction use a minimizing walk to the~$j$th anchor. Consider its last visit to any chosen box of this tube in intervals before~$j$. If this is in interval~$h$, its cost up to the visit is at least~$U_h-P_K q_s$, by completing to the~$h$th anchor with a connection. With no visit use~$h=0$ and the initial site with zero cost. If the walk visits the box of interval~$j$, its portion between first and last visit there costs at least~$-B_i q_s$ by~\eqref{v:boxlow}, since inside this tube the field in that interval agrees with the hypothetical single-box change. All remaining parts after the specified earlier visit use old weights, apart from the portion just bounded. Before a first visit in interval~$j$ and after its last, or in one piece if there is no visit, these parts cost in total at least~$-C_5 P_K\sqrt{j-h+1}\, q_s$ by~\eqref{v:old} and~\eqref{w:growth}. By the upper bound already proved,
\begin{equation*}
 U_h\ge U_{j-1}+(j-1-h)H_1 q_s/2\,.
\end{equation*}
The linear term dominates the error proportional to~$\sqrt{j-h+1}$ up to~$O(P_K q_s)$ since~$H_1/P_K$ is large. This proves~\eqref{v:increment}.
\end{proof}

Set
\begin{equation}\label{v:S}
 S=4B_1 K q_s/Q\,,\qquad t_j^{(l)}=(-S+b_l)Q\,j/K\,.
\end{equation}
In tube~$l$ take strength~1 if~$U_{j-1}\le t_{j-1}^{(l)}$, and strength~2 otherwise. The target saving per step lies in~$[3B_1 q_s,5B_1 q_s]$ since~$Q/(Kq_s)\le C/\sqrt K$. The weaker step saves at most~$2 B_1 q_s$, the stronger at least~$10 B_1 q_s$. Both have absolute size at most~$2B_2 q_s$. It follows by induction from~\eqref{v:increment} that
\begin{equation}\label{v:target}
 |U_j-t_j^{(l)}|\le 3 B_2 q_s\,.
\end{equation}
Indeed the error moves toward zero until a sign change, when its size is bounded by the maximum overshoot. See Figure~\ref{fig:target}. The use of the actual minimum includes any advantage obtained by ignoring some boxes.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:46:40</summary>

````text
<current_time_reminder>It is 2026-12-13 09:46:40 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:46:45 UTC

I’ve made the choice of local changes explicit. The proof prepares a finite list before choosing the curves, then shows that some member works. This handles the dependence on earlier path costs and keeps track of how much the change can increase the probability of an event.

*Tool call — 2026-12-13 09:47:16*

````text
exec
await eval(load("tx"))("channels",String.raw`
\begin{figure}[tb]
\centering
\begin{tikzpicture}[x=1.36cm,y=1cm,font=\small]
 \foreach \x in {0,...,8}{
   \draw[guide!45,thin] (\x,-1.34)--(\x,2.88);
   \node[below] at (\x,-1.35) {$\x$};}
 \fill[window!70] (0,1.58)--(1,1.82)--(2,1.74)--(3,2.01)--(4,1.86)--(5,1.66)--(6,1.82)--(7,1.76)--(8,2.02)--(8,2.82)--(7,2.56)--(6,2.62)--(5,2.46)--(4,2.66)--(3,2.81)--(2,2.54)--(1,2.62)--(0,2.38)--cycle;
 \draw[pathA] (0,1.98)--(1,2.22)--(2,2.14)--(3,2.41)--(4,2.26)--(5,2.06)--(6,2.22)--(7,2.16)--(8,2.42);
 \foreach \x/\y in {0/1.98,1/2.22,2/2.14,3/2.41,4/2.26,5/2.06,6/2.22,7/2.16,8/2.42}
    \node[markpoint] at (\x,\y) {};
 \foreach \x/\y/\n in {.5/2.10/1,1.5/2.18/2,2.5/2.275/1,3.5/2.335/1,4.5/2.16/2,5.5/2.14/1,6.5/2.19/1,7.5/2.29/1}{
   \ifnum\n=2
    \draw[fill=upperline,draw=upperline] ({\x-.125},{\y-.21}) rectangle ({\x+.125},{\y+.21});
    \node[white,font=\footnotesize] at (\x,\y) {2};
   \else
    \draw[fill=white,draw=lowerline] ({\x-.125},{\y-.21}) rectangle ({\x+.125},{\y+.21});
    \node[lowerline,font=\footnotesize] at (\x,\y) {1};
   \fi}
 \node[left] at (0,1.98) {$f_l$};
 \draw[guide] (-.07,0)--(8.14,0);
 \node[left] at (0,0) {$0$};
 \node[above right] at (-.04,.63) {$U_j-t_j^{(l)}$};
 \node[below right] at (8.19,-1.35) {$j$};
 \draw[pathA] (0,0)--(1,.48) (2,-.8)--(3,-.32)--(4,.16) (5,-1.12)--(6,-.64)--(7,-.16)--(8,.32);
 \draw[pathB] (1,.48)--(2,-.8) (4,.16)--(5,-1.12);
 \foreach \x/\y in {0/0,1/.48,2/-.8,3/-.32,4/.16,5/-1.12,6/-.64,7/-.16,8/.32}
  \node[markpoint] at (\x,\y) {};
\end{tikzpicture}
\caption{Controlling the minimum along one curve. The boxes above indicate the two possible strengths. Below is a schematic plot of the error at the anchors. A positive error calls for the stronger change in the next interval. The bound on overshoot in~\eqref{v:target} is independent of the number of steps already taken.}\label{fig:target}
\end{figure}

\subsection{Walks that can compete}

All the following estimates are deterministic on the indicated successful changes. They use the common tube costs and the original tests in the particular environment under consideration. We write~$o_K(1)$ for bounds tending to zero as~$K$ grows, uniformly in the data for sufficiently large~$n$ depending on~$K$. In particular~$B_2 q_s=o_K(Q)$.

For a walk visiting a chosen box, list its visits to the chosen boxes in order. Group successive visits together if they are to the same tube and the intervening walk stays in that tube. A \emph{run} consists of a maximal such group including the intervening walk. For run~$j$ with~$1\le j\le J$ write~$a_j,c_j$ for the indices of its first and last short intervals, respectively. Within a run in tube~$l$, the cost from its first to its last visit is bounded below by
\begin{equation}\label{v:run}
 U_{c_j}-U_{a_j-1}-2P_K q_s
 \ge (-S+b_l)Q\,\frac{c_j-a_j+1}{K}-C_6 B_2 q_s\,.
\end{equation}
Indeed prepend a minimizing walk to the preceding anchor and a cheap connection, and append the connection to the last anchor. This yields a walk eligible for~$U_{c_j}$. Then use~\eqref{v:target}. The bound holds also for a single visit.

The portions between runs use only unchanged edges, as do the portions before the first visit and after the last. For the latter two portions set~$m_0=a_1-1$, $m_J=K-c_J$. For an internal portion set~$m_j=a_{j+1}-c_j-1$. These numbers count missed intervals, with the convention that~$m_j=-1$ if the two visits occur in the same interval. We have the identity
\begin{equation}\label{v:lengths}
 \sum_{j=1}^J (c_j-a_j+1)+\sum_{j=0}^J m_j=K\,.
\end{equation}
For each of these portions, including the two ends, add~$4B_1 m_j q_s$ to its original reduced cost and call the result~$G_j$. This accounts for all missed intervals relative to the common part of the target cost. Each portion is contained in at most~$m_j+2$ short intervals. If this exceeds~$K$ use~$K$. By~\eqref{v:old},
\begin{equation}\label{v:bridge}
 G_j\ge (4B_1 m_j-P_K\sqrt{m_j+2})q_s\,.
\end{equation}
For the end portions this is at least~$-2P_K q_s$. For~$m_j+2\ge K^{3/4}$, it exceeds~$c_4 B_1 K^{3/4} q_s$, whose ratio to~$Q$ tends to infinity by~\eqref{v:rat}.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:47:16</summary>

````text
<current_time_reminder>It is 2026-12-13 09:47:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:47:50*

````text
exec
await eval(load("tx"))("channels",String.raw`
\begin{lemma}\label{v:switch}
For every internal portion between successive runs,
\begin{equation*}
 G_j\ge A_K Q\,,\qquad A_K\longrightarrow\infty\,.
\end{equation*}
\end{lemma}

\begin{proof}
It remains to consider~$m_j+2<K^{3/4}$. Set~$h=(m_j+2)s$. If the two visits are to different curves, the transverse change is at least~$\delta_0 W/2$ for large~$K$. Indeed each box lies within~$O_D(w)$ of its curve, the elapsed time in absolute value is at most~$h$, and~$h/r\le K^{-1/4}$. If the visits are to the same curve, some visit between them is outside the tube by the definition of a run. The change up to that visit has absolute value at least~$\delta_0 W/20$ by the same reasoning. Apply~\eqref{v:old}, splitting at this visit in the second case. Each part then has a box endpoint. In both cases
\begin{equation*}
 G_j\ge c_5\delta_0 W/Q_h-2P_K Q_h-4B_1 q_s\,.
\end{equation*}
Now~$Q_h/Q\le C K^{-\rho/4}$ and~$W=Q^2$. The conclusion follows.
\end{proof}

\begin{proof}[Proof of Proposition~\ref{v:main}]
Summing~\eqref{v:run} and using~\eqref{v:lengths} gives
\begin{equation}\label{v:total}
 A_{\rm new}(\pi)\ge -S Q-J(D Q+C_6 B_2 q_s)+\sum_{j=0}^J G_j\,.
\end{equation}
By Lemma~\ref{v:switch} and the end bounds, every walk visiting boxes with cost at most~$(-S+H)Q$ has~$J=1$ for large~$K$. Indeed the term~$(J-1)A_K Q$ in the lower bound exceeds the allowed losses even for unbounded~$J\ge2$. Both end portions must satisfy~$m_j+2<K^{3/4}$, by~\eqref{v:bridge}. Thus the one run covers a fraction at least~$1-2 K^{-1/4}$ of the short intervals. Keeping its actual offset in~\eqref{v:run}, we obtain
\begin{equation}\label{v:one}
 A_{\rm new}(\pi)\ge (-S+b_l)Q-o_K(Q)\,.
\end{equation}
The first and last times of the walk are within~$O(K^{-1/4})$ of the two ends of the interval in scaled units.

To show that every visit is close to curve~$l$, take a portion between consecutive box visits containing no intermediate box visit, or either end portion. Its edges are unchanged except possibly in the case of one ordinary edge with both endpoints in a chosen box, whose endpoints already have the desired locations. For an interior portion with unchanged edges split the run there into two for the lower estimate. Use~\eqref{v:run} twice, with the missed interval count~$m$ for the intervening portion. Equations~\eqref{v:lengths} and~\eqref{v:total} still hold for this decomposition. The end portions have their previous lower bounds. It follows that
\begin{equation*}
 A_{\rm old}(\text{portion})+4B_1 m q_s\le C_{D,H} Q\,.
\end{equation*}
For an end portion the same estimate follows directly with the single run. In either case~$m+2<K^{3/4}$ by~\eqref{v:bridge} and the old reduced cost is bounded above by~$C'_{D,H}Q$, since~$m\ge-1$.

For a portion with two box endpoints we can now split at any visit. For an end portion, which has just one prescribed endpoint, the other endpoint may be arbitrarily far. First apply~\eqref{v:old} to the whole portion of at most~$m+2$ intervals. With~$h=(m+2)s$ the transverse change is at most
\begin{equation*}
 C_{D,H}' Q Q_h+C P_K Q_h^2=o_K(W)\,,
\end{equation*}
so the other endpoint also has scaled offset bounded by~$D+1$ for large~$K$. Now split at any visit and apply~\eqref{v:old} on both pieces as for the internal portions. This places every visit at transverse distance~$o_K(W)$ from the box endpoint. The variation of the curve during this time is~$O_D(K^{-1/4})$ in scaled units. Since every box visit is within~$O_D(w/W)=o_K(1)$ of the curve, this proves the required localization. Together with~\eqref{v:one} it gives (b).

For (a) take the minimizing walk for~$U_K$ for curve~$l$. By~\eqref{v:target} it has the required upper cost. It visits a chosen box since otherwise~\eqref{v:old} at~$Ks$ would give cost at least~$-P_K Q_{Ks}$, whereas~$S=4B_1 K q_s/Q\ge c_6 B_1\sqrt K$. It lies in the prescribed tube and is available with the same cost in all environments. Apply (b), which identifies its curve by disjointness. Finally take~$K$ large enough for the asserted tolerances, probabilities and lower bound on~$S$. The ratio~$q_s/Q\le1$ gives a finite upper bound on~$S$ for this fixed choice. The test probabilities and density assertion were verified in constructing the list.
\end{proof}
`)
await eval(load("te"))("channels",s=>s.replace(" \\qquad q_s=Q_s\\,,","").replace("\\qquad q_s=Q_s\\,,","").replaceAll("q_s","Q_s").replace("1/(KQ_s)","1/(K Q_s)"))
store("b14",load("b13")+" channels")
await eval(load("checkbk"))("marks channels")
await eval(load("build"))(load("b14"),440)
await eval(load("b"))("grep 'fig:target' out/test.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.3 seconds
Output:



over target  src/marks.tex:16 lemma []: 110 words (target 100)
over target  src/marks.tex:171 proposition []: 103 words (target 100)
shape: 7 environments, 0 over word cap, 0 over reference cap, 2 over target
vocabulary: 0 hit(s) in 2 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

test words 61805 lines 5264 labels 564
unused 129 a:all, a:count, a:margin, a:sparse, b:D, b:heavysec, basics, c:J, c:contact, c:integration, c:move, c:regular, c:top, d:all, d:fast, d:gain, d:price, d:red, d:region, d:sec, e:bands, f:extremes, f:firstwidth, f:flat, f:rate, f:select, f:widths, g:rough, h:cuts, h:exchange, h:spacing, i:D, i:K, i:Y, i:coefficient, i:goal, i:match, i:sites, intro, j:cost, j:dual, j:dyadic, j:iterate, j:join, j:loc, j:profile, j:sec, j:shift, j:weak, j:weakthm, k:cover, k:many, k:mom, k:product, l:contract, l:freqsec, l:local, l:motion, l:sec, m:good, m:measure, m:sec, m:window, main:bm, main:coll, main:fast, main:proc, main:wandl, main:wandu, n:projection, n:scale, n:soft, n:support, o:box, o:count, o:fine, o:inside, o:number, p:concl, p:mean, p:pinchange, q:natural, q:steps, r:finite, r:one, r:rate, s:band,
unused source 11 AB, ABG, ABI, AD, Ale, DCTT, DEP, Mar, RSZZ, vBK, zhang
Output written on test.pdf (137 pages, 1153362 bytes).
Pages:           137
File size:       1153362 bytes

\newlabel{fig:target}{{8}{134}{Controlling the minimum along one curve. The boxes above indicate the two possible strengths. Below is a schematic plot of the error at the anchors. A positive error calls for the stronger change in the next interval. The bound on overshoot in~\eqref {v:target} is independent of the number of steps already taken.\relax }{figure.caption.687}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:47:53</summary>

````text
<current_time_reminder>It is 2026-12-13 09:47:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:47:56*

````text
exec
await eval(load("bv"))([134],900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:47:56</summary>

````text
<current_time_reminder>It is 2026-12-13 09:47:56 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:48:00 UTC

The figure now pairs the choices along the curve with a plot of the accumulated error. I checked the rendered page, including the signs of the plotted steps. The next section will show where actual path intersections turn those approximate cost estimates into exact equalities.

*Tool call — 2026-12-13 09:48:01*

````text
exec
await eval(load("b"))("nl -ba ../../gates.tex | sed -n '89,200p;245,433p'; cat ../gates-check.md",11723)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 10084)
Total output lines: 304

    89	In each sample specify one site
    90	\[
    91	 o=(iL,jd),\qquad n^{1-h_0/16}\le iL<N/2,\qquad |jd|\le n^3/2 .
    92	\]
    93	An \emph{option} is one of the following choices from~\cite{marks}, made without any restriction by class labels.
    94	\begin{enumerate}
    95	\item Keep the ordinary walks.
    96	\item Allow a downward displacement of~$d$ at cut~$i+1$.
    97	\item Allow a downward displacement of~$d$ at cut~$i$, and use the modified layer between cuts~$i,i+1$ with any integer cutoff~$z\in[jd,(j+1)d)$. Translate down by~$d$ the edges of this layer with midpoint~$v$ satisfying~$P(v-o)\le z-jd+1/2$. Keep the other edges and fill the gap from an auxiliary independent field.
    98	\end{enumerate}
    99	In the third choice one can also omit the displacement while using the modified layer. The displacement itself has zero cost. Subtract~$\ell$ on each actual edge, excluding this displacement. Use the same auxiliary field for every cutoff. We need the following class of walks, with~$B_0$ as in~\cite{marks},
   100	\begin{equation}\label{short}
   101	 \text{any option for }J,\qquad
   102	 \text{priced cost at most }M_J+4 b_L,\qquad b_L=(\log n)^{B_0}Q_L .
   103	\end{equation}
   104	The comparison level~$M_J$ is always ordinary in the environment in question.
   105	
   106	\paragraph{Coordinates.}
   107	Use a common radius
   108	\begin{equation}\label{radii}
   109	 r=2^{m'} L\in[n^{1-h_0/4},n^{1-h_0/8}]
   110	\end{equation}
   111	with an integer~$m'$. Identify the two samples by integer translation sending one specified site to the other. From now on use coordinates
   112	\[
   113	 u=(v_1-o_1)/r,\qquad y=P(v-o)/W_r .
   114	\]
   115	A height on a cut is given in these coordinates unless otherwise indicated. \emph{All primary costs and prices below, including~$M_J,D^J,H,\Delta$, are divided by~$Q_r$}, except when physical units are explicit. Use a smaller fixed dyadic number~$h=2^{-l}<1/16$, a large number~$D$, and windows
   116	\begin{equation}\label{win}
   117	 \mathcal W_\pm=\{u=\pm h,\ |y|\le b\},\qquad 0<b<1/4 .
   118	\end{equation}
   119	All fixed dyadic times in this proof are cuts for sufficiently large~$n$. A site specified by a real transverse coordinate uses nearest-integer rounding in physical units.
   120	
   121	\paragraph{Assignments.}
   122	Use indices~$e,f\in\{1,2\}$. In assignment~$(e,f)$ keep sample~$e$ with its problems, taking from sample~$f$ the weights with midpoint in
   123	\[
   124	 \mathcal C=\{|u|\le1,\ |y|\le D\}.
   125	\]
   126	This includes primary, secondary and auxiliary weights. No midpoint ambiguity at a time boundary occurs since vertical edges there have been omitted. The \emph{hole} is~$\mathcal H=\mathcal C\cap\{|u|\le h\}$. We allow replacement of the data in the two holes before making the assignments. Such replacements will be called completi
… [37138 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:48:01</summary>

````text
<current_time_reminder>It is 2026-12-13 09:48:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:48:13*

````text
exec
await eval(load("b"))("grep -nE '\\$R|[Rr]ange|D_0' ../../gates.tex | tail -23; sed -n '326,346p' ../../gates.tex; sed -n '212,248p' ../../exchange.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4258)
Total output lines: 76

163:\item The estimates for end portions inside a layer of~\cite[Section~4.3]{layers} hold throughout the polynomial location range there, both on ordinary and on the specified modified layers.
164:\item Every ordinary walk of slack one or less for either problem which visits~$|y|\le R$ at the central transition stays within~$|y|\le D_0$ in~$|u|\le 8$. On this part all its subwalks have absolute reduced costs at most~$D_0$ and its transverse changes over time differences at most~$v\le 1$ are at most
166: D_0(v+L/r)^\alpha
170:Require item~3 also for a visit to~$|y|\le1$ at any one cut in~$|u|\le1/16$, with a separate constant~$D_1$ depending only on~$Z$ and the law. The fixed~$R,D_0$ will be specified in the proof. We explain below why the last condition follows from~\eqref{Z} and estimates with overwhelming probability, for every fixed~$R$ on taking~$D_0$ sufficiently large. The first is supplied by~\cite[Lemma~3.1]{marks}. Throughout the paper an~$o(1)$ in an input estimate can be taken to be a fixed polylogarithmic multiple of~$Q_L/Q_r$ or~$W_L/W_r$ as appropriate, tending to zero uniformly in~\eqref{radii}.
175:\item[(a)] Any two ordinary walks for the same problem of slack at most~$\xi$, staying in~$|y|\le D_0$ in~$|u|\le8$, share an ordinary edge in every interval of whole layers of length at least~$1/16$ in~$|u|\le4$.
181:Assume~\eqref{U}. Given~$Z$ there are~$R,D_0,D$ as above. For any~$\xi$ there is~$b$ as in~\eqref{win}. For any~$\xi'$ there is a dyadic~$h$ as above. Given also~$\eta>0$, there are tests on the four intervals
190:The constants, including the length of the list, are uniform in the data for large~$n$. The quantity~$S_*$ is deterministic given~$r,t$ and the fixed parameters. All members of the list touch only a common fixed bounded range of scaled heights. The tests and changes on each interval can use the weights in both samples there.
205:Consider an assignment before changing the four intervals, with any admissible completion. In a bounded range of scaled times the following hold with constants depending on the specified bounds and~$Z$.
215:Use~\cite[Lemma~3.1]{layers}, a deterministic consequence of~\eqref{Z}. Its lower bound for a subwalk with endpoints~$x,z$ in the scaled coordinates in a fixed time range, for~$l$ the physical length of a time interval of whole layers containing the piece, gives
230:For the original samples the global estimates in Section~\ref{inputs} hold on~\eqref{Z} outside an event of overwhelming probability, with~$D_1$ depending only on the law and~$Z$, and~$D_0$ depending also on~$R$. The exceptional event can be taken common to all locations and radii of the two samples.
234:Only item~3 requires further explanation. We give the slack modification in the proof of~\cite[Proposition~5.1 and Section~4.4]{layers}. A walk of priced slack~$Q_r$ in physical units is within tha
… [12349 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:48:13</summary>

````text
<current_time_reminder>It is 2026-12-13 09:48:13 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 09:48:38</summary>

**Reconstructing modification order**

**Checking overlap independence**

**Evaluating window shortcut**

</details>

*Tool call — 2026-12-13 09:48:51*

````text
exec
await eval(load("b"))("sed -n '326,337p' ../../gates.tex; grep -n '^\\\\section' src/*.tex | tail -44")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

For sufficiently large~$H_*$ depending on~$D$ and the geometric bounds, each walk in~\eqref{comp} visits a box in every row. In each row take the segment from its first to its last box visit in that row. The four segment costs are at most~$-S_i+H_*$. Each segment follows one prescribed curve as in Section~\ref{assign}, and the two incoming indices are the same.
\end{lemma}

\begin{proof}
The following comparisons concern visits to vertices, including the endpoints of any affected edge. Use as distinguished visits all visits in the chosen boxes and all visits in the central layers~$|u|\le1$ with~$|y|\le D+2$. Use the layer copy to decide the interval, counting either side of an optional displacement in the central layers. Outside these visits all edges are unchanged from the corresponding original option in~$e$. Indeed the enlargement by two covers the midpoint convention, the movement of edges by~$d$, and the filling from the auxiliary field. With no distinguished visits the first global estimate excludes~\eqref{comp} as soon as~$S_*>2$.

Let~$v,w$ be the first and last distinguished visits. The normalized prefix to~$v$ and normalized suffix from~$w$ have lower bounds~$-C_D$. For the prefix, keep its original option if that option has already been used, connect to~$\pi_J^e$ at time~3 at cost at most~$C_D$, and continue on the witness. The connection is made in the original sample. Use the end portion hypothesis and Lemma~\ref{compact}. If the first visit is inside the optional layer, its partial crossing might be in that modified layer. We detail this case below. The resulting priced value is at least~$M_J^e-o(1)$ even for the option. The suffix of the witness at~3 costs~$c_0^e+O(1)$ by~\eqref{bounded}. The reverse construction for the suffix uses~$\pi_J^e$ until~$-3$. This proves the claimed bounds.

Here are details on options in those connections. We use the end portion hypothesis of Section~\ref{inputs} on the original modified layers, with the same type of~$o(1)$ error. It follows with overwhelming probability by the same polynomial union, since each specified modified layer has the product law. In finishing or entering a modified layer use that version of its end portions. For a required displacement at a transition use the indicated height on the specified side, accounting for the shift on the other side. The two sides differ by~$o(1)$. If the remaining connection contains the whole modified layer or a displacement, one can retain the prescribed option. Indeed translating the cuts after the displacement vertically by~$d$ removes it. Alternatively, split at the layer, using equal scaled heights across it up to that shift and rounding. To avoid a short steep connection, for a prefix ending before this layer take the height at its entrance on the line from that endpoint in direction~$t$ and make the transverse adjustment on the long remaining interval to time~3. The reverse rule works for the su
… [3284 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:48:51</summary>

````text
<current_time_reminder>It is 2026-12-13 09:48:51 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 09:49:04</summary>

**Refining option connections**

</details>

*Tool call — 2026-12-13 09:49:18*

````text
exec
await eval(load("bf"))("notes/figures.md",`Fig y:four. Question. What belongs to which sample after changing the four intervals? Draw line segments in assigned order [-2,-1]_e,[-1,-1/2]_f, [1/2,1]_f,[1,2]_e. Endpoints measured in W_r. Label s_A=-1 (solid navy), s_B=+1 (dash rust), outgoing common (green). Central window ±h exaggerated relative to bound if necessary, use h=1/20 schematic (<1/16, dyadic for proof). Draw exact positions of two preserved bands [−3/8,−1/4],[1/4,3/8]. Central sample f. Show small schematic paths near vs actual position and the windows. Costs offset mapping in table immediately adjacent. 
Fig y:splice. Question. How do pairwise common edges yield a single array constant? Two panels, original prefixes to w,w′ in shared unchanged band, and switched prefixes. Indicate sample ef vs f exterior separated, old/new. Shared vertex equality. 
`,">>")
await eval(load("bf"))("notes/count.md",`09:49. b14 compiled clean 137pp. v:sec all Channels v1 now with v:main finite list simultaneous for every data after auxiliary success measurable (avoids selection), density each. v:force a,b; v:S gains Sα count identical across assigned samples since constants all uniform and same construction. v:old all endpoints via d:amp. v:price and v:prob improved exponent. fig:target rendered p134 clean. Through b14 old Portal corrected v1, Ties s≥2 corrected, R h0 variant in L center, h:join already done. Next src/match y:* from Gates, review g: R redundant can assume just bounds for every ordinary slack one visiting |y|≤1 at cut |u|≤1/16 including central via l:center. Restored f walks bounded via components + witness bounds choose D0 large. No need global R. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:49:18</summary>

````text
<current_time_reminder>It is 2026-12-13 09:49:18 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:49:23 UTC

I found a redundant hypothesis in the argument that matches the two environments. The restored walk already has a height bound from its constituent pieces. I can use that bound directly and keep the global motion estimate for walks that actually visit the small central window.

*Tool call — 2026-12-13 09:49:51*

````text
exec
await eval(load("tx"))("match",String.raw`\section{Matching two exterior problems}\label{y:sec}

We have reached the point where approximate control must give an exact identity. Imagine cutting a short interval out of each of two samples. We want the data on its left and right faces to agree, up to additive constants, so that putting either interval back has the same local effect in both samples. We will apply Section~\ref{v:sec} away from the cuts and leave a band of unchanged layers next to each cut. The approximate control will let us invoke an intersection estimate in each of these bands. Then we can exchange pieces of actual walks at no cost.

There is an additional requirement. When choosing the first place to make such an exchange, we must be able to test the exterior without knowing all the weights in the interior. We will make a single change that works even if the weights in a smaller region are subsequently replaced, subject to the geometric bounds of Section~\ref{l:sec}.

\subsection{The four assignments}

Consider two independent samples with the same~$n,t$ and possibly different prices, lengths and tilts, as in Section~\ref{i:match}. Fix sites~$o,\bar o$ in their respective sets~\eqref{i:sites}. Identify the samples near these sites by the integer translation sending one to the other, with cuts and their layer copies matched. Fix~$r\in\mathcal D$ of~\eqref{m:radii}. Use the common scaled coordinates of~\eqref{l:coords},
\begin{equation*}
 u=(v_1-o_1)/r\,,\qquad y=P(v-o)/W_r\,,
\end{equation*}
using the appropriate origin in each sample. All heights at cuts in this section are in these coordinates. \emph{All primary costs and prices in this section, including~$M_J,D^J,H,\Delta$, are divided by~$Q_r$}, except where physical units are explicit. We denote the scaled reduced cost of a walk by~$\mathcal A$. Thus the level in~\eqref{i:short} is~$M_J+4 b_L/Q_r$. The option of using a displacement incurs zero cost in either unit.

For large~$D$, $0<b<1/4$ and a small fixed dyadic number~$h=2^{-j}<1/16$, put
\begin{equation}\label{y:regions}
 \begin{split}
 \mathcal C_r&=\{|u|\le1,\ |y|\le D\}\,,\qquad
 \mathcal H_r=\{|u|\le h,\ |y|\le D\}\,,\\
 \mathcal W_\pm&=\{u=\pm h,\ |y|\le b\}\,.
 \end{split}
\end{equation}
All fixed dyadic times in this proof are cuts for sufficiently large~$n$. A site specified by a real transverse coordinate uses nearest-integer rounding in physical units. For edge membership use midpoints, including for the auxiliary field. There are no vertical edges on a time boundary.

For~$e,f\in\{1,2\}$ the \emph{assignment}~$(e,f)$ uses the problems and weights of sample~$e$, taking from sample~$f$ the weights in~$\mathcal C_r$. Include primary, secondary and auxiliary weights. Thus, for example,~$(1,2)$ keeps the prices of sample~1 but uses the central weights of sample~2. We refer to~$\mathcal H_r$ as the hole. We allow replacement of the data in the two holes before making the assignments. Such replacements will be called completions.

Call an assignment \emph{confined} if every walk in~\eqref{i:short} uses both windows~$\mathcal W_\pm$ at its transitions and stays in~$|y|<D/2$ between them. The comparison level in~\eqref{i:short} always uses the ordinary minimum for that assignment. Say two sets of exterior arrays \emph{match} if on~$\mathcal W_-$ the arrivals~$D^J$ agree up to an additive constant for each~$J$, and on~$\mathcal W_+$ the continuations~$H$ agree up to an additive constant. This is required for the lexicographic values, with separate constants in each coordinate.

The reason for these definitions is Proposition~\ref{i:equal}. For any two confined systems with matching exterior arrays and identical data in~$\mathcal H_r$, the vectors
\begin{equation}\label{y:vector}
 (X_o,X_o^{\rm abs},Y_o,\Lambda_o)
\end{equation}
are identical at the two sites. Indeed all edges used by the restricted walks agree between the windows, including for every modified layer. The shift of size~$d/W_r=o(1)$ stays within the common region on these walks and the cutoffs translate with the centers. We use here and below the almost sure uniqueness of the selected walks. The values in~\eqref{y:vector} are always computed in their original physical units.

\subsection{The required change}

All changes of weights in this section are made outside the holes and before the assignments. The two original samples are available when making the change. It must give the following properties simultaneously for every admissible completion and all four assignments.
\begin{enumerate}
\item[(i)] The assignment~$(e,f)$ is confined and its ordinary minima satisfy
\begin{equation}\label{y:drop}
 |M_J^{ef}-(M_J^e-S_*)|\le1\,,\qquad J=A,B\,,
\end{equation}
for a common~$S_*$. The values on the right are those of sample~$e$ before any changes or completions.
\item[(ii)] Its exterior arrays match the original ones of sample~$f$.
\end{enumerate}
The exterior arrays do not use weights between the windows. The assignments with the same second index have identical data in the hole, including any completion. For fixed first index,~\eqref{y:drop} also bounds the change in~$\Delta$ between the two assignments by four scaled units.

We specify the hypotheses in three groups. The first is a bound on costs throughout the interval, imposed also on completions. The other two refer only to the original samples.
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:49:51</summary>

````text
<current_time_reminder>It is 2026-12-13 09:49:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:50:20*

````text
exec
await eval(load("tx"))("match",String.raw`
\step{Interval estimates}
Extend the environments beyond their end cuts by independent layers as needed. For a fixed~$Z\ge1$ use the condition
\begin{equation}\label{y:Z}
 Z_I\le Z\chi(h_I,r)^\lambda
\end{equation}
on the intervals~$I$ of~\eqref{l:shell} on either side of the center, with~$h_I$ their lengths and~$\lambda$ fixed as in~\eqref{l:weight}. On the layer immediately following the central cut require this also in every modified layer of Definition~\ref{i:options}. Require~\eqref{y:Z} in the original samples and in the assignments made before the change with the original holes. Conditions for the latter at~$|u|>1$ are automatic.

A completion is admissible if~\eqref{y:Z} holds in~$|u|\le h$ for all assignments, including the modified layers. These are conditions on whole intervals of layers, including the weights at~$|y|>D$. Since the boundaries at~$h r,r$ are boundaries in~\eqref{l:shell}, every assignment with an admissible completion satisfies the estimates everywhere \emph{before} the changes. Thus Proposition~\ref{l:compact} and the consequences following it apply. We only need completions for which the relevant minima are attained and secondary minimizations are available. These conditions hold almost surely under product laws, also for each fixed interchange and each change of bounded density.

\step{Estimates in each original sample}
Require the following properties. In these hypotheses an~$o(1)$ can be taken to be a fixed polylogarithmic multiple of~$Q_L/Q_r$ or~$W_L/W_r$ as appropriate.
\begin{enumerate}
\item All option minima are at least~$M_J-o(1)$ for the corresponding class.
\item The estimates for end portions of Section~\ref{l:ends} hold throughout the polynomial location range there, both on ordinary and on the specified modified layers.
\item Every ordinary walk of slack at most one for either problem which visits~$|y|\le1$ at any cut in~$|u|\le1/16$ stays within~$|y|\le D_1$ in~$|u|\le8$. There all its subwalks have absolute reduced costs at most~$D_1$, and its transverse changes over time differences at most~$v\le1$ are bounded by~$D_1(v+L/r)^\alpha$.
\end{enumerate}
On~\eqref{y:Z} all three properties hold outside an event of overwhelming probability common to all the locations and radii. Use Lemma~\ref{m:optional}, Section~\ref{l:ends} and Lemma~\ref{l:center} with its final observation, taking~$B=10$, $R=1$ there. Thus~$D_1$ depends only on~$Z$ and the law.

\step{Approaching walks and intersections}
In each original sample require two ordinary walks~$\pi_A,\pi_B$, one for each problem, of slack~$o(1)$, with~$|y|=o(1)$ at the central transition and no common ordinary edge before that transition. Require two tests with~$0<\xi,\xi'\le1$ and a fixed range~$D_0\ge D_1$.
\begin{enumerate}
\item[(a)] Any two ordinary walks for the same problem of slack at most~$\xi$, staying in~$|y|\le D_0$ in~$|u|\le8$, share an ordinary edge in every interval of whole layers of length at least~$1/16$ in~$|u|\le4$.
\item[(b)] Among the same walks with slack at most~$\xi'$ the heights at the central transition have diameter at most~$b/10$.
\end{enumerate}
These are instances of the tests in Section~\ref{o:sec}. We choose~$b$ after~$\xi$ and before~$\xi'$. We require no quantitative relation between the slack of a test and its requested accuracy.

The changes will be made on the four intervals
\begin{equation}\label{y:four}
 [-2,-1]\,,\qquad [-1,-1/2]\,,\qquad [1/2,1]\,,\qquad [1,2]\,.
\end{equation}
In particular the layers between~$-1/2$ and~$1/2$ are left unchanged.

\begin{proposition}\label{y:main}
Given~$Z$ there are~$D_0,D$ as above. For any~$\xi$ there is~$b$, and for any~$\xi'$ a sufficiently small dyadic~$h$. Given also~$\eta>0$, there are additional tests on~\eqref{y:four}, passing with probability at least~$1-\eta$ in the product law, and a random change there of bounded density. For every input pair satisfying all the hypotheses and tests, with conditional probability at least~$p_*>0$ this change gives (i)--(ii) for every admissible completion.
\end{proposition}

The change is a uniform choice from a fixed finite list of random changes. Each uses only the primary weights on the indicated intervals and fresh randomness, changes only primary weights in~$|y|<D-1$, and has bounded density relative to the product law. The tests on each interval can use the weights in both samples there. All constants, including the length of the list, are uniform in the data for large~$n$. The quantity~$S_*$ is deterministic given~$r,t$ and the fixed parameters. We may further decrease~$h$ before choosing the changes.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:50:20</summary>

````text
<current_time_reminder>It is 2026-12-13 09:50:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:50:37*

````text
exec
await eval(load("tx"))("match",String.raw`
\subsection{Which curves and which costs?}

Work first in either original sample, suppressing the sample index. Write~$y_J(u)$ for the height of~$\pi_J$ at a cut. Let~$c_0$ be the cost of the suffix of~$\pi_A$ from time zero with terminal price. Define on the two witnesses
\begin{align*}
 x_J(u)&=\text{prefix cost to }u\text{ including price} - M_J+c_0\,,\\
 z_J(u)&=\text{suffix cost from }u\text{ including price} - c_0\,.
\end{align*}
Then~$0\le x_J(u)+z_J(u)=o(1)$. Moreover~$z_B(0)=o(1)$. Indeed one can exchange the suffix of either witness for that of the other from~$1/2$ onwards, adjusting the starting height of the interval~$[0,1/2]$. This costs at most the reduced cost of the corresponding part of the other witness plus~$o(1)$ by Proposition~\ref{l:compact} and~$|y_J(0)|=o(1)$. Since both problems have the same continuation prices, optimality to within~$o(1)$ proves the assertion. Consequently
\begin{equation}\label{y:bounds}
 |y_J(u)|+|x_J(u)|+|z_J(u)|\le C_1\quad (|u|\le3)
\end{equation}
at all cuts, by the estimates with~$D_1$. The constant~$C_1$ depends only on~$Z$ and the law.

\begin{lemma}\label{y:sep}
At~$u=-2,-1/2$ we have~$y_B(u)-y_A(u)\ge\delta_1>0$, where~$\delta_1$ can depend also on~$\xi$.
\end{lemma}

\begin{proof}
Suppose the order is reversed or the sites agree. The two prefixes meet in a layer copy by planarity and the order at the start. In detail the paths between two consecutive cuts are crossings of a planar strip. A reversal there gives a common vertex, and equality at a transition gives a common site in the preceding layer. Interchanging the remaining walks from a meeting gives two competitors with the same total cost and hence each with slack~$o(1)$. One follows~$\pi_B$ after the meeting while competing with~$\pi_A$ in problem~$A$. Both have small height at zero and satisfy the required confinement by the estimate with~$D_1$. They share no ordinary edge in~$[-1/4,-1/8]$, contradicting test (a).

For small positive separation~$v$ keep the two prefixes through~$u$ and exchange the suffixes from~$u+1/8$ onwards. Adjust the starting heights on the intervening interval by Proposition~\ref{l:compact}, giving total extra cost at most~$C(v+L/r)^\alpha$. Each new competitor has slack at most that extra cost plus~$o(1)$, and passes near zero. For small enough fixed~$\delta_1$ the same contradiction follows whenever~$v<\delta_1$.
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

<details><summary>Context added by the Codex harness — 2026-12-13 09:50:37</summary>

````text
<current_time_reminder>It is 2026-12-13 09:50:37 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:50:41 UTC

I’ve separated the two tolerances used to match the samples. The first forces paths to intersect in unchanged layers. Only after fixing the window width do we need the tighter tolerance that keeps competitors inside it. This order avoids assuming a relationship between the two estimates that the proof hasn’t established.

*Tool call — 2026-12-13 09:51:22*

````text
exec
await eval(load("tx"))("match",String.raw`
In each sample prescribe linear curves and offsets for Proposition~\ref{v:main}. In the first two intervals take two curves indexed by~$J=A,B$. Put~$s_A=-1$, $s_B=1$. In the last two take one curve. The height pairs in Figure~\ref{fig:four} are the two end heights. We choose opposite signs for the offsets in the outside and inside intervals. The outside offsets will cancel the costs of approaching from sample~$e$. The inside offsets will put back the corresponding costs in sample~$f$.

\begin{figure}[tb]
\centering
\begin{tikzpicture}[x=3cm,y=1.12cm,font=\small]
 \foreach \a/\b in {-2/-1,1/2}{\fill[guide!9] (\a,-1.34) rectangle (\b,1.34);}
 \foreach \a/\b in {-1/-.5,.5/1}{\fill[window] (\a,-1.34) rectangle (\b,1.34);}
 \foreach \a/\b in {-.375/-.25,.25/.375}{
   \fill[pattern=north east lines,pattern color=guide!55] (\a,-1.34) rectangle (\b,1.34);}
 \draw[thin,guide] (-2,-1.34) rectangle (2,1.34);
 \draw[guide,densely dotted] (-2,0)--(2,0);
 \foreach \a/\n in {-2/-2,-1/-1,-.5/{-\frac12},.5/{\frac12},1/1,2/2}{
   \draw[thin,guide] (\a,-1.34)--(\a,1.34);
   \node[below] at (\a,-1.4) {$\n$};}
 \fill[saving!9] (-.055,-1.33) rectangle (.055,1.33);
 \foreach \a in {-.055,.055}{\draw[trace] (\a,-1.34)--(\a,1.34);}
 \node[below] at (0,-1.4) {$0$};
 \foreach \a/\n in {-1.5/e,-.75/f,0/f,.75/f,1.5/e}
    \node[above] at (\a,1.38) {sample $\n$};
 \draw[pathA] (-2,-.55)--(-1,-1)--(-.5,-.69);
 \draw[pathB] (-2,.82)--(-1,1)--(-.5,.57);
 \draw[saving,line width=1.35pt] (.5,.41)--(1,0)--(2,-.32);
 \draw[lowerline,thin] (-.5,-.69)--(-.41,-.49)--(-.30,-.54)--(-.23,-.33)--(-.18,-.39)--(-.12,-.17)--(-.055,-.09);
 \draw[upperline,thin,dashed] (-.5,.57)--(-.44,.45)--(-.37,.64)--(-.32,.37)--(-.2,.39)--(-.145,.21)--(-.055,.10);
 \draw[saving,thin] (.055,.06)--(.155,.10)--(.21,.26)--(.25,.19)--(.31,.38)--(.36,.31)--(.5,.41);
 \foreach \a in {-.055,.055}{\draw[black,line width=1.5pt] (\a,-.17)--(\a,.17);}
 \node[left,lowerline] at (-2,-.55) {$A$};
 \node[left,upperline] at (-2,.82) {$B$};
 \node[fill=window,inner sep=1.5pt,right] at (-.99,-1.12) {$-1$};
 \node[fill=window,inner sep=1.5pt,right] at (-.99,1.12) {$+1$};
 \foreach \a/\b in {-2/-.55,-1/-1,-.5/-.69,-2/.82,-1/1,-.5/.57,.5/.41,1/0,2/-.32}
    \node[markpoint] at (\a,\b) {};
\end{tikzpicture}
\par\medskip
{\small\renewcommand{\arraystretch}{1.15}
\begin{tabular}{@{}clcc@{}}
 \toprule
 Row & Time interval & End heights & Offset\\
 \midrule
 1 & $[-2,-1]$ & $(y_J^e(-2),s_J)$ & $-x_J^e(-2)$\\
 2 & $[-1,-1/2]$ & $(s_J,y_J^f(-1/2))$ & $x_J^f(-1/2)$\\
 3 & $[1/2,1]$ & $(y_A^f(1/2),0)$ & $z_A^f(1/2)$\\
 4 & $[1,2]$ & $(0,y_A^e(2))$ & $-z_A^e(2)$\\
 \bottomrule
\end{tabular}}
\caption{The four prescribed crossings for assignment~$(e,f)$, near the central height. The straight segments are the prescribed curves. The thinner lines indicate possible connections to the windows at~$\pm h$ in the middle region, where no weights are decreased. The hatched bands are used to obtain exact agreement. Only the data outside the hole are fixed when making a completion.}\label{fig:four}
\end{figure}

The bounds on the data in Proposition~\ref{v:main} can be taken to be a constant~$D_c$ depending only on~$C_1$, independent of the separation parameter~$\min(\delta_1,1/2)$. In the coordinates based at the start of an interval, the nearest integer to the reference line may introduce a common shift at most~$1/W_r$. Adjust the curve by this shift to use the same physical anchors. At both joining cuts~$\pm1$ the rounding is identical across the two samples under their identification.

Choose~$D>D_c+5$, to be enlarged below. On each interval the two environments to which the same change is applied consist of the original sample and the assignment sharing its weights in~$|y|\le D$ on that interval. For the two outside intervals these are identical. In the two inside intervals, when the sample furnishing the common region is~$f$, the other environment has the weights of the other sample outside it. Thus the product hypotheses for the common region of Proposition~\ref{v:main} hold. Every assignment~$(e,f)$ uses the first and fourth rows for~$e$, and the second and third for~$f$.

Write~$S_1,\ldots,S_4$ for the four deterministic gains there and put~$S_*=\sum_i S_i$. Use the same parameters for both samples in each row. Let~$H_*$ denote the permitted excess in part (b) of that construction and~$\epsilon$ the accuracy, so that~$S_i\ge10 H_*$. For now suppose its conclusions hold. Thus for each row and each curve there is a crossing between its anchors costing at most~$-S_i$ plus its offset plus~$\epsilon$. The changes are confined to the specified boxes. Every walk segment in the interval visiting a box costs at least~$-S_i-D_c-1$. If it costs at most~$-S_i+H_*$, it stays within~$\epsilon$ of just one of the curves, its starting and ending times are within~$\epsilon$ of the ends of the interval and it costs at least~$-S_i$ plus the corresponding offset minus~$\epsilon$.

In the following comparisons write~$\omega$ for bounds tending to zero as~$h,\epsilon$ decrease and then~$n$ increases. They have the form
\begin{equation}\label{y:omega}
 C(h+\epsilon+L/r)^\beta+o(1)
\end{equation}
for a fixed~$\beta>0$, decreased as necessary, using Proposition~\ref{l:compact}, \eqref{l:short} and the motion bound with~$D_1$. The constants in the errors and in bounds~$C b^\beta$ use fixed geometric bounds. They are independent of~$H_*,S_i$ and of the choice of completion. We give the order of the choices at the end of the proof.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:51:22</summary>

````text
<current_time_reminder>It is 2026-12-13 09:51:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:51:27*

````text
exec
store("b15",load("b14")+" match")
await eval(load("build"))(load("b15"),480)
await eval(load("b"))("grep 'fig:four' out/test.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.1 seconds
Output:

test words 64141 lines 5434 labels 575
unused 131 a:all, a:count, a:margin, a:sparse, b:D, b:heavysec, basics, c:J, c:contact, c:integration, c:move, c:regular, c:top, d:all, d:fast, d:gain, d:price, d:red, d:region, d:sec, e:bands, f:extremes, f:firstwidth, f:flat, f:rate, f:select, f:widths, g:rough, h:cuts, h:exchange, h:spacing, i:D, i:K, i:Y, i:coefficient, i:goal, intro, j:cost, j:dual, j:dyadic, j:iterate, j:join, j:loc, j:profile, j:sec, j:shift, j:weak, j:weakthm, k:cover, k:many, k:mom, k:product, l:contract, l:freqsec, l:local, l:motion, m:good, m:measure, m:sec, m:window, main:bm, main:coll, main:fast, main:proc, main:wandl, main:wandu, n:projection, n:scale, n:soft, n:support, o:box, o:count, o:fine, o:inside, o:number, p:concl, p:mean, p:pinchange, q:natural, q:steps, r:finite, r:one, r:rate, s:band, s:cone, s:loss, s:lossde
unused source 11 AB, ABG, ABI, AD, Ale, DCTT, DEP, Mar, RSZZ, vBK, zhang
Output written on test.pdf (142 pages, 1181070 bytes).
Pages:           142
File size:       1181070 bytes

\newlabel{fig:four}{{9}{140}{The four prescribed crossings for assignment~$(e,f)$, near the central height. The straight segments are the prescribed curves. The thinner lines indicate possible connections to the windows at~$\pm h$ in the middle region, where no weights are decreased. The hatched bands are used to obtain exact agreement. Only the data outside the hole are fixed when making a completion.\relax }{figure.caption.710}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:51:30</summary>

````text
<current_time_reminder>It is 2026-12-13 09:51:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:51:32*

````text
exec
await eval(load("bv"))([140],876)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:51:33</summary>

````text
<current_time_reminder>It is 2026-12-13 09:51:33 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:51:38 UTC

The new diagram puts the four changed intervals above a table of their endpoint heights and cost adjustments. I checked the signs against the proof. The two outside adjustments cancel the cost of entering and leaving in one sample, and the two inside adjustments restore the costs in the other.

*Tool call — 2026-12-13 09:52:17*

````text
exec
await eval(load("tx"))("match",String.raw`
\subsection{Which crossings must a competitor use?}\label{y:hitsec}

Fix an assignment~$(e,f)$ with any admissible completion. Use a superscript for the original sample, including on~$c_0^e$. A normalized prefix for~$J$ in the assignment subtracts~$M_J^e-c_0^e$ and a normalized suffix subtracts~$c_0^e$. The two subtractions together amount to subtracting~$M_J^e$.

\begin{lemma}\label{y:upper}
For either~$J$ there is an ordinary competitor of priced cost at most
\begin{equation}\label{y:top}
 M_J^e-S_*+\omega\,.
\end{equation}
For an ordinary competitor required to use one given site of either window in~\eqref{y:regions}, the same holds with error~$C b^\beta+\omega$.
\end{lemma}

\begin{proof}
Use~$\pi_J^e$ to~$-2$, the two incoming prescribed crossings for~$J$, the two outgoing ones, and~$\pi_A^e$ from time~2. By the offsets in Figure~\ref{fig:four} it suffices to join the two inside anchors with cost at most
\begin{equation}\label{y:coreup}
 -x_J^f(-1/2)-z_A^f(1/2)+C b^\beta+\omega\,.
\end{equation}
Take the same prescribed scaled height~$y$ at~$-h,h$, within rounding, or use zero for both in the first assertion. In sample~$f$ the two portions of~$\pi_J^f$ from~$-1/2$ to zero and~$\pi_A^f$ from zero to~$1/2$ cost in total~$-x_J^f(-1/2)-z_A^f(1/2)+o(1)$ by the definitions and the suffix comparison at zero. Omission of the parts in~$[-h,h]$ increases that cost by at most~$\omega$ by~\eqref{l:short}. The endpoints at~$-h,h$ are within~$b+\omega$ of the prescribed ones. Make those adjustments by the endpoint estimate of Proposition~\ref{l:compact} on the two remaining intervals. The adjusted walks stay bounded by a constant depending only on the witness bounds and~$Z$, by the same proposition. For large enough~$D$ they work unchanged in the assignment. In the completed center use the short upper bound following~\eqref{l:short}, giving~\eqref{y:coreup}. For the first assertion there is no term involving~$b$.
\end{proof}

We study every walk for a fixed class~$J$ in any of the options whose priced value is at most
\begin{equation}\label{y:comp}
 M_J^e-S_*+1\,.
\end{equation}
The extra one permits using walks with a prescribed site as well as unconstrained walks.

\begin{lemma}\label{y:hit}
For sufficiently large~$H_*$ depending on~$D$ and the geometric bounds, each walk in~\eqref{y:comp} visits a box in every row of Figure~\ref{fig:four}. In each row take the segment from its first to its last box visit in that row. The four segment costs are at most~$-S_i+H_*$. Each segment follows one prescribed curve as in~\eqref{v:force}, and the two incoming indices are the same.
\end{lemma}

\begin{proof}
We first need rough lower bounds that hold even for competitors approaching the central region quite far from our prescribed crossings. Distinguish all visits in chosen boxes and all visits in the central layers~$|u|\le1$ with~$|y|\le D+2$. Use the layer copy to decide the interval, counting either side of an optional displacement in the central layers. Every affected edge has both endpoints among the distinguished sites. In fact the enlargement by two covers the midpoint convention, the movement of edges by~$d$ and the filling from the auxiliary field. Outside these visits all edges are unchanged from the corresponding original option in~$e$. With no distinguished visits, the lower bound on option minima in sample~$e$ excludes~\eqref{y:comp} as soon as~$S_*>2$.

Let~$v,w$ be the first and last distinguished visits. The normalized prefix to~$v$ and normalized suffix from~$w$ have lower bounds~$-C_D$. For the prefix, connect~$v$ to~$\pi_J^e$ at time~3 at cost at most~$C_D$, and continue on the witness. The connection is made in the original sample~$e$. The resulting priced value is at least~$M_J^e-o(1)$ even for the option. The suffix of the witness at~3 costs~$c_0^e+O(1)$ by~\eqref{y:bounds}. For the suffix use~$\pi_J^e$ until~$-3$, connect to~$w$ and take the suffix in question. This proves the claimed bounds.

Here are details on those connections. For a visit within an ordinary layer, complete the end portion in sample~$e$ by Section~\ref{l:ends}. The remaining connection over a time length bounded below by a constant is available by Proposition~\ref{l:compact}. A displacement already used in the prefix is retained. If the prefix ends inside a modified layer, complete that layer with its modified weights in sample~$e$, using the corresponding end portion bound. This retains a valid option. If no part of the option has been used, one can simply continue as an ordinary walk. In reverse, when preserving a suffix, keep any displacement it contains. If the suffix starts in a modified layer, enter that layer with the same modified weights in sample~$e$, using the option without a displacement at its entrance. In all cases a visit at a transition specifies the side of any displacement to be kept, and a shift of the other endpoint there by~$d/W_r=o(1)$ is harmless for the long connection. These comparisons use the options without label constraints.

Between~$v,w$ remove the first-to-last box segments for the rows that are visited. The complementary pieces are in the assignment before the changes on~\eqref{y:four}, with its admissible completion. Each has bounded endpoints depending on~$D$, so has cost at least~$-C_D$ by the bounds following Proposition~\ref{l:compact}, including any option. There are at most five such pieces. Each removed segment costs at least~$-S_i-D_c-1$. Thus if any row is missed the loss of its~$S_i\ge10 H_*$ contradicts~\eqref{y:comp} on choosing~$H_*$ sufficiently large. With all rows visited the same estimates show that every removed segment has cost at most~$-S_i+H_*$. Now~\eqref{v:force} applies in every row.

At this point the first and last distinguished visits are the first box visit in the first row and the last box visit in the fourth. All ends of the segments have height bounded in terms of~$D_c$ alone. The prefix and suffix bo
… [1277 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:52:17</summary>

````text
<current_time_reminder>It is 2026-12-13 09:52:17 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 09:52:30</summary>

**Inspecting possible jump-entry flaw**

</details>

*Tool call — 2026-12-13 09:52:32*

````text
exec
await eval(load("te"))("match",s=>s.replace("If the prefix ends inside a modified layer, complete that layer","If the prefix ends inside a modified layer, including at the entrance just after a required displacement, complete that layer").replace("when preserving a suffix, keep any displacement it contains.","when preserving a suffix, keep any displacement it contains, entering the site on the prescribed side of that displacement."))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:52:32</summary>

````text
<current_time_reminder>It is 2026-12-13 09:52:32 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:52:36 UTC

I’ve checked the cases where a path first enters the changed region partway through a layer or at a displacement. The proof now specifies which copy of the site to use and how to finish that layer. This matters because the path can move backward within a layer.

*Tool call — 2026-12-13 09:53:08*

````text
exec
await eval(load("tx"))("match",String.raw`
\subsection{Comparison with the original walks}\label{y:compare}

\begin{lemma}\label{y:outside}
The normalized prefix before~$B_1$ and suffix after~$B_4$ have respective costs at least
\begin{equation}\label{y:outerbound}
 x_l^e(-2)+(\xi/2)\one_{\{l\ne J\}}-\omega\,,\qquad z_A^e(2)-\omega\,.
\end{equation}
\end{lemma}

\begin{proof}
The prefix uses original edges of~$e$. Its end site~$v$ is within time~$\epsilon$ and transverse distance~$C\epsilon+o(1)$ of the chosen anchor of~$\pi_l^e$ at~$-2$. In the original sample connect~$v$ to~$\pi_l^e$ at~$-3/2$. This costs at most the cost of the old witness between~$-2,-3/2$ plus~$\omega$. Indeed complete its layer by Section~\ref{l:ends}. At the resulting cut,~$\pi_l^e$ is within~$\omega$ in height by the motion estimate. Compare the minimum up to~$-3/2$ by the endpoint estimate and use the lower bound~$-\omega$ for the omitted initial part of~$\pi_l^e$. The same comparison works for a visit on the face of a layer.

Continue on~$\pi_l^e$ from~$-3/2$. This is an ordinary competitor in problem~$J$, so its cost is at least~$M_J^e$. If~$l\ne J$, its cost is greater than~$M_J^e+\xi$. Otherwise it would be in the range of test (a), by the estimate with~$D_1$ from its visit at time zero. It has no common ordinary edge with~$\pi_J^e$ in~$[-5/4,-1]$, contrary to that test. Subtract the cost of the connection and continuation to get the first bound of~\eqref{y:outerbound}, using the slack of~$\pi_l^e$. For the suffix use the prefix of~$\pi_A^e$ to~$3/2$ followed by the corresponding connection to the last site of~$B_4$, then use the suffix in question. Ordinary optimality for~$A$ gives the second bound. The common terminal price is essential here. We have imposed no restriction on the height at which a competitor first entered the outside interval.
\end{proof}

We next compare the middle portion with a walk in the original sample~$f$. We will preserve the two hatched bands in Figure~\ref{fig:four},
\begin{equation}\label{y:bands}
 [-3/8,-1/4]\,,\qquad [1/4,3/8]\,.
\end{equation}

\begin{lemma}\label{y:restore}
In the original sample~$f$ there is an ordinary walk from the site of~$\pi_l^f$ at~$-1/2$ to the site of~$\pi_A^f$ at~$1/2$ costing at most~$\mathcal A(P_0)+\omega$. It coincides with~$P_0$ in both bands of~\eqref{y:bands} and at the cut~$-h$. It has height at zero within~$\omega$ of the heights of~$P_0$ at both~$-h,h$.
\end{lemma}

\begin{proof}
The last visit of~$B_2$ can be slightly earlier than~$-1/2$ and the first visit of~$B_3$ slightly later than~$1/2$. Drop the corresponding parts of~$P_0$ at cost increase at most~$\omega$ by~\eqref{l:short}. The remaining endpoints are within~$\omega$ of the indicated anchors by the curve bounds and the motion estimate for~$P_0$. Between the cuts~$-1/2,-h$ and between~$h,1/2$, the retained portions of~$P_0$ use the original sample~$f$, by the height bound~$C_2$ and the time support of the changes. Correct the first endpoint using the minimum to the same site at~$-7/16$ and the last endpoint using the minimum from the same site at~$7/16$. The increase is at most~$\omega$ by Proposition~\ref{l:compact}.

Between~$-h,h$ the piece of~$P_0$ in the completed assignment costs at least~$-\omega$, and its endpoint heights differ by at most~$\omega$, even with an option. In the original sample~$f$ use an ordinary minimum between the same starting height and the rounded equal transverse height at~$h$. This costs at most~$\omega$ by the short upper bound following~\eqref{l:short}. Its height at zero is within~$\omega$ of that height by Proposition~\ref{l:compact}. Finally adjust the piece from~$h$ to~$1/8$ to reach the original site of~$P_0$ there starting from the new height at~$h$. Its increase in cost is at most~$\omega$ by the endpoint estimate. This gives all the asserted agreements.
\end{proof}

Attach the original prefix of~$\pi_l^f$ and suffix of~$\pi_A^f$ to the walk in Lemma~\ref{y:restore}. Write~$s_f\ge0$ for the resulting slack for~$l$ in sample~$f$. Then
\begin{equation}\label{y:slack}
 s_f\le x_l^f(-1/2)+\mathcal A(P_0)+z_A^f(1/2)+\omega\,.
\end{equation}
All visits of the resulting walk have bounded height in~$|u|\le8$. Indeed outside~$[-1/2,1/2]$ these are witness visits. Inside, the endpoints and total upper cost of the restored walk between the two anchors are bounded, so Proposition~\ref{l:compact} applies. Increase~$D_0$ to include them.

Let~$V$ be the full priced value in the changed assignment. Add the prefix and suffix bounds~\eqref{y:outerbound}, the four segment bounds with their individual offsets, and the lower bounds on the two short joining pieces. The offsets in rows 1 and 4 cancel~$x_l^e(-2)$ and~$z_A^e(2)$. The other two are precisely the terms added to~$\mathcal A(P_0)$ in~\eqref{y:slack}. Hence
\begin{equation}\label{y:key}
 V-(M_J^e-S_*)\ge s_f+(\xi/2)\one_{\{l\ne J\}}-\omega\,.
\end{equation}
This inequality explains why the two inside rows are prescribed from the second sample of an assignment even when the initial and terminal prices are from the first.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:53:08</summary>

````text
<current_time_reminder>It is 2026-12-13 09:53:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:53:30*

````text
exec
await eval(load("tx"))("match",String.raw`
\subsection{Localization and exact identities}

Combining~\eqref{y:top} and~\eqref{y:key} gives~\eqref{y:drop} with~$\omega$ on the right, since the ordinary minimum is attained and is in~\eqref{y:comp}. Every walk in~\eqref{i:short} in the changed assignment exceeds this level by at most another~$\omega$, since~$4b_L/Q_r=o(1)$. Choose the errors so small that~\eqref{y:key} implies~$l=J$ and~$s_f\le \xi'$. The restored walk therefore has height at zero within~$b/10$ of the height of~$\pi_J^f$ there by test (b). By Lemma~\ref{y:restore} the two window heights of the walk in the assignment have absolute value at most~$b/10+\omega$. Taking~$\omega$ small enough gives membership in the windows. The bound~$C_2<D/2$ gives the rest of (i).

\step{Minima through prescribed sites}
Take any site~$w$ of the earlier window. The minimum priced cost through it in the assignment, using ordinary walks for~$J$, is at most~$M_J^e-S_*+C b^\beta+\omega$ by Lemma~\ref{y:upper}. Concatenate its lexicographically minimal prefix with a minimizing continuation. For~$C b^\beta+\omega$ sufficiently small relative to~$\xi$, the argument of Sections~\ref{y:hitsec} and~\ref{y:compare} applies. It gives~$l=J$ and a restored walk of slack at most~$\xi$ in the original sample~$f$. In particular the prefix in the assignment agrees with this restored walk on the first band in~\eqref{y:bands}, and stays within~$|y|<D/2$ from there through the earlier window. The same assertions hold with the later window, a lexicographically minimal suffix and the second band, using any minimizing prefix in that case.

We also need the original minima in~$f$ through sites of these windows. Each is at most~$M_J^f+C b^\beta+\omega$. Indeed replace the part of~$\pi_J^f$ between~$-1/2,1/2$ with a walk through the prescribed window site. The old witness height at that cut is within~$\omega$ of zero. Apply Proposition~\ref{l:compact} to the two intervals on either side of the site. This proves the bound, simultaneously for every prescribed height in the window. All minimizing walks through the site stay within~$|y|\le D_1$ throughout~$|u|\le8$ by the estimate from a visit at the window cut itself, since~$|y|\le b<1$ there and their slack is less than one. We take~$D>2D_1+2$.

\step{Splicing at a common vertex}
For a fixed~$J$, every such lexicographically minimal prefix in the assignment to a site~$w$ of~$\mathcal W_-$ has a common ordinary edge in the first band of~\eqref{y:bands} with every original lexicographically minimal prefix in~$f$ to any site~$w'$ of~$\mathcal W_-$. Indeed the corresponding restored walk and the original walk in~$f$ pass test (a), and the band agrees with the original prefix of the assignment in the restoration. From a shared vertex in that band to the window both pieces use the same environment in the two systems. We may therefore interchange them, even if the common edge was traversed in different directions. This gives
\begin{equation}\label{y:lex}
 D_{ef}^J(w')+D_f^J(w)
 \ \le_{\rm lex}\ D_{ef}^J(w)+D_f^J(w')
\end{equation}
in the two cost coordinates, as illustrated in Figure~\ref{fig:splice}. The new prefixes are valid since the two portions meet in corresponding layer copies at the same physical site after identification. Interchanging~$w,w'$ proves equality. Thus the difference of the two arrays is constant on the window. No single site common to all the paths is needed. Apply the same argument to the suffixes from the later window, using~$J=A$ to supply the full walks and the common terminal price for both problems. This proves (ii).
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:53:30</summary>

````text
<current_time_reminder>It is 2026-12-13 09:53:30 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:53:35 UTC

The exact matching step is written. Each pair of prefixes only needs to meet somewhere in the unchanged band. The meeting point can differ from pair to pair. Swapping the two remaining pieces gives the cost inequality in both directions, including the secondary costs used to resolve ties.

*Tool call — 2026-12-13 09:54:03*

````text
exec
await eval(load("tx"))("match",String.raw`
\begin{figure}[tb]
\centering
\begin{tikzpicture}[x=1cm,y=1cm,font=\small]
 \foreach \x/\titletext in {0/{Minimizing prefixes},7.32/{Interchanged pieces}}{
   \begin{scope}[xshift=\x cm]
     \node at (2.18,1.42) {\titletext};
     \fill[window] (1.24,-1.06) rectangle (2.48,1.06);
     \draw[trace] (1.24,-1.06)--(1.24,1.06) (2.48,-1.06)--(2.48,1.06);
     \draw[black,line width=1.5pt] (4.38,-.88)--(4.38,.88);
     \node[below] at (1.86,-1.12) {shared band};
     \node[below] at (4.38,-1.12) {$\mathcal W_-$};
     \draw[pathA] (0,-.8)--(.7,-.64)--(.95,-.74)--(1.47,-.28)--(1.86,0);
     \draw[pathB] (0,.8)--(.54,.55)--(1.04,.68)--(1.56,.36)--(1.86,0);
     \draw[saving,line width=2pt] (1.86,0)--(2.29,.10);
     \node[markpoint] at (1.86,0) {};
     \node[markpoint] at (2.29,.1) {};
     \node[left,lowerline] at (0,-.8) {$(e,f)$};
     \node[left,upperline] at (0,.8) {$f$};
     \node[right] at (4.38,-.58) {$w$};
     \node[right] at (4.38,.6) {$w'$};
   \end{scope}}
 \def\lowerpiece{(2.29,.1)--(2.89,-.39)--(3.43,-.25)--(3.79,-.67)--(4.38,-.58)}
 \def\upperpiece{(2.29,.1)--(2.78,.44)--(3.22,.33)--(3.82,.77)--(4.38,.6)}
 \draw[pathA] \lowerpiece;
 \draw[pathB] \upperpiece;
 \begin{scope}[xshift=7.32cm]
   \draw[pathB] \lowerpiece;
   \draw[pathA] \upperpiece;
 \end{scope}
\end{tikzpicture}
\caption{Splicing at a common vertex. Line styles indicate which initial problem the prefix belongs to. All weights agree along the interchanged pieces, so the sum of the two costs stays fixed. The intersection used for another pair of endpoints may be elsewhere in the band.}\label{fig:splice}
\end{figure}

\begin{proof}[Completion of the proof of Proposition~\ref{y:main}]
We summarize the choices, since the argument must work with a single set of parameters throughout the completions.

First obtain~$D_1$ from~$Z$, then~$C_1,D_c$ and the bounds for the original adjusted paths in Lemma~\ref{y:upper}. These hold uniformly over~$h,b$ in their stated ranges. For the upper cost in~\eqref{y:comp} use one above the nominal adjusted minimum. The bounds after all four visits in Lemma~\ref{y:hit}, including~$C_2$, use only~$Z,C_1,D_c$ and the law. In that part of the proof the first and last visits are in the prescribed boxes, however wide the central region. Thus we can fix~$D$ as large as required, then~$H_*$ to ensure all four visits. Take~$D_0\ge D_1$ large enough also for the bounds following~\eqref{y:slack}. These constants are fixed before the choice of~$\xi$.

With~$\xi$ fixed obtain the separation in Lemma~\ref{y:sep}. Take~$b$ so small that all the errors~$C b^\beta$ in the comparisons through prescribed sites together are at most~$\xi/10$. With~$\xi'$ fixed take~$h,\epsilon$ small and~$n$ large, so all the errors denoted by~$\omega$ in the comparisons are in total smaller than~$\min(\xi,\xi',b)/20$. Also take~$\epsilon$ small relative to the separation. All constants for this purpose are independent of the gains~$S_i$ once the stated thresholds in Proposition~\ref{v:main} are used.

Apply that proposition on the four intervals for the two samples, eight applications in total. The input tests use only the indicated intervals and pass with probability at least~$1-\eta$ by taking the individual failure tolerances smaller than~$\eta/8$. Given the inputs, the auxiliary random choices for the eight constructions are independent. The desired conclusions for the data from our witnesses hold together for some choice from the eight lists with probability at least~$2^{-8}$. The members of the lists act on disjoint sets of coordinates across the constructions. Thus for each fixed combined choice the density bound holds in the joint sample. Use a uniform choice from the product of the lists, independently of the fresh randomness. It succeeds with probability at least~$2^{-8}$ divided by an upper bound on the product of the list sizes. This argument uses only existence of the witnesses, since for fixed inputs any one pair of witnesses in each sample gives the lower bound. The comparisons just proved are valid with the same changes for all admissible completions.
\end{proof}
`)
await eval(load("checkbk"))("match")
await eval(load("build"))(load("b15"),496)
await eval(load("b"))("grep 'fig:splice' out/test.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.9 seconds
Output:


shape: 6 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

test words 66846 lines 5580 labels 590
unused 127 a:all, a:count, a:margin, a:sparse, b:D, b:heavysec, basics, c:J, c:contact, c:integration, c:move, c:regular, c:top, d:all, d:fast, d:gain, d:price, d:red, d:region, d:sec, e:bands, f:extremes, f:firstwidth, f:flat, f:rate, f:select, f:widths, g:rough, h:cuts, h:exchange, h:spacing, i:D, i:K, i:Y, i:coefficient, i:goal, intro, j:cost, j:dual, j:dyadic, j:iterate, j:join, j:loc, j:profile, j:sec, j:shift, j:weak, j:weakthm, k:cover, k:many, k:mom, k:product, l:contract, l:freqsec, l:local, m:good, m:measure, m:sec, m:window, main:bm, main:coll, main:fast, main:proc, main:wandl, main:wandu, n:projection, n:scale, n:soft, n:support, o:box, o:count, o:fine, o:inside, o:number, p:concl, p:mean, p:pinchange, q:natural, q:steps, r:finite, r:one, r:rate, s:band, s:cone, s:loss, s:lossdef, s:orien
unused source 11 AB, ABG, ABI, AD, Ale, DCTT, DEP, Mar, RSZZ, vBK, zhang
Output written on test.pdf (147 pages, 1214563 bytes).
Pages:           147
File size:       1214563 bytes

\newlabel{fig:splice}{{10}{145}{Splicing at a common vertex. Line styles indicate which initial problem the prefix belongs to. All weights agree along the interchanged pieces, so the sum of the two costs stays fixed. The intersection used for another pair of endpoints may be elsewhere in the band.\relax }{figure.caption.727}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:54:06</summary>

````text
<current_time_reminder>It is 2026-12-13 09:54:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:54:12*

````text
exec
await eval(load("bv"))([145],890)
await eval(load("te"))("channels",s=>s.replace("all independent of the prescribed data.","all specified without using the curves or offsets."))
await eval(load("te"))("approach",s=>s.replace("The tests are independent of the prices, the choice of other boxes and the fixed data.","The tests can be specified without using the prices, the choice of other boxes or the fixed data."))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:54:12</summary>

````text
<current_time_reminder>It is 2026-12-13 09:54:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:54:16*

````text
exec
await eval(load("b"))("nl -ba ../../exchange.tex | sed -n '234,277p;306,502p'; cat ../exchange-check.md",6901)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

   234	under product law, writing~$T_r$ for the output. This follows by averaging the bounded density statements for the fixed list members. The constants for these constructions are set below.
   235	
   236	\section{Simultaneous energy tests}\label{energy}
   237	
   238	To preserve an earlier decision under a later swap we use bounds even for arrangements which may never be used by the rule. Extend both samples to independent layers beyond their outside cuts. Write~$I$ for a time interval of whole layers in the list of~\cite[Section~3]{layers} with physical distances
   239	\[
   240	 [0,L],\ [L,2L],\ [2L,4L],\dots
   241	\]
   242	from the center on either side, covering distances through~$4 n^{1.01}$. The identifications of the two samples always preserve these intervals. Let~$s_I$ be its length, $d(s,r)=\max(s/r,r/s)$, distinguishing this function from the displacement~$d$. Take the variables~$Z_I$ and exponent~$\lambda>0$ of~\cite[(2.1)]{gates}. Each variable uses only its interval. On an ordinary product input in this interval,
   243	\begin{equation}\label{tailZ}
   244	 \PP(Z_I>z)\le C\exp(-c z^\alpha)\qquad(z\ge1)
   245	\end{equation}
   246	for fixed~$\alpha>0$, by~\cite[Section~2]{layers}. The constants are uniform in the locations.
   247	
   248	For each~$r\in\RR_*$ and interval~$I$, let~$E(I,r)$ be the following test. For both samples, after applying any subset of the swaps~$\sigma_l$ with~$l\in\RR_*$ and~$l\le r$, require
   249	\begin{equation}\label{energyI}
   250	 Z_I\le Z d(s_I,r)^\lambda .
   251	\end{equation}
   252	Include the empty subset. For the single layer from the central cut to the next, impose this also on every modified version used in~\eqref{walk}, computed in each such arrangement. Write~$E_r=\bigcap_I E(I,r)$ and split it as
   253	\begin{equation}\label{split}
   254	 E_r=A_r\cap B_r
   255	\end{equation}
   256	where~$A_r$ uses the intervals in~$|u|\le h$ and~$B_r$ the others. The boundaries~$\pm h$ are endpoints of intervals on the list for all large~$n$. The test~$A_r$ on these time intervals uses all heights. It is invariant under every indicated swap since the swaps commute and have order two, and the set of arrangements is closed under toggling any one of them.
   257	
   258	\begin{lemma}\label{freqZ}
   259	For every~$\delta,P_0>0$ there is~$Z$ such that with probability at least~$1-C n^{-P_0}$ every pair of sites in~\eqref{sites} passes~$E_r$ on at least a fraction~$1-\delta$ of~\eqref{rr}. The choice of~$Z$ is independent of the fixed transverse bound~$D$.
   260	\end{lemma}
   261	
   262	\begin{proof}
   263	Fix a pair. For a given~$I,r$ there are at most~$C(1+r/s_I)$ distinct arrangements restricted to~$I$. For intervals at distances~$[s_I,2s_I]$ only dyadic radii at least~$s_I$ can matter, and the same count holds for the two intervals at distances~$[0,L]$. Thus the number of subsets of the relevant radii has the stated bound. Each fixed arrangem
… [22347 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:54:16</summary>

````text
<current_time_reminder>It is 2026-12-13 09:54:16 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 09:54:34</summary>

**Clarifying guard definitions**

</details>

*Tool call — 2026-12-13 09:54:34*

````text
exec
await eval(load("b"))("tail -35 src/smoothing.tex; sed -n '53,75p' src/response.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

 Q_s\asymp s^{1/3}\,,\qquad W_s\asymp s^{2/3}\,.
\end{equation}
Use Theorem~\ref{w:natural} and Proposition~\ref{d:positive} for~\eqref{main:size}, interchanging and reflecting axes.
\end{proof}

\subsection{What a qualitative comparison would give}\label{j:weak}

The preceding deduction used an error decaying as a power. It is useful to isolate two weaker implications, which also indicate where summability first matters. These use only the results through Section~\ref{g:profiles} and the one-column calculation and smoothing above.

Take~$N$ uniform on~$\{n^4,\ldots,2n^4-1\}$. Write~$\mathcal W_R$ for the distance between two process laws obtained by taking the supremum of differences of expectations over functions on~$C([-R,R])$ with Lipschitz constant at most one for the uniform norm. Fix~$0<c_*<C_*<\infty$ and put
\begin{equation*}
 a_n(R)=\sup_{|t|\le1}\ \inf_{c_*\le\sigma\le C_*}
       \ \sup_{|x|\le1}\mathcal W_R(B_{p+x/Q},\sigma\Bw)\,.
\end{equation*}
The parameter~$\sigma$ is common over the tilt window. Only the marginal laws for each tilt enter this expression.

\begin{proposition}\label{j:weakthm}
If~$a_n(R)\to0$ for every fixed~$R$, then~$\sd T_{n,t}=n^{1/3+o(1)}$ uniformly in~$|t|\le1$. If for every fixed~$D>0$ we have~$a_n((\log n)^D)\le C_D(\log n)^{-5}$, then~$g$ has a continuous, strictly positive second derivative on this chart and~$\sd T_{n,t}\asymp n^{1/3}$ uniformly.
\end{proposition}

\begin{proof}
Choose~$\sigma$ within~$n^{-1}$ of the infimum in the definition of~$a_n(R)$ for the particular~$n,t$. In~\eqref{j:value} the truncated minimum is 1-Lipschitz in the profile at fixed~$\mathcal K$. Condition on~$\mathcal K$, and use~\eqref{j:out}, \eqref{j:match} and Proposition~\ref{j:CM}. We obtain~\eqref{j:error} with
\begin{equation*}
 \epsilon_n\le C n^{-1/8}+a_n(R)+C e^{-c R^\omega}\,.
\end{equation*}
In the quantitative case take~$R=(\log n)^D$ with~$D$ sufficiently large. In~\eqref{j:log} set~$u=(\log(1/\lambda))^{-5/3}$. Then~$\log n\asymp\log(1/\lambda)$ by~\eqref{w:growth}, and the right side is at most~$C(\log(1/\lambda))^{-5/3}$. This is summable along dyadic scales, so~$A(p,\lambda)$ has a uniform positive continuous limit as before. Inversion proves the claim.

In the qualitative case take~$u$ arbitrarily small and fixed in~\eqref{j:log}, then~$R$ large and finally~$\lambda$ small. The logarithm on the left tends uniformly to zero. Iteration from a fixed scale gives~$A(p,\lambda)=\lambda^{o(1)}$. But
\begin{equation*}
 A(p,1/Q_n)\asymp Q_n^3/n\,.
\end{equation*}
Indeed the displacements of~$t_{p\pm v}$ from~$t$ for~$1/(2Q_n)\le v\le1/Q_n$ are comparable to~$u_n$, by the same adjacent mass comparison as in~\eqref{h:tilts}, halving the interval as well as doubling it. Integrate their sum of absolute values over~$0\le v\le 1/Q_n$ to obtain the numerator in~$A$. This proves the display and hence~$Q_n=n^{1/3+o(1)}$ by~\eqref{w:growth}. Use~\eqref{w:eqv} to finish.
\end{proo
… [1972 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:54:34</summary>

````text
<current_time_reminder>It is 2026-12-13 09:54:34 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:54:38 UTC

The matching section compiles, and I’ve checked the two-panel diagram of the splice. I’m now writing the exchange argument. The key distinction is between a change that helps count failures and the actual swap, which must preserve the probability law exactly.

*Tool call — 2026-12-13 09:54:46*

````text
exec
await eval(load("bf"))("notes/count.md",`09:54. src/match written and scratch b15 147pp built clean. y:sec scaled primary all /Q_r including M,D^J,H,Δ but X,Y computed in physical, y:regions C_r,H_r,W_± membership midpoint, assignments (e,f); y:vector X,Xabs,Y,Lambda, confined and match ⇒ exact by i:equal. y:main uniform list of changes T_r with density bound p* and input test on four intervals y:four; given Z then D0,D, xi then b, xi' then h any sufficiently small, then η. y:Z interval estimates incl all options originals, assignments and with completion; D1 near |y|≤1 at ANY cut |u|≤1/16 gives slack ≤one estimates at |u|≤8. R redundant, no large R. y:key proof. Two figures y:four+splice rendered p140,145. Kept first/last distinguished visits and simplified end connectors already beyond optional layer vs part; recheck included after possible required displacement. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:54:46</summary>

````text
<current_time_reminder>It is 2026-12-13 09:54:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:55:19*

````text
exec
await eval(load("tx"))("exchange",String.raw`\section{Choosing the exchange without bias}\label{x:sec}

We prove~\eqref{i:exchange} and hence Theorem~\ref{h:response}. Use the two independent samples of Section~\ref{i:goal}, the second with the fixed reference data, and the radii~$\mathcal D$ of~\eqref{m:radii}. We return to physical cost units. Write
\begin{equation}\label{x:measure}
 \mathfrak m(F)=\sum_{o\in\mathcal O,\,\bar o\in\bar{\mathcal O}}
       \E[\Lambda_o\bar\Lambda_{\bar o} F(o,\bar o,\text{samples})]\,,\qquad
 \mathfrak m(1)\le C_\epsilon n^\epsilon\quad(\epsilon>0)\,,
\end{equation}
using~\eqref{m:mass} at half the indicated exponent. We also write~$\mathfrak m(E)$ for the measure of an event. All regions and transformations below are defined for a \emph{fixed} pair of sites. We can sum over the pairs after estimating their contributions.

There are two different operations on the pair of samples.
\begin{enumerate}
\item The \emph{swap}~$\sigma_r$ interchanges all edge data in~$\mathcal C_r$ of~\eqref{y:regions}, using the same identification as in Section~\ref{y:sec}. This fixed permutation preserves the law and is its own inverse. It permutes the four assignments~$(e,f)$ by interchanging their second indices.
\item The \emph{change}~$T_r$ of Proposition~\ref{y:main} acts on the four intervals~\eqref{y:four} in~$|y|<D-1$ and leaves the holes~$\mathcal H_r$ intact. It uses independent fresh randomness, and for every event~$B$ in the two samples,
\begin{equation}\label{x:density}
 \PP(T_r\in B)\le C_T\PP(B)
\end{equation}
under product law, writing~$T_r$ also for the output.
\end{enumerate}
Only the swap will be used to cancel terms of opposite sign. We will use the change to count how often a swap is possible. In fact we want to look from larger radii to smaller ones and swap at the first success. This leads to two questions. How can we test for success in a way that ensures the procedure is an involution? And how can we count failures when the weight~$\Lambda_o\bar\Lambda_{\bar o}$ can depend on the entire pair of samples?

\subsection{Interval tests invariant under swaps}

Extend the two samples by independent layers as in Section~\ref{l:sec}, and use the intervals~$I$ of~\eqref{l:shell} about the respective centers. The identifications always match these intervals. Let~$E(I,r)$ be the following test. In both samples, after applying \emph{any subset} of the swaps~$\sigma_l$ with~$l\in\mathcal D$ and~$l\le r$, require
\begin{equation}\label{x:test}
 Z_I\le Z\chi(h_I,r)^\lambda\,.
\end{equation}
Include the empty subset. For the single layer from the central cut to the next, impose this also on every modified version used in~\eqref{i:short}, computed in each such arrangement. Write
\begin{equation}\label{x:split}
 E_r=\bigcap_I E(I,r)=A_r\cap B_r\,,
\end{equation}
where~$A_r$ uses the intervals in~$|u|\le h$ and~$B_r$ the others. The boundaries~$\pm h$ are endpoints of intervals on the list for all large~$n$. The test~$A_r$ uses all heights in those time intervals. It is invariant under every indicated swap since the swaps commute and have order two, and toggling any one of them permutes the set of arrangements.

\begin{lemma}\label{x:freq}
For every~$\delta_1,P_0>0$ there is~$Z$ such that with probability at least~$1-C n^{-P_0}$ every pair of sites passes~$E_r$ on at least a fraction~$1-\delta_1$ of~$\mathcal D$. The choice of~$Z$ is independent of the fixed transverse bound~$D$.
\end{lemma}

\begin{proof}
Fix a pair. For a given~$I,r$ there are at most~$C(1+r/h_I)$ distinct arrangements restricted to~$I$. For intervals at distances~$[h_I,2h_I]$ only dyadic radii at least~$h_I$ can matter, and the same count holds for the two intervals at distances~$[0,L]$. Thus the number of subsets of the relevant radii has the stated bound. Each fixed arrangement has product law. For the moment omit the modified layer tests and put
\begin{equation}\label{x:U}
 U_I=\sup_{r\in\mathcal D}\chi(h_I,r)^{-\lambda/2}
      \max_{\text{arrangements for }r,\ \text{both samples}} Z_I\,.
\end{equation}
By Lemma~\ref{l:one} and the count just made this variable has a uniform stretched exponential tail. Indeed the sum of
\begin{equation*}
 C(1+r/h_I)\exp\big(-c z^\omega \chi(h_I,r)^{\lambda\omega/2}\big)
\end{equation*}
over the dyadic radii is bounded by~$C'\exp(-c' z^\omega)$ for~$z\ge1$. The~$U_I$ for different~$I$ are independent. Any failure due to~$I$ requires~$U_I>Z\chi(h_I,r)^{\lambda/2}$. Apply the proof of Lemma~\ref{l:freq} with exponent~$\lambda/2$ and take a polynomial union over site pairs.

For~$h_I=L$ the threshold in~\eqref{x:test} is at least~$n^{\lambda(1/20-h_0/4)}$. The number of modifications, arrangements and sites considered is polynomial, and each modified version in a fixed arrangement has product law. The extra failures are thus excluded with overwhelming probability by Lemma~\ref{l:one}. No tail constant used the value of~$D$.
\end{proof}
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:55:19</summary>

````text
<current_time_reminder>It is 2026-12-13 09:55:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:55:37*

````text
exec
await eval(load("tx"))("exchange",String.raw`
\subsection{The success test}

Let~$\mathcal F_r$ be the sigma field of all edge data outside the two holes~$\mathcal H_r$, including the weights at the same times as the holes but at heights outside them. It includes the data needed for all exterior arrays of Section~\ref{y:sec}. Let~$J_r$ be the following event for the actual pair.
\begin{enumerate}
\item All four assignments~$(e,f)$ are confined.
\item The exterior arrays match for the two assignments with each fixed second index~$f$.
\item At each fixed first index~$e$, the values of~$\Delta$ for the two choices of~$f$ differ by at most~$4 Q_r$.
\end{enumerate}
This event suffices to exchange the two vectors in~\eqref{y:vector}. To protect a decision at~$r$ against a subsequent swap at a smaller radius, we use the more restrictive test
\begin{equation}\label{x:G}
 G_r^0=\left\{\PP(A_r\cap J_r^c\mid\mathcal F_r)=0\right\}\,,
 \qquad G_r=A_r\cap G_r^0\,.
\end{equation}
Thus~$G_r^0$ is an exterior test. One can integrate against fresh independent variables in the holes. Only almost sure statements under this conditional law are needed. All tests are measurable, since walks are finite and countable and comparisons between values, including the secondary ones, can be made with infima over countable sets. In particular~$G_r$ implies~$J_r$ up to a null set. The assertions for completions in Section~\ref{y:sec} will be used to verify a conditional probability equality. This avoids any measurability requirement on a universal quantification over completions.

\begin{lemma}\label{x:decision}
Up to null sets,~$G_r$ is invariant under~$\sigma_r$ and also under~$\sigma_l$ for~$l\in\mathcal D$ and~$l\le h r$. On~$G_r$, applying~$\sigma_r$ interchanges the two vectors in~\eqref{y:vector}, preserves their product weight and changes~$\Delta$ of the first sample by at most~$4 Q_r$.
\end{lemma}

\begin{proof}
The event~$J_r$ is invariant under~$\sigma_r$ because the assignments are permuted within each first index by the same permutation of the second indices. The inner condition~$A_r$ is invariant by construction, and~$\sigma_r$ maps the exterior sigma field to itself. This proves invariance of the conditional test and hence of~$G_r$. For a smaller swap as specified, the exterior data are unchanged since~$W_l\le W_r$, and~$A_r$ is again invariant. On~$J_r$ the agreement of all data in~$\mathcal H_r$ for the two assignments with the same second index gives the vector equality by Proposition~\ref{i:equal}. The last assertion follows directly from the third condition of~$J_r$.
\end{proof}

Consequently, given a list of sufficiently separated radii in decreasing order, swapping at the first~$G_r$ and doing nothing if there is none gives a law-preserving involution. Indeed the event of first success at a given member is invariant under its own swap. We must bound the weight of the last case.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:55:37</summary>

````text
<current_time_reminder>It is 2026-12-13 09:55:37 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:55:41 UTC

The exchange rule now has a precise test for reversibility. It checks every relevant combination of smaller swaps. That way a later swap cannot change an earlier decision, and running the rule twice returns both samples to their starting state.

*Tool call — 2026-12-13 09:56:07*

````text
exec
await eval(load("tx"))("exchange",String.raw`
\subsection{Which decisions can the change affect?}

The count will use an event~$L_r$ that means there is an opportunity to produce~$G_r$ by the change~$T_r$. We need the change to preserve the original product weight. We need also the decisions~$L_s,G_s$ at earlier radii~$s$ to remain exactly as they were, including any negative decisions. These requirements dictate what goes into~$L_r$.

First we choose the parameters. Fix~$\delta_*=1/200$ and take~$P_0$ large enough that an exception of probability~$C n^{-P_0}$ imposed for all site pairs simultaneously has~$\mathfrak m$ measure at most~$C n^{-2}$. This is possible by~\eqref{i:det} and the polynomial number of layers. Choose~$Z$ by Lemma~\ref{x:freq} with exceptional fraction~$\delta_*$. With~$Z$ fixed take~$D_0,D$ of Proposition~\ref{y:main}. Use Proposition~\ref{m:good} for test (a) of that construction, obtaining~$\xi$. This uses~$T_0=4$, range~$D_0$ and~$\tau=1/16$ in Section~\ref{o:sec}. Next choose~$b$ by Proposition~\ref{y:main}, and use Proposition~\ref{m:good} for the diameter test (b) at~$\tau=b/10$, obtaining~$\xi'$. Take~$h$ sufficiently small as in Proposition~\ref{y:main}. Also require that the bound of~\eqref{m:window} including its optional error be strictly less than~$b$ for large~$n$. Finally take the failure parameter~$\eta$ for the input tests on~\eqref{y:four} sufficiently small as specified below. This fixes the law of~$T_r$ and a lower bound~$p_*>0$ for its stated conditional success probability.

Fix a positive integer~$B$ sufficiently large, in particular~$2^{1-B}\le h$. For~$r\in\mathcal D$ put
\begin{equation}\label{x:guard}
 P_r=\bigcap_{\substack{s\in\mathcal D\\s\ge 2^B r}}
       \ \bigcap_{I\text{ in }\eqref{y:four}\text{ at }r} E(I,s)\,.
\end{equation}
The four intervals on which~$T_r$ acts are exact members of the list in~\eqref{l:shell}. The event~$P_r$ uses only data in these intervals. It concerns precisely the part of the earlier inner conditions that the change can affect. We will require~$P_r$ both before and after the change.

\begin{lemma}\label{x:protect}
For any~$\eta_1>0$, for sufficiently large fixed~$B$ the following two tests pass jointly with probability at least~$1-\eta_1$ for any fixed site pair and~$r$,
\begin{equation}\label{x:safe}
 P_r\,,\qquad \PP_T(P_r\text{ fails after }T_r)\le p_*/2\,.
\end{equation}
Here~$\PP_T$ uses only the fresh randomness conditional on the input. These tests are functions only of the four intervals at~$r$.
\end{lemma}

\begin{proof}
For these intervals~$h_I\in\{r/2,r\}>L$ for large~$n$. By~\eqref{x:U} a failure of~\eqref{x:guard} implies~$U_I>Z 2^{B\lambda/2}$ for at least one of them. Its probability tends to zero uniformly as~$B$ grows. By~\eqref{x:density} the mean conditional probability of a failure after the change is at most~$C_T\PP(P_r^c)$. Use Markov's inequality. All variables in~\eqref{x:safe} are computed within the stated intervals, including the restricted arrangements needed for~$E(I,s)$.
\end{proof}

Define an event~$K_r$ on the input and the fresh randomness by requiring
\begin{enumerate}
\item[(a)] after~$T_r$ the tests~$G_r^0$ and~$P_r$ hold,
\item[(b)] in each individual sample the exterior arrays after~$T_r$ match its exterior arrays before the change.
\end{enumerate}
Its conditional probability~$\PP_T(K_r)$ is~$\mathcal F_r$-measurable. Indeed the action of~$T_r$ depends on data in~\eqref{y:four} only, and the exterior arrays at the two cuts use no layers strictly between them. Put
\begin{equation}\label{x:op}
 L_r=A_r\cap B_r\cap P_r\cap\{\PP_T(K_r)\ge p_*/2\}\,.
\end{equation}
All parts of this test except~$A_r$ depend only on~$\mathcal F_r$. This is why we leave the existence of the two original approaching walks out of the test. We will use their existence to show that~$L_r$ holds often.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:56:07</summary>

````text
<current_time_reminder>It is 2026-12-13 09:56:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:56:33*

````text
exec
await eval(load("tx"))("exchange",String.raw`
\subsection{How often the change is available}

\begin{proposition}\label{x:typical}
With the choices just made there is a set~$\mathcal U$ of sample and site pairs such that~$\mathfrak m(\mathcal U^c)\le C n^{-c_1}$ for some~$c_1>0$. On~$\mathcal U$ both original samples are confined at every radius where~$E_r$ passes, and
\begin{equation}\label{x:many}
 \#\{r\in\mathcal D:L_r\text{ holds}\}\ge0.9|\mathcal D|\,.
\end{equation}
\end{proposition}

\begin{proof}
Restrict to pairs of positive weight in~\eqref{x:measure}. By the two applications of Proposition~\ref{m:good}, the existence of the two approaching walks and tests (a),(b) of Section~\ref{y:sec} hold in each sample with an arbitrarily small fixed exceptional fraction of radii, after discarding a negative power of the expected single-sample weight. Take their combined exceptional fraction in the two samples at most~$\delta_*$. Require also~\eqref{m:close} for all options. Independence and~\eqref{m:mass}, with a sufficiently small exponent, turn the discarded single-sample weights into a negative power in~\eqref{x:measure}.

Use the estimates of overwhelming probability specified before Proposition~\ref{y:main}, including Lemma~\ref{m:optional} and the assertion for visits at cuts in~$|u|\le1/16$. These require only~\eqref{y:Z} in the original samples at a radius in question in addition to the events of overwhelming probability. In particular at \emph{every} radius where~$E_r$ passes,~\eqref{m:window} and the choice of~$h$ give confinement for all walks in~\eqref{i:short}, even if the intersection test fails at that radius.

By Lemma~\ref{x:freq} we can require~$E_r$ except on a fraction~$\delta_*$ of the radii, at the stated cost in measure. For the input tests on~\eqref{y:four}, separate the dyadic exponents into even and odd. At each fixed pair, tests within a parity use disjoint intervals of layers and hence are independent. If the total exceptional fraction exceeds~$\delta_*$, one parity has at least~$\delta_*|\mathcal D|/2$ failures. The probability is at most~$2\cdot 2^{|\mathcal D|}\eta^{\delta_*|\mathcal D|/2}$. Choose~$\eta$ small enough for a union over all pairs with exponent~$P_0$. With~$p_*,C_T$ now fixed, use the same argument for~\eqref{x:safe}, taking~$\eta_1$ small and then~$B$ large by Lemma~\ref{x:protect}. This does not enlarge any parameter of~$T_r$.

We verify~$L_r$ at every radius satisfying all these requirements. The interval hypotheses of Proposition~\ref{y:main} follow from~$E_r$ using the empty subset and the subset consisting of~$r$. With probability at least~$p_*$ the changed pair has both properties (i),(ii) of that proposition for every admissible completion. In particular the arrays in each original assignment after the change match those before it. This is condition (b) in~$K_r$.

Any configuration of the two holes satisfying~$A_r$ after the change is admissible for the interval tests, by those same two subsets. For almost every such completion the required minima and selections exist. To see the last assertion, for the four assignments, failure of attainment or of the almost sure uniqueness requirements has probability zero under product law, since each assignment uses product data. The conditional probability of such a failure given the exterior is zero for almost every exterior. The same exceptional exteriors are null after~$T_r$ by~\eqref{x:density}. Discard these null sets throughout.

Consequently, on the indicated successful changes, confinement holds for the four assignments and the two arrays with a common second index match by comparison to the same original arrays. The drop estimate~\eqref{y:drop} bounds the change in each~$\Delta$ across assignments of the same first index by~$4 Q_r$ in physical units. These conclusions imply~$G_r^0$ for the changed pair, since they give~$J_r$ for almost every completion with~$A_r$. By~\eqref{x:safe} at most~$p_*/2$ of the probability can be lost when requiring~$P_r$ afterwards as well. This gives~\eqref{x:op}. The exceptional fractions sum to less than~$0.1$, proving~\eqref{x:many}.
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

<details><summary>Context added by the Codex harness — 2026-12-13 09:56:33</summary>

````text
<current_time_reminder>It is 2026-12-13 09:56:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:56:45*

````text
exec
await eval(load("tx"))("exchange",String.raw`
\begin{lemma}\label{x:preserve}
On~$\mathcal U\cap L_r$, conditional on the input, with probability at least~$p_*/2$ the change~$T_r$ has the following consequences, up to null sets.
\begin{enumerate}
\item $G_r$ holds after the change.
\item The two vectors~\eqref{y:vector} in the original assignments are individually preserved.
\item For every~$s\in\mathcal D$ with~$s\ge 2^B r$, both~$L_s$ and~$G_s$ have their original truth values.
\end{enumerate}
\end{lemma}

\begin{proof}
Use~$K_r$. The change does not touch the intervals of~$A_r$, so the first conclusion follows from~$G_r^0$ and~\eqref{x:G}. By~\eqref{x:density}, the implication of~$J_r$ by~$G_r$ holds almost surely after the change. Thus the original assignments after it are confined. They were confined before the change by~$\mathcal U$ and~$E_r$. The fields in the holes have not changed. The matching in (b) of~$K_r$ and Proposition~\ref{i:equal} give the second assertion.

For the third, the changes are in the two holes~$\mathcal H_s$ by the choice of~$B$ and monotonicity of~$W_r$. They leave the full exterior~$\mathcal F_s$ unchanged. Each interval test in~$A_s$ is either untouched or has its interval among the four in~\eqref{y:four} at~$r$. Indeed these are disjoint members of the same list of time intervals. In the latter case the test was true and remains true by~$P_r$ before and after the change. This preserves even a negative decision of~$A_s$, so proves the claim by~\eqref{x:G} and~\eqref{x:op}. In particular no condition on the original approaching paths at radius~$s$ is needed here.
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

<details><summary>Context added by the Codex harness — 2026-12-13 09:56:45</summary>

````text
<current_time_reminder>It is 2026-12-13 09:56:45 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:56:48 UTC

I’ve checked a subtle point in the counting argument. When a change creates a success at one radius, it also has to preserve earlier failures. The proof now identifies the four time intervals it can affect and checks their earlier bounds both before and after the change.

*Tool call — 2026-12-13 09:57:22*

````text
exec
await eval(load("bf"))("notes/figures.md",`Fig x:nested. Purpose. Distinguish swap from bounded-density change. Exact time ordering relative cut o1. Nested view on large scale with hole H_s (height D W_s, time ±hs); C_r fits in H_s including 4 short changes within ±2r; horizontal axis measured in r; outline C_r (~±1), hole H_r±h, window. Spec choose illustrative s/r≥2/h (h fixed dyadic), time units r, draw H_s (±3 or ±4 r) cropped height and C_r, show change support on [-2,-1],[-1,-1/2], [1/2,1],[1,2], occupying y< D−1. Need indicate H_s transverse side D W_s ≥ D W_r but ratio conceptual; region exact, shading. 
`,">>")
await eval(load("tx"))("exchange",String.raw`
\begin{figure}[tb]
\centering
\begin{tikzpicture}[x=1.48cm,y=.89cm,font=\small]
 \fill[window!45] (-4,-1.92) rectangle (4,1.92);
 \draw[thin] (-4,-1.92) rectangle (4,1.92);
 \fill[white] (-1,-1.22) rectangle (1,1.22);
 \fill[upperline!16] (-2,-.89) rectangle (-.5,.89);
 \fill[upperline!16] (.5,-.89) rectangle (2,.89);
 \foreach \a in {-1,1}{\draw[upperline,thin] (\a,-.89)--(\a,.89);}
 \foreach \a/\b in {-2/-.5,.5/2}{\draw[upperline,thin] (\a,-.89) rectangle (\b,.89);}
 \draw[lowerline,line width=.95pt] (-1,-1.22) rectangle (1,1.22);
 \fill[guide!45] (-.055,-1.22) rectangle (.055,1.22);
 \draw[thin,guide] (-.055,-1.22) rectangle (.055,1.22);
 \foreach \a/\n in {-2/{-2r},-1/{-r},-.5/{-r/2},.5/{r/2},1/{r},2/{2r}}{
   \draw[trace] (\a,-1.26)--(\a,-1.91);
   \node[below] at (\a,-1.96) {$\n$};}
 \node[below] at (0,-1.96) {$0$};
 \node[below] at (-4,-1.96) {$-hs$};
 \node[below] at (4,-1.96) {$hs$};
 \node at (0,1.57) {swap in $\mathcal C_r$};
 \draw[flow,lowerline] (.92,1.55)--(.92,1.25);
 \node at (-3.19,1.42) {$\mathcal H_s$};
 \node[left,upperline] at (-2.32,0) {change $T_r$};
 \draw[flow,upperline] (-2.26,0)--(-1.9,0);
 \node[right,upperline] at (2.32,0) {change $T_r$};
 \draw[flow,upperline] (2.26,0)--(1.9,0);
 \node[below] at (0,-1.24) {$\mathcal H_r$};
\end{tikzpicture}
\caption{Two radii, with the drawing enlarged near the center. The swap interchanges the whole outlined rectangle~$\mathcal C_r$. The change acts only in the four shaded portions, outside~$\mathcal H_r$ and inside~$\mathcal H_s$. For an earlier decision at~$s$ it leaves all exterior information intact. The four interval tests that could change are covered by~$P_r$.}\label{fig:nested}
\end{figure}

\subsection{Counting before the first success}

For a fixed list~$r_1>\cdots>r_J$ from~$\mathcal D$ with consecutive ratios at least~$2^B$, let~$j_*$ be the first~$j$ with~$G_{r_j}$, or~$J+1$ for none. Write
\begin{equation*}
 a_j=\sum_{i<j}\one_{L_{r_i}}\,,\qquad T=a_{j_*}\,.
\end{equation*}
Thus~$T$ without arguments counts the available changes strictly before the first success. No independence of the tests at different radii is assumed. The way the two operations fit into the larger region is shown in Figure~\ref{fig:nested}.

\begin{lemma}\label{x:exp}
There exists~$w>1$ such that uniformly over the list
\begin{equation}\label{x:moment}
 \mathfrak m(w^T)\le 2\mathfrak m(1)+C n^{-c_1/2}\,,
\end{equation}
where~$c_1$ is from Proposition~\ref{x:typical}.
\end{lemma}

\begin{proof}
For each~$j$ the changes in Lemma~\ref{x:preserve} give
\begin{equation}\label{x:charge}
 \mathfrak m\big(\one_{\mathcal U}\one_{\{j_*>j\}}\one_{L_{r_j}} w^{a_j}\big)
 \le (2C_T/p_*)\,\mathfrak m\big(\one_{\{j_*=j\}}w^{a_j}\big)\,.
\end{equation}
Indeed, for each fixed site pair, on the event on the left the conditional probability of producing first success at~$j$ with the same~$a_j$ and the same product weight is at least~$p_*/2$. Take the conditional expectation of the right-hand integrand, including the product weight, on the output of~$T_{r_j}$. Its unconditional expectation is bounded by the density bound~\eqref{x:density}. Sum over pairs to obtain~\eqref{x:charge}. No preservation of~$\mathcal U$ by the change is required.

Summing on the left gives~$\mathfrak m(\one_{\mathcal U}(w^T-1))/(w-1)$. The events on the right are disjoint, and there~$a_j=T$. Hence
\begin{equation*}
 \mathfrak m(w^T)\le\mathfrak m(1)+(w-1)(2C_T/p_*)\mathfrak m(w^T)
                           +w^J\mathfrak m(\mathcal U^c)\,.
\end{equation*}
Choose~$w$ close enough to one that the coefficient of~$\mathfrak m(w^T)$ on the right is at most~$1/2$ and~$w^{|\mathcal D|}\le n^{c_1/2}$. The latter is possible since~$|\mathcal D|\le C\log n$. Use Proposition~\ref{x:typical} and absorb to prove~\eqref{x:moment}.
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

<details><summary>Context added by the Codex harness — 2026-12-13 09:57:22</summary>

````text
<current_time_reminder>It is 2026-12-13 09:57:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:57:48*

````text
exec
await eval(load("tx"))("exchange",String.raw`
\step{Selecting a list}
The spacing~$B$ may be very large compared with the reciprocal of the exceptional fraction in~\eqref{x:many}. To avoid any dependence of that fraction on the final spacing, divide the full decreasing sequence~$\mathcal D$ into successive blocks of~$2B$ radii, ignoring the last incomplete block. Draw one of the first~$B$ entries uniformly and independently in each block. This list is independent of the two samples. It has the required spacing, and its length~$J$ satisfies~$J\ge c_B\log n$ for large~$n$. Denote averaging over the list by~$\E_*$. For each fixed sample and site pair in~$\mathcal U$, the expected number of failed~$L$ tests on the list is at most
\begin{equation*}
 0.1|\mathcal D|/B\le J/4
\end{equation*}
for large~$n$. The choices in distinct blocks are independent, with no equality of success probabilities required. The probability of at least~$J/2$ failures is at most~$C e^{-cJ}$ by the exponential bound for sums of independent indicators. Therefore
\begin{equation*}
 \E_*\mathfrak m(a_{J+1}< J/2)
       \le C n^{-c_1}+ C e^{-cJ}\mathfrak m(1)\,.
\end{equation*}
On~$\{j_*=J+1,\,a_{J+1}\ge J/2\}$ we have~$T\ge J/2$. Apply Lemma~\ref{x:exp} for each list. We obtain
\begin{equation}\label{x:none}
 \E_*\mathfrak m(j_*=J+1)\le C n^{-c_4}
\end{equation}
for some~$c_4>0$, using~\eqref{x:measure} with an exponent sufficiently small compared with~$c_B\log w$ and~$c_B c$. This deduction uses the bound in~\eqref{x:measure} at every positive exponent, since neither the spacing nor~$w-1$ needs to have a useful numerical size.

\subsection{Cancellation}

\begin{proof}[Proof of Theorem~\ref{h:response}]
Fix a sampled list for now. For each fixed pair of sites separately, use the law-preserving involution of Lemma~\ref{x:decision} on~$\{j_*\le J\}$. With
\begin{equation*}
 Z_{o,\bar o}=X_o\bar Y_{\bar o}-Y_o\bar X_{\bar o}
\end{equation*}
we have~$|Z_{o,\bar o}|\le\Lambda_o\bar\Lambda_{\bar o}$. The involution reverses its sign and preserves this bound exactly. Denote by~$\Delta'$ the value of the first sample's difference after the involution. Since~$|\Delta'-\Delta|\le4 Q_{r_{j_*}}$ on the success event, we have
\begin{align*}
 &\E\big[\one_{\{j_*\le J\}} Z_{o,\bar o}\phi(\Delta/Q)\big]\\
 &\hspace{12mm}
 =\tfrac12\E\big[\one_{\{j_*\le J\}}Z_{o,\bar o}
                 \big(\phi(\Delta/Q)-\phi(\Delta'/Q)\big)\big]\,.
\end{align*}
By~\eqref{w:growth} and~\eqref{m:radii},
\begin{equation*}
 Q_r/Q\le C (r/n)^{1/10}\le C n^{-h_0/80}\,.
\end{equation*}
Using the Lipschitz bound, summing over site pairs and bounding the remaining terms by their absolute weights gives
\begin{equation*}
 \left|\sum_{o,\bar o}\E\left[Z_{o,\bar o}\phi(\Delta/Q)\right]\right|
 \le C n^{-h_0/80}\mathfrak m(1)+\mathfrak m(j_*=J+1)\,.
\end{equation*}
The left side does not depend on the sampled list. Average the right side and use~\eqref{x:none} and~\eqref{x:measure}. This proves~\eqref{i:exchange}, hence~\eqref{R} with the coefficient in~\eqref{i:coefficient} by the calculation in Section~\ref{i:goal}.
\end{proof}

This completes the proof of Theorem~\ref{th:main} by Section~\ref{j:sec}. In particular we may now use~\eqref{j:third}. The estimates leading to the exchange used the variable scales~$Q_s,W_s$ throughout.
`)
store("b16",load("b15")+" exchange")
await eval(load("checkbk"))("exchange")
await eval(load("build"))(load("b16"),451)
await eval(load("b"))("grep 'fig:nested' out/test.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 5.8 seconds
Output:


shape: 6 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

test words 69888 lines 5838 labels 611
unused 123 a:all, a:count, a:margin, a:sparse, b:D, b:heavysec, basics, c:J, c:contact, c:integration, c:move, c:regular, c:top, d:all, d:fast, d:gain, d:price, d:red, d:region, d:sec, e:bands, f:extremes, f:firstwidth, f:flat, f:rate, f:select, f:widths, g:rough, h:cuts, h:exchange, h:spacing, i:D, i:K, i:Y, intro, j:cost, j:dual, j:dyadic, j:iterate, j:join, j:loc, j:profile, j:shift, j:weak, j:weakthm, k:cover, k:many, k:mom, k:product, l:contract, l:freqsec, l:local, m:measure, m:sec, main:bm, main:coll, main:fast, main:proc, main:wandl, main:wandu, n:projection, n:scale, n:soft, n:support, o:box, o:count, o:fine, o:inside, o:number, p:concl, p:mean, p:pinchange, q:natural, q:steps, r:finite, r:one, r:rate, s:band, s:cone, s:loss, s:lossdef, s:orient, s:pin, s:switch, th:bm, th:coll, th:tails, th
unused source 11 AB, ABG, ABI, AD, Ale, DCTT, DEP, Mar, RSZZ, vBK, zhang
Output written on test.pdf (153 pages, 1253465 bytes).
Pages:           153
File size:       1253465 bytes

\newlabel{fig:nested}{{11}{150}{Two radii, with the drawing enlarged near the center. The swap interchanges the whole outlined rectangle~$\mathcal C_r$. The change acts only in the four shaded portions, outside~$\mathcal H_r$ and inside~$\mathcal H_s$. For an earlier decision at~$s$ it leaves all exterior information intact. The four interval tests that could change are covered by~$P_r$.\relax }{figure.caption.756}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:57:54</summary>

````text
<current_time_reminder>It is 2026-12-13 09:57:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:57:56*

````text
exec
await eval(load("bv"))([150],840)
text(load("xrefbook"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


async (name='test',out='test')=>await eval(load('b'))("python3 /home/scott/.codex/skills/cross-section-consistency/scripts/cross_refs.py out/"+name+".tex --aux out/"+name+".aux --unit section --statement-envs maintheorem --out out/xref-"+out+"; head out/xref-"+out+"/cycles.tsv; head -3 out/xref-"+out+"/citations.tsv; cp out/"+name+".json out/xref-"+out+"/spans.json")
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:57:57</summary>

````text
<current_time_reminder>It is 2026-12-13 09:57:57 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 09:58:03 UTC

The main lattice argument is now assembled through the exchange step. The working PDF compiles to 153 pages with 11 figures. I’ll check the references across those sections, then write the consequences and the results under other hypotheses. The mathematical review is still mine alone.

*Tool call — 2026-12-13 09:58:04*

````text
exec
await eval(load("xrefbook"))("test","pre3")
await eval(load("b"))("cat src/intro.tex; cat SPINE.md; cat notes/fan.md; cat ../review/tails.md",5323)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

cross_refs: 762 cross-unit citations (405 in proofs) over 154 unit pairs; 14 range citation(s); 0 candidate cycle(s) in 0 component(s); 0 undefined, 0 duplicate label(s), 0 missing input(s); 611 labels; aux read; tables in out/xref-pre3
cycle	length	cycle_path	units	crosses_units	edge_contexts
id	citing_unit	citing_file	citing_line	context	citing_statement	command	cited_label	cited_kind	cited_where	cited_owner	cited_unit	cited_file	cited_line	printed	range
C1	basics	test.tex	210	env:document		eqref	U	equation	text		intro	test.tex	105	U	
C2	basics	test.tex	277	env:document		eqref	U	equation	text		intro	test.tex	105	U	

Warning: truncated output (original token count: 6419)
Total output lines: 148

\section{The results}\label{intro}

Give the unoriented nearest-neighbor edges of~$\Z^2$ independent, identically distributed nonnegative weights~$\tau_e$ of law~$\nu$. Write~$T(x,y)$ for the infimum of the sums of the weights along paths from~$x$ to~$y$. The time constant~$\mu$ describes the linear part of this random distance. We use the normalization
\begin{equation*}
 \mu(z)=\lim_{k\to\infty}\frac{\E T(0,kz)}k\quad (z\in\Z^2)\,,
 \qquad g(t)=\mu(1,t)\quad (t\in\R)\,,
\end{equation*}
where we extend~$\mu$ to~$\R^2$ by homogeneity and continuity. The limit shape is the unit ball of~$\mu$.

We denote the infimum of the support of~$\nu$ by~$\Tmin$. Write~$p_c=1/2$ and~$\vec p_c$ for the critical probabilities of ordinary and oriented bond percolation on the square lattice. In the oriented model the allowed steps are~$e_1$ and~$e_2$. Our principal assumption is
\begin{equation}\label{U}\tag{U}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0\,,
 \qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\Tmin=0\,,\\
  \nu(\{\Tmin\})<\vec p_c &\text{if }\Tmin>0\,.
 \end{cases}
\end{equation}
The restriction on the atom at the minimum is called usefulness. It allows discrete distributions and, when~$\Tmin>0$, includes laws for which the bonds of minimum weight percolate in the unoriented lattice. All constants in the next theorem depend only on~$\nu$. We use~$|z|$ for the Euclidean norm and~$\asymp$ for two inequalities up to positive constant factors.

\begin{maintheorem}[Fluctuations and curvature]\label{th:main}
Assume~\eqref{U}. Uniformly for~$z\in\Z^2\setminus\{0\}$,
\begin{equation}\label{main:size}
 \sd T(0,z)\ \asymp\ \E T(0,z)-\mu(z)\ \asymp\ |z|^{1/3}\,.
\end{equation}
For some~$\gamma>0$ the time constant satisfies
\begin{equation}\label{main:shape}
 g\in C^{2,\gamma}([-1,1])\,,
 \qquad 0<c\le g''(t)\le C\quad (|t|\le1)\,.
\end{equation}
The boundary of the limit shape has positive H\"older continuous curvature.
\end{maintheorem}

The variance thus has order~$|z|^{2/3}$. Both the shape estimate and the fluctuation estimate are conclusions. In particular no regularity of~$\mu$ is required as an input.

\subsection{Fast and slow passage}

Put~$n=|z|$ and~$X_z=(T(0,z)-\mu(z))/n^{1/3}$. A delay at a single site can a
… [18590 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:58:04</summary>

````text
<current_time_reminder>It is 2026-12-13 09:58:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:58:12*

````text
exec
await eval(load("b"))("cat notes/fan.md; cat notes/{contact,upper,movement,intrinsic}.md|tail -26; cat src/doubling.tex | sed -n '169,241p'; head -62 src/crossings.tex; cat ../review/errata.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4871)
Total output lines: 117

09:07 UTC. New improvements. Use the stopping proof d:amp for general Q even before curvature. 1. Unified exponential tube costs by tightness induction from ../review/tails.md. D fixed big, B say 4, absolute slope |t|≤2, chord |P|≤4W_l. Balls width D W_l about own chord. Tightness tails from g:compact on faces and d:allwalk both ends. Uniform positive exponential moment positive part all l≥2 via splitting into M≈fixed large pieces Q_j≤Q_s/2 by d:ratio, children offsets |P|≤4W_l by W_s/W_l≤C M^(1-η), W_l large, children fit within larger tube by W_l/W_s≤CM^−2ρ and rounding, independent. Handle bounded lengths by prescribed. 2. NEW matching k-disjoint theorem for k0≤k≤c0 W_n arbitrary interval length W_n on initial face, terminal in corresponding interval about same height+tn (or no restriction). Old crowding lower bound with e^-ck². Complementary upper with e^-ck²: existence of k vertex-disjoint paths each with A≤C k Q_{n/k}, and even k crossings all with A≤−H k Q_{n/k} for any fixed H with probability ≥exp(−C_H k²) for sufficiently large n depending on H. Use 2k disjoint lanes. D from moment, choose A1≥100D times fixed scale ratios; M0≥100 A1 much larger. Set a0=floor(n/(8 M0 k)), a_j=floor(a0/2^j) until last s0≤a_J<2s0 (s0 fixed large). Stage j∈{0..J-1} at time cuts M0 k(a_j−a_J) to M0 k(a_{j+1}−a_J) reversed. Locations i A1 W_{a_j} nearest relative center for i=0..2k−1 there, same at n−... . Time slab difference M0 k (a_j−a_{j+1}) split exactly M0 k equal steps length l=a_j−a_{j+1}≈a_j/2≥s0. Round linearly, displacement per step ≤(2A1/M0)W_{a_j}+O(1)≤4W_l. Middle n−2M0 k(a0−aJ)≈n split into nearly equal steps of length l∈[a0,2a0] (e.g. m=floor(rem/a0)), so J mid size ~ M0 k, constant transverse location i A1 W_{a0}, rounding ±1. Spacing at every location ≥A1 W_l/2−C, D tubes disjoint; on common time faces deterministic distinct vertices. Path concatenation simple, since each single strip has degree 1 at faces. Initial and terminal fit in W_n if k≤cW_n. All step costs independent; probability sum of all positive parts over 2k lanes in stage j > C (j+1) k² Q_{a_j} ≤e^−c(j+1)k², same mid, sum by Q_{a_j}≤C 2^-ρj Q_{a0}. Retain k by counting. Negative lower: on each of k lanes independently two outer ends cost ≤C k Q_{a0} with prob ≥1/2 by expectation. Middle per step choose prescribed rounded central endpoint crossing with arbitrarily large saving C' Q_l by repeating elementary negative trial using fixed subdivision into J0 large pieces, tubes stay inside (g:trial, d:allwalk), positive fixed probability. Require on O(M0 k²) central steps, total prob ≥exp(-C_H k²). Works all n large since n/k grows for k≤cW_n. Therefore e^−Θ(k²) sharp threshold. 
3. Same fan for slow passage upper point→point (direct n,[nt] or integer tn), use k lanes, no bound k≤c W_n now because only first/last positions spread O(k) at time C k; replace a
… [12099 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:58:12</summary>

````text
<current_time_reminder>It is 2026-12-13 09:58:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:58:16*

````text
exec
await eval(load("b"))("sed -n '169,220p' src/doubling.tex; cat notes/figures.md | tail -6; grep -n -E 'citation|footnote|name\\>' /home/scott/.codex/skills/latex-math-writing/references/writing-rules.md | head -32")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\end{proof}

\begin{corollary}\label{d:many}
Take a specified interval of length~$W_s$ on the initial face of a strip of length~$s$. For~$1\le k\le s$, outside probability~$C e^{-c k}$ every walk in the plane from this interval to the opposite face, of displacement~$z$, satisfies
\begin{equation}\label{d:fast}
 A(\pi)\ge c\,\frac{|P(z)|}{Q_{s/k}}-C k Q_{s/k}\,.
\end{equation}
For~$v\ge1$ the bound~$A(\pi)\ge c|P(z)|/Q_s-C v Q_s$ holds except with probability~$C e^{-c v}$.
\end{corollary}

\begin{proof}
Apply~\eqref{d:amp} at~$s/k$ with parameter~$k$. At most~$C(1+W_s/W_{s/k})\le C(1+k)$ cells cover the starting interval. For the last statement take~$m=s$ directly.
\end{proof}

\subsection{Positive mean even with a free endpoint}

\begin{proposition}\label{d:positive}
For all sufficiently large~$s$,
\begin{equation}\label{d:mean}
 \E X_s\ge c Q_s\,,\qquad \Var X_s\ge c Q_s^2\,,
 \qquad \E|X_s|^l\le C_l Q_s^l\quad(l\ge1)\,.
\end{equation}
Moreover~$\E T(0,z)-\mu(z)\asymp\sd T(0,z)$ for every nonzero lattice vector~$z$.
\end{proposition}

\begin{proof}
Corollary~\ref{d:many} gives all negative-part moments. For the positive part use the proof of Lemma~\ref{d:nonnegative} with higher moments. By~\eqref{w:neg} and~\eqref{s:stripbd}, $X_s\le-c Q_s$ with probability bounded below. Together with~\eqref{d:mean0} this gives the variance lower bound.

Suppose~$\E X_s/Q_s\to0$ along a sequence with~$s\to\infty$. Concatenate~$k$ greedy crossings as in Lemma~\ref{d:nonnegative}. The total reduced cost~$H$ is a sum of~$k$ independent copies of~$X_s$. For each fixed integer~$k$,
\begin{equation*}
 H-X_{ks}\ge0\,,\qquad
 \E(H-X_{ks})\le k\E X_s=o(Q_s)\,.
\end{equation*}
By the fourth moment bounds and~\eqref{d:ratio}, $(H-X_{ks})/Q_s$ has bounded fourth moment for fixed~$k$, hence tends to zero in~$L^2$. Consequently
\begin{equation*}
 c k\le\liminf\frac{\Var X_{ks}}{Q_s^2}\le C k^{2\beta_1}\,.
\end{equation*}
This is impossible for large~$k$ since~$2\beta_1<1/2$.

For a large vector~$z$ take the larger coordinate as time and its actual slope as~$t$, after reflection. Then~$X_s$ is a lower bound for the reduced strip cost to that endpoint. Apply~\eqref{s:stripbd} and the prescribed path moments to transfer the lower bound on the mean to the free cost, with error~$o(Q_s)$. The reverse comparison follows from~\eqref{u:tail} and~\eqref{w:eqv}. Finally, for each fixed~$z\ne0$ the strict positivity of the mean excess at a sufficiently large multiple implies it at~$z$ by subadditivity. The variance at~$z$ is positive by Theorem~\ref{w:natural}.
\end{proof}
Fig e:forcing. Question. How can one mark a location while preserving the original disjoint prefixes? Draw two types a_J→b_J within time [-2,2] connected through one common segment of saving H in new band [0,1/2], within expanded P_1, endpoints in P_0. Original paths dotted gray, new lower solid/upper dashed share green (show using common segment). Left ends u−4r, a cut
… [3480 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 09:58:17</summary>

````text
<current_time_reminder>It is 2026-12-13 09:58:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 09:58:21*

````text
exec
await eval(load("b"))("grep -n 'beta_1' src/*.tex; cat src/doubling.tex|head -95; head -30 notes/intrinsic.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

src/doubling.tex:75:There are~$1<p_0\le p_1<\infty$, $0<\beta_0\le\beta_1<1/2$ and~$u_0>0$ such that
src/doubling.tex:79: c(s/r)^{\beta_0}\le Q_s/Q_r&\le C(s/r)^{\beta_1}\qquad(1\le r\le s)\,.\label{d:ratio}
src/doubling.tex:204: c k\le\liminf\frac{\Var X_{ks}}{Q_s^2}\le C k^{2\beta_1}\,.
src/doubling.tex:206:This is impossible for large~$k$ since~$2\beta_1<1/2$.
src/stability.tex:55:Choose~$\eta>0$ with~$2\beta_1\le1-\eta$ in~\eqref{d:ratio}, decreasing it so that~$\eta<1/2$. Then
\section{The mass of adjacent intervals}\label{d:sec}

We have so far related a random scale to a \emph{symmetric} second difference. In applications to a path displaced to one side of the line, we need the corresponding \emph{one-sided} estimate. The key is that a point on one face of a strip is free to choose its partner on the opposite face. Even with this advantage the mean cost, properly centered, cannot be negative.

We will use Theorem~\ref{w:natural} on arbitrary fixed bounded slope intervals. For~$1<|t|\le C_0$, reflect to positive slope, interchange axes and take length~$[n|t|]$ and slope~$1/|t|$. The rounding changes the displacement by a bounded amount and the centering by~$O(1)$. By~\eqref{u:timeR} and~\eqref{u:change} the scales are comparable. In particular~\eqref{w:neg} transfers by the triangle inequality and~\eqref{b:pres}, decreasing~$\eta$. We use the notation
\begin{equation}\label{d:units}
 Q_s=R(s,t)\,,\qquad W_s=Q_s^2\,,\qquad u_s=W_s/s\,,
 \qquad s\dd_t(u_s)=Q_s\,.
\end{equation}
Unless otherwise specified,~$|t|\le1$. Constants can depend on the chosen interval when it is enlarged. From now on we use the tangent
\begin{equation}\label{d:tangent}
 p=g'(t)\,,\qquad \ell_t(v)=g(t)v_1+p P(v)\,,\qquad
 e_t(u)=g(t+u)-g(t)-pu\,.
\end{equation}
The reduced cost of a walk of displacement~$z$ is
\begin{equation}\label{d:red}
 A(\pi)=T(\pi)-\ell_t(z)\,.
\end{equation}
Thus~$A$ is in the original cost units. We use \emph{time} for the first coordinate, including on a walk which visits some columns more than once. We write~$\varsigma=\diff g'$ for the second derivative measure.

\begin{theorem}\label{d:doubling}
The measure~$\varsigma$ gives comparable masses to any two adjacent intervals of equal length in a fixed bounded interval. In particular it is doubling there.
\end{theorem}

\subsection{Comparison with a free endpoint}

By strict convexity,~$|p|\le\mv-\kappa$ for some~$\kappa>0$ uniformly on the chosen interval. For integral~$s\ge2$ write
\begin{equation}\label{d:flat}
 X_s=\min_j\{D_s(0,j)-\ell_t(s,j)\}
     =F_{s,p}(0)-s(g(t)-pt)\,.
\end{equation}
We will use both orientations of this problem. Rotation by~$\pi$ and interchange of the two ends preserve the forward displacement. In particular the cost from a free starting point to a specified endpoint has the same law after reduction.

\begin{lemma}\label{d:nonnegative}
For~$s\ge2$ we have
\begin{equation}\label{d:mean0}
 0\le \E X_s\,,\qquad \E (X_s)_
… [5893 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:03:59</summary>

````text
<current_time_reminder>It is 2026-12-13 10:03:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:04:02*

````text
exec
text([load("b"),load("tx"),load("build"),load("xrefbook")]);await eval(load("b"))("grep -n 'beta_1' src/*.tex; cat notes/{geometry,fan}.md layout; cat src/intro.tex; cat ../review/tails.md",8000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

["async(cmd,max_output_tokens=3800,wait=10000)=>{let r=await tools.exec_command({cmd,workdir:load(\"bdir\"),max_output_tokens,yield_time_ms:wait});text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}","async (name,s,mode=\">>\")=>await eval(load(\"bf\"))(\"src/\"+name+\".tex\",s,mode)","async (parts=\"all\",max=2000)=>await eval(load(\"b\"))(\"bash run.sh \"+parts,max,30000)","async (name='test',out='test')=>await eval(load('b'))(\"python3 /home/scott/.codex/skills/cross-section-consistency/scripts/cross_refs.py out/\"+name+\".tex --aux out/\"+name+\".aux --unit section --statement-envs maintheorem --out out/xref-\"+out+\"; head out/xref-\"+out+\"/cycles.tsv; head -3 out/xref-\"+out+\"/citations.tsv; cp out/\"+name+\".json out/xref-\"+out+\"/spans.json\")"]
src/doubling.tex:75:There are~$1<p_0\le p_1<\infty$, $0<\beta_0\le\beta_1<1/2$ and~$u_0>0$ such that
src/doubling.tex:79: c(s/r)^{\beta_0}\le Q_s/Q_r&\le C(s/r)^{\beta_1}\qquad(1\le r\le s)\,.\label{d:ratio}
src/doubling.tex:204: c k\le\liminf\frac{\Var X_{ks}}{Q_s^2}\le C k^{2\beta_1}\,.
src/doubling.tex:206:This is impossible for large~$k$ since~$2\beta_1<1/2$.
src/stability.tex:55:Choose~$\eta>0$ with~$2\beta_1\le1-\eta$ in~\eqref{d:ratio}, decreasing it so that~$\eta<1/2$. Then
09:14. Integrated Parts II–IV. d:units, d:tangent A physical (always forward), ϛ=varsigma=dg', exponents `p_0,p_1`, β0≥ρ=.1, β1<.5. d:amp stronger one cell all walks any endpoints any lengths, v≥1, w.p. 1−Ce^-cv, all walks starting anywhere in m,W_m have ≥c|P(z)|/Q_m+c z1^- Q_m/m−C (v+z1^+/m) Q_m. d:span (Portal correction), d:fast (denominator Q_{s/k}), d:positive. g:shape K(l,w)=l e_t(w/l), E_s(B)=s dd_t(Bu_s), g:lip. g:cost proves all free + opposite strip D, simultaneous 8s×R, s..4s, lower (1−ε)K−C(Z+log H)^C Q_s all slopes and upper (1+ε)K+same when |w|≤u_* l. H=2+(|Y(x)|+|Y(y)|)/W_s, g:H. g:strip d−T uniform stretched exponential, g:compact sup, g:trial elementary negative, g:root uniform g:hits tilted and pinned (ordinary strip or full plane) all visits simultaneously [s,min(2s,N)] with C exp(−c B^ω) for B W_s. g:flat, g:dual defines h, g:rough + g:holder all slopes ordinary. k:positive short interval free exponential positive via g:holder so no soft needed; k:sum,k:prod,k:mass,k:product (2 covers), k:variation+k:typ lengths [s/(2m),2s/m]. New matching disjoint construction to do notes/fan.md. a:main small and near, a:control stronger any walk with endpoints time somewhere [0,n] and |P|≤H W_n and A≤H Q_n: all visits 0..n in |P|≤C H W, subwalk A≤CHQ, mod C H M^−ρ W; exception e^-cH. a:ratio η≤1−2β1 and γ=η/10 for a:compare and twin only. a:box uniform cheap. a:compare conditional allows restricted substitutions if a:box and k:var, see after proof for layering. a:separate conditional on same control, a:net plus a:ind via product, a:twin, a:margin. 
All originally |t|≤1 extend to bounded charts. Simplification: full two-sided q=p+x/Q for |x|≤1 (pos
… [20444 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:04:02</summary>

````text
<current_time_reminder>It is 2026-12-13 10:04:02 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 10:04:07 UTC

The first pass through the lattice proof found no broken references or circular chains of cited results. I also caught a typo in the final exponent comparison. I’ll now write the consequences, starting with the passage-time tails and how far a minimizing path can wander.

*Tool call — 2026-12-13 10:04:07*

````text
exec
await eval(load("te"))("doubling",s=>s.replace("2\\beta_1<1/2","2\\beta_1<1"))
await eval(load("b"))("cat src/00.tex src/doubling.tex; cat NOTATION.md STYLE.md",7300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern}
\usepackage{amsmath,amsthm,amssymb,mathtools,bm}
\usepackage[margin=1.05in]{geometry}
\usepackage{microtype}
\usepackage{booktabs,array,enumitem}
\usepackage{xcolor,tikz}
\usetikzlibrary{arrows.meta,calc,positioning,decorations.pathreplacing,patterns}
\usepackage[font=small,labelfont=bf,labelsep=period]{caption}
\usepackage{fancyhdr,needspace}
\definecolor{paperlink}{RGB}{0,0,114}
\definecolor{lowerline}{RGB}{23,73,125}
\definecolor{upperline}{RGB}{169,68,31}
\definecolor{guide}{RGB}{100,106,115}
\definecolor{saving}{RGB}{0,104,89}
\definecolor{window}{RGB}{214,231,236}
\tikzset{flow/.style={-{Stealth[length=2.1mm]},line width=.73pt},
 pathA/.style={draw=lowerline,line width=1.25pt,line join=round},
 pathB/.style={draw=upperline,line width=1.25pt,line join=round,dash pattern=on 5pt off 1.8pt},
 trace/.style={draw=guide,densely dashed},markpoint/.style={fill=black,circle,inner sep=1.25pt}}
\usepackage[hypertexnames=false]{hyperref}
\hypersetup{colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,
 urlcolor=paperlink,pdfstartview=FitH,bookmarksopen=true,bookmarksopenlevel=0,
 pdftitle={Fluctuations and curvature in planar first-passage percolation},
 pdfsubject={Passage times, geodesics and regularity of the limit shape on the square lattice.}}
\usepackage{bookmark}
\setlist[itemize]{leftmargin=2em,itemsep=.25em,topsep=.35em}
\setlist[enumerate]{leftmargin=2.25em,itemsep=.25em,topsep=.35em}
\setlength{\parindent}{1.25em}
\setlength{\parskip}{0pt}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\small\nouppercase{\leftmark}}
\fancyhead[R]{\small\thepage}
\renewcommand{\sectionmark}[1]{\markboth{\thesection\enspace #1}{}}
\renewcommand{\headrulewidth}{.35pt}
\setcounter{tocdepth}{1}
\setcounter{secnumdepth}{2}
\newtheorem{maintheorem}{Theorem}
\renewcommand{\themaintheorem}{\Alph{maintheorem}}
\newtheorem{proposition}{Proposition}[section]
\newtheorem{lemma}[proposition]{Lemma}
\newtheorem{corollary}[proposition]{Corollary}
\newtheorem{theorem}[proposition]{Theorem}
\theoremstyle{definition}
\newtheorem{definition}[proposition]{Definition}
\theoremstyle{remark}
\newtheorem{remark}[proposition]{Remark}
\numberwithin{equation}{section}
\allowdisplaybreaks[1]
\interfootnotelinepenalty=10000
\clubpenalty=5000
\widowpenalty=5000
\displaywidowpenalty=4000
\raggedbottom

\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\N}{\mathbb N}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\one}{\mathbf 1}
\newcommand{\diff}{\mathop{}\!\mathrm d}
\newcommand{\eps}{\varepsilon}
\newcommand{\Tmin}{\tau_*}
\newcommand{\mv}{\mu_{\mathrm v}}
\newcommand{\mx}[1]{|#1|_\infty}
\newcommand{\dd}{\mathfrak d}
\newcommand{\Bw}{\mathcal B}
\newcommand{\cts}{\mathsf C}
\newcommand{\COST}{\mathsf D}
\newcommand{\step}[1]{\smallskip\noind
… [20768 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:04:07</summary>

````text
<current_time_reminder>It is 2026-12-13 10:04:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:04:12*

````text
exec
await eval(load("b"))("head -110 src/crossings.tex; grep -B3 -A9 'label{g:\\(compact\\|trial\\|cost\\|hits\\|strip\\|shape\\)' src/profiles.tex; head -78 src/stability.tex; grep -B3 -A4 'label{b:\\(length\\|pres\\)' src/basic.tex; cat run.sh; cat notes/figures.md",5105)
text(load("b16"));text(load("checkbk"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 6928)
Total output lines: 299

\section{How many disjoint crossings can be cheap?}\label{k:many}

There is a useful way to exploit the positivity in Proposition~\ref{d:positive}. Cut~$k$ disjoint crossings into pieces at consecutive columns a distance of order~$s/k$ apart. The columns must be far enough apart for each piece to cost a positive amount even after the initial point is allowed to vary slightly. They must be close enough together to make the probability of a cheap family small. The reason these requirements can be met simultaneously is the order of the~$k$ heights at each cut.

\begin{theorem}\label{k:crowd}
For a specified interval~$I$ of heights of length~$W_s$ on the initial face of a strip of length~$s$, and integers~$k_0\le k\le\epsilon s$,
\begin{equation}\label{k:sum}
 \PP\left(
 \begin{array}{c}
 \text{there are }k\text{ vertex-disjoint strip crossings }\pi_i\text{ from }I\\
 \text{with }\sum_{i=1}^k A(\pi_i)\le c k^2 Q_{s/k}
 \end{array}\right)\le e^{-c k^2}
\end{equation}
for some~$c,\epsilon>0$ and~$k_0<\infty$. The terminal points are arbitrary.
\end{theorem}

On substituting~$Q_s\asymp s^{1/3}$ the total cost scale here is~$k^{5/3}s^{1/3}$. Related estimates for disjoint upright paths in last-passage percolation are studied by Basu, Ganguly, Hammond and Hegde~\cite{BGHH}. We give a converse construction later. The proof of~\eqref{k:sum} and its applications to near minimizers do not require the value of the fluctuation exponent.

\subsection{The price of a short piece}

\begin{lemma}\label{k:positive}
There are~$\delta,\eta,\lambda,b>0$ such that for any sufficiently large~$l$, any~$l'\in\{l,l+1\}$ and a specified interval of initial heights of length~$\delta W_l$,
\begin{equation}\label{k:pos}
 \E\exp\left(-\lambda\inf_\pi
     \left\{\frac{A(\pi)}{Q_l}-\eta\frac{|P(z)|}{W_l}\right\}\right)\le e^{-b}\,.
\end{equation}
The infimum uses paths in the full plane with the given starts, ending~$l'$ columns to the right, with arbitrary terminal height and displacement~$z$. The estimate holds also on decreasing~$\delta$.
\end{lemma}

\begin{proof}
First restrict to the strip and put~$\eta=0$. From one start the mean in units~$Q_l$ is at least~$c_1$ by Proposition~\ref{d:positive}. Minimizing over the interval decreases this mean by at most~$C\sqrt\delta$ by the profile bound~\eqref{g:holder}, since the reduced cost from that start is~$F_{l',p}-l'h(p)$. Fix~$\delta$ small enough to leave a lower bound~$c_1/2$. Empty intervals may be discarded.

Let~$Z_\eta$ be the free infimum in~\eqref{k:pos}. For~$\eta\ge0$ sufficiently small the expression inside braces is bounded below by
\begin{equation*}
 c_2\,|P(z)|/W_l-V
\end{equation*}
where~$V$ has a uniform exponential tail by Proposition~\ref{d:allwalk}. Hence a minimizing displacement exists. The positive parts of the strip and free minima have bounded second moments by a single rounded ce
… [18022 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:04:12</summary>

````text
<current_time_reminder>It is 2026-12-13 10:04:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:04:15*

````text
exec
await eval(load("b"))("grep -B4 -A6 'label{g:\\(compact\\|trial\\|hits\\|strip\\)' src/profiles.tex; head -42 src/stability.tex; cat src/front.tex; cat BRIEF.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

 \PP(Z>v)\le C\exp(-c v^\omega)\qquad(v\ge1)
\end{equation*}
for fixed~$C,c,\omega>0$. We may decrease~$\omega$ at different uses. For vertices~$a,b$ with~$l=b_1-a_1\ge2$ write~$D(a,b)$ for the cost in the strip with faces through~$a,b$. We first sharpen Lemma~\ref{s:strip}.

\begin{lemma}\label{g:strip}
Uniformly over pairs with bounded physical slope, the difference~$D(a,b)-T(a,b)$ has a uniform stretched exponential tail.
\end{lemma}

\begin{proof}
For large~$v$ and~$l\ge C_1 v$ repeat the proof of Lemma~\ref{s:strip} starting at radius~$v$ at both ends. Use~\eqref{s:fail} with~$\delta=r^{-1/10}$ in the plane and sum over dyadic~$r\ge c v$. On the length event with bound~$C_2 l$ and these tests, the free path lies strictly between the faces outside the two endpoint balls. The last exit and first entrance are in the required order, since returning across distance~$l-2v$ would contradict a cost bound~$O(v)$ between visits to the same ball when~$C_1$ is large. The prescribed end connections cost at most~$C v$ by~\eqref{b:pres} and a union bound over the~$O(v^2)$ possible vertices, with an exponentially small exception. If~$l<C_1 v$, use a prescribed path for the entire strip.
\end{proof}
--
If~$|w|>u_* l$, only the lower test is required. Strict convexity gives~$K(l,w)\ge c|x-y|$. The free lower tail for a fixed proportional deficit is at most~$C_\epsilon e^{-c_\epsilon |x-y|}$ by~\eqref{b:tail}. By nonnegativity a violation at parameter~$z$ requires~$C |x-y|\ge C_\epsilon(z+\log H_s(x,y)) Q_s$. Use half of the exponential for this bound, taking~$C_\epsilon$ large, and the other half for the polynomial number of pairs per two transverse cells, since~$|x-y|\ge s$. Summing gives a stretched exponential bound in~$z$ in all cases. Take~$Z$ to be the first positive integer at which all the estimates hold.
\end{proof}

Here are two convenient conventions for using this lemma. First, the estimates hold with changed constants for any fixed positive range of~$l/s$, by taking a finite sequence of comparable base lengths. Second, on compact windows the comparison has a simpler form. For every fixed~$B$ and integral~$s\ge2$,
\begin{equation}\label{g:compact}
 \sup_{\substack{|Y(x)|,|Y(y)|\le B W_s\\ x_1=0,\ y_1=s}}
 \frac{|D(x,y)-\ell_t(y-x)|+|T(x,y)-\ell_t(y-x)|}{Q_s}
\end{equation}
has a uniform stretched exponential tail. Indeed apply~\eqref{g:upper} and Lemma~\ref{g:cost} for large~$s$, using~$u_s\to0$, then prescribed paths for bounded~$s$. Moreover between rounded sites on the reference line, for all sufficiently large~$s$,
\begin{equation}\label{g:trial}
 \PP\big(D(x,y)-\ell_t(y-x)<-c Q_s\big)\ge c
\end{equation}
by~\eqref{w:neg} and Lemma~\ref{g:strip}. A bounded change in rounding costs a bounded amount in probability for the free metrics by~\eqref{b:pres}.

\subsection{Uniformity in the remaining length}

--
Strict convexity and differentiability of~$g$ give a continuous inverse~$p\mapsto t_p$ and the
… [8053 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:04:15</summary>

````text
<current_time_reminder>It is 2026-12-13 10:04:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:04:25*

````text
exec
await eval(load("b"))("grep -n 'label{' src/smoothing.tex; grep -nE '\\\\(COST|dd|mu|mx|U|price|crt|Z|T|[a-z]+\\{rho)' src/basic.tex | head -10; cat ../review/errata.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

1:\section{Brownian boundary data and the second derivative}\label{j:sec}
6:\begin{equation}\label{j:cost}
12:           \big\{\mathcal K(Y)-xY+B(Y)\big\}\,,\qquad 1\le R\le\infty\,,\label{j:value}\\
13: \mathcal H_n(x)&=\frac nQ\left(h(p)-h(p+x/Q)-\frac{t x}{Q}\right)\,.\label{j:dual}
16:\begin{equation}\label{j:profile}
21:\begin{lemma}\label{j:loc}
24: \|\mathcal K(0)\|_{L^r}+\|V_R\|_{L^r}&\le C_r\,,\label{j:bound}\\
27: &\le C_r e^{-c_r R^\omega}\,.\label{j:out}
47:\begin{equation}\label{j:mean}
51:\begin{lemma}\label{j:join}
57:\begin{equation}\label{j:single}
67:\begin{equation}\label{j:match}
86:\begin{proposition}\label{j:BM}
88:\begin{equation}\label{j:compare}
113:\begin{proposition}\label{j:CM}
115:\begin{equation}\label{j:curv}
128:\begin{equation}\label{j:shift}
157:\subsection{Comparison on successive tilt intervals}\label{j:iterate}
168:\begin{equation}\label{j:error}
179: &=J''(0)+O(u+\epsilon_n u^{-2})\,.\label{j:dyadic}
182:\begin{equation}\label{j:log}
204:\begin{equation}\label{j:third}
210:\subsection{What a qualitative comparison would give}\label{j:weak}
221:\begin{proposition}\label{j:weakthm}
25:Let~$a(z)=\E T(0,z)$. Stationarity and the triangle inequality give subadditivity, and~$a(z)\le |z|_1\E\tau_e$. Thus the limit defining~$\mu$ exists on~$\Z^2$, agrees with the infimum over~$k$, and extends first to rational and then to real arguments by homogeneity and the Lipschitz bound. The lower bound~\eqref{b:length} gives~$\mu(z)\ge c|z|$. This proves that~$\mu$ is a norm. It has all the symmetries of the square.
31: 0\le a(z)-\mu(z)&\le C\sqrt{n\log(2+n)}\,.\label{b:mean}
72:Fix any~$v_*>\Tmin$ with~$\nu([v_*,\infty))>0$. Such a threshold exists under~\eqref{U}. Call edges at or above the threshold heavy. Add one to each heavy weight, denoting the new distance and norm by~$T^+$ and~$\mu^+$. We will often use a comparison of the two distances in a box of a given size even though the path in that box was selected using information from outside it.
77: \mu^+(v)-\mu(v)\ge c|v|\,,
78: \qquad \mu(v)-\Tmin |v|_1\ge c|v|\,.
88: T(0,z)\ge \Tmin |z|_1+(v_*-\Tmin)\big(T^+(0,z)-T(0,z)\big)\,.
93:The distinction between~$T$ and~$T^+$ permits a useful extension. Suppose~$x,y$ are a distance of order~$r$ apart and a path joining them has cost at most~$\mu(y-x)+o(r)$. A lower bound~$T^+(x,y)\ge\mu^+(y-x)-o(r)$ alone guarantees order~$r$ heavy edges on the path. By~\eqref{b:tail} this lower bound, even with error~$r^{3/4}$, holds simultaneously for polynomially many prescribed pairs with overwhelming probability.
115:Take~$0\le l\le N$. These faces have no edges along them, and individual boundary vertices can now have degree two. We use this choice only where expressly indicated. The norm in these coordinates is~$\mu$ applied to the physical vector, and~$\mv$ denotes the value of the norm at the transverse basis vector~$(0,1)$, equal to~$\mu(e_2)$ in ordinary coordinates. All coordinate lengt
… [1402 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:04:25</summary>

````text
<current_time_reminder>It is 2026-12-13 10:04:25 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:04:42</summary>

**Setting notation and constants**

</details>

*Tool call — 2026-12-13 10:05:13*

````text
exec
await eval(load("tx"))("deviations",String.raw`\section{Passage times and transverse wandering}\label{dev:sec}

We now have, by~\eqref{j:third},
\begin{equation}\label{dev:units}
 Q_s\asymp s^{1/3}\,,\qquad W_s\asymp s^{2/3}\,.
\end{equation}
We will use the powers themselves to measure distances and costs in this section. Assumption~\eqref{U} is in force. By lattice symmetries it suffices to consider the endpoint~$z_n=(n,[nt])$, $|t|\le1$. In Theorem~\ref{th:tails} one can always use the exact slope, so that~$nt$ is an integer. Replacing~$|z_n|$ by~$n$ there only changes the constants. In Theorem~\ref{th:wander} we retain the stated slope and allow the rounding error. In either case,
\begin{equation}\label{dev:round}
 0\le\mu(z_n)-\ell_t(z_n)\le C/n
\end{equation}
by Theorem~\ref{th:main} and the lattice symmetries.

Consider cutting a trip of length~$n$ into~$k$ trips of length~$l=n/k$. A gain of order~$l^{1/3}$ on each produces a total gain of order~$k^{2/3}n^{1/3}$ at a probability cost exponential in~$k$. For the reverse deviation it is necessary to slow down many possible routes. We will fit~$k$ disjoint routes across the central part of the strip, at spacing of order~$l^{2/3}$. Now the number of short trips is of order~$k^2$. The two exponents~$3/2$ and~$3$ come from expressing~$k$ and~$k^2$ in terms of~$x=k^{2/3}$.

\subsection{One short trip}

Join opposite faces of a strip of length~$l\ge2$ at prescribed sites~$a,b$ with~$|P(b-a)|\le4l^{2/3}$. Let~$V_l(a,b)$ be the minimum reduced cost of a strip crossing within vertical distance~$D l^{2/3}$ of the chord~$[a,b]$. As throughout, we omit the vertical edges on the faces.

\begin{lemma}\label{dev:tube}
One can fix~$D$ and~$\lambda>0$ so that
\begin{equation}\label{dev:exp}
 \E\exp\big(\lambda (V_l(a,b))_+/l^{1/3}\big)\le2\,.
\end{equation}
For each fixed~$H>0$, if~$|P(b-a)|\le1$ and~$l\ge l_0(H)$, then
\begin{equation}\label{dev:neg}
 \PP\big(V_l(a,b)<-H l^{1/3}\big)\ge c_H>0\,.
\end{equation}
\end{lemma}

\begin{proof}
First, given any~$\eps>0$, there are~$D$ and~$M$ such that
\begin{equation*}
 \sup_{l,a,b}\PP\big(V_l(a,b)>M l^{1/3}\big)\le\eps\,.
\end{equation*}
Indeed take the unrestricted strip minimum, use~\eqref{g:compact} to choose~$M$ and Lemma~\ref{a:control} to choose~$D$. Increase~$D$ so that a prescribed path with at most~$C l$ edges is always available. One can follow the rounded chord, making the vertical adjustment for the first and last steps at neighboring interior columns.

Choose a large fixed integer~$J$. Divide a long chord into~$J$ shorter ones of integral lengths~$l_i$ differing by at most one, rounding heights on the chord. For all sufficiently large~$l$ each piece has transverse displacement at most
\begin{equation*}
 4l^{2/3}l_i/l+1\le 4l_i^{2/3}\,,
 \qquad l_i^{1/3}\le l^{1/3}/2\,.
\end{equation*}
The shorter tubes fit in the original one for~$D\ge2$. The shorter minima are independent because adjacent strips share no edges. Write~$X_l=(V_l(a,b))_+/l^{1/3}$, suppressing the endpoints. If~\eqref{dev:exp} holds at all shorter lengths, concatenation gives
\begin{equation*}
 \E e^{2\lambda X_l}\le \prod_{i=1}^J\E e^{\lambda X_{l_i}}\le 2^J\,.
\end{equation*}
Use the preceding tightness estimate with~$\eps=2^{-J-4}$. By Cauchy--Schwarz,
\begin{equation*}
 \E e^{\lambda X_l}\le e^{\lambda M}+2^{J/2}\sqrt\eps\le2
\end{equation*}
for small enough~$\lambda$. At the finitely many shorter lengths this holds by the prescribed path on decreasing~$\lambda$. This proves~\eqref{dev:exp}.

For~\eqref{dev:neg}, first fix a small~$h>0$ for which the assertion with~$H=h$ holds without the tube restriction by~\eqref{g:trial}. By Lemma~\ref{a:control} we may increase~$D$ once more to retain at least half the probability inside the tube. For larger~$H$, divide the chord into a sufficiently large fixed number of pieces and use the same event on every piece. Round the intermediate heights on the line of slope~$t$ through~$a$, using the given~$b$ at the end. Any bounded change in the rounding is permitted in~\eqref{g:trial}. The preceding choice of~$h,D$ can be made for errors up to two, and the shorter tubes again fit. The sum of the savings divided by~$l^{1/3}$ grows at least as the two-thirds power of the number of pieces. This proves~\eqref{dev:neg} by independence.
\end{proof}
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:05:13</summary>

````text
<current_time_reminder>It is 2026-12-13 10:05:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:05:24*

````text
exec
await eval(load("b"))("sed -n '187,212p' src/smoothing.tex; cat ../review/brownian.md",2580)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2900)
Total output lines: 40

\begin{proof}[Proof of Theorem~\ref{th:main} given Theorem~\ref{h:response}]
Propositions~\ref{j:BM} and~\ref{j:CM} give~\eqref{j:error} with~$\epsilon_n=C n^{-\chi}$. Fix~$b_0=\min(1/4,\chi/4)$ and take~$u=\lambda^{b_0}$. Since~$n\ge c_1(u/\lambda)^2$, the right side in~\eqref{j:log} is at most~$C\lambda^{b_0}$.

On a fixed interval~$[\lambda_0/2,\lambda_0]$ of sufficiently small lags the second differences are bounded above and below by positive constants by compactness. Sum~\eqref{j:log} over successive doublings, including the final factor in~$[1,2]$. This first bounds the logarithms uniformly and then makes them uniformly Cauchy as the scale decreases. We obtain a limit
\begin{equation*}
 |A(p,\lambda)-A_0(p)|\le C\lambda^{b_0}\,,\qquad
 0<c_2\le A_0(p)\le C\,.
\end{equation*}
The approximants have Lipschitz constant at most~$C\lambda^{-2}$ since~$h'$ is bounded on the larger chart. Balancing the two errors with~$\lambda=|p-p'|^{1/(2+b_0)}$ proves that~$A_0$ is H\"older continuous of exponent~$\gamma=b_0/(2+b_0)$.

In the interior of the chart~$-h''=A_0$ in distributions by transferring the second differences to a compactly supported smooth test function. Since~$h$ is~$C^1$ and~$A_0$ is continuous, integration gives this identity classically throughout, with one-sided derivatives at the endpoints. Thus the inverse of~$g'$ has derivative~$A_0$ bounded above and away from zero. Inverting gives~\eqref{main:shape}. The identity~$g(t)=t g(1/t)$ for~$t>0$ gives the same second derivative from the other side at one, since the right second derivative for~$t>1$ is~$t^{-3}g''(1/t)$. Evenness treats minus one. For the unit sphere use the parametrization~$z(t)=(1,t)/g(t)$, for which
\begin{equation*}
 |\det(z'(t),z''(t))|=\frac{g''(t)}{g(t)^3}\,.
\end{equation*}
The speed is bounded away from zero on each compact chart. The curvature is therefore positive and H\"older continuous, including across chart boundaries.

It follows that~$\dd_t(v)\asymp v^2$ for uniformly small~$v$. Since~$u_s\to0$ uniformly, the equation~$s\dd_t(u_s)=Q_s$ gives
\begin{equation}\label{j:third}
 Q_s\asymp s^{1/3}\,,\qquad W_s\asymp s^{2/3}\,.
\end{equation}
Use Theorem~\ref{w:natural} and Proposition~\ref{d:positive} for~\eqref{main:size}, interchanging and reflecting axes.
\end{proof}

\subsection{What a qualitative comparison would give}\label{j:weak}

The preceding deduction used an error decaying as a power. It is useful to isolate two weaker implications, which also indicate where summability first matters. These use only the results through Section~\ref{g:profiles} and the one-column calculation and smoothing above.
2026-12-13 08:07. New section after curvature; actually obtain the Brownian approximation as a theorem from Propositions 4.2 + Lemma 3.1 Response at ordinary horizon S=mL with m∈[M,2M). Normalize n=k^20,Q=Q_n,W=Q²~n^2/3 after curvature
… [7298 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:05:24</summary>

````text
<current_time_reminder>It is 2026-12-13 10:05:24 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 10:05:28 UTC

I found a way to use the same construction for two estimates. A family of separated routes bounds the chance of a long delay and gives a converse to the disjoint-crossing bound. I’ll include a diagram showing how the routes spread out from the endpoints.

*Tool call — 2026-12-13 10:06:12*

````text
exec
await eval(load("bf"))("notes/figures.md",`Fig dev:fan. Question. How are there roughly k² independent trips without disposing of the fixed ends? Idea. Draw left half four center lines i=0..3, offsets (i−1.5)×const×a_j^2/3 on cuts, J=3, a_{j+1}=a_j/2, M k a_j units left chart. At x=0 reach first sites by fixed connectors, optional origin. Positions x=.8,1.6,3.2,6.4 and extension to 11.6 in central part. Thin strip widths illustrative ±.12 decreasing by same power, dashed vertical cuts, few subdivision points; no claim exact k or M in schematic. Label middle, scales and a single spacing. In interval version translate times.
`,">>")
await eval(load("tx"))("deviations",String.raw`
\subsection{A family of separated routes}

\begin{proposition}\label{dev:fanprop}
Fix an interval~$I$ of length~$W_n$ on the initial face, and~$I+nt$ on the terminal face. Suppose~$1\le k\le c_0 W_n$ and~$n$ is sufficiently large. With probability at least~$1-e^{-c k^2}$ there are~$k$ vertex-disjoint strip crossings between the intervals, each of reduced cost at most
\begin{equation}\label{dev:level}
 C k (n/k)^{1/3}\,.
\end{equation}
For each fixed~$H>0$ the probability of~$k$ such crossings each with reduced cost below~$-H k (n/k)^{1/3}$ is at least~$e^{-C_H k^2}$ for sufficiently large~$n$.
\end{proposition}

Together with Theorem~\ref{k:crowd} this gives the order of the typical minimum total cost for~$k$ disjoint crossings and the order of the logarithm of the probability of reducing this cost to zero, for~$k$ large enough.

\begin{proof}
We construct~$2k$ routes. Each consists of strip crossings in tubes as in Lemma~\ref{dev:tube}. All short crossings, on the same route as well as on different routes, will use disjoint sets of edges. Figure~\ref{dev:fan} shows the construction. We give it also for a single prescribed pair of endpoints, where the disjointness holds away from short connections at the ends. For this variant we allow~$1\le k\le c_1 n$ for a sufficiently small~$c_1>0$.

\begin{figure}[tb]
\centering
\begin{tikzpicture}[x=1.02cm,y=.95cm,font=\small]
 \draw[trace] (0,0)--(12,0);
 \foreach \x/\lab in {.8/{a_3},1.6/{a_2},3.2/{a_1},6.4/{a_0}}{
  \draw[trace] (\x,-2.36)--(\x,2.24);
  \node[below] at (\x,-2.37) {$\lab$};}
 \foreach \j in {-1.5,-.5,.5,1.5}{
  \draw[guide] (0,0)--(.8,{.33*\j});
  \foreach \x/\y/\a/\b in {.8/1.6/.33/.524,1.6/3.2/.524/.832,3.2/6.4/.832/1.32,6.4/11.9/1.32/1.32}{
   \fill[window] (\x,{\a*(\j-.14)})--(\y,{\b*\j-.14*\a})
       --(\y,{\b*\j+.14*\a})--(\x,{\a*(\j+.14)})--cycle;
   \draw[lowerline,line width=.9pt] (\x,{\a*\j})--(\y,{\b*\j});
   \fill[lowerline] (\x,{\a*\j}) circle(1.05pt);}
  \foreach \x in {7.5,8.6,9.7,10.8,11.9}
   \fill[lowerline] (\x,{1.32*\j}) circle(1.05pt);
 }
 \fill (0,0) circle(1.45pt);
 \node[left] at (0,0) {$0$};
 \draw[<->,>=Stealth] (9.1,.69)--(9.1,1.95)
   node[midway,right] {$A a_0^{2/3}$};
 \node at (9.2,2.49) {middle of strip};
 \node at (3.4,2.49) {successive doublings};
 \node[below] at (9.25,-2.37) {time in units of $Mk$};
\end{tikzpicture}
\caption{The left end of the construction in coordinates~$(v_1,P(v))$. Short connections from a common point are shown in gray. For an interval of starts, discard these connections and put the first cut at time zero. Between each pair of successive cuts subdivide the sloping segments into~$Mk$ pieces. Shading indicates the space available for the short crossings.}\label{dev:fan}
\end{figure}

\step{Locations}
Choose a large constant~$A$ depending on~$D$, then a large integer~$M$ depending on~$A$. Put
\begin{equation*}
 a_0=\lfloor n/(8Mk)\rfloor\,,\qquad a_j=\lfloor 2^{-j}a_0\rfloor\,.
\end{equation*}
Stop at the last~$J$ with~$a_J\ge s_0$, where~$s_0$ is a sufficiently large fixed integer. We have~$s_0\le a_J<2s_0$ and take~$c_1$ small enough that~$a_0\ge 2s_0$. Use the following cuts on the left and their reflections in the middle on the right,
\begin{equation*}
 b_j=Mk(a_j-a_J) \ \text{for the intervals}\,,
 \qquad b_j=Mk a_j \ \text{for a single pair}\,.
\end{equation*}
At~$b_j,n-b_j$ take the sites with transverse coordinates nearest
\begin{equation*}
 y_*+(i-k+1/2)A a_j^{2/3}\,,\qquad 0\le i<2k\,,
\end{equation*}
where~$y_*$ is the center of~$I$, or zero in the single-pair variant. In the interval case the extreme sites on both faces are in the prescribed intervals by taking~$c_0$ sufficiently small.

\step{Tubes}
Between~$b_{j+1}$ and~$b_j$ use~$Mk$ steps of length~$l=a_j-a_{j+1}$. Interpolate the displayed transverse coordinates linearly and round the heights. Do the same at the right end. On a given step the transverse displacement is at most
\begin{equation*}
 A a_j^{2/3}/M+1\le 4l^{2/3}\,.
\end{equation*}
Across the middle length~$n-2b_0$ take~$\lfloor(n-2b_0)/a_0\rfloor$ steps as equal as possible, keeping each transverse coordinate constant up to rounding. These lengths lie in~$[a_0,2a_0]$ and the number of steps is comparable to~$Mk$. Their transverse displacements are at most one.

Throughout a step of length~$l$, neighboring chords are separated vertically by at least~$A(l/2)^{2/3}-1$. Choose~$A$ large enough that their tubes are disjoint. Different steps share no edges because we omit the vertical edges on the end faces. Moreover a simple crossing visits each face at only one site, since every vertex on that face has degree one. Consequently the concatenations of simple minimizing crossings in the tubes are simple and vertex-disjoint.

\step{Cost}
On the two sides at level~$j<J$ there are~$4Mk^2$ short crossings in total. By~\eqref{dev:exp} and independence, the sum of the positive parts of their reduced costs exceeds~$C(j+1)k^2 a_j^{1/3}$ with probability at most~$\exp(-c C(j+1)k^2)$ for large~$C$. The same bound with~$j=0$ holds across the middle. Sum in~$j$, using
\begin{equation*}
 \sum_{j=0}^J(j+1)a_j^{1/3}\le C a_0^{1/3}\,.
\end{equation*}
By choosing the constants large enough the exceptional probability is at most~$e^{-c' k^2}$, even for~$k=1$. Outside this event at least~$k$ r
… [664 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:06:12</summary>

````text
<current_time_reminder>It is 2026-12-13 10:06:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:06:18*

````text
exec
await eval(load("b"))("grep -nE 'label{(b:product|.*assoc)|Harris|association|decreasing events' src/basic.tex; cat assemble.py")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

95:\subsection{Two product inequalities}\label{b:product}
97:We use positive association for increasing events and also for decreasing events, always with respect to the edge weights. For two increasing functions the statement follows for one coordinate by taking the expected product of the differences on two independent copies. Iterating conditional expectations gives the finite product statement. Approximation by conditional expectations on increasing finite sets of coordinates gives the countable case. In particular we may concatenate events of cheap connections at deterministic locations at a probability at least the product, even where the sets of edges overlap.
from pathlib import Path
import collections, sys, re, hashlib, json
from itertools import chain
src=Path('src')
out=Path('out')
layout=Path('layout').read_text().splitlines()
select=sys.argv[1:]
if not select:select=['all']
main='all' in select
parts=['00']
s=(src/'00.tex').read_text()+'\n'
spans={}
for row in layout:
    if row.startswith('# '):
        if main:s+='\n\\proofpart{'+row[2:]+'}\n'
        continue
    f=src/(row+'.tex')
    if not f.exists() or not (main or row in select or row=='bibliography'): continue
    parts.append(row)
    data=f.read_text()
    a=s.count('\n')+1
    s+=data+'\n'
    spans[row]=[a,a+data.count('\n')-1,hashlib.sha256(data.encode()).hexdigest()]
s+='\\end{document}\n'
name='planar' if main else 'test'
assert all(x in parts for x in select if x!='all')
dest=out/(name+'.tex')
dest.write_text(s)
(out/(name+'.json')).write_text(json.dumps(spans,indent=2))
labels=re.findall(r'\\label\{([^}]+)\}',s)
dup=[x for x,c in collections.Counter(labels).items() if c>1]
refs=set(re.findall(r'\\(?:ref|eqref|pageref|autoref)\{([^}]+)\}',s))
cit=set(chain.from_iterable(x.split(',') for x in re.findall(r'\\cite(?:\[[^\]]+\])?\{([^}]+)\}',s)))
bib=set(re.findall(r'\\bibitem\{([^}]+)\}',s))
if re.search(r'[\x00-\x08\x0b-\x1f]',s) or dup:print('invalid',dup);sys.exit(1)
print(name,'words',len(s.split()),'lines',s.count('\n'),'labels',len(labels))
for role,items in [('undefined',refs-set(labels)),('unused',set(labels)-refs),('unknown source',cit-bib),('unused source',bib-cit)]:
    if items:print(role,len(items),', '.join(sorted(items))[:800])

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:06:18</summary>

````text
<current_time_reminder>It is 2026-12-13 10:06:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:06:49*

````text
exec
await eval(load("tx"))("deviations",String.raw`
\subsection{The tails of passage time}

\begin{proof}[Proof of Theorem~\ref{th:tails}]
Take~$nt$ integral and put~$X=(T(0,z_n)-\mu(z_n))/n^{1/3}$. Thus the minimum reduced cost equals~$n^{1/3}X$.

\step{Fast passage}
For~$1\le k\le n$, Corollary~\ref{d:many} gives
\begin{equation*}
 \PP(X<-C k^{2/3})\le C e^{-c k}\,.
\end{equation*}
Since~$X\ge-C_0 n^{2/3}$ deterministically, taking~$k=\lfloor c_1 x^{3/2}\rfloor$ with~$c_1$ small gives~\eqref{main:fast}. We absorb bounded~$x$ into the prefactor, here and below.

Conversely, take~$k=\lceil C_1 x^{3/2}\rceil$ and divide the length into~$k$ pieces as equal as possible with anchors rounded on the chord. Require~\eqref{dev:neg} with~$H=1$ on each. For large~$C_1$ the gain exceeds~$x n^{1/3}$, and for~$x\le c_0 n^{2/3}$ with~$c_0$ small enough all lengths are sufficient. The probability is at least~$c^k$ by independence. This gives the first lower bound in~\eqref{main:lower}.

\step{Slow passage}
In the single-pair variant of Proposition~\ref{dev:fanprop} connect the origin to every prescribed site at~$b_J$ and each corresponding site at~$n-b_J$ to~$z_n$. These are deterministic connections of at most~$C k$ edges apiece. By~\eqref{b:pres} and a union bound the probability that any costs more than~$C'k(n/k)^{1/3}$ is at most~$C\exp(-c k(n/k)^{1/3})$. For bounded weights this exception is empty for large~$C'$. The linear subtractions on the connections are bounded in absolute value by~$C k$. Thus for~$1\le k\le c_1 n$,
\begin{equation}\label{dev:slow}
 \PP(X>C k^{2/3})\le e^{-c k^2}+C\exp\big(-c k^{2/3}n^{1/3}\big)\,.
\end{equation}
For~$x\le C_2 n^{2/3}$ take~$k=\lfloor c_2 x^{3/2}\rfloor$, with~$c_2$ small enough depending on~$C_2$. For~$x>C_2 n^{2/3}$ use a prescribed path, taking~$C_2$ so large that~\eqref{b:pres} gives the claimed bound, or that the event is empty for bounded weights. This proves~\eqref{main:slow} and the improvement for bounded weights.

\step{Delaying all crossings}
Again split the length into~$k$ pieces as equal as possible, now with~$l=\lfloor n/k\rfloor$ sufficiently large. By Lemma~\ref{k:positive} and Markov's inequality, for each piece and each specified interval of starting heights of length~$\delta W_l$,
\begin{equation*}
 \PP\big(\text{every walk from this interval to the next cut has }A(\pi)>c_3 l^{1/3}\big)
 \ge c_3\,.
\end{equation*}
The terminal height is arbitrary and walks can return behind the initial cut. At each starting cut cover the range~$|P|\le B k l^{2/3}$ by~$C_B k$ such intervals. All these events are increasing, so their intersection has probability at least~$e^{-C_B k^2}$. On it, any walk whose first visits to the intermediate cuts are in the indicated range has reduced cost above~$c_3 k l^{1/3}$. Use the actual endpoint for the last cut.

There is one more increasing event. Require the same total lower bound for all walks between the endpoints visiting any intermediate cut outside the indicated range. By~\eqref{d:amp} at length~$l$ and parameter~$C_4 k$, applied from the origin and backwards from the terminal point, this event has probability at least~$1/2$. Indeed split at the visit in question. The sum of the two lower bounds is at least~$(c B-C(C_4+1))k l^{1/3}$. Fix~$C_4$ large for the probability and then fix~$B$ large for this inequality. Positive association therefore gives
\begin{equation*}
 \PP(X>c_5 k^{2/3})\ge\tfrac12 e^{-C_B k^2}\,.
\end{equation*}
Take~$k=\lceil C_5 x^{3/2}\rceil$ with~$C_5$ large and then~$c_0$ small in the range of~\eqref{main:lower}.

Finally, suppose~$\nu([s,\infty))\ge e^{-Cs}$ for all sufficiently large~$s$. By~\eqref{main:fast} and the triangle inequality for~$\mu$, with probability at least~$1/2$ each neighbor~$v$ of zero has
\begin{equation*}
 T(v,z_n)\ge\mu(z_n)-C_6 x n^{1/3}\,.
\end{equation*}
Require also that the four weights incident to zero all exceed~$(C_6+1)x n^{1/3}$. By positive association these two conditions together have probability at least~$c\exp(-C x n^{1/3})$. Adding the first step of a geodesic gives the remaining assertion.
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

<details><summary>Context added by the Codex harness — 2026-12-13 10:06:49</summary>

````text
<current_time_reminder>It is 2026-12-13 10:06:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:07:54*

````text
exec
await eval(load("bf"))("notes/figures.md",`Fig dev:detour. Why does one fast crossing away from the straight line control every visit to the column even if paths wander backwards? Box time [i−δn,i+δn], P in [3x,5x] in units n^{2/3}, crosses at 4x. Good line blue. Forbidden vertical interval dashed, extra short piece in either time direction reaching it. y-axis labels x,3x,4x,5x. Upper and lower anchor positions. Scale nonisotropic, schematic only. 
`,">>")
await eval(load("tx"))("deviations",String.raw`
\subsection{Forcing a detour}

The cost of passing through a point at height~$x n^{2/3}$ above the middle of the chord is of order~$x^2 n^{1/3}$ above the tangent. To make such a detour attractive we will ask for a gain of this order on a short central crossing. The crossing must be short enough that a path which uses it cannot also return to the original line at the specified column. We compare the probabilities of these two events.

\begin{proof}[Proof of Theorem~\ref{th:wander}]
\step{Upper bound}
For~$x>C_0 n^{1/3}$ a path reaching the indicated distance has at least~$c x n^{2/3}$ edges. Use~\eqref{b:length} and~\eqref{b:pres}, taking~$C_0$ large. This gives probability at most~$C\exp(-c x n^{2/3})$ for such a geodesic.

For~$x\le C_0 n^{1/3}$ we may restrict to geodesics with at most~$M n$ edges, at cost~$C e^{-c n}$, by the same two estimates for large fixed~$M$. Put~$k=\eta x^3$ with~$\eta>0$ small, so that~$k\le n$, and assume~$k\ge1$. Apply~\eqref{d:amp} at length~$n/k$ with parameter~$k$ from both endpoints. Splitting at any visit with~$|P|\ge x n^{2/3}$ gives
\begin{equation*}
 A(\pi)\ge
 \big(c\eta^{1/3}-C_M\eta^{2/3}\big)x^2 n^{1/3}
\end{equation*}
except with probability~$C e^{-c k}$. Here either piece can have negative time displacement. Choose~$\eta$ small enough to leave a positive coefficient. By~\eqref{dev:round} and~\eqref{main:slow} this much excess for a geodesic has probability at most
\begin{equation*}
 C\exp\big(-c\min\{x^6,x^2 n^{1/3}\}\big)\le C e^{-c' x^3}\,.
\end{equation*}
Increasing the prefactor for bounded~$x$ proves~\eqref{main:wandu}.

\step{A short crossing}
Fix the column~$i$ as in the theorem. We treat positive displacements, with negative ones obtained by changing the sign of the transverse coordinate throughout. Put~$w=x n^{2/3}$, $q=x^2 n^{1/3}$. Take~$0<\delta<\alpha/4$, to be fixed below, and~$h=\lfloor\delta n\rfloor$. We may take~$n$ as large as necessary by decreasing~$c_\alpha$. Use the box
\begin{equation}\label{dev:box}
 B=\{v:|v_1-i|\le h\,,\quad 3w\le P(v)\le5w\}
\end{equation}
with vertical edges on the end faces omitted. Let~$a,b$ be the sites on the left and right faces with transverse coordinates nearest~$4w$.

There is a large~$H$ depending only on the law and~$\alpha$ such that both of the following events have probability at least~$9/10$.
\begin{enumerate}
\item Some connections from~$0$ to~$a$ and from~$b$ to~$z_n$ have total reduced cost at most~$Hq/3$.
\item Every walk from~$0$ to~$z_n$ avoiding the edges of~$B$ has reduced cost at least~$-Hq/3$.
\end{enumerate}
For the first, the sum of the reduced norms is bounded by~$C_\alpha w^2/n=C_\alpha q$ by~\eqref{main:shape}, since the time lengths are at least~$\alpha n/2$ and we may take~$c_\alpha$ small. Use~\eqref{main:slow} for the excess. For the second use~\eqref{main:fast} even for unrestricted paths.

\begin{figure}[tb]
\centering
\begin{tikzpicture}[x=1.05cm,y=.74cm,font=\small]
 \draw[trace] (-.15,0)--(12.4,0);
 \filldraw[fill=window,draw=guide] (4.65,3) rectangle (6.85,5);
 \draw[trace] (5.75,-.7)--(5.75,5.48) node[above] {column $i$};
 \draw[guide,thin] (4.65,3)--(4.65,-.3) (6.85,3)--(6.85,-.3);
 \draw[<->,>=Stealth] (4.65,-.4)--(6.85,-.4) node[midway,below] {$2h$};
 \draw[pathA] (0,0)--(1.05,.82)--(1.52,1.52)--(2,1.7)--(2.9,2.8)--(3.55,3.04)--(4.15,3.78)--(4.65,4);
 \draw[saving,line width=1.9pt] (4.65,4)--(4.94,3.83)--(5.45,4.31)--(5.87,4.11)--(6.42,4.21)--(6.85,4);
 \draw[pathA] (6.85,4)--(7.43,3.75)--(8.15,2.85)--(8.97,2.55)--(10.13,1.26)--(10.71,1.11)--(11.25,.42)--(12,0);
 \foreach \x/\y/\n/\pos in {0/0/0/below,4.65/4/a/above left,6.85/4/b/above right,12/0/z_n/below}
    \node[markpoint,label={\pos:$\n$}] at (\x,\y) {};
 \draw[pathB] (5.75,-.03)--(5.75,1);
 \draw[upperline,densely dashed,line width=.9pt] (5.75,1)--(5.34,1.67)--(5.53,2.28)--(5.17,3.37);
 \draw[<->,>=Stealth] (6.2,1)--(6.2,3) node[midway,right] {$2w$};
 \draw[trace] (5.75,1)--(6.4,1);
 \node at (5.18,4.67) {$B$};
 \node[left,upperline] at (5.59,.66) {$P\le w$};
 \draw[guide,thin] (6.85,5)--(10.7,5) (6.85,3)--(7.38,3);
 \node[anchor=west] at (10.72,5) {$5w$};
 \node[anchor=west] at (7.38,3) {$3w$};
\end{tikzpicture}
\caption{A cheap crossing inside~$B$ attracts every geodesic. A geodesic also visiting column~$i$ below height~$w$ in transverse coordinates would have to cover at least~$2w$ in the transverse direction over a time difference of at most~$h$. This applies in both orders of the visits.}\label{dev:detour}
\end{figure}

Let~$\mathcal E$ require a crossing from~$a$ to~$b$ using only the edges of~$B$ with reduced cost below~$-Hq$. We claim
\begin{equation}\label{dev:force}
 \PP(\mathcal E)\ge \exp(-C_H\delta^{-1/2}x^3)\,.
\end{equation}
Take~$k=\lceil C'_H\delta^{-1/2}x^3\rceil$ equal or nearly equal steps across the box and round on the reference line of transverse coordinate~$4w$. The savings from~\eqref{dev:neg} with constant one add up to at least~$c k^{2/3}(\delta n)^{1/3}>Hq$ for large~$C'_H$. The step lengths~$l$ satisfy~$l\asymp_H\delta^{3/2}n/x^3$ so~$D l^{2/3}\le C_H\delta n^{2/3}/x^2$. The tubes fit when~$\delta$ is small enough. All lengths are sufficient on taking~$c_\alpha$ small after~$\delta$. Independence gives~\eqref{dev:force}.

The first of the two connection events is decreasing, as is~$\mathcal E$. The second depends only on edges outside the specified set, hence is independent of~$\mathcal E$. Conditional on~$\mathcal E$ both therefore hold simultaneously with probabili
… [1668 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:07:54</summary>

````text
<current_time_reminder>It is 2026-12-13 10:07:54 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 10:07:59 UTC

The new section now covers both directions of the passage-time and wandering estimates. It also distinguishes a delay caused by a single unusually heavy edge from a delay spread across many routes. I’ll check the two new figures and the probability bounds before moving on to coalescence.

*Tool call — 2026-12-13 10:07:59*

````text
exec
await eval(load("build"))("intro deviations",500)
await eval(load("checkbk"))("deviations")
text(load("bv"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.5 seconds
Output:

test words 3769 lines 508 labels 30
undefined 10 a:control, b:length, b:pres, d:amp, d:many, g:compact, g:trial, j:third, k:crowd, k:positive
unused 12 dev:box, dev:level, dev:sec, dev:slow, dev:units, intro, main:bm, main:coll, main:proc, main:size, th:bm, th:coll
unused source 18 AB, ABG, ABI, AD, ADH, Ale, BGHH, BK, DCTT, DEP, Elb, HR, J, K86, Mar, RSZZ, vBK, zhang
LaTeX Warning: There were undefined references.
Output written on test.pdf (9 pages, 312222 bytes).
Pages:           9
File size:       312222 bytes

shape: 2 environments, 0 over word cap, 0 over reference cap, 0 over target
vocabulary: 0 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

async (pages=[1],width=910,name="test")=>{for(let p of pages){let r=await tools.exec_command({cmd:"pdftoppm -f "+p+" -l "+p+" -singlefile -scale-to-x "+width+" -scale-to-y -1 -png out/"+name+".pdf out/page",workdir:load("bdir")});if(r.exit_code)text(r);else image(await tools.view_image({path:load("bdir")+"/out/page.png"}))}}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:08:02</summary>

````text
<current_time_reminder>It is 2026-12-13 10:08:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:08:05*

````text
exec
await eval(load("b"))("grep 'newlabel{dev:' out/test.aux; wc -l ../../{crowding,microscopic}.tex; cat ../crowding-check.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\newlabel{dev:sec}{{2}{3}{Passage times and transverse wandering}{section.22}{}}
\newlabel{dev:units}{{2.1}{3}{Passage times and transverse wandering}{equation.23}{}}
\newlabel{dev:round}{{2.2}{3}{Passage times and transverse wandering}{equation.24}{}}
\newlabel{dev:tube}{{2.1}{3}{}{proposition.26}{}}
\newlabel{dev:exp}{{2.3}{3}{}{equation.27}{}}
\newlabel{dev:neg}{{2.4}{3}{}{equation.28}{}}
\newlabel{dev:fanprop}{{2.2}{4}{}{proposition.30}{}}
\newlabel{dev:level}{{2.5}{4}{}{equation.31}{}}
\newlabel{dev:fan}{{1}{5}{The left end of the construction in coordinates~$(v_1,P(v))$. Short connections from a common point are shown in gray. For an interval of starts, discard these connections and put the first cut at time zero. Between each pair of successive cuts subdivide the sloping segments into~$Mk$ pieces. Shading indicates the space available for the short crossings.\relax }{figure.caption.32}{}}
\newlabel{dev:slow}{{2.6}{6}{The tails of passage time}{equation.34}{}}
\newlabel{dev:box}{{2.7}{7}{Forcing a detour}{equation.36}{}}
\newlabel{dev:force}{{2.8}{7}{Forcing a detour}{equation.40}{}}
\newlabel{dev:detour}{{2}{8}{A cheap crossing inside~$B$ attracts every geodesic. A geodesic also visiting column~$i$ below height~$w$ in transverse coordinates would have to cover at least~$2w$ in the transverse direction over a time difference of at most~$h$. This applies in both orders of the visits.\relax }{figure.caption.39}{}}
  450 ../../crowding.tex
  409 ../../microscopic.tex
  859 total
05:07 initial review and 05:01 build of crowding v1. U uses regularity, intrinsic, profiles estimates, no Brownian hypothesis. Issues examined:
* δ cell positive free tilted minimum uses regularity 4.2 soft-start with both endpoints free, compares to strip by simultaneous d−T o(Q) over compact and tilted line lower coercivity even in free plane with arbitrary backtracking. The exponential transform with η|P|/W perturbation uses negative exponential moment and second positive. Smaller δ improves; comparison of lengths l,l+1 with common units repeats estimate with bounded changes.
* Ordered array cut heights: simple vertex-disjoint crossing prefixes from initial face before each first hit, order preserved in planar strip even with backtracking. Product of exponentials BK uses costs with deterministic displacement correction; integration rectangular indicators outside supremum as upper bound valid. Decreasing real weights via strict threshold, finite box monotone dyadic rounding, independent edges. l≈s/k large, W_s/W_l≤s/l. Partitions positive and negative weighted by t=1/sqrt(H), exponent scales sqrt(km), times m+1 ≤(c gamma^.5)km. Choose B large first, gamma then k0 and ε. 
* LP covering: arbitrary paths even cycles, nonnegative original costs, additive subtraction cancels cycles. Unit-capacity split vertices, recovery flows only simple, integrality at fixed throughput. Countable finite subgraphs exhaustion (for any random
… [1583 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:08:05</summary>

````text
<current_time_reminder>It is 2026-12-13 10:08:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:08:07*

````text
exec
await eval(load("bv"))([5,8],860)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:08:08</summary>

````text
<current_time_reminder>It is 2026-12-13 10:08:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:08:19*

````text
exec
await eval(load("te"))("deviations",s=>s.replace("at (5.59,.66)","at (4.52,.66)").replace("We now have, by~\\eqref{j:third},\n\\begin{equation}\\label{dev:units}\n Q_s\\asymp s^{1/3}\\,,\\qquad W_s\\asymp s^{2/3}\\,.\n\\end{equation}\nWe will use the powers themselves to measure distances and costs in this section.","We measure costs and transverse distances over length~$s$ in units of~$s^{1/3}$ and~$s^{2/3}$, respectively. By~\\eqref{j:third} these are comparable to~$Q_s$ and~$W_s$.").replace("by Lemma~\\ref{a:control} we","by Lemma~\\ref{a:control} we").replace(/\\subsection\{A family[\s\S]*?\\end\{proof\}/,p=>p.replaceAll(/\bA (a_|l |large constant|depending)/g,"R $1").replace("constant~$A$","constant~$R$").replaceAll("~$A$","~$R$").replace("~$A ","~$R ").replace("~$R(l/","~$R(l/").replace("~$A(l/","~$R(l/").replace("{R family","{A family")))
await eval(load("b"))("grep -n '\\b[AR]\\b' src/deviations.tex | head -21; sed -n '220,480p' ../../crowding.tex",4500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


Warning: truncated output (original token count: 7036)
Total output lines: 242

9:Consider cutting a trip of length~$n$ into~$k$ trips of length~$l=n/k$. A gain of order~$l^{1/3}$ on each produces a total gain of order~$k^{2/3}n^{1/3}$ at a probability cost exponential in~$k$. For the reverse deviation it is necessary to slow down many possible routes. We will fit~$k$ disjoint routes across the central part of the strip, at spacing of order~$l^{2/3}$. Now the number of short trips is of order~$k^2$. The two exponents~$3/2$ and~$3$ come from expressing~$k$ and~$k^2$ in terms of~$x=k^{2/3}$.
51:\subsection{A family of separated routes}
86:   node[midway,right] {$R a_0^{2/3}$};
95:Choose a large constant~$R$ depending on~$D$, then a large integer~$M$ depending on~$R$. Put
106: y_*+(i-k+1/2)R a_j^{2/3}\,,\qquad 0\le i<2k\,,
113: R a_j^{2/3}/M+1\le 4l^{2/3}\,.
117:Throughout a step of length~$l$, neighboring chords are separated vertically by at least~$R(l/2)^{2/3}-1$. Choose~$R$ large enough that their tubes are disjoint. Different steps share no edges because we omit the vertical edges on the end faces. Moreover a simple crossing visits each face at only one site, since every vertex on that face has degree one. Consequently the concatenations of simple minimizing crossings in the tubes are simple and vertex-disjoint.
153: \PP\big(\text{every walk from this interval to the next cut has }A(\pi)>c_3 l^{1/3}\big)
181: A(\pi)\ge
190:\step{A short crossing}
227:\caption{A cheap crossing inside~$B$ attracts every geodesic. A geodesic also visiting column~$i$ below height~$w$ in transverse coordinates would have to cover at least~$2w$ in the transverse direction over a time difference of at most~$h$. This applies in both orders of the visits.}\label{dev:detour}
 f(\rho)=\exp\left(-\lambda\left(\frac{A(\rho)}{Q_l}
                     -\eta\frac{|P(z)|}{W_l}\right)\right).
\]
The product over the~$km$ actual pieces is at least
\begin{equation}\label{price}
 \exp\left(-\lambda\frac{\sum_i A(\pi_i)}{Q_l}
                 +\lambda\eta\delta(V(h)-km)\right)
\end{equation}
because~$|P(z)|/W_l\ge\delta(|h_{ij}-h_{i,j-1}|-1)$ for that piece.


For the fixed array consider all families of edge-disjoint pieces with the specified initial cells and prescribed column increments, allowing arbitrary terminal heights and full-plane paths. The expectation of the supremum of their products of~$f$ is at most~$e^{-b_0 km}$. To check this, write a product of positive numbers as the integral over~$(0,\infty)^{km}$ of the indicator that all numbers exceed their respective integration variables. Moving the supremum inside bounds the result from above. Each exceedance for a piece is certified by its path edges and is decreasing in the weights. The van den Berg--Kesten inequality~\cite{BK,cor} for disjoint occurrence bounds the joint probability by the product of the single-piece probabilities. One may first work with bounded paths in
… [15152 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:08:19</summary>

````text
<current_time_reminder>It is 2026-12-13 10:08:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:08:23*

````text
exec
await eval(load("b"))("sed -n '30,118p;295,398p' ../../crowding.tex; sed -n '122,185p' src/crossings.tex; grep -B3 -A9 'label{s:fail}' src/separate.tex; grep -nE 'secondary|lexicographic' src/*.tex | head -15",5470)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 7248)
Total output lines: 254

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
Under~\eqref{U} there are~$c,\epsilon>0$ and an integer~$k_0$ such that the following holds for integers~$k_0\le k\le\epsilon s$. Let~$I$ be an arbitrary specified in
… [19031 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:08:23</summary>

````text
<current_time_reminder>It is 2026-12-13 10:08:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:08:26*

````text
exec
await eval(load("b"))("sed -n '348,392p' ../../crowding.tex; grep -B4 -A5 'label{s:fail}' src/*.tex; grep -B4 -A5 'label{k:mass}' src/crossings.tex; grep -nE 'label\\{g:' src/profiles.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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
 |b_1|\le\alpha n/32,\q
… [6228 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:08:26</summary>

````text
<current_time_reminder>It is 2026-12-13 10:08:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:08:36*

````text
exec
await eval(load("b"))("sed -n '393,409p' ../../crowding.tex; sed -n '89,139p' src/profiles.tex; head -95 src/contact.tex; head -46 src/basic.tex",3700)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4415)
Total output lines: 209


By monotonicity the number of changes on this interval of consecutive integer starts is one less than the number of different heights. The indicators of change have identical expectations by vertical stationarity. Therefore
\[
  \PP(Y_s(0)\ne Y_s(1))\le C/W_s.
\]
Use the union bound for shifts by~$r$. If~$N/2<s<N$, equality at~$\lfloor N/2\rfloor$ implies equality at~$s$, and the scales are comparable by~\eqref{growth}. This proves the upper bound in~\eqref{coalfree}.

For the lower bound first take~$s\le N/2$ or~$s=N$. By~\eqref{root}, for any~$r\ge C_1 W_s$ the probability of distinct hits is at least~$1/2$, for large fixed~$C_1$. For smaller~$r$ use the union bound for failures of equality along~$\lceil C_1 W_s/r\rceil$ successive shifts by~$r$. More precisely, for~$k=\lceil C_1 W_s/r\rceil$,
\[
  1/2\le\PP(Y_s(0)\ne Y_s(kr))
          \le k\,\PP(Y_s(0)\ne Y_s(r)).
\]
For~$N/2<s<N$ distinct final endpoints imply distinct first hits, and~$W_N\asymp W_s$. This proves~\eqref{coalfree}.

\subsection{Both endpoints shifted}

We use a deterministic fact about the strip. Take two selected geodesics with starts in nondecreasing order on the initial face and ends in nondecreasing order on the other. If both go through~$v$, then every selected geodesic between intermediate starts and intermediate ends goes through~$v$.

For~$|p|<\mv$ write
\begin{equation}\label{g:dual}
 h(p)=\min_{t\in\R}(g(t)-pt)\,,\qquad g'(t_p)=p\,,\qquad h'(p)=-t_p\,.
\end{equation}
Strict convexity and differentiability of~$g$ give a continuous inverse~$p\mapsto t_p$ and the derivative formula by testing the minimum at the two neighboring minimizers. As before~$t=t_p$. We consider a minimizing path from zero for~$F_{N,p}(0)$ in the strip, or a geodesic from zero to~$(N,[Nt])$ in the strip or in the full plane. In the fixed endpoint strip problem take~$N\ge2$. The slope interval is fixed and bounded.

\begin{proposition}\label{g:root}
Uniformly in~$N$ and~$1\le s\le N$, for~$B\ge1$,
\begin{equation}\label{g:hits}
 \PP\left(
 \begin{array}{c}
 \text{some such path visits a site }z\text{ with}\\
 s\le z_1\le\min(2s,N)\,,\quad |P(z)|>B W_s
 \end{array}\right)\le C e^{-c B^\omega}\,.
\end{equation}
All visits are included. Also
\begin{equation}\label{g:flat}
 \PP\big(|F_{N,p}(0)-Nh(p)|>B Q_N\big)\le C e^{-c B^\omega}\,.
\end{equation}
\end{proposition}

\begin{proof}
The reduced cost to the free endpoint is~$X_N$. For~$N\ge2$ its upper tail follows by using the rounded central endpoint in~\eqref{g:compact}, and the lower tail follows from Corollary~\ref{d:many}. This proves~\eqref{g:flat}. At~$N=1$ the tilted cost is the single horizontal weight.

\step{Fixed angular tolerance}
For any~$\delta>0$ the probability of a visit with~$|z|\ge r$ and angle to~$(1,t)$ greater than~$\delta$ is at most~$C_\delta e^{-c_\delta r^\omega}$. Indeed the paths have length at m
… [11950 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:08:36</summary>

````text
<current_time_reminder>It is 2026-12-13 10:08:36 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:08:55</summary>

**Comparing short-strip paths**

</details>

*Tool call — 2026-12-13 10:08:55*

````text
exec
await eval(load("b"))("sed -n '135,260p' src/stability.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3882)
Total output lines: 126

 1\le R\le C M\,,\qquad R Q_s=Q^2/(10H Q_s)\ge C_1 H Q\,,
\end{equation*}
where~$C_1$ can exceed the constant in Lemma~\ref{a:control}, since~$Q/Q_s\ge c M^\rho$. The first path has a crossing from the last visit to the left column before its first visit to the right column, up to that first visit. This crossing meets the cost and location bounds of the local comparison. The other path avoids the entire box, including its outer half.

Let~$Z$ be the infimum of priced values among paths avoiding the internal edges of this box. It is determined outside the box and~$U\le Z\le U+\lambda Q$ in the case under consideration. If the avoiding family is empty we can set~$Z$ to zero. Apply Proposition~\ref{a:compare} with~$m=\lceil H^{D_1}\rceil$, where~$D_1$ is fixed large enough for~$R\le m^\gamma$ and for the error summed over bands and centers to be below~$H^{-d_1}$. Take~$L$ sufficiently large for~$s\ge C_0 m$ and~$\lambda Q\le Q_s/(20\sqrt m)$, by~\eqref{w:growth}. The comparison with~$d_0=Q_s/(20\sqrt m)$ is uniform given everything outside the box. Conditioning back on~$\mathcal G$ and summing proves the lemma.
\end{proof}

\begin{proof}[Proof of~\eqref{a:diam}]
For~\eqref{a:problem} use the region strictly between~$un/2$ and~$(1+v)n/2$ in place of the middle half in Lemma~\ref{a:separate}. As in the proof of~\eqref{a:small}, outside probability~$C_D e^{-c_D H^\omega}$, all paths in~$\mathcal P_\epsilon$ satisfy~\eqref{a:basic} for large~$H$. Indeed a fixed pair minimizing~$f$ has a crossing with reduced cost at most~$(H-1)Q$ with that exception. Set~$H=(\epsilon+n^{-1})^{-1/(2L)}$ and use Lemmas~\ref{a:control} and~\ref{a:separate}. Bounded~$H$ require only an increase of the constant.
\end{proof}

\subsection{All endpoint pairs at once}\label{a:all}

We now work in the strip. For fixed~$D\ge1$ let~$\mathcal Y_n(D,\lambda)$ be the set of heights at the middle column~$\lfloor n/2\rfloor$ of paths with endpoints in the windows~$|P|\le D W$ on the faces, whose cost exceeds the strip minimum \emph{for their own endpoints} by at most~$\lambda Q$. Include all visits to the column. We need a covering number independent of how fine the cover is, in a limit of small slack and large length.

\begin{lemma}\label{a:net}
For every~$\delta>0$ there is an integer~$K_0=K_0(D,\delta)$ such that for every~$r>0$, all sufficiently large~$n$ and sufficiently small~$\lambda\ge0$, with probability at least~$1-\delta$, the set~$\mathcal Y_n(D,\lambda)$ is covered by~$K_0$ intervals of length~$r W$.
\end{lemma}

\begin{figure}[tb]
\centering
\begin{tikzpicture}[x=1.03cm,y=.94cm,font=\small]
 \foreach \a/\b in {1.5/2.4,9.6/10.5}{
  \fill[window] (\a,-1.45) rectangle (\b,1.45);
  \draw[trace] (\a,-1.45)--(\a,1.45) (\b,-1.45)--(\b,1.45);}
 \draw[guide] (0,-1.45)--(0,1.45) (12,-1.45)--(12,1.45);
 \draw[guide,densely dotted] (6,-1.45)--(6,1.45);
 \draw
… [12349 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:08:55</summary>

````text
<current_time_reminder>It is 2026-12-13 10:08:55 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:09:20</summary>

**Using full-plane comparisons**

**Choosing M for endpoints**

</details>

*Tool call — 2026-12-13 10:09:21*

````text
exec
await eval(load("b"))("cat SPINE.md; sed -n '101,141p' src/stability.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13. PROVISIONAL main results and dependencies. Baseline in BRIEF. User asked for original proposed proof(s) and own review. No formal certification. Basic symbols in NOTATION. Use chronology only when essential. Extra steps flagged checks. 
Public theorem A. Under (U) no shape hypotheses, g∈C^{2,γ} on bounded charts with g'' bounded above and below by positive constants there, limit ball positive Hölder curvature by homogeneity. For every z≠0, sd T(0,z)≈ |z|^{1/3}, mean excess ET−μ≈|z|^{1/3} (check bounded lengths strict mean), all fixed centered absolute moments ≈ corresponding power. Power tails C x² Q at early stage, sharp at end. 
B. Passage tail D=T(0,z)−μ(z), R=|z|≥C, q=R^1/3. For 1≤x≤c R^2/3, fast prob lower e^−C x^1.5, upper Ce^−c x^1.5, slow lower e^−C x³, upper Ce^−c min(x³,x q); all x≥1 upper. Bounded weights cubic upper, for exponential lower tail of weight at infinity, matching min lower. Check ../review/tails.md. 
C. |t|≤1, [nt], all minimizing paths for transversal tail and even visits by backtracking; up to x≤c n^1/3, slow event all geodesics on chosen side at every visit to prescribed αn≤i≤(1−α)n column has prob ≥e^−C x^3, some visit anywhere far ≤C e^−c x³; beyond full range upper e^−c min(x³,x n^2/3). Selected via common secondary heights for midpoint & coalescence. 
D. Exact conditional collisions for first hits averaging a bulk interval and global sum, order n^2/3, any measurable simple geodesic selection. Conditioning on all edges both endpoints x≤i, additional randomness independent of conditioning. Fixed midpoint vertex upper order n^-2/3 for visits + first, lower for supremum, selected as above. Coalescence both versions and half-plane limits / column intensity. Crowding and small intervals and uniform path stability. State as one idea per separate prop/theorem near use. 
E. Brownian consequences NEW on basis of (R) + A and rootloc. Uniform over slopes, positive Hölder σ. Two endpoint limiting field on compact sets when w→∞, N/w^{3/2}→∞ subtract p(j−i), divide √w, independent Brownian sum independent of any subsequential normalized central limit. Tilted half-plane increments L¹ coupling and BM. ../review/brownian.md. Does not identify global one-point law.
Side. Outside U weight 1 or 2 with positive atom above oriented threshold: order one sd along diagonal. W (p0<pc, exponential) plus local G, strict g(t0)>m(1+|t0|), use local proof as in ../review/localG.md. Include original aperture, lattice, Peano estimates; D=√majorant. If δ=1, lower with no Peano. Equality diagonal critical conditional upper. Qualitative useful+E Y<∞ shape by reduction to ABG, separate. 
Principal deductions:
I. A follows from intrinsic sd≍Q, nonrandom ≥cQ (flat), doubling + response (R) → expected Gaussian minima with common κ → h concave second differences smooth approximation + Taylor → C²,γ, norm uniform → Q~n^1/3. Explain first with no shape. B,C,D,E all use subchains as indicated. State f
… [8504 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:09:21</summary>

````text
<current_time_reminder>It is 2026-12-13 10:09:21 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 10:09:32 UTC

I’m checking whether the coalescence argument can say more about infinite paths. The current proof gives subsequential limits in a half-plane. The stronger question is whether, in a fixed direction, finite geodesics eventually agree on each initial segment. I’ll keep that claim separate until I’ve checked the effects of ties and backtracking.

*Tool call — 2026-12-13 10:09:34*

````text
exec
await eval(load("b"))("wc -m src/*.tex | tail; cat ../review/brownian.md",2400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

 14522 src/rate.tex
 14382 src/response.tex
 19940 src/separate.tex
 18365 src/smoothing.tex
 29914 src/stability.tex
 14020 src/trials.tex
 11754 src/upper.tex
  8407 src/windows.tex
 11125 src/zero.tex
575627 total
2026-12-13 08:07. New section after curvature; actually obtain the Brownian approximation as a theorem from Propositions 4.2 + Lemma 3.1 Response at ordinary horizon S=mL with m∈[M,2M). Normalize n=k^20,Q=Q_n,W=Q²~n^2/3 after curvature, p=g'(t). 
1. Variance parameter. Let κ=κ_{n,t} after (R), bounded between c,C by pressure at 0. For every m, q on inward side or equal p, use Gaussian replacement for two prices u=0,v=0 at - or +[W] and 0, plus ordinary profile approximation (join). For centered diff, E|F_{S,q}(w)-F_{S,q}(0)|=2 sqrt(κ w/π)+O(n^-β Q) at that and all w~W. Coupling horizons for nearby n=k^20 windows: S divisible by two L impossible! Use ordinary profiles at different horizons via tilt sandwich at common earlier r using monge, below. Thus compare κ_{n,t} also with limit D(t) using same underlying sequence of tilt p. Uniform dyadic ratios give convergence at rate. Lipschitz comparison in p at same horizon: for q≥p, G_{N,q}(j)-G_{N,q}(i) ≤ G_{N,p}(j)-G_{N,p}(i), i<j, G_{N,p}=F_{N,p}−p·. By Monge optimal terminal q(i) high relative p(j) gives interchange; otherwise directly compare own endpoints to optimize with other's slope to bound G_q(j)-G_p(j)≤−(q−p)y_{p,j}≤−(q−p)y_{q,i}≤G_q(i)-G_p(i). E gap exact (q-p)(j-i) via stationarity. Hence |E|F_{S,p}(w)-F_{S,p}(0)|−E|F_{S,q}(w)-F_{S,q}(0)||≤2|q-p|w. Choose n depending |p−q| balancing n^−β and √W |p−q| giving Hölder continuous variance parameter D(t)=2 lim κ_{n,t}. 
2. Coupled horizon comparison. Fix S large, |t|≤1, w≤c S^{2/3}. Compare G^±=G_{S,p±δ}, δ=S^-1/3 log^D S, bracketing G_N at larger horizon N≥2S or pinned strip point to (N,y), |y−Nt|≤D1 N^2/3. Use common field for both strips. First hits of N paths at S satisfy rootloc lemma for tilted. Same proof holds for fixed endpoint (at final known, any central slope shift absorbed into A) via comparing minimizing prefixes to strip distances. Thus uniformly for |i|≤w every long first hit lies between both deterministic outer lines tS±cδ S with prob ≥1−C_A S^−A for D large enough. Same for short hits of p±δ tilted on other side. Uniform curvature gives |t_{p±δ}−t|≥cδ on larger chart |t|≤5/4. Use this simultaneously for all |i|≤w by union, or use order in each. For i<j in this interval, first-hit crossings in [0,S] give by swapping prefixes including at common site 
 G^+(j)−G^+(i) ≤ G_N(j)−G_N(i) ≤ G^−(j)−G^−(i).
Planarity forces since start i < j and short terminal high vs long lower; slopes of endpoint data irrelevant. Prefix up to first visit valid within shorter strip with omitted boundary, no restriction on later continuation. G_{S,p} obeys same sandwich by monotonicity in p. Therefore expected maximum absolute difference in increments across these windows (for same p adjustment
… [6031 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:09:34</summary>

````text
<current_time_reminder>It is 2026-12-13 10:09:34 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:10:00</summary>

**Estimating edge flux**

**Bounding bad-start returns**

**Decoupling last-exit displacement**

</details>

*Tool call — 2026-12-13 10:10:00*

````text
exec
await eval(load("b"))("ls notes; head -25 ../review/local.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

contact.md
count.md
fan.md
figures.md
first-main.sha256
geometry.md
intrinsic.md
movement.md
orig.tsv
pressure.md
start.md
upper.md
2026-12-13 own second pass. Frozen Exchange v1 and its references as listed in scope.md. Summaries complement the detailed authoring checks/<name>-check.md. 
- Channels §2 local connections inside tubes use |W/K|≤2w and the proof of Layers A allowing the cost budget to be polynomial in Z. Single menu estimates transfer event by exp(C H_i^2) at each strength. f_l arbitrary selects finitely many modified boxes (centers only), test over all. §3-4 account for visiting same slot very many times with m=-1. Error per run negligible relative Q_r and switching forced loss arbitrarily large, so applies to arbitrary walks and endpoints. Write S_alpha explicitly if using different durations. 
- Portal 2.1 layers repair lengths L≥l^.9, # repairs l/L L^1/64=o(Q_l) by Q≥l^.25. Fold stopping in Lemma 2.2 uses Reg Lemma 3.2 and Prop 3.1 applies for bounded unit time ±1 with threshold a=D1^.8, cost overshoot ≤C/Q_s; either ±spatial exit or backward or negative, bad is decreasing using endpoint restriction only, successive BK uses disjoint witness edges of simple path, ∑ over ≤C D1 next cells while positive exits lose 10a, b≤(j+v k)/100 gives g≥.49j−.51vk−O(1). Replace span_P(π) upper by endpoint as noted in errata.md. h-increment selection F(a−γ)²≤e^-ck F(a) via −logF increments ≤ck/2 and lower bound ck. Conditional failure 2 disjoint BK. Outside capacity argument works even reentry by listing P0 visits; Hmax bound pays −(j+1)Hmax plus 8Hmax per marked excursion. Item2 ensures every pair meets in Qz. Distinguishes at most O(1) candidate z by F_z, changes at w preserve old raw E at larger tolerance due monotone. Conditional moment induction test includes earlier G for larger tolerance at nonoverlap. 
- Crowding §§2–4 Lem2.1 Laplace constant via Reg Lem4.2 soft positive mean + free-strip repair for small initial δW, perturbed minimizer location bounded mean via uniform neg tail. Vertex-disjoint paths induce ordered cuts by planarity first hits, backtracking earlier allowed, BK on exponentials via volume rectangle sup trick, sum h arrays via partitions entropy exp(Cm√(km)) vs exp(−c km) if m=γ k small γ after δ,B; unbounded variation pays ρη increments. LP split vertex capacity 1, nonintegral arcs contain undirected cycle, choose perturb sign to decrease, remove directed cycles cost nonnegative, yields fractional cover mass exp moments for fixed H. §§5–6 early and late chosen last exit before first vs absolute last exit, hence ALL visits in slab ordered. Translation two dimensional distinct vertices counts. Fixed face omitted degree 1 ensures first hit prefix admissible. Coalescence upper tilted monotone with distinct hits certified by disjoint prefixes even if crossing earlier after first hit on one side. Fixed endpoints interval property uses crossed assignments via planar reversal inequa
… [7013 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:10:00</summary>

````text
<current_time_reminder>It is 2026-12-13 10:10:00 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:10:22</summary>

**Simplifying random-D bootstrapping**

</details>

*Tool call — 2026-12-13 10:11:29*

````text
exec
await eval(load("bf"))("notes/rays.md",`10:10 UTC. NEW sharp coalescence of infinite lex-selected rays for every deterministic direction (one direction at a time), full or half-plane, no subsequence or continuous law required. 
Definitions first hit of x=s along t-directed . Lex-selected = every finite segment minimizes (primary,secondary) lex, secondary iid U[1,2], consistent. Existence/uniqueness for selected rays a.s. under U, no claim over all t simultaneously or uniqueness primary if atoms. Any finite selected geodesics converging to t at infinity converge locally to unique ray. All t-rays (primary) from same start or any two starts intersect infinitely often (unoriented edge) by near-tie. 
New proof plan. Stabilization lemma: For large r, M=r², all selected geodesics in plane or half-plane from fixed x=0 to endpoints (M,y) in |P|≤M^{2/3} log^C M, and tilted paths in strip length M to free terminal if inside, have identical prefixes past column r/3 with prob 1−O(r^−c). Each hitting point u at column r within H=r^b window (b small) by uniform direction bound, cost to u small. Prices D_{M-r}(u,y) in independent right strip, tangent reduced. Monge expected fluctuation via p±δ tilted on same [r,M], δ=M^−1/3 log^D M. All such y and |u|≤H W_r bracketed by extreme tilted endpoints with overwhelming probability by g:hits at extreme starts only or all polynomial (tilt t'=t_{p±δ}=t±Θ(δ)); p fixed. For G_{N,q}(u)=F_{N,q}(u)−qu, difference nonincreasing in q; expected drop exactly 2δ(u_2−u_1) by stationarity. Hence variation over u of D_{M−r}(u,y)−G_{M−r,p}(u) ≤O_{w.h.p.}(r^{−c} Q_r) UNIFORM y by Markov, both ±. Actual suffix unrestricted or backtracking free lower T≥D−polylog uniformly over polynomial pairs by g:strip. Prefix to u thus near minimizer for *one* independent price on first r-strip (p), or full plane for whole prefix (endpoint x=0 and u) if paths in plane. Critical conditioning: full plane problem can instead restrict x≤r with vertical on r omitted (all first hit prefixes are valid); paths in plane can compare to actual full-plane minimum if f random in G (outside middle) by a:separate and completion), or use restricted problem a:main by direct proof on this graph. Even if u of comparison optimal beyond cap r bounds, restrict all endpoints to H W_r, no loss; only need a:main for near paths satisfying a:basic at H0≫H^p via g:above. See a:separate conditional with H0=r^b' small n≥H0^L and independent middle, a:twin yields common edge r/3..2r/3 for every pair near. Since endpoints share start and selected prefix, this forces identical prefix (orientation lex uniqueness). For full-plane or half-plane can also compare common near prices for different fixed starts (points with bounded coords); simpler same x=0 proves uniqueness at each full/half boundary start. 
All infinite geodesics of direction t inside M-window for all dyadic M=r² large, same for all finite paths to endpoints (N,y') with |P|≤N M^−1/3 for N≥M. Need no union over infinitely many endpoints. Obtain simultaneously at all lengths ≥r: test every point in dyadic annuli ∼l for upper sharp tails T≤μ+C l^1/3 log^C l on compact slopes, D similarly; competitors for any prefix to first hit height in strip exact D above. Lower for all pairs at distance ≤Cl by union on b:bounds or main:fast, ≥μ−l^1/3 log^C. For geodesic direction t, compare y_l first hit to y_{l'} with l'∈[2l,4l] and y_l'/l'~t by induction backwards. If y_l huge, path cost to y_l' ≤C l by competitor, excludes via b:length (all events eventually). Thus y_l/l bounded. Norm convexity gap ≥c l (y_l/l−y_l'/l')² by C² lower. Therefore |difference|≤Cl^-1/3 log^C l, sum dyadic. Can start at M or r, finite endpoint N∈[M,2M) without 2 ratio use chord gap against support of endpoint slope directly ≥cl*diff² for all N/l∈[1,4], no time restriction. Infinite t-ray anchors limit. Half-plane x≥0 cannot revisit 0 except start. Finite comparison with strip to endpoints, unrestricted, half. For a full-plane prefix actual T, use free comparator to y' valid. Half-plane first hit prefix to u geodesic is strip, continuation to (M,y) in half-plane first hit prefix, compare to concatenation valid. Tilted finite paths terminal in window by g:hits if M actual horizon; for all N→∞ simultaneous g:hits at terminal along any fixed start by BC. 
Hence probability true for all dyadic large r summable. Get local convergence to unique lex ray for all starts a.s. by diagonal common prefixes; existence use finite endpoints t, direction by bound on all visits or g:hits via open events + no trapping in x≤0 (in plane use angle estimate g:root). Half-plane tilted first hits coalescence P(Y_s(i)≠Y_s(i+r))≍min(1,r/W_s) now via convergence. Also gradient Busemann from actual rays.
Sharp full-plane first hits! Last exit at x=L of full ray agrees with half-plane selected ray from that vertex, by uniqueness. Need L random control, decouple. For starts 0,e_2 and s big, if different first hits, choose dyadic R giving last failure at local angle/length tests centered at each start (s:fail or simpler: b:ordinary + length in deterministic ball) BEFORE which radius random, independent of right half-plane x≥C_0R. Outside all failures at larger radii force all visits to rays at x=C_0R have |y|≤C_1R, prior path length O(R), so last exit there before first hit s if R≤c s. Can prove uniform deterministic cone directly via local tests: for each radius l≥2R, ray's successive first hits of radii ~l compare directions via μ curvature and norm approximation at all pairs in C l, ensure any visit y near radius l precedes first radius B l (or next one after) and any visit later in such range with deviation fixed small via telescoping first subsequent hits to doubled radii, dyadic sum of angular errors. Need bound on length up to visits via tests no long path to vertex in B_l. All tests at scale l require only weights in B(0,C_* l) (and B(e2,...)), failure prob Ce^-cl^ω. For base term R0 choose fixed if no failure. For last R
… [730 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:11:29</summary>

````text
<current_time_reminder>It is 2026-12-13 10:11:29 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:11:40</summary>

**Developing endpoint argument**

</details>

#### Astra — 2026-12-13 10:11:42 UTC

I found a way to handle backtracking without losing a logarithmic factor in the coalescence bound. The idea is to move the cut past the last scale where a path could have turned far back, then use the independent field beyond that cut. I’ll check the independence step for both finite paths and rays.

*Tool call — 2026-12-13 10:11:43*

````text
exec
await eval(load("b"))("sed -n '29,95p' src/orient.tex; grep -nE 'label\\{[^}]*(mono|comp|price)' src/basic.tex; cat ../review/errata.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\subsection{Local estimates in a strip}\label{s:tests}

Consider the ordinary strip of length~$n$. For large dyadic~$r$, a vertex~$x$, and~$r^{-1/10}\le\delta\le\delta_0$ with~$\delta_0$ small, we use the following tests within the square~$B(x,r)$.
\begin{enumerate}
\item Every pair~$u,v$ has~$d(u,v)\ge\mu(v-u)-C\delta r$ and a prescribed connection of length at most~$C(|v-u|+1)$ and cost at most~$C(|v-u|+\delta r)$.
\item If~$n\ge10\delta r$, every such pair has~$d(u,v)\le\mu(v-u)+C\delta r$.
\end{enumerate}
Include also the tests of~\eqref{c:coarse}. These requirements can be imposed on a local event determined within~$B(x,C_*r)$ with failure probability at most
\begin{equation}\label{s:fail}
 C\exp(-c_1\delta^4 r)\,.
\end{equation}
For the lower bound use~\eqref{b:tail}, testing in the enlarged square and excluding low-cost paths to its boundary by~\eqref{b:length}. Use~\eqref{b:pres} for prescribed connections. For the upper bound in the second assertion, use the construction for~\eqref{d:rare}. Move endpoints inward by at most~$2\delta r+2$ to have distance at least~$\delta r$ from both faces. Cut the chord into at most~$C/\delta$ steps of length at most~$c_2\delta r$ and round the vertices. Require paths for these steps inside the strip and the enlarged square, with errors at most~$\delta^2 r$. Their existence follows with the stated probability from Proposition~\ref{b:ordinary} and~\eqref{b:length} for~$c_2$ small and then~$\delta_0$ small. The bound~\eqref{s:fail} absorbs the polynomial union bounds. Add the prescribed short connections and the~$O(1/\delta)$ norm rounding cost. For the full plane the analogous two-sided test holds without the condition on~$n$.

One immediate consequence concerns the cost of confinement at a fixed pair of endpoints. It will save us from having to impose a strip constraint on short connections near the ends of a crossing.

\begin{lemma}\label{s:strip}
Uniformly for pairs on opposite faces satisfying~$|g'((j-i)/n)|\le\mv-\kappa$, with overwhelming probability
\begin{equation}\label{s:stripbd}
 0\le D_n(i,j)-T(s_i,z_j)\le C(\log n)^C\,.
\end{equation}
\end{lemma}

\begin{proof}
Impose the full-plane tests at each endpoint above all radii~$(\log n)^D$ with~$\delta=r^{-1/10}$, $D$ sufficiently large. With overwhelming probability the geodesic lies within~$C n$ of both endpoints by~\eqref{b:length} and~\eqref{b:pres}. For a displacement from an endpoint of length~$r$ between the cutoff and~$n/3$, use successive displacements of doubled length up to rounding until reaching at least~$n/3$. They exist since the path reaches the other endpoint. Compare displacements at comparable radii by~\eqref{s:angle}, orienting each toward the final end. At lengths of order~$n$ compare to the full chord by its triangle with the two portions of the geodesic. The errors in the supporting vectors sum to~$O(r^{-1/50})$. By~\eqref{s:forward} all such displacements have positive first co
… [4700 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:11:43</summary>

````text
<current_time_reminder>It is 2026-12-13 10:11:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:12:08</summary>

**Preparing the extension proof**

**Checking finite lex selection**

**Proving full-plane existence**

</details>

*Tool call — 2026-12-13 10:12:40*

````text
exec
await eval(load("bf"))("notes/rays.md",`10:12. New simplification. For full rays can use last exit and half-ray stabilization instead of a separate proof with a:separate for plane. All finite paths from a fixed interior start to direction t, or fixed t-rays, must eventually have last exit at a fixed finite x=L in finite range and never return. Use local tests s:fail in whole plane at that start, δ=l^-1/10, impose for all l>R, ensures at any visit x=L with L=(C_*+4)R direction within constant of t by doubling along any such paths + first direction, no need length (see below). Prefix length/extent before this visit ≤C R by cost comparison at radius L and lower from test at any larger dyadic radius. At exit, remaining suffix restricted to half-plane, a selected minimizing path there to endpoint sequence (even if terminal N is not first visit), or t-ray. All possible half-plane starts at x=L finite, rays coalesce at one common vertex. Half-plane stabilization then every sufficiently far t-end path passes through this vertex. Prefix selected unique, coalescence arbitrary starts. Even easier: stabilization lemma at r,M works directly for plane via a:separate with end prices from external [r,M]; gives also ALL primary t-geodesics from same start (every pair with incl distinct t endpoints) must intersect in middle band. 
New sharp finite paired coalescence: L_i lists in central fixed αN..(1−α)N for (0,i)→(N,i+[Nt]). Strip proof gives uniform stronger all pairs between integer shifts i,j ∈[0,r] independently desiring same central list, failure ≤C min(1,r/W_N) via ordered endpoints + wider slab [α/2,...] list of diagonal extremes + no long return ensures same order (and no visits before/after). In full-plane translate cuts L near left, N−L near right with L=ceil((C_*+4)R), local radius tests at BOTH endpoints centered at (0,0) and (N,[Nt]) for adjacent shifts. Condition on failure at last dyadic scale R; extreme starts and ends of central strip within C R of t line, endpoints from last and first visits; strip independent of failed tests, discard success conditions. Take R≤c W_N to have uniform substrip bounds, lengths and order guaranteed. Same sharp order for adjacent shift in ONE or BOTH endpoints, union along successive (one or both) shifts for r≤W_N, lower for shift both via chaining, large via localization g:hits. Lower ONE END shift follows by rotation by π about midpoint of (0,0),(N,[Nt]+r): swaps original and both-shifted paths and keeps (0,r)→(N,[Nt]) up to reversal. Thus probabilities of disagreement with this middle path identical, so ≥1/2 diagonal change. Other endpoint shift sign r by symmetry with diagonal −r, reflect through midpoint. 
Sharper: use F_r test failures at both centers only, constructed uniform at l with B expanded factor 2 includes adjacent starts. For coalescence two rays vertical adjacent, only start center; horizontal adjacent also. No need condition R, simply sum. Include first hit intensity in whole plane via changes upper and deterministic lower (#some in interval) stationarity. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:12:40</summary>

````text
<current_time_reminder>It is 2026-12-13 10:12:40 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:13:06</summary>

**Organizing section paths**

**Fixing conditional \(\Psi(u)\)**

**Verifying the final strip**

</details>

<details><summary>Reasoning summary — 2026-12-13 10:13:22</summary>

**Checking monotone tilt sign**

**Proving half-plane boundary**

</details>

*Tool call — 2026-12-13 10:13:29*

````text
exec
await eval(load("b"))("wc -l src/*.tex | tail; ls ../review | head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

   167 src/rate.tex
   164 src/response.tex
   153 src/separate.tex
   239 src/smoothing.tex
   267 src/stability.tex
   113 src/trials.tex
   172 src/upper.tex
   105 src/windows.tex
    98 src/zero.tex
  6066 total
aperture
aperture-log.txt
brownian.md
channels
channels-log.txt
cites.py
core.md
corridors
corridors-log.txt
crowding

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:13:29</summary>

````text
<current_time_reminder>It is 2026-12-13 10:13:29 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 10:13:39 UTC

The cut argument also works when only one endpoint moves. A half-turn exchanges the original path and the path with both endpoints shifted, while preserving the intermediate path with one endpoint shifted. That gives the lower bound for a one-end change from the two-end bound. I’ll include the symmetry argument explicitly.

*Tool call — 2026-12-13 10:13:44*

````text
exec
await eval(load("b"))("cat ../review/scope.md | head -10; ls ../../ | grep rays")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 mathematical audit by the authoring assistant only, at user request. No second agent. Review follows manuscript-audit, cross-section format checks and ordinary source/citation tracking techniques. The build-proof-dependency-graph SKILL specifically targets approved Lean declarations and an independent reviewer, both outside this job. No claim of anchored graph, review by others or formal evidence. Lean pins strictly separate. 
Target exchange v1 Theorem A through B (R)+ response conditional implication. Frozen to research archive index b9fa79e80192219e9461c0a78385fe59813afd2e. Scope for textual checks: useful, corridors, scales, power, intrinsic, regularity, profiles, crowding, ties, response, portal, layers, encounters, marks, channels, gates, exchange. Also inspect earlier inputs only as consumed. Standing hypothesis (U), square bond weights iid, m=inf support, exp moment, atom at m below p_c if 0 and below oriented threshold if positive. C1+strict convexity from useful relies on ABG and Jacquet external statements/arguments. Primary constants uniform on slope chart. All outward marks measured on ordered initial groups and common terminal q in one-sided support window. Individual X signed, Lambda absolute. 
Use independent own mathematical derivation at weaknesses and log locators. Revisit every claim potentially used beyond scope. Rebuild serious changes as a new edition, archive hash timestamp, update GUIDE.md and push research only. For small exposition or citation corrections group into later integrated mathematical manuscript and companion errata. No silent rewrites to published PDF pairs. 
Ran cross_refs.py --unit section on original files in checks/review/<name>/; peano reran --max-cycle-len 70 --max-cycles 10000 (101). Core set only Gates cycle main-hit-main due solely to EQ (2.3) four intervals listed inside Theorem A, a definition, not consuming Theorem A. Additional earlier files excluded unless dependency uses them. 
Phases: (1) assess response Gaussian argument and Profiles; (2) Gates/Exchange and Channels mark localization; (3) Encounters, Portal conditional counting, Layers; (4) Ties and crowding; (5) Regularity and Intrinsic; (6) Power, Scales; (7) Corridors and earlier inputs, useful/ABG + literature; (8) recheck interfaces after any fixes and consolidate. Further work on law classification and consequences where valuable.

NEW USER 07:27:17 UTC 2026-12-13: "This is breathtaking. Once you have audited this, I want you to focus on writing one lattice paper with all the results, and with the nicest possible write-up. I want a beautiful paper." So audit FIRST then one integrated lattice manuscript. Aim fully self-contained mathematical work modulo explicit justified external inputs (ABG etc). Rough 150-230pp allowed. Rebuild unified rather than concatenation, tease apart core dependencies and optional results, include all lattice conclusions and evidence of gap status. Com
… [332 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:13:44</summary>

````text
<current_time_reminder>It is 2026-12-13 10:13:44 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:13:58</summary>

**Analyzing bubble decomposition**

</details>

*Tool call — 2026-12-13 10:13:58*

````text
exec
await eval(load("b"))("tail -7 notes/rays.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

All infinite geodesics of direction t inside M-window for all dyadic M=r² large, same for all finite paths to endpoints (N,y') with |P|≤N M^−1/3 for N≥M. Need no union over infinitely many endpoints. Obtain simultaneously at all lengths ≥r: test every point in dyadic annuli ∼l for upper sharp tails T≤μ+C l^1/3 log^C l on compact slopes, D similarly; competitors for any prefix to first hit height in strip exact D above. Lower for all pairs at distance ≤Cl by union on b:bounds or main:fast, ≥μ−l^1/3 log^C. For geodesic direction t, compare y_l first hit to y_{l'} with l'∈[2l,4l] and y_l'/l'~t by induction backwards. If y_l huge, path cost to y_l' ≤C l by competitor, excludes via b:length (all events eventually). Thus y_l/l bounded. Norm convexity gap ≥c l (y_l/l−y_l'/l')² by C² lower. Therefore |difference|≤Cl^-1/3 log^C l, sum dyadic. Can start at M or r, finite endpoint N∈[M,2M) without 2 ratio use chord gap against support of endpoint slope directly ≥cl*diff² for all N/l∈[1,4], no time restriction. Infinite t-ray anchors limit. Half-plane x≥0 cannot revisit 0 except start. Finite comparison with strip to endpoints, unrestricted, half. For a full-plane prefix actual T, use free comparator to y' valid. Half-plane first hit prefix to u geodesic is strip, continuation to (M,y) in half-plane first hit prefix, compare to concatenation valid. Tilted finite paths terminal in window by g:hits if M actual horizon; for all N→∞ simultaneous g:hits at terminal along any fixed start by BC. 
Hence probability true for all dyadic large r summable. Get local convergence to unique lex ray for all starts a.s. by diagonal common prefixes; existence use finite endpoints t, direction by bound on all visits or g:hits via open events + no trapping in x≤0 (in plane use angle estimate g:root). Half-plane tilted first hits coalescence P(Y_s(i)≠Y_s(i+r))≍min(1,r/W_s) now via convergence. Also gradient Busemann from actual rays.
Sharp full-plane first hits! Last exit at x=L of full ray agrees with half-plane selected ray from that vertex, by uniqueness. Need L random control, decouple. For starts 0,e_2 and s big, if different first hits, choose dyadic R giving last failure at local angle/length tests centered at each start (s:fail or simpler: b:ordinary + length in deterministic ball) BEFORE which radius random, independent of right half-plane x≥C_0R. Outside all failures at larger radii force all visits to rays at x=C_0R have |y|≤C_1R, prior path length O(R), so last exit there before first hit s if R≤c s. Can prove uniform deterministic cone directly via local tests: for each radius l≥2R, ray's successive first hits of radii ~l compare directions via μ curvature and norm approximation at all pairs in C l, ensure any visit y near radius l precedes first radius B l (or next one after) and any visit later in such range with deviation fixed small via telescoping first subsequent hits to doubled radii, dyadic sum of angular error
… [3970 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:13:58</summary>

````text
<current_time_reminder>It is 2026-12-13 10:13:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:14:07*

````text
exec
await eval(load("b"))("wc -m notes/rays.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

9696 notes/rays.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:14:07</summary>

````text
<current_time_reminder>It is 2026-12-13 10:14:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:14:21*

````text
exec
await eval(load("b"))("head -42 src/encounters.tex; cat notes/count.md | tail -10",2230)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2366)
Total output lines: 48

\section{Encounters at a fine cut}\label{o:sec}

We now return from test boxes of width~$W_r$ to individual layers and heights known to within~$W_L$. There are two difficulties. The region in which the walks can approach is very large. And even at a fixed point, the comparisons between nearly optimal walks at different radii are dependent through the rest of the environment. We use the count of Section~\ref{e:sec} twice. A shift of the boxes in time will deal with the number of possible locations. A conditional count inside a larger box will deal with the dependence.

Take the two problems of~\eqref{e:value} with deterministic prices, $N\le3 n^{1.01}$ a multiple of~$L$, and all the weights independent with law~$\nu$. Use~$\mathcal D=\mathcal D(\lambda_1,\lambda_2)$ of~\eqref{l:radii} and take
\begin{equation}\label{o:scale}
 0<\upsilon<\lambda_1/2\,,\qquad R_*=2 n^{1-\lambda_1+\upsilon}\,,\qquad
 P_n^*=(\log n)^{A_0}\,,\quad A_0\ge1\,.
\end{equation}
Consider fine locations~$o=(iL,jd)$ with integer~$i,j$, $|jd|\le n^3$ and time distance at least~$R_*$ from the two ends. We call such an~$o$ an \emph{encounter} if there are walks, one for each problem, with all the following properties.
\begin{enumerate}
\item They have slack at most~$P_n^* Q_L$, and their prefixes through the cut at~$o_1$ have no common ordinary edge.
\item Their sites at this cut have~$|P_o|\le P_n^* W_L$.
\item At each cut at time distance~$s\in[L,R_*]$ from~$o_1$, both have~$|P_o|\le P_n^* W_s$.
\end{enumerate}
Write~$\mathcal E$ for the random set of encounters. The last condition is included explicitly to allow arbitrary prices. For the tilted terminal it comes from Proposition~\ref{l:whole}, taking~$A_0$ large enough after the polylogarithmic slack factor has been specified.

Fix an integer~$T_0\ge4$, $D_0\ge1$ and~$0<\tau<1/4$. For a location~$o$, $r\in\mathcal D$, consider all walks of a given problem with
\begin{equation}\label{o:walks}
 \text{slack at most }\sigma Q_r\,,\qquad
 |P_o|\le D_0 W_r\quad\text{in the layers with }|v_1-o_1|\le(T_0+4)r\,.
\end{equation}
Here~$\sigma>0$ is a fixed small number to be chosen. Say that~$r$ \emph{passes} at~$o$ if for each problem separately the following hold in~$[o_1-T_0r,o_1+T_0r]$.
\begin{enumerate}
\item At each cut in this interval the diameter of the heights of these walks is at most~$\tau W_r$.
\item Every pair of these walks shares an ordinary edge in every subinterval of whole layers of length at least~$\tau r$ in this interval.
\end{enumerate}
Thus the near minimizers compared at a radius are from the \emph{same} problem. The disjoint prefixes in the definition of~$\mathcal E$ come from different problems.

\begin{theorem}\label{o:count}
Uniformly over the prices, for every fixed integer~$j\ge1$ and~$\epsilon>0$,
\begin{equation}\label{o:total}
 \E|\mathcal E|^j\le C_{j,\epsilon} n^\epsilon\,.
\end
… [5967 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:14:22</summary>

````text
<current_time_reminder>It is 2026-12-13 10:14:22 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:14:48</summary>

**Formulating annular tests**

**Bounding bad-scale counts**

**Bootstrapping candidate-path counts**

</details>

*Tool call — 2026-12-13 10:14:52*

````text
exec
await eval(load("b"))("tail -7 src/encounters.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Thus the probability of even one such encounter is at most
\begin{equation*}
 C n^{-20}+C\sum_{\text{residue classes}}2^j(C_3\sqrt\xi)^{\delta j/4}
 \le C n^{-20}+C b\,2^{-c_b\log n}\,,
\end{equation*}
where the first term accounts for the simultaneous geometric estimates. Apply~\eqref{o:rare} to this event.
\end{proof}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:14:52</summary>

````text
<current_time_reminder>It is 2026-12-13 10:14:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:15:03*

````text
exec
await eval(load("b"))("wc -m notes/count.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

6083 notes/count.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:15:03</summary>

````text
<current_time_reminder>It is 2026-12-13 10:15:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:15:26</summary>

**Formulating moment recurrence**

**Refining tie-event conditioning**

</details>

<details><summary>Reasoning summary — 2026-12-13 10:15:45</summary>

**Choosing outer test point**

**Controlling test-point dependence**

</details>

<details><summary>Reasoning summary — 2026-12-13 10:15:55</summary>

**Charging pairs via covers**

</details>

*Tool call — 2026-12-13 10:15:55*

````text
exec
await eval(load("b"))("wc -l notes/rays.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

10 notes/rays.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:15:55</summary>

````text
<current_time_reminder>It is 2026-12-13 10:15:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:16:58*

````text
exec
await eval(load("bf"))("notes/allpaths.md",`10:16 NEW result all primary geodesics: sharp exponents up to n^eps for all-visit midpoint even with atoms and NO bi-infinite geodesic in ANY direction (all primary), via local conditional recursion.
Notation n large, column 0 center, central strip x∈[-n,n], endpoint windows |P|≤L(n) W_n (P relative arbitrary translate), L=(log n)^A, A fixed large. Let Z_n=# vertices in column 0 on all geodesics across strip with these endpoints, primary costs only, no tie choice. Prove for every fixed p<∞ E Z_n^p≤C_p n (uniform t, translates). Hence all fixed moments n^{o(1)}. For safety truncate heights |P|≤n^2 (deterministic). To justify unrestricted use size bound by maximal lengths, probability <e^-cn and all finite moments by b:length and prescribed path. Strategy recursion s=floor n^{1−δ}, 0<δ≪1/p depending on fixed c0 below, strip |x|≤s reserved inner, outside bands [−.8n,−.7n] and [.7,.8] etc. 
1. Event REG with failure O_D(n^−D) all such geodesics have |P|≤polylog n W_n, A costs polylog Q_n for every subsegment by g:above, a:control with H=log^B n. Early/late crossings positions inside polylog W_n, fractional covers a,b chosen in outer strips for all such paths cost polylog, mass≤polylog with overwhelming probability (k:crowd + k:dual tail), dependence on outer only. All visits in middle between pieces. 
2. Also REG uniform straightness: for all such geodesics and any visits near middle at times in [−3s,3s], variation of P ≤(log n)^C W_s (C absolute after A? Need exponent C independent of A). Proof uniform tests on all vertices in box n^3 using sharp tails T−μ ≤B l^1/3 log^2 n for each pair distance Θ(l), lower at distance ≤Cl, l≥s/2, by main:slow/fast with log² and prescribed for small; strip subpath optimum ≤D for chord when horizontal length≥s and slope bounded, by g:strip; long loops excluded by coarse ordinary length/cost. More direct: compare two such visits u,v in order, and successive visits after v at times ~2^j s to a fixed late column n/2. All |P|≤polylog n W_n from 1, so |P|/s=o(1) if δ<1/4 (even arbitrary powers). Need no coarse angle. Triangle slack between u and v vs w at time 12s implies μ(v−u)−ℓ_dir(w−u)(v−u)≤C log² n s^1/3 by uniform main:slow/fast all pairs distance ≤C s and g:strip; norm smooth lower => |P_{dir(w−u)}(v−u)|≤C log n W_s. Double via w etc to ~n/2: slopes differ ≤C log n l^-1/3 at successive ratios, last slope ≤polylog n n^-1/3=o(s^-1/3). Thus variation ≤C log^2 n W_s. Can use a^2, take A≥10. Also no visits to center before or after actual restricted substrip crossing (last left before first right) by same comparison if backward displacement ≥s (excess ≥cs). Restricted subpath optimum in inner strip. 
3. Key probability SMALL conditional on WHOLE INNER STRIP. For any pair x,y of cover vertices, compare all paths passing through pair in traversal order. On REG their x→y subpath is minimizing between that pair in outer ambient strip and satisfies (a:basic) cost/endpoints ≤polylog (via 1). Except probability C n^-c (c>0 FIXED BEFORE δ) conditional on both cover bands and inner and all edges except in a band just outside inner strip, for every such pair all those x→y subpaths have their visits to time +2s within s^2/3 at most. Use a:separate proof with H=n^a, a>0 fixed small indep δ (aL<1,40a<1, choose δ≪a) tests at column +2s (n J); use a:control at scale n, M=ceil H^40, if fails exp(−c n^a) added to REG complement unconditionally. If diameter>W_n/H≪W_s at +2s on this control, transversely disjoint there over narrow time band length n/M≪s, use exactly a:separate price entering pair, avoiding value outside box and local a:compare given outside narrow band. Failure ∩control at fixed column has conditional probability ≤H^-d with d=1 (or fixed), uniform x,y. Designs: positions outer x≤−n/2,y≥n/2 in quarters, n'=2n, a:separate assumptions contain +2s. Given outside n/M-band covers + inner random sets fixed. Weighted mass of exceptional pairs <1/2 except conditional ≤n^-c using product cover polylog. Define failure B to be event exceptional mass≥1/2 and covers within polylog, not REG^c. 
4. On REG and not B, possible heights at +2s can be covered by polylog intervals of size W_s using k:product as in a:net. Thus by 2 all middle heights in polylog possible cells of size W_s. Cover entire range polylog W_n by B_n≤polylog(n) n^{2δ/3} cells size W_s. For any cell, Z_{s,j} from inner strip with center that cell and endpoint allowance L(s)W_s dominates all counted middle heights there by 2. Important Z_{s,j} depends only on INNER. Recursion: Z_n^p ≤polylog^C max_j Z_{s,j}^p on good, ≤ B_n^p max_j on B∩REG. Conditional on outside +2s band (incl inner) P(B|outside)≤n^-c. REG^c contributes negligible. Hence E Z_n^p ≤ C_p log^C n B_n sup_j E Z_s^p since δp≪c, by sum over j. Induct E Z_n^p≤C_p n^{2/3+eps} e.g. ≤C_p n with spare n^{δ/3}. All high moments lead E Z_n≤Cε n^ε for all ε>0. 
5. Full plane all paths between endpoints along slope t with x ends about ±n..±3n and |P|≤log^D n W_n; probability visit 0 by any ≤Cε n^−2/3+ε by vertical translations |b|≤W_n, for each event implies restricted optimal path across [−n/2,n/2] hitting b with endpoints log^A W_n. Need A>D+large or adjustable by g:above/a:control. Exclude exceptional by uniform tests. Thus sharp exponent for midpoint all ties. At radius n centered at zero no doubly infinite geodesic: endpoints at distance e.g. 4n first on each side relative origin in path, opposite within C n^{−1/3}log n by main:fast/slow tests triangle and curvature. Choose chart orthogonal major axis and round slope t by mesh n^{-1/3} (allow enlarged |t|≤2). Union O(n^1/3) sectors gives Cε n^{−1/3+ε}. Lower bound by probability some path at any direction using lengths and selected expected multiplicity? explore. Necessarily no primary bigeodesics incl atoms. All claims need own review. 
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:16:58</summary>

````text
<current_time_reminder>It is 2026-12-13 10:16:58 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:17:14</summary>

**Checking geodesic overlap**

</details>

*Tool call — 2026-12-13 10:17:14*

````text
exec
await eval(load("b"))("wc -l notes/allpaths.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

7 notes/allpaths.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:17:14</summary>

````text
<current_time_reminder>It is 2026-12-13 10:17:14 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 10:17:23 UTC

I have a promising extension for laws with atoms. It counts every possible middle visit, including visits on paths that a tie-breaking rule would discard. If the conditional counting step holds, it also rules out a geodesic extending infinitely in both directions. I’m checking that step against the earlier separation proof.

<details><summary>Reasoning summary — 2026-12-13 10:17:32</summary>

**Formulating first-disagreement estimate**

</details>

*Tool call — 2026-12-13 10:17:32*

````text
exec
await eval(load("b"))("sed -n '68,115p' src/stability.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

The events of existence of the stated connections are decreasing. By positive association their intersection has probability at least a constant~$p_1>0$. For fixed~$B,k$, all these connections can be taken within~$L_0 W_l$ of the line except on an event of probability below~$p_1/2$ if~$L_0$ is large, by Lemma~\ref{a:control} at the respective lengths. This proves the claim.
\end{proof}

Consider a band from column~$d$ to column~$d+s$. Let~$P_*(z)=P(z)-y_*$ for a fixed center~$y_*$. Call
\begin{equation*}
 \mathcal R=\{d\le z_1\le d+s\,,\ |P_*(z)|\le2R W_s\}
\end{equation*}
the box. Use its internal edges with the vertical edges on its end columns omitted. Conditional on all other weights these edges still have their product law. Take a minimum~$U$ of path costs plus endpoint prices. The values can include linear subtractions and we assume the minimum is finite and attained. The graph and prices can depend on the conditioning but must stay fixed when the weights in the box change. We require that crossings in the box can replace old portions with the same endpoints. Erasing loops is permitted.

\begin{proposition}\label{a:compare}
Set~$\gamma=\eta/10$. For~$m$ sufficiently large suppose
\begin{equation*}
 s\ge C_0 m\,,\qquad 1\le R\le m^\gamma\,,\qquad
 0<d_0\le Q_s/(20\sqrt m)\,.
\end{equation*}
For any real~$Z$ measurable outside the box the conditional probability of the following event is at most~$C m^{-\gamma}$.
\begin{enumerate}
\item $|U-Z|\le d_0$.
\item A path of value at most~$U+d_0$ contains a simple crossing of the band from left to right with~$|P_*|\le R W_s$ and reduced cost at most~$R Q_s$.
\end{enumerate}
\end{proposition}

\begin{proof}
Divide the band into~$m$ parts as in Lemma~\ref{k:variation}, with~$l=\lfloor s/m\rfloor$. Test~\eqref{k:var} just for simple crossings contained in~$|P_*|\le R W_s$. Its conditional failure probability is at most~$C e^{-c m}$ since we can use an independent extension of the box weights to prove the estimate. On success choose a witness to the event of the proposition if one exists, before making any changes. Its crossing has at least~$m/2$ good pieces as in~\eqref{k:typ}.

In each of the~$m$ parts independently translate a grid of transverse centers of spacing~$4L_0 W_l$ by a uniform random fraction of that spacing. Keep the boxes from Lemma~\ref{a:box} that fit in~$\mathcal R$ with these centers. They use disjoint edges, including between successive parts, since the vertical edges on the end columns are omitted. An upper bound on the number of boxes is
\begin{equation}\label{a:count}
 N_0=C m R W_s/W_l\le C' R m^{2-\eta}
\end{equation}
by~\eqref{a:ratio}. For each good piece there is probability at least~$c>0$ over its grid that its initial point lies within~$W_l$ of a retained center. Indeed~$W_s/W_l\ge c m^{2\rho}$ by~\eqref{w:growth}. Its endpoints then meet the requirements of Lemma~\ref{a:box}.

Independently mark each retained box with probabi
… [2567 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:17:32</summary>

````text
<current_time_reminder>It is 2026-12-13 10:17:32 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:17:52</summary>

**Setting up nested crossings**

**Bounding bad-cell visits**

**Summing macroscopic bad cells**

</details>

*Tool call — 2026-12-13 10:18:03*

````text
exec
await eval(load("b"))("wc -m notes/allpaths.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

5830 notes/allpaths.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:18:03</summary>

````text
<current_time_reminder>It is 2026-12-13 10:18:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 10:18:10*

````text
exec
await eval(load("b"))("wc -m notes/allpaths.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

5830 notes/allpaths.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:18:10</summary>

````text
<current_time_reminder>It is 2026-12-13 10:18:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:18:27</summary>

**Defining parabolic mesh animals**

</details>

*Tool call — 2026-12-13 10:18:27*

````text
exec
await eval(load("b"))("wc -m notes/allpaths.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

5830 notes/allpaths.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:18:27</summary>

````text
<current_time_reminder>It is 2026-12-13 10:18:27 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:18:43</summary>

**Choosing stopping scale**

</details>

*Tool call — 2026-12-13 10:18:43*

````text
exec
await eval(load("b"))("wc -m notes/allpaths.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

5830 notes/allpaths.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:18:43</summary>

````text
<current_time_reminder>It is 2026-12-13 10:18:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:19:08</summary>

**Defining local chord comparability**

**Calibrating Euclidean bubble**

**Choosing an agreeing alternative**

</details>

<details><summary>Reasoning summary — 2026-12-13 10:19:21</summary>

**Defining the confinement event**

</details>

*Tool call — 2026-12-13 10:19:21*

````text
exec
await eval(load("b"))("wc -m notes/allpaths.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

5830 notes/allpaths.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:19:21</summary>

````text
<current_time_reminder>It is 2026-12-13 10:19:21 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:19:41</summary>

**Setting up rare-variable bounds**

**Preparing greedy moment bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 10:19:59</summary>

**Bounding distinct cells**

</details>

*Tool call — 2026-12-13 10:19:59*

````text
exec
await eval(load("b"))("wc -m notes/allpaths.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

5830 notes/allpaths.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:19:59</summary>

````text
<current_time_reminder>It is 2026-12-13 10:19:59 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:20:18</summary>

**Choosing weighted reference geodesics**

</details>

*Tool call — 2026-12-13 10:21:23*

````text
exec
await eval(load("bf"))("notes/allpaths.md",`10:20 MAJOR stronger idea sharp upper C n^{-2/3} for probability ANY geodesic between fixed endpoints contains bulk vertex, NO EPSILON EVEN WITH ATOMS. Also C n^{-1/3} no-bi bound all primary with matching lower. 
Ingredient 1 fixed centered column moments E Z_r^p≤C_{p,ε}r^ε every p, from above recursion. Consequences: for strip with endpoint windows |P|≤log^D r W_r, all geodesics, #union vertices in central αr slab Z*_r has E(Z*_r/r)^p≤C_{p,ε}r^ε. Indeed apply to centered column in substrip around each center of length c r, uniform REG via g:above/a:control bounds all vertices; no long returns via shape for all pairs. Also full plane family length N endpoints variable x in [−small N,small N], [N±smallN], |P|≤log^D N W_N, same Z* conclusion and now event preserves after optimizing subpaths between early and late vertices. 
Ingredient 2 bad box primary bubbles. For deterministic parabolic cell at scale r: time window of length C0 r, centered P fixed, transverse radius log^A r W_r. Event some strip geodesics crossing from first face to last face with same endpoints (both variable) have different, internally disjoint subpieces in a *fixed* inner macroscopic slab within central e.g. [−2r,2r] of length c r has prob ≤C r^{-c'}. More precise definitions: demand both use same vertices x,y on early and late bands in path order, and disjoint crossings inside slab or no common edge in slab among x→y subpaths. Can also require they coincide up to split in middle and after rejoin. Probability by a:separate conditional for deterministic x,y + a:twin as in completion (a:twin unconditional independent of x,y, cost tests polylog). Sum weighted over fractional covers in early/late, polylog mass bound except overwhelming. Because common portions in bands have mass≥1 for a⊗b, no sum over sites. Use same for global full-plane pairs x,y with mass from bands far from central region, regardless of split location *if x,y themselves are the conditioning cover locations*: expected a⊗b mass of exceptional pairs with two primary minimizers disagreeing (no common edge) in any one of finite grid of fixed bulk slabs length c n on REG is ≤ C n^-c. For local event choose entire cylinder deterministic (width log^B r W_r larger, B>A) to have finite dependence: use only primary near centered endpoints optimizers confined to cylinder, event defined for weights inside. With overwhelming probability all true strip optimizers for inner windows are in cylinder by g:above,a:control, so restricted and unrestricted coincide. Thus weighted variable Y_{r,b}=1_bad·#union vertices in central slab of all cylinder optimizers for endpoints in prescribed windows divided by r has E Y^p≤C r^{-c/2} (every p) by 1. Deterministic bound O(r log^C r) on failure suffices. 
Ingredient 3 Greedy lattice animal lemma. For nonnegative cell variables Y_b on Z² depending only on disjoint variables whenever cells separated by D, L^p p≥2 norm of max sum along connected sets of ≤m cells within distance m of origin ≤ C_p D² m sup ||Y_b||_{2p}. Color by residues to separate. For fixed color count visits to sites marked Y>u. Existence of j distinct such visits implies an ordered list starting from origin with sum grid distances ≤3m (walk along spanning tree). Number of lists ≤(C m²/j²)^j via exp counting with exponent j/m≤1; multiply by β^j for beta=sup P(marked). Hence L^p max #≤C_p m β^{1/p}, splitting m√β≥1 or <1. Integrate over u by Minkowski and Markov. Parabolic grid of cells (r,W_r) along any selected path with A≤X Q_n, starts in |P|≤X W_n, time in band ~n, has #distinct visited cells and distance to origin ≤K n/r with ||K||_p bounded (uniform each r) if X has all moments. Use proof d:amp for long scale r: # stopped pieces j≥c #cells, retained A≥(c j−C(n/r+v)) Q_r, event simultaneous over poly(n/r)(1+H) starting cells for polylog X by logs or dyadic H. For r bounded use b:length. Hence (by dyadic m and Hölder) L² of maximum over these selected paths of r ΣY_b ≤C D² n r^{-c_p}. D=polylog r. Euclidean grid R instead of r,W_r along paths length ≤Un (moments U) has O(Un/R) visited cells and greedy argument applies.
Ingredient 4 final count. Take full-plane family parameter α as in Crowding with endpoints windows fixed W_n (or B W_n with polynomial constants), arbitrary. In REG cost/location bounds X stretched, path length ≤C n, no returns ≥c n (all except overwhelming superpoly). Take early/late crossings for each path. Fractional covers a,b choosing mass all moments (k:mass and dyadic X). For every union vertex in middle take path containing it, charge to all x,y pairs in its early/late pieces via product mass≥1. For each such encountered x,y, examine all primary paths from x to y, reference ρ selected geodesic. ρ has cost and location bounds (A≤X Q_n and endpoints in X W, optional apply a:control once more). Any other geodesic vertex off ρ in middle is in a subpath between consecutive visits to ρ, internally disjoint from ρ. Replace the corresponding segment of ρ by this alternative, reversing if needed, giving a primary geodesic since equal costs and interior disjoint. This avoids all issues with opposite orders at zero edges. Call union of these two pieces a bubble, physical diameter d.
If d≥c_* n and bubble meets middle, its endpoints are separated in TIME by ≥c' n on REG (both paths |P|≤polylog n W_n, no backward macroscopic returns, uniform T tests). Choose predetermined slab of length c'' n within slightly larger middle, no common edge there by no returns. Use expected exceptional x,y mass from 2 and bound #vertices in middle for any such x→y by common Z*_n subpoly moments 1 (all these paths induce restricted centered optimized chunks). Hölder handles product with mass using polylog bound on REG. 
If d in [r,2r], r dyadic ≤ c_* n small, anchor at a bubble endpoint u on ρ. In enlarged physical balls centered there impose μ comparison tests for all pairs all dyadic R≥r up to C n with errors log^2 R R^{1
… [1552 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:21:23</summary>

````text
<current_time_reminder>It is 2026-12-13 10:21:23 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:21:39</summary>

**Refining sector bounds**

</details>

*Tool call — 2026-12-13 10:21:39*

````text
exec
await eval(load("b"))("wc -m notes/allpaths.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

13324 notes/allpaths.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:21:39</summary>

````text
<current_time_reminder>It is 2026-12-13 10:21:39 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:21:58</summary>

**Selecting endpoint translations**

</details>

*Tool call — 2026-12-13 10:21:58*

````text
exec
await eval(load("b"))("wc -m notes/allpaths.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

13324 notes/allpaths.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 10:21:58</summary>

````text
<current_time_reminder>It is 2026-12-13 10:21:58 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 10:22:14</summary>

**Refining local angular bounds**

</details>

*Tool call — 2026-12-13 10:22:15*

````text
exec
await eval(load("b"))("cat src/profiles.tex | head -65; grep -n 'label{l:center' src/layers.tex",1990)

````


---

[index](README.md) · [previous](part-007.md) · [next](part-009.md)
