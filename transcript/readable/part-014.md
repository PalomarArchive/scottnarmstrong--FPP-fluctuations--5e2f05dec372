# Astra session, part 14 of 15 (2026-12-13 18:15:55 – 2026-12-13 19:25:30 UTC)

[index](README.md) · [previous](part-013.md) · [next](part-015.md)

*Tool call — 2026-12-13 18:15:55*

````text
exec
await eval(load("af"))(6,String.raw`\section{How far away is the destination?}\label{sec:horizon}

Couple all strips in the same lattice. At the exact tilt~$p$ define
\begin{equation*}
 U_N(i)=F_{N,p}(i)-F_{N,p}(0)\,,\qquad
 J_N(i)=D_N(i,\nearest{N\theta})-D_N(0,\nearest{N\theta})+pi\,.
\end{equation*}
Write~$\TV_I$ for the sum of absolute nearest-neighbor differences on an integer interval~$I$. We use the ordering of two tilts as in the subsection on comparing tilts in~\cite{E}.

\begin{proposition}\label{prop:order}
Let~$M\ge N$, $I=[-w,w]\cap\Z$, $1\le w\le N^{2/3}$ and~$1\le A\le c_0 N^{1/3}$. There is a nonnegative~$L$ with~$\E[L]\le C A w N^{-1/3}$ such that, outside probability~$C\exp(-c A^\omega)$,
\begin{equation}\label{eq:tv}
 \TV_I(U_M-U_N)+\TV_I(J_N-U_N)\le L\,.
\end{equation}
In particular
\begin{equation}\label{eq:L1}
 \E\left[\max_{i\in I}|U_M(i)-U_N(i)|\right]
 \le C A w N^{-1/3}+C\sqrt w\exp(-c A^\omega)\,.
\end{equation}
\end{proposition}

\begin{proof}
\step{The order}
Set~$G_{N,q}(i)=F_{N,q}(i)-qi$. The three profiles in~\eqref{eq:tv}, after removing~$pi$ and ignoring additive constants, are of the form
\begin{equation}\label{eq:monge}
 G(i)=\min_y\{D_N(i,y)+f(y)\}\,.
\end{equation}
For~$G_{M,p}$ with~$M>N$, use the optimal continuation from~$(N,y)$ to the final face with terminal price~$-p z$ at height~$z$. The continuation can use the whole strip of width~$M$, including columns to the left of~$N$. Indeed the first visit to column~$N$ gives an admissible prefix. Conversely any concatenation is a walk in the longer strip. This proves~\eqref{eq:monge}, and the first visit of an optimizer gives a minimizing~$y$. A fixed terminal height is imposed by price~$+\infty$ elsewhere.

For~$i<j$ the difference~$d(y)=D_N(j,y)-D_N(i,y)$ is nonincreasing by planarity. Paths with reversed endpoints meet and may exchange tails. For optimal heights~$y_i,y_j$ in~\eqref{eq:monge},
\begin{equation}\label{eq:sandwich}
 d(y_j)\le G(j)-G(i)\le d(y_i)\,.
\end{equation}
If~$y_i>y_j$, the two heights can be exchanged and both remain optimal, by the same ordering and equality of the total minimum. Thus if the two extreme starts of~$I$ admit optimal heights in an interval, every intermediate start admits one there too. An optimizer below the interval can be exchanged with the left extreme, and one above it with the right extreme.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:15:55</summary>

````text
<current_time_reminder>It is 2026-12-13 18:15:55 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:16:00 UTC

The proof now controls the total variation of the difference between two strip profiles. The estimate comes from an exact calculation of the expected gap between two tilted costs. It works for all starting points in the interval at once, so it avoids a loss from summing individual error probabilities.

*Tool call — 2026-12-13 18:16:30*

````text
exec
await eval(load("af"))(6,String.raw`
\begin{figure}[htb]
\centering
\begin{tikzpicture}[x=1.07cm,y=.9cm,font=\small]
 \fill[window!70] (0,-.52) rectangle (6.6,.52);
 \draw[thin,guide] (0,-1.55)--(0,1.55) (6.6,-1.55)--(6.6,1.55) (10,-1.55)--(10,1.55);
 \draw[trace] (0,0)--(10,0);
 \draw[pathA] (0,-.34)--(.72,-.3)--(1.05,-.48)--(1.82,.33)--(2.62,.08)--(3.21,.41)--(4.52,.62)--(4.9,.45)--(5.75,1.2)--(6.6,1.36);
 \draw[pathB] (0,.34)--(.8,.19)--(1.11,.38)--(2.17,-.28)--(2.92,-.13)--(3.45,-.58)--(4.22,-.48)--(4.79,-.76)--(5.64,-1.26)--(6.6,-1.36);
 \draw[black,thick] (0,.08)--(.47,.2)--(.97,-.11)--(1.38,.19)--(2.5,-.05)--(2.88,-.28)--(3.77,-.15)--(4.34,.3)--(5,-.08)--(5.49,.12)--(6.6,.3);
 \draw[saving,line width=1.15pt] (6.6,.3)--(7.11,.56)--(6.12,.77)--(6.98,1.12)--(7.5,.75)--(7.73,.26)--(8.27,.45)--(8.6,.01)--(9.43,-.14)--(10,.14);
 \foreach \y in {-.34,.34,.08}{\node[markpoint] at (0,\y){};}
 \node[markpoint] at (6.6,.3){};
 \node[markpoint] at (10,.14){};
 \node[lowerline,right] at (6.65,1.42){$q_+$};
 \node[upperline,right] at (6.65,-1.37){$q_-$};
 \node[above,saving] at (8.58,1.18){continuation};
 \draw[flow,saving] (8.3,1.18)--(7.53,.81);
 \node[left] at (-.08,-.34){$-w$};
 \node[left] at (-.08,.34){$w$};
 \node[below] at (0,-1.55){$0$};
 \node[below] at (6.6,-1.55){$N$};
 \node[below] at (10,-1.55){$M$};
 \node[right] at (7.55,-.84){first visit};
 \draw[flow] (7.58,-.79)--(6.7,.21);
\end{tikzpicture}
\caption{Relative to the central direction, the two tilted exits bracket the first visits to column~$N$. The green part may cross the column again. The comparison uses the black prefix and leaves the continuation free to return.}\label{fig:order}
\end{figure}

\step{Two outer prices}
Take~$q_\pm=p\pm C_0 A N^{-1/3}$, $G_\pm=G_{N,q_\pm}$. With~$C_0$ large and then~$c_0$ small, the heights for~$G_{M,p},G_{N,p}$ at the two extreme starts and the pinned height lie within~$3 A N^{2/3}$ of~$N\theta$, outside probability~$C\exp(-c A^\omega)$ by~\eqref{eq:hit}. On the same type of event~$G_+$ at~$-w$ has all optimal exits above this band and~$G_-$ at~$w$ has them below.

For the last assertion consider the plus sign. All exits below the upper edge have~$P(z)\le4 A N^{2/3}$ for displacement~$z$ from~$-w$. Their cost after subtracting~$\ell(z)+(q_+-p)P(z)$ is at least~$-(C+4C_0) A^2 N^{1/3}$ by~\eqref{eq:walk}. Testing~$P(z)$ nearest to~$8 A N^{2/3}$ gives at most~$(C'-7C_0) A^2 N^{1/3}$ by~\eqref{eq:tail},~\eqref{eq:curv} and~\eqref{eq:strip}. In the last bound~$N|u(z)|^{12}\le C A^2 N^{1/3}$. The exceptions have the stated tails. At fixed start the subtractions differ from the terminal credit only by a constant. Choose~$C_0$ to separate the two bounds. The minus case uses the opposite displacement.

\step{Summing the differences}
For every~$i<j$ in~$I$ write~$\Delta G=G(j)-G(i)$. By~\eqref{eq:sandwich} and the exchange of optimal heights, on the good event
\begin{equation*}
 \Delta G_+\le \Delta G\le\Delta G_-
\end{equation*}
for all three problems. The outer differences are ordered even on the exceptional event. Indeed take optimal heights~$y_+$ for~$G_+(i)$ and~$y_-$ for~$G_-(j)$. If~$y_+\ge y_-$ use~\eqref{eq:sandwich}. Otherwise, with~$\delta=q_+-q_-$,
\begin{equation*}
 (G_+-G_-)(j)\le-\delta y_-\le-\delta y_+\le(G_+-G_-)(i)\,.
\end{equation*}
Thus~\eqref{eq:tv} holds with~$L=2((G_--G_+)(w)-(G_--G_+)(-w))$. Stationarity of~$F_{N,q}$ gives~$\E[L]=4w\delta$. Since~$U_M,U_N$ vanish at zero, this proves~\eqref{eq:L1} on the good event. On the complement use Cauchy--Schwarz and~\eqref{eq:profile}. Indeed linear interpolation and Kolmogorov's criterion give~$\|\max_I |U_N|\|_{L^q}\le C_q\sqrt w$ for every finite~$q\ge1$, uniformly in the length.
\end{proof}`,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:16:30</summary>

````text
<current_time_reminder>It is 2026-12-13 18:16:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:17:11*

````text
exec
await eval(load("af"))(7,String.raw`\section{From one profile to the whole field}\label{sec:transfer}

Linearly interpolate the centered costs~$U_N$ and set
\begin{equation*}
 X_{n,N}(x)=\frac{U_N(a_n n^{2/3}x)}{b_n n^{1/3}}\,,\qquad
 \widetilde V_n(x)=b_n^{-1}V_n(a_n x)\,.
\end{equation*}
Since~$\sigma^2 a_n/b_n^2=2$, assertion~\textup{(i)} of Theorem~\ref{th:main} is equivalent to~$\widetilde V_n\Rightarrow B$. This follows by Brownian scaling along subsequences with convergent units, in both directions.

\begin{lemma}\label{lem:pass}
Take any subsequence on which~$K^{(n)}\Rightarrow K$. Set~$Q_R=(\K_R^*0)^\circ$. For every~$M_n/n\to\infty$ the following three assertions are equivalent along this subsequence,
\begin{equation}\label{eq:three}
 \widetilde V_n\Rightarrow B\,,\qquad
 X_{n,M_n}\Rightarrow B\,,\qquad
 Q_R\Rightarrow B\quad(R\to\infty)\,.
\end{equation}
In the third assertion the limit in~$R$ is taken in the continuum.
\end{lemma}

\begin{proof}
Fix a compact interval and take~$w=\lceil C_1 n^{2/3}\rceil$ to cover it in lattice units. First apply~\eqref{eq:tv} at width~$M_n$ with~$A=(M_n/n)^{1/6}$. The normalized bound has expectation~$O((n/M_n)^{1/6})$ and the exceptional probability tends to zero. At each of the~$2w+1$ starts the strip comparison~\eqref{eq:strip} has bounded deterministic error since~$|P(z)|\le w+1$. The maximum error divided by~$n^{1/3}$ tends to zero in probability by the uniform tail. This proves~$\widetilde V_n-X_{n,M_n}\to0$ locally uniformly in probability.

For~$N=\lfloor nR\rfloor$ with~$R$ fixed,
\begin{equation}\label{eq:fixed}
 X_{n,N}\Rightarrow Q_R\,.
\end{equation}
Indeed, write~$\widehat K^{(n)}$ for~\eqref{eq:kernel} with strip costs. At~$x_i=i/(a_n n^{2/3})$,
\begin{equation*}
 \frac{F_{N,p}(i)-N\psi}{b_n n^{1/3}}
 =-\sup_j\widehat K^{(n)}\left(x_i,0\mathrel{}\mathclose{}\mathpunct{;} \frac{j-\theta N}{a_n n^{2/3}},\frac Nn\right)\,.
\end{equation*}
The maximizing locations are tight at each of finitely many starts by~\eqref{eq:hit}. On compacts, strip replacement and convergence of the fields give the assertion after centering. Estimate~\eqref{eq:profile} gives tightness of the profiles. In particular for every~$q\ge1$ we have
\begin{equation}\label{eq:Holder}
 \|Q_R(x)-Q_R(y)\|_{L^q}\le C_q\sqrt{|x-y|}\qquad(R>0)\,.
\end{equation}

Take~$R$ large and use~\eqref{eq:L1} at the two widths~$N,M_n$, with~$A=R^{1/6}$. On our compact interval,
\begin{equation}\label{eq:comp}
 \limsup_n \E\left[\|X_{n,M_n}-X_{n,N}\|_\infty\right]
    \le C_{1}'\big(R^{-1/6}+\exp(-c R^{\omega/6})\big)\,.
\end{equation}
Apply bounded Lipschitz tests in~\eqref{eq:fixed} and~\eqref{eq:comp} and then send~$R\to\infty$. This proves both implications between the last two assertions.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{th:main}]
\step{Sufficiency}
Assume~\textup{(i)}. Take any subsequential limit~$K$ using Corollary~\ref{cor:compact}. By Lemma~\ref{lem:pass} we have~$Q_R\Rightarrow B$. For fixed~$t>0$, composition gives
\begin{equation}\label{eq:invar}
 Q_{t+R}\law(\K_t^*\widehat Q_R)^\circ\,,
\end{equation}
where~$\widehat Q_R$ is an independent copy. The minima on the right localize uniformly in~$R$ at any fixed finite list of starts. Indeed~\eqref{eq:Holder} and Kolmogorov's criterion give~$\|\sup_{|y|\le l}|Q_R(y)|\|_{L^q}\le C_q\sqrt l$. Sum over dyadic~$l\ge1$ to bound~$|\widehat Q_R(y)|\le Z_R(1+|y|)^{3/4}$ with~$Z_R$ tight. Use the parabolic upper bound on~$K_t$ and test zero. Passing to the limit in~\eqref{eq:invar} proves~$(\K_t^*B)^\circ\law B$. Theorem~\ref{th:rigid} identifies~$K$ up to a change of time.

\step{The time unit}
Pass to a further subsequence with~$a_n\to a$, $b_n\to b$, $r_n\to r$ and a locally uniform limit
\begin{equation*}
 F(v)=\lim_n\frac{n^{2/3}}{b_n}H(a_n n^{-1/3} v)\,.
\end{equation*}
This is possible by convexity and~\eqref{eq:curv}. At each fixed~$T>0$, $v\in\R$ the point estimate and the limit shape correction give
\begin{equation}\label{eq:pinshape}
 \left|\E[K_T(0,Tv)]+T F(v)\right|\le C T^{1/3}\,.
\end{equation}
The constant is uniform since the physical slopes tend to the chosen direction. Rounding costs~$o(1)$ in the deterministic correction, and~\eqref{eq:tail} gives uniform integrability at the rounded sites. By the one-point law and symmetries of the landscape~\cite{DOV}, the expectation is~$-T v^2/\tau+O((\tau T)^{1/3})$. Divide by~$T$ and let~$T\to\infty$. Thus~$F(v)=v^2/\tau$. But~$F(1/a)=r/b=1/a^2$, proving~$\tau=1$.

Every limit has now been identified. Also~$H(n^{-1/3}u)/H(n^{-1/3})\to u^2$ locally uniformly by the same subsequence argument. For the full sequence choose~$n$ with~$h n^{1/3}\to1$ and apply this convergence to both numerator and denominator to get~\eqref{eq:tangent}.

\step{Necessity}
If~$K=\LL$, time reversal with spatial reflection and scaling~\cite[Lemma~10.2]{DOV} give
\begin{equation*}
 Q_R(x)\law -R^{1/3}\big(\mathfrak h_1(-R^{-2/3}x)-\mathfrak h_1(0)\big)
\end{equation*}
jointly in~$x$, where~$\mathfrak h_1$ is the time-one KPZ fixed point from height zero, in the normalization of~\cite[Theorem~1.19]{DV}. The local Brownian theorem~\cite[Theorem~4.14]{MQR} gives convergence in finite-dimensional distributions to~$B$. Tightness follows from~\eqref{eq:Holder}. Lemma~\ref{lem:pass} gives~\textup{(i)} for every admissible horizon.
\end{proof}`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:17:11</summary>

````text
<current_time_reminder>It is 2026-12-13 18:17:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:17:16*

````text
exec
await eval(load('ap'))(7,[[String.raw`0\mathrel{}\mathclose{}\mathpunct{;} `, '0; ']])
await eval(load("k"))("curl -fsSL --max-time 6 https://mempool.space/api/blocks/tip/height; echo; ls -l alt/src |tail -8; grep -n '^\\\\section' ../extended-v1.tex|tail -10")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


980008
-rw-r-----+ 1 scott scott 3840 Dec 13 18:11 00.tex
-rw-r-----+ 1 scott scott 3960 Dec 13 18:11 01.tex
-rw-r-----+ 1 scott scott 6103 Dec 13 18:12 02.tex
-rw-r-----+ 1 scott scott 5242 Dec 13 18:13 03.tex
-rw-r-----+ 1 scott scott 6130 Dec 13 18:13 04.tex
-rw-r-----+ 1 scott scott 6175 Dec 13 18:14 05.tex
-rw-r-----+ 1 scott scott 6008 Dec 13 18:16 06.tex
-rw-r-----+ 1 scott scott 5270 Dec 13 18:17 07.tex
6159:\section{Direction estimates at an interior vertex}\label{geom:sec}
6241:\section{Counting visits in the presence of ties}\label{split:sec}
6351:\section{Removing the power loss}\label{occ:sec}
6538:\section{Extending a geodesic in both directions}\label{doub:sec}
6670:\section{Coalescence in a strip and in the plane}\label{join:sec}
6820:\section{Infinite paths in a fixed direction}\label{ray:sec}
6988:\section{Returning to a revealed column}\label{site:sec}
7167:\section{Testing many possible endpoints at once}\label{col:sec}
7264:\section{A lower bound at a prescribed column}\label{fix:sec}
7504:\section{Brownian motion at the two ends of a trip}\label{bm:sec}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:17:16</summary>

````text
<current_time_reminder>It is 2026-12-13 18:17:16 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:17:24 UTC

The forward and reverse implications are written. One distinction matters for the shape conclusion. The proof gives \(H(hu)/H(h)\to u^2\) for the error \(H\) above the tangent. That ratio still allows a slowly varying factor. Planar’s stronger regularity claim would fix the units independently of scale.

*Tool call — 2026-12-13 18:17:53*

````text
exec
await eval(load("af"))(8,String.raw`\section{How much of the Gaussian comparison is needed?}\label{sec:prices}

Here is one route from the inputs in~\cite{P} to the single profile in Theorem~\ref{th:main}. Suppose~\eqref{eq:tail}--\eqref{eq:curv} hold, and assume
\begin{equation}\label{eq:nd}
 \liminf_n n^{-2/3}\Var[T(0,(n,\nearest{n\theta}))]>0\,.
\end{equation}
For~$n=k^{20}$ choose just one integer~$M_n$ with~$M_n/n\to\infty$ and one number~$\sigma_n\in[0,C]$. For every fixed finite list of distinct~$x_i\in\R$ and prices~$u_i\in\R$, suppose
\begin{equation}\label{eq:prices}
 \E\left[\min_i\left\{u_i+\frac{U_{M_n}(\nearest{n^{2/3}x_i})}{n^{1/3}}\right\}\right]
 -\E\left[\min_i\{u_i+\sigma_n W(x_i)\}\right]\longrightarrow0\,.
\end{equation}
Only the tilt~$p$ is used. In particular~\cite[(22.15)]{P} for the ordinary strip gives~\eqref{eq:prices}, by Brownian scaling and rounding.

\begin{corollary}\label{cor:units}
Under these assumptions~$\liminf\sigma_n>0$. For every integer~$n$ use the coefficient at the nearest twentieth power in~\eqref{eq:units}. Then~$K^{(n)}\Rightarrow\LL$. If~$M_n\ge n^{1+\zeta}$ and the comparison has error~$O(n^{-\beta})$ for just two zero prices at~$0,w$ in lattice units, uniformly in~$n^{2/3}/3\le w\le 2n^{2/3}$, for some~$\zeta,\beta>0$, then~$\sigma_n$ has a positive limit.
\end{corollary}

\begin{proof}
Along a subsequence with~$\sigma_n\to\sigma$,~\eqref{eq:profile} gives tightness of the rescaled profiles in~\eqref{eq:prices} and uniform integrability at fixed points. In every subsequential limit~$V$, include the origin at price~$u$ and differentiate the limiting identity from the right at~$u=0$. This recovers~$\PP(V(x_i)>-u_i\text{ for all }i)$ for arbitrary nonzero sites. Thus~$V\law\sigma W$.

\step{Excluding zero}
Suppose~$\sigma=0$. Use transverse unit one and height unit~$r_n$, which corresponds to using~$\sqrt2 r_n$ in place of~$\sigma$ in~\eqref{eq:units}. Take a subsequential limit~$K$. By~\eqref{eq:fixed}--\eqref{eq:comp} now~$Q_R\Rightarrow0$. Passing to the limit in~\eqref{eq:invar} shows that~$S_t=\sup_y K_t(x,y)$ is constant in~$x$ almost surely for each~$t$. Its mean and variance are additive in~$t$ by composition and independence. Since~$\|S_t\|_{L^2}\le C t^{1/3}$ by the geometry, applying additivity to~$nt$ as~$n\to\infty$ gives~$S_t=0$ almost surely.

Choose the leftmost maximizing endpoint from zero and call its displacement~$Z_t$. It exists by the upper parabola and continuity, and is measurable by testing maxima on compact intervals. Every maximizing displacement is bounded in absolute value by a common random variable of second norm at most~$C t^{2/3}$, since its reward is zero. Join~$n$ successive such choices on independent slabs of length~$t$, starting each at the preceding endpoint. Their displacements are independent copies by spatial stationarity. The sum is maximizing, so~$n|\E[Z_t]|\le C(nt)^{2/3}$ and hence~$\E[Z_t]=0$. Join instead~$n$ slabs of duration~$t/n$. The resulting displacement has second moment at most~$C n(t/n)^{4/3}\to0$. Its reward over time~$t$ is zero, so~$K_t(0,0)=0$ almost surely by continuity. At~$t=1$ this contradicts~\eqref{eq:nd} by~\eqref{eq:tail} and convergence of second moments.

Thus~$\sigma$ is positive on every convergent subsequence of coefficients. The same profile limit holds on passing from a twentieth power to integers having it as their nearest twentieth power, keeping the horizon fixed. Indeed the scale ratios tend to one. Theorem~\ref{th:main} and Lemma~\ref{lem:pass} prove convergence in the stated units.

\step{Fixing the coefficient}
For the two-site test take the Brownian comparison at the actual lattice positions, so the Brownian increment in unscaled units has variance~$\sigma_n^2 w$. Since~$U_{M_n}(w)$ is centered, the rate gives
\begin{equation*}
 \sqrt{\frac{\pi}{2w}}\,\E[|U_{M_n}(w)|]=\sigma_n+O(n^{-\beta})\,.
\end{equation*}
Compare two twentieth powers~$n\le n'\le 2n$ with the same~$w=\nearest{n^{2/3}}$. Apply~\eqref{eq:L1} at the two horizons with~$A=n^{\zeta/6}$. After division by~$\sqrt w$ the error is~$O(n^{-\zeta/6})$, irrespective of which horizon is longer. Thus~$|\sigma_n-\sigma_{n'}|\le C n^{-\min(\beta,\zeta/6)}$. Chaining with ratios in~$[3/2,2]$ up to the last step proves convergence.
\end{proof}

All estimates in this last step are uniform under uniform hypotheses. When the horizons are independent of direction, the limiting coefficient is continuous on any interval of such directions. Indeed~$p$ is continuous there by convexity and differentiability. For fixed~$N,i$,~$F_{N,p}(i)$ is finite and concave on an open interval about these tilts, almost surely, by the terminal cost bound at enclosing tilts. Thus the two-site expectations are continuous by~\eqref{eq:profile}. They converge uniformly after normalization.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:17:53</summary>

````text
<current_time_reminder>It is 2026-12-13 18:17:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:17:56*

````text
exec
let r=await tools.web__run({find:[{ref_id:"turn188search1",pattern:"doi.org"}],response_length:"short"});text(JSON.stringify(r).slice(0,2000))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

"Inequalities with applications to percolation and reliability | Journal of Applied Probability | Cambridge Core (https://www.cambridge.org/core/journals/journal-of-applied-probability/article/abs/inequalities-with-applications-to-percolation-and-reliability/C6084209E58C01DDC8CA9221862C0AD8)\nciteturn189view0 [wordlim: 200] Crawled: today; Content type: text/html; Source: find({\"ref_id\":\"turn188search1\",\"pattern\":\"doi.org\"}); Total lines: 894\nL527: [9] Durrett, R. (1984) Oriented percolation in two dimensions. Ann. Prob. 12.【309†CrossRef†dx.doi.org】【310†Google Scholar†scholar.google.com】\nL528: \nL529: [10]\nL530: \nL531: [10] Fortuin, C. M., Kasteleyn, P. W. and Ginibre, J. (1971) Correlation inequalities on some partially ordered sets. Commun. Math. Phys. 22, 89–103.【311†Google Scholar†scholar.google.com】\nL532: \nL533: [11]\nL534: [11] Hammersley, J. M. (1957) Percolation processes. Lower bounds for the critical probability. Ann. Math. Statist. 28, 790–795.【312†CrossRef†dx.doi.org】【313†Google Scholar†scholar.google.com】\nL535: \nL536: [12]\nL537: \nL538: [12] Hammersley, J. M. (1961) Comparison of atom and bond percolation processes. J. Math. Phys. 2, 728–733.【314†CrossRef†dx.doi.org】【315†Google Scholar†scholar.google.com】\nL539: \nL540: [13]\nL541: [13] Harris, T. E. (1960) A lower bound for the critical probability in a certain percolation process. Proc. Camb. Phil. Soc. 56, 13–20.【316†CrossRef†dx.doi.org】【317†Google Scholar†scholar.google.com】\nL542: \nL543: [14]\nL544: \nL545: [14] Kesten, H. (1982) Percolation Theory for Mathematicians. Birkhauser, Boston.【318†Google Scholar†scholar.google.com】\nL546: \nL547: [15]\nL548: \nL549: [15] Kesten, H. (1984) Aspects of first-passage percolation. St Flour Summer School in Probability.【319†Google Scholar†scholar.google.com】\nL550: \nL551: [16]\nL552: [16] Marshall, A. W. and Shaked, M. (1982) A class of multivariate new better than used distributions. Ann. Prob. 10, 259–264.【320†CrossRef†dx.doi.org】【321†G
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:17:58</summary>

````text
<current_time_reminder>It is 2026-12-13 18:17:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:18:01*

````text
exec
let r=await tools.web__run({open:[{ref_id:"turn188search1",lineno:480}],response_length:"short"});text(r.split('\n').filter(t=>/doi.org|reliability|556/.test(t)).join("\n"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Inequalities with applications to percolation and reliability | Journal of Applied Probability | Cambridge Core (https://www.cambridge.org/core/journals/journal-of-applied-probability/article/abs/inequalities-with-applications-to-percolation-and-reliability/C6084209E58C01DDC8CA9221862C0AD8)
L424: # Inequalities with applications to percolation and reliability
L463: A probability measure μ on ℝ n + is defined to be strongly new better than used (SNBU) if 【291†Image†static.cambridge.org】 for all increasing subsets 【292†Image†static.cambridge.org】. For n = 1 this is equivalent to being new better than used (NBU distributions play an important role in reliability theory).
L465: Applications are given to reliability and percolation. The latter are based on a new inequality for Bernoulli sequences, going in the opposite direction to the FKG–Harris inequality. The main application (3.15) gives a lower bound for the tail of the cluster size distribution for bond-percolation at the critical probability. Further applications are simplified proofs of some known results in percolation.
L482: 【296†Journal of Applied Probability】 , 【297†Volume 22】 , 【298†Issue 3】 , September 1985, pp. 556 - 569
L484: DOI: 【299†https://doi.org/10.2307/3213860 [Opens in a new window]†doi.org】
L498: [1] Ahlswede, R. and Daykin, D. E. (1979) Inequalities for a pair of maps S × S ? S with S a finite set. Math. Z. 165, 269–289.【300†CrossRef†dx.doi.org】【301†Google Scholar†scholar.google.com】
L527: [9] Durrett, R. (1984) Oriented percolation in two dimensions. Ann. Prob. 12.【309†CrossRef†dx.doi.org】【310†Google Scholar†scholar.google.com】
L534: [11] Hammersley, J. M. (1957) Percolation processes. Lower bounds for the critical probability. Ann. Math. Statist. 28, 790–795.【312†CrossRef†dx.doi.org】【313†Google Scholar†scholar.google.com】
L538: [12] Hammersley, J. M. (1961) Comparison of atom and bond percolation processes. J. Math. Phys. 2, 728–733.【314†CrossRef†dx.doi.org】【315†Google Scholar†scholar.google.com】
L541: [13] Harris, T. E. (1960) A lower bound for the critical probability in a certain percolation process. Proc. Camb. Phil. Soc. 56, 13–20.【316†CrossRef†dx.doi.org】【317†Google Scholar†scholar.google.com】
L552: [16] Marshall, A. W. and Shaked, M. (1982) A class of multivariate new better than used distributions. Ann. Prob. 10, 259–264.【320†CrossRef†dx.doi.org】【321†Google Scholar†scholar.google.com】
L556: [17] Mcdiarmid, C. J. H. (1981) General percolation and random graphs. Adv. Appl. Prob. 13, 40–60.【322†Google Scholar†scholar.google.com】
L567: [20] Seymour, P. W. and Welsh, D. J. A. (1978) Percolation probabilities on the square lattice. Ann. Discrete Math. 3, 227–245.【325†CrossRef†dx.doi.org】【326†Google Scholar†scholar.google.com】
L582:   * 【328†CrossRef†doi.org】
L588:   * 【330†CrossRef†doi.org】
L595:   * 【332†CrossRef†doi.org】
L601:   * 【334†CrossRef†doi.org】
L608:   * 【336†CrossRef†doi.org】
L614:   * 【338†CrossRef†doi.org】
L621
… [226 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:18:02</summary>

````text
<current_time_reminder>It is 2026-12-13 18:18:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:18:12*

````text
exec
let refs=await eval(load("kr"))("src/11.tex")
refs=refs.replace('16\\baselineskip','21\\baselineskip').replace(String.raw`\bibitem[DOV]`,String.raw`\bibitem[BK]{BK} J.~van den Berg and H.~Kesten,
\emph{Inequalities with applications to percolation and reliability},
J.\ Appl.\ Probab.\ \textbf{22} (1985), 556--569.
\href{https://doi.org/10.2307/3213860}{doi:10.2307/3213860}.

\bibitem[DOV]`).replace(/\\bibitem\[DZ\](.|\n)*?(?=\\bibitem\[MQR\])/,String.raw`\bibitem[E]{E} \emph{Fluctuations and curvature in planar first-passage percolation}.
Extended version, 201 pp. Section on infinite paths in a fixed direction.
PDF SHA-256 digest\par
{\ttfamily\footnotesize 97cbd3b4f4b44bf4b07e9b7ab157aedc95a6cc711e359d7138be6b7ef19654c5}

\bibitem[L]{L} \emph{From planar first-passage percolation to the directed landscape}.
Companion manuscript, version of 13 December 2026, 28 pp.
PDF SHA-256 digest\par
{\ttfamily\footnotesize fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c}

`)
await eval(load('af'))(9,refs);await eval(load('abuild'))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.3 seconds
Output:


Overfull \hbox (0.297pt too wide) in paragraph at lines 132--134
Output written on boundary.pdf (13 pages, 357719 bytes).
Pages:           13
File size:       357719 bytes
punc boundary 184 (3.6)]{L}, compare the logarithms of -- (\lambda^2+\mu^2)+(\lambda+\mu)D(0)+uU\big) -- and the same expression with~$Y$ at the two e
punc boundary 227 , convexity and~\eqref{eq:curv} give -- _h(z)\ge z_1\big(c u(z)^2-C|h|\,|u(z)|\big) -- for small~$|h|,|u(z)|$. Use secants to~$0$ an
punc boundary 242 r in the strip, every visit~$w$ with -- 
 |w|\ge C l |u(z)|^{12}+Z -- lies in a prescribed small forward cone about
punc boundary 257 e. Then~\eqref{eq:subgradient} gives -- 
 |u(w)|\le A |h|+C_{D_0} |w|^{-1/4} -- with~$A$ independent of~$D_0$. Choose~$D_0$ s
punc boundary 433 f optimal heights, on the good event -- 
 \Delta G_+\le \Delta G\le\Delta G_- -- for all three problems. The outer differences
punc boundary 509  scaling~\cite[Lemma~10.2]{DOV} give -- hfrak h_1(-R^{-2/3}x)-\mathfrak h_1(0)\big) -- jointly in~$x$, where~$\mathfrak h_1$ is the 
alt/out/boundary.pdf 13 pages, 75 named destinations, Counter({'good': 138, 'urls': 4})
23 em or fewer chars on last line of a page [(1, '1'), (4, 'count.'), (9, '∆G+ ≤ ∆G ≤ ∆G−'), (11, 'scaling and rounding.'), (12, 'after normalization.')]
Possible artifacts []
p2 links to sections [11]
short pages [(13, 27)]
bad links []

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:18:14</summary>

````text
<current_time_reminder>It is 2026-12-13 18:18:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:18:18*

````text
exec
await eval(load('k'))("nl -ba alt/out/boundary.tex|sed -n '124,136p'; awk 'BEGIN{RS=\"\\f\"}{split($0,a,\"\\n\"); print NR,length(a),substr($0,1,145),\" ... \",substr($0,length($0)-143)}' alt/out/full.txt; cat /home/scott/FPP-fluctuations/AGENTS.md |head -35",1820)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 1906)
Total output lines: 145

   124	 V_n(x)=\frac{T((0,i),v_M)-T(0,v_M)+pi}{n^{1/3}}\,.
   125	\end{equation}
   126	The correction is positive for~$pi>0$ because the transverse displacement decreases by~$i$. Interpolate linearly. Write~$W$ for standard two-sided Brownian motion of variance parameter one.
   127	
   128	Given~$\sigma>0$, set
   129	\begin{equation}\label{eq:units}
   130	 r_n=n^{2/3}H(n^{-1/3})\,,\qquad
   131	 a_n=\left(\frac{\sigma^2}{2r_n^2}\right)^{1/3}\,,\qquad b_n=r_n a_n^2\,.
   132	\end{equation}
   133	Use~$P(z)=z_2-\theta z_1$, $\ell(z)=z_1 g(\theta)+p P(z)$ and send a lattice site~$u$ to~$(x,s)=(P(u)/(a_n n^{2/3}),u_1/n)$. For~$u,v$ with images~$(x,s),(y,t)$ put
   134	\begin{equation}\label{eq:kernel}
   135	 K^{(n)}(x,s;y,t)=\frac{\ell(v-u)-T(u,v)}{b_n n^{1/3}}\,.
   136	\end{equation}
1 55               One boundary profile determines the directed landscape
                                                   Abstract
           Fix a  ...  oice of Mn /n → ∞.
 (ii) K (n) ⇒ L, the directed landscape of [DOV], on {s < t}.



                                                          1

2 56 2 The current is determined by the increments                                                       2


Both convergences are in law for local un  ...  ends. Their difference converges analytically near
zero to a sum of a function of λ and a function of µ. Indeed, the convergence argument there

3 53 2 The current is determined by the increments                                                           3


restricts the maxima defining D(x) fo  ...  current is exactly td2 /4. A fixed change of time
preserves the geometric and local approximation hypotheses after adjusting constants. For the

4 55 3 Geometry from one tangent                                                                               4


latter, cover an interval by bounde  ...                                        √
about zero a free cost error from the norm at most CD0 r. This follows by (1.1) and a polynomial
count.

5 60 3 Geometry from one tangent                                                                                 5


  Take successive visits w, z ′ i  ...                                                                                              (3.8)

One may specify the final rectangle instead.

6 54 3 Geometry from one tangent                                                                        6


Proof. Connections to a rectangle. From ze  ...  rement. These decreasing events have edge-disjoint
witnesses. Their joint occurrence with such witnesses has probability bounded by the product

7 54 3 Geometry from one tangent                                                                            7


by the van den Berg–Kesten inequality   ...  ), h = u(zj+1 ).
Then
                          −1/3
                |h| ≤ 2D2 |u(zj )| ,         g(zj ) 
… [4374 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:18:18</summary>

````text
<current_time_reminder>It is 2026-12-13 18:18:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:18:23*

````text
exec
await eval(load("apages"))(1,4,595)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:18:24</summary>

````text
<current_time_reminder>It is 2026-12-13 18:18:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:18:28*

````text
exec
await eval(load("apages"))(5,8,590)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:18:29</summary>

````text
<current_time_reminder>It is 2026-12-13 18:18:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:18:32*

````text
exec
await eval(load("apages"))(9,12,645);await eval(load("apages"))(13,13,530)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:18:33</summary>

````text
<current_time_reminder>It is 2026-12-13 18:18:33 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:18:51</summary>

**Checking proof edge cases**

**Checking quadratic proof**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:18:57</summary>

**Checking Busemann terminology**

</details>

*Tool call — 2026-12-13 18:18:59*

````text
exec
text(await tools.clock__curr_time({}));await eval(load("k"))("ls ../book/audit | head -40; grep -n -E 'draft|errata|open|unsure|unverified' /home/scott/FPP-fluctuations/research/LANDSCAPE.md|head; grep -n '^(#\\+|.*\\?)' status.md|head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 18:18:59 UTC"}
fable-v1-report.md
fable-v1.err
fable-v1.jsonl
notation-v1.md
opus-v1-report.md
opus-v1.err
opus-v1.jsonl
request-v1.md
simplify-v2
v1
7:This is a proposed proof, checked by its drafter. It has no independent referee report or Lean certification. The earlier lattice manuscript is frozen. Its estimates are **hypotheses** in this paper. The dependence on the long-strip Brownian comparison is particularly important. The one-third exponent by itself does not give the transition law.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:19:00</summary>

````text
<current_time_reminder>It is 2026-12-13 18:19:00 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:19:03 UTC

The supplement is 13 pages in its first build. I’m checking the argument against the original paper’s hypotheses and reviewing the rendered pages. The 28-page paper and Planar v3 remain unchanged. The first Bitcoin commitment is in block 980006, and the calendar is waiting for confirmations.

*Tool call — 2026-12-13 18:19:33*

````text
exec
let a=eval(load('ap')),s=String.raw
await a(1,[
[s`Fix a destination far along a ray in planar first-passage percolation. Vary the starting point on a transverse line. We show that a Brownian limit for this single profile is equivalent to convergence of the entire passage field to the directed landscape. We assume a pointwise tail bound on the one-third scale and two quadratic bounds on the shape at the chosen direction. We allow the curvature to vary with scale. The proof uses the continuum identification theorem of~\cite{L}. We show that its current identity follows, up to a change of time, from invariance at zero slope.`,s`In planar first-passage percolation, fix a distant destination and vary the start along a transverse line. A Brownian limit for this profile is equivalent to convergence of the entire passage field to the directed landscape. We assume a pointwise tail bound on the one-third scale and two quadratic bounds on the shape at one tangent. We also show that the current identity in the continuum criterion of~\cite{L} follows, up to a change of time, from invariance at zero slope.`],
[s`In particular~$p=g'(\theta)$. Only this one tangent is prescribed.

Take integers~$M=M_n$ with~$M/n\to\infty$ and a deterministic destination~$v_M=(M,\nearest{M\theta})$. At~$x=i/n^{2/3}$, $i\in\Z$, define`,s`In particular~$p=g'(\theta)$. Take integers~$M=M_n$ with~$M/n\to\infty$ and a destination~$v_M=(M,\nearest{M\theta})$. Here~$\nearest{\cdot}$ denotes nearest integer. At~$x=i/n^{2/3}$, $i\in\Z$, set`],
[s`The correction is positive for~$pi>0$ because the transverse displacement decreases by~$i$. Interpolate linearly. Write~$W$ for standard two-sided Brownian motion of variance parameter one.

Given~$\sigma>0$, set`,s`Interpolate linearly. Let~$W$ be standard two-sided Brownian motion. For~$\sigma>0$ set`],
[s`Use~$P(z)=z_2-\theta z_1$, $\ell(z)=z_1 g(\theta)+p P(z)$ and send a lattice site~$u$ to~$(x,s)=(P(u)/(a_n n^{2/3}),u_1/n)$. For~$u,v$ with images~$(x,s),(y,t)$ put`,s`Put~$P(z)=z_2-\theta z_1$ and~$\ell(z)=z_1g(\theta)+pP(z)$. Send~$u$ to~$(x,s)=(P(u)/(a_n n^{2/3}),u_1/n)$ and~$v$ to~$(y,t)$ by the same rule. Define`],
[s`Under~\eqref{eq:tail} and~\eqref{eq:curv} the following are equivalent.`,s`Under~\eqref{eq:tail} and~\eqref{eq:curv} the following are equivalent for convergence in law locally uniformly.`],
[s`Both convergences are in law for local uniform convergence. If either holds then~\textup{(i)} holds for every such choice, and`,s`If either holds then~\textup{(i)} holds for every such choice, and`],
[s`Theorem~\ref{th:main} isolates the probabilistic input in the lattice application of~\cite{L}. A one-point bound such as~\eqref{eq:tail} leaves open the law of the increments in~\eqref{eq:pin}. Section~\ref{sec:prices} explains how a special case of the comparison in~\cite[(22.15)]{P} supplies this law. The proof of the equivalence itself uses no such comparison. It has two main steps. An order argument compares all distant horizons with a single finite strip. In the continuum, a small-time calculation determines the mean height change from invariance of the increments alone.`,s`The pointwise bound~\eqref{eq:tail} leaves open the joint law of the increments in~\eqref{eq:pin}. Section~\ref{sec:prices} explains how a special case of~\cite[(22.15)]{P} supplies this law. For the equivalence itself we use two ideas. An order argument compares all distant horizons with one finite strip. In the continuum a small-time calculation determines the mean height change from invariance of the increments alone.`]
])
await a(2,[
[s`Here are details of the use of~\cite[Lemmas~3.2 and~3.3]{L}, both proved before the current is used. With~$U$ in place of the maximum in~\cite[(3.6)]{L}, compare the logarithms of`,s`Apply~\cite[Lemmas~3.2 and~3.3]{L}, which use no current identity. With~$U$ in place of the maximum, the expectation in~\cite[(3.6)]{L} becomes`],
[s` \E\exp\big(\lambda X(-R)+\mu X(R)-R(\lambda^2+\mu^2)+(\lambda+\mu)D(0)+uU\big)
\end{equation*}
and the same expression with~$Y$ at the two ends. Their difference converges analytically near zero`,s` \E\left[\exp\big(\lambda X(-R)+\mu X(R)-R(\lambda^2+\mu^2)+(\lambda+\mu)D(0)+uU\big)\right]\,.
\end{equation*}
Subtract from its logarithm the logarithm with~$Y$ at the two ends. The difference converges analytically near zero`],
[s`The same is true with~$D(0)$ in place of~$U$.`,s`The same holds with~$D(0)$ in place of~$U$.`],
[s`The fourth moments and summable errors above for~$D(0)$ are uniform. The expectation at radius one is uniformly bounded as well.`,s`Thus the fourth moments, summable errors and radius-one bound above are uniform.`],
[s`A fixed change of time preserves the geometric and local approximation hypotheses after adjusting constants. For the latter, cover an interval by boundedly many rescaled intervals and enlarge the radius parameter by a fixed factor if needed. This proves the joint identity.`,s`The geometric and locality estimates persist. Cover each interval by boundedly many rescaled intervals and enlarge the radius parameter by a fixed factor if needed.`]
])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:19:33</summary>

````text
<current_time_reminder>It is 2026-12-13 18:19:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:20:05*

````text
exec
let a=eval(load('ap')),s=String.raw
await a(3,[
[s`only`,s`only`].map(()=>s`We derive`),
[s`These connections cost at most`,s`These connections cost at most`],
[s`Some arguments follow~\cite[Sections~18--19]{P}. There is a reason for giving the details in this setting. Two chords close to the given direction can have the same support. To compare their slopes we will use a sufficiently large, fixed ratio of lengths.`,s`We adapt arguments of~\cite[Sections~18--19]{P}. Two nearby directions may now have the same support. To separate them we use a large fixed ratio of lengths.`],
[s`The variable and constants may change, uniformly in the parameters under consideration. We write~$u(z)=P(z)/z_1$ when~$z_1>0$. For a support~$\ell_h$ at slope~$\theta+h$, convexity and~\eqref{eq:curv} give`,s`The constants may change at each use. Write~$u(z)=P(z)/z_1$ for~$z_1>0$. Let~$\ell_h$ be any support at slope~$\theta+h$. For small~$|h|,|u(z)|$, convexity and~\eqref{eq:curv} give`],
[s`|u(z)|\big)
\end{equation}
for small~$|h|,|u(z)|$. Use secants to~$0$ and~$2h$ in~$H$.`,s`|u(z)|\big)\,.
\end{equation}
Indeed use secants to~$0$ and~$2h$ in~$H$.`],
[s`This follows by compactness, since a second ray of equality would contradict~\eqref{eq:curv}.`,s`A second ray of equality would contradict~\eqref{eq:curv}. This gap and the vertical gap are uniform by compactness, since~\eqref{eq:curv} persists at limiting slopes and tilts.`],
[s`For a minimizing path from zero to~$z$, free or in the strip, every visit~$w$ with`,s`For a minimizing path from zero to~$z$, free or in the strip, every visit~$w$ lies in a prescribed small forward cone about~$(1,\theta)$ whenever`],
[s` |w|\ge C l |u(z)|^{12}+Z
\end{equation}
lies in a prescribed small forward cone about~$(1,\theta)$. The constants`,s` |w|\ge C l |u(z)|^{12}+Z\,.
\end{equation}
The constants`],
[s`Take successive visits~$w,z'$`,s`Take two visits~$w,z'$`],
[s` |u(w)|\le A |h|+C_{D_0} |w|^{-1/4}
\end{equation}
with~$A$ independent of~$D_0$. Choose~$D_0$`,s` |u(w)|\le A |h|+C_{D_0} |w|^{-1/4}\,.
\end{equation}
Here~$A$ is independent of~$D_0$. Choose~$D_0$`]
])
await a(4,[
[s`The initial link from zero has the same bounds at scale~$s$. A last link has bounded length.`,s`The initial link has the same bounds at scale~$s$. A final link has bounded length.`],
[s`Divide the time interval and each unit transverse band into squares of side at most~$\delta/10$ with~$\delta$ small and fixed.`,s`Tile the time interval times each unit transverse band by squares of side~$\delta/10$ with~$\delta$ small and fixed.`],
[s`at the first time~$|r|=1$, $|b|\ge D_1$, the scaled reduced cost falls to~$-a$ or below, or the walk ends.`,s`when~$|r|=1$ or~$|b|\ge D_1$, when the scaled reduced cost falls to~$-a$ or below, or at the end, whichever comes first.`],
[s`Substitution gives~\eqref{eq:walk} if~$k\le(j+v)/100$.`,s`For~$k\le(j+v)/100$ substitution gives~$A(\pi)/s^{1/3}\ge 3aj-6az_1/s-Cav$, which yields~\eqref{eq:walk}.`]])
await a(5,[
[s`This is the step that would be unjustified at a prescribed ratio of two.`,s`The large ratio ensures that~$C|h|\le c|u(z_j)|/2$ in~\eqref{eq:subgradient}.`],
[s`The two portions ending at~$z_{j+1}$ cost at least the sum of their free costs and at most~$D(0,z_{j+1})$ by substitution.`,s`The prefix to~$z_{j+1}$ costs at least the sum of the two free costs through~$z_j$, and at most~$D(0,z_{j+1})$ by substitution.`]
])
await a(6,[[s`By~\eqref{eq:sandwich} and the exchange of optimal heights, on the good event`,s`On the good event the extreme heights for~$G_+$ and~$G_-$ can be used to keep the corresponding optimizers above and below the band at every intermediate start. Thus~\eqref{eq:sandwich} gives for all three problems`],[s`\Delta G_-
\end{equation*}
for all three problems. The outer`,s`\Delta G_-\,.
\end{equation*}
The outer`]])
await a(7,[[s`If~$K=\LL$, time reversal with spatial reflection and scaling~\cite[Lemma~10.2]{DOV} give`,s`For~$K=\LL$, time reversal with spatial reflection and scaling~\cite[Lemma~10.2]{DOV} give the following equality in law of processes,`],[s`\mathfrak h_1(0)\big)
\end{equation*}
jointly in~$x$, where`,s`\mathfrak h_1(0)\big)\,,
\end{equation*}
where`]])
await eval(load("abuild"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.9 seconds
Output:






Output written on boundary.pdf (13 pages, 357311 bytes).
Pages:           13
File size:       357311 bytes
alt/out/boundary.pdf 13 pages, 75 named destinations, Counter({'good': 138, 'urls': 4})
23 em or fewer chars on last line of a page [(1, '1'), (4, '\x01'), (9, 'bn n1/3'), (10, 'n   bn'), (12, 'after normalization.')]
Possible artifacts []
p2 links to sections [11]
short pages [(13, 27)]
bad links []

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:20:07</summary>

````text
<current_time_reminder>It is 2026-12-13 18:20:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:20:10*

````text
exec
store("aends",`async()=>await eval(load('k'))("awk 'BEGIN{RS=\\"\\\\f\\"}{split($0,a,\\"\\\\n\\"); print NR,length(a),substr($0,95,119),\\" ... \\",substr($0,length($0)-133)}' alt/out/full.txt",1600)`);await eval(load('aends'))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

1 55                                  Abstract
           In planar first-passage percolation, fix a distant destination and  ...  n u ∈ R         (h ↓ 0) .        (1.6)
                       H(h)

                                                                1

2 53       2


   The ratio in (1.6) allows a slowly varying factor. When g ′′ (θ) exists, rn → g ′′ (θ)/2 and we
recover th  ...  Set (λ, µ) = (−d/2, d/2). At u = 0 both expectations are one. Differentiating the
difference of logarithms in u at zero proves (2.2).

3 52           3


Analyticity in the drift. The second expectation in (2.2) equals E[ϕ(Bd |J )] for real d and large R,
sin  ...  
of [P, Sections 18–19]. Two nearby directions may now have the same support. To separate them
we use a large fixed ratio of lengths.

4 51         4


    Write D(u, v) for passage time in the strip between the two columns, omitting vertical edges on
its fac  ...   w by
                               C|u(z)| 1 + (l/|w|)1/12 + CD0 |w|−1/4 .
                                                       

5 59             5


                                           −1/4
Indeed the geometric sum has ratio AD0            < 1.   ...   squares take anchors a distance δ in
time outside their centers at the same transverse coordinates. Use the preceding connections at

6 54     6


scale δs to extend any crossing at both ends. Subtracting these connection costs from the cost
between anchors   ...   N and |P (z)| ≤ BN 2/3 , B ≥ 1, or
a minimizer for FN,p (0), in which case take B = 1. At each fixed column 1 ≤ s ≤ N , all visits w

7 52          7


satisfy
                                     |P (w)| ≤ C(1 + B)C Zs2/3 .                                    ...  ior column costs at most Cw + Z ′′ including
the tilt, by the exponential moment. These comparisons prove the second bound of (3.10).

8 55        8


Corollary 3.4. The fields (1.5) are tight. Every subsequential limit satisfies the hypotheses
through (2.7)   ...  al heights yi , yj in (4.3),

                                     d(yj ) ≤ G(j) − G(i) ≤ d(yi ) .                              (4.4)

9 56             9


If yi > yj , the two heights can be exchanged and both remain optimal, by the same ordering and
equalit  ...                                                                       n Vn (an x) .
                                           bn n1/3

10 62     10


Since σ 2 an /b2n = 2, assertion (i) of Theorem A is equivalent to Ven ⇒ B. This follows by Brownian
scaling a  ...          n2/3
                                   F (v) = lim       H(an n−1/3 v) .
                                             n   bn

11 58         11


This is possible by convexity and (1.2). At each fixed T > 0, v ∈ R the point estimate and the
limit shape  ...  K. By (5.2)–(5.4) now QR ⇒ 0.
Passing to the limit in (5.5) shows that St = supy Kt (x, y) is constant in x almost surely for each t.

12 37     12


Its mean 
… [510 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:20:10</summary>

````text
<current_time_reminder>It is 2026-12-13 18:20:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:20:16*

````text
exec
await eval(load('k'))("sed -n '104,169p' alt/out/full.txt; grep -n -E 'Theorem A\\.|Under \\(1|The following|Note' alt/out/full.txt |head; tail -50 alt/out/full.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

by Lipschitz continuity from Y ◦ (x) = X(x) − D(x) + D(0). These are the only properties of the
test used there. Set (λ, µ) = (−d/2, d/2). At u = 0 both expectations are one. Differentiating the
difference of logarithms in u at zero proves (2.2).
3 Geometry from one tangent                                                                             3


Analyticity in the drift. The second expectation in (2.2) equals E[ϕ(Bd |J )] for real d and large R,
since Y ◦ is Brownian. It extends to an entire function of d by taking a fixed such R. The first
expectation converges locally uniformly in complex d. The same holds with D(0) in place of U . To
see this, compare radii R, R + 1 using the same restriction to [−R, R] at both radii, now without
clipping. With the restriction the expectations coincide by independence of the outer Brownian
increments. The replacements fail with probability at most C exp(−cR2 ) by [L, Lemma 3.2] and
its proof. The restricted D(0) lies between Kt (0, 0) and D(0), so has bounded fourth moment. On
compact sets in d the endpoint weights have fourth norms at most C exp(CR). Hölder’s inequality
gives a summable error.
    For real d, weighting X adds the drift d clip(y, −R, R). The parabolic upper bound [L, (2.3)]
and the competitor y = 0 permit passage to the limit, also in mean for the height. Indeed the
added drift is bounded by |d||y|, so the optimizing locations stay in a common random compact
interval at each fixed start. Thus analytic continuation gives the first identity in (2.1) for all d.
We have also shown that m(t, ·) is entire.
The third derivative. Composition, the first identity and independence give

                                   m(s + t, d) = m(s, d) + m(t, d) .                                (2.3)

The common height of the continuation passes through the infimum as an additive constant. It
need not be independent of its increments. By the geometric bounds and Brownian scaling,

                                  −Ct1/3 ≤ m(t, d) ≤ Ct1/3 + Ctd2 .                                 (2.4)

For the upper bound absorb |dy| into half the quadratic loss and take the supremum of Brownian
motion minus the remaining parabola. The lower bound tests zero. Hence m(t, d) = tm(1, d)
and 0 ≤ m(1, d) ≤ Cd2 .
                     f y) = t−1/3 Kt (t2/3 x, t2/3 y) at unit duration, write m(d)
   For the kernel K(x,                                                        e    = −E[K e ∗ Bd (0)]. Its
analytic bound on each complex disc is uniform in t. Indeed the estimates [L, (2.3), (2.4), (2.6),
(2.7)] at this scale have the very same constants, after rescaling the locations and the approximation
tolerance. The centered Brownian identity is preserved. The lower tail argument for D(0) in [L,
Lemma 3.2] therefore uses one fixed separation and one fixed positive success probability. Thus
the fourth moments, summable errors and radius-one bound above are uniform.
   Brownian scaling g
… [4948 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:20:16</summary>

````text
<current_time_reminder>It is 2026-12-13 18:20:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:20:43*

````text
exec
let a=eval(load('ap')), s=String.raw
await a(3,[[s`\section{Geometry`,s`\Needspace{11\baselineskip}
\section{Geometry`],[s`We derive the geometric estimates used below directly from~\eqref{eq:tail}--\eqref{eq:curv}. We adapt arguments of~\cite[Sections~18--19]{P}.`,s`We derive the geometric estimates from~\eqref{eq:tail}--\eqref{eq:curv}, adapting arguments of~\cite[Sections~18--19]{P}.`]])
await a(5,[[s`\subsection{The beginning`,s`\Needspace{16\baselineskip}
\subsection{The beginning`]])
await a(7,[[s`\section{From one`,s`\Needspace{12\baselineskip}
\section{From one`],[s`The constant is uniform since the physical slopes tend to the chosen direction.`,s`The constant is uniform since the difference between the physical slope and~$\theta$ tends to zero.`]])
await a(8,[[s`In particular~\cite[(22.15)]{P} for the ordinary strip gives~\eqref{eq:prices}, by Brownian scaling and rounding.`,s`In particular the ordinary strip assertion of~\cite[(22.15)]{P} gives~\eqref{eq:prices}, by Brownian scaling and rounding. Its scales satisfy~$Q_n\asymp n^{1/3}$ and~$W_n\asymp n^{2/3}$ under~\eqref{eq:curv}, so the spacing condition holds for every fixed list of distinct sites.`],[s`If~$M_n\ge n^{1+\zeta}$ and the comparison has error~$O(n^{-\beta})$ for just two zero prices at~$0,w$ in lattice units, uniformly in~$n^{2/3}/3\le w\le 2n^{2/3}$, for some~$\zeta,\beta>0$, then~$\sigma_n$ has a positive limit.`,s`Suppose also~$M_n\ge n^{1+\zeta}$ and the error in~\eqref{eq:prices} is~$O(n^{-\beta})$ for two zero prices at~$0,w/n^{2/3}$, uniformly in integers~$n^{2/3}/3\le w\le 2n^{2/3}$, for some~$\zeta,\beta>0$. Then~$\sigma_n$ has a positive limit.`]])
await eval(load('af'))(6,s`
\begin{corollary}\label{cor:infinite}
For fixed~$\theta$ the limits~$U_\infty(i)=\lim_{N\to\infty} U_N(i)$ exist in every finite~$L^q$ in the given environment. The centered pinned costs~$J_N(i)$ have the same limits.
\end{corollary}

\begin{proof}
For fixed~$w$ take~$A=N^{1/6}$ in~\eqref{eq:L1}. This gives the Cauchy property in~$L^1$, hence in every finite~$L^q$ by~\eqref{eq:profile}. By~\eqref{eq:tv},~$J_N(i)-U_N(i)\to0$ in probability. Its moments at fixed~$i$ are uniformly bounded in~$N$, since the starts can be joined through the first interior column.
\end{proof}`,true)
await a(7,[[s`In the third assertion the limit in~$R$ is taken in the continuum.`,s`In the third assertion the limit in~$R$ is taken in the continuum. One may also replace~$M_n$ in the second assertion by infinity, using Corollary~\ref{cor:infinite}.`],[s`This proves both implications between the last two assertions.`,s`This proves both implications between the last two assertions. The same proof applies to the infinite profile by passing to the limit at fixed~$n,N$ in~\eqref{eq:L1}.`]])
await eval(load('abuild'))()
await eval(load('aends'))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.9 seconds
Output:







Output written on boundary.pdf (13 pages, 359680 bytes).
Pages:           13
File size:       359680 bytes
alt/out/boundary.pdf 13 pages, 76 named destinations, Counter({'good': 145, 'urls': 4})
23 em or fewer chars on last line of a page [(1, '1'), (6, 'j≥1'), (8, 'y'), (10, 'n'), (11, 'n'), (12, 'proves convergence.')]
Possible artifacts []
p2 links to sections [11]
short pages []
bad links []

1 55                                  Abstract
           In planar first-passage percolation, fix a distant destination and  ...  n u ∈ R         (h ↓ 0) .        (1.6)
                       H(h)

                                                                1

2 53       2


   The ratio in (1.6) allows a slowly varying factor. When g ′′ (θ) exists, rn → g ′′ (θ)/2 and we
recover th  ...  Set (λ, µ) = (−d/2, d/2). At u = 0 both expectations are one. Differentiating the
difference of logarithms in u at zero proves (2.2).

3 46           3


Analyticity in the drift. The second expectation in (2.2) equals E[ϕ(Bd |J )] for real d and large R,
sin  ...  mates persist. Cover each interval by boundedly many rescaled intervals and enlarge
the radius parameter by a fixed factor if needed.

4 56         4


3      Geometry from one tangent
We derive the geometric estimates from (1.1)–(1.2), adapting arguments of   ...  he gap off that cone.
Then (3.2) gives
                                  |u(w)| ≤ A|h| + CD0 |w|−1/4 .                          (3.6)

5 62             5


                                                                 1/12
Here A is independent of D0 . Cho  ...  me bounds at scale s. A final link has
bounded length. By (1.2) and the norm bound, the deterministic reduced cost of each link is at

6 55     6


         1/3
most Crj , adjusting constants at bounded scales. There are at most C exp(Cj) links at level j,
in  ...       ≤ C ′ exp(−c′ v) .
                          X
                      C       (CD1 )j C exp(−cD1ω )
                          j≥1

7 51          7


Fix D1 large. Rounding s up and using the first admissible scale at smaller lengths changes only
constants  ...  en cost at most cw2 /(3lj ). The
logarithmic errors together cost less than the same amount if the three Z’s are below (b 2j )δ for a

8 56          8


                                 2/3
small fixed δ > 0. Indeed |w|/lj > b 2j and its square dominates any   ...                   G(i) = min{DN (i, y) + f (y)} .                              (4.3)
                                                y

9 54             9


For GM,p with M > N , use the optimal continuation from (N, y) to the final face with terminal
price −p  ...  − G+ )(−w)). Stationarity of FN,q gives E[L] =
4wδ. Since UM , UN vanish at zero, this proves (4.2) on the good event. On the comple-

10 61     10


ment use Cauchy–Schwarz and (3.10). Indeed linear interpolation and Kolmogorov’s criterion
                     ...       
             
… [916 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:20:45</summary>

````text
<current_time_reminder>It is 2026-12-13 18:20:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:21:04</summary>

**Editing P(z) notation**

**Adding cone-uniformity line**

</details>

*Tool call — 2026-12-13 18:21:05*

````text
exec
text(await tools.clock__curr_time({}));await eval(load('k'))("grep -nE '\\\\begin\\{(lemma|corollary|maintheorem|proposition)\\}|\\\\(section|subsection)\\{' alt/out/boundary.tex; git -C /home/scott/FPP-fluctuations status -sb | head; curl -sSf --max-time 5 https://mempool.space/api/blocks/tip/height;echo")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

{"current_time":"2026-12-13 18:21:05 UTC"}
108:\section{A test with one destination}\label{sec:one}
135:\begin{maintheorem}\label{th:main}
151:\section{The current is determined by the increments}\label{sec:current}
159:\begin{maintheorem}\label{th:rigid}
213:\section{Geometry from one tangent}\label{sec:geometry}
231:\subsection{Comparison with a strip}\label{sec:cone}
233:\begin{lemma}\label{lem:strip}
269:\subsection{Uniform costs}
273:\begin{lemma}\label{lem:window}
316:\subsection{The beginning of a long path}
318:\begin{lemma}\label{lem:hit}
352:\begin{corollary}\label{cor:compact}
361:\section{How far away is the destination?}\label{sec:horizon}
370:\begin{proposition}\label{prop:order}
441:\begin{corollary}\label{cor:infinite}
449:\section{From one profile to the whole field}\label{sec:transfer}
458:\begin{lemma}\label{lem:pass}
521:\section{How much of the Gaussian comparison is needed?}\label{sec:prices}
534:\begin{corollary}\label{cor:units}
## main...origin/main
980008

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:21:06</summary>

````text
<current_time_reminder>It is 2026-12-13 18:21:06 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:21:09 UTC

The comparison also gives a limit of the centered strip costs in the same environment, in every finite \(L^q\). I’ve added that version of the Brownian test. I’m now testing the ordering argument on finite graphs with ties and with optimal paths that cross the intermediate column more than once.

<details><summary>Reasoning summary — 2026-12-13 18:21:27</summary>

**Computing D_N endpoint columns**

</details>

*Tool call — 2026-12-13 18:21:29*

````text
exec
text([load("fffile"),load("ffdir"),load("ffedit")]);await eval(load('k'))("ls -1 /home/scott/FPP-fluctuations/research/checks/; head -42 /home/scott/FPP-fluctuations/research/checks/landscape_normalizations.py; cat ../book/tests/check_local_logic.py | head -8")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

[null,"/home/scott/FPP-fluctuations",null]
landscape_normalizations.py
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
"""Small finite tests of the transfer and first-success arguments. These
exercise their scalar and permutation logic only, without any FPP hypotheses."""
from itertools import product

# Each bit records the orientation of a different pair of sites in an annulus.
# The same orbit occurs with every fixed choice of unordered pairs of weights.
N = 4
X = range(2**N)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:21:29</summary>

````text
<current_time_reminder>It is 2026-12-13 18:21:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:22:03*

````text
exec
await eval(load("kf"))("alt/boundary_order.py",String.raw`"""Finite tests of the strip comparisons in Section 4 of boundary.tex.

Enumerate every zero-one configuration on a strip of width three with
three heights. Also test a longer strip in which an optimal path must
return to the left of the cut. Only the Python standard library is needed.
These tests do not address probability tails or limiting laws.
"""

from heapq import heapify, heappop, heappush
from itertools import product


def edges(m, heights):
    for x in range(m):
        for y in heights:
            yield (x, y), (x + 1, y)
    for x in range(1, m):
        for y in heights[:-1]:
            yield (x, y), (x, y + 1)


def graph(weights, left, right, omit_left=True):
    """The right face always omits vertical edges."""
    adjacency = {}
    for (a, b), cost in weights.items():
        if a[0] < left or b[0] > right:
            continue
        if a[0] == b[0] and (a[0] == right or (omit_left and a[0] == left)):
            continue
        adjacency.setdefault(a, []).append((b, cost))
        adjacency.setdefault(b, []).append((a, cost))
    return adjacency


def distances(adjacency, prices):
    """Multi-source Dijkstra with arbitrary initial prices."""
    queue = [(price, point) for point, price in prices.items()]
    heapify(queue)
    values = {}
    while queue:
        price, a = heappop(queue)
        if a not in values:
            values[a] = price
            for b, cost in adjacency[a]:
                if b not in values:
                    heappush(queue, (price + cost, b))
    return values


def tv_diff(g, h):
    diff = [u - v for u, v in zip(g, h)]
    return sum(abs(u - v) for u, v in zip(diff, diff[1:]))


def check(weights, heights, n, m, p=0):
    prefix = graph(weights, 0, n)
    full = graph(weights, 0, m)
    d = []
    for i in heights:
        dist = distances(prefix, {(0, i): 0})
        d.append([dist[n, y] for y in heights])
    for low, high in zip(d, d[1:]):
        gaps = [b - a for a, b in zip(low, high)]
        assert all(x >= y for x, y in zip(gaps, gaps[1:]))

    def solve(price):
        costs, exits = [], []
        for row in d:
            options = [a + b for a, b in zip(row, price)]
            best = min(options)
            costs.append(best)
            exits.append([y for y, v in zip(heights, options) if v == best])
        return costs, exits

    short, short_hits = solve([-p * y for y in heights])
    terminal = {(m, y): -p * y for y in heights}
    whole = distances(full, terminal)
    long, long_hits = solve([whole[n, y] for y in heights])
    assert long == [whole[0, i] for i in heights]
    pinned = [row[heights.index(0)] for row in d]
    # The correction p*i and the three centering constants cancel in TV.
    variation = tv_diff(long, short) + tv_diff(pinned, short)
    accepted = 0
    for delta in (1, 2, 8):
        plus, upper = solve([-(p + delta) * y for y in heights])
        minus, lower = solve([-(p - delta) * y for y in heights])
        width = [a - b for a, b in zip(minus, plus)]
        assert all(x <= y for x, y in zip(width, width[1:]))
        lo, hi = min(lower[-1]), max(upper[0])
        if lo > 0 or hi < 0:
            continue
        if not all(any(lo <= y <= hi for y in hits[i])
                   for hits in (short_hits, long_hits) for i in (0, -1)):
            continue
        # The extreme starts suffice, even when some minimizers tie.
        for hits in (short_hits, long_hits):
            assert all(any(lo <= y <= hi for y in row) for row in hits)
        for g in (short, long, pinned):
            for i in range(len(heights) - 1):
                assert (plus[i + 1] - plus[i] <= g[i + 1] - g[i]
                        <= minus[i + 1] - minus[i])
        assert variation <= 2 * (width[-1] - width[0])
        accepted += 1
    return accepted, long, solve


def test_binary():
    heights = (-1, 0, 1)
    pairs = list(edges(3, heights))
    total = ties = brackets = 0
    for bits in product((0, 1), repeat=len(pairs)):
        count, _, solve = check(dict(zip(pairs, bits)), heights, 2, 3)
        total += 1
        ties += any(len(row) > 1 for row in solve([0, 0, 0])[1])
        brackets += count
    assert total == 8192 and ties > 0 and brackets > 0
    print(f"Passed {total} configurations including {ties} with tied exits")
    print(f"Passed {brackets} simultaneous comparisons of all three profiles")


def test_return():
    heights = tuple(range(-3, 4))
    weights = {edge: 3 for edge in edges(6, heights)}
    corners = [(0, -2), (4, -2), (4, 0), (2, 0), (2, 2), (6, 2)]
    for a, b in zip(corners, corners[1:]):
        u, v = sorted((a, b))
        while u != v:
            w = (u[0] + int(u[0] < v[0]), u[1] + int(u[1] < v[1]))
            weights[u, w] = 0
            u = w
    count, unrestricted, solve = check(weights, heights, 3, 6)
    # Even if the continuation uses vertical edges on the cut, forbidding
    # a return to column two destroys the zero-cost path.
    right = graph(weights, 3, 6, omit_left=False)
    suffix = distances(right, {(6, y): 0 for y in heights})
    constrained, _ = solve([suffix[3, y] for y in heights])
    i = heights.index(-2)
    assert count > 0 and unrestricted[i] == 0 < constrained[i]
    for p in (-1, 1):
        check(weights, heights, 3, 6, p)
    print(f"Returning path costs 0 and imposing a single cut costs {constrained[i]}")


if __name__ == "__main__":
    test_binary()
    test_return()`)
await eval(load('k'))("nice -n 12 python3 alt/boundary_order.py",600,2500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:


Passed 8192 configurations including 5888 with tied exits
Passed 23896 simultaneous comparisons of all three profiles
Returning path costs 0 and imposing a single cut costs 6

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:22:03</summary>

````text
<current_time_reminder>It is 2026-12-13 18:22:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:22:11*

````text
exec
text(await tools.clock__curr_time({}));await eval(load('k'))("curl --max-time 7 -sSf https://blockstream.info/api/blocks/tip/height; echo; ls -l alt/src |tail -8; grep -ni -e 'beta' -e 'quantile' alt/src/04.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:

{"current_time":"2026-12-13 18:22:11 UTC"}
980008
-rw-r-----+ 1 scott scott 5940 Dec 13 18:19 02.tex
-rw-r-----+ 1 scott scott 5202 Dec 13 18:20 03.tex
-rw-r-----+ 1 scott scott 6176 Dec 13 18:20 04.tex
-rw-r-----+ 1 scott scott 6213 Dec 13 18:20 05.tex
-rw-r-----+ 1 scott scott 6702 Dec 13 18:20 06.tex
-rw-r-----+ 1 scott scott 5554 Dec 13 18:20 07.tex
-rw-r-----+ 1 scott scott 4973 Dec 13 18:20 08.tex
-rw-r-----+ 1 scott scott 1698 Dec 13 18:18 09.tex
40:For each bad piece ask only for a walk from its starting square satisfying the displacement and upper cost bounds, dropping the first-stop requirement. These decreasing events have edge-disjoint witnesses. Their joint occurrence with such witnesses has probability bounded by the product by the van den Berg--Kesten inequality~\cite{BK}. For general weights, first use finite lists of walks and weak inequalities with dyadic approximations of the quantiles from below. Apply the binary inequality to independent uniform bits in reverse order. Then take limits, approximate strict bounds from within and exhaust the walks. Each next square has at most~$C D_1$ choices. Summing over the bad indices and squares costs at most

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:22:12</summary>

````text
<current_time_reminder>It is 2026-12-13 18:22:12 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:22:15 UTC

The finite checks passed all 8,192 binary-weight configurations on the small strip, including 5,888 with tied exits. In a separate example, a path costs zero if it can return across the cut and six if it can’t. That confirms why the proof has to allow returns. These checks cover the deterministic comparison, not the limiting law.

*Tool call — 2026-12-13 18:22:20*

````text
exec
await eval(load('k'))("nl -ba alt/src/02.tex; nl -ba alt/src/03.tex |tail -31; nl -ba alt/src/08.tex |head -27",3250)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3367)
Total output lines: 119

     1	\section{The current is determined by the increments}\label{sec:current}
     2	
     3	Let~$K_{s,t}(x,y)$ satisfy the assumptions of~\cite[Section~2]{L} through~(2.7). These are continuity on~$\{s<t\}$, space and time stationarity, independence on disjoint time intervals, composition by maximization, the geometric estimates and approximation by local increasing functions of independent variables. Write
     4	\begin{equation*}
     5	 K_t=K_{0,t}\,,\qquad \K_t^* f(x)=\inf_y\{f(y)-K_t(x,y)\}\,,\qquad f^\circ=f-f(0)\,.
     6	\end{equation*}
     7	Let~$B=\sqrt2 W$ be independent of~$K$ and put~$B_d(y)=B(y)+dy$.
     8	
     9	\begin{maintheorem}\label{th:rigid}
    10	Assume~$(\K_t^* B)^\circ\law B$ for every~$t>0$. There is a constant~$\tau>0$ such that
    11	\begin{equation}\label{eq:current}
    12	 (\K_t^* B_d)^\circ\law B_d\,,\qquad
    13	 -\E[\K_t^* B_d(0)]=\tau t d^2/4\qquad(t>0,\ d\in\R)\,.
    14	\end{equation}
    15	Consequently~$K_{s,t}(x,y)\law\LL(x,\tau s;y,\tau t)$ jointly in all arguments.
    16	\end{maintheorem}
    17	
    18	\begin{proof}
    19	\step{Tilting the two ends}
    20	Fix~$t>0$, set~$X=B$, $Y=\K_t^*X$, $D=X-Y$ and write~$m(t,d)=-\E[\K_t^*B_d(0)]$. For a finite set~$J$ and a bounded Lipschitz function~$\phi$ on~$\R^J$, let~$U=\phi(Y^\circ|_J)$. Use the endpoint weight
    21	\begin{equation*}
    22	 L_R(d,X)=\exp\left(\tfrac d2(X(R)-X(-R))-\tfrac12 R d^2\right)\,.
    23	\end{equation*}
    24	We claim that for real~$d$ close to zero, as the integer~$R$ tends to infinity,
    25	\begin{equation}\label{eq:opp}
    26	 \E[L_R(d,X)U]-\E[L_R(d,Y^\circ)U]\longrightarrow0\,.
    27	\end{equation}
    28	
    29	Apply~\cite[Lemmas~3.2 and~3.3]{L}, which use no current identity. With~$U$ in place of the maximum, the expectation in~\cite[(3.6)]{L} becomes
    30	\begin{equation*}
    31	 \E\left[\exp\big(\lambda X(-R)+\mu X(R)-R(\lambda^2+\mu^2)+(\lambda+\mu)D(0)+uU\big)\right]\,.
    32	\end{equation*}
    33	Subtract from its logarithm the logarithm with~$Y$ at the two ends. The difference converges analytically near zero to a sum of a function of~$\lambda$ and a function of~$\mu$. Indeed, the convergence argument there restricts the maxima defining~$D(x)$ for~$x\in J\cup\{0\}$ to~$[-R,R]$ and clips them at~$\pm R^2$. The new central test stays bounded. In the cumulant argument each term involving an end change~$D(\pm R)$ and the central test has an unused interval of length comparable to~$R$ separating two nonempty groups. The approximation of the central test in every fixed~$L^q$ follows by Lipschitz continuity from~$Y^\circ(x)=X(x)-D(x)+D(0)$. These are the only properties of the test used there. Set~$(\lambda,\mu)=(-d/2,d/2)$. At~$u=0$ both expectations are one. Differentiating the difference of logarithms in~$u$ at zero proves~\eqref{eq:opp}.
    34	
    35	\step{Analyticity in the 
… [10150 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:22:20</summary>

````text
<current_time_reminder>It is 2026-12-13 18:22:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:22:31*

````text
exec
text(load("kwt"));text([load("kwfpp"),load("kwearly")].map(x=>x?.slice(0,1250)));await eval(load("k"))("ls -lh alt/out/; ls -la |head -35")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async (q,key=null,r='medium',n=6500,m=415)=>{let a=await eval(load('kw'))(q,r,key,false);text(a.split('-----').filter(t=>t.length>50).map(t=>t.trim().replace(/^[-]+/,'').slice(0,m)).join('\n').slice(0,n));}
[null,null]
total 620K
-rw-r-----+ 1 scott scott 8.9K Dec 13 18:20 boundary.aux
-rw-r-----+ 1 scott scott  29K Dec 13 18:20 boundary.fdb_latexmk
-rw-r-----+ 1 scott scott  76K Dec 13 18:20 boundary.fls
-rw-r-----+ 1 scott scott  40K Dec 13 18:20 boundary.log
-rw-r-----+ 1 scott scott 352K Dec 13 18:20 boundary.pdf
-rw-r-----+ 1 scott scott  49K Dec 13 18:20 boundary.tex
-rw-r-----+ 1 scott scott  424 Dec 13 18:20 build.txt
-rw-r-----+ 1 scott scott  46K Dec 13 18:20 full.txt
drwxr-x---+ 2 scott scott 4.0K Dec 13 18:18 samples
total 76
drwxr-x---+  8 scott scott  4096 Dec 13 18:10 .
drwxr-x---+ 13 scott scott 12288 Dec 13 17:51 ..
drwxr-x---+  4 scott scott  4096 Dec 13 18:22 alt
-rw-r-----+  1 scott scott   480 Dec 13 17:37 build.sh
drwxr-x---+  3 scott scott  4096 Dec 13 17:51 freeze
drwxr-x---+  3 scott scott  4096 Dec 13 17:50 out
-rw-r-----+  1 scott scott 17391 Dec 13 17:15 program.md
drwxr-x---+  2 scott scott  4096 Dec 13 17:09 refs
drwxr-x---+  2 scott scott  4096 Dec 13 17:44 src
-rw-r-----+  1 scott scott  6027 Dec 13 17:54 status.md
-rw-r-----+  1 scott scott  1609 Dec 13 17:43 tail.tex
drwxr-x---+  2 scott scott  4096 Dec 13 17:41 tests

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:22:31</summary>

````text
<current_time_reminder>It is 2026-12-13 18:22:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:22:39*

````text
exec
await eval(load("kwt"))(["site:arxiv.org directed landscape characterization Brownian stationary increments KPZ fixed point invariant Gaussian characterization 2026","site:arxiv.org KPZ first passage percolation scaling limit directed landscape over square lattice Q variance convergence conjecture 2026"],"dec2", "medium",4000,510)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Characterization of the directed landscape from the KPZ fixed point (https://arxiv.org/abs/2412.13032)
citeturn191academia0 [wordlim: 200] Published: 2.0 years ago; Title: Characterization of the directed landscape from the KPZ fixed point ... We show that the directed landscape is the unique coupling of the KPZ fixed point from all initial conditions at all times satisfying three natural properties: independent increments, monotonicity, and shift commutativity.
Title: Characterization of the directed 
Periodic directed landscape (https://arxiv.org/abs/2607.18104)
citeturn191academia1 [wordlim: 200] Published: 4 months ago; We construct the periodic directed landscape, which is the conjectured scaling limit for periodic models in the Kardar-Parisi-Zhang universality class. We establish the convergence of periodic exponential last passage percolation to the periodic directed landscape. Moreover, we confirm conjectures by Baik, Liao and Liu on the local structure of the periodic KPZ fixed point, and es
The KPZ fixed point and Brownian motion share the same null sets (https://arxiv.org/abs/2604.03358)
citeturn191academia2 [wordlim: 200] Published: 8 months ago; We show that the increments of the KPZ fixed point started from arbitrary initial data are \emph{mutually} absolutely continuous with respect to Brownian motion with diffusion parameter $2$ on compacts, extending the one-sided Brownian absolute continuity relation of the KPZ fixed point established in \cite{sarkar2021brownian}.
Title: The KPZ f
The KPZ Upper-Tail Field as a KPZ Fixed Point with Brownian Initial Data (https://arxiv.org/abs/2609.26424)
citeturn191academia3 [wordlim: 200] Published: 2 months ago; In this paper, we give a direct probabilistic identification of the upper-tail field. We identify the grounded positive-time sector with the KPZ fixed point started from the two-sided Brownian \(V\)-profile \(B_{\mathrm{ts}}(2x)-2|x|\), while the negative-time sector is represented through an explicit exponential tilt of the same evolut
Scaling limit of first passage percolation geodesics on planar maps (https://arxiv.org/pdf/2412.02666#page=1)
citeturn191search4 [wordlim: 200] Crawled: 2 weeks ago; Then, we describe the scaling limit of the tree of first passage percolation geodesics to the root via a stochastic coalescing flow of pure jump diffusions. Using this stochastic flow, we also construct some random metric spaces which we conjecture to be the scaling limits of random planar maps with high degrees. ... - **Horizontal axis (x
3

## A. First passage percolation

Given i.i.d we (https://arxiv.org/pdf/1906.04314#page=3)
citeturn191search5 [wordlim: 200] Published: 7.1 years ago; Crawled: last month; First passage percolation ... The passage time from vertices \(x\) to \(y\) is the random variable given as the minimum of the sum of the \(\tau\)'s over all possible paths \(P\) on the lattice connecting these points, .
… [1048 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:22:40</summary>

````text
<current_time_reminder>It is 2026-12-13 18:22:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:23:05*

````text
exec
let a=eval(load('ap')),s=String.raw
await a(0,[[s`\displaywidowpenalty=4000`,s`\displaywidowpenalty=4000
\brokenpenalty=10000`],[s`\newcommand{\TT}{\mathsf T}
`,""],[s`\newcommand{\ang}{\operatorname{ang}}
`,""]])
await a(1,[[s`Under~\eqref{eq:tail} and~\eqref{eq:curv} the following are equivalent for convergence in law locally uniformly.`,s`Assume~\eqref{eq:tail}--\eqref{eq:curv}. The following are equivalent, with convergence in law for the local uniform topology.`]])
await a(2,[
[s`so has bounded fourth moment. On compact sets in~$d$ the endpoint weights have fourth norms at most~$C\exp(CR)$. H\"older's inequality gives a summable error.`,s`so has bounded fourth moment. On compact sets in~$d$ the endpoint weights have~$L^4$ norm at most~$C\exp(CR)$. H\"older's inequality gives the summable bound~$C\exp(CR-cR^2)$ for successive differences.`],
[s`Thus analytic continuation gives the first identity in~\eqref{eq:current} for all~$d$. We have also shown that~$m(t,\cdot)$ is entire.`,s`Thus the two entire limits in~\eqref{eq:opp} agree for small real~$d$ and hence everywhere. As~$J,\phi$ are arbitrary, this proves the first identity in~\eqref{eq:current}. With the test~$D(0)$ the first limit is the entire extension of~$m(t,\cdot)$.`],
[s`The lower bound tests zero. Hence~$m(t,d)=t m(1,d)$ and~$0\le m(1,d)\le Cd^2$.`,s`The lower bound tests zero. Local boundedness in~\eqref{eq:add} gives~$m(t,d)=t m(1,d)$. Divide~\eqref{eq:growth} by~$t$ and send~$t\to\infty$ to get~$0\le m(1,d)\le Cd^2$.`],
[s`have the very same constants, after rescaling the locations and the approximation tolerance.`,s`hold with unchanged constants. Rescale the locations and take the original approximation tolerance at most~$\min(1,t^{1/3})$ times the desired one.`]])
await a(3,[
[s`The constants may change at each use.`,s`Here~$Z$ and the constants may change at each use, uniformly in the parameters under consideration.`],
[s`For the points of small slope in the ball above,`,s`For the points~$z'$ of small slope in the ball above with~$z'_1\ge2$,`],
[s`The same induction proves~\eqref{eq:cone}.`,s`The same induction proves~\eqref{eq:cone}. The resulting cone estimate from zero holds simultaneously for all terminal points in the allowed sector, since all the comparisons were imposed on entire balls.`]])
await a(4,[[s`Fix~$D_1$ large. Rounding~$s$ up and using the first admissible scale at smaller lengths changes only constants. Reflection and reversal give the terminal version.`,s`Here~$D_1$ is fixed large. Rounding~$s$ up and using the first admissible scale at smaller lengths changes only constants. Reflection and reversal give the terminal version.`]])
await a(5,[[s`Except with that type of probability,~$z_j$ is in the small cone by its radius.`,s`A violation gives~$|z_j|\ge c b$, so except with the same type of probability~$z_j$ is in the small cone.`]])
await a(6,[[s`For~$G_{M,p}$ with~$M>N$, use the optimal continuation from~$(N,y)$ to the final face with terminal price~$-p z$ at height~$z$.`,s`For~$G_{M,p}$ with~$M>N$, take~$f(y)$ to be the cost of the optimal continuation from~$(N,y)$ to the final face with terminal price~$-p z$ at height~$z$.`],[s`For the last assertion consider the plus sign. All exits below the upper edge`,s`For the last assertion consider the plus sign. All exits at or below the upper edge`],[s`The green part may cross the column again. The comparison uses the black prefix and leaves the continuation free to return.`,s`Only the black prefix is restricted to the shorter strip. The green continuation can return to the left of the cut.`]])
await a(8,[[s`of second norm at most`,s`of~$L^2$ norm at most`],[s`All estimates in this last step are uniform under uniform hypotheses.`,s`Under uniform hypotheses the rate of convergence in this last step is uniform.`]])
await eval(load('abuild'))()
await eval(load('aends'))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.3 seconds
Output:









Output written on boundary.pdf (13 pages, 360659 bytes).
Pages:           13
File size:       360659 bytes
alt/out/boundary.pdf 13 pages, 76 named destinations, Counter({'good': 148, 'urls': 4})
23 em or fewer chars on last line of a page [(1, '1'), (6, 'j≥1'), (8, 'y')]
Possible artifacts []
p2 links to sections [11]
short pages [(13, 27)]
bad links []

1 55                                  Abstract
           In planar first-passage percolation, fix a distant destination and  ...  n u ∈ R         (h ↓ 0) .        (1.6)
                       H(h)

                                                                1

2 53       2


   The ratio in (1.6) allows a slowly varying factor. When g ′′ (θ) exists, rn → g ′′ (θ)/2 and we
recover th  ...  Set (λ, µ) = (−d/2, d/2). At u = 0 both expectations are one. Differentiating the
difference of logarithms in u at zero proves (2.2).

3 49       3


Analyticity in the drift. The second expectation in (2.2) equals E[ϕ(Bd |J )] for real d and large R,
since Y  ...  mates persist. Cover each interval by boundedly many rescaled intervals and enlarge
the radius parameter by a fixed factor if needed.

4 57         4


3      Geometry from one tangent
We derive the geometric estimates from (1.1)–(1.2), adapting arguments of   ...  he gap off that cone.
Then (3.2) gives
                                  |u(w)| ≤ A|h| + CD0 |w|−1/4 .                          (3.6)

5 62             5


                                                                 1/12
Here A is independent of D0 . Cho  ...  rj and
                           2/3
transverse separation O(rj ). The initial link has the same bounds at scale s. A final link has

6 54     6


bounded length. By (1.2) and the norm bound, the deterministic reduced cost of each link is at
         1/3
mos  ...       ≤ C ′ exp(−c′ v) .
                          X
                      C       (CD1 )j C exp(−cD1ω )
                          j≥1

7 51        7


Here D1 is fixed large. Rounding s up and using the first admissible scale at smaller lengths
changes only c  ...  hoosing the cone sufficiently small.
Take ϵ small depending on D2 and c. The three relative errors then cost at most cw2 /(3lj ). The

8 52          8


logarithmic errors together cost less than the same amount if the three Z’s are below (b 2j )δ for a
       ...                    G(i) = min{DN (i, y) + f (y)} .                               (4.3)
                                              y

9 49               9


For GM,p with M > N , take f (y) to be the cost of the optimal continuation from (N, y) to the final
  ...  on and Kolmogorov’s criterion
                         √
give ∥ maxI |UN |∥Lq ≤ Cq w for every finite q ≥ 1, uniformly in the length.

10 55     10


Corollary 4.2. For fixed θ the limits U∞ (i) = limN →∞ UN (i) exist in every finite Lq in the given
environmen  ...  tions between the last two assertions. The same proof applies
… [875 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:23:08</summary>

````text
<current_time_reminder>It is 2026-12-13 18:23:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:23:10*

````text
exec
await eval(load('apages'))(1,6,475,3)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.8 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:23:11</summary>

````text
<current_time_reminder>It is 2026-12-13 18:23:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:23:14*

````text
exec
await eval(load('apages'))(7,12,510,3);await eval(load("apages"))(13,13,400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.8 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:23:15</summary>

````text
<current_time_reminder>It is 2026-12-13 18:23:15 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:23:23 UTC

The supplement passed the layout and internal-reference checks. I’ll freeze it separately, rebuild it from the archived TeX to check the bytes, and submit its hashes for Bitcoin timestamping. The archive will distinguish a pending receipt from a verified block proof.

*Tool call — 2026-12-13 18:23:26*

````text
exec
store("aRepro",`set -eu
cd alt
pdfinfo out/boundary.pdf |grep -E 'Creation|Pages|File size'
epoch=$(date -u -d "$(pdfinfo out/boundary.pdf|sed -n 's/^CreationDate: *//p')" +%s)
mkdir -p freeze
mkdir freeze/v1
cp -p out/boundary.{tex,pdf} freeze/v1/
echo "$epoch">freeze/v1/epoch; echo epoch="$epoch"
(cd freeze/v1; sha256sum boundary.{tex,pdf} >SHA256SUMS; cat SHA256SUMS)
d=$(mktemp -d "$PWD"/rebuild.XXXXXX)
cp -p freeze/v1/boundary.tex "$d"/
(cd "$d"; export SOURCE_DATE_EPOCH=$epoch TZ=UTC; nice -n 12 latexmk -silent -pdf boundary.tex >build.txt 2>&1 || tail -20 build.txt; sha256sum --check ../freeze/v1/SHA256SUMS)
for ext in tex pdf;do test ! -f "../../../boundary.$ext"; done
cp -p freeze/v1/boundary.{pdf,tex} ../../../`)
await eval(load('k'))(load("aRepro"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

CreationDate:    Sun Dec 13 18:23:07 2026 UTC
Pages:           13
File size:       360659 bytes
epoch=1797186187
60e2c4f1db83ce2aaf7c58b4e3b2987dc3f8cce20fddc0857c538097442044fb  boundary.tex
0b2ec5b70d759f3c0852a91183dd76d145c2ea7187c43bc20bc3e1deae703931  boundary.pdf
boundary.tex: OK
boundary.pdf: OK

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:23:28</summary>

````text
<current_time_reminder>It is 2026-12-13 18:23:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:23:30*

````text
exec
await eval(load("epfreeze"))("boundary",1);await eval(load("otsarchive"))("boundary-v1","boundary.pdf boundary.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:

boundary-v1.tex 60e2c4f1db83ce2aaf7c58b4e3b2987dc3f8cce20fddc0857c538097442044fb
inventory 50423 591
missing [] multiple []
cites Counter({'L': 15, 'P': 5, 'DOV': 3, 'BK': 1, 'E': 1, 'DV': 1, 'MQR': 1})
markers ['open', 'gap', 'gap', 'gap', 'gap', 'gap', 'open']
107-149 \section{A test with one destination}\label{sec:one} eq:tail eq:curv eq:tangent eq:pin sec:prices

{"chunk_id":"c56b91","wall_time_seconds":1.000902696,"session_id":11534,"original_token_count":38,"output":"timestamps/20261213T182331Z-boundary-v1\nboundary.pdf: OK\nboundary.tex: OK\n855abb20bfaa55192bc231ffae7ea55477a3796b6fb2b8fdcac1bee69c170bd3  SHA256SUMS\n"}
{"chunk_id":"e76c1e","wall_time_seconds":0.19077737,"exit_code":0,"original_token_count":197,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n    append d9ad744c8470fdb04b9667a915c8f657\n    sha256\n    append 18567747f9b8e653d2e6b89b994c25d5bdc02e75fdfaaada89ed7969df7d7dcd\n    sha256\n    prepend 3ab159bd1402476856834d2894ca1ad8f325092e1145f8abaa315380d62b2736\n    sha256\n    prepend 7d89932a9546265a3dbe6a27a15758c1f670a3bd884a7264c60caf44133e3d1c\n    sha256\n    append 120a694aa1ba6256889b80e03b6d86eb7833aa6fa27275a53115fce1c747dd9d\n    sha256\n    prepend 6b1ee2a4\n    append 58fd1b1295cddca2\n    verify PendingAttestation('https://alice.btc.calendar.opentimestamps.org')\n\n"}
{
 "checked_at_utc": "2026-12-13T18:23:32+00:00",
 "manifest_sha256": "855abb20bfaa55192bc231ffae7ea55477a3796b6fb2b8fdcac1bee69c170bd3",
 "file_count": 3,
 "bitcoin_proof_count": 0,
 "pending_attestations": {
  "https://finney.calendar.eternitywall.com": 3,
  "https://bob.btc.calendar.opentimestamps.org": 3,
  "https://btc.calendar.catallaxy.com": 3,
  "https://alice.btc.calendar.opentimestamps.org": 3
 },
 "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:23:32</summary>

````text
<current_time_reminder>It is 2026-12-13 18:23:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:23:36*

````text
exec
store("otsboundary1","timestamps/20261213T182331Z-boundary-v1")
await eval(load("otscheck"))(load("otslandscape1"))
await eval(load("k"))("cat ../boundary-v1.inventory | head -32; tail -12 ../stamps.md; git -C /home/scott/FPP-fluctuations status -sb; ls -1 /home/scott/FPP-fluctuations/research")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"c07345","wall_time_seconds":1.000490675,"session_id":45451,"original_token_count":0,"output":""}
boundary-v1.tex 60e2c4f1db83ce2aaf7c58b4e3b2987dc3f8cce20fddc0857c538097442044fb
inventory 50423 591
missing [] multiple []
cites Counter({'L': 15, 'P': 5, 'DOV': 3, 'BK': 1, 'E': 1, 'DV': 1, 'MQR': 1})
markers ['open', 'gap', 'gap', 'gap', 'gap', 'gap', 'open']
107-149 \section{A test with one destination}\label{sec:one} eq:tail eq:curv eq:tangent eq:pin sec:prices
150-211 \section{The current is determined by the increments}\label{sec:current} eq:opp eq:current eq:add eq:growth
212-229 \section{Geometry from one tangent}\label{sec:geometry} eq:tail eq:curv
230-231 \subsection{Comparison with a strip}\label{sec:cone} 
232-267 \begin{lemma}\label{lem:strip} eq:tail eq:subgradient eq:recursive eq:cone eq:strip eq:angle
268-271 \subsection{Uniform costs} 
272-314 \begin{lemma}\label{lem:window} eq:curv eq:tail eq:strip eq:window eq:walk
315-316 \subsection{The beginning of a long path} 
317-359 \begin{lemma}\label{lem:hit} eq:tail eq:strip eq:profile eq:walk eq:curv eq:hit lem:strip eq:subgradient eq:window eq:kernel
360-447 \section{How far away is the destination?}\label{sec:horizon} eq:tv eq:monge eq:hit eq:walk eq:tail eq:curv eq:strip eq:sandwich eq:L1 eq:profile
448-456 \section{From one profile to the whole field}\label{sec:transfer} th:main
457-519 \begin{lemma}\label{lem:pass} cor:infinite eq:tv eq:strip eq:kernel eq:hit eq:profile eq:L1 eq:fixed eq:comp th:main cor:compact lem:pass eq:Holder eq:invar th:rigid eq:curv eq:tail eq:tangent
520-591 \section{How much of the Gaussian comparison is needed?}\label{sec:prices} th:main eq:tail eq:curv eq:prices eq:units eq:profile eq:fixed eq:comp eq:invar eq:nd lem:pass eq:L1
12:41:27 UTC planar-v1 117pp freeze checks/book/freeze/v1, SHA256 19b5d74eb0510ce447a8ffaa31ab1bf6dd58c2aaf6c1787b6e3dfe5dca9938ca, signed up with four OTS calendars. load("otsplanar") submitted, 52 versions. Commit e87aa82564701843a0b99e183789f2b060ac8e19 on main, verified from origin. Single Fable (claude-14) audit requested by user of this frozen document only after Bitcoin attestation verified.
12:56:39 UTC extended-v1 verified Bitcoin block 979973 12:04:07 UTC, pushed 468b75a663da1098766b6ba9c626705b8c5a6fe8.
13:08:44 UTC planar-v1 verified all 3 at 979977 12:48:04 UTC, block hash 0000000000000000000129978fe48e6153d1829b2468258b65ad4739bf15ac43, both suppliers tip 979982. Fable launched 13:08:55 UTC on the matching pair. 52/52 on main 8beff767b0d020a4ddc7ecb7fd2d14f1a55c2323.
14:21:41 UTC planar-v2 129 pp frozen checks/book/freeze/v2, blinding commitments for PDF, TeX and hash list. All 4 pending calendars. 53 pairs registered, verified push to main 7a07ca2a80c2fa2bd7318a0754e90084ab8ef04b including PLANAR.md. load("otsplanar2") archives at 20261213T142141Z.

14:48:30 UTC growth-v3 rewrite 28pp PDF + source + hashes in batch B23, all four calendars, load("otsgrowth3"
… [2270 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:23:37</summary>

````text
<current_time_reminder>It is 2026-12-13 18:23:37 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:23:37</summary>

````text
<command_sessions>running 45451</command_sessions>
````

</details>

*Tool call — 2026-12-13 18:23:40*

````text
exec
text(await tools.write_stdin({session_id:45451,chars:"",yield_time_ms:5000,max_output_tokens:500}))
text([load("epfile"),load("ffrace")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"7c4d35","wall_time_seconds":0.000008816,"exit_code":0,"original_token_count":269,"output":"Calendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction f15f40a1e0ab3e78c0717df57b4ae0e1ac58afb48efcad18a1eb9034e0ce2593; waiting for 6 confirmations\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 6be1b75ed144a4a254c8ee9608c598b291b92a395357a8bbca25908ef936a417; waiting for 6 confirmations\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T18:23:38+00:00\",\n \"manifest_sha256\": \"f49141c8b44f18f9e9b19f68bb0606612bd4305867a114a3d8038b1561de1ba1\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
["async(p,t,mode=\">>\")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'\n${t}\nENDX`)","async()=>await eval(load(\"ff\"))(`set -e\ngit fetch -q origin main\ntest -z \"$(git status --porcelain)\"\ntest \"$(git rev-list --count origin/main..HEAD)\" = 1\ngit diff --quiet HEAD^ HEAD -- . ':(exclude)research/'\ngit merge-base --is-ancestor HEAD^ origin/main\ngit diff --quiet HEAD^ origin/main -- research/\ngit log --oneline -1 origin/main\ngit rebase origin/main\ngit push origin HEAD:main\ngit fetch -q origin main && git merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status -sb`)"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:23:40</summary>

````text
<current_time_reminder>It is 2026-12-13 18:23:40 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:23:40</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 18:23:53*

````text
exec
await eval(load('epedit'))("checks/registry.py",s=>s.replace("and consequences for profiles, paths and directions.'),",`and consequences for profiles, paths and directions.'),
 ('boundary','One boundary profile determines the directed landscape. A criterion at a single tangent, using the continuum identification in Landscape v1. The proof allows the quadratic coefficient to vary with scale.'),`)
.replace(`out('- **[Corrections`, `out(f"- The supplement {ref('boundary')} and its {ref('boundary','tex')} source give an alternative route to the scaling limit. Under a pointwise tail bound and two quadratic bounds at one tangent, the full limit is equivalent to a Brownian limit of passage-time differences to one distant destination. See [the precise comparison with Landscape](LANDSCAPE.md#one-boundary-profile).")
out('- **[Corrections`)
.replace("Planar v3, Growth v3 and Landscape v1","Planar v3, Growth v3, Landscape v1 and Boundary v1").replace("copy in the three TeX files","copy in the four TeX files")
.replace('[B23](archive/20261213T144830Z/) and [B25](archive/20261213T175129Z/)', '[B23](archive/20261213T144830Z/), [B25](archive/20261213T175129Z/) and [B26](archive/20261213T182331Z/)')
.replace('sha256sum planar.pdf growth.pdf landscape.pdf','SOURCE_DATE_EPOCH=1797186187 latexmk -pdf boundary.tex\\nsha256sum planar.pdf growth.pdf landscape.pdf boundary.pdf')
.replace("All three PDFs rebuilt","All four PDFs rebuilt"))
await eval(load('epfile'))("checks/stamps.md","18:23:32 UTC Boundary v1 (13 pp) frozen at checks/limit/alt/freeze/v1. PDF SHA-256 0b2ec5b70d759f3c0852a91183dd76d145c2ea7187c43bc20bc3e1deae703931 and TeX 60e2c4f1db83ce2aaf7c58b4e3b2987dc3f8cce20fddc0857c538097442044fb rebuilt byte for byte with SOURCE_DATE_EPOCH=1797186187. Submitted blind commitments at 18:23:31 UTC in batch B26, four calendar receipts per file. B25 still waiting on confirmations.")
await eval(load("registrysync"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.9 seconds
Output:



57 versions, 26 batches, 55 direct confirmations
57 PDF and TeX pairs checked. 55 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
57 PDF and TeX pairs checked. 55 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M README.md
 M SHA256SUMS
 M archive/20261213T175129Z/report.json
 M index.json
?? archive/20261213T182331Z/

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:23:54</summary>

````text
<current_time_reminder>It is 2026-12-13 18:23:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:24:13*

````text
exec
store("bmap",String.raw`## One boundary profile

[Boundary v1, 13 pages](archive/20261213T182331Z/boundary.pdf) · [TeX](archive/20261213T182331Z/boundary.tex) · [Hashes and receipts](README.md#the-kpz-scaling-limit)

This supplement gives a second derivation of the lattice implication. It shares the continuum identification in Landscape v1. The two derivations therefore rely on the same proof of the determinant martingales and the same Fredholm inversion. The supplement has also received self-review only.

* **[Theorem A](archive/20261213T182331Z/boundary.tex#L107-L149)** assumes a norm time constant, the pointwise tail bound (1.1) and two quadratic bounds (1.2) about a single tangent for i.i.d. nonnegative edge weights of finite exponential moment. Under these assumptions the four-variable limit is equivalent to a Brownian limit for a single profile. Choose one deterministic horizon much longer than the observation scale, fix its destination and move the start along the transverse line. The Brownian statement concerns the joint law of the whole profile. Normality at a single site is insufficient for this argument.
* **[Theorem B](archive/20261213T182331Z/boundary.tex#L150-L211)** uses the continuum assumptions of Landscape through (2.8). The endpoint calculation in Lemmas 3.2 and 3.3 there applies to a bounded Lipschitz test of the centered output. It transfers Brownian invariance to other drifts. Additivity and a uniform third derivative estimate on short slabs force the current to be quadratic. A fixed change of time then supplies (2.9) in the normalization of Landscape.
* **[Section 3](archive/20261213T182331Z/boundary.tex#L212-L359)** gives the geometric estimates at one tangent. It uses a large ratio of successive distances to compare slopes, allowing intervening directions where no curvature is prescribed. Corollary 3.4 applies the compactness and localization arguments of Landscape Section 8.
* **[Section 4](archive/20261213T182331Z/boundary.tex#L360-L447)** compares different lengths in the same weights. The continuation after a first visit is free to return across the cut. Two tilted exit heights bracket the centered increments simultaneously throughout a starting interval. This gives a bound in total variation of the difference of two profiles on the interval and a common infinite-horizon limit in every finite moment norm.
* **[Section 5](archive/20261213T182331Z/boundary.tex#L448-L519)** takes the lattice limit at a fixed horizon ratio first. Only then does the horizon ratio tend to infinity. The converse uses the local Brownian property in [Matetski, Quastel and Remenik, Theorem 4.14](https://arxiv.org/abs/1701.00018v3). The time normalization uses one second difference at scale $n^{-1/3}$. The resulting quadratic ratio limit allows a slowly varying factor. Planar v3 gives the stronger claim of a fixed curvature.
* **[Corollary 6.1](archive/20261213T182331Z/boundary.tex#L520-L557)** explains how to use [Planar (22.15)](archive/20261213T145302Z/planar.tex#L3205-L3216) for just one length and the exact tangent tilt, using Planar (1.1) to exclude a vanishing coefficient. Only the two-site comparison needs a power rate for this route to fixed units. The multisite comparison still supplies the distributional input. Neither the supplement nor the 28-page paper independently proves it from the weight law.`)
await eval(load('k'))("nl -ba alt/out/boundary.tex |sed -n '548,562p'; grep -n -E 'boundary|Landscape v1|[Bb]oundary' /home/scott/FPP-fluctuations/research/README.md|head -13")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

   548	For the two-site test take the Brownian comparison at the actual lattice positions, so the Brownian increment in unscaled units has variance~$\sigma_n^2 w$. Since~$U_{M_n}(w)$ is centered, the rate gives
   549	\begin{equation*}
   550	 \sqrt{\frac{\pi}{2w}}\,\E[|U_{M_n}(w)|]=\sigma_n+O(n^{-\beta})\,.
   551	\end{equation*}
   552	Compare two twentieth powers~$n\le n'\le 2n$ with the same~$w=\nearest{n^{2/3}}$. Apply~\eqref{eq:L1} at the two horizons with~$A=n^{\zeta/6}$. After division by~$\sqrt w$ the error is~$O(n^{-\zeta/6})$, irrespective of which horizon is longer. Thus~$|\sigma_n-\sigma_{n'}|\le C n^{-\min(\beta,\zeta/6)}$. Chaining with ratios in~$[3/2,2]$ up to the last step proves convergence.
   553	\end{proof}
   554	
   555	Under uniform hypotheses the rate of convergence in this last step is uniform. When the horizons are independent of direction, the limiting coefficient is continuous on any interval of such directions. Indeed~$p$ is continuous there by convexity and differentiability. For fixed~$N,i$,~$F_{N,p}(i)$ is finite and concave on an open interval about these tilts, almost surely, by the terminal cost bound at enclosing tilts. Thus the two-site expectations are continuous by~\eqref{eq:profile}. They converge uniformly after normalization.
   556	\Needspace{21\baselineskip}
   557	\begin{thebibliography}{MQR}
   558	\small\raggedright
   559	\bibitem[BK]{BK} J.~van den Berg and H.~Kesten,
   560	\emph{Inequalities with applications to percolation and reliability},
   561	J.\ Appl.\ Probab.\ \textbf{22} (1985), 556--569.
   562	\href{https://doi.org/10.2307/3213860}{doi:10.2307/3213860}.
10:- The supplement [boundary.pdf](archive/20261213T182331Z/boundary.pdf) and its [boundary.tex](archive/20261213T182331Z/boundary.tex) source give an alternative route to the scaling limit. Under a pointwise tail bound and two quadratic bounds at one tangent, the full limit is equivalent to a Brownian limit of passage-time differences to one distant destination. See [the precise comparison with Landscape](LANDSCAPE.md#one-boundary-profile).
30:- [boundary](archive/20261213T182331Z/boundary.pdf) — One boundary profile determines the directed landscape. A criterion at a single tangent, using the continuum identification in Landscape v1. The proof allows the quadratic coefficient to vary with scale.
35:| [boundary v1](archive/20261213T182331Z/boundary.pdf) | [TeX](archive/20261213T182331Z/boundary.tex) | `0b2ec5b70d759f3c0852a91183dd76d145c2ea7187c43bc20bc3e1deae703931` | [B26 .ots](archive/20261213T182331Z/boundary.pdf.ots) | Pending |
224:### Rebuilding Planar v3, Growth v3, Landscape v1 and Boundary v1
232:SOURCE_DATE_EPOCH=1797186187 latexmk -pdf boundary.tex
233:sha256sum planar.pdf growth.pdf landscape.pdf boundary.pdf

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:24:14</summary>

````text
<current_time_reminder>It is 2026-12-13 18:24:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:24:25*

````text
exec
let map=load('bmap').replace("one second difference at scale","the error above the tangent at one offset of size").replace("L520-L557","L520-L555")
let s=load("kmap").replace("## Reproducible checks",map+"\n\n## Reproducible checks").replace(`The PDF was rebuilt in a clean directory and matched its SHA-256 digest.`, `The [ordering checks](checks/boundary_order.py) use only the Python standard library. Run \`python3 checks/boundary_order.py\` from this directory. They cover all 8,192 zero-one environments on a three-column crossing with three heights, including 5,888 environments with ties at a short-strip exit. A separate example shows why the continuation in (4.3) may need to return across the cut.

Both PDFs were rebuilt in clean directories and matched their SHA-256 digests.`)
let here=load('ffdir')+"/research", old=(await eval(load('kr'))(here+"/LANDSCAPE.md")).trim()
if(old!==load("kmap").trim())throw Error("file changed")
store('kmap2',s); await eval(load("kf"))(here+"/LANDSCAPE.md",s)
await eval(load('k'))(`cp -n alt/boundary_order.py ${here}/checks/;cd ${here}; python3 checks/boundary_order.py; git diff --check; git status --short;git diff --stat; python3 - <<'PY'
import re,pathlib
for m in ["LANDSCAPE.md","README.md"]:
 for ref in re.findall(r'\\]\\(([^\\)]+)\\)',pathlib.Path(m).read_text()):
  name,_,a=ref.partition("#")
  if not name or '://' in name: continue
  file=pathlib.Path(name)
  assert file.exists(),ref
  if a.startswith("L"):
   assert int(a.split("L")[-1])<=len(file.read_text().splitlines()),ref
 print(m,'file checks OK')
PY`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:


Passed 8192 configurations including 5888 with tied exits
Passed 23896 simultaneous comparisons of all three profiles
Returning path costs 0 and imposing a single cut costs 6
 M LANDSCAPE.md
 M README.md
 M SHA256SUMS
 M archive/20261213T175129Z/report.json
 M index.json
?? archive/20261213T182331Z/
?? checks/boundary_order.py
 research/LANDSCAPE.md                         | 17 ++++++++++++++++-
 research/README.md                            | 15 ++++++++++-----
 research/SHA256SUMS                           | 11 +++++++++--
 research/archive/20261213T175129Z/report.json |  2 +-
 research/index.json                           | 22 +++++++++++++++++++++-
 5 files changed, 57 insertions(+), 10 deletions(-)
LANDSCAPE.md file checks OK
README.md file checks OK

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:24:26</summary>

````text
<current_time_reminder>It is 2026-12-13 18:24:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:24:29*

````text
exec
await eval(load("ffpush"))("Give a single-profile criterion for convergence to the directed landscape")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.8 seconds
Output:

 research/archive/20261213T182331Z/boundary.pdf.ots | Bin 0 -> 1155 bytes
 research/archive/20261213T182331Z/boundary.tex     | 591 +++++++++++++++++++++
 research/archive/20261213T182331Z/boundary.tex.ots | Bin 0 -> 1120 bytes
 research/archive/20261213T182331Z/report.json      |  34 ++
 research/checks/boundary_order.py                  | 146 +++++
 research/index.json                                |  22 +-
 13 files changed, 830 insertions(+), 10 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   5114af0..1303ad2  HEAD -> main
1303ad2a78958fbd5d7277f39af3f7e06e708dc6
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:24:32</summary>

````text
<current_time_reminder>It is 2026-12-13 18:24:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:24:39*

````text
exec
store("ffchecklimit",`async()=>await eval(load("ff"))("set -eu; for path in 20261213T175129Z/landscape.pdf 20261213T175129Z/landscape.tex 20261213T182331Z/boundary.pdf 20261213T182331Z/boundary.tex 20261213T145302Z/planar.pdf; do digest=$(git show origin/main:research/archive/$path|sha256sum|cut -c1-64);grep -F \\"$digest  archive/$path\\" research/SHA256SUMS; done; git status --short --branch; git log -1 --format=%H -- research/")`)
await eval(load("ffchecklimit"))();await eval(load('epfile'))("checks/stamps.md","18:24:32 UTC B26 Boundary v1 push 1303ad2a78958fbd5d7277f39af3f7e06e708dc6 with checks/boundary_order.py and LANDSCAPE.md. Verified 57 files pairs. B25/B26 pending Bitcoin receipts.")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c  archive/20261213T175129Z/landscape.pdf
6fddd2efcf0a2d4c727938a1daa426357fb8b99ec6182eb9c5dface90cfb9e74  archive/20261213T175129Z/landscape.tex
0b2ec5b70d759f3c0852a91183dd76d145c2ea7187c43bc20bc3e1deae703931  archive/20261213T182331Z/boundary.pdf
60e2c4f1db83ce2aaf7c58b4e3b2987dc3f8cce20fddc0857c538097442044fb  archive/20261213T182331Z/boundary.tex
6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584b9e3b9dc49da5d  archive/20261213T145302Z/planar.pdf
## main...origin/main
1303ad2a78958fbd5d7277f39af3f7e06e708dc6


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:24:39</summary>

````text
<current_time_reminder>It is 2026-12-13 18:24:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:24:45*

````text
send_message_to_user_async
{"message":"The [13-page supplement](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T182331Z/boundary.pdf) is on `main` in [1303ad2](https://github.com/scottnarmstrong/FPP-fluctuations/commit/1303ad2a78958fbd5d7277f39af3f7e06e708dc6). Theorem A makes the full landscape limit equivalent to a Brownian limit for a single profile under the stated pointwise and shape bounds. Theorem B derives the current from invariance at zero slope. Both papers use the same continuum identification proof. I verified the remote hashes and submitted the new timestamps. The [proof map](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/LANDSCAPE.md#one-boundary-profile) shows exactly what still depends on Planar."}
````
<details><summary>Output</summary>

````text
{"accepted":true}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:24:45</summary>

````text
<current_time_reminder>It is 2026-12-13 18:24:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:25:08*

````text
exec
await eval(load("kf"))("status.md",`
18:24:45 UTC 2026-12-13 update. Additional user message after 17:53 note “Does this 28 page paper prove convergence of FPP to the directed landscape? we have the scaling limit” during active work. At 17:55:38 async answered “**Yes, conditional on the estimates in Planar v3.** Theorem A of the [28-page paper](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T175129Z/landscape.pdf) gives convergence of the **entire four-variable passage field** in law, locally uniformly for s<t, to the directed landscape. So if both proposed proofs hold, we have the scaling limit for the lattice laws covered by Planar v3. The critical input is the multisite Brownian comparison, Planar (22.15). I’ve checked the new proof myself. Neither independent review nor Lean verification has established the full chain yet.” Ensure final reply correct after more review. User kept updated on work ~60-90s through 18:24 including proof innovations.
**NEW** 18:24:45 UTC sent “The [13-page supplement](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T182331Z/boundary.pdf) is on main in [1303ad2](https://github.com/scottnarmstrong/FPP-fluctuations/commit/1303ad2a78958fbd5d7277f39af3f7e06e708dc6). Theorem A makes the full landscape limit equivalent to a Brownian limit for a single profile under the stated pointwise and shape bounds. Theorem B derives the current from invariance at zero slope. Both papers use the same continuum identification proof. I verified the remote hashes and submitted the new timestamps. The [proof map](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/LANDSCAPE.md#one-boundary-profile) shows exactly what still depends on Planar.” DO NOT edit frozen files. This is a proposed proof with self-review only. New V8 proof map via text(load("kmap2")), alt/src/00-09.tex assembled alt/out/boundary.tex and preserved alt/freeze/v1/(boundary.tex pdf) and endpoint/boundary.*. All 13p inspected and tested via alt/boundary_order.py. Byte reproducible SOURCE_DATE_EPOCH=1797186187. See load('ffchecklimit') to confirm on origin/main.
**Remaining** continue rigorous self-review/testing esp. Landscape v1 and underlying lattice assumptions incl Planar v3 (22.15) and conditionality, make substantive mathematical progress as appropriate if able. Maintain critical judgement about novel potentially extraordinary proofs. No Agents. No additional drafts unless highly significant, avoid altering any frozen assets. Two timestamp batches B25 load("otslandscape1") submitted 17:51:29 (18:23 UTC pending 6 confirmations ALICE Bitcoin transaction f15f40a1e0ab3e78c0717df57b4ae0e1ac58afb48efcad18a1eb9034e0ce2593 included block 980006 and BOB 6be1b75ed144a4a254c8ee9608c598b291b92a395357a8bbca25908ef936a417) + B26 load("otsboundary1") 18:23:31 UTC new deposit 4 calendars. At 18:22 tip 980008, check at tip≥980011 for Alice. Use await eval(load("otscheck"))(load("otslandscape1")) etc for each B25 B26, use await tools.write_stdin({session_id:...,chars:"",yield_time_ms:6000}) if yields. Once confirmed run await eval(load("registrysync"))(); await eval(load("ffpush"))("Record Bitcoin proofs for ..."); await eval(load("ffchecklimit"))(); record event via await eval(load("epfile"))("checks/stamps.md","UTC ..."); use ffrace if concurrent agent pushes. Wait through 3/3 confirmation per batch. Only send updates when meaningful progress, no need repeat BTC checks. V8 key k (shell) in /home/scott/FPP-exponents/endpoint/checks/limit, ep (shell) in /home/scott/FPP-exponents/endpoint, ff (shell) per local AGENTS instructions private repo. Final answer include links and exact conditions, review status, proof map and confirmations. Deadline Dec14 17:00:56 UTC. Tools update_up_next not listed previously, no sleep required if useful work ongoing.`,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:25:08</summary>

````text
<current_time_reminder>It is 2026-12-13 18:25:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:25:13*

````text
exec
await eval(load('k'))("sed -n '3448,3647p' ../../planar.tex",4580)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Moving the displacement through the layers}\label{i:sec}

We compare two experiments. Move the groups apart and express the change in expected cost as a signed sum over layers. Or leave them fixed and record where the optimizers first agree at a cut. In the second experiment at most one layer contributes. We index the signed changes~$X_o$ and the indicators~$Y_o$ of first agreement by the same sites~$o$. Their absolute contributions are bounded by~$\Lambda_o$. Our aim is to exchange two regions of independent environments so that both quantities follow the region, unchanged. Definition~\ref{i:options} lists the walks to compare.

We retain the setting of Section~\ref{h:sec}. Normalize~$\min f_A=\min f_B=0$. We will choose~$h_0\in(0,10^{-4})$ sufficiently small depending only on the law, and take
\begin{equation}\label{i:choice}
 \zeta_*=h_0/100\,,\qquad 0<a<\zeta_*/100\,.
\end{equation}
All estimates are uniform for the data of Theorem~\ref{h:response} with these fixed exponents. We write \emph{polylogarithmic} for bounds of the form~$C(\log n)^C$. When only this property matters we use~$\mathcal L_n$ for such a factor, which can increase between uses.

\subsection{Arrivals and continuations}

Use the support at~$t$ for \emph{every} tilt in~\eqref{h:window}. Put~$\delta=q-p$ and
\begin{equation}\label{i:K}
 K^{(i)}(y,w)=D_L^{(i)}(y,w)-L\psi(p)-p(w-y)\,,\qquad 0\le i<m\,.
\end{equation}
The random costs~$K^{(i)}$ are independent from layer to layer. We put the entire effect of~$\delta$ at the two ends. For~$J=A,B$ define arrivals and continuations by
\begin{align}
 D_0^J(y)&=f_J(y)+\delta y\quad(y\in I_J)\,,&
 D_{i+1}^J(w)&=\min_y\{D_i^J(y)+K^{(i)}(y,w)\}\,,\label{i:D}\\
 H_m(y)&=-\delta y\,,&
 H_i(y)&=\min_w\{K^{(i)}(y,w)+H_{i+1}(w)\}\,.\label{i:H}
\end{align}
Use~$+\infty$ at missing initial sites. Thus
\begin{equation}\label{i:level}
 M_J=\min_y(D_i^J(y)+H_i(y))=U_J-N\psi(p)\,,\qquad
 \Delta=M_A-M_B\,.
\end{equation}
The arrivals~$D_i^J$ use only layers before the cut and the continuation~$H_i$ only layers after it. We record the facts about minimization that we will also need after changing fields.

\begin{lemma}[Choice of walks]\label{i:choicewalk}
The finite values in~\eqref{i:D}--\eqref{i:level} are attained and have moments of every order at fixed sites. Give each ordinary edge an independent secondary weight, uniform on~$[1,2]$ and independent of the primary weights. Transitions and end prices have secondary cost zero. Almost surely the lexicographic minima are attained and unique. Two selected walks with the same terminal problem continue together from any common vertex in the same layer copy.
\end{lemma}

\begin{proof}
\step{Escape to infinity}
Put~$s=(m-i)L$. Since~$\mv-|q|\ge c_0>0$, for each fixed entrance~$y$ and~$u\ge0$, with probability at least~$1-C\exp(-cu)$ every layered walk from~$y$ to any exit~$w$ satisfies
\begin{equation}\label{i:escape}
 T(\pi)-q(w-y)-s\psi(p)\ge c|
… [11696 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:25:13</summary>

````text
<current_time_reminder>It is 2026-12-13 18:25:13 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:25:38</summary>

**Setting up variance decomposition**

**Testing negative association**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:25:57</summary>

**Considering bounded Lipschitz tests**

**Examining time-reversal duality**

**Assessing continuum reversal**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:26:16</summary>

**Deriving the generator identity**

**Testing the endpoint lemma**

</details>

*Tool call — 2026-12-13 18:26:17*

````text
exec
await eval(load('k'))("sed -n '5300,5368p;5565,5643p' ../../planar.tex",2900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2934)
Total output lines: 136

The deterministic argument from Lemma~\ref{y:upper} through~\eqref{y:lex} works on this event for every admissible completion. No probability is taken over a universal condition on completions.
\end{proof}

\section{Choosing the exchange without bias}\label{x:sec}

Return to physical costs in the two samples of Section~\ref{i:goal}, with radii~\eqref{m:radii}. Take the product of the measures~\eqref{m:measure}, writing events for their indicators. By independence and~\eqref{m:mass},
\begin{equation}\label{x:measure}
 \mathfrak m(F)=\sum_{o\in\mathcal O,\,\bar o\in\bar{\mathcal O}}
       \E[\Lambda_o\bar\Lambda_{\bar o} F(o,\bar o,\text{samples})]\,,\qquad
 \mathfrak m(1)\le C_\epsilon n^\epsilon\quad(\epsilon>0)\,.
\end{equation}
For a \emph{fixed} pair of sites we use two operations.
\begin{enumerate}
\item The \emph{swap}~$\sigma_r$ interchanges all edge data in~$\mathcal C_r$ of~\eqref{y:regions}, using the same identification as in Section~\ref{y:sec}. This fixed permutation preserves the law and is its own inverse. It permutes the four assignments~$(k,k')$ by interchanging their second indices.
\item The \emph{change}~$\Xi_r$ of Proposition~\ref{y:main} acts on the four intervals~\eqref{y:four} in~$|y|<D-1$ and leaves the holes~$\mathcal H_r$ intact. It uses independent fresh randomness, and for every event~$B$ in the two samples,
\begin{equation}\label{x:density}
 \PP(\Xi_r\in B)\le C_\Xi\PP(B)
\end{equation}
under product law, writing~$\Xi_r$ also for the output. By simple function approximation, for any nonnegative measurable~$f$ of the two samples,
\begin{equation}\label{x:function}
 \E[f(\Xi_r)]\le C_\Xi\E[f]\,.
\end{equation}
The left side averages also over the fresh randomness. These bounds hold for each fixed site pair, with the change depending on that pair and~$r$.
\end{enumerate}
The swap cancels terms in~\eqref{i:exchange}. The change lets us count how often a swap is possible. We will swap at the first successful radius in decreasing order. For this to be an involution the swap must preserve every earlier failure.

\subsection{Interval tests invariant under swaps}

Extend by independent layers as in Section~\ref{l:sec}, identifying the intervals~$I$ of~\eqref{l:shell}. For~$E(I,r)$ require in both samples after \emph{any subset} of the swaps~$\sigma_l$ with~$l\in\mathcal D$, $l\le r$,
\begin{equation}\label{x:test}
 Z_I\le Z\chi(h_I,r)^\lambda\,.
\end{equation}
Include the empty subset. On the layer immediately following the central cut impose~\eqref{x:test} also after~\eqref{i:fill} for every cutoff in the cell, in each arrangement of the ordinary and auxiliary fields. This is the entire fixed list of modifications in Definition~\ref{i:options}. We test it without using labels, prices or the walks selected by either optimization. Write
\begin{equation}\label{x:split}
 E_r=\bigcap_I E(I,r)=A_r\cap B_r
… [8749 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:26:17</summary>

````text
<current_time_reminder>It is 2026-12-13 18:26:17 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:26:40</summary>

**Analyzing fixed-site sufficiency**

**Checking local coding bounds**

**Resolving endpoint ambiguity**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:26:50</summary>

**Refining discrepancy estimates**

</details>

*Tool call — 2026-12-13 18:26:50*

````text
exec
await eval(load('k'))("sed -n '5367,5570p' ../../planar.tex",4300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\end{equation}
More explicitly, split a realization into exterior~$x$ and interior~$z$ and write~$\rho_r$ for the joint product law of all weights in the two holes, including auxiliary and secondary weights. Then
\begin{equation}\label{x:integral}
 g_r(x)=\int\one_{A_r}(x,z)\one_{J_r^c}(x,z)\,\rho_r(\diff z)\,,
 \qquad G_r^0=\{g_r=0\}\,.
\end{equation}
This is the version~\eqref{o:integral}. It tests only the exterior. In particular~$\PP(G_r\cap J_r^c)=\E[\one_{\{g_r=0\}}g_r]=0$. The separate requirement~$A_r$ in~$G_r$ tests the actual filling.

\begin{lemma}\label{x:decision}
Up to null sets,~$G_r$ is invariant under~$\sigma_r$ and also under~$\sigma_l$ for~$l\in\mathcal D$ and~$l\le h r$. On~$G_r$, applying~$\sigma_r$ interchanges the two vectors in~\eqref{y:vector}, preserves their product weight and changes~$\Delta$ of the first sample by at most~$4 Q_r$.
\end{lemma}

\begin{proof}
The swap~$\sigma_r$ permutes the second indices in the four assignments. Hence it preserves~$J_r$ as well as~$A_r$. It acts separately on the exterior and interior coordinates in~\eqref{x:integral}, and its interior permutation preserves~$\rho_r$. Changing variables there gives~$g_r(\sigma_r x)=g_r(x)$, writing~$\sigma_r x$ for the swapped exterior. For~$l\le hr$ the entire region~$\mathcal C_l$ lies inside~$\mathcal H_r$, since~$W_l\le W_r$. Thus~$\sigma_l$ leaves~$x$ fixed and preserves~$A_r$ by the subset test. This proves both invariances.

On~$J_r$ the assignments~$(1,1)$ and~$(2,1)$ have the same hole and matching exterior arrays. So do~$(2,2)$ and~$(1,2)$. Proposition~\ref{i:equal} identifies their respective vectors, as explained at~\eqref{y:vector}. The actual swap sends the original pair~$(1,1),(2,2)$ to~$(1,2),(2,1)$. This exchanges the two vectors, and item~3 controls the change of~$\Delta$.
\end{proof}

\begin{lemma}[First successful radius]\label{x:first}
Fix a pair of sites and a list~$r_1>\cdots>r_J$ with~$r_{i+1}\le h r_i$. Write~$j_*$ for the first~$j$ with~$G_{r_j}$, or~$J+1$ if none. The map
\begin{equation}\label{x:phi}
 \Phi(\omega)=
 \begin{cases}
  \sigma_{r_{j_*}}(\omega)&j_*\le J\,,\\
  \omega&j_*=J+1
 \end{cases}
\end{equation}
on the pair of samples preserves the product law. Almost surely~$j_*\circ\Phi=j_*$ and~$\Phi^2$ is the identity. On success it exchanges the two vectors in~\eqref{y:vector} and changes the first~$\Delta$ by at most~$4Q_{r_{j_*}}$.
\end{lemma}

\begin{proof}
For~$j\le J$ the event of first success at~$j$ is
\begin{equation*}
 \mathcal S_j=G_{r_j}\cap\bigcap_{i<j}G_{r_i}^c\,.
\end{equation*}
The fixed swap~$\sigma_{r_j}$ preserves the first factor by Lemma~\ref{x:decision}. It preserves each earlier failure by the other invariance in that lemma, since~$r_j\le h r_i$. Hence it maps~$\mathcal S_j$ to itself up to null sets. The list is finite, so the exceptional sets and their images under the fixed swaps can all be discarded. On~$\mathcal S_j$ the second application of~$
… [12783 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:26:51</summary>

````text
<current_time_reminder>It is 2026-12-13 18:26:51 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:27:14</summary>

**Verifying Planar profiles**

**Checking companion assumptions**

**Checking increment derivative**

</details>

*Tool call — 2026-12-13 18:27:17*

````text
exec
await eval(load("k"))("grep -nE '\\(4\\.5\\)|\\(4\\.7\\)|\\(3\\.11\\)|\\(3\\.10\\)|\\(4\\.14\\)|extended kernel' refs/1701.00018.txt|head -33; sed -n '1394,1478p' refs/1701.00018.txt; sed -n '125,211p' refs/2412.13032.txt",3000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4190)
Total output lines: 204

121:calculation of its transition probabilities. These transition probabilities are given in (4.7) and define the
171:fixed point (in (4.7) and Prop. 4.3); readers mostly interested in the physical implications may wish to
317:two main ingredients. The first is a path integral version of the extended kernel formula (2.5) for the
1000:          St,x (z) =               dw e 3 w +xw +zw = t−1/3 e 3t2 − t Ai(−t−1/3 z + t−4/3 x2 ),                          (3.10)
1010:                          St,x (v, u) = EB(0)=v St,x−τ (B(τ ), u)1τ <∞                             (3.11)
1015:in (3.11) is finite will be proved in Appx. A. St,x  really depends only on the values of h on [0, ∞),
1051:   18It is important that we use B(τ ) in (3.11) and not h(τ ) which, for discontinuous initial data, could be strictly larger.
1097:w± (xε /t, uε /t). Keeping in mind that S−t,x = (St,x )∗ , from (3.10) we see then that as, ε & 0, the
1350:where St,x = exp{x∂ 2 + 3t ∂ 3 } are defined by the kernels in (3.10). Before the limit, the right hand
1389:                                                      + (St,x−xi )∗ St,−x+xj − (St,x−xi                 ) St,−x+xj .      (4.5)
1435:      Ph0 (h(t, x1 ) ≤ a1 , . . . , h(t, xm ) ≤ am ) = det I − χa Kt,ext 0 χa 2           ,     (4.7)
1497:consequence, the right hand side of (4.7) can be written as det I − Kt/2                      K−t/2                  (after
1534:to follow directly from the fixed point formula (4.7) (see also Thm. 4.4 in the case of (iii)), and the
1562:of the fixed point (Thm. 4.5(iii,vi)) together with (4.14), we know the one dimensional marginals
1569:   To show that pm (a1 , . . . , am ) −→ 1 at the desired speed as all ai → ∞ one can use (4.7) together
1695:4.4. Recovery of the Airy processes. Although the determinantal formula (4.7) used in the definition
1701:                                  h(1, x; du ) + (x − u)2 = A2 (x)                  (sometimes simply A(x)). (4.14)
1716:CFP10]. However, using (4.7) in these cases involves averaging over the initial randomness and hence verifying directly that
1723:(4.7). The Airy1 and Airy2 processes can be obtained analogously (or in the limits x → ±∞). We
1724:have to take h0 (x) = −∞ for x < 0, h0 (x) = 0 for x ≥ 0 in (4.7). It is straightforward to check that
1744:K2→1 the extended kernel for the Airy2→1 process, as given in [QR13b, Eq. 1.8] (see also [BFS08]).
1959:(4.7) is trace class (after conjugation by ϑ, defined in (4.6)) and depends continuously on the initial
1966:is apparently harder than the extended kernel formulas because those are always surrounded by explicit
1990:   The form of the kernel for g ∈ LC can be written explicity using the right hand side of (4.5),
2106:Thm. 3.3] to the extended kernel formula det(I − χa K                       e hypo(h0 ) is the conjugated
2110:determinant is the same as the one in (4.7)
… [8840 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:27:17</summary>

````text
<current_time_reminder>It is 2026-12-13 18:27:17 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:27:21 UTC

I’m checking the parts shared by both scaling arguments, especially the step from one-time profile laws to a single jointly coupled landscape. A Tracy–Widom law at one endpoint would leave that step open. The proof uses all finite maxima of narrow wedges.

*Tool call — 2026-12-13 18:27:22*

````text
exec
await eval(load("k"))("sed -n '209,252p' refs/2412.13032.txt; sed -n '988,1016p;1371,1395p' refs/1701.00018.txt; curl -sSf --max-time 5 https://mempool.space/api/blocks/tip/height;echo;",2200)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Theorem 1.3. Consider a family of random operators Ks,t ∶ NW → UC0 , s ≤ t ∈ Q such that:

                                                                                       d
  1. (KPZ fixed point marginals) For all f ∈ NW and s ≤ t ∈ Q, we have Ks,t f = ht−s f .

  2. (Independent increments) For any collection of disjoint intervals [si , ti ], i = 1, . . . , k, the op-
     erators Ksi ,ti , i = 1, . . . , k are independent.

  3. (Monotonicity) For any s ≤ r < t ∈ Q and any f, g ∈ NW, if g ≤ Ks,r f then Kr,t g ≤ Ks,t f .

  4. (Shift commutativity) For all s < t ∈ Q, f ∈ NW, c ∈ Q, Ks,t (f + c) = Ks,t f + c.

Then there exists a directed landscape L such that almost surely, for any s < t ∈ Q, f ∈ NW, x ∈ R
we have
                                 Ks,t f (x) = sup f (y) + L(y, s; x, t).                       (7)
                                               y∈R

Remark 1.4.    1. As in the previous theorem, the time index set Q could be replaced with P ∩ I
   for any countable dense set P and any open interval I. We could also replace Q with any
   countable dense set when defining NW.

  2. The marginal condition 1 in Theorem 1.3 is different from condition 3 in Theorem 1.1: condi-
     tion 3 in Theorem 1.1 asks for matching multi-time marginals starting only from the narrow
     wedge initial condition, whereas 1 in Theorem 1.3 asks only for fixed-time marginals, but
     from a dense set of initial conditions. In practice, these conditions are interchangeable; we
     have included the two versions for flexibility in applications.

  3. Finally, we point out that the existence of a variational formula of the form (7) for some
     field L (not necessarily a directed landscape) is equivalent to saying that Ks,t satisfies max-
     preservation:
                                       Ks,t (f ∨ g) = Ks,t f ∨ Ks,t g.
     Max-preservation fails for many prelimiting models (e.g. ASEP in the basic coupling), and we
     do not have a simple argument for how it arises in the limit. Rather, we prove this through
     utilizing the full power of Theorem 1.1 and the variational characterization (6) of the law of
     the KPZ fixed point.
     This point is related to the fact that there are many natural prelimiting couplings of random
     growth models that do not arise from an underlying geodesic space. One upshot of Theorem
     5.2 is that geodesics emerge in the limit as long as we started from an underlying coupling with
     (approximate versions of) the independent increment, monotonicity, and shift commutativity
     properties.

In the statement of Theorem 1.3, we have restricted our initial conditions to the (essentially arbi-
trary) dense set NW mostly for convenience. Other initial conditions come along for the ride.

                                                        R
                                                          h dw e         . The St,x act by convolution
        
… [3693 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:27:22</summary>

````text
<current_time_reminder>It is 2026-12-13 18:27:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:27:26*

````text
exec
await eval(load("otscheck"))(load("otsboundary1"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"848620","wall_time_seconds":1.00125315,"session_id":64623,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:27:27</summary>

````text
<current_time_reminder>It is 2026-12-13 18:27:27 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:27:27</summary>

````text
<command_sessions>running 64623</command_sessions>
````

</details>

*Tool call — 2026-12-13 18:27:29*

````text
exec
text(await tools.write_stdin({session_id:64623,chars:"",yield_time_ms:5000,max_output_tokens:500}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"68e192","wall_time_seconds":0.000015069,"exit_code":0,"original_token_count":230,"output":"Calendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://alice.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T18:27:27+00:00\",\n \"manifest_sha256\": \"855abb20bfaa55192bc231ffae7ea55477a3796b6fb2b8fdcac1bee69c170bd3\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:27:29</summary>

````text
<current_time_reminder>It is 2026-12-13 18:27:29 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:27:29</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:27:52</summary>

**Developing Palm-measure argument**

**Testing semigroup interleaving**

**Defining the tilt parameter**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:28:11</summary>

**Checking stationarity argument**

**Testing drift invariance**

**Testing barrier covariance**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:28:18</summary>

**Testing center-of-mass variation**

</details>

*Tool call — 2026-12-13 18:28:18*

````text
exec
text(await tools.clock__curr_time({}));await eval(load('k'))("sed -n '145,200p' ../../planar.tex; cat src/10.tex",4300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 18:28:18 UTC"}
\clearpage
\markboth{1\enspace Introduction}{}

\subsection{The shape and the size of the fluctuations}

Why should the exponent governing a random distance say anything about the smoothness of a deterministic curve? Put~$g(t)=\mu(1,t)$ for~$t\in\R$. Consider three destinations on the same vertical line. Start with~$(n,nt)$ and move the endpoint up or down by~$w$. The average increase in the time constant is
\begin{equation}\label{intro:second}
 n\dd_t(w/n)\,,\qquad \dd_t(u)=\tfrac12\big(g(t+u)+g(t-u)\big)-g(t)\,.
\end{equation}
The average removes the linear cost of changing direction. The remaining quantity is nonnegative by convexity. It makes sense even on a flat segment or at a corner (Figure~\ref{fig:chord}).

\begin{figure}[htb]
\centering
\begin{tikzpicture}[x=1cm,y=1cm,font=\small]
 \begin{scope}
  \draw[thin,guide] (0,-.36)--(0,2.77) (4.38,-.36)--(4.38,2.77);
  \fill[window!70] (0,1)--(4.38,2.49)--(4.38,-.03)--cycle;
  \draw[pathA] (4.38,2.49)--(0,1)--(4.38,-.03);
  \draw[pathB] (0,1)--(4.38,1.23);
  \node[markpoint] at (0,1) {};
  \node[left] at (0,1) {$0$};
  \foreach \y/\textlabel in {2.49/{nt+w},1.23/{nt},-.03/{nt-w}}{
    \node[markpoint] at (4.38,\y) {};
    \node[right] at (4.46,\y) {$\textlabel$};}
  \draw[guide,thin,<->,>=Stealth] (0,-.57)--(4.38,-.57);
  \node[fill=white,inner sep=2pt] at (2.19,-.57) {$n$};
 \end{scope}
 \begin{scope}[xshift=9.75cm]
  \draw[guide,thin] (-2.72,-.3)--(2.72,-.3);
  \foreach \x/\y/\slope in {-2.15/1.26/{t-u},0/.2/t,2.15/2.5/{t+u}}{
    \draw[trace] (\x,-.3)--(\x,\y);
    \node[below] at (\x,-.3) {$\slope$};}
  \draw[pathA] (-2.15,1.26) .. controls (-.71667,-.56667) and (.71667,-.15333) .. (2.15,2.5);
  \draw[pathB] (-2.15,1.26)--(2.15,2.5);
  \foreach \x/\y in {-2.15/1.26,2.15/2.5,0/1.88,0/.2}
    \node[markpoint] at (\x,\y) {};
  \draw[saving,thick,<->,>=Stealth] (0,.28)--(0,1.8);
  \node[left,saving] at (-.03,1.01) {$\dd_t(u)$};
  \node[right,lowerline] at (1.60,1.28) {$g$};
 \end{scope}
\end{tikzpicture}
\caption{The outer chords have slopes~$t\pm u$, where~$u=w/n$. Their mean cost divided by~$n$ is the height of the dashed secant at~$t$. The middle chord costs~$ng(t)$, giving the vertical difference~$\dd_t(u)$.}\label{fig:chord}
\end{figure}

To compare~\eqref{intro:second} with a random change in cost, cross a strip of length~$n$ from height~$i$ on the left face to any site on the right. Credit the path~$q$ per unit of net height gained. Write~$F_{n,q}(i)$ for the minimum cost. Theorem~\ref{c:stat} shows that moving the start by~$w$ changes this minimum by at most~$C\sqrt w$ in~$L^2$. The constant is independent of~$n$ when the tilt~$q$ stays in a compact subinterval of~$(-\mu(e_2),\mu(e_2))$.

Balancing the two changes suggests a cost scale~$Q=R(n,t)$ and a transverse scale~$W$ given by
\begin{equation}\label{intro:units}
 n\dd_t(W/n)=Q\,,\qquad W=Q^2\,.
\end{equation}
Write~$\nearest{v}=\lfloor v+1/2\
… [9633 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:28:18</summary>

````text
<current_time_reminder>It is 2026-12-13 18:28:18 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:28:23 UTC

I checked [Dauvergne and Zhang’s Theorem 1.3](https://arxiv.org/abs/2412.13032v3) against the proof. It accepts one-time laws for every finite rational maximum of narrow wedges, together with independence, monotonicity and vertical shifts. That matches the version used in Section 6. The theorem does not require the paper to compute multi-time Fredholm formulas.

*Tool call — 2026-12-13 18:28:25*

````text
exec
await eval(load('k'))("sed -n '3647,3794p' ../../planar.tex; sed -n '4960,5049p' ../../planar.tex",5850)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\begin{definition}\label{i:options}
An \emph{option} at~$o$ for class~$J$ is one of the following, ignoring labels and lag.
\begin{enumerate}
\item Use the ordinary layered walks.
\item Use a displacement of~$-d$ at cut~$i+1$.
\item Use the modified layer~$\widetilde K^{(i)}_z$ for any~$z\in J_o$ with or without a displacement of~$-d$ at cut~$i$.
\end{enumerate}
Here ordinary means with the original weights and no displacement. The displacements cost zero. Use~$A$ on actual walk pieces and prices~$D_0^J,H_m$ at the two ends.
\end{definition}

The walks to be tested at~$o$ will be all these options with priced cost
\begin{equation}\label{i:short}
 \text{value}\le M_J+4 b_L\,,\qquad J=A,B\,.
\end{equation}

We give a local criterion for two instances to have identical contributions. They have common~$n,t$ but may have different tilts, lengths, initial sets and prices. Denote the second instance by bars. Translate by~$\bar o-o$, identifying cut~$i+l$ with cut~$\bar i+l$ and cell~$J_o$ with~$J_{\bar o}$.

\begin{definition}[Matching conditions]\label{i:conditions}
Choose two cuts~$0<i_-<i<i+1<i_+\le m$ with corresponding cuts in the second instance. Choose the same nonempty finite windows of transition heights~$\mathcal W_-,\mathcal W_+$ on the corresponding cuts after translation. Specify a common region of ordinary vertices and edges in the intervening layers, keeping both copies of internal cuts. Require the following.
\begin{enumerate}
\item In both instances every walk in~\eqref{i:short} uses the windows at the two transitions and stays in the region between them. Include both ends of a displacement and use the final height if the later cut is terminal.
\item In the region the ordinary primary and secondary weights agree. For each~$z\in J_o$ the outputs of~\eqref{i:fill} agree on its edges of layer~$i$ for corresponding cutoffs. This includes the auxiliary weights used in vacancies.
\item On the windows, after identifying heights by translation,
\begin{equation}\label{i:windows}
 \bar D^{J}_{\bar i_-}=D^J_{i_-}+a_J\quad\text{on }\mathcal W_-\,,\qquad
 \bar H_{\bar i_+}=H_{i_+}+a_H\quad\text{on }\mathcal W_+\,.
\end{equation}
The secondary minima among the corresponding primary minimizers also differ by constants on these windows, one per class on the left and one common constant on the right.
\end{enumerate}
\end{definition}

The part of a walk between the cuts begins in the entrance copy at~$i_-$ and ends in the exit copy at~$i_+$. Record its two endpoints, its edges, its option and the heights immediately before and after each internal transition. The option fixes the displacement independently of any label. A constraint on such a part can thus be imposed before we decide which class supplies the prefix (Figure~\ref{fig:rivals}).

\begin{figure}[tb]
\centering
\begin{tikzpicture}[x=1.03cm,y=1cm,font=\small]
 \fill[window!45] (0,-1.26) rectangle (9.55,1.26);
 \fill[window] (4.05,-1.26) rectangle (
… [18600 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:28:25</summary>

````text
<current_time_reminder>It is 2026-12-13 18:28:25 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:28:40</summary>

**Checking signed-sum cancellation**

</details>

*Tool call — 2026-12-13 18:28:44*

````text
exec
await eval(load("kwt"))(["first passage percolation Busemann process convergence Brownian motion 2026 square lattice central limit theorem geodesic increments FPP Armstrong", "site:arxiv.org Busemann processes first passage percolation CLT conjecture 2026 stationary horizon KPZ universality", "i.i.d. first-passage percolation Busemann CLT Brownian proof lattice central limit increments undirected FPP 2026 limit shape"],"bu26", "long",6600,440)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

2

ALICE WANG

## 2. First passage percolation (FP (https://math.uchicago.edu/~may/REU2025/REUPapers/Wang%2CAlice.pdf#page=2)
citeturn192search12 [wordlim: 200] Published: 1.2 years ago; Crawled: last week; The model of \(d\)-dimensional first passage percolation (FPP) is based on assigning random “weights” \(\tau_e\), according to a given probability distribution, to each edge \(e\) on the lattice \(\mathbb{Z}^d\). ... The usefulnes
The Annals of Probability (https://www.imstat.org/publications/aop/aop_52_5/aop_52_5.pdf#page=6)
citeturn192search13 [wordlim: 200] Published: 2.3 years ago; Crawled: 7 months ago; DIFFUSIVE SCALING LIMIT OF THE BUSEMANN PROCESS ... In exponential last passage percolation, we consider the rescaled Busemann process ... The limiting process G, which can be thought of as the Busemann process under the KPZ scaling, can be described as an
Permutation invariance in last-passage percolation and the distribution of the Busemann process (https://link.springer.com/article/10.1007/s00440-026-01516-7)
citeturn192search0 [wordlim: 200] Published: 4 months ago; Crawled: 2 weeks ago;   * Volume 196, pages 2609–2674 (2026) ... This was first seen in the influential works of Newman [49] and Hoffman [39, 40] for first-passage percolation (FPP). Since then, the construction and dis
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=21)
citeturn192search14 [wordlim: 200] Published: 2.3 years ago; Theorem 2.21 (Theorem 4 [37], Theorem 1.2 [130]). ... Show that the d-dimensional cube is not a possible limit shape for a
FPP model with independent, identically distributed passage times. ... in the case of stationary (not necessarily i.i.d.) passage times.
Theorem 2.21
The Annals of Applied Probability (https://www.imstat.org/publications/aap/aap_25_1/AAP_25_1.pdf#page=28)
citeturn192search15 [wordlim: 200] Published: 12.0 years ago; Crawled: 8 months ago; In this paper, we consider this question for first-passage percolation on a wide class of subgraphs of ℤ²: those whose vertex set is infinite and connected with an infinite connected complement. ... Specializing to the case of the half-plane, we 
Permutation invariance in last-passage percolation and the distribution of the Busemann process (https://pmc.ncbi.nlm.nih.gov/articles/PMC13719824/pdf/#page=1)
citeturn192search16 [wordlim: 200] Published: 5 months ago; Crawled: last week; Probability Theory and Related Fields (2026) 196:2609–2674 ... # Permutation invariance in last-passage percolation and the distribution of the Busemann process ... More specifically, the Busemann 
Central limit theorem for first-passage percolation time across thin cylinders (https://experts.illinois.edu/en/publications/central-limit-theorem-for-first-passage-percolation-time-across-t/)
citeturn192search1 [wordlim: 200] Published: 13.4 years ago; Crawled: 2 months ago; We prove that first-passag
… [3648 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:28:45</summary>

````text
<current_time_reminder>It is 2026-12-13 18:28:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:28:51*

````text
exec
await eval(load('k'))("sed -n '4539,4730p' ../../planar.tex",4400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Where a layer contributes}\label{m:sec}

Both the cost change and the first common cut in Section~\ref{i:sec} are supported on encounters. To prove this we locate the cutoff when moving the displacement changes the minimum.

Use primes for units at~$t'=t_q$, and recall~\eqref{h:tilts}. We will repeatedly use
\begin{equation}\label{m:units}
 Q_L/Q\le C n^{-1/200}\,,\qquad d/W\le C n^{-1/100}\,,\qquad
 c n^{\zeta_*/10}Q\le Q_N'\le C n^{\zeta_*/2}Q\,,
\end{equation}
by~\eqref{w:growth} at both slopes. In particular~$|\delta|d\le C Q_L$ for~$\delta=q-p$.

\subsection{Repair in one layer}

Use Definition~\ref{i:options} at any layer~$i$, extending cutoffs to~$|z|\le n^3$ and both infinities. There are polynomially many choices of layer, cutoff and displacement. We first impose bounds on this entire list without consulting any labels.

\begin{lemma}\label{m:optional}
On an event of overwhelming probability each option minimum differs from~$M_J$ by at most~$\mathcal L_n Q_L$ and at every lag
\begin{equation}\label{m:uniform}
 |V_i^\pm(b)-V(b)|\le \mathcal L_n Q_L\,.
\end{equation}
For fixed~$B_1$, optional walks of value at most~$M_J+(\log n)^{B_1}Q_L$ have heights in~$[-n^2,n^2]$ and transverse motion at most~$\mathcal L_n W_L$ in layer~$i$. Replacing this layer and removing the displacement gives ordinary walks of slack at most~$\mathcal L_n Q_L$, preserving heights before any displacement at~$i$ and after any displacement at~$i+1$.
\end{lemma}

\begin{proof}
\step{The list of fields}
For a fixed choice, use~\eqref{i:fill} first, and undo the displacement by translating every subsequent layer up by~$d$, including the modified layer if the displacement precedes it. These are distinct coordinates of independent fields. After translation the problem has the ordinary law up to an additive terminal correction bounded by~$|\delta|d$. This also covers a displacement at the final cut. By Proposition~\ref{l:whole} with~$s_0=L$, in every field on the list the height and motion bounds hold relative to its own minimum, for any fixed polylogarithmic slack in units of~$Q_L$. Indeed the slack for the walk's own start is no larger. The probability assertion follows by a polynomial union, including over the starting sites.

In all these fields, for pairs across one layer of heights bounded by~$2n^2$ and transverse displacement at most~$\mathcal L_n W_L$, the minimum has absolute reduced cost at most~$\mathcal L_n' Q_L$ by~\eqref{l:sub} and~\eqref{g:upper}. Thus we can replace the layer of an ordinary minimizer by a crossing for a prescribed option, moving one endpoint by at most~$d$. The same replacement from an option minimizer gives an ordinary crossing. This proves the minimum comparison. Reapply the motion bounds with the enlarged tolerance to get the repair assertion.

\step{Putting the labels back}

For the lower bound in~\eqref{m:uniform} drop label constraints. For the upper bound in~\eqref{i:minus} use 
… [14596 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:28:51</summary>

````text
<current_time_reminder>It is 2026-12-13 18:28:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:28:57*

````text
exec
await eval(load('k'))("sed -n '4281,4478p' ../../planar.tex",4560)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Encounters at a fine cut}\label{o:sec}

We pass from boxes of width~$W_r$ to a single layer and a window of width~$W_L$. Two uses of Proposition~\ref{e:moment} will be needed. We first shift the boxes in time to make the tests independent at successive radii. Then we count inside a larger box, conditionally on its exterior.

Take the two problems of~\eqref{e:value} with deterministic prices, $N\le3 n^{1.01}$ a multiple of~$L$, and all the weights independent with law~$\nu$. Use~$\mathcal D=\mathcal D(\lambda_1,\lambda_2)$ of~\eqref{l:radii} and take
\begin{equation}\label{o:scale}
 0<\upsilon<\lambda_1/2\,,\qquad R_*=2 n^{1-\lambda_1+\upsilon}\,,\qquad
 P_n^*=(\log n)^{A_0}\,,\quad A_0\ge1\,.
\end{equation}
Consider fine locations~$o=(iL,jd)$ with integer~$i,j$, $|jd|\le n^3$ and time distance at least~$R_*$ from the two ends. We call such an~$o$ an \emph{encounter} if there are walks, one for each problem, with all the following properties.
\begin{enumerate}
\item They have slack at most~$P_n^* Q_L$ and share no ordinary edge up to the cut at~$o_1$.
\item Their sites at this cut have~$|P_o|\le P_n^* W_L$.
\item At each cut at time distance~$s\in[L,R_*]$ from~$o_1$, both have~$|P_o|\le P_n^* W_s$.
\end{enumerate}
Write~$\mathcal E$ for this set. The last condition replaces the control from a terminal tilt.

Fix an integer~$R_0\ge4$, $D_0\ge1$ and~$0<\eta_0<1/4$. For a location~$o$, $r\in\mathcal D$, consider all walks of a given problem with
\begin{equation}\label{o:walks}
 \text{slack at most }\sigma Q_r\,,\qquad
 |P_o|\le D_0 W_r\quad\text{in the layers with }|v_1-o_1|\le(R_0+4)r\,.
\end{equation}
Here~$\sigma>0$ is a fixed small number to be chosen. Say that~$r$ \emph{passes} at~$o$ if for each problem separately the following hold in~$[o_1-R_0r,o_1+R_0r]$.
\begin{enumerate}
\item At each cut in this interval the diameter of the heights of these walks is at most~$\eta_0 W_r$.
\item Every pair of these walks shares an ordinary edge in every subinterval of whole layers of length at least~$\eta_0 r$ in this interval.
\end{enumerate}
Disjoint prefixes belong to different problems. Each comparison here is within one problem.

\begin{theorem}\label{o:count}
Uniformly over the prices, for every fixed integer~$j\ge1$ and~$\epsilon>0$,
\begin{equation}\label{o:total}
 \E[|\mathcal E|^j]\le C_{j,\epsilon} n^\epsilon\,.
\end{equation}
Given any~$\delta>0$, there exist~$\sigma,c_1>0$ such that
\begin{equation}\label{o:many}
 \E\big[\#\{o\in\mathcal E:\text{more than }\delta|\mathcal D|\text{ radii fail at }o\}\big]
       \le C n^{-c_1}\,.
\end{equation}
\end{theorem}

In particular by Cauchy--Schwarz, for any event~$B$ of probability at most~$C n^{-b}$ with fixed~$b>0$,
\begin{equation}\label{o:rare}
 \E\left[|\mathcal E|\one_B\right]\le C_b n^{-b/4}\,.
\end{equation}

\subsection{Shifting the test boxes}

\begin{proof}[Proof of~\eqref{o:total}]
Take an arbitrarily small exponent~$\theta>0$ and use
… [13913 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:28:57</summary>

````text
<current_time_reminder>It is 2026-12-13 18:28:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:29:02*

````text
exec
await eval(load('k'))("sed -n '4730,4960p' ../../planar.tex",5120)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Prescribing a cost along a curve}\label{v:sec}

To obtain exact agreement in Proposition~\ref{i:equal}, we first bring paths with different exterior data close together. We will prescribe a crossing cost along each of two curves, offsetting the difference in prices of reaching them. Even for a two-point law we can approximate these costs accurately. We use just two strengths of change in each short interval, choosing the next one according to the actual minimum reached so far.

Take an interval of whole layers of length~$\alpha r$ for~$r$ in~\eqref{m:radii}, $\alpha=1$ or~$1/2$. Relative to a given point at its initial time use coordinates
\begin{equation}\label{v:coord}
 a=v_1/r\,,\qquad y=P(v)/W_r\,,\qquad
 \mathcal A(\pi)=A(\pi)/Q_r\,.
\end{equation}
Fix~$D\ge2$ and~$0<\delta_0<1$. Take one or two real functions~$f_l$ on~$[0,\alpha]$ with
\begin{equation}\label{v:curves}
 |f_l|\le D\,,\qquad \Lip(f_l)\le D\,,\qquad
 f_2-f_1\ge\delta_0\quad\text{in the two-curve case}\,.
\end{equation}
Round each end height to the nearest site, called an anchor. Given offsets~$\omega_l\in[-D,D]$, the target cost is~$-S+\omega_l$ with the same large deterministic~$S$.

Allow a fixed finite number of product environments agreeing in~$|y|\le D+1$ by edge midpoints. The common weights are independent of all remaining variables, which may be coupled arbitrarily across environments. The data~$f_l,\omega_l$ can use the full sample. Call any one or two functions satisfying~\eqref{v:curves}, together with offsets in~$[-D,D]$, admissible data. The anchors use the same rounding convention in all environments.

Fix~$H\ge D+1$ and~$0<\epsilon<\delta_0/20$. We seek a change in a union of boxes in the common region such that the following hold in all the environments.
\begin{enumerate}
\item[(P1)] For each~$l$ there is a walk through the interval between its anchors staying within~$\epsilon$ of~$f_l$, of scaled cost at most~$-S+\omega_l+\epsilon$.
\item[(P2)] Any walk within the interval that visits a box and has scaled cost at most~$-S+H$ has initial time at most~$\epsilon$, final time at least~$\alpha-\epsilon$ and for one index~$l$ satisfies
\begin{equation}\label{v:force}
 |y-f_l(a)|\le\epsilon\quad\text{at every visit}\,,\qquad
 \mathcal A(\pi)\ge -S+\omega_l-\epsilon\,.
\end{equation}
\end{enumerate}
A visit is to a vertex in its layer copy. Walks may start or stop in a box. Thus every segment visiting the boxes costs at least~$-S-D-\epsilon$ in scaled units. Other walks are unchanged.

\begin{proposition}\label{v:main}
Given~$\eta_{\rm in}>0$, there are a measurable input test of probability at least~$1-\eta_{\rm in}$, a number~$10H\le S\le C$ and a list of at most~$C$ random changes of the common weights on the interval. Each decreases weights weakly and has output density at most~$C$ relative to the joint input law. There is a measurable event~$E$ of inputs and fresh uniforms with the following properties.
\beg
… [15368 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:29:02</summary>

````text
<current_time_reminder>It is 2026-12-13 18:29:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:29:21</summary>

**Checking Fredholm transform consistency**

</details>

*Tool call — 2026-12-13 18:29:22*

````text
exec
await eval(load('k'))("cat /home/scott/FPP-fluctuations/research/checks/landscape_normalizations.py; cat program.md|tail -46",2350)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 5326)
Total output lines: 115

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
        tests = list(product(r
… [6455 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:29:22</summary>

````text
<current_time_reminder>It is 2026-12-13 18:29:22 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:29:40</summary>

**Checking multilateral kernel identity**

**Verifying Fredholm quadrature**

</details>

*Tool call — 2026-12-13 18:29:47*

````text
exec
await eval(load("k"))("OPENBLAS_NUM_THREADS=1 python3 -c 'import numpy,scipy; from scipy.special import ndtr;print(numpy.__version__,scipy.__version__,ndtr(1+1j))'; curl --max-time 6 -sSf https://blockstream.info/api/blocks/tip/height;echo; sed -n '1392,1427p' refs/1812.00309.txt |head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:

Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import numpy,scipy; from scipy.special import ndtr;print(numpy.__version__,scipy.__version__,ndtr(1+1j))
    ^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named 'scipy'
980008
right hand side of (34) converges to
                                       − A[(zk − x, 1) →f (zk , k)].                              (35)
By flip symmetry of Airy line ensemble, (35) is equal in distribution to
                                        A[(−zk , k) → (x − zk , 1)].                              (36)
This is equal in distribution to the right hand side of (33) plus 2zk x since t 7→ A(t) + t2 is
stationary.

                                                     30
   We can now state the key theorem about last passage values across the Airy line ensemble.
Together with Lemma 6.2 this implies Proposition 6.1.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:31:18</summary>

````text
<current_time_reminder>It is 2026-12-13 18:31:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:31:22*

````text
exec
text([load("k"),load("kf"),load("kr"),load("ff"),load("ffpush"),load("otscheck"),load("registrysync"),load("ffchecklimit")]); await eval(load("k"))("tail -7 status.md; OPENBLAS_NUM_THREADS=1 python3 -c 'import numpy,scipy; from scipy.special import ndtr;print(numpy.__version__,scipy.__version__,ndtr(1+1j))'; curl --max-time 6 -sSf https://blockstream.info/api/blocks/tip/height;echo;",1800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:

["async(cmd,max=2300,wait=5000)=>{let r=await tools.exec_command({cmd:\"umask 077; \"+cmd,workdir:load('kroot'),max_output_tokens:max,yield_time_ms:wait});text(r.output); if(r.exit_code!==0)text(r.exit_code??r.session_id)}","async(f,t,append=false)=>await eval(load('k'))(\"cat \"+(append?\">>\":\">\")+\" \"+f+\" <<'__KPROOF__'\\n\"+t.trimEnd()+\"\\n__KPROOF__\")","async f=>(await tools.exec_command({cmd:'cat '+f,workdir:load('kroot'),max_output_tokens:100000})).output","async(cmd,max_output_tokens=3500)=>{let r=await tools.exec_command({cmd:\"source /home/scott/data/fpp-lean/env.sh && \"+cmd,workdir:load(\"ffdir\"),max_output_tokens}); text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}","async(message)=>{if(!/^[A-Za-z0-9.,() /+-]+$/.test(message))throw Error(message); await eval(load(\"ff\"))(`set -eu\n[ \"$(git branch --show-current)\" = main ]\ntest -z \"$(git status --porcelain -- . ':(exclude)research/')\"\ngit fetch -q origin main\ngit diff --quiet HEAD origin/main -- research/ || { echo upstream-research-changed; exit 1; }\ngit merge --ff-only origin/main --quiet\ngit add -- research/\ngit diff --cached --stat | tail -7\ngit diff --cached --check -- research/GUIDE.md research/README.md research/verify.py research/index.json\ngit commit --quiet -m \"${message}\" -- research/\ngit push origin HEAD:main\ngit fetch -q origin main\ngit merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status --short --branch`)}","async(d=load(\"otsbase\"),upgrade=true)=>{let r=await tools.exec_command({cmd:`set -eu; cd /home/scott/FPP-exponents/endpoint; d=${d}\n${upgrade?`if [ ! -f \"$d/verified.json\" ]; then\n (cd \"$d\"; if [ ! -d pending-original ];then mkdir pending-original; cp -p *.ots pending-original/; fi\n if test -f SHA256SUMS.ots.bak; then mkdir -p backup; for f in *.ots.bak; do mv \"$f\" \"backup/$f.$(date -u +%s)\";done;fi\n ../../checks/ots-env/bin/ots --cache ../../checks/ots-cache upgrade SHA256SUMS.ots *.pdf.ots *.tex.ots > upgrade.txt 2>&1 || true; head -10 upgrade.txt)\nfi`:\"\"}\nchecks/ots-env/bin/python checks/verify_receipts.py \"$d\"`,yield_time_ms:1000});text(r)}","async()=>{await eval(load(\"ep\"))(\"python checks/registry.py && cd /home/scott/FPP-fluctuations/research && sha256sum --quiet --check SHA256SUMS && python3 verify.py && /home/scott/FPP-exponents/endpoint/checks/ots-env/bin/python verify.py --receipts && git status --short -- .\")}","async()=>await eval(load(\"ff\"))(\"set -eu; for path in 20261213T175129Z/landscape.pdf 20261213T175129Z/landscape.tex 20261213T182331Z/boundary.pdf 20261213T182331Z/boundary.tex 20261213T145302Z/planar.pdf; do digest=$(git show origin/main:research/archive/$path|sha256sum|cut -c1-64);grep -F \\\"$digest  archive/$path\\\" research/SHA256SUMS; done; git status --short --branch; git log -1 --format=%H -- research/\")"]
Warning: truncated output (original token count: 2129)
Total output lines: 13

**Already se
… [7191 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:31:22</summary>

````text
<current_time_reminder>It is 2026-12-13 18:31:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:31:25*

````text
exec
text(load("kmap2"));text([load('ke'),load('ep'),load("epfile")]);await eval(load('k'))("ls -lah tests; cat tests/landscape_normalizations.py; cat src/06.tex",3900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# From planar first-passage percolation to the directed landscape

[Landscape v1, 28 pages](archive/20261213T175129Z/landscape.pdf) · [TeX](archive/20261213T175129Z/landscape.tex) · [Hashes and receipts](README.md#the-kpz-scaling-limit) · [Planar v3](archive/20261213T145302Z/planar.pdf)

## Status and scope

This is a proposed proof, checked by its drafter. It has no independent referee report or Lean certification. The earlier lattice manuscript is frozen. Its estimates are **hypotheses** in this paper. The dependence on the long-strip Brownian comparison is particularly important. The one-third exponent by itself does not give the transition law.

| Result | Scope | Location |
|---|---|---|
| Theorem A | Conditional convergence of the four-variable reward to the directed landscape, locally uniformly in law away from equal times, along every deterministic sequence of slopes in the chart | [Statement and consequences](archive/20261213T175129Z/landscape.tex#L123-L155) · [Proof](archive/20261213T175129Z/landscape.tex#L1081-L1083) |
| Theorem B | A characterization of the continuum metric under composition, independence of time intervals, stationarity, bounds, local approximation and two Brownian identities | [Assumptions](archive/20261213T175129Z/landscape.tex#L174-L229) · [Conclusion](archive/20261213T175129Z/landscape.tex#L710-L742) |
| Corollary 6.3 | Determinant martingales and a tilted Airy–Brownian maximum identity for the KPZ fixed point itself, using published landscape results and no lattice input | [Statement and proof](archive/20261213T175129Z/landscape.tex#L744-L767) |
| Corollaries 10.1–10.3 | Conditional limits of evolutions from profiles, all walks within a vanishing fraction of the fluctuation scale of the optimum, and two angular regimes | [Section 10](archive/20261213T175129Z/landscape.tex#L1084-L1184) |

The lattice time coordinate is a spatial coordinate along the direction of travel. Paths can return to columns they have already visited. The height is the supporting linear functional **minus** the first-passage cost. At a fixed endpoint the opposite convention, passage time minus time constant, gives the reflected GUE Tracy–Widom law. Centering at the mean also subtracts the mean of that law. The limiting process at fixed weight law is the KPZ fixed point. There is no claim of a finite-time KPZ stochastic PDE limit.

## Inputs from Planar v3

All references in this table are to the [129-page version](archive/20261213T145302Z/planar.pdf). The target statements are collected in [Section 7.1 of Landscape](archive/20261213T175129Z/landscape.tex#L781-L836).

| Lattice input | Where it enters |
|---|---|
| [Theorem A](archive/20261213T145302Z/planar.tex#L128-L144) and [(23.16)–(23.17)](archive/20261213T145302Z/planar.tex#L3424-L3444) | Shape expansion, fixed-point moment bounds, uniform conversion from the intrinsic scales to powers of the distance |
| [Proposition 18.4](archive/2026121
… [25135 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:31:25</summary>

````text
<current_time_reminder>It is 2026-12-13 18:31:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:31:29*

````text
exec
await eval(load("k"))("cat tests/normalizations.py; cat src/02.tex; ls -d /home/scott/FPP-exponents/endpoint/checks/*env*;cat /home/scott/FPP-fluctuations/AGENTS.md | head -70",2800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3789)
Total output lines: 242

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
        tests = list(product(r
… [8342 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:31:29</summary>

````text
<current_time_reminder>It is 2026-12-13 18:31:29 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:31:35 UTC

I’m checking the inversion in Section 6 with two starting points and two destinations. Reversing the landscape gives a second way to compute the same probability. This tests terms that disappear in the one-point Tracy–Widom calculation.

*Tool call — 2026-12-13 18:31:36*

````text
exec
await eval(load("k"))("ls -lh; grep -ni -A8 'Lemma 10.2' refs/1812.00309.txt | head -26; cat src/02.tex | tail -26")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

total 64K
drwxr-x---+ 6 scott scott 4.0K Dec 13 18:23 alt
-rw-r-----+ 1 scott scott  480 Dec 13 17:37 build.sh
drwxr-x---+ 3 scott scott 4.0K Dec 13 17:51 freeze
drwxr-x---+ 3 scott scott 4.0K Dec 13 17:50 out
-rw-r-----+ 1 scott scott  17K Dec 13 17:15 program.md
drwxr-x---+ 2 scott scott 4.0K Dec 13 17:09 refs
drwxr-x---+ 2 scott scott 4.0K Dec 13 17:44 src
-rw-r-----+ 1 scott scott 9.7K Dec 13 18:25 status.md
-rw-r-----+ 1 scott scott 1.6K Dec 13 17:43 tail.tex
drwxr-x---+ 2 scott scott 4.0K Dec 13 17:41 tests
2539:Lemma 10.2. Let L denote the directed landscape. Assuming that L exists and is unique, we have
2540-the following equalities in distribution as functions in C(R4↑ , R). Here r, c ∈ R, and q > 0.
2541-
2542-  1. (Time stationarity)
2543-                                                      d
2544-                                    L(x, t; y, t + s) = L(x, t + r; y, t + s + r).
2545-
2546-  2. (Spatial stationarity)
2547-                                                       d
--
2573:which satisfies the skew-stationarity statement in Lemma 10.2 without the parabolic correction
2574-term. We first construct the directed landscape on an appropriate dense subset of R4↑ . Define the
2575-sets
2576-                            Sk = {(x, t; y, s) ∈ R4↑ : t < s, 2k t, 2k s ∈ Z}.
2577-             S
2578-and let S = k Sk .
2579-
2580-Lemma 10.3. There exist a random function L : S → R satisfying conditions I-III in the definition
2581-of the directed landscape, suitably modified so that all times are dyadic rationals. Its law is unique.
--
2631:that χ is invariant under the skew transformations in Lemma 10.2, whereas ξ is not.
2632-     Throughout the proof, c and d are constants that may change from line to line.
2633-
2634:Proof. First, L and K satisfy all symmetries of Lemma 10.2 for symmetries that preserve the set S,
2635-so we may use these to simplify the proof. Observe that the time stationarity, spatial stationarity
2636:and skew stationarity transformations in Lemma 10.2 will not affect the quantities χ, τ . Because

We give the proof in Sections~\ref{sec:single}--\ref{sec:fredholm}. It suffices to identify the law at one positive time of the entire profile
\begin{equation}\label{eq:evolution}
 h_t=\K_t f\,,\qquad h_0=f\,,
\end{equation}
for each~$f$ finite on a finite nonempty set and equal to~$-\infty$ elsewhere. Such an~$f$ is a maximum of finitely many narrow wedges. The passage from these laws to the full random kernel is due to Dauvergne and Zhang~\cite[Theorem~1.3]{DZ}.

\subsection{Two consequences of the geometry}\label{sec:envelopes}

Call~$h$ \emph{parabolically bounded above} if~$h(y)\le M-b y^2$ for some~$M\in\R$ and~$b>0$. We always take~$h$ upper semicontinuous and somewhere finite. For~$0<t\le T$, apply~\eqref{eq:high} on the intervals~$t^{2/3}[k,k+1]$ with parameter~$v+C\log(2+|k|)$. Outside probability~$C\exp(-c v^\kappa)$ we have simultaneously for~$0<q\le t$ and al
… [1070 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:31:36</summary>

````text
<current_time_reminder>It is 2026-12-13 18:31:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:31:52*

````text
exec
await eval(load("k"))("sed -n '2546,2565p' refs/1812.00309.txt; python3 -c 'from mpmath import mp;print(mp.ncdf(1+2j))'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

  2. (Spatial stationarity)
                                                       d
                                    L(x, t; y, t + s) = L(x + c, t; y + c, t + s).

  3. (Flip symmetry)
                                                       d
                                    L(x, t; y, t + s) = L(−y, −s − t; −x, −t).

  4. (Skew stationarity)
                              d
             L(x, t; y, t + s) = L(x + ct, t; y + ct + sc, t + s) + s−1 [(x − y − sc)2 − (x − y)2 ].


                                                       54
   5. (Rescaling)
                                                    d
                               L(x, t; y, t + s) = qL(q −2 x, q −3 t; q −2 y, q −3 (t + s)).

Proof. All of these statements can be checked by straightforward computation. The only tools
needed are symmetries and rescaling properties of the Airy sheet, along with the definition of the
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    from mpmath import mp;print(mp.ncdf(1+2j))
                                ~~~~~~~^^^^^^
  File "/home/scott/miniforge3/lib/python3.13/site-packages/mpmath/ctx_mp_python.py", line 1023, in f_wrapped
    retval = f(ctx, *args, **kwargs)
  File "/home/scott/miniforge3/lib/python3.13/site-packages/mpmath/functions/expintegrals.py", line 103, in ncdf
    if a < 0:
       ^^^^^
TypeError: '<' not supported between instances of 'mpc' and 'int'

1
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:31:53</summary>

````text
<current_time_reminder>It is 2026-12-13 18:31:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:32:30*

````text
exec
await eval(load("kf"))("tests/landscape_duality.py",String.raw`"""Finite Fredholm tests for Section 6 of Landscape v1.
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
    check()`)
await eval(load("k"))("OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 nice -n 12 python3 tests/landscape_duality.py")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.1 seconds
Output:


1 x 1, t=1.00, P=0.770932779016, max error=9.8e-15
2 x 1, t=1.00, P=0.633496903062, max error=1.4e-14
1 x 2, t=0.87, P=0.602181769234, max error=1.4e-14
2 x 2, t=1.33, P=0.367319243290, max error=1.4e-14
3 x 4, t=0.93, P=0.182290141495, max error=2.7e-14
Maximum discrepancy 2.7e-14
Flip discrepancy on omitting the heat kernel 0.093189

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:32:31</summary>

````text
<current_time_reminder>It is 2026-12-13 18:32:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:32:36*

````text
exec
await eval(load('k'))("cat src/03.tex",5300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{One Brownian hitting probability}\label{sec:single}

For~$\lambda,\mu>0$, write~$a=\lambda+\mu$ and set
\begin{align}
 X_{\lambda,\mu}(x)&=B(x)+2\lambda x_-+2\mu x_+\,,\qquad x_\pm=\max(\pm x,0)\,,\nonumber\\
 Z_{\lambda,\mu}(h)&=\frac1{a}\,\E_B\left[\exp\left(a\sup_x
          \{h(x)-X_{\lambda,\mu}(x)\}\right)\right]\,.\label{eq:transform}
\end{align}
Only the auxiliary Brownian motion is averaged here. Indeed, integrating the indicator that~$z+X_{\lambda,\mu}$ hits the hypograph of~$h$ against~$\exp(az)\diff z$ gives~\eqref{eq:transform}. For example, a single wedge of height~$v$ at~$u$ has test value~$a^{-1}\exp(av+u(\lambda^2-\mu^2))$ by the Gaussian moment formula. For~$h(x)\le M-bx^2$,
\begin{equation}\label{eq:tailZ}
 Z_{\lambda,\mu}(h)\le C\exp(a M)\,,\qquad
 0\le Z_{\lambda,\mu}(h)-Z_{\lambda,\mu}(h|_{[-L,L]})
 \le C\exp(a M-c L^2)\,.
\end{equation}
Restriction sets the unlisted heights to~$-\infty$, and we assign the empty barrier value zero. To obtain these bounds sum over unit intervals, using the Gaussian exponential moment at the nearer endpoint and the reflection principle on the interval. Constants may depend on~$b,\lambda,\mu$. In particular~$Z$ is continuous for local uniform convergence with a common upper parabola.

\begin{proposition}\label{prop:one}
For~$h$ parabolically bounded above,
\begin{equation}\label{eq:one}
 \E[Z_{\lambda,\mu}(\K_t h)]
       =\exp\big(t(\lambda^3+\mu^3)/3\big)\,Z_{\lambda,\mu}(h)\,.
\end{equation}
\end{proposition}

The idea is to impose the two Brownian drifts by weights at~$-R$ and~$R$. Pulling the hitting event back through the evolution preserves its Brownian form by~\eqref{eq:invariant}. It changes the endpoint weights. We show that in the logarithm the two changes separate from each other and from the event in the middle. Opposite endpoint parameters then turn the derivative of each change into the current~\eqref{eq:current}.

\subsection{Localizing the change of height}

Fix~$t>0$. Write~$X=B$, $Y=\K_t^*X$ and~$\bar Y=Y-Y(0)$. The change of height is
\begin{equation}\label{eq:YD}
 D(x)=X(x)-Y(x)=\sup_z\{K_t(x,z)-X(z)+X(x)\}\,.
\end{equation}
Both~$X$ and~$\bar Y$ are Brownian. No independence between them is assumed.

\begin{lemma}\label{lem:local}
Uniformly in~$x$, $D(x)$ has all positive exponential moments and~$\E[\exp(-c_t D(x))]<\infty$ for some~$c_t>0$. For fixed~$t$, the following approximation holds. Take a bounded number of points divided into two sets, the first to the left of the second, separated by a gap of length at least~$\eta R$ for fixed~$\eta>0$. For each~$p,A<\infty$ one can approximate their~$D$ values with error~$O(R^{-A})$ in~$L^p$ so that the two groups are independent. In each group we may include, unchanged, all~$X$ increments in its convex hull.
\end{lemma}

\begin{proof}
For the upper tail use~\eqref{eq:high} and the supremum of Brownian motion minus a parabola. The latter has all positive exponential moment
… [10847 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:32:36</summary>

````text
<current_time_reminder>It is 2026-12-13 18:32:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:32:41*

````text
exec
await eval(load('k'))("cat src/04.tex",3650)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Changing the height on a short interval}\label{sec:rank}

Fix finite lists~$(\lambda_i)$ and~$(\mu_j)$ of positive parameters. Write~$Z_{ij}=Z_{\lambda_i,\mu_j}$ and take a reference test~$Z_*=Z_{\alpha,\alpha}$ with
\begin{equation*}
 0<\alpha<\min_{i,j}(\lambda_i,\mu_j)\,.
\end{equation*}
A single change of height has a left factor and a right factor. For a rough barrier both factors may vanish at contact. We will compare them to the factors for~$Z_*$ \emph{before} going to contact.

\begin{proposition}\label{prop:rank}
For~$h\in\HH_A$ and~$x\in\R$ there are uniformly bounded coefficients~$v_{ij}(x,h)$ forming a matrix of rank at most one. Suppose~$g_0\le g_1$ are continuous, differ only on~$[x-r,x+r]$, and~$\|g_i-h\|_\infty\le r$ for~$i=0,1$. Then, writing~$\Delta Z=Z(g_1)-Z(g_0)$,
\begin{equation}\label{eq:rank}
 \big|\Delta Z_{ij}-v_{ij}(x,h)\Delta Z_*\big|
       \le \epsilon_A(r)\Delta Z_*\,,\qquad \epsilon_A(r)\longrightarrow0
         \quad(r\downarrow0)\,.
\end{equation}
The modulus is uniform in~$x,h,g_0,g_1$.
\end{proposition}

\subsection{The two sides of a contact}

For a barrier~$g$ on a finite grid~$J\subset[-R,R]$, use a Brownian path~$X$ with Lebesgue measure for its height at zero and independent Brownian increments on the two sides. Denote this measure by~$\mathsf W$. Its description is the same at every anchor by translation invariance of Lebesgue measure and symmetry of the heat kernel. The drift change in~\eqref{eq:transform} gives
\begin{equation}\label{eq:Lebesgue}
 Z_{\lambda,\mu}(g)=\int\one_{\{\exists x\in J\,:\, X(x)\le g(x)\}}
 \exp\big(\lambda X(-R)+\mu X(R)-R(\lambda^2+\mu^2)\big)\,\diff\mathsf W(X)\,.
\end{equation}
For~$x\in J$ and~$\nu>0$ define
\begin{equation}\label{eq:sides}
 H^\pm_\nu(z)=\exp(\nu z)\,
 \PP\big(z+B(s)+2\nu s>g(x\pm s)
      \text{ for all }s>0\text{ with }x\pm s\in J\big)\,.
\end{equation}
Here~$x,g,J$ are implicit. Vary only the height at~$x$. A path newly counted must avoid all other points. Anchoring~\eqref{eq:Lebesgue} at~$x$ therefore gives
\begin{equation}\label{eq:derivative}
 \frac{\partial Z_{\lambda,\mu}}{\partial g(x)}
 =\exp\big(x(\lambda^2-\mu^2)\big)\,H^-_\lambda(g(x))H^+_\mu(g(x))\,.
\end{equation}
The exponential accounts for the two durations~$R+x$ and~$R-x$. Differentiation follows from continuity of finite Gaussian probabilities in the starting height.

\begin{figure}[htb]
\centering
\begin{tikzpicture}[x=1.04cm,y=1cm,font=\small]
 \fill[window!70] (5,-.35) rectangle (5.36,2.52);
 \draw[thin,guide] (0,-.35)--(10.4,-.35);
 \foreach \x/\y in {0/.23, .6/.26,1.1/.67,1.6/.38,2.3/1.05,2.8/.85,3.35/.87,4/1.18,4.55/1.05,5.18/1.64,5.75/1.04,6.35/1.21,6.94/.9,7.36/.45,8.05/.65,8.7/.28,9.3/.34,10.4/.05}{
  \draw[guide!45] (\x,-.35)--(\x,\y);
  \fill (\x,\y) circle(1.15pt);}
 \draw[pathA] (5.18,1.64)--(4.85,1.93)--(4.6,1.63)--(4.35,1.67)--(4.1,1.47)--(3.77,1.74)--(3.5,1.66)--(3.25,1.44)--(3,1.47)--(2.84,1.26)--(2.64,1.31)--(2.35,
… [6447 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:32:41</summary>

````text
<current_time_reminder>It is 2026-12-13 18:32:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:32:45*

````text
exec
await eval(load('k'))("sed '/^\\\\begin{figure}/,/^\\\\end{figure}/d' src/05.tex",4300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Determinants of Brownian tests}\label{sec:bracket}

For~$h_t$ as in~\eqref{eq:evolution} abbreviate~\eqref{eq:mart} by~$M_{ij}$ and~$M_*$. We prove
\begin{equation}\label{eq:bracket}
 [M_{ij},M_{kl}]=[M_{il},M_{kj}]\,.
\end{equation}
This is the infinitesimal form of the rank calculation. To pass to quadratic covariations we must sum over the randomness in a whole time interval. The number of independent variables used to approximate this randomness can be arbitrarily large.

\subsection{Revealing independent variables}

Suppose~$G$ is a random continuous profile, an increasing function of finitely many independent real variables. Fix~$h\in\HH_A$. Suppose that for every realization~$\|G-h\|_\infty\le r$ and that changing just variable~$n$ affects~$G$ only on~$[z_n-r,z_n+r]$. The locations~$z_n$ are deterministic. For~$U_{ij}=Z_{ij}(G)$, $U_*=Z_*(G)$ we claim that for small~$r$, uniformly in the number of variables,
\begin{equation}\label{eq:reveal}
 \big|\Cov[U_{ij},U_{kl}]-\Cov[U_{il},U_{kj}]\big|
       \le C_A\epsilon_A(r)\Var[U_*]\,.
\end{equation}

Indeed reveal the variables in order. Conditional on the first~$n-1$, let~$u_{ij}(w)$ be the expectation of~$U_{ij}$ with the~$n$th variable set to~$w$, averaging the later variables. For two values~$w\ge w'$ compare using the same later variables. By Proposition~\ref{prop:rank} their differences satisfy
\begin{equation*}
 \big|\Delta u_{ij}-v_{ij}(z_n,h)\Delta u_*\big|
       \le\epsilon_A(r)\Delta u_*\,,\qquad \Delta u_*\ge0\,.
\end{equation*}
The coefficients are fixed throughout this averaging. Their two-by-two minors vanish, so
\begin{equation}\label{eq:products}
 \big|\Delta u_{ij}\Delta u_{kl}-\Delta u_{il}\Delta u_{kj}\big|
      \le C_A\epsilon_A(r)(\Delta u_*)^2\,.
\end{equation}
Evaluate at two independent copies of the~$n$th variable and take half the expectation. This bounds the difference of the two conditional covariances. Summing their expectations proves~\eqref{eq:reveal} by orthogonality of successive martingale differences. In particular every error is charged to a part of \emph{one} variance.

\subsection{A short time interval}

For deterministic~$h\in\HH_A$ let~$g=\K_\tau h$ and write
\begin{equation*}
 C_\tau(ij,kl;h)=\Cov[Z_{ij}(g),Z_{kl}(g)]\,,\qquad
 V_\tau(h)=\Var[Z_*(g)]\,.
\end{equation*}

\begin{lemma}\label{lem:short}
Uniformly on~$\HH_A$,
\begin{equation}\label{eq:short}
 |C_\tau(ij,kl;h)-C_\tau(il,kj;h)|
       \le o_A(1)V_\tau(h)+O_A(\tau^2)\qquad(\tau\downarrow0)\,.
\end{equation}
\end{lemma}

\begin{proof}
Put~$L=\log^2(1/\tau)$, $r=\tau^{1/4}$, $d=\tau^{\gamma/8}$. With failure probability~$O_{A,p}(\tau^p)$ for every~$p$, we have, simultaneously for~$|y|\le L+1$,
\begin{equation}\label{eq:confine}
 g(y)=\max_{|x-y|\le r}\{h(x)+K_\tau(x,y)\}\,,\qquad
 |g(y)-h(y)|\le d/2\,.
\end{equation}
In fact use~\eqref{eq:envelope} with~$v=L$ and cover the indicated interval by~$O((L+1)\tau^{-2/3})$ cells in~\eqref{eq:l
… [4962 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:32:45</summary>

````text
<current_time_reminder>It is 2026-12-13 18:32:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:32:49*

````text
exec
await eval(load("k"))("sed -n '25,48p' src/02.tex; sed -n '1,55p' src/01.tex; ls -l /home/scott/FPP-fluctuations/research/checks/; date -u")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

 (1+|k|)^{-m}\|K_t(x,\cdot)\|_{C^\gamma([k,k+1])}<\infty\,.
\end{equation}
The norm includes the supremum.

\paragraph{Local dependence.} A passage between nearby points can be approximated from below using only independent variables near those points. Here is the precise version we use. Take~$t>0$, $\rho\ge1$, $r=\rho t^{2/3}$ and a finite list of pairs~$(x,y)$ with~$|x-y|\le r$. For each~$\eps>0$ one can couple~$K_t$ to independent real variables~$W_1,\ldots,W_N$ with deterministic spatial locations~$z_1,\ldots,z_N$, and form
\begin{equation}\label{eq:local}
 S(x,y)=F_{x,y}\big((W_i)_{|z_i-x|\le C r}\big)
 \quad\text{with each } F_{x,y}\text{ Borel and nondecreasing in every variable}\,.
\end{equation}
Except with probability~$\eps$, $S\le K_t+\eps$ on the whole list. In the other direction, for every interval~$I$ of length~$t^{2/3}$ and every~$0<p<\infty$,
\begin{equation}\label{eq:approx}
 \PP\big(K_t(x,y)>S(x,y)+\eps
       \text{ for some listed pair with }x\in I\big)\le C_p\rho^{-p}+\eps\,.
\end{equation}
The constants are independent of the list. In the application, the variables are negatives of edge weights and the approximation restricts paths to a tube.

\paragraph{Brownian boundary data.} Throughout the paper~$B$ denotes two-sided Brownian motion of variance parameter two, started from zero and independent of the kernel. Put~$B_d(x)=B(x)+dx$. We assume that for some~$d_0>0$ and every~$t>0$,
\begin{align}
 \K_t^*B(\cdot)-\K_t^*B(0)&\law B(\cdot)\,,\label{eq:invariant}\\
 -\E[\K_t^* B_d(0)]&=t d^2/4\qquad (|d|\le d_0)\,.\label{eq:current}
\end{align}
The first identity concerns the increments alone. The second gives the mean change in height, or \emph{current}, for slopes close to zero. The normalization is the one for which~$\sup_z\{-z^2/t-dz\}=td^2/4$.

\begin{maintheorem}[Identification]\label{th:identify}
\begin{abstract}
We give a criterion for a random directed metric in one space dimension to have the law of the directed landscape. The main inputs are invariance of Brownian increments, the mean height change at small slopes and a local approximation by increasing functions of independent variables. The proof uses Brownian hitting probabilities. A change at one point of a barrier separates into a left and a right factor. This gives a family of determinant martingales for the KPZ fixed point. We apply the criterion to undirected first-passage percolation on the square lattice, conditional on the estimates specified in Section~\ref{sec:precise}. They imply convergence of the full passage field, in characteristic coordinates, to the directed landscape. In particular the limiting one-point fluctuation of the passage time has the reflected GUE Tracy--Widom law.
\end{abstract}

\section{Introduction}\label{sec:intro}

Consider a long trip across a random medium in the plane. How much does its duration change if we move the departure point, or the destination, or both? We study all these c
… [4319 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:32:49</summary>

````text
<current_time_reminder>It is 2026-12-13 18:32:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:32:53*

````text
exec
await eval(load('k'))("sed '/^\\\\begin{figure}/,/^\\\\end{figure}/d' alt/src/03.tex",3800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\Needspace{11\baselineskip}
\section{Geometry from one tangent}\label{sec:geometry}

We derive the geometric estimates from~\eqref{eq:tail}--\eqref{eq:curv}, adapting arguments of~\cite[Sections~18--19]{P}. Two nearby directions may now have the same support. To separate them we use a large fixed ratio of lengths.

Write~$D(u,v)$ for passage time in the strip between the two columns, omitting vertical edges on its faces, and~$D_N(i,j)=D((0,i),(N,j))$. Use widths at least two. Set
\begin{equation}\label{eq:F}
 F_{N,q}(i)=\min_j\{D_N(i,j)-q(j-i)\}\,,\qquad \psi=g(\theta)-p\theta\,.
\end{equation}
We use~$q$ in a small fixed neighborhood of~$p$. Indeed~$|p|<\mg(0,1)$, since otherwise the tangent is exact on one of the vertical rays and hence on the intervening cone, contrary to~\eqref{eq:curv}. All minima are attained. By~\eqref{eq:tail} and summation, free costs to sites escaping to infinity grow at least linearly, almost surely, and costs on a fixed terminal line still grow linearly after subtracting the tilt. Loop erasure and restriction to a finite ball now give attainment. The same bounds and prescribed coordinate paths give finite moments of all orders at each fixed width.

Below~$Z$ denotes a positive random variable with~$\PP(Z>v)\le C\exp(-c v^\omega)$ for~$v\ge1$. Here~$Z$ and the constants may change at each use, uniformly in the parameters under consideration. Write~$u(z)=P(z)/z_1$ for~$z_1>0$. Let~$\ell_h$ be any support at slope~$\theta+h$. For small~$|h|,|u(z)|$, convexity and~\eqref{eq:curv} give
\begin{equation}\label{eq:subgradient}
 |(\ell_h-\ell)(0,1)|\le C|h|\,,\qquad
 \ell_h(1,\theta)\le\ell(1,\theta)\,,\qquad
 \mg(z)-\ell_h(z)\ge z_1\big(c u(z)^2-C|h|\,|u(z)|\big)\,.
\end{equation}
Indeed use secants to~$0$ and~$2h$ in~$H$. Away from any cone about~$(1,\theta)$ the gap~$\mg-\ell$ is bounded below by a positive multiple of length. A second ray of equality would contradict~\eqref{eq:curv}. This gap and the vertical gap are uniform by compactness, since~\eqref{eq:curv} persists at limiting slopes and tilts.

\subsection{Comparison with a strip}\label{sec:cone}

\begin{lemma}\label{lem:strip}
For~$z_1=l\ge2$ and~$|u(z)|$ sufficiently small,
\begin{equation}\label{eq:strip}
 0\le D(0,z)-T(0,z)\le C l |u(z)|^{12}+Z\,.
\end{equation}
For a minimizing path from zero to~$z$, free or in the strip, every visit~$w$ lies in a prescribed small forward cone about~$(1,\theta)$ whenever
\begin{equation}\label{eq:cone}
 |w|\ge C l |u(z)|^{12}+Z\,.
\end{equation}
The constants and allowable terminal angle may depend on the cone.
\end{lemma}

\begin{proof}
First work with free paths. Fix a large integer~$D_0$ to be chosen. Except with probability~$C\exp(-c v^\omega)$ we have simultaneously for all dyadic~$r\ge v$ and all pairs in the ball of radius~$4D_0 r$ about zero a free cost error from the norm at most~$C_{D_0}\sqrt r$. This follows by~\eqref{eq:tail} and a polynomial count.

Take two visits~$w
… [2495 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:32:53</summary>

````text
<current_time_reminder>It is 2026-12-13 18:32:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:32:56*

````text
exec
text(load("ffdir"));await eval(load('k'))("ls alt/src; head -8 alt/src/04.tex; curl -sSf --max-time 7 https://mempool.space/api/blocks/tip/height; echo")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

/home/scott/FPP-fluctuations
00.tex
01.tex
02.tex
03.tex
04.tex
05.tex
06.tex
07.tex
08.tex
09.tex
\subsection{Uniform costs}

For a reference line of slope~$\theta$ let~$Y(x)$ be the vertical offset of~$x$ from that line. Write~$A(\pi)=T(\pi)-\ell(z)$ for the reduced cost of a walk of displacement~$z$. A walk pays for every traversal of an edge.

\begin{lemma}\label{lem:window}
Given~$\epsilon>0$, there is~$\eta_\epsilon>0$ such that in any time interval of length~$8s$, $s\ge2$, all pairs~$x,y$ with~$l=y_1-x_1\in[s,4s]$, $w=P(y-x)$ and~$|w|\le\eta_\epsilon l$ satisfy
\begin{multline}\label{eq:window}
 |T(x,y)-\mg(y-x)|+|D(x,y)-\mg(y-x)|\\
980009

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:32:56</summary>

````text
<current_time_reminder>It is 2026-12-13 18:32:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:33:11*

````text
exec
store("kduality",String.raw`The [Fredholm checks](checks/landscape_duality.py) compare joint probabilities in five configurations ranging from one source and one destination to three sources and four destinations. Run `+"`OPENBLAS_NUM_THREADS=1 python3 checks/landscape_duality.py`"+String.raw` with the same dependencies. For initial heights $h_i$ at $x_i$ and thresholds $b_j$ at $y_j$ the event is

$$
h_i+\mathcal L(x_i,0;y_j,t)\le b_j\quad\text{for all }i,j.
$$

By [Dauvergne, Ortmann and Virág, Lemma 10.2](https://arxiv.org/abs/1812.00309v7), flipping exchanges the two lists and negates coordinates and heights. A shear of speed $c$ also preserves the probability when we replace $(x_i,h_i)$ by $(x_i,h_i-2cx_i)$ and $(y_j,b_j)$ by $(y_j+ct,b_j-2cy_j-c^2t)$.

There is a direct check on the kernel of [Section 6](archive/20261213T175129Z/landscape.tex#L620-L743). Suppose the $x_i$ are strictly increasing. On the disjoint union of the half-lines $z\le h_i$, take

$$
U_\lambda(i,z)=\exp(x_i\lambda^2+\lambda z),\qquad
V_\mu(i,z)=\exp(-x_i\mu^2+\mu z),\qquad
P(i,z;j,w)=\mathbf 1_{i<j}\,p_{x_j-x_i}(z,w),
$$

where the last kernel is zero for $i\ge j$. Regard $U$ as a row and $V$ as a column. Then $Z_{\lambda,\mu}=U_\lambda(I+P)^{-1}V_\mu$. Indeed, expand the hit event in (4.2) by inclusion and exclusion. A term with $k$ specified hits integrates the two exterior Brownian segments into $U$ and $V$ and connects the hits by $k-1$ heat kernels. Its sign is $(-1)^{k-1}$. Since $P$ is strictly upper block triangular, the inverse is a finite sum. For one or two sources the script also uses a separate expression obtained by integrating the single Gaussian increment explicitly.

The script compares the two evaluations, the flip and shear, and two quadrature resolutions. In the recorded run the largest discrepancy was $2.7\times 10^{-14}$. As a control, suppressing the subtracted heat kernel on the two-destination side of one flip increased the discrepancy to $0.093189$. These comparisons test signs, factors and indices in an integral formula. They supply no bound on a lattice approximation.`)
await eval(load("k"))("grep -n 'Lebesgue\\|newlabel{eq:Lebesgue}' out/landscape.aux; cp -n tests/landscape_duality.py "+load("ffdir")+"/research/checks/landscape_duality.py")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

90:\newlabel{eq:Lebesgue}{{4.2}{8}{The two sides of a contact}{equation.53}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:33:11</summary>

````text
<current_time_reminder>It is 2026-12-13 18:33:11 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:33:15 UTC

The flip and shear checks agreed to within \(2.7\times10^{-14}\) across five configurations, including three starts and four destinations. Omitting the subtracted heat kernel changed one probability by \(0.093\), so the check can detect that error. This gives evidence for the signs and constants in Section 6. The lattice comparison still needs separate scrutiny.

*Tool call — 2026-12-13 18:33:18*

````text
exec
store('kmap3',load('kmap2').replace('The [ordering checks]',load("kduality")+'\n\nThe [ordering checks]'))
let p=load("ffdir")+"/research/LANDSCAPE.md";let r=await eval(load('kr'))(p);if(r.trim()===load("kmap2").trim())await eval(load('kf'))(p,load('kmap3'));else text('Unexpected map version')
await eval(load("ff"))("git status --short;git diff --check -- research;cd research;OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 nice -n 15 python3 checks/landscape_duality.py")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.1 seconds
Output:


 M research/LANDSCAPE.md
?? research/checks/landscape_duality.py
1 x 1, t=1.00, P=0.770932779016, max error=9.8e-15
2 x 1, t=1.00, P=0.633496903062, max error=1.4e-14
1 x 2, t=0.87, P=0.602181769234, max error=1.4e-14
2 x 2, t=1.33, P=0.367319243290, max error=1.4e-14
3 x 4, t=0.93, P=0.182290141495, max error=2.7e-14
Maximum discrepancy 2.7e-14
Flip discrepancy on omitting the heat kernel 0.093189

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:33:20</summary>

````text
<current_time_reminder>It is 2026-12-13 18:33:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:33:26*

````text
exec
text((await tools.web__run({search_query:[{q:"2026 directed landscape universal characterization Brownian invariant scaling limit undirected first passage percolation KPZ fixed point arXiv"},{q:"scaling limit directed landscape universality tightness Brownian invariance 2026 Busemann process iid FPP KPZ conjecture arxiv"}],response_length:"medium"})).content)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

undefined
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:33:27</summary>

````text
<current_time_reminder>It is 2026-12-13 18:33:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:33:32*

````text
exec
text(await tools.web__run({search_query:[{q:"2026 directed landscape universal characterization Brownian invariant scaling limit undirected first passage percolation KPZ fixed point arXiv"},{q:"scaling limit directed landscape universality tightness Brownian invariance 2026 Busemann process iid FPP KPZ conjecture arxiv"}],response_length:"medium"}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

The directed landscape in half-space (https://arxiv.org/abs/2604.10020)
citeturn194academia12 [wordlim: 200] Published: 8 months ago; Date: Sat Apr 11 04:21:33 2026

We prove that two half-space models in the KPZ universality class, exponential last-passage percolation and a family of Poisson-avoiding metrics generalizing colored TASEP, converge to a common scaling limit. ... As part of our analysis, we characterize the half-space directed landscape in terms of the half-space KPZ fixed point, and prove convergence of geodesics.
--------------------------------------------------------------------------------
The Annals of Probability (https://www.imstat.org/publications/aop/aop_52_1/aop_52_1.pdf#page=4)
citeturn194search13 [wordlim: 200] Published: 2.9 years ago; It was first introduced by the first author as the diffusive scaling limit of the Busemann process of exponential last-passage percolation. ... We show that SH is the unique invariant distribution and an attractor of the KPZ fixed point under conditions on the asymptotic spatial slopes. ... (2016). ... Attractor, Brownian motion, Busemann function, coalescence, directed landscape, geodesic, Hausdorff dimension, KPZ fixed point, Palm kernel, semi-infinite geodesic, stationary horizon.
--------------------------------------------------------------------------------
The Annals of Probability (https://www.imstat.org/publications/aop/aop_54_2/aop_54_2.pdf#page=4)
citeturn194search14 [wordlim: 200] Published: 9 months ago; THE GEOMETRY OF COALESCING RANDOM WALKS, THE BROWNIAN WEB DISTANCE AND KPZ UNIVERSALITY ... The Brownian web distance is the scale-invariant limit of this directed metric. It is integer-valued and has scaling exponents 0 : 1 : 2 as compared to 1 : 2 : 3 in the KPZ world. ... We conjecture that our limit theorem can be extended to the full directed landscape. ... Available at arXiv:2104.08210.  
[6] DAUVERGNE, D. and ZHANG, L. ... Scale invariance of the PNG droplet and the Airy process *J.
--------------------------------------------------------------------------------
The directed landscape in half-space (https://arxiv.science/abs/2604.10020)
citeturn194search0 [wordlim: 200] Published: 7 months ago; Crawled: 2 months ago; We prove that two half-space models in the KPZ universality class, exponential last-passage percolation and a family of Poisson-avoiding metrics generalizing colored TASEP, converge to a common scaling limit. ... As part of our analysis, we characterize the half-space directed landscape in terms of the half-space KPZ fixed point, and prove convergence of geodesics. ...     2026-05-08
--------------------------------------------------------------------------------
Characterization of the directed landscape from the KPZ fixed point (https://arxiv.org/abs/2412.13032)
citeturn194academia15 [wordlim: 200] Published: 2.0 years ago; Title: Characterization of the directed landscape from the KPZ fixed 
… [19344 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:33:34</summary>

````text
<current_time_reminder>It is 2026-12-13 18:33:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:33:36*

````text
exec
await eval(load("ep"))("grep -nE '\\\\(section|subsection|begin\\{(proposition|theorem|lemma))' planar.tex | tail -111")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2883:\begin{lemma}\label{a:box}
2897:\begin{proposition}\label{a:compare}
2936:\subsection{Separation in a middle slab}
2940:\begin{lemma}\label{a:separate}
2960:\subsection{All endpoint pairs at once}\label{a:all}
2964:\begin{lemma}\label{a:net}
3010:\subsection{Two disjoint paths confined together}
3012:\begin{proposition}\label{a:twin}
3027:\begin{lemma}\label{a:decouple}
3055:\section{The response to separating two groups of starts}\label{h:sec}
3059:\subsection{Layers and tilts}
3086:\subsection{The comparison}
3108:\begin{theorem}[Response]\label{h:response}
3162:\subsection{The cost of imposing cuts}\label{h:cuts}
3166:\begin{lemma}\label{h:repair}
3184:\subsection{Exchanging distance for Gaussian variance}\label{h:exchange}
3193:\begin{lemma}\label{h:kappa}
3208:\begin{proposition}\label{h:gauss}
3249:\section{Brownian boundary data and the second derivative}\label{j:sec}
3269:\begin{lemma}\label{j:loc}
3288:\subsection{The cost at one joining column}
3295:\begin{lemma}\label{j:join}
3326:\subsection{A common Brownian comparison}
3328:\begin{proposition}\label{j:BM}
3349:\subsection{Smoothing with a single normal coordinate}
3351:\begin{proposition}\label{j:CM}
3392:\subsection{Comparison on successive tilt intervals}\label{j:iterate}
3448:\section{Moving the displacement through the layers}\label{i:sec}
3458:\subsection{Arrivals and continuations}
3478:\begin{lemma}[Choice of walks]\label{i:choicewalk}
3518:\subsection{Neighboring cuts}
3579:\begin{proposition}\label{i:tel}
3602:\subsection{Two quantities at a site}
3643:\subsection{Exact agreement after a change of exterior data}\label{i:match}
3707:\begin{lemma}[Transfer in both directions]\label{i:transfer}
3728:\begin{proposition}\label{i:equal}
3765:\subsection{Two estimates for the response}\label{i:goal}
3795:\section{Geometry on many nested intervals}\label{l:sec}
3799:\subsection{One interval of layers}
3823:\begin{lemma}\label{l:one}
3844:\subsection{Joining the intervals at a cut}
3857:\begin{lemma}\label{l:joined}
3902:\begin{lemma}\label{l:freq}
3914:\subsection{Contraction from one length to half that length}\label{l:contract}
3944:\subsection{Motion and continuity at one radius}
3952:\begin{proposition}\label{l:compact}
3996:\subsection{Connections inside a layer}\label{l:ends}
4002:\subsection{Walks with a tilted free terminal}
4006:\begin{proposition}\label{l:whole}
4028:\subsection{A walk passing near the center}\label{l:local}
4032:\begin{lemma}\label{l:center}
4063:\section{How many places can two paths approach?}\label{e:sec}
4089:\begin{proposition}\label{e:moment}
4098:\subsection{Decreasing weights in a finite set}
4102:\begin{lemma}\label{e:sampler}
4120:\subsection{One saving in a short strip}
4134:\begin{lemma}\label{e:make}
4179:\subsection{Forcing an intersection while keeping the prefixes}
4192:\begin{lemma}\label{e:effect}
4281:\section{Encounters at a fine cut}\label{o:sec}
4310:\begin{theorem}\label{o:count}
… [2212 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:33:37</summary>

````text
<current_time_reminder>It is 2026-12-13 18:33:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:33:41*

````text
exec
await eval(load("ep"))("sed -n '3055,3128p;3184,3248p' planar.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{The response to separating two groups of starts}\label{h:sec}

Return to the integrated comparison of Section~\ref{contacts}. Insert a function of the lag and move a whole group of points at once. We will see that, to leading order, the expected minimum changes as if a single Gaussian increment had been added to the prices of that group.

\subsection{Layers and tilts}

Fix~$|t|\le1$ and~$p=g'(t)$, with the notation of~\eqref{d:units},~\eqref{d:tangent} and~\eqref{g:dual}. For large integers~$k$ and a fixed~$\zeta_*\in(0,1/100)$ we use the lengths, displacement and tilts
\begin{align}
 n&=k^{20}\,,\qquad L=k^{19}\,,\qquad Q=Q_n\,,\qquad W=W_n\,,\qquad d=\lfloor W_L\rfloor\,,\label{h:sizes}\\
 N&=mL\,,\qquad M=\lceil n^{1+\zeta_*}/L\rceil\,,\qquad M\le m<2M\,,\label{h:long}\\
 q&=p+x/Q\,,\qquad |x|\le1\,.\label{h:window}
\end{align}
The choice of powers makes the layers short enough that~$d/W$ tends to zero at a power rate, yet long enough to make the cost of joining layers negligible compared with~$Q$.

We write~$Q_s(t')=R(s,t')$, $W_s(t')=Q_s(t')^2$ when the slope differs from~$t$. Uniformly for these tilts, for large~$n$,
\begin{equation}\label{h:tilts}
 |t_q-t|\le C u_n\,,\qquad
 Q_s(t_q)\asymp Q_s\quad(1\le s\le n)\,,\qquad
 Q_s(t_q)\le C\sqrt{s/n}\,Q\quad(s\ge n)\,.
\end{equation}
Indeed on each side of~$t$ an interval of length~$u_n$ has~$\varsigma$ mass comparable to~$1/Q$ by~\eqref{d:both}. Doubling increases it by a factor bounded away from one by Theorem~\ref{d:doubling}. Thus~$|t_q-t|\le C u_n$, so~$|t_q|\le5/4$. For~$s\le n$, $u_s\ge u_n$, hence the masses at radius~$u_s$ around~$t,t_q$ are comparable. For large~$s$ this gives~$s\dd_{t_q}(u_s)\asymp Q_s$ and the middle estimate follows by convexity at zero. Use compactness at bounded lengths and~\eqref{u:timeR} above~$n$.

Divide the strip into~$m$ independent strips of length~$L$, called layers. Each joining column has two copies with vertical edges omitted. Allow a directed transition of cost zero from each exit to the entrance at the same height in the next layer. Ordinary edges are undirected. Call joining columns and exterior faces \emph{cuts}. Walks between cuts use just the intervening layers. Omitting transitions projects a walk to an ordinary lattice walk preserving cost and displacement.

Write~$D_L^{(i)}$ for the distance across layer~$i$, $0\le i<m$. The layered profile is
\begin{equation}\label{h:layer}
 F(y)=\min_{y_0=y,\,y_1,\ldots,y_m}
 \ \sum_{i=0}^{m-1}\big(D_L^{(i)}(y_i,y_{i+1})-q(y_{i+1}-y_i)\big)\,.
\end{equation}
The heights are integers. Both~$F$ and~$F_{N,q}$ are stationary. They are bounded above by a prescribed horizontal path and below by the free minimum with this tilt. For fixed~$C_0$ an exit at vertical distance above~$CN+v$ with tilted cost at most~$C_0N+c_2v$ has probability at most~$C\exp(-c_3(N+v))$ for large~$C$ and small~$c_2$ by~\eqref{b:tail} and~$\mv-|q|\ge c_1$. Thus minima are attained wit
… [6191 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:33:42</summary>

````text
<current_time_reminder>It is 2026-12-13 18:33:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:33:48*

````text
exec
await eval(load("k"))("cat alt/src/04.tex alt/src/05.tex | sed '/^\\\\begin{figure}/,/^\\\\end{figure}/d'",4500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\subsection{Uniform costs}

For a reference line of slope~$\theta$ let~$Y(x)$ be the vertical offset of~$x$ from that line. Write~$A(\pi)=T(\pi)-\ell(z)$ for the reduced cost of a walk of displacement~$z$. A walk pays for every traversal of an edge.

\begin{lemma}\label{lem:window}
Given~$\epsilon>0$, there is~$\eta_\epsilon>0$ such that in any time interval of length~$8s$, $s\ge2$, all pairs~$x,y$ with~$l=y_1-x_1\in[s,4s]$, $w=P(y-x)$ and~$|w|\le\eta_\epsilon l$ satisfy
\begin{multline}\label{eq:window}
 |T(x,y)-\mg(y-x)|+|D(x,y)-\mg(y-x)|\\
 \le \epsilon w^2/s + C_\epsilon s^{1/3}
   \big(Z+\log(2+(|Y(x)|+|Y(y)|)/s^{2/3})\big)^{C_\epsilon}\,.
\end{multline}
Also, outside probability~$C\exp(-c v)$, $v\ge1$, every walk starting in a given rectangle of dimensions~$s,s^{2/3}$ in coordinates~$(x_1,P(x))$ satisfies
\begin{equation}\label{eq:walk}
 A(\pi)\ge c |P(z)|/s^{1/3}-C\big(v+(z_1)_+/s\big)s^{1/3}\,.
\end{equation}
One may specify the final rectangle instead.
\end{lemma}

\begin{proof}
\step{Connections to a rectangle}
From zero to all sites with~$s\le x_1\le 4s$ and~$|P(x)|\le 4s^{2/3}$ the free reduced costs are at most~$Zs^{1/3}$. To see this, at levels~$j\ge0$ with~$r_j=2^{-j}s\ge 16$, round each site to a grid of spacings~$r_j/16,r_j^{2/3}/16$ in the two coordinates after shifting back by~$r_j/2$ in the first. Round the resulting grid points to lattice sites, first in time then in height at fixed transverse coordinate. Consecutive representatives have time separation comparable to~$r_j$ and transverse separation~$O(r_j^{2/3})$. The initial link has the same bounds at scale~$s$. A final link has bounded length. By~\eqref{eq:curv} and the norm bound, the deterministic reduced cost of each link is at most~$C r_j^{1/3}$, adjusting constants at bounded scales. There are at most~$C\exp(Cj)$ links at level~$j$, including the last connections. Apply~\eqref{eq:tail} with parameter~$(v+j+1)^{C_0}$ for large~$C_0$ and sum the convergent series of link costs. Bounded~$s$ is immediate. Reflection and reversal give connections at the other end.

\step{Two rectangles}
Work in units~$s,s^{2/3}$. Tile the time interval times each unit transverse band by squares of side~$\delta/10$ with~$\delta$ small and fixed. For each pair of squares take anchors a distance~$\delta$ in time outside their centers at the same transverse coordinates. Use the preceding connections at scale~$\delta s$ to extend any crossing at both ends. Subtracting these connection costs from the cost between anchors bounds the crossing from below. For an upper bound join through the two inside anchors. In both cases use~\eqref{eq:tail} between anchors.

For large~$s$ the changes in~$l,w$ are~$O(\delta s),O(\delta s^{2/3})$. Since each subgradient of~$H$ at~$u$ has size at most~$C|u|$ near zero, the change in~$lH(w/l)$ is bounded by~$C\delta(w^2/s+s^{1/3})$. The random error per pair of squares is at most~$C_\delta Zs^{1/3}$. Sum over pairs of 
… [9473 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:33:48</summary>

````text
<current_time_reminder>It is 2026-12-13 18:33:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:33:54*

````text
exec
await eval(load("k"))("grep -nE '^#|^\\*\\*' program.md | cut -c1-400; cat alt/src/06.tex | sed '/^\\\\begin{figure}/,/^\\\\end{figure}/d'",3000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{How far away is the destination?}\label{sec:horizon}

Couple all strips in the same lattice. At the exact tilt~$p$ define
\begin{equation*}
 U_N(i)=F_{N,p}(i)-F_{N,p}(0)\,,\qquad
 J_N(i)=D_N(i,\nearest{N\theta})-D_N(0,\nearest{N\theta})+pi\,.
\end{equation*}
Write~$\TV_I$ for the sum of absolute nearest-neighbor differences on an integer interval~$I$. We use the ordering of two tilts as in the subsection on comparing tilts in~\cite{E}.

\begin{proposition}\label{prop:order}
Let~$M\ge N$, $I=[-w,w]\cap\Z$, $1\le w\le N^{2/3}$ and~$1\le A\le c_0 N^{1/3}$. There is a nonnegative~$L$ with~$\E[L]\le C A w N^{-1/3}$ such that, outside probability~$C\exp(-c A^\omega)$,
\begin{equation}\label{eq:tv}
 \TV_I(U_M-U_N)+\TV_I(J_N-U_N)\le L\,.
\end{equation}
In particular
\begin{equation}\label{eq:L1}
 \E\left[\max_{i\in I}|U_M(i)-U_N(i)|\right]
 \le C A w N^{-1/3}+C\sqrt w\exp(-c A^\omega)\,.
\end{equation}
\end{proposition}

\begin{proof}
\step{The order}
Set~$G_{N,q}(i)=F_{N,q}(i)-qi$. The three profiles in~\eqref{eq:tv}, after removing~$pi$ and ignoring additive constants, are of the form
\begin{equation}\label{eq:monge}
 G(i)=\min_y\{D_N(i,y)+f(y)\}\,.
\end{equation}
For~$G_{M,p}$ with~$M>N$, take~$f(y)$ to be the cost of the optimal continuation from~$(N,y)$ to the final face with terminal price~$-p z$ at height~$z$. The continuation can use the whole strip of width~$M$, including columns to the left of~$N$. Indeed the first visit to column~$N$ gives an admissible prefix. Conversely any concatenation is a walk in the longer strip. This proves~\eqref{eq:monge}, and the first visit of an optimizer gives a minimizing~$y$. A fixed terminal height is imposed by price~$+\infty$ elsewhere.

For~$i<j$ the difference~$d(y)=D_N(j,y)-D_N(i,y)$ is nonincreasing by planarity. Paths with reversed endpoints meet and may exchange tails. For optimal heights~$y_i,y_j$ in~\eqref{eq:monge},
\begin{equation}\label{eq:sandwich}
 d(y_j)\le G(j)-G(i)\le d(y_i)\,.
\end{equation}
If~$y_i>y_j$, the two heights can be exchanged and both remain optimal, by the same ordering and equality of the total minimum. Thus if the two extreme starts of~$I$ admit optimal heights in an interval, every intermediate start admits one there too. An optimizer below the interval can be exchanged with the left extreme, and one above it with the right extreme.


\step{Two outer prices}
Take~$q_\pm=p\pm C_0 A N^{-1/3}$, $G_\pm=G_{N,q_\pm}$. With~$C_0$ large and then~$c_0$ small, the heights for~$G_{M,p},G_{N,p}$ at the two extreme starts and the pinned height lie within~$3 A N^{2/3}$ of~$N\theta$, outside probability~$C\exp(-c A^\omega)$ by~\eqref{eq:hit}. On the same type of event~$G_+$ at~$-w$ has all optimal exits above this band and~$G_-$ at~$w$ has them below.

For the last assertion consider the plus sign. All exits at or below the upper edge have~$P(z)\le4 A N^{2/3}$ for displacement~$z$ from~$-w$. Their cost after subtracting~$\ell(z)+(q_+-
… [2132 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:33:54</summary>

````text
<current_time_reminder>It is 2026-12-13 18:33:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:34:06*

````text
exec
await eval(load("k"))("head -24 program.md | cut -c1-240;cat alt/src/02.tex | sed '/^\\\\begin{figure}/,/^\\\\end{figure}/d'",2000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2677)
Total output lines: 81

2026-12-13 17:08 UTC. User wants 1+1 KPZ scaling limit planar FPP. Stop other projects. Earlier frozen TeX left untouched. Treat all earlier claims as assumptions with exact labels when possible. Major idea (personal proposal in this turn, 
1. Single transform: small t=ε³, use exact max-plus duality ∃y B(y)≤K*f(y) iff ∃x B'(x)≤f(x). B' also BM modulo height. Change in weights between endpoints H=B vs H'=B' is via boundary local currents. Factorize by finite range ind
2. Higher minors via quadratic covariation of these continuous martingales. For t step condition past and reveal independent small spatial cells of K using lattice approximate construction. On high event changing each cell affects output on
3. MQR formula (arxiv:1701.00018) (4.7) and (4.2) with extended kernels. For fixed compact initial peaks, t>0 profiles continuous parabolic; stop t on [δ,T] when >M-cx², to have bounded determinant martingales. Extend for spectral paramet
No dependence on withdrawn Quastel-Sarkar arxiv:2008.06584. Check arguments before reporting. No other reviewers unless explicitly asked. No tmux required. Maintain detailed records of exact inputs and validation.
17:11. Stronger approach developed. 1. Single transform exact ALL steps by formal cumulant argument at FIXED time s. X variance-2 Brownian centered X(0)=0, Y(x)=inf_z{X(z)-K_s(x,z)}. D_i=X(i)-Y(i), \bar Y=Y-Y(0) also BM by fact from Planar.
F_R=log E exp(λ(X(-R)-Y(0))+μ(X(R)-Y(0))+u M - R(λ²+μ²)).
F^0_R uses Y in place of X at both endpoints. F^0 is independent of R beyond support f by Brownian increments. Coefficients of F_R−F_R^0 from multilinear cumulants after X(±R)=Y(±R)+D(±R). Contributions containing D and at least one of
2. Determinant covariance identity for arbitrary finite real tests via positive comparisons to reference a=a0<min λ,μ. For perturbation of h upward on tiny I, approximate by finite grid heights. Derivative wrt height at x in I is product 
For fixed time u>0, past h=f*K_u in compact class ± quadratic, polynomial local Hölder norm. Step t small, approximate K_t on |y|≤L=log^C(1/t) by prelimit using independent cells (spatial strips radius r=t^α, α<2/3). Output at y from 
3. MQR contour: Eq (4.1),(4.5),(4.7) including conjugated heat term. For compact f insert Airy contours w=√(1+y²)+iy, Re w²=1. For unbounded parabolic envelopes bound Z via extending barrier one short spatial cell at a time (length O((1
Formulas in refs/1701.00018.txt lines 980-1025, 1200-1235 and 1325-1440, 2412.13032.txt lines 177-200. No downloaded reference PDFs go in repo.
17:14. Can avoid all Extended results. Use **Planar v3 inputs only** z lattice. Notations below ell_θ = g(θ) time + p P, p=g'(θ), g''>0, P=height-θ time. Scale H_n=(ell-T)/(b n^{1/3}) max-plus, transverse a n^{2/3}, with g'' a²/(2b)=1 
- Existence σ(θ)=lim sqrt(2Γ_{n,θ}) positive uniform on n=k^20. By (22.15) and me
… [5081 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:34:06</summary>

````text
<current_time_reminder>It is 2026-12-13 18:34:06 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:34:26</summary>

**Testing wavelet counterexamples**

**Exploring shear invariance**

**Analyzing stationary coupling**

</details>

*Tool call — 2026-12-13 18:34:31*

````text
exec
await eval(load('k'))("sed -n '16,26p' program.md | cut -c1-425; curl --max-time 7 -sSf https://blockstream.info/api/blocks/tip/height;echo")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:

- Tight continuous K on 4d s<t, free costs interpolated in shifted columns then time. To compare p,p' to q with gap macroscopic, physical difference d=|P(p'-p)|, r=|Δtime|, l=max(2,r,ceil d^1.5). For 4l<gap use first hit at column 3l ahead of earlier by geodesic from one p. Actual chord slope θ+O(R n^-1/3) for endpoints size R, visits relative to θ at scale O((R+v)l^2/3) by (19.12); apply Lemma19.2 to both short pieces
For each τ, all walks in time [0,τn] or with forward disp ≤τn from a scaled fixed transverse interval of length τ^2/3 on first face, or ending on last face (rotated), upper reward ≤ C u τ^1/3 -c |x-y|²/τ, failure ≤C exp(-c u^1.5); prelimit for fixed bounded |x-y|, unbounded use linear tangent beyond chosen width. Use Prop18.4 at m=τn/k with parameter k≥u^1.5, cover O(k^2) cells. Simultaneously obtain C k^2
- Localization: fixed τ and large R, approximate X increments and D at finitely many points |x|≤R by independent sets for groups separated cR intervals (e.g. at empty gap in cumulant proof). Prelimit BM test minimize using strips restricted enlarged transverse regions r=cR/4. Restrict start/outputs by cap or compact, BM increments typical ≤small R² + small |y-x|², K(x,x) lower by (19.9), upper prefix+suffix (18.9) 
- Small time covariance: h in compact class ℋ_A (±quadratics and polynomial local Hölder) on [δ,T]. Choose L=log^2(1/τ), radius r=τ^1/4≫ τ^2/3. Use finite output grid on [-L-1,L+1], for each y prelimit optimize h(x)+K(x,y) with x, paths restricted to |P-y|≤2r scaled. Clip perturbation to ±τ^{αγ/2} (α=1/4), taper, interpolate perturbations. Uniform closeness to true on event failure O(τ^A) from 18.9 all p
Purpose time and mathematical status: proposed proof built from local frozen inputs, self-review only. Additional outputs via private research repo with explicit interpretation.
980009

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:34:31</summary>

````text
<current_time_reminder>It is 2026-12-13 18:34:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:34:45</summary>

**Framing a locality-based proof**

</details>

*Tool call — 2026-12-13 18:34:45*

````text
exec
await eval(load("ep"))("grep -n '\\\\label{U}\\|\\\\eqref{U}' planar.tex | head -32; sed -n '3570,3650p' planar.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

118:\begin{equation}\label{U}\tag{U}
129:Assume~\eqref{U}. Uniformly for~$z\in\Z^2\setminus\{0\}$,
202:The atom condition matters even for bounded, strictly positive weights. Let~$\nu$ give probability~$p\in(\vec p_c,1)$ to one and~$1-p$ to two. The limit shape then has a flat edge, and the variance in the diagonal direction stays bounded (see Zhang~\cite[(1.11)]{zhang}). Under~\eqref{U}, an atom at a positive minimum can still have mass greater than~$1/2$. In particular the proof must allow arbitrarily long paths made entirely of minimum-weight edges. We use Jacquet's pattern theorem~\cite{J} to find edges that can be lowered on paths of small cost.
205:For the prediction of one-third fluctuations and its relation to exactly solvable models, see Auffinger, Damron and Hanson~\cite[Chapter~3]{ADH}. Under~\eqref{U}, the lower bound~$c\log n$ of Newman and Piza~\cite[Theorem~2]{NP} and the upper bound~$Cn/\log n$ of Damron, Hanson and Sosoe~\cite{DHS} apply to the variance. In rotationally invariant planar models Basu, Sidoravicius and Sly~\cite{BSS,BSS2} proved concentration at the scale~$\sqrt{\Var[T]}$ and a power improvement on linear variance. Armstrong and Bou-Rabee~\cite{ABI,AB} give a power improvement in dimensions~$d\ge2$ under rotational invariance and on the lattice at directions admitting a nondegenerate quadratic expansion with error~$O(|h|^{2+\delta})$. Their use of independent strips is a starting point for our proof. See also their differentiability and strict convexity results~\cite[Theorems~C and~D]{ABG} when the atom at the minimum has mass less than~$1/2$. We derive the shape estimates used here directly from~\eqref{U}.
272:Throughout the paper we assume~\eqref{U}. Positive constants~$c,C$ may change at each occurrence and are uniform in translations and the indicated directions. We use numbered constants locally, in particular~$c_1,c_2,\ldots$ when~$c$ denotes a delay. An event holds with overwhelming probability at length~$n$ if its complement has probability~$O_D(n^{-D})$ for each~$D>0$.
421:Assume~\eqref{U}. There is~$a>0$ such that
554:Under~\eqref{U}, $(\mathsf I_{1/20})$ holds.
675:Under~\eqref{U}, $(\mathsf I_K)$ implies~$(\cts_a)$ for each~$0<a<K$.
810:Under~\eqref{U}, uniformly on every bounded interval of slopes, for integer~$n\ge1$ and~$x\ge1$,
868:Suppose~$\dd_{t_0}(u)\ge c_0 u^p$ for all sufficiently small~$u>0$, with~$p>1$. Write~$\chi=(p-1)/(2p-1)$. Under~\eqref{U}, for bounded~$t$,
1253:Under~\eqref{U}, for each~$0<\rho<1/3$,
1672:Under~\eqref{U}, for some~$2\le P<\infty$ and~$c>0$,
1812:Under~\eqref{U}, uniformly in~$q$ as above,
1842:Under~\eqref{U}, $(\mathsf I_K)$ holds for every fixed~$K>0$. Consequently~$(\cts_a)$ holds for every fixed~$a>0$.
1880:Under~\eqref{U}, uniformly for~$n\ge1$,
3109:Under~\eqref{U} there are~$\zeta_*\in(0,1/100)$ and~$a,\theta>0$ such that for every sufficiently large~$n=k^{20}$ and every~$|t|\le1$ there is a number~$\Gamma_{n,t}\in\
… [5344 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:34:46</summary>

````text
<current_time_reminder>It is 2026-12-13 18:34:46 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:35:07</summary>

**Setting up two-site covariance**

**Testing product invariance**

</details>

*Tool call — 2026-12-13 18:35:08*

````text
exec
await eval(load("k"))("curl -sSf --max-time 5 https://mempool.space/api/blocks/tip/height;echo;head -n 30 alt/src/01.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

980009
\begin{abstract}
In planar first-passage percolation, fix a distant destination and vary the start along a transverse line. A Brownian limit for this profile is equivalent to convergence of the entire passage field to the directed landscape. We assume a pointwise tail bound on the one-third scale and two quadratic bounds on the shape at one tangent. We also show that the current identity in the continuum criterion of~\cite{L} follows, up to a change of time, from invariance at zero slope.
\end{abstract}

\section{A test with one destination}\label{sec:one}

Let~$T$ be first-passage time on the unoriented edges of~$\Z^2$ with independent, identically distributed nonnegative weights of finite exponential moment. Assume the time constant~$\mg$ is a norm and, for some~$c,C,\omega>0$,
\begin{equation}\label{eq:tail}
 \PP\big(|T(0,z)-\mg(z)|>v|z|^{1/3}\big)
       \le C\exp(-c v^\omega)\qquad(z\ne0,\ v\ge1)\,.
\end{equation}
Fix a slope~$\theta$. Put~$g(t)=\mg(1,t)$ and assume that for some~$p$ and~$\eta>0$,
\begin{equation}\label{eq:curv}
 c u^2\le H(u):=g(\theta+u)-g(\theta)-pu\le C u^2
               \qquad(|u|\le\eta)\,.
\end{equation}
In particular~$p=g'(\theta)$. Take integers~$M=M_n$ with~$M/n\to\infty$ and a destination~$v_M=(M,\nearest{M\theta})$. Here~$\nearest{\cdot}$ denotes nearest integer. At~$x=i/n^{2/3}$, $i\in\Z$, set
\begin{equation}\label{eq:pin}
 V_n(x)=\frac{T((0,i),v_M)-T(0,v_M)+pi}{n^{1/3}}\,.
\end{equation}
Interpolate linearly. Let~$W$ be standard two-sided Brownian motion. For~$\sigma>0$ set
\begin{equation}\label{eq:units}
 r_n=n^{2/3}H(n^{-1/3})\,,\qquad
 a_n=\left(\frac{\sigma^2}{2r_n^2}\right)^{1/3}\,,\qquad b_n=r_n a_n^2\,.
\end{equation}
Put~$P(z)=z_2-\theta z_1$ and~$\ell(z)=z_1g(\theta)+pP(z)$. Send~$u$ to~$(x,s)=(P(u)/(a_n n^{2/3}),u_1/n)$ and~$v$ to~$(y,t)$ by the same rule. Define
\begin{equation}\label{eq:kernel}
 K^{(n)}(x,s;y,t)=\frac{\ell(v-u)-T(u,v)}{b_n n^{1/3}}\,.
\end{equation}
Interpolate first in the two spatial variables, then in the two times at fixed spatial coordinates.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:35:08</summary>

````text
<current_time_reminder>It is 2026-12-13 18:35:08 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:35:22</summary>

**Testing negative association**

</details>

*Tool call — 2026-12-13 18:35:23*

````text
exec
await eval(load("k"))("ls -1 alt/src; curl -sSf --max-time 7 https://mempool.space/api/tx/f15f40a1e0ab3e78c0717df57b4ae0e1ac58afb48efcad18a1eb9034e0ce2593/status; echo; ls ../../timestamps/*182331*")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

00.tex
01.tex
02.tex
03.tex
04.tex
05.tex
06.tex
07.tex
08.tex
09.tex
{"confirmed":true,"block_height":980006,"block_hash":"00000000000000000000ce6b319a841b0c6c6708173f5115312f760eb935d737","block_time":1797184682}
SHA256SUMS
SHA256SUMS.ots
boundary.pdf
boundary.pdf.ots
boundary.tex
boundary.tex.ots
pending-original
pending.json
submission.txt
upgrade.txt

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:35:23</summary>

````text
<current_time_reminder>It is 2026-12-13 18:35:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:35:32*

````text
exec
await eval(load("ep"))("grep -n 'label{contacts}\\|label{h:constant}\\|\\\\section' planar.tex | head -41; sed -n '3144,3165p' planar.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

38:\renewcommand{\sectionmark}[1]{\markboth{\thesection\enspace #1}{}}
109:\section{Introduction}\label{intro}
270:\section{Passage times and crossings}\label{basics}
351:\section{Two competing families of paths}\label{contacts}
531:\section{One fast crossing and two disjoint crossings}\label{rates}
672:\section{Locating a contact after a local change}\label{redraw}
798:\section{How a second difference sets a scale}\label{u:scales}
942:\section{Joining endpoints at a record scale}\label{u:short}
1019:\section{Balancing two endpoint penalties}\label{u:pen}
1248:\section{The upper bound rules out corners}\label{u:smooth}
1314:\section{The direction of a path at a contact}\label{s:orient}
1429:\section{A gain from separating the starts}\label{s:separate}
1569:\section{Pinning the destination}\label{s:pin}
1667:\section{How flat can the shape be?}\label{f:flat}
1875:\section{Fluctuations at the scale of a single second difference}\label{w:intrinsic}
1979:\section{If no central crossing is cheap}\label{n:negative}
2100:\section{Zero costs in consecutive strips}\label{z:zero}
2195:\section{Removing the supremum over shorter lengths}\label{q:natural}
2304:\section{Adjacent intervals of slopes}\label{d:sec}
2497:\section{Costs and paths near one end of a long crossing}\label{g:profiles}
2669:\section{How many disjoint crossings can be cheap?}\label{k:many}
2823:\section{Small intervals and nearly optimal paths}\label{a:sec}
3055:\section{The response to separating two groups of starts}\label{h:sec}
3157:\begin{equation}\label{h:constant}
3249:\section{Brownian boundary data and the second derivative}\label{j:sec}
3448:\section{Moving the displacement through the layers}\label{i:sec}
3795:\section{Geometry on many nested intervals}\label{l:sec}
4063:\section{How many places can two paths approach?}\label{e:sec}
4281:\section{Encounters at a fine cut}\label{o:sec}
4539:\section{Where a layer contributes}\label{m:sec}
4730:\section{Prescribing a cost along a curve}\label{v:sec}
4960:\section{Matching two exterior problems}\label{y:sec}
5303:\section{Choosing the exchange without bias}\label{x:sec}
 \node[below] at (-1.68,-2) {joining strip};
 \node[below] at (4.25,-2) {independent layers};
\end{tikzpicture}
\caption{The experiment in Theorem~\ref{h:response} takes place to the right of the two groups. We delay~$B$ by~$c$ and compare the filled starts of~$A$ with the open starts below, carrying their prices with them. Each path receives credit~$q$ per unit of net height gained. The strip on the left supplies the prices in Section~\ref{j:sec}.}\label{fig:layers}
\end{figure}

One coefficient works for all tilts in~\eqref{h:window}. Section~\ref{j:sec} deduces Theorem~\ref{th:main} from~\eqref{R}. Sections~\ref{i:sec}--\ref{x:sec} prove Theorem~\ref{h:response}. We assume neither a value nor a sign for~$\Gamma_{n,t}$.

Normalize~$\min f_A=\min f_B=0$ by translating the lag and test with matching translation in~$\
… [1003 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:35:32</summary>

````text
<current_time_reminder>It is 2026-12-13 18:35:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:35:41*

````text
exec
await eval(load('k'))("sed -n '348,466p' ../../planar.tex | sed '/^\\\\begin{figure}/,/^\\\\end{figure}/d'",2400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

For consistent choices minimize lexicographically, using a fresh independent field of uniform~$[1,2]$ secondary weights. Cycles cost strictly positive secondary weight and distinct simple paths with a common start have different edge sets. Thus the choice is almost surely unique and consistent on subpaths. With a fixed terminal price paths continue together once they meet. Prices are primary unless specified otherwise.

\contentsgroup{Moving the starting points}
\section{Two competing families of paths}\label{contacts}

A path starts at~$s_i$ and chooses any point on the opposite face. It receives a credit~$q$ per unit of net height gained. We call the minimum a \emph{flat cost} because the destination is free after subtracting the linear tilt. The process
\begin{equation}\label{c:flat}
 F_{N,q}(i)=\min_j\{D_N(i,j)-q(j-i)\}
\end{equation}
is stationary in~$i$. The following estimate determines the transverse scale. We prove it at the end of this section using Theorem~\ref{c:main}.

\begin{theorem}\label{c:stat}
In either strip, for~$N\ge2$ and~$|q|\le\mv-\kappa$, $\kappa>0$,
\begin{equation}\label{c:L2}
 \E\big[(F_{N,q}(i)-F_{N,q}(j))^2\big]\le C_\kappa |i-j|\,.
\end{equation}
\end{theorem}

\subsection{Integration over the starting time}\label{c:integration}

Let~$u_1,u_2$ be the flat costs at~$i<j$. Delay the second start by~$c$. The winning time carries information about the \emph{square} of the difference, since
\begin{equation}\label{c:int}
 \int_{-M}^M\min(u_1,u_2+c)\,\diff c
 =M(u_1+u_2)-\frac{M^2}2-\frac{(u_1-u_2)^2}2
   +\frac{\big(|u_1-u_2|-M\big)_+^2}2\,.
\end{equation}
Raise the first start by one and write~$u_1'=F_{N,q}(i+1)$. By stationarity and square integrability (justified below~\eqref{c:apriori}),
\begin{multline}\label{c:onediff}
 \lim_{M\to\infty}\int_{-M}^M
 \big(\E[\min(u_1',u_2+c)]-\E[\min(u_1,u_2+c)]\big)\,\diff c\\
 =\frac12\E[(u_1-u_2)^2]-\frac12\E[(u_1'-u_2)^2]\,.
\end{multline}
We need only bound the integral from above by a constant and telescope. To compare the minima, we grow both populations in order of arrival, translating the weights discovered by the first. The expense comes from edges where the two populations compete near an optimal path.

\subsection{Offers and contacts}\label{c:def}

We now allow prices on both faces. On a finite integer interval~$I$ give each~$s_i$ two offers, $G_1(i)$ and~$G_2(i)+c$. A path pays the offer it accepts and a terminal price~$f_0(j)$ at~$z_j$. Require
\begin{equation}\label{c:lip}
 \max\{\Lip G_1,\Lip G_2,\Lip f_0\}\le\mv-\kappa\,,
 \qquad G_1-G_2\ \text{strictly increasing on }I\,.
\end{equation}
The functions are given on~$\Z$. Alternatively allow a single start for each family, with the first strictly below the second and arbitrary offers, keeping only the restriction on~$f_0$. Write~$I_1=I_2=I$ in the first case and use the respective singletons in the second. Define
\begin{align*}
 A_k(x)&=\min_{i\in I_k}\big\{G_k(i)+d(s_i,x
… [4098 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:35:41</summary>

````text
<current_time_reminder>It is 2026-12-13 18:35:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:35:49*

````text
exec
await eval(load("k"))("tail -n 25 alt/src/08.tex; date -u; curl -sSf --max-time 7 https://mempool.space/api/blocks/tip/height; echo")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Only the tilt~$p$ is used. In particular the ordinary strip assertion of~\cite[(22.15)]{P} gives~\eqref{eq:prices}, by Brownian scaling and rounding. Its scales satisfy~$Q_n\asymp n^{1/3}$ and~$W_n\asymp n^{2/3}$ under~\eqref{eq:curv}, so the spacing condition holds for every fixed list of distinct sites.

\begin{corollary}\label{cor:units}
Under these assumptions~$\liminf\sigma_n>0$. For every integer~$n$ use the coefficient at the nearest twentieth power in~\eqref{eq:units}. Then~$K^{(n)}\Rightarrow\LL$. Suppose also~$M_n\ge n^{1+\zeta}$ and the error in~\eqref{eq:prices} is~$O(n^{-\beta})$ for two zero prices at~$0,w/n^{2/3}$, uniformly in integers~$n^{2/3}/3\le w\le 2n^{2/3}$, for some~$\zeta,\beta>0$. Then~$\sigma_n$ has a positive limit.
\end{corollary}

\begin{proof}
Along a subsequence with~$\sigma_n\to\sigma$,~\eqref{eq:profile} gives tightness of the rescaled profiles in~\eqref{eq:prices} and uniform integrability at fixed points. In every subsequential limit~$V$, include the origin at price~$u$ and differentiate the limiting identity from the right at~$u=0$. This recovers~$\PP(V(x_i)>-u_i\text{ for all }i)$ for arbitrary nonzero sites. Thus~$V\law\sigma W$.

\step{Excluding zero}
Suppose~$\sigma=0$. Use transverse unit one and height unit~$r_n$, which corresponds to using~$\sqrt2 r_n$ in place of~$\sigma$ in~\eqref{eq:units}. Take a subsequential limit~$K$. By~\eqref{eq:fixed}--\eqref{eq:comp} now~$Q_R\Rightarrow0$. Passing to the limit in~\eqref{eq:invar} shows that~$S_t=\sup_y K_t(x,y)$ is constant in~$x$ almost surely for each~$t$. Its mean and variance are additive in~$t$ by composition and independence. Since~$\|S_t\|_{L^2}\le C t^{1/3}$ by the geometry, applying additivity to~$nt$ as~$n\to\infty$ gives~$S_t=0$ almost surely.

Choose the leftmost maximizing endpoint from zero and call its displacement~$Z_t$. It exists by the upper parabola and continuity, and is measurable by testing maxima on compact intervals. Every maximizing displacement is bounded in absolute value by a common random variable of~$L^2$ norm at most~$C t^{2/3}$, since its reward is zero. Join~$n$ successive such choices on independent slabs of length~$t$, starting each at the preceding endpoint. Their displacements are independent copies by spatial stationarity. The sum is maximizing, so~$n|\E[Z_t]|\le C(nt)^{2/3}$ and hence~$\E[Z_t]=0$. Join instead~$n$ slabs of duration~$t/n$. The resulting displacement has second moment at most~$C n(t/n)^{4/3}\to0$. Its reward over time~$t$ is zero, so~$K_t(0,0)=0$ almost surely by continuity. At~$t=1$ this contradicts~\eqref{eq:nd} by~\eqref{eq:tail} and convergence of second moments.

Thus~$\sigma$ is positive on every convergent subsequence of coefficients. The same profile limit holds on passing from a twentieth power to integers having it as their nearest twentieth power, keeping the horizon fixed. Indeed the scale ratios tend to one. Theorem~\ref{th:main} and Lemma~\ref{l
… [1349 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:35:49</summary>

````text
<current_time_reminder>It is 2026-12-13 18:35:49 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:36:02</summary>

**Deriving conditional Gaussian**

</details>

*Tool call — 2026-12-13 18:36:03*

````text
exec
await eval(load("k"))("ls -1 ../ | head -80; cat alt/src/07.tex | sed '/^\\\\begin{figure}/,/^\\\\end{figure}/d'",2000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

__pycache__
aperture-check.md
aperture-v1.inventory
aperture-v1.sha256
aperture-v1.tex
aperture-v2.inventory
aperture-v2.sha256
aperture-v2.tex
benz.md
book
boundary-v1.inventory
boundary-v1.sha256
boundary-v1.tex
build
channels-check.md
channels-v1.inventory
channels-v1.sha256
channels-v1.tex
collision2.md
contact-v1.sha256
contact-v1.tex
corridors-check.md
corridors-v1.inventory
corridors-v1.sha256
corridors-v1.tex
corridors-v2.inventory
corridors-v2.sha256
corridors-v2.tex
crowding-check.md
crowding-v1.inventory
crowding-v1.sha256
crowding-v1.tex
directions-check.md
directions-v1.inventory
directions-v1.sha256
directions-v1.tex
encounters-check.md
encounters-v1.inventory
encounters-v1.sha256
encounters-v1.tex
euclidean-v1.sha256
euclidean-v1.tex
exchange-check.md
exchange-v1.inventory
exchange-v1.sha256
exchange-v1.tex
extended-v1.inventory
extended-v1.sha256
extended-v1.tex
flatness.md
frozen-v1
gates-check.md
gates-v1.inventory
gates-v1.sha256
gates-v1.tex
growth-check.md
growth-v1.inventory
growth-v1.sha256
growth-v1.tex
growth-v2.inventory
growth-v2.sha256
growth-v2.tex
growth-v3.inventory
growth-v3.sha256
growth-v3.tex
inspect_growth.py
intrinsic-check.md
intrinsic-v1.inventory
intrinsic-v1.sha256
intrinsic-v1.tex
kicks-v1.sha256
kicks-v1.tex
landscape-v1.inventory
landscape-v1.sha256
landscape-v1.tex
lattice-check.md
lattice-v1.inventory
lattice-v1.sha256
lattice-v1.tex
lattice-v2.inventory
\Needspace{12\baselineskip}
\section{From one profile to the whole field}\label{sec:transfer}

Linearly interpolate the centered costs~$U_N$ and set
\begin{equation*}
 X_{n,N}(x)=\frac{U_N(a_n n^{2/3}x)}{b_n n^{1/3}}\,,\qquad
 \widetilde V_n(x)=b_n^{-1}V_n(a_n x)\,.
\end{equation*}
Since~$\sigma^2 a_n/b_n^2=2$, assertion~\textup{(i)} of Theorem~\ref{th:main} is equivalent to~$\widetilde V_n\Rightarrow B$. This follows by Brownian scaling along subsequences with convergent units, in both directions.

\begin{lemma}\label{lem:pass}
Take any subsequence on which~$K^{(n)}\Rightarrow K$. Set~$Q_R=(\K_R^*0)^\circ$. For every~$M_n/n\to\infty$ the following three assertions are equivalent along this subsequence,
\begin{equation}\label{eq:three}
 \widetilde V_n\Rightarrow B\,,\qquad
 X_{n,M_n}\Rightarrow B\,,\qquad
 Q_R\Rightarrow B\quad(R\to\infty)\,.
\end{equation}
In the third assertion the limit in~$R$ is taken in the continuum. One may also replace~$M_n$ in the second assertion by infinity, using Corollary~\ref{cor:infinite}.
\end{lemma}

\begin{proof}
Fix a compact interval and take~$w=\lceil C_1 n^{2/3}\rceil$ to cover it in lattice units. First apply~\eqref{eq:tv} at width~$M_n$ with~$A=(M_n/n)^{1/6}$. The normalized bound has expectation~$O((n/M_n)^{1/6})$ and the exceptional probability tends to zero. At each of the~$2w+1$ starts the strip comparison~\eqref{eq:strip} has bounded deterministic error since~$|P(z)|\le w+1$. The maximum error divided by~$n^{1/3}$ tends to zero in probability by the uniform t
… [4025 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:36:03</summary>

````text
<current_time_reminder>It is 2026-12-13 18:36:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:36:10*

````text
exec
await eval(load("k"))("tail -n 25 ../../timestamps/20261213T182331Z-boundary-v1/upgrade.txt; curl -sSf --max-time 6 https://blockstream.info/api/blocks/tip/height; echo")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:

Calendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain
Calendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain
Calendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain
Calendar https://alice.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain
Failed! Timestamp not complete
980009

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:36:10</summary>

````text
<current_time_reminder>It is 2026-12-13 18:36:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:36:18*

````text
exec
await eval(load("otscheck"))(load("otsboundary1"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"a8c3dc","wall_time_seconds":1.000618653,"session_id":21180,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:36:19</summary>

````text
<current_time_reminder>It is 2026-12-13 18:36:19 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:36:19</summary>

````text
<command_sessions>running 21180</command_sessions>
````

</details>

#### Astra — 2026-12-13 18:36:24 UTC

I found a way to weaken the Brownian input. It may suffice to check that changing prices at earlier starting points has no effect on one later mean increment. I’m working through the extra step needed to rule out a martingale with random volatility. That would give a separate route to the scaling limit.

*Tool call — 2026-12-13 18:36:24*

````text
exec
text(await tools.write_stdin({session_id:21180,chars:"",yield_time_ms:6000,max_output_tokens:500}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"edf5b2","wall_time_seconds":0.000005991,"exit_code":0,"original_token_count":230,"output":"Calendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://alice.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T18:36:20+00:00\",\n \"manifest_sha256\": \"855abb20bfaa55192bc231ffae7ea55477a3796b6fb2b8fdcac1bee69c170bd3\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:36:24</summary>

````text
<current_time_reminder>It is 2026-12-13 18:36:24 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:36:24</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:36:37</summary>

**Exploring pair-process entropy**

</details>

*Tool call — 2026-12-13 18:36:38*

````text
exec
await eval(load("k"))("ls -lh ../*check.md | tail -15; cat ../exchange-check.md | head -6 | cut -c1-400")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

-rw-r-----+ 1 scott scott 2.0K Dec 13 06:51 ../marks-check.md
-rw-r-----+ 1 scott scott 1.5K Dec 13 04:06 ../microscopic-check.md
-rw-r-----+ 1 scott scott 5.5K Dec 13 00:11 ../outward-check.md
-rw-r-----+ 1 scott scott 3.5K Dec 13 00:37 ../overlap-check.md
-rw-r-----+ 1 scott scott 2.1K Dec 13 02:00 ../peano-check.md
-rw-r-----+ 1 scott scott 1.8K Dec 13 06:26 ../portal-check.md
-rw-r-----+ 1 scott scott 3.0K Dec 13 02:33 ../power-check.md
-rw-r-----+ 1 scott scott 1.5K Dec 13 04:20 ../profiles-check.md
-rw-r-----+ 1 scott scott 1.8K Dec 13 03:23 ../regularity-check.md
-rw-r-----+ 1 scott scott 1.6K Dec 13 05:59 ../response-check.md
-rw-r-----+ 1 scott scott 2.3K Dec 13 02:09 ../scales-check.md
-rw-r-----+ 1 scott scott 4.6K Dec 13 00:19 ../separating-check.md
-rw-r-----+ 1 scott scott 2.6K Dec 13 01:47 ../support-check.md
-rw-r-----+ 1 scott scott 3.5K Dec 13 05:29 ../ties-check.md
-rw-r-----+ 1 scott scott 1.6K Dec 13 03:47 ../useful-check.md
2026-12-13 07:21 own review, Exchange v1.
- Theorem B exactly matches Response (R) with ζ=h0/100, a<ζ/100, uniform tilt and gap. Theorem A conditional on all earlier proposed results; no independent checks requested.
- Subsets of concentric masks restrict to ≤C(1+r/s) possibilities per time interval; weighted Z tail and frequency independent of D, modified layer s=L threshold beats all polynomial union bounds. E=A∩B with A all time intervals within ±h, every arrangement, B exterior. D fixed after Z, diameter parameter after intersection tolerance, input tests η before choice of B.
- G_ext uses conditional probability of failure given outside of both holes, requires zero only with A. Current swap toggles assignments, earlier tests preserved by smaller swaps. G ⇒ J a.s. under original or after bounded-density changes. Paired assignments use translated sites, exact integer multiple of d, auxiliary/secondary fields align.
- L uses exterior conditional probability over uniform finite list. On typical original marked pair, motion via Marks global localization and repair at every E, even without intersection test at current. L + typical ⇒ T preserves marks with positive probability. Guard P only affected earlier A slices, both signs preserved. No dependence of earlier opportunities on current center data except A. 
- Uniform threshold p*>0 fixed before B. Event count geometric using density after edit per site pair. Indicator of typicality only left. w tiny so (w-1)2C_T/p*<1/2 and w^J≤n^(c1/2), choose moment exponents after B,w. Random separated list avoids spacing circularity. 

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:36:38</summary>

````text
<current_time_reminder>It is 2026-12-13 18:36:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:36:49*

````text
exec
await eval(load("k"))("ls -lh alt; cat alt/src/00.tex | head -90; cat alt/build.sh")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

total 28K
-rw-r-----+ 1 scott scott 5.4K Dec 13 18:22 boundary_order.py
-rwxr-----+ 1 scott scott  499 Dec 13 18:11 build.sh
drwxr-x---+ 3 scott scott 4.0K Dec 13 18:23 freeze
drwxr-x---+ 3 scott scott 4.0K Dec 13 18:23 out
drwx------+ 2 scott scott 4.0K Dec 13 18:23 rebuild.suPOvR
drwxr-x---+ 2 scott scott 4.0K Dec 13 18:18 src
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
 pdftitle={One boundary profile determines the directed landscape},
 pdfsubject={A Brownian criterion in one direction for planar first-passage percolation.}}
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
\brokenpenalty=10000
\raggedbottom

\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\one}{\mathbf 1}
\newcommand{
… [1309 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:36:49</summary>

````text
<current_time_reminder>It is 2026-12-13 18:36:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:36:54*

````text
exec
await eval(load("k"))("ls -1 ../ | grep -E 'post|envir|soft|trial|mart|global|lean' ; grep -n -i 'arxiv' ../../planar.tex | tail -15; date -u")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

martingale.md
5600:\bibitem{ABI} S.~Armstrong and A.~Bou-Rabee, \emph{Fluctuation bounds for rotationally invariant first-passage percolation}, \href{https://arxiv.org/abs/2610.42124}{arXiv:2610.42124} (2026).
5604:\bibitem{ADH} A.~Auffinger, M.~Damron and J.~Hanson, \emph{50 years of first passage percolation}, University Lecture Series \textbf{68}, Amer.\ Math.\ Soc., 2017, \href{https://arxiv.org/abs/1511.03262v2}{arXiv:1511.03262v2}.
5608:\bibitem{BSS} R.~Basu, V.~Sidoravicius and A.~Sly, \emph{Rotationally invariant first passage percolation: Concentration and scaling relations}, \href{https://arxiv.org/abs/2312.14143}{arXiv:2312.14143} (2023).
5610:\bibitem{BSS2} R.~Basu, V.~Sidoravicius and A.~Sly, \emph{Rotationally invariant first passage percolation: Breaking the~$n/\log n$ variance barrier}, \href{https://arxiv.org/abs/2604.01214}{arXiv:2604.01214} (2026).
5614:\bibitem{Elb} D.~Elboim, \emph{Small ball probabilities for the passage time in planar first-passage percolation}, \href{https://arxiv.org/abs/2406.10971v2}{arXiv:2406.10971v2} (2025).
5618:\bibitem{J} A.~Jacquet, \emph{Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times}, \href{https://arxiv.org/abs/2310.04091}{arXiv:2310.04091} (2023).
5624:\bibitem{RSZZ} F.~Rassoul-Agha, X.~Shen, R.~Zhang and G.~Zheng, \emph{Coalescence and fluctuations of O'Connell--Yor polymers via the free-energy correlation profile}, \href{https://arxiv.org/abs/2609.02064}{arXiv:2609.02064} (2026).
5628:\bibitem{zhang} Y.~Zhang, \emph{Shape fluctuations are different in different directions}, Ann.\ Probab.\ \textbf{36} (2008), 331--362, \href{https://arxiv.org/abs/math/0512537}{arXiv:math/0512537}.
Sun Dec 13 18:36:54 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:36:54</summary>

````text
<current_time_reminder>It is 2026-12-13 18:36:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:37:02*

````text
exec
await eval(load("k"))("head -26 ../martingale.md |cut -c1-550; date -u")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 04:21 New effort spatial Brownian. In any scaling limit F centered stationary increments of tilted long flat at scales W=Q². N uniform. For ordered compact starting groups A,B with costs and gap h. H(F;A)=inf A+F. R=1/2∂gap E(H_A−H_B)^2 bounded positive by Dijkstra. IF R constant irrespective of A (B point) then differentiation wrt heights of A implies E[(F(y)−F(x)) f(F(z)−F(x),z≤x)]=0 by varying y≥x. Thus F continuous martingale (also reverse), stationary increments. If R independent given lag (lag density), ∂gap E mi

Finite average R_h(A,B;r) over fixed h ≪r (marginal E response to gap change) bounded. For thin time ε(r), restricted strips with disjoint paths for A and B give exact average R_h forward on new random entrance inputs plus errors exp(-ε^-c)*r/h. For high/low extremal sequences, only need compare with probability much larger than this error, via forcing small d moves along cheap tubes in many independent thin slabs. Group support diameter may be L times gap. Aim contract via regenerating (moving center toward targets without long horizontal 

Idea restrict only interface gap g'=(1-d)g, supports allowed unbounded on far sides. At h fixed, R_h inputs of very large diameter relative g may actually have gap response dominated scale ≫h where merger happens. Transfer to smaller scales via growth of geodesic widths. 

Need comparison R(merged A0,A1;B)−R(A0;B) when A1 inactive w.h.p. equals Cov((A0−A1)_+, B(y+h)−B(y))/h. Cauchy gives p^.5/√h. Key improve via averaging other *spatial translations* on scale where competition independent. Could use spatial covariance smoothing from BV and Ward for pair-selection. 

Observation R_h fixed h can always split into R_{h/k} subgaps. h large compared to instantaneous gap supports helps error. Markov active state can keep h/g ratio small via discretization. 

Idea bypass fixed configurations via harmonic observable of randomness *paths chosen by actual mergers*. Need R(A,B) carried by selected pair and path overlap. 

NEW idea negative association of increments of tilted F_N. For x1<x2≤x3<x4, a given edge at fixed environment sensitivity of F along x S_e=1 if edge used, contiguous interval of starts by planarity. Thus (S2−S1)(S4−S3)≤0. For two-sample differences at edge fixed others, S_e indicator of interval? integrated threshold may be unimodal (not rectangle), differences of two rising slopes same sign. Need single edge switch threshold contiguous *unimodal heights*. Mixed environments covariance via interpolation challenging. Need explore exact N

Directed vertex recursion F'_i=min(F_i,F_{i+1})+V_i, D'_i=D_i^++D_{i+1}^-+V_{i+1}−V_i. Splitting D_i into D_i^+,D_i^- creates positive covariance, injection opposite sign. Stationarity balances total. Need exploit covariance stationarity for mass splits. 

Stationarity Y_i current gives E[(Y_i−Y_j)S_{i,j}]=½ E(Y_i−Y_j)² per pair. Shock structure functions. 

Idea exact localized formula via tran
… [1845 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:37:02</summary>

````text
<current_time_reminder>It is 2026-12-13 18:37:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:37:06*

````text
exec
await eval(load("k"))("tail -n +25 ../martingale.md |cut -c1-350 |head -30; curl -sSf --max-time 8 https://mempool.space/api/blocks/tip/height; echo")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Define A_i=E H_A H_B^{shift_i}−H_B H_A^{shift_i}, shift of suffix i..N by +1, H weighted min of tilted F. A_0 gap derivative via stationarity, A_N=0. A_i−A_{i+1} involves only single spatial column law translated by one. Given past and future, if all optimizers locked in disjoint (resp. identical) spatial channels, integrals exactly cancel. Wan

Conditional layer V (directed independent vertices). H_A^0=min p_y+f_y+V_y, H_B^s=min q_{y-s}+f_y+V_y. Survival integral exact via product max thresholds; shift only prefix penalties since f aligns. For A_i−A_{i+1}, A same vs p shifted q before V, after. Given past and future, q_y−p_y nonincreasing by Monge. Aim exact telescoping supported tie 

KEY exact surgery avoid interpolation with fixed hybrid value at each column: for lag c choose Dijkstra prefix label partition by A/B; translate lower strip boundary arrivals downward 1, upper same, insert hole. Define U_i=E min(new arrival + independent suffix). U_0 shifted inputs, U_N=unshifted. Difference U_{i+1}−U_i realized in one column nea

Idea U_k for undirected after Dijkstra first k old vertices: starting seeds = exposed foremost boundary offers with actual prefix costs translated per last label, all terminal candidates reached included. Future in full strip independent, either remove translated finalized vertices (to match single label process exactly) or cap via common copies of

Alternative maintain old revealed weights shifted predictably; U_k = E min over *all boundary edge seeds* (incl novel and existing) plus unrestricted iid completion with revealed weights. Initial translated. Update removes v seeds and replaces via outgoing. Ignoring neighbors already finalized could induce changes even away from interface because n

At outward shift m≫log^C n, with high probability every relevant shifted original path has no overhang on translated opposing finalized label (via coarse uniform tests), gives U_k ≤ U by following translated winner suffix. For reverse, shortcut in opened gap implies nearby interface contact, may charge U_k drop to contact in original or *condit

Cleanest: continuum limiting semigroup (stationary long F and independent strips D, Monge). Lag c order. Cut dual profile p(y)=min(A_in(y),B_in(y)+c) split at interface z. At cut time s define exact U_s=E min_{y≤z,z≤y'}{p(y)+F_s(y−h),p(y')+F_s(y')}, h outward. Then U_0 shifted, limit after merger U. Difference per slab via exact independent t

Truncated offers at split z novel: U_s^h(c)=min_{y<z}A_s(y)+F_s(y−h), min_{y>z}B_s(y)+F_s(y)+c. Integrate changes wrt c. At h decreasing to 0 nearly crossing, disjoint arms. Influence from future proportional P(merge after s) via covariance of minima of separated groups, and vanishes on plateau A−B constant spanning all feasible exits (already 

U_s^h with split: independent A,B,F, difference c varying intervals monotone; local contact bound Dijkstra in future for integrated conditional distributions. A
… [2165 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:37:06</summary>

````text
<current_time_reminder>It is 2026-12-13 18:37:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:37:18*

````text
exec
await eval(load('k'))("sed -n '48,89p' ../martingale.md |cut -c1-380")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


Gap derivative ∂ E(Z−c)+ dominated E δ(Z−c) for all left cost groups via J. Seeking conditional convex order for F(y) shift given F_left differences. Enough nonnegativity test f(Fleft vector)*call(Z) all f≥0 via Dijkstra preserving left prices *for every event*. If rightmost A wins for given lag c, all earlier paths are outside B by order. Then group displacement prese

Joint CDF shift any left thresholds s_i, right t, Dijkstra bound gives ∂_h P(all X_i>s_i,X_B>t)=−∑ k_i(s,t) P(X_i=s_i,B=t,others>s). Need prove marked measure additive when restricting to left events. If coefficient at branch deterministic by ergodicity relax. 

At c with A winner, coupling preserves earlier A0 prices for all labels due planar order, except near D=c. Derivative order for comparison P(A wins, internal E in event) may determine R via Efron-Stein lag from both sides. A0 merges before A-B: near contact E unchanged. If after, A0 unchanged, only F_A suffers. 

Turn to micro shear approach. Aim tilt response via local jumps/permutations preserving product law and displacement across seams. Variational representation maximizing stationary +/- path environment. Need realize endpoint change v at quadratic cost via near-tie switches that translate the rest of field by ±1 preserving law (joint map swap paired outcomes), susceptibility. 

Tractable consequence if needed: Q³/n integrated in dual tilt p comparable Lebesgue length dt and n/Q³ integrated dt comparable dg'. Gives exact matching cubic annealed direction scale all laws without any shape. Via equal-mass adapted intervals W/n and δ=1/Q. For q<3 upper annealed, mean over supported normals. Explore using pressure smoothing and collision at cells near ti

Star inequality desired P(A(F,G),A(F,H))²≤C P(A)^3. Can we use measure-preserving swapping paths with two independent stars to get three disjoint pairs? A(F,G): F(z)+G(z)≥0 all z. Raw six field values may fail matching (two dominating F). Perhaps exploit opposite one-sided records separately, cyclic origin shifts preserve measure. 

04:40 BREAKTHROUGH shape-free exact 1/3 on dense uniformly positive-dimensional subsets of EVERY arc! Since dg' doubling and fully supported, on any dyadic interval I, keep density in fixed factor of mean on nested dyadic descendants by choosing denser child when low and vice versa. Quantitative Frostman lower with probabilities tilting log increments to mean zero (or sin zero 

IMPROVED binary split: choose each child by bisecting normalized (length + μ=dg' mass). Thus length fractions a,1−a, mass fractions 1−a,a, with a∈[c,1−c] from doubling. Log density increments exactly ±log((1−a)/a)≤M, uniform fair coin. Potential cos works cleanly. Moreover length*mass shrinks by a(1−a) at both child options. Frostman exponent ≥log2 / (−.5 lo

New note directions.tex: U all useful, every interval I length l, m=σ(I), θ=m/l, N_I=C/(l m²). For n≥N_I, Q³/n comparable effective inverse density w/σ(B), w=Q²/n,
… [4561 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:37:18</summary>

````text
<current_time_reminder>It is 2026-12-13 18:37:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:37:29*

````text
exec
await eval(load("ep"))("sed -n '1875,1918p;2304,2342p;2375,2408p;2578,2596p;2633,2652p' planar.tex")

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
 \Var[T_{n,t}]\asymp R(n,t)^2\asymp\Rbar(n,t)^2\,.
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

We prove the theorem in Section~\ref{q:natural}. In particular~$\Var[T_{n,t}]\asymp n^{2/3}$ at a slope exactly when~$\dd_t(u)\asymp u^2$ there. Indeed, to recover the second difference from the variance, put~$s=u/\dd_t(u)^2$. Then~$R(s,t)=u/\dd_t(u)$ and~\eqref{w:growth} allows us to round~$s$.

\begin{proposition}\label{w:cheap}
Fix~$C_*<\infty$. Along any sequence~$n\to\infty$, $|t|\le1$ with~$\Rbar(n,t)\le C_*R(n,t)$, there are a further subsequence, a fixed rational~$h>0$ and~$\eta>0$ such that
\begin{equation}\label{w:cheapbd}
 \PP\big(T_{\nearest{hn},t}<\nearest{hn}g(t)-\eta R(n,t)\big)\ge\eta\,.
\end{equation}
\end{proposition}

Sections~\ref{n:negative} and~\ref{z:zero} prove the proposition by contradiction. If a central crossing could never beat the time constant in the limit, all limiting costs would lie above one linear function. After subtracting it, long paths of small cost would require zero-cost crossings that join up in consecutive strips. We show that the zeros are either too sparse for this or so numerous as to violate Proposition~\ref{p:small}. Then we use cheap crossings to rule out slow growth of~$\Rbar$ over long ranges, which would be necessary if~$\Rbar/R$ were unbounded.

\subsection{Coordinates and centering}\label{w:coord}

It will be convenient to have estimates also at lengths where~$\Rbar/R$ may be large. Suppose
\begin{equation}\label{w:regime}
 R(n,t)\le Q\,,\qquad C_*^{-1}\Rbar(n,t)\le Q\le C_*\Rbar(n,t)\,.
\end{equation}
Use the symmetric choice
\begin{equation}\label{w:sec}
 n\dd_t(w/n)=Q\,,\qquad
 \widetilde p=\frac{g(t+w/n)-g(t-w/n)}{2w/n}\,,\qquad
 \widetilde\ell(v)=g(t)v_1+\widetilde p\,P(v)\,,
\end{equation}
where~$P(v)=v_2-tv_1$. As in~\eqref{u:wactual},
\section{Adjacent intervals of slopes}\label{d:sec}

We need to pass from a symmetric second difference to a one-sided estimate. The key is that even with a free endpoint a properly centered crossing cannot have negative mean.

\paragraph{Conventions for Parts III--V.}
Theorem~\ref{w:natural} extends to fixed bounded slopes. For~$1<|t|\le C_0$, reflect and interchange axes, taking length~$\neare
… [5394 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:37:30</summary>

````text
<current_time_reminder>It is 2026-12-13 18:37:30 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:37:45</summary>

**Developing quadratic shape proof**

</details>

*Tool call — 2026-12-13 18:37:46*

````text
exec
await eval(load("k"))("grep -n 'beta_-\\|alpha_-' ../../planar.tex | head -8; curl --max-time 6 -sSf https://mempool.space/api/blocks/tip/height; echo")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2373:There are~$1<\alpha_-\le \alpha_+<\infty$, $0<\beta_-\le\beta_+<1/2$ and~$u_0>0$ such that
2376: c(v/u)^{\alpha_-}\le \dd_t(v)/\dd_t(u)&\le C(v/u)^{\alpha_+}\qquad (0<u\le v\le u_0)\,,\label{d:power}\\
2377: c(s/r)^{\beta_-}\le Q_s/Q_r&\le C(s/r)^{\beta_+}\qquad(1\le r\le s)\,.\label{d:ratio}
2379:One can take~$\beta_-\ge1/10$.
2409:It is bounded by~$2r$ for~$|x|\le r$ by convexity and~\eqref{d:units}. For~$1\le r\le 10$, $|x|\ge10$, $|x|u_m/r\le u_0$, it is at least~$c|x|^{\alpha_-}$ by~\eqref{d:both}--\eqref{d:power}.
2414:Indeed cover the second points by~$O(D)$ squares. Extend at both ends by two units using Lemma~\ref{w:caps} at length~$2m$, allowing~$O(1)$ for changing to the tangent by~\eqref{w:bounds}. Anchor displacements are~$(r+4+O(1),x+O(1))$ with time between two and six. By~\eqref{w:pair} at parameter~$D^{1/10}$ we lose at most~$C D^{1/5}(1+\sqrt D)=o(a)$ from the anchor norm, outside probability~$C\exp(-D^{1/10})$ per pair. For~$m$ large the reduced norm is nonnegative, at least~$c D^{\alpha_-}$ if~$|x|\ge D$. For~$r=-1$ nonnegativity of weights gives~$(mg(t)-C(D+1)W_m)/Q_m\to\infty$.
2515: c B^{\alpha_-}Q_s\le E_s(B)&\le C B^{\alpha_+}Q_s\qquad(Bu_s\le u_0)\,,\label{g:power}\\
2556:outside probability~$C_a \exp(-v)$ per pair. For~$B>1$ take~$a$ small depending on~$\epsilon$ and use~\eqref{g:power} with~$\alpha_->1$ to bound this by~$\epsilon K+C_\epsilon v^{C_\epsilon} Q_s$, the latter term sufficient at~$B=1$. Sum with~$v=z+C_1\log(2+|i|+B)$, using~$2+|i|+B\le C H^{(s)}(x,y)$.
980010

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:37:46</summary>

````text
<current_time_reminder>It is 2026-12-13 18:37:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:37:56*

````text
exec
await eval(load("k"))("ls -lh alt/out/*.tex; date -u; cat alt/src/02.tex | head -15; sed -n '790,825p' ../../planar.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

-rw-r-----+ 1 scott scott 50K Dec 13 18:23 alt/out/boundary.tex
Sun Dec 13 18:37:56 UTC 2026
\section{The current is determined by the increments}\label{sec:current}

Let~$K_{s,t}(x,y)$ satisfy the assumptions of~\cite[Section~2]{L} through~(2.7). These are continuity on~$\{s<t\}$, space and time stationarity, independence on disjoint time intervals, composition by maximization, the geometric estimates and approximation by local increasing functions of independent variables. Write
\begin{equation*}
 K_t=K_{0,t}\,,\qquad \K_t^* f(x)=\inf_y\{f(y)-K_t(x,y)\}\,,\qquad f^\circ=f-f(0)\,.
\end{equation*}
Let~$B=\sqrt2 W$ be independent of~$K$ and put~$B_d(y)=B(y)+dy$.

\begin{maintheorem}\label{th:rigid}
Assume~$(\K_t^* B)^\circ\law B$ for every~$t>0$. There is a constant~$\tau>0$ such that
\begin{equation}\label{eq:current}
 (\K_t^* B_d)^\circ\law B_d\,,\qquad
 -\E[\K_t^* B_d(0)]=\tau t d^2/4\qquad(t>0,\ d\in\R)\,.
\end{equation}
Consequently~$K_{s,t}(x,y)\law\LL(x,\tau s;y,\tau t)$ jointly in all arguments.
 J(h)\le {}& \exp(C_{14} b h)
  +C\exp(-c_1 R/L^{C_3})\big(R^3+J(CR)\big)\\
 &+C\sum_{r\ge R\ {\rm dyadic}}\exp(-c_1 r)\big(r^3+J(Cr)\big)\,.
 \end{aligned}
\end{equation}
Set~$f(u)=\exp(D_0 u/(\log u)^a)$ with~$D_0>C_{14}+1$. Take~$\xi C_3<a/2$ so that~$L^{C_3}/(\log(CR))^a\to0$. Substituting~$f$ for~$J$ on the right makes the last two terms~$o(1)$. For fixed strip and offers~$\sup_{u\ge h_0}J(u)/f(u)$ is finite by~\eqref{c:apriori}. Dividing by~$f(h)$ and taking this supremum bounds it by one plus half itself for large fixed~$h_0$. Use monotonicity below~$h_0$.
\end{proof}

\section{How a second difference sets a scale}\label{u:scales}

Return to the balance in~\eqref{intro:units}. At length~$s$, shifting the endpoint by~$\pm w$ costs~$s\dd_t(w/s)$ on average in the norm. Theorem~\ref{c:stat} gives the scale~$\sqrt w$ for the random change. Neither estimate requires a tangent.

For real~$s\ge1$ define~$R(s,t)>0$ and, for fixed~$0<\rho<1/2$, its increasing majorant~$\Rbar(s,t)$ by
\begin{equation}\label{u:R}
 s\dd_t\left(\frac{R(s,t)^2}{s}\right)=R(s,t)\,,\qquad
 \Rbar(s,t)=\sup_{1\le m\le s}(s/m)^\rho R(m,t)\,.
\end{equation}
The majorant gives a power decrease at shorter lengths. Section~\ref{q:natural} will remove it. Recall~$T_{n,t}=T(0,(n,\nearest{nt}))$.

\begin{theorem}\label{u:upper}
Under~\eqref{U}, uniformly on every bounded interval of slopes, for integer~$n\ge1$ and~$x\ge1$,
\begin{equation}\label{u:tail}
 \PP\big(|T_{n,t}-n g(t)|> C x^2 \Rbar(n,t)\big)\le \exp(-x)\,.
\end{equation}
The constant may depend on the interval and~$\rho$.
\end{theorem}

\paragraph{Strategy.}
If the bound fails, take~$Q$ much larger than~$R(n,t)$ and choose~$w$ by~$n\dd_t(w/n)=Q$. Then~$w\ll Q^2$, so moving the starts has small integrated expense in these units. Smooth penalties at both ends turn the comparison into an identity between two derivatives. This forces the limiting penalized cost to be deterministic
… [385 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:37:56</summary>

````text
<current_time_reminder>It is 2026-12-13 18:37:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:38:10*

````text
exec
await eval(load("k"))("cat src/08.tex | sed '/^\\\\begin{figure}/,/^\\\\end{figure}/d'",3250)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Compactness and spatial localization}\label{sec:compact}

Continue to allow the slope~$\theta=\theta_n$ to vary. We use the units~$a,b$ in~\eqref{eq:units}. Both and their reciprocals are uniformly bounded. For a lattice site~$u$ put
\begin{equation*}
 x(u)=P_\theta(u)/(a n^{2/3})\,,\qquad s(u)=u_1/n\,.
\end{equation*}
In this section~$K^{(n)}$ denotes the field~\eqref{eq:Kn} in these coordinates. Denote by~$\widehat K^{(n)}$ the same normalized reward with the strip cost~$D$ replacing~$T$ for endpoints at least two columns apart. On any compact subset of~$\R^4_\uparrow$ the fields differ by~$o(1)$ in probability in supremum norm, by the strip comparison and a union bound over polynomially many pairs.

\subsection{Moving an endpoint}

\begin{lemma}\label{lem:tight}
The fields~$K^{(n)}$ are tight for local uniform convergence. Every limit satisfies~\eqref{eq:regular}.
\end{lemma}

\begin{proof}
Use a box~$|x|,|y|\le R$, $|s|,|t|\le T$, $t-s\ge\delta>0$, with~$R\ge1$. Constants below may depend on~$\delta,T$. Take~$n$ sufficiently large depending on the box, so the physical slopes are bounded. For every finite~$p\ge1$ the~$L^p$ norm at any point in the box is bounded by~$C_p(1+R)^2$. Indeed the point estimate controls the distance from the norm, and Taylor's formula bounds the norm minus the support by~$C R^2 n^{1/3}$.

We claim that moving the first endpoint from~$(x,s)$ to~$(x',s')$ changes the reward in~$L^p$ by at most
\begin{equation}\label{eq:move}
 C_p(1+R)^C\big(|x-x'|^{1/2}+|s-s'|^{1/3}\big)\,.
\end{equation}
The power of~$1+R$ is independent of~$p$. Start with distinct lattice sites~$u,u'$ and common destination~$v$. Set
\begin{equation*}
 l=\max\{2,|u_1-u'_1|,\lceil |P_\theta(u-u')|^{3/2}\rceil\}\,.
\end{equation*}
If the horizontal distance to~$v$ from the earlier site is at most~$4l$, then~$l\ge\delta n/4$ and the point estimate suffices. Otherwise take a column~$3l$ beyond the earlier site. The distances to it from the two starts are between~$2l$ and~$3l$.

Cut a geodesic from each start to~$v$ at its first hit of this column. The chord slopes differ from~$\theta$ by at most~$C R n^{-1/3}$. Use the path bound in Section~\ref{sec:precise} at the actual chord slopes. For~$z\ge1$, outside probability~$C\exp(-c z^\omega)$, the transverse displacements from \emph{either} start to \emph{either} hit are bounded by
\begin{equation}\label{eq:hit}
 C(R+z)l^{2/3}\,.
\end{equation}
Here we used~$l\le C_T n$ and~$|P_\theta(u-u')|\le l^{2/3}$.

Join the other start to each hit and then follow the old suffix. The support terms add exactly. It remains to bound four costs from the starts to the hits after subtraction of their supports. If~\eqref{eq:hit} is at most~$u_* l$, apply~\eqref{eq:window} at scale~$l$ with the reference line through the earlier start. The errors are bounded by~$C(1+R+z)^C l^{1/3}$ with stretched exponential error probability in~$z$. Otherwise~$l\le C(R+z)^3$. There are a
… [7855 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:38:10</summary>

````text
<current_time_reminder>It is 2026-12-13 18:38:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:38:18*

````text
exec
await eval(load("k"))("curl -sSf --max-time 5 https://mempool.space/api/blocks/tip/height; echo; sed -n '109,126p;2498,2549p' ../../planar.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

980010
\section{Introduction}\label{intro}

Give the unoriented nearest-neighbor edges of~$\Z^2$ independent, identically distributed nonnegative weights~$\tau_e$ of law~$\nu$. Write~$T(x,y)$ for the infimum of the sums of the weights along paths from~$x$ to~$y$. Subadditivity gives the time constant
\begin{equation*}
 \mu(z)=\lim_{k\to\infty}\frac{\E[T(0,kz)]}{k}\qquad(z\in\Z^2)\,.
\end{equation*}
Extend~$\mu$ to~$\R^2$ by homogeneity and continuity. Its unit ball is the \emph{limit shape}.

Let~$\Tmin=\inf\supp\nu$. Write~$p_c=1/2$ and~$\vec p_c$ for the critical probabilities of ordinary and oriented bond percolation on~$\Z^2$, respectively. The oriented steps are the two coordinate vectors~$e_1,e_2$. We assume
\begin{equation}\label{U}\tag{U}
 \E[\exp(b\tau_e)]<\infty\ \text{for some }b>0\,,
 \qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\Tmin=0\,,\\
  \nu(\{\Tmin\})<\vec p_c &\text{if }\Tmin>0\,.
 \end{cases}
\end{equation}
We call the condition on the atom at~$\Tmin$ \emph{usefulness}. We write~$|z|$ for the Euclidean norm and~$\asymp$ for two inequalities up to positive constant factors.

Fix a bounded slope interval. Even on a much longer path, the first~$s$ columns have transverse and cost scales~$W_s,Q_s$. We use this to bound the effect of moving the start by~$w$ sites by~$C_l\sqrt w$ in every~$L^l$.

\subsection{Uniform comparison with the norm}

Set
\begin{equation}\label{g:shape}
 K(l,y)=l e_t(y/l)\,,\qquad E_s(B)=s\dd_t(Bu_s)\qquad(l>0,\ B\ge1)\,.
\end{equation}
Thus~$K(l,y)$ is the reduced norm for time~$l$ and transverse displacement~$y$. In Part~V we distinguish it from the random layer costs~$K^{(i)}$. We record three deterministic consequences of Corollary~\ref{d:scale}.

By~\eqref{w:growth}, $u_{s'}\le u_s$ and~$\dd_t(u_{s'})/\dd_t(u_s)\le1/\sqrt2$ for~$s'\ge2s$. The derivative of~$\dd_t$ on~$[0,u_s]$ is bounded by~$\dd_t(2u_s)/u_s\le C\dd_t(u_s)/u_s$. Hence for some~$\rho_1<1$ and large~$s$,
\begin{equation}\label{g:shrink}
 u_{s'}/u_s\le\rho_1\quad (s'\ge2s)\,.
\end{equation}
Also
\begin{align}
 c B^{\alpha_-}Q_s\le E_s(B)&\le C B^{\alpha_+}Q_s\qquad(Bu_s\le u_0)\,,\label{g:power}\\
 0\le K(s,y)&\le C(1+|y|/W_s)^{\alpha_+}Q_s\qquad(y\in\R)\,.\label{g:upper}
\end{align}
For~$|y|/s>u_0$ use~$K(s,y)\le C|y|$ and~$Q_s\le C u_s^{1-\alpha_+}$ by~\eqref{d:power} and~$\dd_t(u_s)=u_s/Q_s$. Finally let~$s/2\le l\le5s$, $|y|\le C_0 B W_s$ with~$B u_s$ small depending on~$C_0$. Changing~$l,y$ by at most~$a s,a B W_s$, respectively, $0<a<1/10$, changes~$K(l,y)$ by at most
\begin{equation}\label{g:lip}
 C_{C_0}a E_s(B)\,.
\end{equation}
Indeed on the enlarged slope interval~$|e_t'|$ is bounded by~$C_{C_0}\dd_t(B u_s)/(B u_s)$, by the secant estimate just used and~\eqref{d:both}--\eqref{d:power}.

A uniform stretched exponential tail means~$\PP(Z>v)\le C\exp(-c v^\omega)$ for~$v\ge1$ and fixed~$C,c,\omega>0$. We may decrease~$\omega$ at different uses. Write~$D(a,b)$ for the strip cost b
… [1459 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:38:18</summary>

````text
<current_time_reminder>It is 2026-12-13 18:38:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:38:22*

````text
exec
await eval(load("k"))("sed -n '145,169p' ../../planar.tex; grep -n 'd_t(u).*:=' ../../planar.tex | head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\clearpage
\markboth{1\enspace Introduction}{}

\subsection{The shape and the size of the fluctuations}

Why should the exponent governing a random distance say anything about the smoothness of a deterministic curve? Put~$g(t)=\mu(1,t)$ for~$t\in\R$. Consider three destinations on the same vertical line. Start with~$(n,nt)$ and move the endpoint up or down by~$w$. The average increase in the time constant is
\begin{equation}\label{intro:second}
 n\dd_t(w/n)\,,\qquad \dd_t(u)=\tfrac12\big(g(t+u)+g(t-u)\big)-g(t)\,.
\end{equation}
The average removes the linear cost of changing direction. The remaining quantity is nonnegative by convexity. It makes sense even on a flat segment or at a corner (Figure~\ref{fig:chord}).

\begin{figure}[htb]
\centering
\begin{tikzpicture}[x=1cm,y=1cm,font=\small]
 \begin{scope}
  \draw[thin,guide] (0,-.36)--(0,2.77) (4.38,-.36)--(4.38,2.77);
  \fill[window!70] (0,1)--(4.38,2.49)--(4.38,-.03)--cycle;
  \draw[pathA] (4.38,2.49)--(0,1)--(4.38,-.03);
  \draw[pathB] (0,1)--(4.38,1.23);
  \node[markpoint] at (0,1) {};
  \node[left] at (0,1) {$0$};
  \foreach \y/\textlabel in {2.49/{nt+w},1.23/{nt},-.03/{nt-w}}{
    \node[markpoint] at (4.38,\y) {};
    \node[right] at (4.46,\y) {$\textlabel$};}
  \draw[guide,thin,<->,>=Stealth] (0,-.57)--(4.38,-.57);

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:38:22</summary>

````text
<current_time_reminder>It is 2026-12-13 18:38:22 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:38:40</summary>

**Refining zero-variance exclusion**

**Checking uniform comparability**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:38:54</summary>

**Estimating lattice-scale error**

**Building Brownian interpolation**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:39:03</summary>

**Refining residual estimates**

</details>

*Tool call — 2026-12-13 18:39:04*

````text
exec
await eval(load("k"))("curl -sSf --max-time 5 https://mempool.space/api/blocks/tip/height;echo;sed -n '3162,3185p;3326,3349p' ../../planar.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

980010
\subsection{The cost of imposing cuts}\label{h:cuts}

Write~$N_*=4 n^{1.01}$ and allow as many consecutive layers as needed. For fixed sites on two cuts let~$S(x,y)$ be their minimum reduced cost in the layers with tangent at~$t$. Use the common field for layered, ordinary strip and free costs.

\begin{lemma}\label{h:repair}
For two cuts at distance~$s\le16 N_*$ and a pair of sites~$x,y$ of absolute chord slope at most two,
\begin{equation}\label{h:pinned}
 0\le S(x,y)+\ell_t(y-x)-T(x,y)\le C(s/L)L^{1/64}
\end{equation}
except with probability~$C\exp(-c n^\omega)$. At length~$N$ as in~\eqref{h:long}, for every fixed~$B>0$, $1\le r<\infty$,
\begin{equation}\label{h:join}
 \left\|\max_{|y|\le n^B}|F(y)-F_{N,q}(y)|\right\|_{L^r}
       \le C_{B,r} m L^{1/64}\le C_{B,r} n^{1/12}\,.
\end{equation}
\end{lemma}

\begin{proof}
Cut a free geodesic at first hits of the successive intermediate columns. Except with stretched exponentially small probability its length is at most~$Cs$ and all free distances in the resulting ball differ from their norms by at most~$C s^{3/4}$, by~\eqref{b:length},~\eqref{b:pres} and Proposition~\ref{b:ordinary}. The factor~$16$ allows for the enlarged intervals of Section~\ref{l:sec}, with~$(16N_*)^{3/4}=o(L)$. Subtract the support for the whole chord. Using a piece and both complementary parts, each piece's norm exceeds the support by at most~$C's^{3/4}=o(L)$. Thus each has absolute slope at most three by strict convexity. Apply Lemma~\ref{g:strip} with allowance~$L^{1/64}$ over polynomially many endpoints. Concatenate and use projection for the reverse bound.

For~\eqref{h:join} cut a minimizing ordinary path in the ball of radius~$CN$ given by Proposition~\ref{g:root} and its proof. Subtract~$\psi(q)z_1+q z_2$. Testing the rounded endpoint of slope~$t_q$ gives total cost at most~$C N^{3/4}$ after subtraction by Proposition~\ref{b:ordinary} and Lemma~\ref{g:strip}. Repeat the argument over polynomially many starts. On exceptions use~\eqref{h:layer} and its moment bounds. Finally~$m L^{1/64}\le C n^{1/20+\zeta_*+19/1280}$.
\end{proof}

\subsection{Exchanging distance for Gaussian variance}\label{h:exchange}

\subsection{A common Brownian comparison}

\begin{proposition}\label{j:BM}
Assume Theorem~\ref{h:response}. For some~$\chi>0$ and all sufficiently large~$n$, uniformly in~$|t|,|x|\le1$, we have
\begin{equation}\label{j:compare}
 \left|\mathcal H_n(x)-J(x,\sqrt{2\Gamma}\,\Bw)\right|\le C n^{-\chi}\,.
\end{equation}
Moreover~$0<c\le\Gamma\le C$ uniformly in~$n,t$.
\end{proposition}

\begin{proof}
Use~\eqref{j:match}. For either process restrict to~$|Y|\le R=(\log n)^D$ with expected error~$O(n^{-1})$ by~\eqref{j:out} for~$D$ large. Recall the upper bound on~$\Gamma$ in Lemma~\ref{h:kappa}.

Round each~$WY$ down to the grid of spacing~$\lceil n^{-\beta/2}W\rceil$ based at zero. At each occupied point keep the least price~$\mathcal K(Y)-xY$ among the assigned sites. Only t
… [1002 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:39:04</summary>

````text
<current_time_reminder>It is 2026-12-13 18:39:04 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:39:09 UTC

The volatility step works. On a fine spatial grid, I can replace short increments by costs in disjoint tubes, making distant squared increments independent up to a controlled error. The sum of squares concentrates. Together with the mean-increment test, that forces Brownian motion. I’m now checking whether the same argument works before assuming the one-third scale.

*Tool call — 2026-12-13 18:39:19*

````text
exec
await eval(load("k"))("ls -1 alt/src;grep -nE '\\\\label\\{(d:mean|d:ratio|g:rootinc|u:timeR|d:scale|d:both|d:power|g:strip|g:cost|g:rough|g:root|w:natural|u:upper|s:orient|s:strict|s:strip|d:doubling)\\}' ../../planar.tex;grep -nE 'label\\{(u:timeR|d:mean|d:ratio|d:scale|g:rootinc|g:flat|d:amp|d:both|d:power|g:strip|g:cost|g:rough|g:root|w:natural|u:upper|s:orient|s:strict|s:strip|d:doubling|h:response|h:constant|h:join|h:repair)' ../book/**/planar.aux | head -40; curl --max-time 6 -sSf https://mempool.space/api/blocks/tip/height;echo")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

00.tex
01.tex
02.tex
03.tex
04.tex
05.tex
06.tex
07.tex
08.tex
09.tex
809:\begin{theorem}\label{u:upper}
833: R_A(s,t)\le R_A(r s,t)&\le\sqrt r\,R_A(s,t)\,,\label{u:timeR}\\
1314:\section{The direction of a path at a contact}\label{s:orient}
1351:\begin{lemma}\label{s:strip}
1879:\begin{theorem}\label{w:natural}
2325:\begin{theorem}\label{d:doubling}
2372:\begin{corollary}\label{d:scale}
2375: e_t(\pm u)&\asymp \dd_t(u)\asymp u\,\varsigma([t-u,t+u])\qquad (0<u\le u_0)\,,\label{d:both}\\
2376: c(v/u)^{\alpha_-}\le \dd_t(v)/\dd_t(u)&\le C(v/u)^{\alpha_+}\qquad (0<u\le v\le u_0)\,,\label{d:power}\\
2377: c(s/r)^{\beta_-}\le Q_s/Q_r&\le C(s/r)^{\beta_+}\qquad(1\le r\le s)\,.\label{d:ratio}
2473:\begin{equation}\label{d:mean}
2526:\begin{lemma}\label{g:strip}
2539:\begin{lemma}\label{g:cost}
2582:\begin{proposition}\label{g:root}
2637:\begin{theorem}\label{g:rough}
2639:\begin{equation}\label{g:rootinc}
162:\newlabel{u:upper}{{6.1}{19}{}{proposition.108}{}}
170:\newlabel{u:timeR}{{6.5}{19}{}{equation.115}{}}
259:\newlabel{s:orient}{{10}{30}{The direction of a path at a contact}{section.187}{}}
266:\newlabel{s:strip}{{10.1}{31}{}{proposition.195}{}}
267:\newlabel{s:stripbd}{{10.5}{31}{}{equation.196}{}}
276:\newlabel{s:orientlem}{{10.2}{32}{}{proposition.205}{}}
350:\newlabel{w:natural}{{14.1}{43}{}{proposition.266}{}}
429:\newlabel{d:doubling}{{18.1}{53}{}{proposition.327}{}}
433:\newlabel{d:mean0}{{18.5}{54}{}{equation.331}{}}
434:\newlabel{d:scale}{{18.3}{54}{}{proposition.332}{}}
435:\newlabel{d:both}{{18.6}{54}{}{equation.333}{}}
436:\newlabel{d:power}{{18.7}{54}{}{equation.334}{}}
437:\newlabel{d:ratio}{{18.8}{54}{}{equation.335}{}}
441:\newlabel{d:amp}{{18.9}{55}{}{equation.338}{}}
450:\newlabel{d:mean}{{18.13}{57}{}{equation.346}{}}
459:\newlabel{g:strip}{{19.1}{58}{}{proposition.354}{}}
461:\newlabel{g:cost}{{19.2}{58}{}{proposition.356}{}}
468:\newlabel{g:root}{{19.3}{59}{}{proposition.363}{}}
470:\newlabel{g:flat}{{19.13}{59}{}{equation.365}{}}
475:\newlabel{g:rough}{{19.4}{61}{}{proposition.368}{}}
476:\newlabel{g:rootinc}{{19.15}{61}{}{equation.369}{}}
544:\newlabel{h:response}{{22.1}{72}{Response}{proposition.428}{}}
549:\newlabel{h:constant}{{22.11}{72}{The comparison}{equation.432}{}}
552:\newlabel{h:repair}{{22.2}{73}{}{proposition.434}{}}
554:\newlabel{h:join}{{22.13}{73}{}{equation.436}{}}
980010

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:39:19</summary>

````text
<current_time_reminder>It is 2026-12-13 18:39:19 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:39:54</summary>

**Proving uniform m'' positivity**

</details>

*Tool call — 2026-12-13 18:39:56*

````text
exec
await eval(load("k"))("ls -1 alt/src;grep -nE '\\\\newlabel\\{(lem:local|lem:split|th:identify|eq:high|eq:low|eq:regular|eq:local|eq:approx|eq:invariant|eq:current|eq:envelope|eq:mart|lem:tube|lem:tight|lem:parabola|prop:order|lem:pass|th:rigid|eq:opp|eq:add|eq:growth|lem:strip|eq:tv|eq:L1|eq:invar)\\}' alt/out/boundary.aux out/landscape.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

00.tex
01.tex
02.tex
03.tex
04.tex
05.tex
06.tex
07.tex
08.tex
09.tex
alt/out/boundary.aux:41:\newlabel{th:rigid}{{B}{2}{}{maintheorem.12}{}}
alt/out/boundary.aux:42:\newlabel{eq:current}{{2.1}{2}{}{equation.13}{}}
alt/out/boundary.aux:43:\newlabel{eq:opp}{{2.2}{2}{The current is determined by the increments}{equation.14}{}}
alt/out/boundary.aux:48:\newlabel{eq:add}{{2.3}{3}{The current is determined by the increments}{equation.15}{}}
alt/out/boundary.aux:49:\newlabel{eq:growth}{{2.4}{3}{The current is determined by the increments}{equation.16}{}}
alt/out/boundary.aux:58:\newlabel{lem:strip}{{3.1}{4}{}{proposition.21}{}}
alt/out/boundary.aux:83:\newlabel{prop:order}{{4.1}{8}{}{proposition.36}{}}
alt/out/boundary.aux:84:\newlabel{eq:tv}{{4.1}{8}{}{equation.37}{}}
alt/out/boundary.aux:85:\newlabel{eq:L1}{{4.2}{8}{}{equation.38}{}}
alt/out/boundary.aux:95:\newlabel{lem:pass}{{5.1}{10}{}{proposition.44}{}}
alt/out/boundary.aux:107:\newlabel{eq:invar}{{5.5}{11}{From one profile to the whole field}{equation.49}{}}
out/landscape.aux:46:\newlabel{eq:high}{{2.3}{3}{Geometry}{equation.17}{}}
out/landscape.aux:47:\newlabel{eq:low}{{2.4}{3}{Geometry}{equation.18}{}}
out/landscape.aux:48:\newlabel{eq:regular}{{2.5}{3}{Geometry}{equation.19}{}}
out/landscape.aux:50:\newlabel{eq:local}{{2.6}{3}{Local dependence}{equation.21}{}}
out/landscape.aux:53:\newlabel{eq:approx}{{2.7}{4}{Local dependence}{equation.22}{}}
out/landscape.aux:55:\newlabel{eq:invariant}{{2.8}{4}{Brownian boundary data}{equation.24}{}}
out/landscape.aux:56:\newlabel{eq:current}{{2.9}{4}{Brownian boundary data}{equation.25}{}}
out/landscape.aux:57:\newlabel{th:identify}{{B}{4}{Identification}{maintheorem.26}{}}
out/landscape.aux:61:\newlabel{eq:envelope}{{2.11}{4}{Two consequences of the geometry}{equation.29}{}}
out/landscape.aux:72:\newlabel{lem:local}{{3.2}{5}{}{proposition.39}{}}
out/landscape.aux:76:\newlabel{lem:split}{{3.3}{6}{}{proposition.43}{}}
out/landscape.aux:84:\newlabel{eq:mart}{{3.9}{8}{The cubic factor}{equation.48}{}}
out/landscape.aux:197:\newlabel{lem:tight}{{8.1}{21}{}{proposition.120}{}}
out/landscape.aux:201:\newlabel{lem:parabola}{{8.2}{22}{}{proposition.124}{}}
out/landscape.aux:207:\newlabel{lem:tube}{{8.3}{23}{}{proposition.128}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:39:56</summary>

````text
<current_time_reminder>It is 2026-12-13 18:39:56 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:40:14</summary>

**Expanding mixed cumulants**

</details>

*Tool call — 2026-12-13 18:40:15*

````text
exec
await eval(load("k"))("curl -sSf --max-time 6 https://blockstream.info/api/blocks/tip/height;echo;date -u; ls -1 ../../timestamps/ |tail -6")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:

980010
Sun Dec 13 18:40:16 UTC 2026
20261213T144830Z-growth-v3
20261213T144830Z-growth-v3.zip
20261213T145302Z-planar-v3
20261213T145302Z-planar-v3.zip
20261213T175129Z-landscape-v1
20261213T182331Z-boundary-v1

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:40:16</summary>

````text
<current_time_reminder>It is 2026-12-13 18:40:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:40:25*

````text
exec
await eval(load("k"))("ls -1 alt/src;grep -n 'h:crude' ../../planar.tex |head -5;date -u")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

00.tex
01.tex
02.tex
03.tex
04.tex
05.tex
06.tex
07.tex
08.tex
09.tex
3153:\begin{equation}\label{h:crude}
3160:For normalized data the absolute integral over~$|c|>n^4/2$ in~\eqref{h:resp} is bounded by~$C_D n^{-D}$ for any fixed~$D>0$, by~\eqref{h:crude}.
3597:For~$|b|\le n^4$ the terms have polynomially bounded moments, uniformly in the prices. Test a prescribed path from a price-zero start, with continuations for either shift. Below, drop the class constraint on the shift and minimize over both choices. Translate the future for each as above and apply~\eqref{h:crude}. The conditional law gives the same bounds for~\eqref{i:minus}.
Sun Dec 13 18:40:25 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:40:25</summary>

````text
<current_time_reminder>It is 2026-12-13 18:40:25 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:40:38</summary>

**Deriving Brownian lattice coefficients**

</details>

*Tool call — 2026-12-13 18:40:38*

````text
exec
await eval(load("k"))("curl -sSf --max-time 7 https://mempool.space/api/blocks/tip/height;echo;sed -n '3260,3325p' ../../planar.tex",2400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

980011
           \big\{\mathcal K(Y)-xY+B(Y)\big\}\Big]\,,\qquad 1\le R\le\infty\,,\label{j:value}\\
 \mathcal H_n(x)&=\frac nQ\left(\psi(p)-\psi(p+x/Q)-\frac{t x}{Q}\right)\,.\label{j:dual}
\end{align}
Write~$J(x,B)=J_\infty(x,B)$. The function~$\mathcal H_n$ is convex, with value and derivative zero at zero. We use both the deterministic length~$N$ and the length averaged uniformly over~\eqref{h:long}. For the process
\begin{equation}\label{j:profile}
 B_q(Y)=Q^{-1}\big(F_{N,q}(WY)-F_{N,q}(0)\big)
\end{equation}
use an independent strip, interpolating linearly between heights.

\begin{lemma}\label{j:loc}
Let~$B=B_q$ or~$B=\sigma\Bw$ for~$0\le\sigma\le C_*$, or more generally let~$B(0)=0$ and assume the tail bound in~\eqref{g:holder} with fixed constants. Write~$V(Y)=\mathcal K(Y)-xY+B(Y)$ and~$V_R=\min_{\mathcal G_W\cap[-R,R]} V$. Uniformly for~$|x|\le2$, large~$n$, $1\le R<\infty$ and~$1\le r<\infty$,
\begin{align}
 \|\mathcal K(0)\|_{L^r}+\|V_R\|_{L^r}&\le C_r\,,\label{j:bound}\\
 \|V_R-V_\infty\|_{L^r}
 +\PP\big(\text{some minimizer lies outside }[-R,R]\big)
 &\le C_r \exp(-c_r R^\omega)\,.\label{j:out}
\end{align}
\end{lemma}

\begin{proof}
By~\eqref{g:compact} the central cost has a uniform stretched exponential tail. By~\eqref{g:below}, for all~$Y$ simultaneously,
\begin{equation*}
 \mathcal K(Y)\ge \frac1{2Q}K(n,WY+\nearest{nt}-nt)
       -C(Z+\log(2+|Y|))^C
\end{equation*}
where~$Z$ also has such a tail. For~$D\le|Y|\le2D$ with~$D$ large, the first term is at least~$c D\min\{D^{\alpha_--1},Q\}$. This follows from~\eqref{d:both}--\eqref{d:power} when~$D u_n\le u_0/3$ and from strict convexity, giving~$K\ge c D W$, otherwise. Thus the first term exceeds~$8D$ for large~$D,n$. The supremum of~$|B|/\sqrt D$ on this annulus has a uniform stretched exponential tail. Outside probability~$C\exp(-c D^\omega)$ we have~$\mathcal K(0)<2D$ and the two errors from~$Z$ and~$B$ total less than~$2D$. Even after subtracting~$xY$, the infimum of~$V$ there exceeds~$2D$. Its negative part has~$L^{2r}$ norm at most~$C_r(1+D)$ by dropping the shape term. Sum over dyadic annuli, using Cauchy--Schwarz on the exceptions and the same bounds on the central region. This gives existence and~\eqref{j:bound}--\eqref{j:out}.
\end{proof}

\subsection{The cost at one joining column}

Put~$m_s(q)=\E[F_{s,q}(0)]$ at deterministic lengths. By~\eqref{g:flat},
\begin{equation}\label{j:mean}
 |m_s(q)-s \psi(q)|\le C Q_s(t_q)\,.
\end{equation}

\begin{lemma}\label{j:join}
For a length~$n$ strip followed by an independent length~$N$ strip, put
\begin{equation*}
 V_N^*=\min_{z\in\Z}\big\{D_n(0,z)-q z+F_{N,q}(z)\big\}\,.
\end{equation*}
At every such deterministic~$N$,
\begin{equation}\label{j:single}
 m_{n+N}(q)\le \E[V_N^*]\le m_{n+N}(q)+ C n^{1/16}\,.
\end{equation}
\end{lemma}

\begin{proof}
The full strip permits additional paths. Cut an ordinary minimizer of tilt~$q$ at its first hit of column~$n$. By Proposition~\ref{g:root} t
… [1291 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:40:38</summary>

````text
<current_time_reminder>It is 2026-12-13 18:40:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:40:42*

````text
exec
await eval(load("otscheck"))(load("otslandscape1"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"b07d37","wall_time_seconds":1.001335733,"session_id":60130,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:40:43</summary>

````text
<current_time_reminder>It is 2026-12-13 18:40:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:40:43</summary>

````text
<command_sessions>running 60130</command_sessions>
````

</details>

*Tool call — 2026-12-13 18:40:46*

````text
exec
text(await tools.write_stdin({session_id:60130,chars:'',yield_time_ms:6500,max_output_tokens:600}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"bb1104","wall_time_seconds":0.000008296,"exit_code":0,"original_token_count":241,"output":"Calendar https://alice.btc.calendar.opentimestamps.org: Not found\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 6be1b75ed144a4a254c8ee9608c598b291b92a395357a8bbca25908ef936a417; waiting for 6 confirmations\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T18:40:44+00:00\",\n \"manifest_sha256\": \"f49141c8b44f18f9e9b19f68bb0606612bd4305867a114a3d8038b1561de1ba1\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:40:46</summary>

````text
<current_time_reminder>It is 2026-12-13 18:40:46 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:40:46</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 18:40:50*

````text
exec
await eval(load("ep"))("cat timestamps/*175129*/upgrade.txt; curl -sSf --max-time 7 https://mempool.space/api/tx/6be1b75ed144a4a254c8ee9608c598b291b92a395357a8bbca25908ef936a417/status;echo; ls -1 checks | grep -E 'ots|timestamp|registry|stamp'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Calendar https://alice.btc.calendar.opentimestamps.org: Not found
Calendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 6be1b75ed144a4a254c8ee9608c598b291b92a395357a8bbca25908ef936a417; waiting for 6 confirmations
Calendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain
Calendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain
Failed! Timestamp not complete
{"confirmed":true,"block_height":980007,"block_hash":"000000000000000000003f8306455c1754f089236ea1edf202e02a73475245fc","block_time":1797184977}
ots-cache
ots-env
ots-install.log
registry.py
stamps.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:40:50</summary>

````text
<current_time_reminder>It is 2026-12-13 18:40:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:41:01*

````text
exec
await eval(load("k"))("ls -1 alt/freeze/v1;ls -1 ../ | grep -Ei 'ots|timestamp|freeze|registry|stamp' ; grep -n 'h:response\\|h:gauss\\|j:BM' ../../planar.tex |grep '3[34][0-9][0-9]:'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

SHA256SUMS
boundary.pdf
boundary.tex
epoch
ots-cache
ots-env
ots-install.log
registry.py
stamps.md
3328:\begin{proposition}\label{j:BM}
3329:Assume Theorem~\ref{h:response}. For some~$\chi>0$ and all sufficiently large~$n$, uniformly in~$|t|,|x|\le1$, we have
3339:Round each~$WY$ down to the grid of spacing~$\lceil n^{-\beta/2}W\rceil$ based at zero. At each occupied point keep the least price~$\mathcal K(Y)-xY$ among the assigned sites. Only the profile evaluation moves, with expected error at most~$C(1+R)^{1/4}n^{-\beta/8}$ by~\eqref{g:holder}. There are at most~$n^\beta$ occupied points with spacing at least~$s_*$. Condition on prices and~$N$, multiply prices by~$Q$ and apply Proposition~\ref{h:gauss}. Brownian scaling gives the approximation since~$\Gamma$ is common over~$N,q$.
3394:\begin{proof}[Proof of Theorem~\ref{th:main} given Theorem~\ref{h:response}]
3400:This is positive by strict concavity. By Propositions~\ref{j:BM} and~\ref{j:CM} we have~\eqref{j:curv} and
3445:\paragraph{Inputs to Part V.} We prove Theorem~\ref{h:response} with the variable scales~$Q_s,W_s$ of Parts II and III. We do not use~\eqref{main:shape} or~\eqref{j:third}.
3456:All estimates are uniform for the data of Theorem~\ref{h:response} with these fixed exponents. We write \emph{polylogarithmic} for bounds of the form~$C(\log n)^C$. When only this property matters we use~$\mathcal L_n$ for such a factor, which can increase between uses.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:41:01</summary>

````text
<current_time_reminder>It is 2026-12-13 18:41:01 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:41:24</summary>

**Constructing uniform grid**

</details>

*Tool call — 2026-12-13 18:41:24*

````text
exec
await eval(load("k"))("curl -sSf --max-time 6 https://blockstream.info/api/blocks/tip/height;echo;date -u; sed -n '3392,3445p' ../../planar.tex",1500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:

980011
Sun Dec 13 18:41:25 UTC 2026
\subsection{Comparison on successive tilt intervals}\label{j:iterate}

\begin{proof}[Proof of Theorem~\ref{th:main} given Theorem~\ref{h:response}]
For~$p=g'(t)$, $|t|\le1$ and small~$\lambda>0$, set
\begin{equation*}
 a_\lambda(p)=
 \frac{2\psi(p)-\psi(p-\lambda)-\psi(p+\lambda)}{\lambda^2}\,.
\end{equation*}
This is positive by strict concavity. By Propositions~\ref{j:BM} and~\ref{j:CM} we have~\eqref{j:curv} and
\begin{equation}\label{j:error}
 \sup_{|x|\le1}|\mathcal H_n(x)-J(x)|\le\epsilon_n=C n^{-\chi}\,.
\end{equation}
For~$0<u<1/8$ with~$u/\lambda$ large, choose the least~$n=k^{20}$ with~$Q_n\ge u/\lambda$. Then
\begin{equation*}
 u\le w:=Q_n\lambda\le2u\,,\qquad n\ge c_1 (u/\lambda)^2
\end{equation*}
by~\eqref{w:growth} applied also to consecutive twentieth powers. Keep this length fixed for~$1\le r\le2$. The linear term in~\eqref{j:dual} drops out of the second difference. Since~$rw/Q=r\lambda$, we obtain from~\eqref{j:error} and Taylor's formula
\begin{align}
 \frac{n}{Q^3}\,a_{r\lambda}(p)
 &=\frac{\mathcal H_n(-r w)+\mathcal H_n(r w)-2\mathcal H_n(0)}{(r w)^2}\nonumber\\
 &=J''(0)+O(u+\epsilon_n u^{-2})\,.\label{j:dyadic}
\end{align}
The important point is that the two scales use the \emph{same} second derivative and normalization. By the positive lower bound in~\eqref{j:curv}, whenever the error is small enough,
\begin{equation}\label{j:log}
 \left|\log\frac{a_{r\lambda}(p)}{a_\lambda(p)}\right|
       \le C(u+\epsilon_n u^{-2})\qquad(1\le r\le2)\,.
\end{equation}
Take~$b_0=\min(1/4,\chi/4)$ and~$u=\lambda^{b_0}$. Then~\eqref{j:log} is bounded by~$C\lambda^{b_0}$ since~$n\ge c_1(u/\lambda)^2$.

By compactness~$a_\lambda$ is bounded above and away from zero on a fixed sufficiently small range~$\lambda_0/2\le\lambda\le\lambda_0$. Sum~\eqref{j:log} along doublings including the final factor in~$[1,2]$. This bounds the logarithms and makes them uniformly Cauchy as the scale decreases. Thus
\begin{equation*}
 |a_\lambda(p)-a_0(p)|\le C\lambda^{b_0}\,,\qquad
 0<c_2\le a_0(p)\le C\,.
\end{equation*}
The map~$p\mapsto a_\lambda(p)$ has Lipschitz constant at most~$C\lambda^{-2}$ since~$\psi'$ is bounded on the larger chart. Balancing the two errors with~$\lambda=|p-p'|^{1/(2+b_0)}$ proves that~$a_0$ is H\"older continuous of exponent~$\gamma=b_0/(2+b_0)$.

Transfer the second differences to smooth compactly supported tests in the interior to obtain~$-\psi''=a_0$ in distributions. Integrating gives the classical identity with one-sided derivatives at the endpoints. Since~$-\psi'=(g')^{-1}$ and~$a_0$ is bounded above and away from zero, inversion gives
\begin{equation}\label{main:shape}
 g''(t)=\frac{1}{a_0(g'(t))}\,,\qquad 0<c\le g''(t)\le C\quad (|t|\le 1)\,.
\end{equation}
In particular~$g'$ is Lipschitz, so~$g''$ is H\"older continuous of exponent~$\gamma$. At~$t=1$ the charts agree to second order since~$g(t)=t g(1/t)$ gives~$g''(t)=t^{-3}g''(1/t)$ for~$t>
… [917 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:41:25</summary>

````text
<current_time_reminder>It is 2026-12-13 18:41:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:41:28*

````text
exec
await eval(load("otscheck"))(load("otslandscape1"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"5ec64d","wall_time_seconds":1.001511934,"session_id":81974,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:41:30</summary>

````text
<current_time_reminder>It is 2026-12-13 18:41:30 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:41:30</summary>

````text
<command_sessions>running 81974</command_sessions>
````

</details>

*Tool call — 2026-12-13 18:41:33*

````text
exec
text(await tools.write_stdin({session_id:81974,chars:"",yield_time_ms:6000,max_output_tokens:700}));text([load("otslandscape1"),load("otsboundary1"),load('ffrace')])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"38780e","wall_time_seconds":0.000009778,"exit_code":0,"original_token_count":260,"output":"Calendar https://alice.btc.calendar.opentimestamps.org: Not found\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 6be1b75ed144a4a254c8ee9608c598b291b92a395357a8bbca25908ef936a417; waiting for 6 confirmations\nCalendar https://btc.calendar.catallaxy.com: Timestamped by transaction fdf8f872e8632ec213b8188e05e0b8aaa3ae9d9ada69ef84fa3f82d3d54a8831; waiting for 5 confirmations\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T18:41:30+00:00\",\n \"manifest_sha256\": \"f49141c8b44f18f9e9b19f68bb0606612bd4305867a114a3d8038b1561de1ba1\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
["timestamps/20261213T175129Z-landscape-v1","timestamps/20261213T182331Z-boundary-v1","async()=>await eval(load(\"ff\"))(`set -e\ngit fetch -q origin main\ntest -z \"$(git status --porcelain)\"\ntest \"$(git rev-list --count origin/main..HEAD)\" = 1\ngit diff --quiet HEAD^ HEAD -- . ':(exclude)research/'\ngit merge-base --is-ancestor HEAD^ origin/main\ngit diff --quiet HEAD^ origin/main -- research/\ngit log --oneline -1 origin/main\ngit rebase origin/main\ngit push origin HEAD:main\ngit fetch -q origin main && git merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status -sb`)"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:41:33</summary>

````text
<current_time_reminder>It is 2026-12-13 18:41:33 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:41:33</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 18:41:43*

````text
exec
text([load("skill"),load("skills"),load("otsfreeze"),load('kfcopy')]);await eval(load("k"))("ls -lh alt/src/; sed -n '89,118p' alt/src/00.tex; cat alt/src/09.tex |head -40; ls /home/scott/FPP-exponents/endpoint/ | grep -Ei 'README|agents|md$'|head -25; date -u")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

[null,null,null,null]
total 68K
-rw-r-----+ 1 scott scott 3.8K Dec 13 18:23 00.tex
-rw-r-----+ 1 scott scott 3.5K Dec 13 18:23 01.tex
-rw-r-----+ 1 scott scott 6.2K Dec 13 18:23 02.tex
-rw-r-----+ 1 scott scott 5.4K Dec 13 18:23 03.tex
-rw-r-----+ 1 scott scott 6.1K Dec 13 18:23 04.tex
-rw-r-----+ 1 scott scott 6.1K Dec 13 18:23 05.tex
-rw-r-----+ 1 scott scott 6.6K Dec 13 18:23 06.tex
-rw-r-----+ 1 scott scott 5.5K Dec 13 18:20 07.tex
-rw-r-----+ 1 scott scott 4.9K Dec 13 18:23 08.tex
-rw-r-----+ 1 scott scott 1.7K Dec 13 18:18 09.tex
\DeclareMathOperator{\Rea}{Re}
\DeclareMathOperator{\Ima}{Im}
\makeatletter
\renewcommand*\l@section{\@dottedtocline{1}{0pt}{2.25em}}
\makeatother
\newcommand{\mg}{\mathfrak g}
\newcommand{\TV}{\operatorname{TV}}
\date{}
\begin{document}
\markboth{One boundary profile determines the directed landscape}{}
\thispagestyle{plain}
\begin{center}
  {\Large One boundary profile determines the directed landscape\par}
\end{center}
\Needspace{21\baselineskip}
\begin{thebibliography}{MQR}
\small\raggedright
\bibitem[BK]{BK} J.~van den Berg and H.~Kesten,
\emph{Inequalities with applications to percolation and reliability},
J.\ Appl.\ Probab.\ \textbf{22} (1985), 556--569.
\href{https://doi.org/10.2307/3213860}{doi:10.2307/3213860}.

\bibitem[DOV]{DOV} D.~Dauvergne, J.~Ortmann and B.~Vir\'ag,
\emph{The directed landscape}, Acta Math. \textbf{229} (2022), 201--285.
\href{https://arxiv.org/abs/1812.00309v7}{arXiv:1812.00309v7}.

\bibitem[DV]{DV} D.~Dauvergne and B.~Vir\'ag,
\emph{The scaling limit of the longest increasing subsequence}.
\href{https://arxiv.org/abs/2104.08210v4}{arXiv:2104.08210v4}.

\bibitem[E]{E} \emph{Fluctuations and curvature in planar first-passage percolation}.
Extended version, 201 pp. Section on infinite paths in a fixed direction.
PDF SHA-256 digest\par
{\ttfamily\footnotesize 97cbd3b4f4b44bf4b07e9b7ab157aedc95a6cc711e359d7138be6b7ef19654c5}

\bibitem[L]{L} \emph{From planar first-passage percolation to the directed landscape}.
Companion manuscript, version of 13 December 2026, 28 pp.
PDF SHA-256 digest\par
{\ttfamily\footnotesize fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c}

\bibitem[MQR]{MQR} K.~Matetski, J.~Quastel and D.~Remenik,
\emph{The KPZ fixed point}, Acta Math. \textbf{227} (2021), 115--203.
\href{https://arxiv.org/abs/1701.00018v3}{arXiv:1701.00018v3}.

\bibitem[P]{P} \emph{Fluctuations and curvature in planar first-passage percolation}.
Companion manuscript, version of 13 December 2026, 129 pp.
PDF SHA-256 digest\par
{\ttfamily\footnotesize 6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584b9e3b9dc49da5d}
\end{thebibliography}
\end{document}
Sun Dec 13 18:41:43 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:41:43</summary>

````text
<current_time_reminder>It is 2026-12-13 18:41:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:42:06</summary>

**Refining the tilt criterion**

**Preparing q-comparison bounds**

**Estimating the tilt offset**

</details>

*Tool call — 2026-12-13 18:42:09*

````text
exec
await eval(load("k"))("curl -sSf --max-time 5 https://blockstream.info/api/blocks/tip/height;echo;sed -n '30,52p' alt/src/02.tex; date -u")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:

980011
\begin{equation*}
 \E\left[\exp\big(\lambda X(-R)+\mu X(R)-R(\lambda^2+\mu^2)+(\lambda+\mu)D(0)+uU\big)\right]\,.
\end{equation*}
Subtract from its logarithm the logarithm with~$Y$ at the two ends. The difference converges analytically near zero to a sum of a function of~$\lambda$ and a function of~$\mu$. Indeed, the convergence argument there restricts the maxima defining~$D(x)$ for~$x\in J\cup\{0\}$ to~$[-R,R]$ and clips them at~$\pm R^2$. The new central test stays bounded. In the cumulant argument each term involving an end change~$D(\pm R)$ and the central test has an unused interval of length comparable to~$R$ separating two nonempty groups. The approximation of the central test in every fixed~$L^q$ follows by Lipschitz continuity from~$Y^\circ(x)=X(x)-D(x)+D(0)$. These are the only properties of the test used there. Set~$(\lambda,\mu)=(-d/2,d/2)$. At~$u=0$ both expectations are one. Differentiating the difference of logarithms in~$u$ at zero proves~\eqref{eq:opp}.

\step{Analyticity in the drift}
The second expectation in~\eqref{eq:opp} equals~$\E[\phi(B_d|_J)]$ for real~$d$ and large~$R$, since~$Y^\circ$ is Brownian. It extends to an entire function of~$d$ by taking a fixed such~$R$. The first expectation converges locally uniformly in complex~$d$. The same holds with~$D(0)$ in place of~$U$. To see this, compare radii~$R,R+1$ using the same restriction to~$[-R,R]$ at both radii, now without clipping. With the restriction the expectations coincide by independence of the outer Brownian increments. The replacements fail with probability at most~$C\exp(-cR^2)$ by~\cite[Lemma~3.2]{L} and its proof. The restricted~$D(0)$ lies between~$K_t(0,0)$ and~$D(0)$, so has bounded fourth moment. On compact sets in~$d$ the endpoint weights have~$L^4$ norm at most~$C\exp(CR)$. H\"older's inequality gives the summable bound~$C\exp(CR-cR^2)$ for successive differences.

For real~$d$, weighting~$X$ adds the drift~$d\clip(y,-R,R)$. The parabolic upper bound~\cite[(2.3)]{L} and the competitor~$y=0$ permit passage to the limit, also in mean for the height. Indeed the added drift is bounded by~$|d||y|$, so the optimizing locations stay in a common random compact interval at each fixed start. Thus the two entire limits in~\eqref{eq:opp} agree for small real~$d$ and hence everywhere. As~$J,\phi$ are arbitrary, this proves the first identity in~\eqref{eq:current}. With the test~$D(0)$ the first limit is the entire extension of~$m(t,\cdot)$.

\step{The third derivative}
Composition, the first identity and independence give
\begin{equation}\label{eq:add}
 m(s+t,d)=m(s,d)+m(t,d)\,.
\end{equation}
The common height of the continuation passes through the infimum as an additive constant. It need not be independent of its increments. By the geometric bounds and Brownian scaling,
\begin{equation}\label{eq:growth}
 -C t^{1/3}\le m(t,d)\le C t^{1/3}+Ctd^2\,.
\end{equation}
For the upper bound absorb~$|dy|$ into half the q
… [970 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:42:10</summary>

````text
<current_time_reminder>It is 2026-12-13 18:42:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:42:22*

````text
exec
await eval(load("k"))("curl -sSf --max-time 6 https://mempool.space/api/blocks/tip/height;echo;date -u")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

980011
Sun Dec 13 18:42:22 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:42:22</summary>

````text
<current_time_reminder>It is 2026-12-13 18:42:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:42:33*

````text
exec
await eval(load("k"))("ls -1 alt/src; curl -sSf --max-time 6 https://mempool.space/api/blocks/tip/height; echo; date -u")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

00.tex
01.tex
02.tex
03.tex
04.tex
05.tex
06.tex
07.tex
08.tex
09.tex
980011
Sun Dec 13 18:42:33 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:42:33</summary>

````text
<current_time_reminder>It is 2026-12-13 18:42:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:42:41*

````text
exec
await eval(load("k"))("curl -sSf --max-time 6 https://blockstream.info/api/blocks/tip/height;echo;date -u")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:

980011
Sun Dec 13 18:42:42 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:42:42</summary>

````text
<current_time_reminder>It is 2026-12-13 18:42:42 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:42:47 UTC

I found a way to recover the time exponent from Brownian invariance. A covariance between the height change and a squared Brownian increment adds over consecutive time intervals. At height scale \(Q\), I get upper and lower bounds of order \(Q^3\). Additivity then forces \(Q^3\) to be proportional to time in the limit. I’ll write out the proof and check which earlier lattice estimates it actually uses.

<details><summary>Reasoning summary — 2026-12-13 18:43:06</summary>

**Checking uniform D_s bounds**

**Bounding D_s moments**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:43:20</summary>

**Establishing approximate pricing invariance**

**Establishing fixed-σ variance additivity**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:43:33</summary>

**Checking variance-limit positivity**

**Checking independent-slab positivity**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:43:46</summary>

**Preparing mixed-moment estimate**

**Bounding additivity covariance**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:43:58</summary>

**Applying direct zero-mean**

</details>

*Tool call — 2026-12-13 18:43:59*

````text
exec
await eval(load("k"))("curl -sSf --max-time 6 https://blockstream.info/api/blocks/tip/height;echo;date -u;cat ../stamps.md | tail -6|cut -c1-200")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:

980011
Sun Dec 13 18:44:00 UTC 2026
15:12:19 UTC B22 planar-v2 verified at Bitcoin height 979989 (14:39:29 UTC), 3/3 confirmed. Commit 46581aadfb3be4c6383392511ba2273d18c08e04 on main with reproducibility instructions. Both B23 and B24 
16:17:10 UTC B23 and B24 confirmed Bitcoin block 979994 at 15:09:07 UTC 000000000000000000001318a8f0cb1a6f47151f0331bd5a650010067ef80947. 55/55 direct proof pairs, 24 manifests, receipts replayed. 5c9
17:51:42 UTC Landscape v1 (28 pp) frozen at checks/limit/freeze/v1, SHA-256 fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c and reproducible with SOURCE_DATE_EPOCH=1797184258. Batch B
17:53:25 UTC Landscape v1 sent to private research/archive/20261213T175129Z and checked on origin/main e701b9e14e01ffcdac1e060c23ffa77e3d7e8c7f with research/LANDSCAPE.md and checks/landscape_normaliz
18:23:32 UTC Boundary v1 (13 pp) frozen at checks/limit/alt/freeze/v1. PDF SHA-256 0b2ec5b70d759f3c0852a91183dd76d145c2ea7187c43bc20bc3e1deae703931 and TeX 60e2c4f1db83ce2aaf7c58b4e3b2987dc3f8cce20fdd
18:24:32 UTC B26 Boundary v1 push 1303ad2a78958fbd5d7277f39af3f7e06e708dc6 with checks/boundary_order.py and LANDSCAPE.md. Verified 57 files pairs. B25/B26 pending Bitcoin receipts.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:44:00</summary>

````text
<current_time_reminder>It is 2026-12-13 18:44:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:44:05*

````text
exec
await eval(load('k'))("mkdir -p mean/src; cp -n alt/build.sh mean/build.sh; sed -i 's/boundary/mean/g' mean/build.sh; ls -1 mean; sed -n '30,48p' ../registry.py; ls -1 ../ | grep -Ei 'receipt|freeze|submit|proof' ")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

build.sh
src
 ('directions',"Uniform one-third fluctuations on a fixed positive-dimensional set in each arc and cubic averages over supporting normals."),
 ('crowding',"Cost of disjoint paths, a midpoint bound and two-sided coalescence estimates in strips."),
 ('ties',"Small intervals for point costs and uniform overlap of near optimizers. The competition application gives a margin for the two different arrival prices."),
 ('response',"A sufficient two-group estimate for positive Hölder continuous curvature and the one-third scale."),
 ('portal',"Conditional moment bounds for locations where two nearly optimal paths approach with disjoint prefixes."),
 ('layers',"Uniform motion and endpoint estimates at most scales around every cut site."),
 ('encounters',"A count of close approaches and a near-minimizer estimate at most scales around them."),
 ('marks',"Localize the two-group response and reduce it to comparison with the first common cut."),
 ('channels',"Prescribing crossing costs along separated curves by local changes of weights."),
 ('gates',"Exact matching of arrival and continuation values near two encounters."),
 ('exchange',"Proposed proof of positive curvature and all-direction one-third fluctuations for useful laws with a finite exponential moment."),
 ('extended',"201-page working copy of the lattice manuscript, including the additional results in Sections 32–43. Saved for discussion."),
 ('peano','Two-sided bounds at a point of positive quadratic expansion.'),
 ('support','Upper bound under a quadratic lower bound on symmetric second differences.'),
 ('aperture','Endpoint penalties and an upper bound under two different one-sided power estimates.'),
 ('lattice','Two-source competition under the earlier curvature hypotheses.'),
 ('outward','Lower bound by separation under the earlier curvature hypotheses.'),
 ]),
 ('Earlier approaches to fluctuations and collisions',[
verify_receipts.py

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:44:05</summary>

````text
<current_time_reminder>It is 2026-12-13 18:44:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:45:56*

````text
exec
await eval(load("kf"))("mean/plan.md",String.raw`2026-12-13 18:44 UTC. Proposed third argument for same scaling task. Frozen earlier sources untouched. New paper working outside repo. Need final self-review, compare exact reference labels, PDF inspect, hash, timestamp, archive new papers only. Memory if compacted. No subagents.

Aim Mean Theorem A conditional on early Planar P §§1–19 only (use P6.1 14.1 18.1,18.3,18.4 19.1–4), one direction θ, one deterministic M_n/n→∞, exact tilt p=g'. No P22 except as source for mean hypothesis, no shape or power assumed except intrinsic estimates. X_i=(F_M,p(i)-F_M,p(0))/Q_n, position i/W_n, W=Q², u=W/n, n d_sym(u)=Q. Test (M) E[(X_y−X_x)(min_{i≤x}(f_i+X_i)−X_x)]→0 for every finite fixed ascending spatial list x_i≤x<y with fixed prices incl anchor x, actual rounded sites. Equivalent to price insensitivity of increment with first moment, stronger conditional indicator via differentiation. Qualitative: set σ_n²=E[X_{floor W}²], a_n=(σ_n²/2)^{1/3}, b_n=a_n². Then bounded above/below, and full DL K=(ell-T)/(b_n Q_n), trans a_n W_n, time n. eθ(vu_n)/d(u_n)→v², Q_{rn}/Q_n→r^{1/3}. May have slowly varying factors. Necessity follows like [B] Boundary Lemma5.1. All statements apply to varying θ_n. Power form: for one fixed θ, N_n=ceil(n^{1+ζ}) or comparable, (M) ≤C n^-δ for all integer y>x≥max supp f in [-2W,2W] arbitrary finite f. Then σ_n→σ at power rate, Q_n³/n→2κ>0, g''(θ)=1/κ via symmetric difference and one-sided convex secants. No tilt interval. Uniform over θ gives C^{2,γ} via finite κ and finite σ with poly Lipschitz in p,θ. Absolute σ rate, curvature identification via additive response, no power for Q until uniformity. This is a new derivation independent of P22.15 and P23, not a derivation of the new M assumption solely from early inputs. Need full details and no overclaims.
Connection to P22.1: only φ≡1, singleton upper B, unweighted difference over two choices of lower group prices (arbitrary and just x), only one length N first admissible and p exact. From P22.11, response difference =−1/d E[(F(z+d)-F(z))(min_A(f+F)-F(x))], since shift group left equals shift upper right by stationarity; assuming coefficient cancels (even depends on z, tilt, etc). Telescope d from x+s_* to y, s_*=ceil n^-a W, tails O(n^-a/2+sqrt(d/W)) by P19.4, P22.13 yields mean M uniform arbitrary prices and lists using spatial range. P22.13 independent P22.1, prove via 19.1 or cite. Tails fine even if size prices huge by centering deterministic min. Interpolate n=k^20 by allowing tested interval [-3W,3W] and using same horizon M_n between powers (M_n≈n^{1+ζ}). Include exact normalization subtract constants and one extra support x. No tilts needed.
§2 spatial estimates. Cite P aux labels ../book/**/planar.aux. Uniform 1/4≤growth of Q lower absolute Q_s≥c s^.25, powers ratios β_-≥.1≤β_+<.5 W_s/s decays power, u_s nonincreasing. Bound on K_m(i,j)=ell-D_m shifted by h_m=round(θm), with j-i centered. P18.9 from initial cell gives K≤ZQ_m−c |j-i|/Q_m; lower simultaneous on fixed boxes via P19.2 K≥−C(1+R)^C Q_m. P19.1 strip error. Full profile roughness P19.4. Horizon L1: [B] 4.1 via sandwich at p±C A^{α_++1}/Q_s, A≤s^ε, first hit heights by P19.3, test ±8AW_s and P19.2 upper shape C(1+A)^α+ Q, lower P18.9, Monge crossing first visit continuation may return. Gives ||U_M(h)-U_s(h)||_1 ≤C A^C h/Q_s+C√h exp(-c A^ω), 1≤h≤W_s, M≥s and sup version. Uniform localized approximation min B or flat, independent tubes radius R W_s via P18.9 at start and from successive transverse cells at visit to exit or via end, Brownian ≤ZQ_s+c|j|/(2Q_s), diagonal K bound. All maxima/displacement/errors every Lp, failure stretched tails R; increments only Brownian increments, use clipping/local fns.
Covariance of squares: h≤d≤W_M, choose W_s≈√(hd) (integer, W_s monotone, P6.5), 2h≤d, choose A=(d/h)^ε small (A≤Cs^ε') ⇒ normalized Δ of U_M ≈ U_s L1 ≤C(h/d)^γ; truncate U_s to disjoint tubes of radius A W_s via P19.3 or P18.9, conditional expectations of normalized increment given tube, bounded all moments and L4 approx power (use conditional expectation and copy coupling to avoid large level). Cov of squared normalized increments ≤C(h/d)^γ. Then variance sums along uniform mesh k sites controls ≤C k^-γ, h_j≤D≪W_M. Qualitative M via derivative of min_D wrt anchor gives E[Δ|past]=0 in any subseq limit X; finite partial increments orthants → monotone class. Continuous martingale on any translated interval via X-X_left, stationary increments. variance σ² t, deterministic bracket by cov (rounding), Lévy gives BM. Positive σ exclude via sup K constant zero contradiction probability P14.1 cheap (or negative mean strip p via P18). Power M gives approximate variance linear at any h W near 0 via E[(X_y-X_x)(X_i-X_x)]≤... (single) telescope along grid. To get σ²_n power Cauchy compare common w between n,n'≤2n and use L1 horizons. Simpler use min variance at macro W, approximate v(w)=c w uniformly to power by approximate additivity partition common floorW n^-δ/3 + roughness. If [−2W,2W] range enough for 2W.
§3 qualitative continuum with q(t)=lim Q_nt/Q_n (extract via P6.5), power ratios. K convergence: tightness like L8.1 using l minimal with W_l ≥ |Δ P| and ≥time separation. At true chord slope θ' within CR u_n≤ C_TR u_l, use doubling P18.1 to bound Q_l(θ')≤C(1+R)^C Q_l. Then P19.3 and cost bound. Moment bound C(1+R)^C(|Δx|^.5+|Δtime|^β_-), interpolation, Kolmogorov. Linear upper K≤Vq(t)-c|x-y|/q(t) from P18.9 on intervals q² times t, with all durations ≤t. Lower K for t at bounded scaled displacements via P19.2. Tube local approximation for |x-y|≤ρ q², radius C (1+ρ)^C q² via P18.9 from start & prescribed end and lower. Independence, composition. [B] Lemma5.1 fixed R comparison X_{n,M}→Q_R=(-sup_y K_R) centered, R→∞ by L1 and W ratios. Invariance of B (scaled σ>0); σ=0 use constant sup law contradiction P14.1. 
New elegant scale method: B variance 2. D_t(x)=sup_y K_t(x,y)−B(y)+B(x), same locality in L^p all powers (c
… [5884 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:45:57</summary>

````text
<current_time_reminder>It is 2026-12-13 18:45:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:45:59*

````text
exec
await eval(load("otscheck"))(load("otslandscape1"));await eval(load("otscheck"))(load("otsboundary1"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.3 seconds
Output:

{"chunk_id":"d8649c","wall_time_seconds":1.001075562,"session_id":38222,"original_token_count":0,"output":""}
{"chunk_id":"41049b","wall_time_seconds":1.000978932,"session_id":32643,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:46:02</summary>

````text
<current_time_reminder>It is 2026-12-13 18:46:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:46:02</summary>

````text
<command_sessions>running 32643 38222</command_sessions>
````

</details>

*Tool call — 2026-12-13 18:46:04*

````text
exec
for(let session_id of [38222,32643])text((await tools.write_stdin({session_id,chars:'',yield_time_ms:6000,max_output_tokens:700})))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"22baca","wall_time_seconds":0.000009358,"exit_code":0,"original_token_count":362,"output":"Got 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nGot 1 attestation(s) from https://bob.btc.calendar.opentimestamps.org\nCalendar https://btc.calendar.catallaxy.com: Timestamped by transaction fdf8f872e8632ec213b8188e05e0b8aaa3ae9d9ada69ef84fa3f82d3d54a8831; waiting for 5 confirmations\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nSuccess! Timestamp complete\nGot 2 attestation(s) from cache\nSuccess! Timestamp complete\nGot 2 attestation(s) from cache\nSuccess! Timestamp complete\n{\n \"checked_at_utc\": \"2026-12-13T18:46:03+00:00\",\n \"manifest_sha256\": \"f49141c8b44f18f9e9b19f68bb0606612bd4305867a114a3d8038b1561de1ba1\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 3,\n \"pending_attestations\": {\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 980012,\n  \"https://mempool.space/api\": 980012\n }\n}\n980006 2026-12-13T17:58:02+00:00 00000000000000000000ce6b319a841b0c6c6708173f5115312f760eb935d737\n980007 2026-12-13T18:02:57+00:00 000000000000000000003f8306455c1754f089236ea1edf202e02a73475245fc\n"}
{"chunk_id":"e93763","wall_time_seconds":0.000006392,"exit_code":0,"original_token_count":269,"output":"Calendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Timestamped by transaction fdf8f872e8632ec213b8188e05e0b8aaa3ae9d9ada69ef84fa3f82d3d54a8831; waiting for 5 confirmations\nCalendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction 33ecc75b8ff11b516ad7fa1c4c0e3831f2e76d8cc4f7a3dc347d1787fdd3b5c6; waiting for 6 confirmations\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T18:46:02+00:00\",\n \"manifest_sha256\": \"855abb20bfaa55192bc231ffae7ea55477a3796b6fb2b8fdcac1bee69c170bd3\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:46:04</summary>

````text
<current_time_reminder>It is 2026-12-13 18:46:04 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:46:04</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 18:46:06*

````text
exec
await eval(load("registrysync"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.9 seconds
Output:

57 versions, 26 batches, 56 direct confirmations
57 PDF and TeX pairs checked. 56 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
57 PDF and TeX pairs checked. 56 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M LANDSCAPE.md
 M README.md
 M SHA256SUMS
 M archive/20261213T175129Z/SHA256SUMS.ots
 M archive/20261213T175129Z/landscape.pdf.ots
 M archive/20261213T175129Z/landscape.tex.ots
 M archive/20261213T175129Z/report.json
 M archive/20261213T182331Z/report.json
 M index.json
?? checks/landscape_duality.py

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:46:07</summary>

````text
<current_time_reminder>It is 2026-12-13 18:46:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:46:10*

````text
exec
await eval(load("ffpush"))("Record Bitcoin proofs for Landscape v1 and check Fredholm inversion under flip and shear")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.4 seconds
Output:

 .../archive/20261213T175129Z/landscape.pdf.ots     | Bin 840 -> 2561 bytes
 .../archive/20261213T175129Z/landscape.tex.ots     | Bin 805 -> 2526 bytes
 research/archive/20261213T175129Z/report.json      |  48 ++++++--
 research/archive/20261213T182331Z/report.json      |   2 +-
 research/checks/landscape_duality.py               | 129 +++++++++++++++++++++
 research/index.json                                |  30 ++++-
 10 files changed, 224 insertions(+), 25 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   48ae9eb..8ca14d8  HEAD -> main
8ca14d868f580207584b3a303e5854dee90bf406
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:46:12</summary>

````text
<current_time_reminder>It is 2026-12-13 18:46:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:46:17*

````text
exec
await eval(load("ffchecklimit"))();await eval(load("epfile"))('checks/stamps.md','18:46:12 UTC B25 Landscape v1 3/3 confirmed and checked Bitcoin blocks 980006 17:58:02 UTC (00000000000000000000ce6b319a841b0c6c6708173f5115312f760eb935d737) and 980007 18:02:57 UTC, height 980012. Commit 8ca14d868f580207584b3a303e5854dee90bf406 with flip/shear diagnostic. Confirmed OTS tree replay for 56/57 direct pairs. B26 still pending.')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c  archive/20261213T175129Z/landscape.pdf
6fddd2efcf0a2d4c727938a1daa426357fb8b99ec6182eb9c5dface90cfb9e74  archive/20261213T175129Z/landscape.tex
0b2ec5b70d759f3c0852a91183dd76d145c2ea7187c43bc20bc3e1deae703931  archive/20261213T182331Z/boundary.pdf
60e2c4f1db83ce2aaf7c58b4e3b2987dc3f8cce20fddc0857c538097442044fb  archive/20261213T182331Z/boundary.tex
6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584b9e3b9dc49da5d  archive/20261213T145302Z/planar.pdf
## main...origin/main
8ca14d868f580207584b3a303e5854dee90bf406


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:46:17</summary>

````text
<current_time_reminder>It is 2026-12-13 18:46:17 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:46:22 UTC

The 28-page paper’s PDF, TeX and hash manifest now have verified OpenTimestamps proofs in Bitcoin blocks [980006](https://mempool.space/block/00000000000000000000ce6b319a841b0c6c6708173f5115312f760eb935d737) and [980007](https://mempool.space/block/000000000000000000003f8306455c1754f089236ea1edf202e02a73475245fc). I pushed the [receipts and inversion checks](https://github.com/scottnarmstrong/FPP-fluctuations/commit/8ca14d868f580207584b3a303e5854dee90bf406) to `main` and verified the files there.

*Tool call — 2026-12-13 18:46:26*

````text
exec
await eval(load("k"))("ls -1 /home/scott/FPP-exponents/AGENTS.md /home/scott/FPP-exponents/endpoint/AGENTS.md 2>/dev/null; head -10 status.md | cut -c1-400; for d in latex-math-writing exposition-standards honest-publication math-figures; do grep -n '^#' /home/scott/.codex/skills/$d/SKILL.md |head -16;done; wc -l /home/scott/.codex/skills/{latex-math-writing,exposition-standards,honest-publication,math-figures}/SKILL.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 17:53 UTC. Latest controlling user (17:03:19): “OK then let's not pursue this, let' freeze the manuscript and move on. The next thing i want you to prove: the scaling limit of the fluctuations! Let's get convergence to some sort of KPZ equation in 1+1 dimensions” cancels simplification/page project entirely; frozen 129pp Planar v3 unchanged, no more agents or tmux users (prior sessi
**Already sent result to user via async**: “The [28-page paper](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T175129Z/landscape.pdf) and [proof map](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/LANDSCAPE.md) are on main in [e701b9e](https://github.com/scottnarmstrong/FPP-fluctuations/commit/e701b9e14e01ffcdac1e060c23ffa77e3d7e8c
**Remaining**: (1) More adversarial own mathematical checks and improvements within scope, e.g. independent second route to central determinant proof, especially Brownian data and max-plus coupling limits. Prefer directly strengthen scaling argument as warranted without compromising frozen artifacts, avoid creating excessive alternate versions. No need to pursue other agendas indefinitely. (2) Mon
Tools V8 persisted helpers inspect text([load("k"),load("kf"),load("ep"),load("ff"),load("otscheck"),load("registrysync"),load("ffpush")]); k shell in /home/scott/FPP-exponents/endpoint/checks/limit, ep terminal in endpoint, ff terminal in /home/scott/FPP-fluctuations with source /home/scott/data/fpp-lean/env.sh. Editing private research despite other Lean agent activity expressly authorized main 

18:24:45 UTC 2026-12-13 update. Additional user message after 17:53 note “Does this 28 page paper prove convergence of FPP to the directed landscape? we have the scaling limit” during active work. At 17:55:38 async answered “**Yes, conditional on the estimates in Planar v3.** Theorem A of the [28-page paper](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261
**NEW** 18:24:45 UTC sent “The [13-page supplement](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T182331Z/boundary.pdf) is on main in [1303ad2](https://github.com/scottnarmstrong/FPP-fluctuations/commit/1303ad2a78958fbd5d7277f39af3f7e06e708dc6). Theorem A makes the full landscape limit equivalent to a Brownian limit for a single profile under the stated 
**Remaining** continue rigorous self-review/testing esp. Landscape v1 and underlying lattice assumptions incl Planar v3 (22.15) and conditionality, make substantive mathematical progress as appropriate if able. Maintain critical judgement about novel potentially extraordinary proofs. No Agents. No additional drafts unless highly significant, avoid altering any frozen assets. Two timestamp batches 
6:# LaTeX Mathematics Writing
10:## Route the task
19:## Establish authority before editing
30:## Preserve the mathematical contract
39:## Write the mathemati
… [798 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:46:26</summary>

````text
<current_time_reminder>It is 2026-12-13 18:46:26 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:46:29 UTC

I’ll use the LaTeX mathematics, exposition and figure skills for a separate note on the mean-increment argument. I’ll keep the frozen papers unchanged and identify precisely where this proof still uses the lattice manuscript.

*Tool call — 2026-12-13 18:46:30*

````text
exec
await eval(load("k"))("cat /home/scott/.codex/skills/latex-math-writing/SKILL.md; sed -n '20,95p' /home/scott/.codex/skills/exposition-standards/SKILL.md;cat /home/scott/.codex/skills/math-figures/SKILL.md",4000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 4775)
Total output lines: 207

---
name: latex-math-writing
description: Draft, edit, refactor, and publication-polish research-level mathematical LaTeX with economical statements, complete proofs, stable notation, source fidelity, readable displays, and rendered-page verification. Use for notes, papers, slides, theorem and proof writing, display repair, or turning a mathematically checked manuscript into a clear publication-ready paper without changing its claims.
---

# LaTeX Mathematics Writing

Write for a mathematically sophisticated reader who knows the field but not the project's development history. Produce finished mathematical prose, not a transcription of notes, formal proof code, review reports, or project-management language.

## Route the task

Read [references/writing-rules.md](references/writing-rules.md) first: it fixes the priority order, the mathematical safety rules, and the source conventions. Then load only what the task needs:

- [references/artisan-writing.md](references/artisan-writing.md) for statements, proofs, prose, notation, introductions, displays, adaptation from other sources, and rendered verification;
- [references/house-style.md](references/house-style.md) for the default explanatory and visual target of a polished paper, including a starting preamble; use it for whole-paper writing and polishing unless the author or venue prescribes another style.

For work on a whole paper, also use the `math-paper-campaign` skill: building a paper from notes or an outline, or taking a checked manuscript through the phased polish (reduce, cite, linearise, rewrite, introduction, final audit). That skill controls packets, ledgers, review, and integration; this skill controls the reader-facing mathematics, prose, and TeX.

## Establish authority before editing

1. Read the canonical TeX entry point, macro file, bibliography, surrounding section, and any style example the author designates.
2. Identify the exact mathematical source and its status. For a rewrite of a checked manuscript, bind the work to the named revision and the scope of that check.
3. Inventory local notation, theorem environments, labels, citations, references, display style, and visible uncertainty markers.
4. Apply the priority order in the writing rules. When no other style authority is named, the house style is the target for whole-paper polishing: move draft prose and layout towards it while preserving mathematical contracts, meaningful notation, and venue requirements.

Do not normalise untouched text merely to enforce a house rule. Preserve established macros and symbols. Resolve a genuine notation conflict before writing; never change an object's meaning to simplify notation.

For a whole-paper rewrite or style study, read the entire current manuscript, including proofs and consequences, before inferring its strategy. Bind that reading to a revision; the aut
… [13145 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:46:30</summary>

````text
<current_time_reminder>It is 2026-12-13 18:46:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:46:34*

````text
exec
await eval(load("k"))("ls -1 ../book/ |head -60; cd /home/scott/.codex/skills/latex-math-writing; cat references/writing-rules.md; cat references/banned-words.md | head -80;head -18 ../math-paper-campaign/SKILL.md;wc -l references/{house-style,artisan-writing}.md;head -14 ../exposition-standards/SKILL.md",1800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3372)
Total output lines: 213

BRIEF.md
NOTATION.md
SPINE.md
STYLE.md
assemble.py
audit
edit
freeze
layout
long
notes
out
run.sh
save
src
tests
tmp-prev
# Writing rules

Read this first when editing or drafting research-level mathematical LaTeX. It sets priorities, the hard rules, and checklists; the detailed guidance lives in the files below.

| file | governs |
|---|---|
| `writing-rules.md` (this file) | priorities, hard rules, task selection, checklists |
| `artisan-writing.md` | statements, proofs, prose, notation, introductions, displays, rendered verification |
| `house-style.md` | the default explanatory and visual target for a polished paper, with a starting preamble |

Whole-paper campaigns (building a paper from notes, or polishing a checked manuscript through phases) use the `math-paper-campaign` skill, which calls on these files for every packet.

## 1. Priority order

When guidance conflicts, the higher item wins:

1. The user's current instruction for the task.
2. Mathematical correctness and preservation of stated claims.
3. Mandatory venue requirements and the author's designated style authority. If none is designated, the house style applies to whole-paper writing and polishing.
4. Compatible local manuscript conventions and explicit project conventions, including established macros and notation.
5. The general artisan-writing guidance.
6. The assistant's own taste, only where all of the above are silent.

Corollaries: do not normalise untouched text to the guides (no churn). A request to polish a whole paper authorises moving draft prose and layout towards the selected style; the draft's existing weaknesses do not veto that. For narrow edits, preserve compatible surrounding conventions and stay within scope. Another author's conventions remain their authority. If the task is "fix a typo", fix the typo.

## 2. Safety invariants and source conventions

These mathematical safety invariants apply to every author and project:

1. Preserve established project macros and the meaning of every symbol.
2. Never remove labels, citations, or draft markers (colour-highlight macros, `[NO PROOF YET]`, `[This is a sketch.]`, and similar) unless that is the explicit task. Never polish away mathematical uncertainty.
3. Never silently change a mathematical contract. Any change in hypotheses, conclusion, quantifiers, constants, normalisation, signs, spaces, endpoints, or uniformity needs a stated proof or source and an appropriate mathematical re-check.
4. Imported or adapted material records its exact source and every change in hypotheses, constants, normalisation, notation, sign, or conclusion.

The following are default source conventions. Follow them in manuscripts that use them, and in new manuscripts. A consistent local convention or an explicit author rule may override these formatting rules, never the safety invariants above.

1. Inline mathema
… [4349 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:46:34</summary>

````text
<current_time_reminder>It is 2026-12-13 18:46:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:46:39*

````text
exec
await eval(load("k"))("cat ../book/STYLE.md|head -14;for f in /home/scott/.codex/skills/{latex-math-writing/references/{house-style,artisan-writing},math-paper-campaign/SKILL,math-paper-campaign/references/route-build,math-figures/references/{value-and-design,static-figures,review}}.md; do grep -E '^#|^([0-9]|- \\*\\*)' \"$f\"|cut -c1-136 | head -22; done",1900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2545)
Total output lines: 112

House style article, letter 11pt Latin Modern CM, microtype, 1.05in margins, dark blue links, compact abstract with source status, table of contents by section after title. Part I statement, deduction and proof ideas, Parts II onwards details, consequences, appendices. Place headline theorem at opening. Short opening paragraphs at parts and sections. Standard heading sizes. Global numbers by section. A few useful vector figures and tables. Color only as additional key in diagrams. Running title and page header with thin rule. Keep theorem statements short, test shape and vocabulary. No long lists except tests, inductions, and hypotheses. Short names grounded in probability and geometry, exact proof addresses. Prose as in developer instructions, no semicolons or explanatory colons. No page quota.
Detailed reader. Probabilist who knows subadditivity, elementary percolation and measure theory, standard compactness and weak convergence machinery. Can state classical named results with citations, write out transports incl BK quantization, entropy bound, probability exponents and uniformity. Every choice that could be stochastic explained before use, no conditioning on unknown optimal paths. Dyadic orders of limits at objectionable steps, old field and fresh separated throughout. Show the factor 1/2 in integrated minimum, flip sign in response, inward slope conventions, coefficient common in all tilts and prices. Include mathematical figures where they reduce risk of misunderstanding, schematic labels exact on proofs. No claim of review in paper. Record self-check and status in research/README.md.
Checks. Use src/00.tex preamble with build script. tex single source paragraphs, dollar inline, display environments equation[*] align[*] multline, not backslash bracket, tie reference numbers and inline math; display final punctuation with thin space. Draft alternate letters for the same object only if explicit. Prevent empty headings and stranded proof starts. Check every rendered page before release plus all changed pages during writing. Aim statements ≤100 words, ≤4 references; all hypotheses survive. No Lean claims, agent vocabulary or nicknames in math. Commands b and tx etc stored in V8. 
Exemplar. AB CurvatureVariance lines 17–73 main proof outline and theorem position, IsotropicVariance lines 16–53 definition before theorem, ABG contents lines 16–70 and arguments; retain mechanism clarity and emphasis on exact hypotheses including thresholds. Adopt one paper's own proof organization. 
User calibration. Beautiful long research paper with thorough proofs and an engaging introduction. Author-assigned checks alone. This is a new presentation, no author names supplied. Use plain title without subtitle, author or date. No personal attribution supplied.
# House style for a polished paper
## Calibrate the level of explanation
- **Ab
… [4738 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:46:40</summary>

````text
<current_time_reminder>It is 2026-12-13 18:46:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:47:04*

````text
exec
await eval(load("kf"))("mean/figures.md",`Author requested diagrams where they clarify an argument. Follow earlier style ../book/STYLE.md, own review per user.
1. Spatial localization of squares. Question: why can the squares of two increments far apart be compared to independent variables when their geodesics eventually meet? Diagram of strip width s vs M, W_s≈√(hd) between scales. Shade disjoint deterministic tubes and permit continued optimizers to meet outside them. Schematic trajectories, exact disjointness. 
2. Additivity by removing endpoint changes. Question: which of G and Z has to be independent of which increment? Horizontal coordinate from -R to R showing three local intervals and three increments. End variables can be correlated with outer increments but all are independent of center. Middle increment and G can be dependent but Z independent of both and centered. Deterministic intervals in proof. 
3. Comparing two maxima by a Brownian increment. Question: why is second derivative positive even if maximizing locations move irregularly? Show affine functions at opposing winners and their V-shaped maximum as a function of d; visually indicate forced lower bound on second difference. Use only if caption makes schematic clipping clear.
4. Conditional normal interpolation. Question: why two mesh sizes? Show price sites spaced by many groups, group of m mesh increments, all future values shifted by a common independent normal, freeze second derivative within group. Schematic positions exact multiples, no hidden hypothesis on spacings.`)
await eval(load("kf"))("mean/STYLE.md",`Original supplement, further proof of the scaling limit in a single direction. Authority is frozen P v3 129pp, L v1 28pp and B v1 13pp for references, macros in alt/src/00.tex; use checks/book/STYLE.md. All work and review are my own per user. Temporary outline and math checks in plan.md. No changes to earlier frozen files. Git only research, use established archive. 
Exemplar L lines 103–227, B lines 107–152. Mechanism in introduction, short lettered statements. No attribution invented. Exact assumptions of the scalar criterion separate from the comparison giving it. All unproved in current paper inputs are explicit. Slope θ, physical endpoints i,j, n scale, s,T times, B variance two, X profile, ℓ−T orientation, D strip, G height gain, Y backward output, κ physical response, q limiting relative scales, ν weight law. M condition anchored at last past coordinate. No sd, exp form. 
Reader probabilist; give details of all transports, mesh powers and expectation bounds. Figures see figures.md. Technical agreements, no new review label in title. Run style and references checks and inspect all rendered pages.`)
let template=await eval(load("kr"))("alt/src/00.tex")
await eval(load("kf"))("mean/src/00.tex",template.replaceAll("One boundary profile determines the directed landscape","A conditional mean test for the directed landscape").replace("A Brownian criterion in one direction for planar first-passage percolation.","A criterion for the KPZ scaling limit in planar first-passage percolation.").replace("\\date{}",String.raw`\newcommand{\Y}{\mathcal Y}
\newcommand{\vol}{\mathcal V}
\newcommand{\Bsig}{B^{\sigma}}
\newcommand{\Bvar}{B^{\sigma_n}}
\newcommand{\en}{e_\theta}
\newcommand{\suppf}{\mathcal I}
\newcommand{\U}{\mathcal U}
\date{}`))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:




````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:47:04</summary>

````text
<current_time_reminder>It is 2026-12-13 18:47:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:47:20*

````text
exec
await eval(load("kf"))("status.md",`18:47:04 UTC post summary. Landscape 28p e701b9e, Boundary 13p 1303ad2 prepared prior. Sent status, yes conditional, no Lean/independent audit. P v3 129p frozen no edits. B25 LANDSCAPE timestamps now confirmed 3/3 blocks 980006 and 980007. Pushed receipts and research/checks/landscape_duality.py (flip/shear tested agreement 2.7e-14 out to 3x4, comparison drops heat => .093189). Commit 8ca14d868f580207584b3a303e5854dee90bf406 with research/LANDSCAPE.md (also V8 load('kmap3')). B26 18:23:31 Boundary timestamps pending incl Alice tx33ecc75b8ff11b516ad7fa1c4c0e3831f2e76d8cc4f7a3dc347d1787fdd3b5c6 and Catallaxy fdf8f872e8632ec213b8188e05e0b8aaa3ae9d9ada69ef84fa3f82d3d54a8831. Tip 980012. Check B26 again around 19:00 via await eval(load('otscheck'))(load('otsboundary1')); poll stdin sessions as needed. Once verified sync & push as above. No risky actions. 
New MAJOR stronger alternate proof in progress. Read mean/plan.md carefully. Aim conditional on P early intrinsic estimates (1–19) plus one unweighted scalar mean (M) only, at one single slope exact terminal price, one horizon, no preassigned powers. Qualitative and quantitative. Communicated to user this possibility and will write separate note (self-review only); earlier manuscripts immutable. At 18:47 created mean/src/00.tex preamble from alt, build.sh (mean/build.sh assembles, nice, latexmk), plan.md, STYLE.md and figures.md. Follow current course (no reviewer or other agents, no automations) until full proof, audits, style checks, every page visually inspected, reproducible freeze, timestamp, archive git research/main (modify ../registry.py using same convention). Draft title A conditional mean test for the directed landscape, file mean.tex. V8 helpers k kf kr ke ep epfile ff ffpush ffrace ffchecklimit registrysync otscheck. Previous docs on website arxiv DV DOV MQR DZ checked references. User requested scaling proof, during work asked “Does this 28 page paper prove convergence of FPP to the directed landscape? we have the scaling limit”, already answered async as above. Last progress (18:46) affirmative conditional, sent news on time exponent, BTC, skills (latex-math-writing, exposition-standards, math-figures). Steady updates natural cadence, no questions. Deadline Dec14 17:00:56 UTC.`,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:47:20</summary>

````text
<current_time_reminder>It is 2026-12-13 18:47:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:48:14*

````text
exec
store("mw",`async(i,s,append=false)=>await eval(load("kf"))("mean/src/"+String(i).padStart(2,"0")+".tex",s,append)`)
await eval(load("mw"))(1,String.raw`\begin{abstract}
We give a criterion for convergence of planar first-passage percolation to the directed landscape. In a long strip, put prices on finitely many starting points. Test the saving from having this choice against one further increment of the passage time. We assume that their covariance vanishes after rescaling, together with the estimates through Section~19 of~\cite{P}. The proof recovers the fluctuation scale from a covariance which is additive in the length of the strip. A power bound in the test gives convergence in fixed units and a positive second derivative of the shape, using just one direction and one terminal tilt.
\end{abstract}

\section{One more starting point}\label{sec:intro}

Suppose we know the relative costs of starting a long trip from a list of points on a line. Move beyond the last point. Can the list predict the next cost increment? We show that asymptotically zero conditional mean is enough to identify the joint scaling limit of all passage times. There is also a question of units. We begin with scales defined by the norm and derive the powers of the distance from the test.

Give the unoriented edges of~$\Z^2$ independent nonnegative weights of common law~$\nu$ satisfying condition~\textup{(U)} of~\cite{P}. Thus~$\nu$ has a finite exponential moment and the mass at the minimum of the support is below the ordinary bond threshold if the minimum is zero, and below the oriented threshold otherwise. Write~$T$ for passage time, $\mg$ for the time constant and~$g(t)=\mg(1,t)$. We assume the intrinsic estimates of~\cite{P} specified in Section~\ref{sec:input}. In particular~$g$ is differentiable and strictly convex.

Fix~$|\theta|\le1$. Put~$p=g'(\theta)$, $P(z)=z_2-\theta z_1$, $\ell(z)=z_1 g(\theta)+p P(z)$ and
\begin{equation*}
 \en(v)=g(\theta+v)-g(\theta)-pv\,,\qquad
 \dd_\theta(v)=\tfrac12\big(\en(v)+\en(-v)\big)\,.
\end{equation*}
For real~$s\ge1$ define the cost, width and slope scales by
\begin{equation}\label{eq:Q}
 s\dd_\theta(Q_s^2/s)=Q_s\,,\quad Q_s>0\,,\qquad W_s=Q_s^2\,,\qquad u_s=W_s/s\,.
\end{equation}
The subscript on~$Q,W,u$ denotes length. All three depend on~$\theta$. The equation has a unique positive solution since~$\dd_\theta(v)/\sqrt v$ increases strictly from zero to infinity on~$(0,\infty)$.

Let~$D_m(i,j)$ be the minimum cost from~$(0,i)$ to~$(m,j)$ within the strip between the two columns, omitting vertical edges on its faces. Use integers~$m\ge2$ and set
\begin{equation}\label{eq:F}
 F_m(i)=\min_{j\in\Z}\{D_m(i,j)-p(j-i)\}\,,\qquad U_m(i)=F_m(i)-F_m(0)\,.
\end{equation}
The terminal credit uses the exact tangent throughout. Choose one sequence of integers~$M_n$ with~$M_n/n\to\infty$ and write
\begin{equation}\label{eq:X}
 X_n(i/W_n)=U_{M_n}(i)/Q_n\qquad(i\in\Z)\,,
\end{equation}
with linear interpolation. Thus~$X_n$ has centered increments. In the following test take a fixed finite set~$I\subset(-\infty,x]$ containing~$x$, any real prices~$(f_z)_{z\in I}$ and~$y>x$. Our hypothesis is
\begin{equation}\label{M}\tag{M}
 \E\left[(X_n(y)-X_n(x))
 \left(\min_{z\in I}\{f_z+X_n(z)\}-X_n(x)\right)\right]\longrightarrow0\,.
\end{equation}
One can set~$f_x=0$. The negative of the second factor is then the saving from the other offers. Only the mean of the product is tested.

\subsection{The results}

Let~$\sigma_n^2=\E[X_n(1)^2]$. When~$\sigma_n>0$ put~$a_n=(\sigma_n^2/2)^{1/3}$ and~$b_n=a_n^2$. Send a lattice site~$u$ to~$(x,s)=(P(u)/(a_n W_n),u_1/n)$ and~$v$ to~$(y,t)$ by the same rule. The field of rewards is
\begin{equation}\label{eq:field}
 K^{(n)}(x,s;y,t)=\frac{\ell(v-u)-T(u,v)}{b_n Q_n}\,.
\end{equation}
Interpolate linearly in the two spatial coordinates on pairs of columns, then in the column times at fixed spatial coordinates. Write~$\LL$ for the directed landscape~\cite{DOV}.

\begin{maintheorem}\label{th:A}
Assume the estimates of Section~\ref{sec:input} and~\eqref{M}. Then~$0<c\le\sigma_n\le C$ for large~$n$ and
\begin{equation}\label{eq:limit}
 K^{(n)}\Longrightarrow\LL\quad\text{in } C_{\mathrm{loc}}\big(\{(x,s;y,t)\in\R^4:s<t\}\big)\,.
\end{equation}
Locally uniformly for~$v\in\R$ and~$r>0$,
\begin{equation}\label{eq:ratios}
 \frac{\en(vu_n)}{\dd_\theta(u_n)}\longrightarrow v^2\,,\qquad
 \frac{Q_{rn}}{Q_n}\longrightarrow r^{1/3}\,.
\end{equation}
These assertions hold also along sequences~$\theta=\theta_n$ for which~\eqref{M} holds.
\end{maintheorem}

The ratios allow slowly varying factors. To fix the units, let~$\delta,\zeta>0$. Assume~$M_n\asymp n^{1+\zeta}$ and that
\begin{equation}\label{Mr}\tag{M$_\delta$}
 \left|\E\left[(X_n(y)-X_n(x))
 \left(\min_{z\in I}\{f_z+X_n(z)\}-X_n(x)\right)\right]\right|\le C n^{-\delta}
\end{equation}
for arbitrary prices and all such lists on the grid~$W_n^{-1}\Z\cap[-n^\delta,n^\delta]$, including~$x,y$. The list may now grow with~$n$.

\begin{maintheorem}\label{th:B}
Assume the estimates of Section~\ref{sec:input} and~\eqref{Mr} at one fixed~$\theta$. Then~$\sigma_n\to\sigma>0$, $g''(\theta)$ exists and
\begin{equation}\label{eq:physical}
 0<g''(\theta)<\infty\,,\qquad Q_n^3/n\longrightarrow 2/g''(\theta)\,.
\end{equation}
Thus~\eqref{eq:limit} holds with~$\sigma$ and~$(2n/g''(\theta))^{1/3}$ in place of~$\sigma_n$ and~$Q_n$. Under uniform assumptions on an interval, $\sigma$ and~$g''$ are H\"older continuous there.
\end{maintheorem}

The tests can be deduced from a special case of the response estimate in~\cite[Theorem~22.1]{P}. It suffices to compare one group with a single site, integrate with constant weight, and subtract the result for a single offer. Section~\ref{sec:P} gives the reduction. This is the point at which the long argument in~\cite[Sections~24--31]{P} enters if one starts with the weight law. We do not need the Gaussian approximation of~\cite[(22.15)]{P} or the conclusions on curvature in that paper.

\subsection{W
… [1802 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:48:14</summary>

````text
<current_time_reminder>It is 2026-12-13 18:48:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:48:20*

````text
exec
await eval(load("k"))("grep -nE '\\\\newlabel\\{(w:neg|w:eqv|w:growth|g:upper|g:below|g:above|g:hits|d:positive|d:amp|u:timeR|h:sizes|h:long|h:beta|R|h:resp)\\}' ../book/**/planar.aux; grep -n -A6 '^\\\\begin{theorem}.*w:natural' ../../planar.tex; cat ../book/STYLE.md|head -1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

170:\newlabel{u:timeR}{{6.5}{19}{}{equation.115}{}}
351:\newlabel{w:eqv}{{14.1}{43}{}{equation.267}{}}
352:\newlabel{w:neg}{{14.2}{43}{}{equation.268}{}}
353:\newlabel{w:growth}{{14.3}{43}{}{equation.269}{}}
441:\newlabel{d:amp}{{18.9}{55}{}{equation.338}{}}
449:\newlabel{d:positive}{{18.7}{57}{}{proposition.345}{}}
457:\newlabel{g:upper}{{19.4}{57}{Uniform comparison with the norm}{equation.352}{}}
462:\newlabel{g:below}{{19.7}{58}{}{equation.357}{}}
463:\newlabel{g:above}{{19.8}{58}{}{equation.358}{}}
469:\newlabel{g:hits}{{19.12}{59}{}{equation.364}{}}
535:\newlabel{h:sizes}{{22.1}{71}{Layers and tilts}{equation.419}{}}
536:\newlabel{h:long}{{22.2}{71}{Layers and tilts}{equation.420}{}}
543:\newlabel{h:resp}{{22.8}{72}{The comparison}{equation.427}{}}
545:\newlabel{R}{{22.9}{72}{Response}{equation.429}{}}
557:\newlabel{h:beta}{{22.14}{73}{Exchanging distance for Gaussian variance}{equation.438}{}}
1879:\begin{theorem}\label{w:natural}
1880-Under~\eqref{U}, uniformly for~$n\ge1$,
1881-\begin{equation}\label{w:eqv}
1882- \Var[T_{n,t}]\asymp R(n,t)^2\asymp\Rbar(n,t)^2\,.
1883-\end{equation}
1884-For some~$\eta>0$ and all sufficiently large~$n$,
1885-\begin{equation}\label{w:neg}
House style article, letter 11pt Latin Modern CM, microtype, 1.05in margins, dark blue links, compact abstract with source status, table of contents by section after title. Part I statement, deduction and proof ideas, Parts II onwards details, consequences, appendices. Place headline theorem at opening. Short opening paragraphs at parts and sections. Standard heading sizes. Global numbers by section. A few useful vector figures and tables. Color only as additional key in diagrams. Running title and page header with thin rule. Keep theorem statements short, test shape and vocabulary. No long lists except tests, inductions, and hypotheses. Short names grounded in probability and geometry, exact proof addresses. Prose as in developer instructions, no semicolons or explanatory colons. No page quota.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:48:20</summary>

````text
<current_time_reminder>It is 2026-12-13 18:48:20 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:48:24 UTC

The new argument separates two claims. A vanishing covariance gives the landscape limit in units defined by the norm. A power bound on that covariance would fix the units and give a positive second derivative of the shape at the chosen direction. I’m keeping those hypotheses separate because the first still allows a slowly varying factor.

*Tool call — 2026-12-13 18:49:12*

````text
exec
await eval(load("mw"))(2,String.raw`\section{Estimates on the lattice}\label{sec:input}

Here are the precise inputs from the companion manuscript~\cite{P}. We state them in the units of~\eqref{eq:Q}. Write~$Z$ for a variable with a uniform stretched exponential tail, $\PP(Z>v)\le C\exp(-c v^\omega)$ for~$v\ge1$. We take~$Z\ge1$. The variable, the positive constants~$c,C$ and the exponent~$\omega>0$ may change at each use. All estimates are uniform on the bounded slope intervals in question. We put~$h_s=\nearest{s\theta}$, rounding ties by the same rule throughout.

\paragraph{The norm and the scales.}
We assume strict convexity, differentiability of~$g$ with locally~$1/2$-H\"older derivative, and the doubling estimate of~\cite[Theorem~18.1]{P} for the measure~$\diff g'$. The estimates of~\cite[(6.5), Theorem~14.1, Corollary~18.3]{P} give~$Q_s\ge c s^{1/4}$, and for~$s\ge r\ge1$
\begin{equation}\label{eq:growth}
 1\le Q_s/Q_r\le\sqrt{s/r}\,,\qquad
 c(s/r)^{\beta_-}\le Q_s/Q_r\le C(s/r)^{\beta_+}\,,\quad
 0<\beta_-\le\beta_+<1/2\,.
\end{equation}
In particular~$u_s$ is nonincreasing and tends to zero at a power rate. For some~$1<\alpha_-\le\alpha_+<\infty$ and~$0<v\le w\le u_*$,
\begin{equation}\label{eq:shape}
 \en(\pm v)\asymp\dd_\theta(v)\asymp v\big(g'(\theta+v)-g'(\theta-v)\big)\,,\qquad
 c(w/v)^{\alpha_-}\le\frac{\dd_\theta(w)}{\dd_\theta(v)}
 \le C(w/v)^{\alpha_+}\,.
\end{equation}
We will use~$s\en(z/s)\le C(1+|z|/W_s)^{\alpha_+} Q_s$ as in~\cite[(19.4)]{P}. We also assume the cheap crossing estimate~\cite[(14.2)]{P}. For large integers~$n$,
\begin{equation}\label{eq:cheap}
 \PP\big(T(0,(n,h_n))<ng(\theta)-c Q_n\big)\ge c\,.
\end{equation}

\paragraph{Uniform costs.}
Write~$D(u,v)$ for the strip minimum between its two endpoints and~$T(\pi)$ for the cost of a walk, with multiplicity. We use~\cite[Proposition~18.4, Lemmas~19.1--19.2]{P}. For all walks starting in any given rectangle of side lengths~$s,W_s$ in coordinates~$(u_1,P(u))$, their displacements~$z$ satisfy
\begin{equation}\label{eq:walk}
 \ell(z)-T(\pi)\le C\big(Z+(z_1)_+/s\big)Q_s-c|P(z)|/Q_s\,.
\end{equation}
We can prescribe the terminal rectangle instead. For each fixed pair of bounded physical slope with columns at least two apart, $0\le D-T\le Z$. Finally take a time window of length~$8s$, $s\ge2$, and a line of slope~$\theta$. Denote the vertical offset of~$u$ from the line by~$Y(u)$. Uniformly for all pairs in the window with~$l=v_1-u_1\in[s,4s]$ and~$|w|=|P(v-u)|\le u_* l$, and for either~$S=T$ or~$S=D$,
\begin{equation}\label{eq:window}
 |S(u,v)-\mg(v-u)|\le\eps l\en(w/l)
        + C_\eps Q_s\left(Z+\log\left(2+\frac{|Y(u)|+|Y(v)|}{W_s}\right)\right)^{C_\eps}\,.
\end{equation}
Here~$\eps>0$ is arbitrary and fixed, and~$u_*$ may be decreased.

\paragraph{Paths and profiles.}
We use~\cite[Proposition~19.3 and Theorem~19.4]{P}. For free geodesics to~$(m,h_m)$ and for minimizers of~$F_m(0)$, all visits~$z$ to a given column~$s$, $1\le s\le m$, satisfy
\begin{equation}\label{eq:hits}
 |P(z)|\le Z W_s\,.
\end{equation}
We have~$|F_m(0)-m(g(\theta)-p\theta)|\le Z Q_m$. On any given interval of length~$w>0$ the linear interpolation satisfies
\begin{equation}\label{eq:holder}
 |U_m(x)-U_m(y)|\le Z w^{1/4}|x-y|^{1/4}
\end{equation}
simultaneously for all pairs in the interval. In particular every finite moment norm of an increment is bounded by the square root of its length times a constant. These estimates also give the integrability used below. Minima for the nearby terminal tilts exist, since strict convexity gives~$|p|<\mg(0,1)$ uniformly, and~\eqref{eq:walk} at a large fixed scale gives a linear lower bound after a sufficiently small tilt change. For fixed endpoints one can restrict to finite balls by the norm lower bound and the point estimate of~\cite[Theorems~6.1 and~14.1]{P}, summing over sites and using lattice symmetry. Erase loops to attain each minimum.

\subsection{Two consequences}

The first estimate compares different lengths in the same environment. The second localizes a boundary optimization, including when the boundary is Brownian.

\begin{lemma}\label{lem:length}
For~$m\ge s\ge2$, $1\le w\le W_s$ and~$1\le A\le s^{c_0}$ with~$c_0>0$ small,
\begin{equation}\label{eq:length}
 \E\max_{|i|\le w}|U_m(i)-U_s(i)|
 \le C A^C w/Q_s+C\sqrt w\exp(-c A^\omega)\,.
\end{equation}
\end{lemma}

\begin{proof}
We give the scale changes in the ordering argument of~\cite[Proposition~4.1]{B}. A path to column~$m$ can be split at the first visit to column~$s$. Its optimal continuation may return to earlier columns. Thus, after subtracting~$pi$ from~$F_m(i)$, one minimizes~$D_s(i,j)+f(j)$ over~$j$, with a continuation cost~$f$ independent of~$i$. Indeed any such concatenation is admissible and any first visit gives an admissible prefix. For~$m=s$ just take~$f(j)=-pj$.

For~$i<i'$ the difference~$D_s(i',j)-D_s(i,j)$ is nonincreasing in~$j$ by exchanging tails at an intersection. The increment of a minimum lies between the values of this difference at the two optimizing heights. Reversed optimizing heights can be exchanged, with no change in either minimum. In particular if the two extreme starts admit optimizing heights in one band, all intermediate starts do too.

Take the band~$|j-s\theta|\le 3A W_s$. For~$F_m,F_s$ the optimizers at the extreme starts have first visits in this band except with probability~$C\exp(-cA^\omega)$ by~\eqref{eq:hits}. To enclose the band, use the two prices~$-p_\pm j$ where
\begin{equation*}
 p_\pm=p\pm C_0 A^{\alpha_+}/Q_s\,.
\end{equation*}
For the plus sign at the lowest start, all endpoints at or below the band top have displacement~$P(z)\le4A W_s$. By~\eqref{eq:walk} their costs after subtracting~$\ell(z)+(p_+-p)P(z)$ are at least~$-(C+4C_0)A^{1+\alpha_+}Q_s$, except with the stated probability. Testing displacement nearest~$8A W_s$ costs at most~$(C'-7C_0)A^{1+\alpha_+}Q_s$ by~\eqref{eq:window} and the norm bound. Here take the random error in~\eqref{eq:window} at most~$C A^{1+\alpha_
… [996 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:49:12</summary>

````text
<current_time_reminder>It is 2026-12-13 18:49:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:49:33*

````text
exec
await eval(load("mw"))(2,String.raw`
Let~$B^\lambda$ be two-sided Brownian motion of variance parameter~$\lambda^2$ started from zero, independent of all edges. Allow~$0\le\lambda\le C$. Use transverse indices measured from~$h_s$ at the other face and put
\begin{align}
 L_s(i,j)&=\ell(s,h_s+j-i)-D_s(i,h_s+j)\,,\label{eq:L}\\
 G_s(i;B^\lambda)&=\sup_{j\in\Z}\{L_s(i,j)-B^\lambda(j)+B^\lambda(i)\}\,.\label{eq:G}
\end{align}
The increments of the Brownian input make~$G_s$ stationary in~$i$. At~$\lambda=0$ it equals~$s(g(\theta)-p\theta)-F_s(i)$.

\begin{lemma}\label{lem:local}
For each~$i$, $|G_s(i;B^\lambda)|\le Z Q_s$. Except with probability~$C\exp(-c A^\omega)$, $A\ge1$, every maximizing path stays in~$|P(z)-i|\le A W_s$ and every maximizing index satisfies~$|j-i|\le A W_s$. For~$1\le r<\infty$ the gain admits an approximation with~$L^r$ error~$C_r Q_s\exp(-c_r A^\omega)$ measurable in the edges and Brownian increments inside~$|P-i|\le 2 A W_s$.
\end{lemma}

\begin{proof}
Test~$j=i$ for a lower bound by~\eqref{eq:window}. For the upper bound use~\eqref{eq:walk}, and by Brownian scaling take
\begin{equation*}
 |B^\lambda(j)-B^\lambda(i)|\le Z Q_s+\tfrac c4 |j-i|/Q_s
\end{equation*}
simultaneously, with~$c$ from~\eqref{eq:walk}. The random constant has an exponential tail by the Brownian bound with negative drift. This proves attainment and the endpoint bound.

At a visit~$z$ split the path. Apply~\eqref{eq:walk} to the prefix and again from the cell containing the visit to the suffix. For the latter use a constant~$Z(1+\log(2+|k|))^C$ in transverse cell~$k$, counting from~$i$ in units~$W_s$. One~$Z$ suffices by summation. The two linear losses control both~$|j-i|$ and~$|P(z)-i|$ up to rounding. Absorb the Brownian term and then the logarithmic factor in half the remaining loss in~$|P(z)-i|$, at cost~$C Z^C Q_s$. This proves the path bound. In the last assertion~$P$ refers to the transverse coordinate for edges and to the Brownian index for increments. Restrict both optimizations to the indicated tube and clip the result at~$\pm A Q_s$. The clipped value agrees except with the stated type of probability, and the moment assertion follows by H\"older's inequality. At bounded widths use prescribed paths or enlarge the tube by a fixed factor.
\end{proof}`,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:49:33</summary>

````text
<current_time_reminder>It is 2026-12-13 18:49:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:49:39*

````text
exec
await eval(load("k"))("wc -w mean/src/*.tex; date -u; curl -sSf --max-time 6 https://mempool.space/api/tx/33ecc75b8ff11b516ad7fa1c4c0e3831f2e76d8cc4f7a3dc347d1787fdd3b5c6/status; echo;curl -sSf --max-time 6 https://mempool.space/api/tx/fdf8f872e8632ec213b8188e05e0b8aaa3ae9d9ada69ef84fa3f82d3d54a8831/status;echo;curl --max-time 6 -sSf https://mempool.space/api/blocks/tip/height;echo")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

  177 mean/src/00.tex
  909 mean/src/01.tex
 1075 mean/src/02.tex
 2161 total
Sun Dec 13 18:49:39 UTC 2026
{"confirmed":true,"block_height":980012,"block_hash":"000000000000000000015f6a7d81808b843507bdb623c040af2caa16876be5c7","block_time":1797187469}
{"confirmed":true,"block_height":980011,"block_hash":"00000000000000000000afddff2dfb2c86f1a8ee80146bdbbabadb4dc8df75a5","block_time":1797187210}
980013

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:49:39</summary>

````text
<current_time_reminder>It is 2026-12-13 18:49:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:49:42*

````text
exec
text(await tools.web__run({search_query:[{q:"Levy's characterization continuous martingale quadratic variation Brownian motion theorem proof lecture notes stochastic calculus university pdf"}],response_length:"short"}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Theorem (Lévy; Martingale Characterization of Brownian Motion). If \(M\) is any continuous local \((\mathcal{F}_t)\)-martingale with \(M_0=0\) and quadratic variation \(t\), then \(M\) is an \((\mathcal{F}_t)\)-Brownian motion. (https://www.ma.imperial.ac.uk/~bin06/M3A22/2016/2014/m3a22l23.pdf#page=3)
citeturn195search12 [wordlim: 200] Published: 12.1 years ago; Crawled: 11 months ago; Theorem (Lévy; Martingale Characterization of Brownian Motion). If \(M\) is any continuous local \((\mathcal{F}_t)\)-martingale with \(M_0=0\) and quadratic variation \(t\), then \(M\) is an \((\mathcal{F}_t)\)-Brownian motion. ... The theory above extends to continuous martingales (bounded continuous martingales in general, but we work on a finite time-interval \([0,T]\), so continuity implies boundedness).
--------------------------------------------------------------------------------
A Brief Introduction to Stochastic Calculus (https://www.columbia.edu/~mh2078/FoundationsFE/IntroStochCalc.pdf#page=2)
citeturn195search13 [wordlim: 200] Published: 10.2 years ago; Crawled: last year; A Brief Introduction to Stochastic Calculus ... Note that any continuous stochastic process or function\(^1\) that has non-zero quadratic variation must have infinite total variation where the total variation of a process, \(X_t\), on \([0,T]\) is defined as ... **Theorem 2 (Levy’s Theorem)** *A continuous martingale is a Brownian motion if and only if its quadratic variation over each interval \([0,t]\) is equal to \(t\).
--------------------------------------------------------------------------------
9.7 Characterizations (https://web.stanford.edu/~zyin/Theorems.pdf#page=37)
citeturn195search14 [wordlim: 200] Published: 11.2 years ago; Crawled: 8 months ago; *Quadratic variation* (c.f. [8] p.7): Suppose \(X_t\) adapted to \(\mathcal{F}_t^+\) is continuous such that \(X_t\) is a martingale and \(X_t\) has quadratic variation \(t\) on \([0,t]\). ... *Characterization function:* If \(X_t\) is a process adapted to \(\mathcal{F}_s^+\), then \(X_t\) is a Brownian motion if and only if for any \(0<s<t\), the conditional expectation ... 37. *martingale representation theorem:* Suppose \(X_t\) is a continuous \(L^2\) martingale adapted to \(\mathcal{F}_t^+\).
--------------------------------------------------------------------------------
Math 622 - Lecture notes (https://sites.math.rutgers.edu/~tmp140/courses/Spring2016/622-Notes.pdf#page=34)
citeturn195search15 [wordlim: 200] Published: 1.2 years ago; Some remarks about Girsanov theorem ... We all know the Levy’s characterization of Brownian motion: continuous martingale with
quadratic variation on [0, t] equals to t. ... Proof. ... Levy’s processes and Stochastic Calculus by David Applebaum.
--------------------------------------------------------------------------------
Math 6810 (Probability) (https://itservices.cas.unt.edu/~allaart/6810/6810-notes-chap5.pdf#page=6)
citeturn1
… [12182 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:49:43</summary>

````text
<current_time_reminder>It is 2026-12-13 18:49:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:50:22*

````text
exec
await eval(load("mw"))(3,String.raw`\section{A spatial martingale}\label{sec:mart}

For integers~$h\ge1$ abbreviate~$\Delta_h U_m(i)=U_m(i+h)-U_m(i)$. We first estimate the fluctuations of the sum of the squares of consecutive increments. This uses only the estimates in Section~\ref{sec:input}.

\begin{lemma}\label{lem:squares}
For some~$\gamma>0$, whenever~$kh\le W_m$,
\begin{equation}\label{eq:squares}
 \left\|\frac1{kh}\sum_{l=0}^{k-1}(\Delta_h U_m(i+lh))^2
             -\frac{\E[U_m(h)^2]}h\right\|_{L^2}
 \le C k^{-\gamma}\,.
\end{equation}
\end{lemma}

\begin{proof}
Compare two increments of length~$h$ with left endpoints a distance~$d$ apart, $h\le d\le W_m$. Put~$D=d/h$. Take~$D$ large since bounded ratios require only~\eqref{eq:holder}. Choose an integer~$s\le m$ with~$W_s\asymp\sqrt{hd}$ by~\eqref{eq:growth}, using the first width at least~$\sqrt{hd}$. Then~$s\ge c\sqrt D$ since~$W_s\le Cs$. Apply~\eqref{eq:length} at each pair after translation, with~$A=D^\epsilon$ for small fixed~$\epsilon>0$. After division by~$\sqrt h$, the error in~$L^1$ is at most
\begin{equation*}
 C A^C\sqrt{h/W_s}+C\exp(-c A^\omega)\le C D^{-c_1}\,.
\end{equation*}
Uniform eighth moments from~\eqref{eq:holder} give a power bound in~$L^4$ by interpolation.

Use Lemma~\ref{lem:local} at zero variance for the two gains forming each short-strip increment. This costs at most~$C D^{1/4}\exp(-c A^\omega)$ in~$L^4$ after normalization. The resulting variables are independent since~$h+4A W_s<d$ for large~$D$ (Figure~\ref{fig:tubes}). Thus
\begin{equation*}
 \left|\Cov\left(\frac{(\Delta_h U_m(i))^2}h,
                  \frac{(\Delta_h U_m(i+d))^2}h\right)\right|\le C D^{-c_2}
\end{equation*}
by H\"older's inequality. Sum these covariances, using~\eqref{eq:holder} on the diagonal and decreasing~$c_2$ below one. This proves~\eqref{eq:squares}.
\end{proof}

\begin{figure}[htb]
\centering
\begin{tikzpicture}[x=1.03cm,y=.9cm,font=\small]
 \foreach \b in {0,2.1}{
  \fill[window] (0,\b) rectangle (4.4,1.34+\b);
  \draw[thin,guide] (0,\b)--(4.4,\b)--(4.4,1.34+\b)--(0,1.34+\b);
  \draw[pathA] (0,.5+\b)--(.67,.42+\b)--(1.02,.58+\b)--(1.42,.4+\b)--(2.12,.62+\b)--(2.54,.59+\b)--(3.47,.85+\b)--(4.4,.74+\b);
  \draw[pathB] (0,.84+\b)--(.6,.9+\b)--(1.23,.7+\b)--(1.81,.85+\b)--(2.12,.62+\b);
  \node[markpoint] at (0,.5+\b){};
  \node[markpoint] at (0,.84+\b){};
 }
 \draw[thin] (0,-.17)--(0,3.61) (4.4,-.17)--(4.4,3.61) (10,-.17)--(10,3.61);
 \draw[trace] (4.4,.74)--(5,.91)--(5.75,.72)--(6.32,1.26)--(6.5,1.12)--(7.43,1.73)--(8.7,1.5)--(10,1.93);
 \draw[trace] (4.4,2.84)--(5.48,2.57)--(6,2.67)--(6.85,2.01)--(7.43,1.73);
 \draw[<->,>=Stealth] (-.38,.5)--node[left]{$h$}(-.38,.84);
 \draw[<->,>=Stealth] (-1,.5)--node[left]{$d$}(-1,2.6);
 \foreach \x/\lab in {0/0,4.4/s,10/m}{\node[below] at (\x,-.17){$\lab$};}
 \node[guide] at (2.2,1.72){$W_s\asymp\sqrt{hd}$};
\end{tikzpicture}
\caption{A schematic in transverse coordinates. Each shaded tube is wide enough for a pair of starts a distance~$h$ apart. The two short-strip comparisons use disjoint edges. Paths in the full strip can meet later, as indicated in gray. The short paths need not be prefixes of the long ones.}\label{fig:tubes}
\end{figure}

\begin{proposition}\label{prop:BM}
Under~\eqref{M}, along every subsequence on which~$\sigma_n\to\sigma$, the processes~$X_n$ converge in law locally uniformly to~$B^\sigma$, allowing the value~$\sigma=0$.
\end{proposition}

\begin{proof}
The estimates~\eqref{eq:holder} give tightness and convergence of all finite-dimensional moments along any further subsequence with a limit~$X$. This process has stationary increments, by translations on the grid, and~$X(0)=0$. Write~\eqref{M} in the limit. Differentiate in~$f_x$ from the right at zero. The difference quotients of the minimum are bounded by one, so
\begin{equation*}
 \E\left[(X(y)-X(x))\one_{\{X(z)-X(x)>-f_z,\ z\in I\setminus\{x\}\}}\right]=0\,.
\end{equation*}
The upper orthants generate the Borel sets. By a monotone class argument the increment has zero conditional mean given all earlier differences. In particular~$X(a+t)-X(a)$, $t\ge0$, is a continuous martingale in its natural filtration for every~$a\in\R$.

Orthogonality and stationarity of increments imply~$\E[X(t)^2]=\sigma^2|t|$, by additivity on positive arguments and continuity. On~$[a,a+t]$, $t>0$, use~$k$ equal subintervals. For fixed~$k$ approximate their lengths on the lattice by~$h=\nearest{W_n t/k}$ and the initial site by~$\nearest{aW_n}$. We have~$kh\le W_{M_n}$ eventually by~\eqref{eq:growth}. Pass~\eqref{eq:squares} to the limit using the moment bounds. The sum of squared increments differs from~$\sigma^2 t$ by at most~$Ct k^{-\gamma}$ in~$L^2$. Thus the quadratic variation of the martingale is~$\sigma^2 t$ at each time, hence simultaneously by continuity. L\'evy's characterization gives Brownian motion on each translated interval, with the zero case immediate. This determines the law on the whole line.
\end{proof}`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:50:22</summary>

````text
<current_time_reminder>It is 2026-12-13 18:50:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:51:12*

````text
exec
await eval(load("mw"))(4,String.raw`\section{Passage to a random kernel}\label{sec:compact}

In this section allow any units~$a_n,b_n$ bounded above and below by positive constants. Along a subsequence take~$a_n\to a$, $b_n\to b$ and
\begin{equation}\label{eq:q}
 \frac{Q_{tn}}{Q_n}\longrightarrow q(t)\,,\qquad
 \frac{\en(vu_n)}{\dd_\theta(u_n)}\longrightarrow H(v)
\end{equation}
locally uniformly for~$t>0,v\in\R$. Such subsequences exist by~\eqref{eq:growth}, convexity and~\eqref{eq:shape}. The first two inequalities in~\eqref{eq:growth} control the modulus of continuity of the scale ratios. The limit~$q$ satisfies the same ratio bounds at all positive times, with~$q(1)=1$. Set~$\bar H(v)=(H(v)+H(-v))/2$. From~\eqref{eq:Q},
\begin{equation}\label{eq:pin}
 \bar H(1)=1\,,\qquad t\bar H(q(t)^2/t)=q(t)\quad(t>0)\,.
\end{equation}

Write~$K_{s,t}(x,y)=K(x,s;y,t)$ and~$K_t=K_{0,t}$. As in~\cite{L}, composition means
\begin{equation}\label{eq:comp}
 K_{s,t}(x,y)=\sup_z\{K_{s,u}(x,z)+K_{u,t}(z,y)\}\qquad(s<u<t)\,.
\end{equation}
The next lemma records the estimates needed before we know the powers of~$t$.

\begin{lemma}\label{lem:compact}
The fields~\eqref{eq:field} are tight. Every limit~$K$ is stationary under space and time translations, has independent restrictions to time intervals with disjoint interiors, and satisfies~\eqref{eq:comp} and the spatial regularity bound~\cite[(2.5)]{L}. For~$t>0$ the kernels
\begin{equation}\label{eq:unit}
 J_t(x,y)=K_t(q(t)^2 x,q(t)^2 y)/q(t)
\end{equation}
satisfy the uniform bounds and approximation below.
\end{lemma}

For~$x$ in any one unit interval, simultaneously for~$y\in\R$,
\begin{equation}\label{eq:lin}
 J_t(x,y)\le C Z-c|x-y|\,,\qquad
 J_t(x,y)\ge -C Z(1+|x-y|)^C\,.
\end{equation}
For a finite list with~$|x-y|\le R$, $R\ge1$, one can couple the values to increasing functions of independent real variables, each variable labeled by a deterministic position. For a pair starting at~$x$ only labels within~$C R^C$ of~$x$ are used. With any prescribed accuracy~$\eps>0$, all the approximations are at most the true values plus~$\eps$ except with probability~$\eps$. For the reverse inequalities on any one unit interval of starts the failure probability is at most~$\eps+C\exp(-cR^\omega)$. Constants are independent of the list.

\begin{proof}
\step{Tightness}
We specify the changes to the proof of~\cite[Lemma~8.1]{L}. Work with~$|x|,|y|\le R$, $R\ge1$, on a compact time range with duration bounded below. Moment norms of each normalized value are bounded by~$C_r(1+R)^C$ by~\eqref{eq:window}. To move one initial site~$u$ to~$u'$ use the least integer~$l\ge2$ with
\begin{equation*}
 l\ge |u_1-u'_1|\,,\qquad W_l\ge |P(u-u')|\,.
\end{equation*}
It follows by minimality and~\eqref{eq:growth} that
\begin{equation*}
 Q_l/Q_n\le C\big(|x-x'|^{1/2}+|s-s'|^{\beta_-}\big)
\end{equation*}
for distinct lattice sites. Indeed if the temporal condition sets~$l$, use the power bound for~$l\le n$ and bounded time ratios above~$n$. If the spatial condition sets it, consecutive widths have bounded ratio. For~$l=2$ one of the two lattice displacements has size at least one, in time or, for equal times, in height. If the remaining duration from the earlier start is at most~$4l$, use the individual moment bounds.

Otherwise cut the two geodesics at their first visits to the column~$3l$ beyond the earlier start. A chord slope~$\theta'$ differs from~$\theta$ by at most~$C R u_n\le C'R u_l$. This implies
\begin{equation}\label{eq:change}
 Q_l(\theta')\le C(1+R)^C Q_l(\theta)\,.
\end{equation}
In fact the mass of~$\diff g'$ on an interval of radius~$u_l$ at~$\theta$ is at most~$C(1+R)^C$ times the mass at~$\theta'$ by repeated doubling. Work on a fixed enlarged chart, stopping as soon as the first interval is covered. Apply~\eqref{eq:shape} at radius~$u_l$. If~$Q_l(\theta')>Q_l(\theta)$, convexity gives~$\dd_{\theta'}(v u_l)\ge v\dd_{\theta'}(u_l)$ for~$v\ge1$. Substitution in~\eqref{eq:Q} proves~\eqref{eq:change}. Bounded lengths follow by compactness.

Estimate~\eqref{eq:hits} at the actual chord slopes now bounds the transverse displacements from either start to either visit by~$C(1+R)^C Z W_l$. Join each start to the other visit and retain the suffix. By~\eqref{eq:window} all four connection costs after tangent subtraction are bounded in absolute value by~$C(1+R)^C Z'Q_l$. When the small-slope restriction fails, $l\le C(1+R)^C Z^C$ since~$u_l$ decreases at a power rate. Use prescribed paths in that case, summing exponential tail bounds over all sites in the resulting ball. Explicitly, on~$Z\le v$ the ball has radius at most~$C(1+R)^Cv^C$, so its maximum edge weight is below a larger such polynomial except with probability~$C\exp(-cv)$. This proves the increment bound
\begin{equation}\label{eq:moment}
 C_r(1+R)^C\big(|x-x'|^{1/2}+|s-s'|^{\beta_-}\big)
 \qquad\text{in } L^r\,.
\end{equation}

Central reflection and reversal treat the other endpoint. Interpolation preserves the bounds since the spatial rounding error contributes~$O(1/Q_n)$ in~\eqref{eq:moment}, absorbed by the modulus between distinct grid times by~\eqref{eq:growth}. Use linearity within a mesh interval. Kolmogorov's criterion in four variables gives tightness. For any smaller positive H\"older exponent than~$\beta_-$ take~$r$ large. The resulting moments on bounded boxes grow polynomially in~$R$, giving~\cite[(2.5)]{L} by summation on unit spatial intervals.

\step{Composition and localization}
Strip replacement holds uniformly in probability on compact sets by the tail of~$D-T$ and a polynomial count. Lattice translations give stationarity. To obtain independence, round each time to the same column at every occurrence and use strip costs, whose edge sets on adjacent intervals are disjoint. Pass first to finite lists, then to entire restrictions by continuity.

For fixed~$t$ pass~\eqref{eq:walk} and~\eqref{eq:window} to the limit at scale~$tn$, using a line through the middle of the initial interval. One obtains
… [2188 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:51:12</summary>

````text
<current_time_reminder>It is 2026-12-13 18:51:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:51:32*

````text
exec
await eval(load("mw"))(4,String.raw`
\subsection{The invariant profile}

For a function~$f$ put~$f^\circ=f-f(0)$ and~$\K_t^* f(x)=\inf_y\{f(y)-K_t(x,y)\}$. Continue along a subsequence as in~\eqref{eq:q} with~$\sigma_n\to\sigma$ and~$K^{(n)}\Rightarrow K$.

\begin{lemma}\label{lem:inv}
Under~\eqref{M}, $\sigma>0$. With the units of Theorem~\ref{th:A}, if~$B$ is independent Brownian motion of variance two started at zero,
\begin{equation}\label{eq:inv}
 (\K_t^* B)^\circ\law B\qquad(t>0)\,.
\end{equation}
\end{lemma}

\begin{proof}
For now keep the arbitrary units, including if~$\sigma=0$. Let~$V_R=(\K_R^*0)^\circ$. At fixed~$R>0$ the centered strip profile~$U_{\nearest{nR}}(a_n W_n\,\cdot)/(b_n Q_n)$ converges to~$V_R$ locally uniformly in law. Indeed the tilted cost after subtraction of its deterministic linear term is minus the largest strip reward. Localize the endpoint at each of finitely many starts by~\eqref{eq:hits}, use field convergence and strip replacement, and then~\eqref{eq:holder} for tightness. In particular
\begin{equation}\label{eq:Vmom}
 \left\|\sup_{|x|\le l}|V_R(x)|\right\|_{L^r}\le C_r\sqrt l\qquad(l>0)\,.
\end{equation}
Compare to length~$M_n$ in~\eqref{eq:length}. On any fixed compact interval, the limiting upper bound on the expected normalized difference is at most~$C A^C/q(R)+C\exp(-c A^\omega)$ for fixed~$A$ and large~$R$. Send~$R$ and then~$A$ to infinity. By Proposition~\ref{prop:BM},
\begin{equation*}
 V_R\Longrightarrow B^\lambda\,,\qquad \lambda=\sigma\sqrt a/b\,.
\end{equation*}
Composition and independence give~$V_{t+R}\law(\K_t^*\widehat V_R)^\circ$ with an independent copy~$\widehat V_R$. Pass to the limit at fixed~$t$. Indeed~\eqref{eq:Vmom} on dyadic intervals gives a tight bound for~$|\widehat V_R(y)|/(1+|y|)^{3/4}$, and~\eqref{eq:lin} localizes the minima. Thus the centered backward action preserves~$B^\lambda$.

If~$\sigma=0$ this says that~$S_t=\sup_y K_t(x,y)$ is constant in~$x$ almost surely. By~\eqref{eq:comp}, its mean and variance add over independent time intervals. But~$\|S_t\|_{L^2}\le C q(t)$ by~\eqref{eq:lin}. Since~$q(nt)^2=o(n)$ for fixed~$t$, both mean and variance vanish. This contradicts~\eqref{eq:cheap}, which gives positive probability of~$K_1(0,0)>0$ by passage to the limit with a smaller positive threshold. Thus~$\sigma>0$. Compactness along arbitrary subsequences gives the bounds on~$\sigma_n$ in Theorem~\ref{th:A}. For the stated units~$\lambda=\sqrt2$, as claimed.
\end{proof}`,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:51:32</summary>

````text
<current_time_reminder>It is 2026-12-13 18:51:32 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:51:36 UTC

I checked how the short-strip estimates enter. They give a Brownian limit for the boundary profile under the mean test. A separate cheap-crossing estimate rules out zero variance. This part uses results through Section 19 of Planar and does not use its later curvature theorem.

*Tool call — 2026-12-13 18:52:27*

````text
exec
await eval(load("mw"))(5,String.raw`\section{An additive response}\label{sec:alpha}

Take the units of Theorem~\ref{th:A}. We now determine the function~$q$. The proof uses just the second derivative in the drift of a Brownian input. It will be useful to keep the endpoints imposing this drift at a finite distance.

For an independent two-sided Brownian motion~$B$ of variance two put
\begin{equation*}
 D_t^B(x)=\sup_y\{K_t(x,y)-B(y)+B(x)\}\,,\qquad \Delta_R B=B(R)-B(-R)\,.
\end{equation*}
Here~$D_t^B$ is a gain in the limiting field. Lattice strip distances always have two spatial arguments. Define
\begin{equation}\label{eq:alpha}
 \alpha_R(t)=\tfrac14\Cov\big(D_t^B(0),(\Delta_R B)^2\big)\,.
\end{equation}

\begin{proposition}\label{prop:alpha}
The limit~$\alpha(t)=\lim_{R\to\infty}\alpha_R(t)$ exists. It satisfies
\begin{equation}\label{eq:add}
 c q(t)^3\le\alpha(t)\le C q(t)^3\,,\qquad
 \alpha(s+t)=\alpha(s)+\alpha(t)\quad(s,t>0)\,.
\end{equation}
\end{proposition}

\subsection{Two separated maximizing locations}

By Brownian scaling, $\alpha_R(t)$ is~$q(t)^3$ times the same expression for~$J_t$ in~\eqref{eq:unit} at radius~$R/q(t)^2$. Write~$J=J_t$ and~$D=\sup_y\{J(0,y)-B(y)\}$. By~\eqref{eq:lin}, $D$ has uniformly bounded moments of every finite order. Its restriction to~$|y|\le R$ differs in~$L^r$ by at most~$C_r\exp(-c_r R^\omega)$, using Brownian motion against a linear bound and the test~$y=0$. Replacing~$D$ by this restriction makes its covariance with~$(\Delta_S B)^2$ constant over~$R\le S\le2R$, by independence and centering of the outer increments. The replacement costs~$C R\exp(-c R^\omega)$. Summing over doublings proves existence, the upper bound and uniform convergence at the unit scale.

For the lower bound let~$b_R(y)=\clip(y,-R,R)$ and
\begin{equation*}
 m_R(d)=\E\sup_y\{J(0,y)-B(y)-d b_R(y)\}\,.
\end{equation*}
Adding drift up to the two endpoints gives
\begin{equation}\label{eq:deriv}
 m_R(d)=\E\left[D\exp\left(\tfrac d2\Delta_R B-\tfrac12 R d^2\right)\right]\,,\qquad
 m_R''(0)=\tfrac14\Cov(D,(\Delta_R B)^2)\,.
\end{equation}
This uses only Gaussian increments on the two sides, and differentiation is justified by their exponential moments and the moment bound on~$D$.

We show~$m_R''(0)\ge c$ uniformly for~$R\ge2$. With probability at least~$1/2$ one has~$J(0,y)\le C_0-c|y|$ for all~$y$ and~$J(0,-1),J(0,2)\ge-C_0$ by~\eqref{eq:lin}. Write
\begin{equation*}
 B(y)=W(y)+Z_0\clip(y,0,1)\,,\qquad Z_0=B(1)\,.
\end{equation*}
Here~$Z_0$ is a centered normal of variance two, independent of~$W$. For a large fixed~$A$, require
\begin{equation*}
 W(-1),W(2)\le-A\,,\qquad
 W(y)\ge-A-2-\tfrac c2|y|\ \ (y\in\R)\,,\qquad
 \min_{[0,1]} W\ge-1\,.
\end{equation*}
This has positive probability independent of~$J$. The two exterior motions and the Brownian bridge on~$[0,1]$ are independent. On~$[-1,2]$ prescribe a uniform neighborhood of a piecewise linear path meeting the strict bounds, with values~$-A-1$ at the two ends. On the rays beyond use the positive probability of staying above the decreasing lines.

Let~$L_0,L_1$ be the maxima of~$J(0,y)-W(y)$ on~$y\le0$ and~$y\ge1$. Both are within~$C_0+2$ of~$A$. Conditional on~$J,W$, the event~$|Z_0-(L_1-L_0)|\le d/2$ has probability at least~$c_1 d$ for~$0<d<1$. On it, the two outside maxima at zero drift differ by at most~$d/2$ and dominate the middle for large fixed~$A$. Testing the left maximizer at drift~$d$ loses nothing, and testing the right one at drift~$-d$ gains at least~$d$. The sample second difference is at least~$d/2$ on this event and is always nonnegative by convexity. Taking expectations and dividing by~$d^2$ gives the lower bound.

\subsection{Joining two intervals}

Take independent kernels on two consecutive intervals of lengths~$s,t$, using~$B$ at the right boundary. For the later interval put~$Y=B-D_t^B$. For the earlier one put
\begin{equation*}
 G=\sup_z\{K_s(0,z)-Y(z)+Y(0)\}\,.
\end{equation*}
By~\eqref{eq:inv}, $Y^\circ$ is Brownian, independent of the earlier kernel. By composition the joint law of the total gain and~$B$ is that of~$D_t^B(0)+G$ and~$B$. To prove additivity it remains to show
\begin{equation}\label{eq:end}
 \Cov(G,(\Delta_R B)^2)-\Cov(G,(\Delta_R Y)^2)\longrightarrow0\,.
\end{equation}

\begin{figure}[htb]
\centering
\begin{tikzpicture}[x=1.07cm,y=1cm,font=\small]
 \foreach \x in {0,5,10}{\fill[window] (\x-.72,-.12) rectangle (\x+.72,.75);}
 \draw[thin] (-.87,0)--(10.87,0);
 \foreach \x/\lab in {0/-R,2.5/-R/2,5/0,7.5/R/2,10/R}{\draw (\x,-.08)--(\x,.1);\node[below] at (\x,-.12){$\lab$};}
 \node at (0,.43){$D_t^B(-R)$};
 \node at (5,.43){$G$};
 \node at (10,.43){$D_t^B(R)$};
 \draw[decorate,decoration={brace,amplitude=4pt},guide] (0,.92)--(2.5,.92);
 \draw[decorate,decoration={brace,amplitude=4pt},guide] (2.5,.92)--(7.5,.92);
 \draw[decorate,decoration={brace,amplitude=4pt},guide] (7.5,.92)--(10,.92);
 \node[above] at (1.25,1.04){outer}; \node[above] at (5,1.04){middle};\node[above] at (8.75,1.04){outer};
\end{tikzpicture}
\caption{Split the Brownian increment at~$\pm R/2$. The shaded regions show where the three variables can be approximated. The middle increment and~$G$ are independent of the two end changes after approximation. For the outer increments it is~$G$ that is independent of the entire other group.}\label{fig:split}
\end{figure}

Write~$Z_R=D_t^B(R)-D_t^B(-R)$ so that~$\Delta_R Y=\Delta_R B-Z_R$. By stationarity~$\E[Z_R]=0$. We justify the independence in Figure~\ref{fig:split} to arbitrary power accuracy, here at fixed~$s,t$.

Restrict the three optimizing displacements to size~$r=R^\eta$ for a small fixed~$\eta>0$. This includes the optimization for~$G$ and the later optimizations at~$0,z$ entering~$Y(z)-Y(0)$. For~$G$ alone use the linear bound and the Brownian law of~$Y^\circ$. For the later slab the same argument applies uniformly for starts within~$r$ of zero and at the two endpoints. Indeed cover by~$O_{s,t}(1+r)$ intervals in~\eqref{eq:lin}, using a small multiple of~$r$ as th
… [1432 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:52:27</summary>

````text
<current_time_reminder>It is 2026-12-13 18:52:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:52:59*

````text
exec
await eval(load("mw"))(5,String.raw`
\subsection{Identification of the units}

\begin{proof}[Proof of Theorem~\ref{th:A}]
By positivity and additivity, $\alpha(t)=t\alpha(1)$. Thus~$q(t)\asymp t^{1/3}$ for every~$t>0$. Also~$\bar H(v)\asymp v^2$ for all~$v$. Indeed~$q(t)^2/t$ is continuous and runs through all positive values, so apply~\eqref{eq:pin}. As~$H\ge0$, this gives~$H(v)\le C v^2$.

We check the remaining geometric hypotheses of~\cite[Section~2]{B}. The bounds on the diagonal and spatial H\"older norms follow from Lemma~\ref{lem:compact}. To obtain a parabolic upper bound take the window of starting points of time length~$t$ and transverse length~$t^{2/3}$ in scaled coordinates. For walks from these starts with forward time displacement at most~$t$, apply~\eqref{eq:walk} at length~$tn/k$ for positive integers~$k$. At fixed~$t,k$ the cost ratio converges to~$q(t/k)\asymp(t/k)^{1/3}$, so for large~$n$ it takes at most~$C k^{5/3}$ rectangles to cover the window. Here one can use the exponential tail~$\PP(Z>v)\le C\exp(-cv)$ in~\cite[(18.9)]{P}. Taking~$Z\le k$ gives, except with probability~$C\exp(-ck)$, the bound
\begin{equation}\label{eq:k}
 t^{1/3}\left(C k^{2/3}-c k^{1/3}\frac{|x-y|}{t^{2/3}}\right)
\end{equation}
on the normalized reward. The same assertion holds with the terminal window prescribed.

Pass the upper bounds to the limit for finite sets of~$k$ and then exhaust the integers. With exception probability~$C\exp(-c v^{3/2})$ the bounds hold simultaneously for~$k\ge\lceil v^{3/2}\rceil$. For~$D=|x-y|/t^{2/3}\ge C_1\sqrt v$ take~$k$ near~$c_1 D^3$, with~$c_1$ small and~$C_1$ large. Otherwise take the smallest available~$k$. This gives the required upper bound~$C v t^{1/3}-c|x-y|^2/t$ for all durations up to~$t$.

For pairs over duration~$t$ with~$|x-y|\le\rho t^{2/3}$, the lattice strip rewards from one initial interval of length~$t^{2/3}$ are simultaneously at least~$-C_0 \rho^2 t^{1/3}$ with exception probability~$C\exp(-c\rho^\omega)$, for large~$n$ at each fixed~$t,\rho\ge1$ in the radius parameter. Indeed the normalized deterministic cost converges to~$t H(a(y-x)/t)/b$, uniformly on this range, and~\eqref{eq:window} bounds the error. This works for every~$t>0$. Repeat the tube argument of Lemma~\ref{lem:compact} with~\eqref{eq:k} at~$k=\lceil\rho^3\rceil$ for both pieces. A visit beyond~$A\rho t^{2/3}$ gives at most~$(C-cA)\rho^2 t^{1/3}$, excluding escape for large~$A$. This gives the linear radius required in~\cite[(2.6)--(2.7)]{L}.

We can now apply~\cite[Theorem~B]{B} using~\eqref{eq:inv}. Thus~$K$ has the law of~$\LL$ with both times multiplied by a constant~$\tau>0$. To find~$\tau$, fix~$T>1,v\in\R$ and take~\eqref{eq:window} between scaled endpoints~$(0,0)$ and~$(Tv/a,T)$. In the limit
\begin{equation*}
 \left|K_T(0,Tv/a)+T H(v)/b\right|
 \le\eps T H(v)/b+C_\eps T^{1/3}\big(Z+\log(2+C_v T)\big)^{C_\eps}
\end{equation*}
in the sense of the stated tail bound. By the one-point law and symmetries of~$\LL$~\cite{DOV}, $T^{-1}K_T(0,Tv/a)$ tends in probability to~$-v^2/(a^2\tau)$. Send~$T\to\infty$ and then~$\eps\to0$. Since~$b=a^2$ we obtain~$H(v)=v^2/\tau$. The two identities in~\eqref{eq:pin} give~$\tau=1$ and~$q(t)=t^{1/3}$. All subsequences give these same limits.
\end{proof}

We will also use
\begin{equation}\label{eq:half}
 \alpha(1)=1/2\,.
\end{equation}
Indeed, for~$J=\LL_1$ the mean with unrestricted drift is~$d^2/4$ by~\cite[Theorem~B]{B} with the time unit just obtained. The second derivatives in~\eqref{eq:deriv} converge to its second derivative. To see this, compare successive integer radii, restricting the two maxima to the smaller interval in the drifted expressions. The restrictions agree. For~$|d|$ in a fixed small complex disc, evaluate the differences by the exponential weights in~\eqref{eq:deriv}. The parabolic upper bound and the diagonal bound in~\cite[(2.3)--(2.4)]{L} together with~\cite[Lemma~3.2]{L} give probability~$C\exp(-cR^2)$ that the restriction changes the zero-drift maximum. Its fourth moment and those of the restrictions are bounded. The weights cost at most~$C\exp(CR)$ in~$L^4$. Thus the analytic functions converge locally uniformly there, with the indicated real limit by localization.`,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:52:59</summary>

````text
<current_time_reminder>It is 2026-12-13 18:52:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:53:11*

````text
exec
let ke=eval(load('ke'));await ke("mean/src/05.tex",s=>s.replace("for large~$n$ at each fixed~$t,\\rho\\ge1$ in the radius parameter.","for large~$n$ at each fixed~$t>0$ and~$\\rho\\ge1$.").replace(" This works for every~$t>0$.","").replace(/The second derivatives in~\\eqref\{eq:deriv\} converge[^]*$/,String.raw`Take~$d=R^{-2}$. The clipped and unrestricted means at~$\pm d$ differ by less than any inverse power of~$R$, since even the linear bound~\eqref{eq:lin} localizes the two optimizations with stretched exponential tails. On~$[-d,d]$, the third derivative of~$m_R$ is bounded by~$C R^{3/2}$ by differentiating the Gaussian weight in~\eqref{eq:deriv} and using Cauchy--Schwarz. Thus~$m_R''(0)$ differs from its centered second difference at step~$d$ divided by~$d^2$ by~$O(R^{-1/2})$. That quotient tends to~$1/2$.`))
await ke("mean/src/02.tex",s=>s.replace('We can prescribe the terminal rectangle instead.',String.raw`In~\eqref{eq:walk} we have the stronger tail~$\PP(Z>v)\le C\exp(-cv)$. We can prescribe the terminal rectangle instead.`))
await eval(load("k"))("curl -sSf --max-time 6 https://mempool.space/api/blocks/tip/height;echo;wc -wc mean/src/*|tail -1;date -u")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



980013
 5208 47726 total
Sun Dec 13 18:53:11 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:53:11</summary>

````text
<current_time_reminder>It is 2026-12-13 18:53:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:53:19*

````text
exec
let refs=await eval(load("kr"))("alt/src/09.tex");await eval(load("mw"))(9,refs.replace("21\\baselineskip","16\\baselineskip").replace(/\\bibitem\[BK\][^]*?(?=\\bibitem\[DOV\])/,String.raw`\bibitem[B]{B} \emph{One boundary profile determines the directed landscape}.
Companion manuscript, version of 13 December 2026, 13 pp.
PDF SHA-256 digest\par
{\ttfamily\footnotesize 0b2ec5b70d759f3c0852a91183dd76d145c2ea7187c43bc20bc3e1deae703931}

`).replace(/\\bibitem\[DV\][^]*?(?=\\bibitem\[L\])/,"").replace(/\\bibitem\[MQR\][^]*?(?=\\bibitem\[P\])/,"").replace("thebibliography}{MQR}","thebibliography}{DOV}"))
await eval(load("k"))("mean/build.sh",700)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:


LaTeX Warning: Reference `sec:P' on page 2 undefined on input line 182.
LaTeX Warning: There were undefined references.
Output written on mean.pdf (13 pages, 355443 bytes).
Pages:           13
File size:       355443 bytes

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:53:20</summary>

````text
<current_time_reminder>It is 2026-12-13 18:53:20 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:53:30 UTC

The qualitative proof is written. Its key calculation is that the two endpoint changes cancel when the time intervals are joined. I also checked the factor of \(1/4\) in the covariance formula against Brownian variance two. That normalization gives a response of \(1/2\) for the directed landscape at time one.

*Tool call — 2026-12-13 18:54:25*

````text
exec
await eval(load("mw"))(6,String.raw`\section{A quantitative Brownian comparison}\label{sec:quant}

For the rest of the proof of Theorem~\ref{th:B} assume~\eqref{Mr}. We can decrease~$\delta$ below~$1/10$. The constants may depend on~$\delta,\zeta$ and the constants in the hypotheses. Condition~\eqref{Mr} implies~\eqref{M} by rounding and~\eqref{eq:holder}.

\begin{lemma}\label{lem:sigma}
For some~$\sigma>0$ and~$\xi>0$, uniformly for grid points~$0\le x\le2$,
\begin{equation}\label{eq:speed}
 |\sigma_n-\sigma|+\left|\E[X_n(x)^2]-\sigma^2 x\right|\le C n^{-\xi}\,.
\end{equation}
The rate is uniform under uniform hypotheses.
\end{lemma}

\begin{proof}
Put~$v_n(x)=\E[X_n(x)^2]$. In~\eqref{Mr} take the two sites~$0,x$ and send the price at~$x$ to infinity. The second factor converges to~$-X_n(x)$ in~$L^2$ when the price at zero is zero. By stationarity on the grid we obtain
\begin{equation*}
 |v_n(y)-v_n(x)-v_n(y-x)|\le C n^{-\delta}\qquad(0<x<y\le2)\,.
\end{equation*}
Use a grid step nearest to~$n^{-\delta/2}$. Summing this bound on multiples of the step gives total error~$O(n^{-\delta/2})$. Moreover~$v_n$ is uniformly~$1/2$-H\"older on~$[0,2]$ by~\eqref{eq:holder} and Cauchy--Schwarz. Comparing first with the multiple nearest to one gives
\begin{equation}\label{eq:linear}
 v_n(x)=\sigma_n^2 x+O(n^{-\delta/4})\,.
\end{equation}

For~$n\le n'\le2n$ use a common displacement~$w=\nearest{W_n}$. Then~$w/W_{n'}$ stays bounded away from zero by~\eqref{eq:growth}. The two normalized increments~$U_{M_n}(w)/\sqrt w$, $U_{M_{n'}}(w)/\sqrt w$ differ by~$O(n^{-c})$ in~$L^1$. Indeed the shorter horizon~$s$ is at least~$c n^{1+\zeta}$, so~$Q_s/Q_n\ge c n^{\zeta\beta_-}$ in~\eqref{eq:length}. Take~$A=n^\epsilon$ with~$\epsilon$ small. The bound holds with a smaller power in~$L^2$ by~\eqref{eq:holder}. Thus~\eqref{eq:linear} gives~$|\sigma_n^2-\sigma_{n'}^2|\le C n^{-c'}$. Sum on doublings with a last factor in~$[1,2]$ and use Lemma~\ref{lem:inv}.
\end{proof}

\begin{proposition}\label{prop:prices}
There are~$\epsilon_0,\xi_0>0$ such that for every nonempty finite set~$I\subset W_n^{-1}\Z\cap[-n^{\epsilon_0},n^{\epsilon_0}]$ and all real prices,
\begin{equation}\label{eq:prices}
 \left|\E\min_{z\in I}\{f_z+X_n(z)\}
   -\E\min_{z\in I}\{f_z+\Bsig(z)\}\right|\le C n^{-\xi_0}\,.
\end{equation}
\end{proposition}

The prices are arbitrary. This permits random prices from an independent strip, without requiring the law of the whole profile to be close in total variation.

\begin{proof}
Write~$X=X_n$ and choose a mesh size~$h$ on the grid nearest to~$n^{-\epsilon}$, with~$0<\epsilon<\min(\delta,\xi)/10$ and~$\xi$ from~\eqref{eq:speed}. Thus~$n^{-\delta}+n^{-\xi}\le C h^{10}$. Set
\begin{equation*}
 m=\lceil h^{-1/2}\rceil\,,\qquad \eta=h^b\,,\qquad 0<b<\min(1/16,\gamma/4)\,,
\end{equation*}
where~$\gamma$ is from~\eqref{eq:squares}. Use a spatial range~$[-R,R]$ with~$R=h^{-b/100}$. We will decrease~$\epsilon_0$ so that the required sites lie there.

\step{Preparing the prices}
Round sites to multiples of~$mh\lceil h^{b/4}/(mh)\rceil$, a spacing comparable to~$h^{b/4}$. Keep the least price at a repeated site. The expected error for either process is at most~$C R^{1/4}h^{b/16}$ by~\eqref{eq:holder} and the Brownian modulus in the same moment norm. There are~$k\le C R h^{-b/4}$ sites remaining. At every interval between consecutive retained sites add a centered normal of variance~$\eta^2$ to the prices of all sites on its right. All these normals are independent of each other and of the profiles. The expected error is at most~$C k\eta$. These choices leave whole groups of~$m$ mesh steps between prices (Figure~\ref{fig:mesh}).

\begin{figure}[htb]
\centering
\begin{tikzpicture}[x=1.05cm,y=.95cm,font=\small]
 \fill[window] (3.3,-.17) rectangle (4.8,.4);
 \draw[thin] (.3,0)--(10.8,0);
 \foreach \i in {0,...,35}{\draw ({.3+.3*\i},-.09)--++(0,.18);}
 \foreach \i in {0,...,7}{\draw[guide] ({.3+1.5*\i},-.16)--++(0,.32);}
 \foreach \x in {.3,1.8,7.8,10.8}{\node[markpoint] at (\x,0){};}
 \draw[pathA] (.3,.58)--(3.9,.58);
 \draw[pathB] (3.9,.58)--(10.8,.58);
 \draw[flow] (3.87,.28)--(4.21,.28);
 \node[above,lowerline] at (1.95,.58){strip increments};
 \node[above,upperline] at (7.4,.58){independent normal increments};
 \draw[decorate,decoration={brace,mirror,amplitude=4pt},guide] (3.3,-.26)--(4.8,-.26);
 \node[below] at (4.05,-.42){$m$ steps};
 \draw[decorate,decoration={brace,mirror,amplitude=4pt},guide] (7.8,-.26)--(10.8,-.26);
 \node[below] at (9.3,-.42){common price shift};
\end{tikzpicture}
\caption{A step inside the interval between the second and third price sites (filled dots). The new strip increment replaces the next normal increment. The smoothing variable at this interval moves all prices from the third site onward by the same amount. The second derivatives will be compared over the shaded group of steps.}\label{fig:mesh}
\end{figure}

\step{Moving from left to right}
Start at the first retained site, adding~$X$ at that site as a common height. This has zero mean and can replace the initial Brownian height since all changes from a common height pass through the minimum. On the fine mesh to its right, use independent centered normal increments~$N_j$ of variance~$\sigma^2 h$, independent of the strip and prices. Replace them by the actual increments from left to right.

During one interval between price sites, the minimum on the left is~$A=\min_i(f_i'+X(z_i))$, using the shifted prices there. At a step~$z\to z+h$ in this interval, write~$C_z$ for the least remaining price on the right, with normal increments strictly after this step included from~$z+h$ up to each site. Omit from~$C_z$ the smoothing normal of the current interval. Average over this normal alone and put
\begin{equation*}
 g(u)=\E_N[\min(0,u+N)]\,,\qquad N\sim\mathcal N(0,\eta^2)\,,\qquad
 V_z=X(z)+C_z-A\,.
\end{equation*}
Thus the change in expected minimum is
\begin{equation}\label{eq:step}
 \E\big[g(V_z+\Delta_z)-g(V_z+N_j)\big]\,,\qquad
 \Del
… [2141 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:54:25</summary>

````text
<current_time_reminder>It is 2026-12-13 18:54:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:54:31*

````text
exec
await eval(load("k"))("mean/build.sh; grep -n '^!\\|Warning\\|Overfull\\|Underfull' mean/out/mean.log |tail -14; grep '^\\\\newlabel{fig' mean/out/mean.aux; date -u",520)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

LaTeX Warning: Reference `sec:P' on page 2 undefined on input line 182.
LaTeX Warning: There were undefined references.
Output written on mean.pdf (15 pages, 374010 bytes).
Pages:           15
File size:       374010 bytes
907:LaTeX Warning: Reference `sec:P' on page 2 undefined on input line 182.
928:LaTeX Warning: There were undefined references.
\newlabel{fig:tubes}{{1}{6}{A schematic in transverse coordinates. Each shaded tube is wide enough for a pair of starts a distance~$h$ apart. The two short-strip comparisons use disjoint edges. Paths in the full strip can meet later, as indicated in gray. The short paths need not be prefixes of the long ones.\relax }{figure.caption.38}{}}
\newlabel{fig:split}{{2}{11}{Split the Brownian increment at~$\pm R/2$. The shaded regions show where the three variables can be approximated. The middle increment and~$G$ are independent of the two end changes after approximation. For the outer increments it is~$G$ that is independent of the entire other group.\relax }{figure.caption.61}{}}
\newlabel{fig:mesh}{{3}{14}{A step inside the interval between the second and third price sites (filled dots). The new strip increment replaces the next normal increment. The smoothing variable at this interval moves all prices from the third site onward by the same amount. The second derivatives will be compared over the shaded group of steps.\relax }{figure.caption.71}{}}
Sun Dec 13 18:54:32 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:54:32</summary>

````text
<current_time_reminder>It is 2026-12-13 18:54:32 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:54:44 UTC

The quantitative Brownian comparison is written. It uses a single later starting point and integrates the earlier price comparison with constant weight. That removes the need to assume Planar’s full multisite Gaussian estimate for this route. The remaining work is to check that the errors stay summable when joining strips of comparable length.

*Tool call — 2026-12-13 18:55:23*

````text
exec
await eval(load("mw"))(7,String.raw`\section{The response in lattice units}\label{sec:physical}

We return to integer heights. Take~$X=\Bsig$ with the fixed coefficient of Lemma~\ref{lem:sigma}, independent of all edges, and abbreviate~$G_s(i;X)$ by~$G_s(i)$. Write~$Y_s=X-G_s$, so
\begin{equation}\label{eq:Y}
 Y_s(i)=\min_j\{X(j)-L_s(i,j)\}\,.
\end{equation}
The normalization appropriate to variance parameter~$\sigma^2$ in~\eqref{eq:deriv} is
\begin{equation}\label{eq:kappa}
 \kappa_s=\sigma^{-4}\lim_{R\to\infty}
      \Cov\left(G_s(0),(X(R)-X(-R))^2\right)\,.
\end{equation}
Use integer radii. Lemma~\ref{lem:local} and the same comparison on doublings as in Section~\ref{sec:alpha} show that cutting this limit at~$R\ge W_s$ costs at most
\begin{equation}\label{eq:cut}
 C Q_s^3\exp\big(-c (R/W_s)^\omega\big)\,.
\end{equation}
Indeed restrict the gain to terminal indices of absolute value at most~$R$. The error in~$L^2$ is at most~$C Q_s\exp(-c(R/W_s)^\omega)$ by the endpoint estimate and the competitor~$j=0$. The~$L^2$ norm of the squared Brownian increment at radii up to~$2R$ is at most~$C R$.

We have
\begin{equation}\label{eq:halflattice}
 \lim_{s\to\infty}\kappa_s/Q_s^3=1/2\,.
\end{equation}
In fact, take~$R=\nearest{A a_s W_s}$ with~$A$ fixed and large. Divide the gain and the increment by~$b_s Q_s$. By Theorem~\ref{th:A} and strip replacement, the normalized pair converges to~$(D_1^B(0),\Delta_A B)$ for the landscape. The input variance after scaling is~$\sigma^2 a_s/b_s^2\to2$ by~\eqref{eq:speed}. The rounding of~$h_s$ costs a vanishing spatial error. Use Lemma~\ref{lem:local} to restrict the optimization to compact sets and for uniform integrability. Since~$b_s^3/\sigma^4\to1/4$, letting~$A\to\infty$ in~\eqref{eq:cut} and using~\eqref{eq:half} gives~\eqref{eq:halflattice}. The argument holds along arbitrary sequences of slopes under uniform hypotheses.

\subsection{Approximate invariance with prices}

\begin{lemma}\label{lem:invariance}
For some~$d_0,d_1>0$, all nonempty sets~$I$ of integer sites in~$[-s^{d_0}W_s,s^{d_0}W_s]$ and all prices,
\begin{equation}\label{eq:invariance}
 \left|\E\min_{i\in I}\{f_i+Y_s^\circ(i)\}
          -\E\min_{i\in I}\{f_i+X(i)\}\right|\le C s^{-d_1}Q_s\,.
\end{equation}
\end{lemma}

\begin{proof}
Put~$M=M_s$ and attach an independent strip of width~$M$ on the right, with profile~$F'_M$. First replace~$X(j)$ in~\eqref{eq:Y} by
\begin{equation*}
 X'(j)=F'_M(h_s+j)-F'_M(h_s)\,.
\end{equation*}
For either input one may restrict to~$|j|\le 3s^{d_0}W_s$ with error in expected minimum smaller than any inverse power of~$s$. Indeed~\eqref{eq:walk} gives linear loss from each start and the diagonal test in~\eqref{eq:window} has bounded moments in units~$Q_s$. For~$X'$ use~\eqref{eq:holder} on dyadic intervals of radii~$2^l W_s$ about each start. The oscillations are at most~$Z 2^{l/2} Q_s$ on each, whereas the loss is of order~$2^l Q_s$ on its outer half. This gives stretched exponential tails for excursions and for the gain in units~$Q_s$, as for~$X$. Sum over the polynomial number of starts and use Cauchy--Schwarz. The minimum changes by at most the largest individual error, irrespective of the prices.

On this finite window condition on the first strip. The prices at the terminal sites are~$\min_{i\in I}(f_i-L_s(i,j))$. Thus Proposition~\ref{prop:prices} at~$n=s$ bounds the replacement cost by~$C s^{-\xi_0} Q_s$, taking~$d_0<\epsilon_0$. Apply it separately at the anchoring start zero to account for centering.

The new profile, up to a common constant, is
\begin{equation*}
 \min_k\{D_s(i,k)-p(k-i)+F'_M(k)\}\,.
\end{equation*}
This is the minimum with a prescribed cut. It dominates the ordinary profile~$F_{s+M}(i)$. For the reverse comparison split an ordinary minimizer at its first visit to column~$s$. Its first displacement has transverse size~$Z W_s$ and the whole displacement has transverse size~$Z' W_{s+M}$ by~\eqref{eq:hits}. Thus both pieces have bounded chord slopes except with probability smaller than any inverse power of~$s$, using~\eqref{eq:growth} and~$M\asymp s^{1+\zeta}$. On this event the two free costs can be replaced by strip costs with error at most~$2s^{1/10}$, apart from another such exception by the tail of~$D-T$ and a polynomial count of the possible endpoints. These estimates hold simultaneously on~$I\cup\{0\}$. On the exceptions both minima have polynomial moment bounds by the profile estimate of Section~\ref{sec:input} and prescribed paths. Since~$Q_s\ge c s^{1/4}$, this step costs a negative power in units~$Q_s$.

Finally center at zero and use~\eqref{eq:length} at lengths~$M,s+M$, with~$w=\lceil s^{d_0} W_s\rceil$ and~$A=s^\epsilon$. The ratio~$Q_M/Q_s\ge c s^{\zeta\beta_-}$ allows small fixed~$d_0,\epsilon>0$ and gives another power saving. Proposition~\ref{prop:prices} at~$n=s$ now replaces~$U_M$ by~$X$ on the initial sites. This proves~\eqref{eq:invariance}.
\end{proof}

The next elementary observation explains why an estimate on expected minima suffices to compare covariances.

\begin{lemma}\label{lem:three}
For random triples~$V,\widehat V$ suppose that the expectations of
\begin{equation*}
 \min(0,V_1+c_1,V_2+c_2,V_3+c_3)
\end{equation*}
differ by at most~$\epsilon\le1$ for every choice of prices, also if some entries are omitted. After clipping each coordinate to~$[-H,H]$, $H\ge1$, the expectations of every monomial of degree at most three differ by at most~$C H^3\sqrt\epsilon$.
\end{lemma}

\begin{proof}
For any nonempty subset of coordinates, put~$U=\min_i(V_i-u_i)$ on this subset. The test
\begin{equation*}
 \frac{\min(U,h)-\min(U,0)}h\,,\qquad h=\sqrt\epsilon\,,
\end{equation*}
has expectation differing by at most~$2\epsilon/h$, by shifting all prices. It lies between the indicators of~$U>h$ and~$U>0$. Write the clipped variables as~$-H+\int_{-H}^H\one_{\{V_i>v\}}\diff v$. In products of these expressions, repeated coordinates use the largest of the corresponding thresholds. Replacing the product of indicators by the
… [288 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:55:23</summary>

````text
<current_time_reminder>It is 2026-12-13 18:55:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:56:27*

````text
exec
await eval(load("mw"))(7,String.raw`
\subsection{Approximate additivity}

\begin{proposition}\label{prop:kadd}
For integers~$s\le t\le2s$,
\begin{equation}\label{eq:kadd}
 |\kappa_{s+t}-\kappa_s-\kappa_t|\le C s^{-c} Q_s^3\,.
\end{equation}
\end{proposition}

\begin{proof}
Compose independent strips of lengths~$s,t$, with indices centered successively at~$h_s$ and~$h_t$. Use~$X$ at the far end, independently. Write~$Q=Q_s$, $W=W_s$, $A=s^\epsilon$, $R=\lceil A W\rceil$ for a sufficiently small fixed~$\epsilon>0$. These widths and cost units are comparable at all three lengths by~\eqref{eq:growth}. Use~$\Delta X=X(R)-X(-R)$ and the same convention for other processes.

\step{One cut}
In the second strip use~$G_t$ and~$Y=Y_t$ as in~\eqref{eq:Y}. The gain with the cut is exactly
\begin{equation}\label{eq:split}
 G_t(0)+G\,,\qquad G=\max_j\{L_s(0,j)-Y^\circ(j)\}\,.
\end{equation}
Its difference from~$G_{s+t}(0)$ in the same edges has~$L^2$ norm at most~$C s^{1/10}$. Here is the verification.

First use the same terminal credit at every physical site, replacing~$X(k)$ in the cut problem by~$X(k+e)$ where~$e=h_s+h_t-h_{s+t}\in\{-1,0,1\}$. The cut restricts the paths. The maximizing path without a cut stays within~$R$ in transverse coordinates except with probability smaller than any inverse power, by Lemma~\ref{lem:local}. At a visit to column~$s$, both pieces have bounded chord slopes since~$R=o(s)$ by the choice of~$\epsilon$. The uniform~$D-T$ comparison over the possible endpoints then gives error at most~$2s^{1/10}$ with the same type of exception, by replacing both pieces. For either indexing of~$X$ in the cut problem the optimizing terminal index is within~$2R$ with the same probability bound. Indeed projection gives the upper estimate~\eqref{eq:walk}, and testing the two central displacements gives the lower bound by~\eqref{eq:window}. The argument of Lemma~\ref{lem:local} applies also to the shifted Brownian input, with an additional common height of bounded moments. Therefore the cost of the index change is at most~$\max_{|k|\le 2R}|X(k+e)-X(k)|$ on this event, which has~$L^2$ norm~$O(\sqrt{\log(2+R)})$. Both total gains have every fixed moment norm bounded by~$C_r Q$ by the same comparisons. This proves the claimed error, including the exceptions.

Since~$\|(\Delta X)^2\|_{L^2}\le C A Q^2$, this replacement in~\eqref{eq:kappa} costs at most~$C s^{-c}Q^3$ for~$\epsilon$ small. The truncations~\eqref{eq:cut} at~$R$ cost less than any inverse power.

\step{Changing the endpoint increments}
We have
\begin{equation}\label{eq:ends}
 \Cov(G,(\Delta X)^2)=\Cov(G,(\Delta Y)^2)+O_D(s^{-D})\quad\text{for every }D>0\,.
\end{equation}
Indeed, by the two-piece version of Lemma~\ref{lem:local} just used, the cut gain is determined up to an arbitrarily small inverse power in~$L^4$ by paths within~$R/10$ of the central line. Use its proof for the whole projected path, which pays for every traversal, testing the central two-piece competitor. Clip the restricted gain at~$\pm A Q$. This and the same construction at zero in the second strip approximate~$G$ by~\eqref{eq:split}. The two gains at~$\pm R$ admit the same approximation in disjoint tubes there. The change in centering from~$h_s$ moves the transverse labels by at most one. Thus the independence argument of Figure~\ref{fig:split} applies to~$Z_R=G_t(R)-G_t(-R)$, which is centered. Split~$\Delta X$ at~$\pm\lfloor R/2\rfloor$. The changes in~$\Cov(G,Z_R^2)$ and~$\Cov(G,Z_R\Delta X)$ from the approximations are negligible in every power since all moment bounds are polynomial. This proves~\eqref{eq:ends}.

\step{Three observations of the profile}
We compare~$\Cov(G,(\Delta Y)^2)$ with~$\sigma^4\kappa_s$. First restrict the maximum in~\eqref{eq:split} to~$|j|\le R$. The error is again negligible in all fixed moment norms by the path estimate for the cut gain, using the test~$j=0$. Do the same for an independent Brownian input in place of~$Y^\circ$.

Condition on~$L_s$ and use the triple
\begin{equation}\label{eq:triple}
 \frac1Q\left(\min_{|j|\le R}\{Y^\circ(j)-L_s(0,j)\},
                        Y^\circ(R),Y^\circ(-R)\right)
\end{equation}
and the triple with fresh~$X$ in place of~$Y^\circ$. All the tests of Lemma~\ref{lem:three} are priced minima in Lemma~\ref{lem:invariance} for the second strip. Indeed the constant zero is the height at the anchor, and at repeated sites one takes the lowest offered price. The bound is uniform in the price realization, so after averaging the test errors are at most~$C s^{-d_1}$ for~$\epsilon<d_0/2$.

The first entry has bounded moments of every order by the gain estimates, and the other two have~$L^r$ norms at most~$C_r\sqrt A$ by~$Y=X-G_t$. Clip at~$H=A^2$. The loss in moments of degree at most three is smaller than every inverse power of~$s$ by taking a sufficiently high moment. Apply Lemma~\ref{lem:three}. The error in the covariance of the negative first entry with the square of the difference of the other entries is at most~$C H^5 s^{-d_1/2}$ plus the clipping loss, using also the separate first and second moments for the product of means. Choose~$\epsilon$ so small that this is~$O(s^{-c})$. Undo the normalization and apply~\eqref{eq:cut}. This proves~\eqref{eq:kadd}.
\end{proof}

\subsection{Curvature at a single slope}

\begin{proof}[Proof of Theorem~\ref{th:B}]
For large~$s$, $\kappa_s\asymp Q_s^3$ by~\eqref{eq:halflattice}. Hence~\eqref{eq:kadd} gives
\begin{equation*}
 \frac{\kappa_{2s}}{2\kappa_s}=1+O(s^{-c})\,.
\end{equation*}
For every positive integer~$m$ the limit~$d_m=\lim_{k\to\infty}2^{-k}\kappa_{2^k m}$ exists and is positive, by summation of the logarithms from any sufficiently large scale. For large~$m$ we have~$d_m=\kappa_m(1+O(m^{-c}))$. For~$m\le l\le2m$, apply~\eqref{eq:kadd} at~$2^k m,2^k l$ and divide by~$2^k$. The error tends to zero since~$2^{-k}Q_{2^k m}^3$ stays bounded by~\eqref{eq:halflattice}. Thus~$d_{m+l}=d_m+d_l$. Splitting each integer into its two nearest halves gives~$d
… [3803 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:56:27</summary>

````text
<current_time_reminder>It is 2026-12-13 18:56:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:57:02*

````text
exec
await eval(load("mw"))(8,String.raw`\section{The part of the lattice response that suffices}\label{sec:P}

We now relate~\eqref{Mr} to the response theorem of~\cite{P}. The proof of the two main results above used the estimates in Section~\ref{sec:input} and the stated mean hypotheses. The following implication is separate.

Take~$n=k^{20}$, $L=k^{19}$, $d=\lfloor W_L\rfloor$ and~$M_n=L\lceil n^{1+\zeta}/L\rceil$ for the exponent~$\zeta$ of~\cite[Theorem~22.1]{P}. Write~$F$ for the layered profile at the exact tilt~$p$. This uses the successive independent strips of length~$L$ filling the strip of length~$M_n$, requiring the exit and next entrance to coincide, with no return across the cut. For a finite list of integer starts~$I$ with~$\max I=x$ and deterministic prices, put
\begin{equation*}
 S=\min_{i\in I}\{f_i+F(i)\}\,,\qquad S^d=\min_{i\in I}\{f_i+F(i-d)\}\,.
\end{equation*}
The upper group consists of just~$z>x$. At constant test function, the response from~\cite[(22.8), (22.11)]{P} is
\begin{equation*}
 R(I,f,z)=\frac{\E[(S^d-F(z))^2]-\E[(S-F(z))^2]}{2d}\,.
\end{equation*}
It is enough to assume that for some~$a,\rho>0$,
\begin{equation}\label{eq:flat}
 |R(I,f,z)-R(\{x\},0,z)|\le C n^{-\rho}
\end{equation}
uniformly for lists and sites in~$[-n^a W_n,n^a W_n]$ with~$z-x\ge n^{-a} W_n$. This is an immediate consequence of~\cite[(22.9)]{P} by subtracting two instances. The common coefficient disappears. Even dependence of this coefficient on the two sites~$x,z$ would be harmless here.

\begin{proposition}\label{prop:response}
Under Section~\ref{sec:input},~\eqref{eq:flat} and the cost of the cuts in~\cite[(22.13)]{P}, condition~\eqref{Mr} holds for some~$\delta>0$. At integers between successive twentieth powers take the horizon of the smaller power.
\end{proposition}

\begin{proof}
Stationarity moves the displacement~$-d$ of the whole lower group to a displacement~$d$ of the upper site in the first square. Thus
\begin{equation}\label{eq:cancel}
 R(I,f,z)-R(\{x\},0,z)
 =-\frac1d\E\big[(S-F(x))(F(z+d)-F(z))\big]\,.
\end{equation}
This elementary cancellation is the reason a constant test suffices.

Write~$Q=Q_n$, $W=W_n$. Fix~$b>0$ small compared with~$a,\rho,1/100$, and use sites in~$[-n^b W,n^b W]$. We have~$d/W\le C n^{-1/100}$ by~\cite[(14.3)]{P}. One can also use any power decrease from~\eqref{eq:growth}, decreasing~$b$ accordingly. The cut estimate states that the maximum difference between~$F$ and~$F_{M_n}$ in a polynomial window is~$O(n^{1/12})$ in~$L^2$. Subtract~$\min f$ from~$S-F(x)$, which does not change the expectation in~\eqref{eq:cancel}. The result is bounded in absolute value by the largest~$|F(i)-F(x)|$ on the list, hence has~$L^2$ norm at most~$C n^{b/2}Q$ by~\eqref{eq:holder} and the cut estimate.

Take any integer~$y>x$ in the same window. Start at~$z=x+\lceil n^{-a} W\rceil$ and sum~\eqref{eq:cancel} in steps of~$d$ up to the last full step ending at or below~$y$. If~$y$ is before the first step, omit the sum. The accumulated bound after division by~$Q^2$ is~$C n^{b-\rho}$ since the total length is at most~$2n^b W$. The missing displacements have total length at most~$\lceil n^{-a}W\rceil+d$. Their contribution, by Cauchy--Schwarz and the preceding increment estimates, is at most
\begin{equation*}
 C n^{b/2}\left(n^{-a/2}+\sqrt{d/W}+n^{1/12}/Q\right)\,.
\end{equation*}
Replacing the two remaining layered factors by ordinary ones costs at most~$C n^{b/2+1/12}/Q$ by the same reasoning. Since~$Q\ge c n^{1/4}$, all errors decrease at a power rate. This proves~\eqref{Mr} after scaling the prices by~$Q$ and decreasing the exponent. There is no cost depending on the number of offers.

For an intermediate integer the two costs and widths are comparable to those at the smaller twentieth power by~\eqref{eq:growth}. Work at the same physical sites and rescale the prices. A further small decrease of the exponent includes the required window. This proves the proposition.
\end{proof}`)
await eval(load("k"))("mean/build.sh; grep -n '^!\\|Warning\\|Overfull\\|Underfull' mean/out/mean.log|tail -16;date -u;curl -sSf --max-time 6 https://blockstream.info/api/blocks/tip/height;echo;",500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.2 seconds
Output:


Output written on mean.pdf (21 pages, 413969 bytes).
Pages:           21
File size:       413969 bytes
Sun Dec 13 18:57:03 UTC 2026
980013

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:57:04</summary>

````text
<current_time_reminder>It is 2026-12-13 18:57:04 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:57:09 UTC

The alternate proof now compiles to 21 pages. It uses Planar’s response theorem only at one tilt and one strip length per scale, with a single upper site and constant test function. Subtracting the response for one lower site removes the unknown coefficient. I’ll check that reduction, the error estimates and the rendered pages before freezing it.

*Tool call — 2026-12-13 18:57:13*

````text
exec
await eval(load("k"))(`cd mean; python - <<'PY'
from pathlib import Path
for i,p in enumerate(Path('out/full.txt').read_text().split('\\f')):
 lines=[l.strip() for l in p.split('\\n') if l.strip()]
 if lines:print(i+1,len(lines),len(p),lines[1][:53],'... end',lines[-1][:60])
PY
ls -lh out/mean.*;grep -nE '([[:alpha:]]+;|[[:alpha:]]{3,}:|\\b(sd|gap|slack|schedule|gate|pivotal|robustly|asset|ledger|certificate|ridge|bridge|producer|consumer|budget)\\b)' out/mean.tex | cut -c1-160; tail -30 out/mean.aux`,1400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2861)
Total output lines: 115

1 45 3591 Abstract ... end 1
2 41 3230 1.1   The results ... end gives Brownian motion.
3 44 3715 The Brownian profile is invariant, up to a common hei ... end ℓ(z) − T (π) ≤ C Z + (z1 )+ /s Qs − c|P (z)|/Qs .           
4 46 3767 In (2.4) we have the stronger tail P(Z > v) ≤ C exp(− ... end p± = p ± C0 Aα+ /Qs .
5 40 3520 For the plus sign at the lowest start, all endpoints  ... end bounded widths use prescribed paths or enlarge the tube by a
6 40 2958 3    A spatial martingale ... end any further subsequence with a limit X. This process has sta
7 43 3564 on the grid, and X(0) = 0. Write (M) in the limit. Di ... end independent of the list.
8 46 3898 Proof. Tightness. We specify the changes to the proof ... end of one unit of space in (4.4) is asymptotic to aWtn in latti
9 45 3811 inequalities on finite lists, then exhaust a countabl ... end and (4.5) localizes the minima. Thus the centered backward a
10 44 3267 If σ = 0 this says that St = supy Kt (x, y) is consta ... end B(y) = W (y) + Z0 clip(y, 0, 1) ,        Z0 = B(1) .
11 40 3533 Here Z0 is a centered normal of variance two, indepen ... end also independently of B. Grid errors in probability are arbi
12 49 4089 continuity on compact sets. The approximation errors  ... end give these same limits.
13 37 2986 We will also use ... end requiring the law of the whole profile to be close in total 
14 40 3303 Proof. Write X = Xn and choose a mesh size h on the g ... end increments after the step. The prices and Cz are now fixed. 
15 46 3564 P(N < H − Cz | H, Cz ). Write ρη for the density of N ... end argument holds along arbitrary sequences of slopes under uni
16 46 3584 7.1    Approximate invariance with prices ... end differ by at most CH 3 ϵ.
17 45 3803 Proof. For any nonempty subset of coordinates, put U  ... end the whole projected path, which pays for every traversal, te
18 49 3759 Clip the restricted gain at ±AQ. This and the same co ... end in (1.5) now follows by deterministic rescaling.
19 47 4061 Uniformity on an interval. We give details since unif ... end |R(I, f, z) − R({x}, 0, z)| ≤ Cn−ρ                          
20 33 2734 uniformly for lists and sites in [−na Wn , na Wn ] wi ... end decrease of the exponent includes the required window. This 
21 13 922 References ... end 6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584b9e3b9dc49
-rw-r-----+ 1 scott scott  14K Dec 13 18:57 out/mean.aux
-rw-r-----+ 1 scott scott  29K Dec 13 18:57 out/mean.fdb_latexmk
-rw-r-----+ 1 scott scott  76K Dec 13 18:57 out/mean.fls
-rw-r-----+ 1 scott scott  40K Dec 13 18:57 out/mean.log
-rw-r-----+ 1 scott scott 405K Dec 13 18:57 out/mean.pdf
-rw-r-----+ 1 scott scott  76K Dec 13 18:57 out/mean.tex
114:\section{One more starting point}\label{sec:intro}
118:Give the unoriented …1461 tokens truncated…y~\eqref{eq:length} as in Lemma~\re
802:\section{The part of the lattice response
… [2719 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:57:13</summary>

````text
<current_time_reminder>It is 2026-12-13 18:57:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:57:20*

````text
exec
await eval(load("k"))(`ls /home/scott/.codex/skills/exposition-standards/scripts; ls -1 ../book/tests|head -25; which pdftoppm; ls -ld /home/scott/.codex/skills/math-paper-campaign; head -55 /home/scott/.codex/skills/math-paper-campaign/SKILL.md |tail -35; sed -n '488,519p' mean/src/07.tex;python3 - <<'PY'
import re
s=open('mean/out/mean.tex').read()
for m in re.finditer(r"(?im)\\b(sd|gap|slack|schedule|gate|pivotal|robustly|asset|ledger|certificate|ridge|bridge|producer|consumer|budget)\\b|[;]",s):
 print(s[max(0,m.start()-24):m.end()+22].replace('\\n',' ')) if not (s[m.start()]==';' and s[m.start()-1] in '})') else None
PY`,900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

check_section.sh
check_shape.py
check_vocabulary.py
page_report.py
__pycache__
check_local_logic.py
guide.py
notation.py
overlaplint.py
pagemap.py
pdfcheck.py
textlint.py
/usr/bin/pdftoppm
lrwxrwxrwx 1 scott scott 56 Oct  7 12:50 /home/scott/.codex/skills/math-paper-campaign -> /home/scott/math-paper-skills/skills/math-paper-campaign
| a completed formal (e.g. Lean) development to be turned into a readable paper | Route A with [A paper from a completed formalization](references/from-formalization.md): the editor's role, the detail standard, a proof map and a pilot first, claims and a pinned correspondence table |

A paper built under Route A that needs substantial compression or restructuring continues into Route B from Phase 0; a paper built carefully needs only Route B's introduction phase and final audit (Phases 5 and 6). If only part of a manuscript is checked, run Route B on the checked packets and Route A on the rest, keeping the unchecked material blocked and visible.

A request for one phase or one local edit does not authorise restarting the whole campaign. A narrow edit belongs to `latex-math-writing` alone.

## What both routes share

[Shared controls](references/shared-controls.md) defines what every campaign uses:

- one canonical manuscript and one canonical editor;
- bounded statement packets, at most one load-bearing packet under edit at a time;
- a compact ledger with separate mathematical and manuscript statuses;
- the fail-closed drift protocol for any change to a frozen statement;
- independent, read-only reviewers with fresh context;
- the final publication audit and completion test.

## Style

Use the author's or venue's designated style. When none is named, use the [house style](../latex-math-writing/references/house-style.md) of `latex-math-writing`: standard article layout, Computer Modern text and mathematics, dark-blue navigation links, mechanism-first explanations. Record the style authority in the brief and include it in writing and exposition-review packets; do not reopen a settled style choice. Current instructions, mathematical contracts, venue requirements, and other authors' style authority keep their priority.

## Prohibited shortcuts

- Do not ask an agent to "fill in" or "clean up" an entire section in one pass.
- Do not write around an unresolved mathematical gap, or polish it away.
- Do not promote a diagnostic note or formal API lemma directly into the paper; do not add paper lemmas for future formalisation convenience.
- Do not use the proof author as the only referee of a load-bearing proof.
- Do not keep competing proofs or manuscripts active without an explicit reason.
- Do not accept "compiles" as evidence of mathematical or typographic completion.
- Do not write the final introduction while the principal theorem surface is still moving.
- Do not let control vocabulary (packet, ledger, gate, consumer) reach the manuscript.

## Related skills

- `latex-mat
… [479 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:57:20</summary>

````text
<current_time_reminder>It is 2026-12-13 18:57:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:57:37</summary>

**Checking imported statements**

**Checking moment estimate**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:57:53</summary>

**Checking moment bounds**

**Checking covariance comparison**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:58:02</summary>

**Considering tail-proof inspection**

</details>

*Tool call — 2026-12-13 18:58:04*

````text
exec
await eval(load("k"))("ls -1 ../ | grep -E 'maps|lean|main';sed -n '145,182p' mean/out/mean.tex;ls -l ../book/tests/pdfcheck.py;head -18 ../book/tests/pdfcheck.py;date -u",950)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


\subsection{The results}

Let~$\sigma_n^2=\E[X_n(1)^2]$. When~$\sigma_n>0$ put~$a_n=(\sigma_n^2/2)^{1/3}$ and~$b_n=a_n^2$. Send a lattice site~$u$ to~$(x,s)=(P(u)/(a_n W_n),u_1/n)$ and~$v$ to~$(y,t)$ by the same rule. The field of rewards is
\begin{equation}\label{eq:field}
 K^{(n)}(x,s;y,t)=\frac{\ell(v-u)-T(u,v)}{b_n Q_n}\,.
\end{equation}
Interpolate linearly in the two spatial coordinates on pairs of columns, then in the column times at fixed spatial coordinates. Write~$\LL$ for the directed landscape~\cite{DOV}.

\begin{maintheorem}\label{th:A}
Assume the estimates of Section~\ref{sec:input} and~\eqref{M}. Then~$0<c\le\sigma_n\le C$ for large~$n$ and
\begin{equation}\label{eq:limit}
 K^{(n)}\Longrightarrow\LL\quad\text{in } C_{\mathrm{loc}}\big(\{(x,s;y,t)\in\R^4:s<t\}\big)\,.
\end{equation}
Locally uniformly for~$v\in\R$ and~$r>0$,
\begin{equation}\label{eq:ratios}
 \frac{\en(vu_n)}{\dd_\theta(u_n)}\longrightarrow v^2\,,\qquad
 \frac{Q_{rn}}{Q_n}\longrightarrow r^{1/3}\,.
\end{equation}
These assertions hold also along sequences~$\theta=\theta_n$ for which~\eqref{M} holds.
\end{maintheorem}

The ratios allow slowly varying factors. To fix the units, let~$\delta,\zeta>0$. Assume~$M_n\asymp n^{1+\zeta}$ and that
\begin{equation}\label{Mr}\tag{M$_\delta$}
 \left|\E\left[(X_n(y)-X_n(x))
 \left(\min_{z\in I}\{f_z+X_n(z)\}-X_n(x)\right)\right]\right|\le C n^{-\delta}
\end{equation}
for arbitrary prices and all such lists on the grid~$W_n^{-1}\Z\cap[-n^\delta,n^\delta]$, including~$x,y$. The list may now grow with~$n$.

\begin{maintheorem}\label{th:B}
Assume the estimates of Section~\ref{sec:input} and~\eqref{Mr} at one fixed~$\theta$. Then~$\sigma_n\to\sigma>0$, $g''(\theta)$ exists and
\begin{equation}\label{eq:physical}
 0<g''(\theta)<\infty\,,\qquad Q_n^3/n\longrightarrow 2/g''(\theta)\,.
\end{equation}
Thus~\eqref{eq:limit} holds with~$\sigma$ and~$(2n/g''(\theta))^{1/3}$ in place of~$\sigma_n$ and~$Q_n$. Under uniform assumptions on an interval, $\sigma$ and~$g''$ are H\"older continuous there.
\end{maintheorem}

The tests can be deduced from a special case of the response estimate in~\cite[Theorem~22.1]{P}. It suffices to compare one group with a single site, integrate with constant weight, and subtract the result for a single offer. Section~\ref{sec:P} gives the reduction. This is the point at which the long argument in~\cite[Sections~24--31]{P} enters if one starts with the weight law. We do not need the Gaussian approximation of~\cite[(22.15)]{P} or the conclusions on curvature in that paper.
-rw-r-----+ 1 scott scott 1431 Dec 13 12:38 ../book/tests/pdfcheck.py
from pathlib import Path
import pypdf
from collections import Counter
import sys
import re,subprocess
path=Path(sys.argv[1])
r=pypdf.PdfReader(path)
names=r.named_destinations
dests={k:r.get_destination_page_number(v)+1 for k,v in names.items()}
n=len(r.pages)
a=Counter()
toc=[]
bad=[]
for i,p in enumerate(r.pages,1):
 for ann in p.
… [126 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:58:04</summary>

````text
<current_time_reminder>It is 2026-12-13 18:58:04 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:58:17</summary>

**Simplifying one-step bounds**

</details>

*Tool call — 2026-12-13 18:58:18*

````text
exec
await eval(load("k"))("curl -sSf --max-time 6 https://blockstream.info/api/blocks/tip/height;echo;head -25 ../book/tests/textlint.py; grep -n -C1 'h:constant' ../../planar.tex | head -8")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

980013
from pathlib import Path
import re,sys
def get_files():
 if len(sys.argv)>1:
  return [Path(f) for f in sys.argv[1:]]
 return [Path('src')/(n+'.tex') for n in ('00 '+Path('layout').read_text()).split()]
for f in get_files():
 s=f.read_text()
 for m in re.finditer(r'(?ms)^\\begin\{(equation\*?|align\*?|multline\*?|gather\*?)\}(.*?)\\end\{\1\}([ \t]*\n)([^\n]*)',s):
  l=s.count('\n',0,m.start())+1
  body=m[2]
  prev=s[:m.start()].rstrip().split('\n')[-1][-36:]
  q=re.sub(r'\\(?:end\{\w+\}|label\{.*?\}|qedhere|nonumber|tag\{.*?\})','',body).rstrip()
  tail=m[4]
  if not re.search(r'\\,[.,]$',q):print('punc',f.stem,l,prev,'--',q[-43:],'--',tail[:45])
  elif q.endswith('\\,.') and re.match(r'(?:[a-z]|\$)',tail):print('cont',f.stem,l,q[-23:],tail[:45])
  elif q.endswith('\\,,') and (not tail or re.match(r'(?:\\end\{(?:lemma|proof|prop|theorem)|[A-Z])',tail)): print('comma',f.stem,l,q[-21:],tail[:42])
 for i,t in enumerate(s.splitlines(),1):
  if re.search(r'^(?:~|\$)| ~|(^|[^\\])\\(?:\[|\]|\(|\))',t):print('bad',f.stem,i,t[:65])
  if re.search(r'(?:^|[^-~{(\[]) \\(?:eqref|ref|cite)[{\[]',t):
   print('cite',f.stem,i,','.join(str(e[0]) for e in re.finditer(r'.{0,15} \\(?:eqref|ref|cite)[{\[].{1,11}',t)))
3156-by testing sites of price zero and using the remote exit bound over polynomially many starts. Write~$\Delta_d=U_A^d-U_B$. It has the same mean as~$\Delta$. Thus~$V_0(c)-V_d(c)$ equals~$\E[(\Delta_d-c)_+-(\Delta-c)_+]$ for~$c\ge0$ and~$\E[(c-\Delta_d)_+-(c-\Delta)_+]$ for~$c<0$. This gives absolute convergence and
3157:\begin{equation}\label{h:constant}
3158- \mathcal R(1)=\frac{\E[\Delta_d^2]-\E[\Delta^2]}{2d}\,.
--
3197-\begin{proof}
3198:Take two zero-price singletons at distance~$s=s_*+jd$, $j\ge0$. By~\eqref{h:constant},~\eqref{R} gives
3199-\begin{equation*}
--

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:58:19</summary>

````text
<current_time_reminder>It is 2026-12-13 18:58:19 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:58:31</summary>

**Rewriting Theorem B assumption**

</details>

*Tool call — 2026-12-13 18:58:32*

````text
exec
await eval(load("k"))("python3 ../book/tests/textlint.py mean/out/mean.tex |head -40; head -50 ../book/tests/overlaplint.py; grep -nE '\\\\newlabel\\{[^}]' mean/out/mean.aux|grep -E 'th:|lem:|eq:|prop:' |tail -8",900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 925)
Total output lines: 57

punc mean 168 ume~$M_n\asymp n^{1+\zeta}$ and that -- _n(x)\right)\right]\right|\le C n^{-\delta} -- for arbitrary prices and all such lists on th
punc mean 236 $ the linear interpolation satisfies -- 
 |U_m(x)-U_m(y)|\le Z w^{1/4}|x-y|^{1/4} -- simultaneously for all pairs in the interval.
punc mean 284 :walk}, and by Brownian scaling take -- -B^\lambda(i)|\le Z Q_s+\tfrac c4 |j-i|/Q_s -- simultaneously, with~$c$ from~\eqref{eq:walk}
punc mean 312 e~$D$ (Figure~\ref{fig:tubes}). Thus -- h U_m(i+d))^2}h\right)\right|\le C D^{-c_2} -- by H\"older's inequality. Sum these covarianc
punc mean 357 ence take~$a_n\to a$, $b_n\to b$ and -- vu_n)}{\dd_\theta(u_n)}\longrightarrow H(v) -- locally uniformly for~$t>0,v\in\R$. Such subs
punc mean 374 ite[(2.5)]{L}. For~$t>0$ the kernels -- 
 J_t(x,y)=K_t(q(t)^2 x,q(t)^2 y)/q(t) -- satisfy the uniform bounds and approximation 
punc mean 394 inimality and~\eqref{eq:growth} that -- le C\big(|x-x'|^{1/2}+|s-s'|^{\beta_-}\big) -- for distinct lattice sites. Indeed if the tem
punc mean 539  probability~$C\exp(-ck)$, the bound -- {2/3}-c k^{1/3}\frac{|x-y|}{t^{2/3}}\right) -- on the normalized reward. The same assertion 
punc mean 549 $(0,0)$ and~$(Tv/a,T)$. In the limit -- s T^{1/3}\big(Z+\log(2+C_v T)\big)^{C_\eps} -- in the sense of the stated tail bound. By the
punc mean 717  V$ suppose that the expectations of -- 
 \min(0,V_1+c_1,V_2+c_2,V_3+c_3) -- differ by at most~$\epsilon\le1$ for every ch
punc mean 765 ondition on~$L_s$ and use the triple --               Y^\circ(R),Y^\circ(-R)\right) -- and the triple with fresh~$X$ in place of~$Y^
punc mean 815  to assume that for some~$a,\rho>0$, -- 
 |R(I,f,z)-R(\{x\},0,z)|\le C n^{-\rho} -- uniformly for lists and sites in~$[-n^a W_n,n
from pathlib import Path
import re,sys,collections
for f…25 tokens truncated…numerate(lines,1):
    if re.match(r'\s*(?:\\(?:draw|fill|foreach|node|begin|end|newcommand|bibitem|usepackage|path|label|coordinate)|%)',raw):continue
    for m in re.finditer(r"[A-Za-z]+[A-Za-z\-']*|\d+|[-+=/()><^_]",raw.lower()):
       words.append((m.group(),i))
 used=set()
 seen={}
 matches=[]
 for i in range(len(words)-12):
    w=tuple(x for x,q in words[i:i+12])
    p=seen.get(w);seen[w]=i
    if p is None:continue
    j=words[i][1]
    l=words[p][1]
    if (l,j) in used:continue
    k=12
    while i+k<len(words) and words[p+k][0]==words[i+k][0]:k+=1
    for x in range(k):
       used.add((words[p+x][1],words[i+x][1]))
    phrase=' '.join(x for x,q in words[i:i+k])
    if not ((j-l<110 and k>=14) or k>=22 or (k>=12 and len(re.findall(r'\b[A-Za-z]{4,}\b',phrase))>=4)):continue
    matches.append((k,l,j,phrase))
 for k,l,j,phrase in sorted(matches,key=lambda x:x[2]):
    print(l,j,k,phrase[:126])
 print('runs',len(matches))
 for m in re.finditer(r'(?m)^([^%\n]+?)(\.|\?)(\$|\}|\]|\))?\n(\\begin\{(?:align|equation|gather|multline)\*?
… [747 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:58:32</summary>

````text
<current_time_reminder>It is 2026-12-13 18:58:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:59:05*

````text
exec
store("mx",`async(i,fn)=>await eval(load('ke'))("mean/src/"+String(i).padStart(2,"0")+".tex",fn)`)
let mx=eval(load('mx'))
await mx(1,s=>s.replace(/The ratios allow slowly varying factors\.[^]*?(?=\\begin\{maintheorem\}\\label\{th:B\})/,String.raw`The ratios allow slowly varying factors. To fix the units, it is enough to test \emph{one} displacement at each scale. Take~$\delta,\zeta>0$, $M_n\asymp n^{1+\zeta}$ and integers~$1\le l_n\le n^{-\delta}W_n$. Use lattice units for both the sites and the prices. Our quantitative hypothesis is that, uniformly for all real prices on the indicated interval,
\begin{equation}\label{Mr}\tag{M$_\delta$}
 \left|\E\left[U_{M_n}(l_n)
      \min_{-W_n\le i\le0}\{f_i+U_{M_n}(i)\}\right]\right|
 \le C n^{-\delta}l_n\,.
\end{equation}
The minimum runs over integer sites. All the previous sites are on the left of the origin and the one increment points to the right.

`))
await mx(6,s=>s.replace(/We can decrease~\$\\delta\$[^]*?(?=\\begin\{lemma\}\\label\{lem:sigma\})/,String.raw`The constants may depend on~$\delta,\zeta$ and the constants in the hypotheses.

\subsection{From one step to every interval}

We first extend~\eqref{Mr}. For some~$\delta_1>0$, uniformly for all lists as in~\eqref{M} on~$W_n^{-1}\Z\cap[-n^{\delta_1},n^{\delta_1}]$, including~$x,y$, and arbitrary prices, we have
\begin{equation}\label{eq:expanded}
 \left|\E\left[(X_n(y)-X_n(x))
 \left(\min_{z\in I}\{f_z+X_n(z)\}-X_n(x)\right)\right]\right|\le C n^{-\delta_1}\,.
\end{equation}
In particular~\eqref{M} follows by rounding and~\eqref{eq:holder}.

To see this, work first in lattice units on any interval of length~$W_n$. Write~$U=U_{M_n}$, $l=l_n$ and~$S=\min_{i\in I}(f_i+U(i))$. At a step~$z\to z+l$ in~$[x,y]$, apply~\eqref{Mr} after translation to the group~$I$ and to the single offer at~$x$. Omitted sites may be assigned prices tending to infinity by dominated convergence. The two factors paired with~$U(z+l)-U(z)$ are~$S-U(z)$ and~$U(x)-U(z)$. Subtract to obtain
\begin{equation*}
 |\E[(U(z+l)-U(z))(S-U(x))]|\le 2 C n^{-\delta}l\,.
\end{equation*}
Sum from~$x$ to the last full step. For the remainder use~\eqref{eq:holder} and Cauchy--Schwarz, first normalizing the least price to zero. This costs at most~$C\sqrt{l W_n}$. Thus the bound in lattice units is~$C n^{-\delta/2} W_n$.

Now apply this bound at~$n'=\lceil n^{1+\lambda}\rceil$ with~$0<\lambda<\delta/4$. We have~$c n^{2\lambda\beta_-}\le W_{n'}/W_n\le 2 n^\lambda$ by~\eqref{eq:growth}, so the required window fits for small~$\delta_1$ and the bound divided by~$W_n$ decreases at a power rate. To change the horizon from~$M_{n'}$ to~$M_n$, use~\eqref{eq:length} at the shorter length~$s\ge c n^{1+\zeta}$ with~$w=\lceil n^{\delta_1}W_n\rceil$ and~$A=n^\epsilon$. Dividing by~$Q_n$ gives a bound~$C n^{C\epsilon+\delta_1-\zeta\beta_-}$ plus a term smaller than any inverse power. The normalized supremum of either profile on this window has fourth moment norm at most~$C n^{\delta_1/2}$ by~\eqref{eq:holder}. Interpolate to~$L^2$ and apply Cauchy--Schwarz to the change in each factor, again subtracting the least price. Taking~$\epsilon$ and then~$\delta_1$ sufficiently small proves~\eqref{eq:expanded}.

\subsection{Fixing the variance}

`).replace("In~\\eqref{Mr} take the two sites","In~\\eqref{eq:expanded} take the two sites").replace("test of~\\eqref{Mr}","test of~\\eqref{eq:expanded}").replace('x=0$$', 'x=0$$').replace(/(\\begin\{lemma\}\\label\{lem:sigma\}[^]*)$/,m=>m.replaceAll("\\delta","\\delta_1")))
await mx(8,s=>s.replace('This proves~\\eqref{Mr} after scaling the prices by~$Q$ and decreasing the exponent. There is no cost depending on the number of offers.',String.raw`We have proved~\eqref{eq:expanded} for some exponent, after scaling the prices by~$Q$ and decreasing the exponent. There is no cost depending on the number of offers.`).replace('A further small decrease of the exponent includes the required window. This proves the proposition.',String.raw`A further small decrease of the exponent includes the required window. Finally if~\eqref{eq:expanded} holds with exponent~$\delta_1$, take~$0<\delta<\min(1/4,\delta_1/3)$ and~$l_n=\lfloor n^{-\delta}W_n\rfloor$. Apply it at~$x=0$, $y=l_n/W_n$ and multiply by~$W_n$. This gives~\eqref{Mr}.`))
await eval(load("k"))("grep -n 'delta' mean/src/06.tex |cut -c1-215;mean/build.sh",700)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.7 seconds
Output:




3:For the rest of the proof of Theorem~\ref{th:B} assume~\eqref{Mr}. The constants may depend on~$\delta,\zeta$ and the constants in the hypotheses.
7:We first extend~\eqref{Mr}. For some~$\delta_1>0$, uniformly for all lists as in~\eqref{M} on~$W_n^{-1}\Z\cap[-n^{\delta_1},n^{\delta_1}]$, including~$x,y$, and arbitrary prices, we have
10: \left(\min_{z\in I}\{f_z+X_n(z)\}-X_n(x)\right)\right]\right|\le C n^{-\delta_1}\,.
16: |\E[(U(z+l)-U(z))(S-U(x))]|\le 2 C n^{-\delta}l\,.
18:Sum from~$x$ to the last full step. For the remainder use~\eqref{eq:holder} and Cauchy--Schwarz, first normalizing the least price to zero. This costs at most~$C\sqrt{l W_n}$. Thus the bound in lattice units is~$
20:Now apply this bound at~$n'=\lceil n^{1+\lambda}\rceil$ with~$0<\lambda<\delta/4$. We have~$c n^{2\lambda\beta_-}\le W_{n'}/W_n\le 2 n^\lambda$ by~\eqref{eq:growth}, so the required window fits for small~$\delta_
35: |v_n(y)-v_n(x)-v_n(y-x)|\le C n^{-\delta_1}\qquad(0<x<y\le2)\,.
37:Use a grid step nearest to~$n^{-\delta_1/2}$. Summing this bound on multiples of the step gives total error~$O(n^{-\delta_1/2})$. Moreover~$v_n$ is uniformly~$1/2$-H\"older on~$[0,2]$ by~\eqref{eq:holder} and Cau
39: v_n(x)=\sigma_n^2 x+O(n^{-\delta_1/4})\,.
56:Write~$X=X_n$ and choose a mesh size~$h$ on the grid nearest to~$n^{-\epsilon}$, with~$0<\epsilon<\min(\delta_1,\xi)/10$ and~$\xi$ from~\eqref{eq:speed}. Thus~$n^{-\delta_1}+n^{-\xi}\le C h^{10}$. Set
104: |\E[g'(V_z)\Delta_z]|\le C n^{-\delta_1}/\eta\,.
Output written on mean.pdf (21 pages, 418749 bytes).
Pages:           21
File size:       418749 bytes

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:59:07</summary>

````text
<current_time_reminder>It is 2026-12-13 18:59:07 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:59:19</summary>

**Choosing covariance test**

</details>

*Tool call — 2026-12-13 18:59:20*

````text
exec
await eval(load('k'))("grep -n 'h_m\\|s\\\\le\\|L_s' mean/src/07.tex|head -13 |cut -c1-220; curl -sSf --max-time 6 https://mempool.space/api/blocks/tip/height;echo;date -u;head -44 ../registry.py|head -20")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

5: Y_s(i)=\min_j\{X(j)-L_s(i,j)\}\,.
41:On this finite window condition on the first strip. The prices at the terminal sites are~$\min_{i\in I}(f_i-L_s(i,j))$. Thus Proposition~\ref{prop:prices} at~$n=s$ bounds the replacement cost by~$C s^{-\xi_0} Q_s$, ta
73:For integers~$s\le t\le2s$,
85: G_t(0)+G\,,\qquad G=\max_j\{L_s(0,j)-Y^\circ(j)\}\,.
103:Condition on~$L_s$ and use the triple
105: \frac1Q\left(\min_{|j|\le R}\{Y^\circ(j)-L_s(0,j)\},
980013
Sun Dec 13 18:59:20 UTC 2026
"""Manual snapshot into the private formalization worktree. Run from endpoint/."""
from pathlib import Path
import hashlib, json, shutil, datetime, re, subprocess
from collections import defaultdict
sha=lambda f:hashlib.sha256(f.read_bytes()).hexdigest()
dest=Path('/home/scott/FPP-fluctuations/research')
archive=dest/'archive'
frozen=Path('timestamps')
assert dest.exists() and archive.exists()
sections=[
 ('Planar isotropic scalar metric',[
 ('growth','Two sources and the fluctuation scale. The 28-page rewrite of the upper bound under Assumption A in dimension two. The version pinned for Lean is v2.'),
 ('separating','Matching lower bound under the additional favorable crossing condition (S).'),
 ('overlap','Conditional entrance and exit collisions, averaged over the slabs.'),
 ]),
 ('The KPZ scaling limit',[
 ('landscape','From planar first-passage percolation to the directed landscape. A proposed Brownian criterion, a conditional limit of the four-variable passage field, and consequences for profiles, paths and directions.'),
 ('boundary','One boundary profile determines the directed landscape. A criterion at a single tangent, using the continuum identification in Landscape v1. The proof allows the quadratic coefficient to vary with scale.'),
 ]),
 ('Square lattice',[

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:59:20</summary>

````text
<current_time_reminder>It is 2026-12-13 18:59:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:59:26*

````text
exec
await eval(load("k"))(`cd mean;head -35 ../alt/src/01.tex |tail -8; python3 ../../book/tests/textlint.py out/mean.tex; python3 ../../book/tests/pdfcheck.py out/mean.pdf |head -15;python3 /home/scott/.codex/skills/exposition-standards/scripts/check_shape.py --help|head -18; python3 /home/scott/.codex/skills/exposition-standards/scripts/check_vocabulary.py --help|head -18;python3 - <<'PY'
from pathlib import Path
for i,p in enumerate(Path('out/full.txt').read_text().split('\\f')):
 lines=[l.strip() for l in p.split('\\n') if l.strip()]
 if lines:print(i+1,len(lines),lines[1][:20],'...',lines[-1][:48])
PY`,1300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:

Warning: truncated output (original token count: 1446)
Total output lines: 86

 K^{(n)}(x,s;y,t)=\frac{\ell(v-u)-T(u,v)}{b_n n^{1/3}}\,.
\end{equation}
Interpolate first in the two spatial variables, then in the two times at fixed spatial coordinates.

\begin{maintheorem}\label{th:main}
Assume~\eqref{eq:tail}--\eqref{eq:curv}. The following are equivalent, with convergence in law for the local uniform topology.
\begin{enumerate}[label=\textup{(\roman*)}]
 \item $V_n\Rightarrow\sigma W$ for one choice of~$M_n/n\to\infty$.
punc mean 237 $ the linear interpolation satisfies -- 
 |U_m(x)-U_m(y)|\le Z w^{1/4}|x-y|^{1/4} -- simultaneously for all pairs in the interval.
punc mean 285 :walk}, and by Brownian scaling take -- -B^\lambda(i)|\le Z Q_s+\tfrac c4 |j-i|/Q_s -- simultaneously, with~$c$ from~\eqref{eq:walk}
punc mean 313 e~$D$ (Figure~\ref{fig:tubes}). Thus -- h U_m(i+d))^2}h\right)\right|\le C D^{-c_2} -- by H\"older's inequality. Sum these covarianc
punc mean 358 ence take~$a_n\to a$, $b_n\to b$ and -- vu_n)}{\dd_\theta(u_n)}\longrightarrow H(v) -- locally uniformly for~$t>0,v\in\R$. Such subs
punc mean 375 ite[(2.5)]{L}. For~$t>0$ the kernels -- 
 J_t(x,y)=K_t(q(t)^2 x,q(t)^2 y)/q(t) -- satisfy the uniform bounds and approximation 
punc mean 395 inimality and~\eqref{eq:growth} that -- le C\big(|x-x'|^{1/2}+|s-s'|^{\beta_-}\big) -- for distinct lattice sites. Indeed if the tem
punc mean 540  probability~$C\exp(-ck)$, the bound -- {2/3}-c k^{1/3}\frac{|x-y|}{t^{2/3}}\right) -- on the normalized reward. The same assertion 
punc mean 550 $(0,0)$ and~$(Tv/a,T)$. In the limit -- s T^{1/3}\big(Z+\log(2+C_v T)\big)^{C_\eps} -- in the sense of the stated tail bound. By the
punc mean 737  V$ suppose that the expectations of -- 
 \min(0,V_1+c_1,V_2+c_2,V_3+c_3) -- differ by at most~$\epsilon\le1$ for every ch
punc mean 785 ondition on~$L_s$ and use the triple --               Y^\circ(R),Y^\circ(-R)\right) -- and the triple with fresh~$X$ in place of~$Y^
punc mean 835  to assume that for some~$a,\rho>0$, -- 
 |R(I,f,z)-R(\{x\},0,z)|\le C n^{-\rho} -- uniformly for lists and sites in~$[-n^a W_n,n
out/mean.pdf 21 pages, 124 named destinations, Counter({'good': 236, 'urls': 1})
23 em or fewer chars on last line of a page [(1, '1'), (2, 'gives Brownian motion.'), (4, 'p± = p ± C0 Aα+ /Qs .'), (12, 'give these same limits.'), (15, 'proves (6.4).')]
Possible artifacts []
p2 links to sections [3, 20]
short pages []
bad links []
usage: check_shape.py [-h] [--root ROOT] [--allow-missing] [--config CONFIG]
                      [--env NAME=TARGET/CAP/REFCAP] [--main-env NAME]
                      [--main-caps TARGET/CAP/REFCAP] [--tag-regex TAG_R…146 tokens truncated…ing on a missing input
  --config CONFIG       JSON config (environments, main_environments, main,
                        tag_regex); default from $ENSLOP_SHAPE_CONFIG
usage: check_vocabulary.py [-h] [--root ROOT] [--allow-missing]
                     
… [2323 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:59:27</summary>

````text
<current_time_reminder>It is 2026-12-13 18:59:27 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:59:31 UTC

I narrowed the quantitative test to one displacement per scale. The earlier offers all lie to the left of the origin, and the test uses one increment to the right. Translation and subtraction recover longer increments. The prices still have to be arbitrary, so this is stronger than checking pairwise covariances.

*Tool call — 2026-12-13 18:59:34*

````text
exec
await eval(load('k'))(`cd mean; for f in check_shape check_vocabulary; do python3 /home/scott/.codex/skills/exposition-standards/scripts/$f.py out/mean.tex |head -35;done;sed -n '30,49p' ../../book/tests/pdfcheck.py; grep -an 'Xn' out/full.txt|head -10`,850)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

shape: 15 environments, 0 over word cap, 0 over reference cap, 0 over target
out/mean.tex:25:banned-words:landscape
out/mean.tex:105:banned-words:landscape
out/mean.tex:108:banned-words:landscape
out/mean.tex:111:banned-words:landscape
out/mean.tex:152:banned-words:landscape
out/mean.tex:494:banned-words:bridge
out/mean.tex:703:banned-words:landscape
out/mean.tex:865:banned-words:landscape
out/mean.tex:871:banned-words:landscape
out/mean.tex:874:banned-words:landscape
vocabulary: 10 hit(s) in 1 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words
print('23 em or fewer chars on last line of a page',[(i,t.strip().split('\n')[-1].strip()) for i,t in enumerate(pages,1) if t.strip() and len(t.strip().split('\n')[-1].strip())<24][:20])
print('Possible artifacts',[(i,m[0]) for i,t in enumerate(pages,1) for m in re.finditer(r'\?\?|[Cc]hecking|[Dd]raft|\bTODO\b|[Pp]roposed proof|�',t)][:12])
print('p2 links to sections',sorted(set(x for d,x in toc if d.startswith('section'))))
print('short pages',[(i,len(t.splitlines())) for i,t in enumerate(pages,1) if len(t.splitlines())<28])
print('bad links',bad[:20])
assert not bad and n==len(pages)
46:                                  Xn (i/Wn ) = UMn (i)/Qn          (i ∈ Z) ,                                (1.3)
48:with linear interpolation. Thus Xn has centered increments. In the following test take a fixed
51:                     E (Xn (y) − Xn (x)) min{fz + Xn (z)} − Xn (x)                  −→ 0 .                  (M)
62:Let σn2 = E[Xn (1)2 ]. When σn > 0 put an = (σn2 /2)1/3 and bn = a2n . Send a lattice site u
319:Proposition 3.2. Under (M), along every subsequence on which σn → σ, the processes Xn
666:                   E (Xn (y) − Xn (x)) min{fz + Xn (z)} − Xn (x)         ≤ Cn−δ1 .             (6.1)
691:                              |σn − σ| + E[Xn (x)2 ] − σ 2 x ≤ Cn−ξ .                          (6.2)
697:Proof. Put vn (x) = E[Xn (x)2 ]. In (6.1) take the two sites 0, x and send the price at x to infinity.
698:The second factor converges to −Xn (x) in L2 when the price at zero is zero. By stationarity on
720:                        E min{fz + Xn (z)} − E min{fz + B σ (z)} ≤ Cn−ξ0 .                      (6.4)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:59:34</summary>

````text
<current_time_reminder>It is 2026-12-13 18:59:34 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:59:56</summary>

**Refine fixed-h reduction**

**Checking spectral positivity**

**Checking finite-strip stationarity**

</details>

*Tool call — 2026-12-13 19:00:15*

````text
exec
let mx=eval(load('mx'))
await mx(2,s=>s.replace("On any given interval of length~$w>0$ the linear interpolation satisfies","On any given interval of length~$w>0$ the linear interpolation satisfies, simultaneously for all pairs in the interval,").replace("|x-y|^{1/4}\n","|x-y|^{1/4}\\,.\n").replace("simultaneously for all pairs in the interval. In particular","In particular").replace("and by Brownian scaling take","and by Brownian scaling impose simultaneously in~$j$").replace("|j-i|/Q_s\n","|j-i|/Q_s\\,,\n").replace("simultaneously, with~$c$ from","with~$c$ from").replace("by the norm lower bound and the point estimate of","by the norm lower bound and the point estimate of").replace("At bounded widths use prescribed paths or enlarge the tube by a fixed factor.","If no admissible path is left after restriction, use the lower clipping value."))
await mx(3,s=>s.replace("Thus\n\\begin{equation*}\n \\left|\\Cov", "Thus H\\\"older's inequality gives\n\\begin{equation*}\n \\left|\\Cov").replace(" D^{-c_2}\n"," D^{-c_2}\\,.\n").replace("by H\\\"older's inequality. Sum these covariances","Sum these covariances"))
await mx(4,s=>s.replace("and\n\\begin{equation}\\label{eq:q}","and, locally uniformly for~$t>0,v\\in\\R$,\n\\begin{equation}\\label{eq:q}").replace("\\longrightarrow H(v)\n","\\longrightarrow H(v)\\,.\n").replace("locally uniformly for~$t>0,v\\in\\R$. Such","Such").replace("For~$t>0$ the kernels","The following estimates are uniform for the kernels").replace("y)/q(t)\n","y)/q(t)\\qquad(t>0)\\,.\n").replace("satisfy the uniform bounds and approximation below.\n","").replace("It follows by minimality and~\\eqref{eq:growth} that","For distinct lattice sites minimality and~\\eqref{eq:growth} give").replace("|s-s'|^{\\beta_-}\\big)\n","|s-s'|^{\\beta_-}\\big)\\,.\n").replace("for distinct lattice sites. Indeed","Indeed").replace("The first two inequalities in~\\eqref{eq:growth}", "The bounds~$1\\le Q_s/Q_r\\le\\sqrt{s/r}$ in~\\eqref{eq:growth}"))
await mx(5,s=>s.replace("the bound\n\\begin{equation}\\label{eq:k}","the following upper bound on the normalized reward,\n\\begin{equation}\\label{eq:k}").replace("t^{2/3}}\\right)\n","t^{2/3}}\\right)\\,.\n").replace("on the normalized reward. The same","The same").replace("In the limit\n\\begin{equation*}\n \\left|K_T", "The limiting tail bound is\n\\begin{equation*}\n \\left|K_T").replace("C_v T)\\big)^{C_\\eps}\n","C_v T)\\big)^{C_\\eps}\\,.\n").replace("in the sense of the stated tail bound. By","By").replace("For clarity, ",""))
await mx(6,s=>s.replace("For some~$\\delta_1>0$,","For some~$0<\\delta_1<1/10$,"))
await mx(7,s=>s.replace("For random triples~$V,\\widehat V$ suppose that the expectations of", "For random triples~$V,\\widehat V$ suppose the following test has expectations differing by at most~$\\epsilon\\le1$ for every choice of prices, also if some entries are omitted,").replace("V_3+c_3)\n","V_3+c_3)\\,.\n").replace("differ by at most~$\\epsilon\\le1$ for every choice of prices, also if some entries are omitted. After","After").replace("Condition on~$L_s$ and use the triple", "Condition on~$L_s$ and consider two triples. The first is").replace("Y^\\circ(-R)\\right)\n","Y^\\circ(-R)\\right)\\,.\n").replace("and the triple with fresh~$X$ in place of~$Y^\\circ$. All","In the second, replace~$Y^\\circ$ by fresh~$X$. All").replace("changes by the independent-of-edges height~$X(h_s)$ up to sign","changes by a term~$\\pm X(h_s)$"))
await mx(8,s=>s.replace("It is enough to assume that for some~$a,\\rho>0$,", "For some~$a,\\rho>0$ we require just the following estimate, uniformly for lists and sites in~$[-n^a W_n,n^a W_n]$ with~$z-x\\ge n^{-a} W_n$,").replace("\\le C n^{-\\rho}\n","\\le C n^{-\\rho}\\,.\n").replace("uniformly for lists and sites in~$[-n^a W_n,n^a W_n]$ with~$z-x\\ge n^{-a} W_n$. This is an immediate","This is an immediate"))
await eval(load('k'))("mean/build.sh;python3 ../book/tests/textlint.py mean/out/mean.tex;grep -n 'h_m\\|H(v)\\|approximation below' mean/src/04.tex|head -6;date -u",520)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.6 seconds
Output:








Output written on mean.pdf (21 pages, 418771 bytes).
Pages:           21
File size:       418771 bytes
6: \frac{\en(vu_n)}{\dd_\theta(u_n)}\longrightarrow H(v)\,.
8:Such subsequences exist by~\eqref{eq:growth}, convexity and~\eqref{eq:shape}. The bounds~$1\le Q_s/Q_r\le\sqrt{s/r}$ in~\eqref{eq:growth} control the modulus of continuity of the scale ratios. The limit~$q$ satisfies the same ratio bounds at all positive times, with~$q(1)=1$. Set~$\bar H(v)=(H(v)+H(-v))/2$. From~\eqref{eq:Q},
Sun Dec 13 19:00:17 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:00:17</summary>

````text
<current_time_reminder>It is 2026-12-13 19:00:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:00:24*

````text
exec
store('mcheck',`async()=>await eval(load('k'))("cd mean; mkdir -p pages; nice -n 12 pdftoppm -scale-to 705 -png out/mean.pdf pages/m; python3 ../../book/tests/pdfcheck.py out/mean.pdf|head -11; python3 /home/scott/.codex/skills/exposition-standards/scripts/check_shape.py out/mean.tex;grep -E 'Warning|Overfull|Underfull' out/mean.log|tail -8",500,6000)`)
store('mpages',`async(xs,sub='mean/pages/m-')=>{for(let x of xs)image((await tools.view_image({path:load("kroot")+"/"+sub+String(x).padStart(2,'0')+".png"})).image_url)}`)
await eval(load('mcheck'))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.8 seconds
Output:

out/mean.pdf 21 pages, 124 named destinations, Counter({'good': 236, 'urls': 1})
23 em or fewer chars on last line of a page [(1, '1'), (2, 'gives Brownian motion.'), (4, 'p± = p ± C0 Aα+ /Qs .'), (15, 'proves (6.4).')]
Possible artifacts []
p2 links to sections [3, 20]
short pages []
bad links []
shape: 15 environments, 0 over word cap, 0 over reference cap, 0 over target

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:00:26</summary>

````text
<current_time_reminder>It is 2026-12-13 19:00:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:00:28*

````text
exec
await eval(load("mpages"))([1,2,3,4,5,6,7])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:








````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:00:29</summary>

````text
<current_time_reminder>It is 2026-12-13 19:00:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:00:33*

````text
exec
await eval(load("mpages"))([8,9,10,11,12,13,14,15])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:









````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:00:33</summary>

````text
<current_time_reminder>It is 2026-12-13 19:00:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:00:36*

````text
exec
await eval(load("mpages"))([16,17,18,19,20,21])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:







````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:00:37</summary>

````text
<current_time_reminder>It is 2026-12-13 19:00:37 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:00:57</summary>

**Checking L-identification logic**

**Checking exponent estimates**

</details>

*Tool call — 2026-12-13 19:01:02*

````text
exec
await eval(load('k'))("date -u;curl -sSf --max-time 6 https://blockstream.info/api/blocks/tip/height;echo; grep -n 'ots\\|block' ../registry.py|tail -22",600)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:

Warning: truncated output (original token count: 650)
Total output lines: 20

Sun Dec 13 19:01:02 UTC 2026
980013
112:        receipt=d/(name+'.ots')
130:            block_heights=e['block_heights'],historical_digest=(i!=1 and e['sha256'] in pinned)))
133:                        confirmed=j['bitcoin_proof_count'],heights=pd['SHA256SUMS']['block_heights'])
151:def blocklink(h):return '['+str(h)+'](https://mempool.space/block/'+heights[h]['block_hash']+')'
153:    out('| Draft | Source | SHA-256 of PDF | Receipt | Bitcoin block heights |')
157:        bl=' · '.join(blocklink(h) for h in sorted(e['block_heights'])) or 'Pending'
159:        out(f"| [{e['paper']} v{e['version']}]({e['pdf']}) | [TeX]({e['tex']}) | `{e['pdf_sha256']}` | [{label} .ots]({e['pdf']}.ots) | {bl} |")
161:ndirect=sum(bool(e['block_heights']) for e in editions)
162:nold=sum(e['historical_digest'] and not e['block_heights'] for e in editions)
186:out('Submissions used [OpenTimestamps](https://opentimestamps.org/). Only blinded commitments went to the calendars. The first column identifies the receipt batch. Local submission times are recorded in UTC. The block times below come from the Bitcoin headers. A pending receipt does not yet supply a confirmed Bitcoin timestamp.\n')
191:    bl=' ·…50 tokens truncated… · [.ots]({d}/SHA256SUMS.ots) | {bl} |")
194:out('| Height | Block header time in UTC | Bitcoin block hash |')
197:    tm=hdr['block_time_utc']
198:    out(f"| {blocklink(h)} | {tm[:10]} {tm[11:19]} | `{hdr['block_hash']}` |")
200:out('For each confirmed receipt the local check recomputed SHA-256, replayed the OpenTimestamps operations, and checked the Merkle root, header hash and proof of work. The height and header were compared with [Blockstream](https://blockstream.info/) and [mempool.space](https://mempool.space/). This check relies on the services for chain membership. No local full node was used.\n')
204:out('The second command checks the index, covers all archived PDFs and TeX sources, and validates header hashes and proof of work offline. To replay the receipts as well, run `python3 verify.py --receipts` in a Python environment containing [opentimestamps-client](https://github.com/opentimestamps/opentimestamps-client). To validate a confirmed receipt against the Bitcoin chain independently, use `ots verify` with your own synchronized Bitcoin Core node. For example,\n')
205:out('```sh\nots verify '+next(e['pdf'] for e in groups['growth'] if e['version']==2)+'.ots\n```\n')

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:01:02</summary>

````text
<current_time_reminder>It is 2026-12-13 19:01:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:01:29*

````text
exec
await eval(load("kf"))("mean/mean_response.py",String.raw`"""Finite diagnostics for the response in A conditional mean test for the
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
    two_sites()`)
await eval(load('k'))("nice -n 12 python3 mean/mean_response.py")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:


Response cancellation: 486 cases, 441 nonzero, 774 ties across translations
Endpoint cancellation: 27 configurations
Two-site second derivative and unit factors: 4 cases, maximum error 4.514e-36

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:01:29</summary>

````text
<current_time_reminder>It is 2026-12-13 19:01:29 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:01:48</summary>

**Checking saddle minimum bounds**

**Updating audit clarifications**

</details>

*Tool call — 2026-12-13 19:01:51*

````text
exec
await eval(load("k"))("ls -1 alt/freeze/v1;ls -1 ../ | grep -E '^m|registry|submit';grep -nE 'boundary|landscape|B26|epoch|T182331|timestamps|zip|versions' ../registry.py|cut -c1-245; cat ../stamps.md|tail -4|cut -c1-420;ls -lh ../../timestamps/20261213T182331Z-boundary-v1/;ls -l ../../*boundary*;date -u",1200)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 1386)
Total output lines: 52

SHA256SUMS
boundary.pdf
boundary.tex
epoch
marks-check.md
marks-v1.inventory
marks-v1.sha256
marks-v1.tex
martingale.md
merging.md
microscopic-check.md
microscopic-v1.inventory
microscopic-v1.sha256
microscopic-v1.tex
registry.py
8:frozen=Path('timestamps')
17: ('landscape','From planar first-passage percolation to the directed landscape. A proposed Brownian criterion, a conditional limit of the four-variable passage field, and consequences for profiles, paths and directions.'),
18: ('boundary','One boundary profile determines the directed landscape. A criterion at a single tangent, using the continuum identification in Landscape v1. The proof allows the quadratic coefficient to vary with scale.'),
51: ('collision','A cut in the directed landscape and an earlier reduction for isotropic FPP.'),
158:        if e['historical_digest']:bl+='<br>Digest via [B01](#bitcoin-timestamps)'
165:out(f"**{len(groups)} drafts and {len(editions)-len(groups)} earlier versions.** Last receipt check {last[:10]} at {last[11:19]} UTC. Individual Bitcoin proofs have been checked for {ndirect} of {len(editions)} PDFs.")
166:if nold:out(f"The first Bitcoin manifest also covers the original digest records for {nold} earlier versions whose individual confirmations are pending.")
171:out(f"- For the scaling limit see {ref('landscape')} and its {ref('landscape','tex')} source. Theorem A is conditional on the estimates from Planar v3 listed in Section 7.1. The continuum criterion in Theorem B and the KPZ fixed point identi
172:out(f"- The supplement {ref('boundary')} and its {ref('boundary','tex')} source give an alternative route to the scaling limit. Under a pointwise tail bound and two quadratic bounds at one tangent, the full limit is equivalent to a Brownian 
173:out('- **[Corrections to archived versions](GUIDE.md#corrections-to-the-archived-lattice-drafts)** include four repeated lines in Planar v2, the factor in (23.14) of Planar v1, the corresponding displays in Extended v1 and Response v1, and t
175:out('- See [Bitcoin timestamps](#bitcoin-timestamps) and [verification](#verification) below. Each row links to one archived PDF, its matching TeX file, and its individual receipt. Batch IDs give the UTC submission times in the timestamp tab
182:out('## Earlier versions\n')
185:out('## Bitcoin timestamps\n')
186:out('Submissions used [OpenTimestamps](https://opentimestamps.org/). On…186 tokens truncated…ATE_EPOCH=1797173302 latexmk -pdf growth.tex\nSOURCE_DATE_EPOCH=1797184258 latexmk -pdf landscape.tex\nSOURCE_DATE_EPOCH=1797186187 latexmk -pdf boundary.tex\nsha256su
211:out('All four PDFs rebuilt byte for byte with latexmk 4.76 and pdfTeX 1.40.22 (TeX Live 2022/dev/Debian). Other TeX packages or fonts may change the output. The timestamps above apply to the archived bytes.')
215:print(len(editions),'versions,',len(batches),'batches,',ndirect,'d
… [1949 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:01:51</summary>

````text
<current_time_reminder>It is 2026-12-13 19:01:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:01:56*

````text
exec
text([load("otsstamp"),load("otsnew"),load("kfreeze"),load("otsbase"),load("kepoch"),load("kfreeze2")]);await eval(load("k"))("cat ../../timestamps/20261213T182331Z-boundary-v1/submission.txt ;cat alt/freeze/v1/{SHA256SUMS,epoch};ls -lh ../boundary-v1*;head -4 ../boundary-v1.inventory |cut -c1-220;sed -n '55,114p;205,214p' ../registry.py",1300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

[null,null,null,"timestamps/20261213T021053Z-current",null,null]
Submitting to remote calendar https://a.pool.opentimestamps.org
Submitting to remote calendar https://b.pool.opentimestamps.org
Submitting to remote calendar https://a.pool.eternitywall.com
Submitting to remote calendar https://ots.btc.catallaxy.com
60e2c4f1db83ce2aaf7c58b4e3b2987dc3f8cce20fddc0857c538097442044fb  boundary.tex
0b2ec5b70d759f3c0852a91183dd76d145c2ea7187c43bc20bc3e1deae703931  boundary.pdf
1797186187
-rw-r-----+ 1 scott scott 1.7K Dec 13 18:23 ../boundary-v1.inventory
-rw-r-----+ 1 scott scott  158 Dec 13 18:23 ../boundary-v1.sha256
-rw-r-----+ 1 scott scott  50K Dec 13 18:23 ../boundary-v1.tex
boundary-v1.tex 60e2c4f1db83ce2aaf7c58b4e3b2987dc3f8cce20fddc0857c538097442044fb
inventory 50423 591
missing [] multiple []
cites Counter({'L': 15, 'P': 5, 'DOV': 3, 'BK': 1, 'E': 1, 'DV': 1, 'MQR': 1})
 ]),
 ('Poisson points, discounted links and directed Gaussian potentials',[
 ('links','Flat passage times and short discounted links.'),
 ('euclidean','Fluctuation bound for the Howard–Newman model with a logarithmic loss.'),
 ('linear','Asymptotically linear Euclidean cost.'),
 ('rotations','Rotations and the first common vertex.'),
 ('powers','Short steps for Euclidean costs with powers strictly between 3/2 and 2.'),
 ('kicks','Spatial increments for ordered paths in a Gaussian potential.'),
 ('lower','Fluctuation lower bound in the directed Gaussian model with a logarithmic loss.'),
 ('contact','Curvature at a first encounter in the directed Gaussian model.'),
 ]),
]
def sync(src,tgt,mutable=False):
    if tgt.exists() and sha(tgt)==sha(src):return
    if tgt.exists() and not mutable:raise ValueError('Frozen mismatch '+str(tgt))
    tgt.parent.mkdir(parents=True,exist_ok=True)
    shutil.copyfile(src,tgt)
def write(tgt,data):
    if tgt.exists() and tgt.read_text()==data:return
    tmp=tgt.with_suffix(tgt.suffix+'.tmp')
    tmp.write_text(data)
    tmp.replace(tgt)
def date(s):
    return datetime.datetime.strptime(s[:16],'%Y%m%dT%H%M%SZ').strftime('%Y-%m-%d %H:%M:%S')
editions=[]
batches={}
heights={}
pinned={}
for i,d in enumerate(sorted(p for p in frozen.iterdir() if p.is_dir()),1):
    label='B%02d'%i
    b=d.name.split('-')[0]
    folder=archive/b
    proof=d/'verified.json' if (d/'verified.json').is_file() else d/'pending.json'
    j=json.loads(proof.read_text())
    man=d/'SHA256SUMS'
    assert sha(man)==j['manifest_sha256'] and j['file_count']==len(j['proofs'])
    for row in man.read_text().splitlines():
        h,name=row.split('  ',1)
        assert not name.startswith('/') and '..' not in Path(name).parts
        assert h==sha(d/name)
        sync(d/name,folder/name)
    sync(man,folder/man.name)
    sync(proof,folder/'report.json',True)
    if i==1:
        for old in (d/'prior').glob('*.sha256'):
            for ln in old.read_text().splitlines():
                h,fn=ln.split('  ',1)
                if fn.endswi
… [1866 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:01:56</summary>

````text
<current_time_reminder>It is 2026-12-13 19:01:56 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:02:07</summary>

**Updating variance notation**

</details>

*Tool call — 2026-12-13 19:02:08*

````text
exec
await eval(load('k'))("grep -n 'theorem\\|Theorem\\|Brownian' refs/1701.00018.txt|grep '4.14' |head;grep -n -A12 'Theorem 4.14' refs/1701.00018.txt|head -18;curl -sSf --max-time 6 https://mempool.space/api/blocks/tip/height;echo;date -u")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

1668:Theorem 4.14. (Local Brownian behavior) For any t > 0 and any initial condition h0 ∈ UC,
1668:Theorem 4.14. (Local Brownian behavior) For any t > 0 and any initial condition h0 ∈ UC,
1669-h(t, x) is locally Brownian in x in the sense25 that for each y ∈ R, the finite dimensional distributions
1670-of bε (x) = ε−1/2 (h(t, y + εx) − h(t, y)) converge, as ε & 0, to those of a double-sided Brownian
1671-motion B with diffusion coefficient 2 and B(0) = 0.
1672-                                                                                  dist
1673-   By the 1:2:3 scaling invariance, Thm. 4.5(i), we have h(t, x; h0 ) = t1/3 h(1, t−2/3 x; t−1/3 h0 (t2/3 x)).
1674-Hence the local Brownian behaviour of the fixed point is essentially equivalent to ergodicity. Recall (see
1675-the comment after Thm. 4.5) that for any ρ ∈ R, drifted Brownian motion B(x) + ρx is invariant for
1676-the fixed point. The following gives a fairly general condition on initial data in UC to see B(x) + ρx
1677-locally after a long time:
1678-Theorem 4.15. (Ergodicity) For any (possibly random) initial condition h0 ∈ UC such that, for
1679-some ρ ∈ R, ε1/2 (h0 (ε−1 x) − ρε−1 x) is convergent, in distribution, in UC, the finite dimensional
1680-distributions of the process
980013
Sun Dec 13 19:02:08 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:02:08</summary>

````text
<current_time_reminder>It is 2026-12-13 19:02:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:02:28*

````text
exec
let mx=eval(load('mx'));await mx(1,s=>s.replace("Give the unoriented edges of","Give the unoriented nearest-neighbor edges of").replace('Let~$\\sigma_n^2=\\E[X_n(1)^2]$', 'Let~$\\sigma_n^2=\\Var[X_n(1)]$').replace('The ratios allow slowly varying factors.',String.raw`Conversely, if~\eqref{eq:limit} holds in any choice of units~$a_n,b_n$ bounded above and away from zero, then~\eqref{M} holds. We prove this at the end of Section~\ref{sec:compact}.

The ratios allow slowly varying factors.`))
await eval(load("mw"))(4,String.raw`
\begin{proof}[Proof of the converse in Section~\ref{sec:intro}]
Suppose~$K^{(n)}\Rightarrow\LL$ with the indicated bounded units. Along any subsequence take a further one as in~\eqref{eq:q} with~$X_n\Rightarrow X_*$ by tightness. The length comparison in the proof of Lemma~\ref{lem:inv} gives~$V_R\Rightarrow X_*(a\,\cdot)/b$ as~$R\to\infty$ without using~\eqref{M}. On the other hand, by the flip and scaling symmetries of~$\LL$~\cite[Lemma~10.2]{DOV} and the variational representation~\cite[Theorem~1.19]{DV},
\begin{equation*}
 V_R(x)\law -R^{1/3}\big(\mathfrak h_1(-R^{-2/3}x)-\mathfrak h_1(0)\big)
\end{equation*}
as processes, where~$\mathfrak h_1$ is the time-one KPZ fixed point from height zero. The local Brownian theorem~\cite[Theorem~4.14]{MQR} gives convergence in finite-dimensional distributions to~$B$. Thus~$X_*$ is a multiple of two-sided Brownian motion. Its increments satisfy the zero mean test by independence, and~\eqref{eq:holder} gives uniform integrability for passage to the limit. Every subsequence gives the same answer in~\eqref{M}.
\end{proof}`,true)
await mx(6,s=>s.replace("Put~$v_n(x)=\\E[X_n(x)^2]$","Put~$v_n(x)=\\Var[X_n(x)]$").replace("\\node[markpoint] at (\\x,0){};", "\\fill[black] (\\x,0) circle(2.35pt);"))
let refs=await eval(load('kr'))('alt/src/09.tex');let dv=refs.slice(refs.indexOf('\\bibitem[DV]'),refs.indexOf('\\bibitem[E]'));let mqr=refs.slice(refs.indexOf('\\bibitem[MQR]'),refs.indexOf('\\bibitem[P]'))
await mx(9,s=>s.replace("\\bibitem[L]",dv+"\\bibitem[L]").replace("\\bibitem[P]",mqr+"\\bibitem[P]").replace("16\\baselineskip","20\\baselineskip"))
await eval(load("k"))("mean/build.sh;python3 ../book/tests/textlint.py mean/out/mean.tex;grep -n 'h_m\\|H(v)\\|approximation below' mean/src/04.tex|head -6;date -u",520)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.7 seconds
Output:





Output written on mean.pdf (22 pages, 422830 bytes).
Pages:           22
File size:       422830 bytes
punc mean 452 resentation~\cite[Theorem~1.19]{DV}, -- hfrak h_1(-R^{-2/3}x)-\mathfrak h_1(0)\big) -- as processes, where~$\mathfrak h_1$ is the ti
6: \frac{\en(vu_n)}{\dd_\theta(u_n)}\longrightarrow H(v)\,.
8:Such subsequences exist by~\eqref{eq:growth}, convexity and~\eqref{eq:shape}. The bounds~$1\le Q_s/Q_r\le\sqrt{s/r}$ in~\eqref{eq:growth} control the modulus of continuity of the scale ratios. The limit~$q$ satisfies the same ratio bounds at all positive times, with~$q(1)=1$. Set~$\bar H(v)=(H(v)+H(-v))/2$. From~\eqref{eq:Q},
Sun Dec 13 19:02:30 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:02:30</summary>

````text
<current_time_reminder>It is 2026-12-13 19:02:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:02:36*

````text
exec
await eval(load("k"))(`python3 - <<'PY'
from pathlib import Path
for i,p in enumerate(Path('mean/out/full.txt').read_text().split('\\f')):
 lines=[l.strip() for l in p.split('\\n') if l.strip()]
 if lines:print(i+1,len(lines),lines[1][:20],'...',lines[-1][:50])
PY
sed -n '169,178p' ../registry.py; grep -nE '\\\\newlabel\\{fig' mean/out/mean.aux|cut -c1-130;ls -1 ../ | grep inventory.py;ls -l ../../*mean*;cat ../boundary-v1.inventory|head -11|cut -c1-140`,1000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 1331)
Total output lines: 47

1 45 Abstract ... 1
2 43 1.1   The results ... width greatly exceeds the spacing of its two start
3 46 distant pairs, we ob ... ℓ(z) − T (π) ≤ C Z + (z1 )+ /s Qs − c|P (z)|/Qs . 
4 45 In (2.4) we have the ... p± = p ± C0 Aα+ /Qs .
5 40 For the plus sign at ... admissible path is left after restriction, use the
6 39 3    A spatial marti ... any further subsequence with a limit X. This proce
7 42 on the grid, and X(0 ... independent of the list.
8 46 Proof. Tightness. We ... inequalities on finite lists, then exhaust a count
9 44 on bounded windows o ... and (4.5) localizes the minima. Thus the centered 
10 46 If σ = 0 this says t ... y
11 41 Adding drift up to t ... justify the independence in Figure 2 to arbitrary 
12 50 Restrict the three o ... argument of Lemma 4.1 with (5.5) at k = ⌈ρ3 ⌉ for 
13 43 most (C − cA)ρ2 t1/3 ... than any inverse power. The normalized supremum of
14 39 moment norm at most  ... to the prices of all sites on its right. All these
15 42 strip increments     ... up to sign. Thus ∥Vz − Vz0 ∥L2 ≤ C mh. Freezing g 
16 45 by the fourth moment ... (hs + j) − FM (hs ) .
17 47 For either input one ... at most CH 3 ϵ/h. This proves the claim, with ϵ = 
18 44 7.2    Approximate a ... place of Y ◦ .
19 46 Condition on Ls and  ... is bounded by the tilt difference times the larger
20 45 p ... smaller power.
21 29 Proof. Stationarity  ... by Wn . This gives (Mδ ).
22 17 References ... 6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584
out(f"- For the planar scalar upper bound begin with {ref('growth')} or its {ref('growth','tex')} source. The [source map](GROWTH.md) compares all 21 numbered results with the earlier text. The [formalization input](../paper/growth.tex) is pinned separately in [paper/SHA256SUMS](../paper/SHA256SUMS). Its copy in this archive is [growth v2]({next(e['tex'] for e in groups['growth'] if e['version']==2)}).")
out(f"- For the square lattice begin with {ref('planar')} or its {ref('planar','tex'…331 tokens truncated…four repeated lines in Planar v2, the factor in (23.14) of Planar v1, the corresponding displays in Extended v1 and Response v1, and the parameter choices in Proposition 13.5 of Planar v1.')
out('- See the [self-review of Exchange and its inputs](AUDIT.md) and the [reading guide](GUIDE.md) for hypotheses, dependencies, and cautions. The [machine-readable index](index.json) contains both TeX and PDF digests, receipt batches and Bitcoin headers.')
out('- See [Bitcoin timestamps](#bitcoin-timestamps) and [verification](#verification) below. Each row links to one archived PDF, its matching TeX file, and its individual receipt. Batch IDs give the UTC submission times in the timestamp table.\n')
for title,rows in sections:
    out('## '+title+'\n')
    for name,purpose in rows:
81:\newlabel{fig:tubes}{{1}{6}{A schematic in transverse coordinates. Each shaded tube is wide enough fo
… [1113 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:02:36</summary>

````text
<current_time_reminder>It is 2026-12-13 19:02:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:02:44*

````text
exec
let mx=eval(load('mx'));await mx(4,s=>s.replace("representation~\\cite[Theorem~1.19]{DV},", "representation~\\cite[Theorem~1.19]{DV}, we have the process identity").replace("1(0)\\big)\n\\end{equation*}\nas processes, where~", "1(0)\\big)\\,,\n\\end{equation*}\nwhere~"))
await mx(9,s=>s.replace("20\\baselineskip","16\\baselineskip").replace("\\small\\raggedright","\\small\\raggedright\\setlength{\\itemsep}{2pt}"))
await eval(load("k"))("mean/build.sh;python3 ../book/tests/textlint.py mean/out/mean.tex;tail -47 mean/out/full.txt |head -35;head -20 ../inspect_growth.py",800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.9 seconds
Output:



Warning: truncated output (original token count: 905)
Total output lines: 57

Output written on mean.pdf (22 pages, 422742 bytes).
Pages:           22
File size:       422742 bytes
   Write Q = Qn , W = Wn . Fix b > 0 small compared with a, ρ, 1/100, and use sites
in [−nb W, nb W ]. We have d/W ≤ Cn−1/100 by [P, (14.3)]. One can also use any power de-
crease from (2.1), decreasing b accordingly. The cut estimate states that the maximum difference
between F and FMn in a polynomial window is O(n1/12 ) in L2 . Subtract min f from S − F (x),
which does not change the expectation in (8.2). The result is bounded in absolute value by the
largest |F (i) − F (x)| on the list, hence has L2 norm at most Cnb/2 Q by (2.7) and the cut estimate.
   Take any integer y > x in the same window. Start at z = x + ⌈n−a W ⌉ and sum (8.2) in
steps of d up to the last full step ending at or below y. If y is before the first step, omit
the sum. The accumulated bound after division by Q2 is Cnb−ρ since the total length is at
most 2nb W . The missing displacements have total length at most ⌈n−a W ⌉ + d. Their contribution,
by Cauchy–Schwarz and the preceding increment estimates, is at most
                                               q                   
                               Cnb/2 n−a/2 +        d/W + n1/12 /Q      .

Replacing the two remaining layered factors by ordinary ones costs at most Cnb/2+1/12 /Q by
the same reasoning. Since Q ≥ cn1/4 , all errors decrease at a power rate. We have proved (6.1)
for some exponent, after scaling the prices by Q and decreasing the exponent. There is no cost
depending on the number of offers.
  …105 tokens truncated…References
[B]    One boundary profile determines the directed landscape. Companion manuscript, version of 13
       December 2026, 13 pp. PDF SHA-256 digest
       0b2ec5b70d759f3c0852a91183dd76d145c2ea7187c43bc20bc3e1deae703931

[DOV] D. Dauvergne, J. Ortmann and B. Virág, The directed landscape, Acta Math. 229 (2022), 201–285.
      arXiv:1812.00309v7.
[DV]   D. Dauvergne and B. Virág, The scaling limit of the longest increasing subsequence.
       arXiv:2104.08210v4.
[L]    From planar first-passage percolation to the directed landscape. Companion manuscript, version of
from pathlib import Path
import re,sys,hashlib,collections
f=Path(sys.argv[1])
s=f.read_text()
print(f.name,hashlib.sha256(f.read_bytes()).hexdigest())
print("inventory",len(s),len(s.splitlines()))
labels=collections.Counter(re.findall(r"\\label\{(.*?)\}",s))
refs=collections.Counter(re.findall(r"\\(?:eqref|ref)\{(.*?)\}",s))
print('missing', sorted(set(refs)-set(labels)), 'multiple',[(k,v) for k,v in labels.items() if v>1])
print('cites',collections.Counter(re.findall(r"\\cite(?:\[.*?\])?\{(.*?)\}",s)))
print('markers',re.findall(r"\b(?:draft|TODO|proposed|FIXME|open|gap|lemma\s*\?\?)\b",s,flags=re.I))
starts=[]
for i,l in enumerate(s.splitlines(),1):
    if re.match(r"\\(?:section|subsectio
… [314 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:02:46</summary>

````text
<current_time_reminder>It is 2026-12-13 19:02:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:02:49*

````text
exec
await eval(load("k"))("tail -14 mean/out/full.txt;date -u; sed -n '119,145p' ../registry.py")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:

       arXiv:2104.08210v4.
[L]    From planar first-passage percolation to the directed landscape. Companion manuscript, version of
       13 December 2026, 28 pp. PDF SHA-256 digest
       fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c

[MQR] K. Matetski, J. Quastel and D. Remenik, The KPZ fixed point, Acta Math. 227 (2021), 115–203.
      arXiv:1701.00018v3.
References                                                                                           22


[P]    Fluctuations and curvature in planar first-passage percolation. Companion manuscript, version of
       13 December 2026, 129 pp. PDF SHA-256 digest
       6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584b9e3b9dc49da5d
Sun Dec 13 19:02:49 UTC 2026
        side=name[:-4]+'.tex'
        tag=pinned.get(e['sha256'],name[:-4])
        m=re.fullmatch(r'(.+?)-v(\d+)',tag)
        name0=m[1] if m else name[:-4]
        if i==1 and not m and name0=='shears': version=2
        elif m:version=int(m[2])
        else:
            mv=re.search(r'-v(\d+)$',d.name)
            version=int(mv[1]) if mv else 1
        editions.append(dict(paper=name0,version=version,batch=label,pdf='archive/'+b+'/'+name,
            tex='archive/'+b+'/'+side,pdf_sha256=e['sha256'],tex_sha256=pd[side]['sha256'],
            block_heights=e['block_heights'],historical_digest=(i!=1 and e['sha256'] in pinned)))
    batches[label]=dict(folder='archive/'+b,submitted_utc=date(b),manifest_sha256=j['manifest_sha256'],
                        last_check_utc=j['checked_at_utc'],files=j['file_count'],
                        confirmed=j['bitcoin_proof_count'],heights=pd['SHA256SUMS']['block_heights'])
groups=defaultdict(list)
for e in editions:groups[e['paper']].append(e)
for items in groups.values():items.sort(key=lambda e:e['version'],reverse=True)
assert len(editions)==len(set((e['paper'],e['version']) for e in editions))
assert len(editions)==len(set(e['pdf_sha256'] for e in editions))
live={p.stem:p for wd in [Path('..'),Path('.')] for p in wd.glob('*.pdf')}
assert set(groups)==set(live)=={k for s,rows in sections for k,_ in rows},(set(live)^set(groups),set(groups)^{k for s,rows in sections for k,_ in rows})
for name,items in groups.items():
    assert sha(live[name])==items[0]['pdf_sha256'] and sha(live[name].with_suffix('.tex'))==items[0]['tex_sha256'],name
assert set(pinned)<=set(e['pdf_sha256'] for e in editions)
write(dest/'index.json',json.dumps(dict(editions=editions,batches=batches,bitcoin_headers=heights),indent=2,ensure_ascii=False)+'\n')


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:02:49</summary>

````text
<current_time_reminder>It is 2026-12-13 19:02:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:03:00*

````text
exec
let mx=eval(load('mx'))
await mx(9,s=>s.replace(/Companion manuscript, version of 13 December 2026, /g,"13 December 2026, ").replaceAll("PDF SHA-256 digest","PDF SHA-256"))
await mx(8,s=>s.replace("Write~$Q=Q_n$, $W=W_n$. Fix~$b>0$ small compared with~$a,\\rho,1/100$, and use sites in~$[-n^b W,n^b W]$. We have~$d/W\\le C n^{-1/100}$ by~\\cite[(14.3)]{P}. One can also use any power decrease from~\\eqref{eq:growth}, decreasing~$b$ accordingly.",String.raw`Put~$Q=Q_n$, $W=W_n$. By~\eqref{eq:growth}, $d/W\le C n^{-\beta_-/10}$. Use sites in~$[-n^b W,n^b W]$ with~$0<b<\min(a,\rho,\beta_-/10)/4$.`).replace("This elementary cancellation is the reason a constant test suffices.\n\n","").replace("We have proved~\\eqref{eq:expanded} for some exponent, after scaling the prices by~$Q$ and decreasing the exponent. There is no cost depending on the number of offers.","Rescaling prices by~$Q$ gives~\\eqref{eq:expanded} for a smaller exponent."))
await eval(load("k"))("mean/build.sh;python3 ../book/tests/textlint.py mean/out/mean.tex; tail -22 mean/out/full.txt|head -18; date -u")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.9 seconds
Output:



Output written on mean.pdf (21 pages, 421725 bytes).
Pages:           21
File size:       421725 bytes
take 0 < δ < min(1/4, δ1 /3) and ln = ⌊n−δ Wn ⌋. Apply it at x = 0, y = ln /Wn and multiply
by Wn . This gives (Mδ ).


References
[B]    One boundary profile determines the directed landscape. 13 December 2026, 13 pp. PDF SHA-256
       0b2ec5b70d759f3c0852a91183dd76d145c2ea7187c43bc20bc3e1deae703931

[DOV] D. Dauvergne, J. Ortmann and B. Virág, The directed landscape, Acta Math. 229 (2022), 201–285.
      arXiv:1812.00309v7.
[DV]   D. Dauvergne and B. Virág, The scaling limit of the longest increasing subsequence.
       arXiv:2104.08210v4.
[L]    From planar first-passage percolation to the directed landscape. 13 December 2026, 28 pp. PDF
       SHA-256
       fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c

[MQR] K. Matetski, J. Quastel and D. Remenik, The KPZ fixed point, Acta Math. 227 (2021), 115–203.
      arXiv:1701.00018v3.
Sun Dec 13 19:03:02 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:03:02</summary>

````text
<current_time_reminder>It is 2026-12-13 19:03:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:03:07*

````text
exec
await eval(load("mx"))(9,s=>s.replaceAll("pp. PDF SHA-256\\par\n{\\ttfamily\\footnotesize ","pp.\\par\n{\\ttfamily\\footnotesize PDF SHA-256 \\ "))
await eval(load("k"))("ls -1 mean/out/;ls -l ../ots-env/bin/ots; head -25 ../verify_receipts.py; grep -n '^\\(NAME\\|VERSION\\|DATE\\|freeze\\)' mean/build.sh;date -u;curl -sSf --max-time 6 https://mempool.space/api/blocks/tip/height;echo")

````
<details><summary>Output</summary>

````text
Script failed
Wall time 0.0 seconds
Output:

Script error:
Error: unused mean/src/09.tex
    at eval (eval at <anonymous> (eval at <anonymous> (exec_main.mjs:1:7)), <anonymous>:1:81)
    at async eval (eval at <anonymous> (exec_main.mjs:1:7), <anonymous>:1:14)
    at async exec_main.mjs:1:1
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:03:08</summary>

````text
<current_time_reminder>It is 2026-12-13 19:03:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:03:11*

````text
exec
await eval(load("k"))("cat mean/src/09.tex; ls -l ../ots-env/bin/ots;head -16 ../verify_receipts.py;curl -sSf --max-time 6 https://mempool.space/api/blocks/tip/height;echo;date -u",700)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\Needspace{16\baselineskip}
\begin{thebibliography}{DOV}
\small\raggedright\setlength{\itemsep}{2pt}
\bibitem[B]{B} \emph{One boundary profile determines the directed landscape}.
13 December 2026, 13 pp.
PDF SHA-256\par
{\ttfamily\footnotesize 0b2ec5b70d759f3c0852a91183dd76d145c2ea7187c43bc20bc3e1deae703931}

\bibitem[DOV]{DOV} D.~Dauvergne, J.~Ortmann and B.~Vir\'ag,
\emph{The directed landscape}, Acta Math. \textbf{229} (2022), 201--285.
\href{https://arxiv.org/abs/1812.00309v7}{arXiv:1812.00309v7}.

\bibitem[DV]{DV} D.~Dauvergne and B.~Vir\'ag,
\emph{The scaling limit of the longest increasing subsequence}.
\href{https://arxiv.org/abs/2104.08210v4}{arXiv:2104.08210v4}.

\bibitem[L]{L} \emph{From planar first-passage percolation to the directed landscape}.
13 December 2026, 28 pp.
PDF SHA-256\par
{\ttfamily\footnotesize fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c}

\bibitem[MQR]{MQR} K.~Matetski, J.~Quastel and D.~Remenik,
\emph{The KPZ fixed point}, Acta Math. \textbf{227} (2021), 115--203.
\href{https://arxiv.org/abs/1701.00018v3}{arXiv:1701.00018v3}.

\bibitem[P]{P} \emph{Fluctuations and curvature in planar first-passage percolation}.
13 December 2026, 129 pp.
PDF SHA-256\par
{\ttfamily\footnotesize 6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584b9e3b9dc49da5d}
\end{thebibliography}
\end{document}
-rwxr-xr-x+ 1 scott scott 204 Dec 13 02:10 ../ots-env/bin/ots
"""Verify the named archive once. Requires the OpenTimestamps Python libraries."""
import hashlib, sys, json, pathlib, datetime, urllib.request, collections
from opentimestamps.core.timestamp import DetachedTimestampFile
from opentimestamps.core.op import OpSHA256
from opentimestamps.core.serialize import StreamDeserializationContext
from opentimestamps.core.notary import BitcoinBlockHeaderAttestation, PendingAttestation
from bitcoin.core import CBlockHeader, CheckProofOfWork, b2lx

directory=pathlib.Path(sys.argv[1])
now=lambda: datetime.datetime.now(datetime.timezone.utc).isoformat(timespec='seconds')
utc=lambda n: datetime.datetime.fromtimestamp(n,datetime.timezone.utc).isoformat(timespec='seconds')
def fetch(url):
    with urllib.request.urlopen(url,timeout=12) as fp:
        return fp.read(2048).decode('ascii').strip()
def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()
980013
Sun Dec 13 19:03:11 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:03:11</summary>

````text
<current_time_reminder>It is 2026-12-13 19:03:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:03:19*

````text
exec
await eval(load("mx"))(9,s=>s.replaceAll("pp.\nPDF SHA-256\\par\n{\\ttfamily\\footnotesize ","pp.\\par\n{\\ttfamily\\footnotesize PDF SHA-256 \\ "))
await eval(load("k"))(`set -eu; cd mean; test ! -f epoch; date -u +%s >epoch; export SOURCE_DATE_EPOCH=$(cat epoch); echo "$SOURCE_DATE_EPOCH"; ./build.sh; python3 ../../book/tests/textlint.py out/mean.tex;grep -nE '^!|Warning|Overfull|Underfull' out/mean.log|tail -15 || true; sha256sum out/mean.{tex,pdf};date -u`,650)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.1 seconds
Output:


1797188599
Output written on mean.pdf (21 pages, 422780 bytes).
Pages:           21
File size:       422780 bytes
d11c568a508fc3e249c2a4a967abd217c3cb3f628028fb53100bff5e20be06a3  out/mean.tex
470a4c01c58fc47f6cf267399ac55352179ae7c140f02091fb26137ec13c9e5b  out/mean.pdf
Sun Dec 13 19:03:20 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:03:20</summary>

````text
<current_time_reminder>It is 2026-12-13 19:03:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:03:26*

````text
exec
store("mrebuild",`async()=>await eval(load('k'))(\`set -eu; cd mean; export SOURCE_DATE_EPOCH=$(cat epoch); export TZ=UTC; z=$(mktemp -d rebuild.XXXXXX); cp out/mean.tex "$z"; (cd "$z"; nice -n 12 latexmk -silent -pdf mean.tex >result 2>&1 || { tail -25 result; exit 1; }); cmp out/mean.pdf "$z/mean.pdf"; echo "matched $z"; sha256sum "$z"/mean.pdf; pdfinfo out/mean.pdf|grep -E 'Title|Pages|CreationDate|Page size';python3 ../../inspect_growth.py out/mean.tex >inventory; head -5 inventory;python3 ../../book/tests/overlaplint.py out/mean.tex|tail -8\`,500)`)
await eval(load("mrebuild"))();await eval(load("mcheck"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 4.7 seconds
Output:

matched rebuild.Q5Pzda
470a4c01c58fc47f6cf267399ac55352179ae7c140f02091fb26137ec13c9e5b  rebuild.Q5Pzda/mean.pdf
Title:           A conditional mean test for the directed landscape
CreationDate:    Sun Dec 13 19:03:19 2026 UTC
Pages:           21
Page size:       612 x 792 pts (letter)
mean.tex d11c568a508fc3e249c2a4a967abd217c3cb3f628028fb53100bff5e20be06a3
inventory 80684 896
missing [] multiple []
cites Counter({'P': 20, 'L': 5, 'B': 4, 'DOV': 3, 'L,B': 1, 'DV': 1, 'MQR': 1})
markers []
out/mean.tex
265 265 14 c _ 0 ) a ^ 1 + alpha _ + q _ s
397 409 16 c big ( x-x' ^ 1 / 2 + s-s' ^ beta _ - big )
141 579 44 e left ( x _ n ( y ) - x _ n ( x ) ) left ( min _ z in i f _ z + x _ n ( z ) - x _ n ( x ) right ) right
580 618 16 min _ z in i f _ z + x _ n ( z ) -
runs 4

out/mean.pdf 21 pages, 126 named destinations, Counter({'good': 247, 'urls': 3})
23 em or fewer chars on last line of a page [(1, '1'), (4, 'p± = p ± C0 Aα+ /Qs .'), (18, 'place of Y ◦ .'), (20, 'smaller power.')]
Possible artifacts []
p2 links to sections [3, 7, 20]
short pages []
bad links []
shape: 15 environments, 0 over word cap, 0 over reference cap, 0 over target

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:03:31</summary>

````text
<current_time_reminder>It is 2026-12-13 19:03:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:03:34*

````text
exec
await eval(load("mpages"))([1,2,3,4,5,6,7,8])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:









````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:03:34</summary>

````text
<current_time_reminder>It is 2026-12-13 19:03:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:03:38*

````text
exec
await eval(load("mpages"))([9,10,11,12,13,14,15])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:








````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:03:38</summary>

````text
<current_time_reminder>It is 2026-12-13 19:03:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:03:42*

````text
exec
await eval(load("mpages"))([16,17,18,19,20,21])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:







````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:03:42</summary>

````text
<current_time_reminder>It is 2026-12-13 19:03:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:03:48*

````text
exec
await eval(load("k"))("ls -1 ../ | grep '^mean';ls ../../mean.{tex,pdf} 2>/dev/null || true;which zip; ../ots-env/bin/ots stamp --help |head -19;ls -1 ../../timestamps/20261213T175129Z-landscape-v1/; sed -n '56,100p' ../verify_receipts.py;curl -sSf --max-time 6 https://mempool.space/api/blocks/tip/height;echo;date -u",800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

/usr/bin/zip
usage: ots stamp [-h] [-c URL] [-b] [--timeout TIMEOUT] [-m M] [FILE ...]

positional arguments:
  FILE                Filename

options:
  -h, --help          show this help message and exit
  -c, --calendar URL  Create timestamp with the aid of a remote calendar. May
                      be specified multiple times.
  -b, --btc-wallet    Create timestamp locally with the local Bitcoin wallet.
  --timeout TIMEOUT   Timeout before giving up on a calendar. Default: 5
  -m M                Consider the timestamp complete if at least M calendars
                      reply prior to the timeout. Default: 2
SHA256SUMS
SHA256SUMS.ots
SHA256SUMS.ots.bak
landscape.pdf
landscape.pdf.ots
landscape.pdf.ots.bak
landscape.tex
landscape.tex.ots
landscape.tex.ots.bak
pending-original
pending.json
submission.txt
upgrade.txt
verified.json
            anchors.append(att.height)
    assert anchors or any(isinstance(att,PendingAttestation) for _,att in ts.timestamp.all_attestations()),p.name
    if anchors:nanchored+=1
    allanchors.append({'file':p.name,'sha256':sha(p),'proof_sha256':sha(proof),'block_heights':sorted(set(anchors))})
out={'checked_at_utc':now(), 'manifest_sha256':sha(man),'file_count':len(inputs),
    'bitcoin_proof_count':nanchored,'pending_attestations':dict(calendars),
    'headers':[v for _,v in headers.values()],'proofs':allanchors,
    'verification':'Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.' if nanchored else 'Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.'}
if headers:
    out['tips']={site:int(fetch(site+'/blocks/tip/height')) for site in suppliers}
print(json.dumps({k:v for k,v in out.items() if k not in ('proofs','headers')},indent=1))
for hdr in out['headers']:print(hdr['height'],hdr['block_time_utc'],hdr['block_hash'])
(directory/('verified.json' if nanchored==len(inputs) else 'pending.json')).write_text(json.dumps(out,indent=2)+'\n')

980013
Sun Dec 13 19:03:49 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:03:49</summary>

````text
<current_time_reminder>It is 2026-12-13 19:03:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:04:01*

````text
exec
store("mstamp",`async(id)=>{if(!/^[a-z]+$/.test(id))throw Error(id);let cmd=\`set -eu; umask 077; cd /home/scott/FPP-exponents/endpoint; 
id=\${id}; root=checks/limit/$id; dest=$root/freeze/v1
test ! -f $id.tex; test ! -f $id.pdf; test ! -d "$dest"; test ! -f checks/$id-v1.tex
cmp $root/out/$id.tex <(cat $root/src/*.tex)
mkdir -p $dest; cp -p $root/out/$id.{tex,pdf} $root/epoch $dest/
(cd "$dest";sha256sum $id.tex $id.pdf |tee SHA256SUMS)
cp -p $dest/$id.{tex,pdf} ./
cp -p $dest/$id.tex checks/$id-v1.tex
cp -p $dest/SHA256SUMS checks/$id-v1.sha256
python3 checks/inspect_growth.py checks/$id-v1.tex >checks/$id-v1.inventory
head -5 checks/$id-v1.inventory
ts=$(date -u +%Y%m%dT%H%M%SZ); d=timestamps/$ts-$id-v1; echo "DIR=$d";mkdir $d;cp -p $dest/$id.{tex,pdf} $dest/SHA256SUMS $d/
(cd $d; sha256sum --quiet --check SHA256SUMS; ../../checks/ots-env/bin/ots --cache ../../checks/ots-cache stamp -m 4 --timeout 15 SHA256SUMS $id.pdf $id.tex >submission.txt 2>&1 || cat submission.txt; cat submission.txt; test -s $id.pdf.ots; test -s $id.tex.ots;test -s SHA256SUMS.ots; mkdir pending-original; cp -p *.ots pending-original/)
checks/ots-env/bin/python checks/verify_receipts.py $d
zip -qr $d.zip "$d"; date -u\`;let res=await tools.exec_command({cmd,yield_time_ms:17000,max_output_tokens:700});text(res);let d=res.output.match(/DIR=(\\S+)/)?.[1];if(d)store("ots"+id+"1",d)}`)
await eval(load("mstamp"))("mean")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.8 seconds
Output:

{"chunk_id":"70da06","wall_time_seconds":1.564503825,"exit_code":0,"original_token_count":297,"output":"d11c568a508fc3e249c2a4a967abd217c3cb3f628028fb53100bff5e20be06a3  mean.tex\n470a4c01c58fc47f6cf267399ac55352179ae7c140f02091fb26137ec13c9e5b  mean.pdf\nmean-v1.tex d11c568a508fc3e249c2a4a967abd217c3cb3f628028fb53100bff5e20be06a3\ninventory 80684 896\nmissing [] multiple []\ncites Counter({'P': 20, 'L': 5, 'B': 4, 'DOV': 3, 'L,B': 1, 'DV': 1, 'MQR': 1})\nmarkers []\nDIR=timestamps/20261213T190401Z-mean-v1\nSubmitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n{\n \"checked_at_utc\": \"2026-12-13T19:04:03+00:00\",\n \"manifest_sha256\": \"89543385c83f23e97d1b8b3f211aa68769e4e111fa5790435eb807610b9ba491\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\nSun Dec 13 19:04:03 UTC 2026\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:04:03</summary>

````text
<current_time_reminder>It is 2026-12-13 19:04:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:04:08*

````text
exec
text(load("otsmean1"));await eval(load("k"))(`sed -n '163,174p' ../registry.py; grep -nE '\\\\(section|subsection|begin\\{(lemma|proposition|maintheorem)|label\\{M)' mean/out/mean.tex|cut -c1-105; grep -n '^##\\|^Both PDFs' /home/scott/FPP-fluctuations/research/LANDSCAPE.md`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

timestamps/20261213T190401Z-mean-v1
last=max(b['last_check_utc'] for b in batches.values())
out('# Planar first-passage percolation research\n')
out(f"**{len(groups)} drafts and {len(editions)-len(groups)} earlier versions.** Last receipt check {last[:10]} at {last[11:19]} UTC. Individual Bitcoin proofs have been checked for {ndirect} of {len(editions)} PDFs.")
if nold:out(f"The first Bitcoin manifest also covers the original digest records for {nold} earlier versions whose individual confirmations are pending.")
out()
out('These are proposed proofs and working notes. Paper hashes establish version identity. A timestamp gives evidence of prior existence. Mathematical review and Lean verification are separate questions.\n')
out(f"- For the planar scalar upper bound begin with {ref('growth')} or its {ref('growth','tex')} source. The [source map](GROWTH.md) compares all 21 numbered results with the earlier text. The [formalization input](../paper/growth.tex) is pinned separately in [paper/SHA256SUMS](../paper/SHA256SUMS). Its copy in this archive is [growth v2]({next(e['tex'] for e in groups['growth'] if e['version']==2)}).")
out(f"- For the square lattice begin with {ref('planar')} or its {ref('planar','tex')} source. This paper presents the proposed proof of one-third fluctuations and positive curvature under the useful-law and exponential moment hypotheses. The [source map for Sections 24–31](PLANAR.md) lists all 47 revisions requested for proof checking. A [note on proof simplifications](SIMPLIFICATIONS.md) gives shorter arguments for Planar v2 and v3. The [separate lattice pins](../paper/lattice/SHA256SUMS) identify the inputs to the formalization.")
out(f"- For the scaling limit see {ref('landscape')} and its {ref('landscape','tex')} source. Theorem A is conditional on the estimates from Planar v3 listed in Section 7.1. The continuum criterion in Theorem B and the KPZ fixed point identities in Corollary 6.3 have separate proofs. The [proof map and self-review](LANDSCAPE.md) identify the exact inputs and checks.")
out(f"- The supplement {ref('boundary')} and its {ref('boundary','tex')} source give an alternative route to the scaling limit. Under a pointwise tail bound and two quadratic bounds at one tangent, the full limit is equivalent to a Brownian limit of passage-time differences to one distant destination. See [the precise comparison with Landscape](LANDSCAPE.md#one-boundary-profile).")
out('- **[Corrections to archived versions](GUIDE.md#corrections-to-the-archived-lattice-drafts)** include four repeated lines in Planar v2, the factor in (23.14) of Planar v1, the corresponding displays in Extended v1 and Response v1, and the parameter choices in Proposition 13.5 of Planar v1.')
out('- See the [self-review of Exchange and its inputs](AUDIT.md) and the [reading guide](GUIDE.md) for hypotheses, dependencies, and cautions. The [machine-readable index](index.json) contains both TeX and PDF digest
… [2096 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:04:08</summary>

````text
<current_time_reminder>It is 2026-12-13 19:04:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:04:19*

````text
exec
let ke=eval(load('ke'))
await ke('../registry.py',s=>s.replace(/( \('boundary',[^\n]*\n)/,"$1 ('mean','A conditional mean test for the directed landscape. A criterion before the scale is known, followed by a fixed-unit theorem using a single displacement at each scale.'),\n").replace(/(out\(f"- The supplement [^\n]*\n)/,`$1out(f"- The [single-increment criterion](LANDSCAPE.md#one-conditional-mean) in {ref('mean')} and its {ref('mean','tex')} source starts with the estimates through Section 19 of Planar. A covariance test gives the landscape limit in intrinsic units. A power bound fixes the units and gives the second derivative at the chosen direction. Section 8 identifies the part of Planar Theorem 22.1 that suffices.")
`).replace("Landscape v1 and Boundary v1","Landscape v1, Boundary v1 and Mean v1").replace("copy in the four TeX files","copy in the five TeX files").replace(") and [B26](archive/20261213T182331Z/).", "), [B26](archive/20261213T182331Z/) and [B27](archive/20261213T190401Z/).").replace("boundary.tex\\nsha256sum", "boundary.tex\\nSOURCE_DATE_EPOCH=1797188599 latexmk -pdf mean.tex\\nsha256sum").replace("landscape.pdf boundary.pdf\\n", "landscape.pdf boundary.pdf mean.pdf\\n").replace('All four PDFs rebuilt','All five PDFs rebuilt'))
await eval(load('k'))("cp -n mean/mean_response.py "+load("ffdir")+"/research/checks/mean_response.py; grep -nE 'B2[67]|SOURCE_DATE_EPOCH=1797188599|A conditional mean' ../registry.py")
await eval(load("registrysync"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.9 seconds
Output:


19: ('mean','A conditional mean test for the directed landscape. A criterion before the scale is known, followed by a fixed-unit theorem using a single displacement at each scale.'),
211:out('Each TeX file contains all figures and references. In a clean directory, copy in the five TeX files from [B24](archive/20261213T145302Z/), [B23](archive/20261213T144830Z/), [B25](archive/20261213T175129Z/), [B26](archive/20261213T182331Z/) and [B27](archive/20261213T190401Z/). These settings reproduce the original PDF creation times.\n')
212:out('```sh\nSOURCE_DATE_EPOCH=1797173549 latexmk -pdf planar.tex\nSOURCE_DATE_EPOCH=1797173302 latexmk -pdf growth.tex\nSOURCE_DATE_EPOCH=1797184258 latexmk -pdf landscape.tex\nSOURCE_DATE_EPOCH=1797186187 latexmk -pdf boundary.tex\nSOURCE_DATE_EPOCH=1797188599 latexmk -pdf mean.tex\nsha256sum planar.pdf growth.pdf landscape.pdf boundary.pdf mean.pdf\n```\n')

58 versions, 27 batches, 56 direct confirmations
58 PDF and TeX pairs checked. 56 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
58 PDF and TeX pairs checked. 56 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M README.md
 M SHA256SUMS
 M index.json
?? archive/20261213T190401Z/
?? checks/mean_response.py

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:04:20</summary>

````text
<current_time_reminder>It is 2026-12-13 19:04:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:04:44*

````text
exec
store("mmap",String.raw`## One conditional mean

[Mean v1, 21 pages](archive/20261213T190401Z/mean.pdf) · [TeX](archive/20261213T190401Z/mean.tex) · [Hashes and receipts](README.md#the-kpz-scaling-limit)

This is a third route to the same scaling limit, with self-review only. It begins with the [intrinsic estimates through Planar Section 19](archive/20261213T190401Z/mean.tex#L199-L243). It uses the continuum identification in Landscape and the zero-slope argument in Boundary. It does not need the final curvature theorem of Planar or its multisite Gaussian approximation (22.15).

* **[Theorem A](archive/20261213T190401Z/mean.tex#L114-L168)** uses a long strip with the exact terminal tilt. The conditional mean test (M) pairs one later increment with the saving from having an arbitrary finite list of earlier offers. The test is equivalent to convergence in intrinsic units, under the stated estimates. It gives quadratic ratios of the tangent errors and the time exponent $1/3$, allowing a slowly varying factor.
* **[Sections 3 and 4](archive/20261213T190401Z/mean.tex#L294-L456)** turn the test into a spatial martingale. To rule out random quadratic variation, shorten the strip separately at two pairs of starts. For pairs of size $h$ at separation $d$, choose a short strip of typical width comparable to $\sqrt{hd}$. The resulting increments can be approximated in disjoint tubes. This gives a power bound for the covariance of their squares. The converse uses [Matetski, Quastel and Remenik, Theorem 4.14](https://arxiv.org/abs/1701.00018v3).
* **[Proposition 5.1](archive/20261213T190401Z/mean.tex#L457-L570)** concerns the covariance of the gain with a squared Brownian increment across a long interval. At cost scale $q$ its size is comparable to $q^3$. The lower bound forces a competition between maxima on opposite sides of a Brownian increment. The endpoint changes cancel when two independent time intervals are joined. Additivity forces $q(t)^3$ to be comparable to time, giving the geometry needed for the continuum theorem.
* **[Theorem B](archive/20261213T190401Z/mean.tex#L169-L185)** requires a quantitative version at one fixed direction, one horizon and a single displacement at each scale. Prices must still be arbitrary. [Section 6](archive/20261213T190401Z/mean.tex#L571-L690) obtains a rate for expected minima by replacing increments one at a time and summing squared increments over short intervals before estimating the errors. [Section 7](archive/20261213T190401Z/mean.tex#L691-L830) proves approximate additivity on the lattice. Three observations of the profile suffice for the covariance. Summation over doublings gives fixed normalization and a positive classical second derivative at the chosen direction. Uniform assumptions on an interval give Hölder continuity.
* **[Section 8](archive/20261213T190401Z/mean.tex#L831-L872)** derives the quantitative hypothesis from the difference of two instances of [Planar Theorem 22.1](archive/20261213T145302Z/planar.tex#L3086-L3114) and the [cut estimate (22.13)](archive/20261213T145302Z/planar.tex#L3162-L3183). In both responses the test is constant and the upper group is a singleton. The unknown coefficient cancels exactly in (8.2). This still relies on the comparison argument in Planar Sections 24–31 when starting from the weight law alone. The three scaling-limit manuscripts are not independent verifications of that argument.`)
let mmap=load("kmap3").replace("## Reproducible checks",load("mmap")+"\n\n## Reproducible checks").replace("Both PDFs were", "The [response checks](checks/mean_response.py) require mpmath. Run `python3 checks/mean_response.py`. Exact arithmetic checks (8.2) on 486 translated-array tests, including 441 with nonzero response difference, and the endpoint cancellation with dependent variables within each region. A separate Gaussian integral at two sites checks the drift derivative and its normalization for four parameter choices.\n\nAll three PDFs were")
let path=load("ffdir")+"/research/LANDSCAPE.md";let r=await eval(load('kr'))(path)
if(r.trim()==load('kmap3').trim()){await eval(load('kf'))(path,mmap);store('kmap4',mmap)}else text(r.length)
await eval(load("ff"))("git diff --stat -- research;git diff --check -- research;cd research;python3 checks/mean_response.py; grep -n 'mean v1' README.md|head -3;ls -lh archive/20261213T190401Z/")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:


 research/LANDSCAPE.md | 16 +++++++++++++++-
 research/README.md    | 15 ++++++++++-----
 research/SHA256SUMS   |  9 ++++++++-
 research/index.json   | 20 ++++++++++++++++++++
 4 files changed, 53 insertions(+), 7 deletions(-)
Response cancellation: 486 cases, 441 nonzero, 774 ties across translations
Endpoint cancellation: 27 configurations
Two-site second derivative and unit factors: 4 cases, maximum error 4.514e-36
38:| [mean v1](archive/20261213T190401Z/mean.pdf) | [TeX](archive/20261213T190401Z/mean.tex) | `470a4c01c58fc47f6cf267399ac55352179ae7c140f02091fb26137ec13c9e5b` | [B27 .ots](archive/20261213T190401Z/mean.pdf.ots) | Pending |
total 520K
-rw-r-----+ 1 scott scott  150 Dec 13 19:04 SHA256SUMS
-rw-r-----+ 1 scott scott  980 Dec 13 19:04 SHA256SUMS.ots
-rw-r-----+ 1 scott scott 413K Dec 13 19:04 mean.pdf
-rw-r-----+ 1 scott scott  980 Dec 13 19:04 mean.pdf.ots
-rw-r-----+ 1 scott scott  79K Dec 13 19:04 mean.tex
-rw-r-----+ 1 scott scott  945 Dec 13 19:04 mean.tex.ots
-rw-r-----+ 1 scott scott 1.3K Dec 13 19:04 report.json

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:04:45</summary>

````text
<current_time_reminder>It is 2026-12-13 19:04:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:04:48*

````text
exec
await eval(load("ffpush"))("Archive the conditional mean test for the directed landscape and the additive response proof")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:

fatal: Not possible to fast-forward, aborting.

128
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:04:48</summary>

````text
<current_time_reminder>It is 2026-12-13 19:04:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:04:53*

````text
exec
await eval(load("ff"))("git status --short --branch; git log --oneline -8 --left-right HEAD...origin/main; git diff --stat HEAD origin/main -- research; git log -3 --format='%h %s' -- research; git log -3 --format='%h %s' origin/main -- research; git worktree list |head -15; date -u",650)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

## main...origin/main [ahead 68, behind 73]
 M research/LANDSCAPE.md
 M research/README.md
 M research/SHA256SUMS
 M research/index.json
?? research/archive/20261213T190401Z/
?? research/checks/mean_response.py
> e957c07 HQ: status refresh 19:03 UTC
> 6375d27 HQ: status refresh 19:03 UTC
> ec62e60 HQ: status refresh 19:01 UTC
> 47d815f HQ: status refresh 18:59 UTC
> bd58401 README: KPZ scaling limit (not yet Lean formalized)
> 9a3a3d6 HQ: status refresh 18:56 UTC
> 5a2d6d6 README: list Scott as the author
> b165203 HQ: status refresh 18:54 UTC
8ca14d8 Record Bitcoin proofs for Landscape v1 and check Fredholm inversion under flip and shear
1303ad2 Give a single-profile criterion for convergence to the directed landscape
e701b9e Archive Landscape v1 with the conditional KPZ scaling limit and Brownian criterion
8a9ae97 Record Bitcoin proofs for Landscape v1 and check Fredholm inversion under flip and shear
4b88013 Give a single-profile criterion for convergence to the directed landscape
cca7f4b Archive Landscape v1 with the conditional KPZ scaling limit and Brownian criterion
/home/scott/FPP-fluctuations  8ca14d8 [main]
Sun Dec 13 19:04:53 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:04:53</summary>

````text
<current_time_reminder>It is 2026-12-13 19:04:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:05:03*

````text
exec
await eval(load("ff"))(`git remote -v;git branch -vv|head -14;git reflog -10 --format='%h %gs' origin/main;git log -3 --format="%h %an <%ae> %s" HEAD -- research/;git log -3 --format="%h %an <%ae> %s" origin/main -- research;git diff --stat HEAD 8a9ae97 |tail -10;git diff --stat HEAD origin/main|tail -12; git log -3 --format='%h %p %s' origin/main; git show origin/main:AGENTS.md |head -11; git show origin/main:README.md |head -18`,900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 973)
Total output lines: 56

origin	https://github.com/scottnarmstrong/FPP-fluctuations.git (fetch)
origin	https://github.com/scottnarmstrong/FPP-fluctuations.git (push)
* main 8ca14d8 [origin/main: ahead 68, behind 73] Record Bitcoin proofs for Landscape v1 and check Fredholm inversion under flip and shear
e957c07 fetch -q origin main: forced-update
8ca14d8 update by push
48ae9eb fetch -q origin main: fast-forward
1303ad2 update by push
5114af0 fetch -q origin main: fast-forward
e701b9e update by push
ba62db5 fetch -q origin main: fast-forward
5ff7133 update by push
c3c40af fetch -q origin main: fast-forward
5c90f3b update by push
8ca14d8 Scott Armstrong <[email redacted]> Record Bitcoin proofs for Landscape v1 and check Fredholm inversion under flip and shear
1303ad2 Scott Armstrong <[email redacted]> Give a single-profile criterion for convergence to the directed landscape
e701b9e Scott Armstrong <[email redacted]> Archive Landscape v1 with the conditional KPZ scaling limit and Brownian criterion
8a9ae97 Scott Armstrong <[email redacted]> Record Bitcoin proofs for Landscape v1 and check Fredholm inversion under flip and shear
4b88013 Scott Armstrong <[email redacted]> Give a single-profile criterion for convergence to the directed landscape
cca7f4b Scott Armstrong <[email redacted]> Archive Landscape v1 with the conditional KPZ scaling limit and Brownian criterion
 README.md              |  69 ++++++++++++++++-----------------
 hq/DETAILS.md          |  88 +++++++++++++++++++++++-------------------
 hq/lines.svg           | 101 +++++++++++++++++++++++++------------------------
 hq/progress-planar.svg |  20 +++++-----
 4 files changed, 143 insertions(+), 135 deletions(-)
e957c07 6375d27 HQ: status refresh 19:03 UTC
6375d27 ec62e60 HQ: status r…73 tokens truncated…ject-architecture`, `lean-learnings`,
`lean-proof-patterns`, `lean-search-discovery`, `lean-naming-style`), then this file. Report conflicts to the
orchestrator. The plan, pins, agents and workspace will be in `lean/CAMPAIGN.md` (written by the orchestrator); rulings in
`lean/ledger/DECISIONS.md`; progress in the Status section of `README.md`.

The Lake package is `lean/` (library `FPPFluctuations`; the branch is `main`). The source is `paper/growth.tex`, the pinned
research draft "Two sources and the fluctuation scale in planar first-passage percolation" (see `paper/PIN.md` for the
SHA-256 hashes and the timestamps), read-only. Statements are copied from this pin at quoted lines, never from memory; later
# Fluctuations and curvature in planar first-passage percolation: a Lean formalization

This repository holds Lean 4 / Mathlib proofs of fluctuation and curvature estimates for planar first-passage
percolation, together with the research papers they formalize. It builds on the
[FPP-variance](https://github.com/nitromannitol/FPP-variance) library of Armstrong and Bou-Rabee.

## Main results
… [693 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:06:54</summary>

````text
<current_time_reminder>It is 2026-12-13 19:06:54 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 19:06:57 UTC

The 21-page note is frozen, and a clean rebuild matched its hash. The remote branch history changed while I was working. I’ll compare the two histories and publish the research files on top of the updated branch, leaving the Lean work untouched.

*Tool call — 2026-12-13 19:07:01*

````text
exec
text([load("k"),load("kf"),load("kr"),load("ff"),load("ffpush"),load("otscheck"),load("registrysync"),load("ffchecklimit"),load("otsboundary1"),load("otsmean1"),load("epfile")]); await eval(load("ff"))(`git status -sb; git branch -vv|head -8;git reflog -5 --format='%h %gs' origin/main;git log -3 --format="%h %an %s" HEAD -- research/;git log -3 --format="%h %an %s" origin/main -- research;git diff --stat HEAD 8a9ae97 |tail -7;git diff --stat HEAD origin/main|tail -8;git show origin/main:AGENTS.md |head -11; git show origin/main:README.md |head -14`,900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(cmd,max=2300,wait=5000)=>{let r=await tools.exec_command({cmd:\"umask 077; \"+cmd,workdir:load('kroot'),max_output_tokens:max,yield_time_ms:wait});text(r.output); if(r.exit_code!==0)text(r.exit_code??r.session_id)}","async(f,t,append=false)=>await eval(load('k'))(\"cat \"+(append?\">>\":\">\")+\" \"+f+\" <<'__KPROOF__'\\n\"+t.trimEnd()+\"\\n__KPROOF__\")","async f=>(await tools.exec_command({cmd:'cat '+f,workdir:load('kroot'),max_output_tokens:100000})).output","async(cmd,max_output_tokens=3500)=>{let r=await tools.exec_command({cmd:\"source /home/scott/data/fpp-lean/env.sh && \"+cmd,workdir:load(\"ffdir\"),max_output_tokens}); text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}","async(message)=>{if(!/^[A-Za-z0-9.,() /+-]+$/.test(message))throw Error(message); await eval(load(\"ff\"))(`set -eu\n[ \"$(git branch --show-current)\" = main ]\ntest -z \"$(git status --porcelain -- . ':(exclude)research/')\"\ngit fetch -q origin main\ngit diff --quiet HEAD origin/main -- research/ || { echo upstream-research-changed; exit 1; }\ngit merge --ff-only origin/main --quiet\ngit add -- research/\ngit diff --cached --stat | tail -7\ngit diff --cached --check -- research/GUIDE.md research/README.md research/verify.py research/index.json\ngit commit --quiet -m \"${message}\" -- research/\ngit push origin HEAD:main\ngit fetch -q origin main\ngit merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status --short --branch`)}","async(d=load(\"otsbase\"),upgrade=true)=>{let r=await tools.exec_command({cmd:`set -eu; cd /home/scott/FPP-exponents/endpoint; d=${d}\n${upgrade?`if [ ! -f \"$d/verified.json\" ]; then\n (cd \"$d\"; if [ ! -d pending-original ];then mkdir pending-original; cp -p *.ots pending-original/; fi\n if test -f SHA256SUMS.ots.bak; then mkdir -p backup; for f in *.ots.bak; do mv \"$f\" \"backup/$f.$(date -u +%s)\";done;fi\n ../../checks/ots-env/bin/ots --cache ../../checks/ots-cache upgrade SHA256SUMS.ots *.pdf.ots *.tex.ots > upgrade.txt 2>&1 || true; head -10 upgrade.txt)\nfi`:\"\"}\nchecks/ots-env/bin/python checks/verify_receipts.py \"$d\"`,yield_time_ms:1000});text(r)}","async()=>{await eval(load(\"ep\"))(\"python checks/registry.py && cd /home/scott/FPP-fluctuations/research && sha256sum --quiet --check SHA256SUMS && python3 verify.py && /home/scott/FPP-exponents/endpoint/checks/ots-env/bin/python verify.py --receipts && git status --short -- .\")}","async()=>await eval(load(\"ff\"))(\"set -eu; for path in 20261213T175129Z/landscape.pdf 20261213T175129Z/landscape.tex 20261213T182331Z/boundary.pdf 20261213T182331Z/boundary.tex 20261213T145302Z/planar.pdf; do digest=$(git show origin/main:research/archive/$path|sha256sum|cut -c1-64);grep -F \\\"$digest  archive/$path\\\" research/SHA256SUMS; done; git status --short --branch; git log -1 --format=%H -- research/\")","timestamps/20261213T182331Z-boundary-v1","timestamps/20261213T190401Z-mean-v1","async(p,t,m
… [3554 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:07:01</summary>

````text
<current_time_reminder>It is 2026-12-13 19:07:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:07:04*

````text
exec
text([load('mmap'),load("kmap4"),load("ffrace")]);await eval(load('ff'))(`git fetch -q origin main;git rev-parse HEAD^{tree} 8a9ae97^{tree};git worktree list; git log -6 --oneline origin/main; git status -sb;cat AGENTS.md`,1800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:

["## One conditional mean\n\n[Mean v1, 21 pages](archive/20261213T190401Z/mean.pdf) · [TeX](archive/20261213T190401Z/mean.tex) · [Hashes and receipts](README.md#the-kpz-scaling-limit)\n\nThis is a third route to the same scaling limit, with self-review only. It begins with the [intrinsic estimates through Planar Section 19](archive/20261213T190401Z/mean.tex#L199-L243). It uses the continuum identification in Landscape and the zero-slope argument in Boundary. It does not need the final curvature theorem of Planar or its multisite Gaussian approximation (22.15).\n\n* **[Theorem A](archive/20261213T190401Z/mean.tex#L114-L168)** uses a long strip with the exact terminal tilt. The conditional mean test (M) pairs one later increment with the saving from having an arbitrary finite list of earlier offers. The test is equivalent to convergence in intrinsic units, under the stated estimates. It gives quadratic ratios of the tangent errors and the time exponent $1/3$, allowing a slowly varying factor.\n* **[Sections 3 and 4](archive/20261213T190401Z/mean.tex#L294-L456)** turn the test into a spatial martingale. To rule out random quadratic variation, shorten the strip separately at two pairs of starts. For pairs of size $h$ at separation $d$, choose a short strip of typical width comparable to $\\sqrt{hd}$. The resulting increments can be approximated in disjoint tubes. This gives a power bound for the covariance of their squares. The converse uses [Matetski, Quastel and Remenik, Theorem 4.14](https://arxiv.org/abs/1701.00018v3).\n* **[Proposition 5.1](archive/20261213T190401Z/mean.tex#L457-L570)** concerns the covariance of the gain with a squared Brownian increment across a long interval. At cost scale $q$ its size is comparable to $q^3$. The lower bound forces a competition between maxima on opposite sides of a Brownian increment. The endpoint changes cancel when two independent time intervals are joined. Additivity forces $q(t)^3$ to be comparable to time, giving the geometry needed for the continuum theorem.\n* **[Theorem B](archive/20261213T190401Z/mean.tex#L169-L185)** requires a quantitative version at one fixed direction, one horizon and a single displacement at each scale. Prices must still be arbitrary. [Section 6](archive/20261213T190401Z/mean.tex#L571-L690) obtains a rate for expected minima by replacing increments one at a time and summing squared increments over short intervals before estimating the errors. [Section 7](archive/20261213T190401Z/mean.tex#L691-L830) proves approximate additivity on the lattice. Three observations of the profile suffice for the covariance. Summation over doublings gives fixed normalization and a positive classical second derivative at the chosen direction. Uniform assumptions on an interval give Hölder continuity.\n* **[Section 8](archive/20261213T190401Z/mean.tex#L831-L872)** derives the quantitative hypothesis from the difference of two instances of [Planar Theore
… [26158 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:07:05</summary>

````text
<current_time_reminder>It is 2026-12-13 19:07:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:07:10*

````text
exec
await eval(load('ff'))(`set -eu
[ "$(git rev-parse HEAD^{tree})" = "$(git rev-parse 8a9ae97^{tree})" ]
[ "$(git branch --show-current)" = main ]
test -z "$(git status --porcelain -- . ':(exclude)research/')"
git diff --cached --quiet
git diff --quiet HEAD origin/main -- research
git merge-base --is-ancestor 8a9ae97 origin/main
git branch -m main prior-main-before-rewrite-20261213T190705Z
git branch --unset-upstream prior-main-before-rewrite-20261213T190705Z
git switch -c main --track origin/main
git status -sb; git branch -vv|head -4
git diff --check -- research/LANDSCAPE.md;git log --oneline -1;grep -i -A6 'KPZ scaling' README.md|head -13`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Switched to a new branch 'main'
M	research/LANDSCAPE.md
M	research/README.md
M	research/SHA256SUMS
M	research/index.json
Branch 'main' set up to track remote branch 'main' from 'origin'.
## main...origin/main
 M research/LANDSCAPE.md
 M research/README.md
 M research/SHA256SUMS
 M research/index.json
?? research/archive/20261213T190401Z/
?? research/checks/mean_response.py
* main                                       b045b4a [origin/main] HQ: status refresh 19:05 UTC
  prior-main-before-rewrite-20261213T190705Z 8ca14d8 Record Bitcoin proofs for Landscape v1 and check Fredholm inversion under flip and shear
b045b4a HQ: status refresh 19:05 UTC
**3. The KPZ scaling limit (not yet Lean formalized).** The landscape paper gives a criterion for a random directed metric in one space dimension to
have the law of the directed landscape. It applies the criterion to first-passage percolation on the square lattice,
conditional on estimates listed in its Section 7.1. These estimates are drawn from paper 2. Under them, the full passage field converges, in characteristic
coordinates, to the directed landscape, and the one-point fluctuations of the passage time have the reflected GUE
Tracy–Widom law. Its identities for the KPZ fixed point itself (determinant martingales, Corollary 6.3) use no
lattice input.

--
| KPZ scaling limit | 3 | not yet Lean formalized |

## Repository layout

- [`lean/`](lean/): the Lean library `FPPFluctuations`. The root statements are in

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:07:10</summary>

````text
<current_time_reminder>It is 2026-12-13 19:07:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:07:15*

````text
exec
store('ffchecklimit',load('ffchecklimit').replace("20261213T145302Z/planar.pdf;", "20261213T190401Z/mean.pdf 20261213T190401Z/mean.tex 20261213T145302Z/planar.pdf;")); await eval(load("ffpush"))("Archive the conditional mean test for the directed landscape and the additive response proof"); await eval(load("ffchecklimit"))();await eval(load("k"))(`curl --max-time 7 -sSf https://mempool.space/api/blocks/tip/height;echo;ls -1; head -3 ../martingale.md`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.8 seconds
Output:

 research/archive/20261213T190401Z/mean.pdf.ots   | Bin 0 -> 980 bytes
 research/archive/20261213T190401Z/mean.tex       | 896 +++++++++++++++++++++++
 research/archive/20261213T190401Z/mean.tex.ots   | Bin 0 -> 945 bytes
 research/archive/20261213T190401Z/report.json    |  34 +
 research/checks/mean_response.py                 | 102 +++
 research/index.json                              |  20 +
 12 files changed, 1087 insertions(+), 7 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   b045b4a..39bc3ad  HEAD -> main
39bc3ad611280f6f114f93600416028a3fe4677a
## main...origin/main

fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c  archive/20261213T175129Z/landscape.pdf
6fddd2efcf0a2d4c727938a1daa426357fb8b99ec6182eb9c5dface90cfb9e74  archive/20261213T175129Z/landscape.tex
0b2ec5b70d759f3c0852a91183dd76d145c2ea7187c43bc20bc3e1deae703931  archive/20261213T182331Z/boundary.pdf
60e2c4f1db83ce2aaf7c58b4e3b2987dc3f8cce20fddc0857c538097442044fb  archive/20261213T182331Z/boundary.tex
470a4c01c58fc47f6cf267399ac55352179ae7c140f02091fb26137ec13c9e5b  archive/20261213T190401Z/mean.pdf
d11c568a508fc3e249c2a4a967abd217c3cb3f628028fb53100bff5e20be06a3  archive/20261213T190401Z/mean.tex
6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584b9e3b9dc49da5d  archive/20261213T145302Z/planar.pdf
## main...origin/main
39bc3ad611280f6f114f93600416028a3fe4677a

980016
alt
build.sh
freeze
mean
out
program.md
refs
src
status.md
tail.tex
tests
2026-12-13 04:21 New effort spatial Brownian. In any scaling limit F centered stationary increments of tilted long flat at scales W=Q². N uniform. For ordered compact starting groups A,B with costs and gap h. H(F;A)=inf A+F. R=1/2∂gap E(H_A−H_B)^2 bounded positive by Dijkstra. IF R constant irrespective of A (B point) then differentiation wrt heights of A implies E[(F(y)−F(x)) f(F(z)−F(x),z≤x)]=0 by varying y≥x. Thus F continuous martingale (also reverse), stationary increments. If R independent given lag (lag density), ∂gap E min(H_A,H_B+c)=−κ E[tie], directly forces Gaussian. Need proof via regeneration at branch. 

Finite average R_h(A,B;r) over fixed h ≪r (marginal E response to gap change) bounded. For thin time ε(r), restricted strips with disjoint paths for A and B give exact average R_h forward on new random entrance inputs plus errors exp(-ε^-c)*r/h. For high/low extremal sequences, only need compare with probability much larger than this error, via forcing small d moves along cheap tubes in many independent thin slabs. Group support diameter may be L times gap. Aim contract via regenerating (moving center toward targets without long horizontal excursions). Hard because Markov support expands unconditionally and movement error proportional to 1/h. 

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:07:18</summary>

````text
<current_time_reminder>It is 2026-12-13 19:07:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:07:25*

````text
exec
await eval(load("epfile"))('checks/stamps.md','2026-12-13 19:04:01 UTC B27 Mean v1 21 pp. SHA-256 PDF 470a4c01c58fc47f6cf267399ac55352179ae7c140f02091fb26137ec13c9e5b TeX d11c568a508fc3e249c2a4a967abd217c3cb3f628028fb53100bff5e20be06a3 epoch 1797188599 four calendar pending proofs for all three files. Upstream history rewritten with matched tree 5691bb0dbe6980bbaa29a91d0dd14624651f9c80 (local 8ca14d8, upstream 8a9ae97). Kept old tree on a private local branch, switched main to track updated origin/main. Published and verified research only at 39bc3ad611280f6f114f93600416028a3fe4677a.');await eval(load("otscheck"))(load("otsboundary1"));await eval(load("otscheck"))(load("otsmean1"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.3 seconds
Output:


{"chunk_id":"9214b8","wall_time_seconds":1.001981734,"session_id":21386,"original_token_count":0,"output":""}
{"chunk_id":"cdfd2d","wall_time_seconds":1.001442857,"session_id":46532,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:07:27</summary>

````text
<current_time_reminder>It is 2026-12-13 19:07:27 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:07:27</summary>

````text
<command_sessions>running 46532 | exited; poll to collect 21386</command_sessions>
````

</details>

*Tool call — 2026-12-13 19:07:30*

````text
exec
for(let session_id of [21386,46532])text(await tools.write_stdin({session_id,chars:"",yield_time_ms:6000,max_output_tokens:500}));text(load("kroot"));await eval(load('k'))("cat status.md; cat mean/plan.md",3500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"2949f6","wall_time_seconds":0.000007144,"exit_code":0,"original_token_count":280,"output":"Calendar https://finney.calendar.eternitywall.com: Timestamped by transaction 4e91b6b76dad228f6dd33350579992b9aae47270a6067dd61c3e36e860a2fba5; waiting for 6 confirmations\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 4421eaa42ee17690c22b9eff56be9463507f23e5bd31ce64c20cc4ee56a4b42c; waiting for 6 confirmations\nCalendar https://btc.calendar.catallaxy.com: Not found\nCalendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction 33ecc75b8ff11b516ad7fa1c4c0e3831f2e76d8cc4f7a3dc347d1787fdd3b5c6; waiting for 6 confirmations\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T19:07:27+00:00\",\n \"manifest_sha256\": \"855abb20bfaa55192bc231ffae7ea55477a3796b6fb2b8fdcac1bee69c170bd3\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
{"chunk_id":"12d4f4","wall_time_seconds":0.000005791,"exit_code":0,"original_token_count":230,"output":"Calendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://alice.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T19:07:28+00:00\",\n \"manifest_sha256\": \"89543385c83f23e97d1b8b3f211aa68769e4e111fa5790435eb807610b9ba491\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
/home/scott/FPP-exponents/endpoint/checks/limit
Warning: truncated output (original token count: 6091)
Total output lines: 21

2026-12-13 17:53 UTC. Latest controlling user (17:03:19): “OK then let's not pursue this, let' freeze the manuscript and move on. The next thing i want you to prove: the scaling limit of the fluctuations! Let's get convergence to some sort of KPZ equation in 1+1 dimensions” cancels simplification/page project entirely; frozen 129pp Planar v3 unchanged, no more agents or tmux users (prior sessions closed). Standing instructions stamp every new major paper PDF with SHA256, OTS Bitcoin,
… [13298 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:07:31</summary>

````text
<current_time_reminder>It is 2026-12-13 19:07:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:07:31</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 19:07:37*

````text
send_message_to_user_async
{"message":"The [21-page note](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T190401Z/mean.pdf) is now on `main` in [39bc3ad](https://github.com/scottnarmstrong/FPP-fluctuations/commit/39bc3ad611280f6f114f93600416028a3fe4677a). It reduces the Brownian input to a test of one future increment against arbitrary earlier offers. The [proof map](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/LANDSCAPE.md#one-conditional-mean) shows why the proposed deduction from the weight law still uses Planar §§24–31. I verified the remote hashes and submitted the Bitcoin timestamps."}
````
<details><summary>Output</summary>

````text
{"accepted":true}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:07:37</summary>

````text
<current_time_reminder>It is 2026-12-13 19:07:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:07:40*

````text
exec
await eval(load("k"))(`cat src/01.tex src/02.tex src/03.tex`,8000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\begin{abstract}
We give a criterion for a random directed metric in one space dimension to have the law of the directed landscape. The main inputs are invariance of Brownian increments, the mean height change at small slopes and a local approximation by increasing functions of independent variables. The proof uses Brownian hitting probabilities. A change at one point of a barrier separates into a left and a right factor. This gives a family of determinant martingales for the KPZ fixed point. We apply the criterion to undirected first-passage percolation on the square lattice, conditional on the estimates specified in Section~\ref{sec:precise}. They imply convergence of the full passage field, in characteristic coordinates, to the directed landscape. In particular the limiting one-point fluctuation of the passage time has the reflected GUE Tracy--Widom law.
\end{abstract}

\section{Introduction}\label{sec:intro}

Consider a long trip across a random medium in the plane. How much does its duration change if we move the departure point, or the destination, or both? We study all these changes in the same environment. The random function that records their joint limit is the directed landscape~$\LL$ of Dauvergne, Ortmann and Vir\'ag~\cite{DOV}.

Give the unoriented nearest-neighbor edges of~$\Z^2$ independent, identically distributed nonnegative weights~$\tau_e$ of law~$\nu$. Write~$T(u,v)$ for the minimum total weight from~$u$ to~$v$. Let~$\mathfrak g$ denote the time constant, given at lattice points by~$\mathfrak g(z)=\lim_{k\to\infty}k^{-1}\E[T(0,kz)]$ and extended by homogeneity and continuity. Put~$g(\theta)=\mathfrak g(1,\theta)$.

The companion manuscript~\cite{P} studies laws with a finite exponential moment. It assumes the atom at the minimum of the support lies below the ordinary bond percolation threshold if that minimum is zero, and below the oriented threshold otherwise. Here we assume the estimates of that manuscript listed in Section~\ref{sec:precise}. They include a comparison with Brownian boundary data in long strips. The proof of the continuum criterion, Theorem~\ref{th:identify}, is independent of those estimates.

For a slope~$|\theta|\le1$ let~$\ell_\theta(z)=g(\theta)z_1+g'(\theta)(z_2-\theta z_1)$ be the tangent to the time constant. Use the scaled coordinates
\begin{equation}\label{eq:coord}
 (x,s)=\left(\frac{u_2-\theta u_1}{a_\theta n^{2/3}},\frac{u_1}{n}\right)\,,\qquad
 (y,t)=\left(\frac{v_2-\theta v_1}{a_\theta n^{2/3}},\frac{v_1}{n}\right)\,,
\end{equation}
and define the reward by
\begin{equation}\label{eq:Kn}
 K^{(n)}(x,s;y,t)=\frac{\ell_\theta(v-u)-T(u,v)}{b_\theta n^{1/3}}\,.
\end{equation}
Interpolate linearly in the transverse coordinates on each pair of columns and then in the column times at fixed transverse coordinates.

\begin{maintheorem}[Planar passage times]\label{th:lattice}
Assume the lattice estimates of Section~\ref{sec:precise}. With the positive continu
… [23423 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:07:40</summary>

````text
<current_time_reminder>It is 2026-12-13 19:07:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:07:42*

````text
exec
await eval(load('k'))("cat src/04.tex src/05.tex src/06.tex",12300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Changing the height on a short interval}\label{sec:rank}

Fix finite lists~$(\lambda_i)$ and~$(\mu_j)$ of positive parameters. Write~$Z_{ij}=Z_{\lambda_i,\mu_j}$ and take a reference test~$Z_*=Z_{\alpha,\alpha}$ with
\begin{equation*}
 0<\alpha<\min_{i,j}(\lambda_i,\mu_j)\,.
\end{equation*}
A single change of height has a left factor and a right factor. For a rough barrier both factors may vanish at contact. We will compare them to the factors for~$Z_*$ \emph{before} going to contact.

\begin{proposition}\label{prop:rank}
For~$h\in\HH_A$ and~$x\in\R$ there are uniformly bounded coefficients~$v_{ij}(x,h)$ forming a matrix of rank at most one. Suppose~$g_0\le g_1$ are continuous, differ only on~$[x-r,x+r]$, and~$\|g_i-h\|_\infty\le r$ for~$i=0,1$. Then, writing~$\Delta Z=Z(g_1)-Z(g_0)$,
\begin{equation}\label{eq:rank}
 \big|\Delta Z_{ij}-v_{ij}(x,h)\Delta Z_*\big|
       \le \epsilon_A(r)\Delta Z_*\,,\qquad \epsilon_A(r)\longrightarrow0
         \quad(r\downarrow0)\,.
\end{equation}
The modulus is uniform in~$x,h,g_0,g_1$.
\end{proposition}

\subsection{The two sides of a contact}

For a barrier~$g$ on a finite grid~$J\subset[-R,R]$, use a Brownian path~$X$ with Lebesgue measure for its height at zero and independent Brownian increments on the two sides. Denote this measure by~$\mathsf W$. Its description is the same at every anchor by translation invariance of Lebesgue measure and symmetry of the heat kernel. The drift change in~\eqref{eq:transform} gives
\begin{equation}\label{eq:Lebesgue}
 Z_{\lambda,\mu}(g)=\int\one_{\{\exists x\in J\,:\, X(x)\le g(x)\}}
 \exp\big(\lambda X(-R)+\mu X(R)-R(\lambda^2+\mu^2)\big)\,\diff\mathsf W(X)\,.
\end{equation}
For~$x\in J$ and~$\nu>0$ define
\begin{equation}\label{eq:sides}
 H^\pm_\nu(z)=\exp(\nu z)\,
 \PP\big(z+B(s)+2\nu s>g(x\pm s)
      \text{ for all }s>0\text{ with }x\pm s\in J\big)\,.
\end{equation}
Here~$x,g,J$ are implicit. Vary only the height at~$x$. A path newly counted must avoid all other points. Anchoring~\eqref{eq:Lebesgue} at~$x$ therefore gives
\begin{equation}\label{eq:derivative}
 \frac{\partial Z_{\lambda,\mu}}{\partial g(x)}
 =\exp\big(x(\lambda^2-\mu^2)\big)\,H^-_\lambda(g(x))H^+_\mu(g(x))\,.
\end{equation}
The exponential accounts for the two durations~$R+x$ and~$R-x$. Differentiation follows from continuity of finite Gaussian probabilities in the starting height.

\begin{figure}[htb]
\centering
\begin{tikzpicture}[x=1.04cm,y=1cm,font=\small]
 \fill[window!70] (5,-.35) rectangle (5.36,2.52);
 \draw[thin,guide] (0,-.35)--(10.4,-.35);
 \foreach \x/\y in {0/.23, .6/.26,1.1/.67,1.6/.38,2.3/1.05,2.8/.85,3.35/.87,4/1.18,4.55/1.05,5.18/1.64,5.75/1.04,6.35/1.21,6.94/.9,7.36/.45,8.05/.65,8.7/.28,9.3/.34,10.4/.05}{
  \draw[guide!45] (\x,-.35)--(\x,\y);
  \fill (\x,\y) circle(1.15pt);}
 \draw[pathA] (5.18,1.64)--(4.85,1.93)--(4.6,1.63)--(4.35,1.67)--(4.1,1.47)--(3.77,1.74)--(3.5,1.66)--(3.25,1.44)--(3,1.47)--(2.84,1.26)--(2.64,1.31)--(2.35,
… [31333 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:07:42</summary>

````text
<current_time_reminder>It is 2026-12-13 19:07:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:07:47*

````text
exec
text([load("p"),load("ep")]);await eval(load('k'))(`ls ../../ | head -65; ls ../ | head -80;grep -nE '^\\\\(section|subsection|begin\\{(maintheorem|thm|prop|theorem|proposition|lemma|corollary)\\})' ../../planar.tex|tail -116`,3300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

[null,"async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}"]
aperture.pdf
aperture.tex
boundary.pdf
boundary.tex
channels.pdf
channels.tex
checks
contact.pdf
contact.tex
corridors.pdf
corridors.tex
crowding.pdf
crowding.tex
directions.pdf
directions.tex
encounters.pdf
encounters.tex
euclidean.pdf
euclidean.tex
exchange.pdf
exchange.tex
extended.pdf
extended.tex
gates.pdf
gates.tex
growth.pdf
growth.tex
intrinsic.pdf
intrinsic.tex
kicks.pdf
kicks.tex
landscape.pdf
landscape.tex
lattice.pdf
lattice.tex
layers.pdf
layers.tex
linear.pdf
linear.tex
links.pdf
links.tex
lower.pdf
lower.tex
marks.pdf
marks.tex
mean.pdf
mean.tex
microscopic.pdf
microscopic.tex
outward.pdf
outward.tex
overlap.pdf
overlap.tex
peano.pdf
peano.tex
planar.pdf
planar.tex
portal.pdf
portal.tex
power.pdf
power.tex
powers.pdf
powers.tex
predictions.pdf
predictions.tex
__pycache__
aperture-check.md
aperture-v1.inventory
aperture-v1.sha256
aperture-v1.tex
aperture-v2.inventory
aperture-v2.sha256
aperture-v2.tex
benz.md
book
boundary-v1.inventory
boundary-v1.sha256
boundary-v1.tex
build
channels-check.md
channels-v1.inventory
channels-v1.sha256
channels-v1.tex
collision2.md
contact-v1.sha256
contact-v1.tex
corridors-check.md
corridors-v1.inventory
corridors-v1.sha256
corridors-v1.tex
corridors-v2.inventory
corridors-v2.sha256
corridors-v2.tex
crowding-check.md
crowding-v1.inventory
crowding-v1.sha256
crowding-v1.tex
directions-check.md
directions-v1.inventory
directions-v1.sha256
directions-v1.tex
encounters-check.md
encounters-v1.inventory
encounters-v1.sha256
encounters-v1.tex
euclidean-v1.sha256
euclidean-v1.tex
exchange-check.md
exchange-v1.inventory
exchange-v1.sha256
exchange-v1.tex
extended-v1.inventory
extended-v1.sha256
extended-v1.tex
flatness.md
frozen-v1
gates-check.md
gates-v1.inventory
gates-v1.sha256
gates-v1.tex
growth-check.md
growth-v1.inventory
growth-v1.sha256
growth-v1.tex
growth-v2.inventory
growth-v2.sha256
growth-v2.tex
growth-v3.inventory
growth-v3.sha256
growth-v3.tex
inspect_growth.py
intrinsic-check.md
intrinsic-v1.inventory
intrinsic-v1.sha256
intrinsic-v1.tex
kicks-v1.sha256
kicks-v1.tex
landscape-v1.inventory
landscape-v1.sha256
landscape-v1.tex
lattice-check.md
lattice-v1.inventory
lattice-v1.sha256
lattice-v1.tex
lattice-v2.inventory
2851:\subsection{Control of all visits}
2858:\begin{lemma}\label{a:control}
2875:\subsection{A sparse change of weights}\label{a:sparse}
2883:\begin{lemma}\label{a:box}
2897:\begin{proposition}\label{a:compare}
2936:\subsection{Separation in a middle slab}
2940:\begin{lemma}\label{a:separate}
2960:\subsection{All endpoint pairs at once}\label{a:all}
2964:\begin{lemma}\label{a:net}
3000:\begin{corollary}\label{a:ind}
3010:\subsection{Two disjoint paths confined together}
3012:\begin{proposition}\label{a:twin}
3027:\begin{lemma}\label{a:decouple}
3055:\section{The response to sep
… [4790 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:07:47</summary>

````text
<current_time_reminder>It is 2026-12-13 19:07:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:07:57*

````text
exec
store('ptx',`async(lines,max=6200)=>await eval(load("k"))("sed -n '"+lines.split(" ").map(z=>z+'p').join(';')+"' ../../planar.tex",max)`);await eval(load("ptx"))("3055,3183 3448,3647",8400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{The response to separating two groups of starts}\label{h:sec}

Return to the integrated comparison of Section~\ref{contacts}. Insert a function of the lag and move a whole group of points at once. We will see that, to leading order, the expected minimum changes as if a single Gaussian increment had been added to the prices of that group.

\subsection{Layers and tilts}

Fix~$|t|\le1$ and~$p=g'(t)$, with the notation of~\eqref{d:units},~\eqref{d:tangent} and~\eqref{g:dual}. For large integers~$k$ and a fixed~$\zeta_*\in(0,1/100)$ we use the lengths, displacement and tilts
\begin{align}
 n&=k^{20}\,,\qquad L=k^{19}\,,\qquad Q=Q_n\,,\qquad W=W_n\,,\qquad d=\lfloor W_L\rfloor\,,\label{h:sizes}\\
 N&=mL\,,\qquad M=\lceil n^{1+\zeta_*}/L\rceil\,,\qquad M\le m<2M\,,\label{h:long}\\
 q&=p+x/Q\,,\qquad |x|\le1\,.\label{h:window}
\end{align}
The choice of powers makes the layers short enough that~$d/W$ tends to zero at a power rate, yet long enough to make the cost of joining layers negligible compared with~$Q$.

We write~$Q_s(t')=R(s,t')$, $W_s(t')=Q_s(t')^2$ when the slope differs from~$t$. Uniformly for these tilts, for large~$n$,
\begin{equation}\label{h:tilts}
 |t_q-t|\le C u_n\,,\qquad
 Q_s(t_q)\asymp Q_s\quad(1\le s\le n)\,,\qquad
 Q_s(t_q)\le C\sqrt{s/n}\,Q\quad(s\ge n)\,.
\end{equation}
Indeed on each side of~$t$ an interval of length~$u_n$ has~$\varsigma$ mass comparable to~$1/Q$ by~\eqref{d:both}. Doubling increases it by a factor bounded away from one by Theorem~\ref{d:doubling}. Thus~$|t_q-t|\le C u_n$, so~$|t_q|\le5/4$. For~$s\le n$, $u_s\ge u_n$, hence the masses at radius~$u_s$ around~$t,t_q$ are comparable. For large~$s$ this gives~$s\dd_{t_q}(u_s)\asymp Q_s$ and the middle estimate follows by convexity at zero. Use compactness at bounded lengths and~\eqref{u:timeR} above~$n$.

Divide the strip into~$m$ independent strips of length~$L$, called layers. Each joining column has two copies with vertical edges omitted. Allow a directed transition of cost zero from each exit to the entrance at the same height in the next layer. Ordinary edges are undirected. Call joining columns and exterior faces \emph{cuts}. Walks between cuts use just the intervening layers. Omitting transitions projects a walk to an ordinary lattice walk preserving cost and displacement.

Write~$D_L^{(i)}$ for the distance across layer~$i$, $0\le i<m$. The layered profile is
\begin{equation}\label{h:layer}
 F(y)=\min_{y_0=y,\,y_1,\ldots,y_m}
 \ \sum_{i=0}^{m-1}\big(D_L^{(i)}(y_i,y_{i+1})-q(y_{i+1}-y_i)\big)\,.
\end{equation}
The heights are integers. Both~$F$ and~$F_{N,q}$ are stationary. They are bounded above by a prescribed horizontal path and below by the free minimum with this tilt. For fixed~$C_0$ an exit at vertical distance above~$CN+v$ with tilted cost at most~$C_0N+c_2v$ has probability at most~$C\exp(-c_3(N+v))$ for large~$C$ and small~$c_2$ by~\eqref{b:tail} and~$\mv-|q|\ge c_1$. Thus minima are attained wit
… [21532 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:07:57</summary>

````text
<current_time_reminder>It is 2026-12-13 19:07:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:08:08*

````text
exec
await eval(load('k'))("cat ../martingale.md",5500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 7033)
Total output lines: 103

2026-12-13 04:21 New effort spatial Brownian. In any scaling limit F centered stationary increments of tilted long flat at scales W=Q². N uniform. For ordered compact starting groups A,B with costs and gap h. H(F;A)=inf A+F. R=1/2∂gap E(H_A−H_B)^2 bounded positive by Dijkstra. IF R constant irrespective of A (B point) then differentiation wrt heights of A implies E[(F(y)−F(x)) f(F(z)−F(x),z≤x)]=0 by varying y≥x. Thus F continuous martingale (also reverse), stationary increments. If R independent given lag (lag density), ∂gap E min(H_A,H_B+c)=−κ E[tie], directly forces Gaussian. Need proof via regeneration at branch. 

Finite average R_h(A,B;r) over fixed h ≪r (marginal E response to gap change) bounded. For thin time ε(r), restricted strips with disjoint paths for A and B give exact average R_h forward on new random entrance inputs plus errors exp(-ε^-c)*r/h. For high/low extremal sequences, only need compare with probability much larger than this error, via forcing small d moves along cheap tubes in many independent thin slabs. Group support diameter may be L times gap. Aim contract via regenerating (moving center toward targets without long horizontal excursions). Hard because Markov support expands unconditionally and movement error proportional to 1/h. 

Idea restrict only interface gap g'=(1-d)g, supports allowed unbounded on far sides. At h fixed, R_h inputs of very large diameter relative g may actually have gap response dominated scale ≫h where merger happens. Transfer to smaller scales via growth of geodesic widths. 

Need comparison R(merged A0,A1;B)−R(A0;B) when A1 inactive w.h.p. equals Cov((A0−A1)_+, B(y+h)−B(y))/h. Cauchy gives p^.5/√h. Key improve via averaging other *spatial translations* on scale where competition independent. Could use spatial covariance smoothing from BV and Ward for pair-selection. 

Observation R_h fixed h can always split into R_{h/k} subgaps. h large compared to instantaneous gap supports helps error. Markov active state can keep h/g ratio small via discretization. 

Idea bypass fixed configurations via harmonic observable of randomness *paths chosen by actual mergers*. Need R(A,B) carried by selected pair and path overlap. 

NEW idea negative association of increments of tilted F_N. For x1<x2≤x3<x4, a given edge at fixed environment sensitivity of F along x S_e=1 if edge used, contiguous interval of starts by planarity. Thus (S2−S1)(S4−S3)≤0. For two-sample differences at edge fixed others, S_e indicator of interval? integrated threshold may be unimodal (not rectangle), differences of two rising slopes same sign. Need single edge switch threshold contiguous *unimodal heights*. Mixed environments covariance via interpolation challenging. Need explore exact NA via planar switching. If NA, linear variance growth + CLT by blocked independence approximation and monotone convergence, un
… [18798 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:08:08</summary>

````text
<current_time_reminder>It is 2026-12-13 19:08:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:08:18*

````text
exec
await eval(load('k'))(`sed -n '48,78p' ../martingale.md;ls ../ | grep -E 'md$'|tail -65; cat mean/src/08.tex`,3100)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3129)
Total output lines: 110


Gap derivative ∂ E(Z−c)+ dominated E δ(Z−c) for all left cost groups via J. Seeking conditional convex order for F(y) shift given F_left differences. Enough nonnegativity test f(Fleft vector)*call(Z) all f≥0 via Dijkstra preserving left prices *for every event*. If rightmost A wins for given lag c, all earlier paths are outside B by order. Then group displacement preserves left profiles simultaneously, also with lag changes. If B wins, left prices can change along last B-path. Need handle via conditioning on equality at A vs B. 

Joint CDF shift any left thresholds s_i, right t, Dijkstra bound gives ∂_h P(all X_i>s_i,X_B>t)=−∑ k_i(s,t) P(X_i=s_i,B=t,others>s). Need prove marked measure additive when restricting to left events. If coefficient at branch deterministic by ergodicity relax. 

At c with A winner, coupling preserves earlier A0 prices for all labels due planar order, except near D=c. Derivative order for comparison P(A wins, internal E in event) may determine R via Efron-Stein lag from both sides. A0 merges before A-B: near contact E unchanged. If after, A0 unchanged, only F_A suffers. 

Turn to micro shear approach. Aim tilt response via local jumps/permutations preserving product law and displacement across seams. Variational representation maximizing stationary +/- path environment. Need realize endpoint change v at quadratic cost via near-tie switches that translate the rest of field by ±1 preserving law (joint map swap paired outcomes), susceptibility. 

Tractable consequence if needed: Q³/n integrated in dual tilt p comparable Lebesgue length dt and n/Q³ integrated dt comparable dg'. Gives exact matching cubic annealed direction scale all laws without any shape. Via equal-mass adapted intervals W/n and δ=1/Q. For q<3 upper annealed, mean over supported normals. Explore using pressure smoothing and collision at cells near tilted profiles. 

Star inequality desired P(A(F,G),A(F,H))²≤C P(A)^3. Can we use measure-preserving swapping paths with two independent stars to get three disjoint pairs? A(F,G): F(z)+G(z)≥0 all z. Raw six field values may fail matching (two dominating F). Perhaps exploit opposite one-sided records separately, cyclic origin shifts preserve measure. 

04:40 BREAKTHROUGH shape-free exact 1/3 on dense uniformly positive-dimensional subsets of EVERY arc! Since dg' doubling and fully supported, on any dyadic interval I, keep density in fixed factor of mean on nested dyadic descendants by choosing denser child when low and vice versa. Quantitative Frostman lower with probabilities tilting log increments to mean zero (or sin zero for cos test). b≤1−α ⇒ child densities factors 1±b. Choose p solving p sin(λ log(1+b))+(1−p)sin(λ log(1−b))=0; potential cos(λ S) killed at ±π/2λ; E φ(S')≥(1−Cλ²)φ(S). Weight live children by p_i φ_i / Σ, cylinder mass ≤pmax^m/(1−Cλ²)^m. Dimension >0 uniform, potential
… [9306 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:08:18</summary>

````text
<current_time_reminder>It is 2026-12-13 19:08:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:08:29*

````text
exec
await eval(load("k"))(`grep -inE 'Pitman|Burke|queue|RSK|Spitzer|Burgers|stationar(y|ity).*invariance|harmonic' ../{merging,newangle,flatness,routes,shape,overlap,collision2,lattice,benz,lower-ideas}.md|head -60`,2400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

../flatness.md:5:Promising queue/records: independent forward stationary F^q(y) and backward G^p(y) (on disjoint time half-planes). For q>p positive drift, R(i,y)=min_{z≥y}(F_i^q(z)+G_i^p(z)) nondecreasing mean q−p, temporal flux difference h(q)-h(p). Contact record events paths built from forward q and backward p, transversal kink in full line. Can exploit independence/FKG for two such processes R_{p,q},R_{q,r} and determinant identity. 
../flatness.md:15:Resolved sign! Brownian FPP *min-plus* stationary horizon G^p−G^r=D nondecreasing. G^p is base BM, G^r=G^p−sup_{z≤x}(G^p−A)(z). So at Palm G^p (right, high branch) is free, G^r left free by Burke. Earlier formula base G^r lower and G^p=G^r+sup corresponds to **max-plus**, gives Palm raised Pitman on wrong side. Thus expected P(min F+max G near switch |Palm) ~δ², consistent. KEY question general estimate via high-branch Palm as free unaffected; effect of D conditioning on G^p right, G^r left via stationarity and order/planarity.
../shape.md:3:Equivalent expected weighted incidence of 3 independent competition paths/tilts at one plaquette via monotone order. Need O(Δ³) for q−p=r−q=Δ to prove upper scale. First moments O(Δ) (nonnegative increment along transverse in strip/half-plane). Independent two gives O(Δ²), need 3-arm Vandermonde repulsion. Explore via BK/BKR, gluing and FKG or synchronous coupling of stationary gradients. Alternative finite strips Burgers evolution shock coalescence. 
../shape.md:13:Star collision analogue: at split i consider independent stationary profiles F past and G,H future. Simultaneous minima yield near-arrival competition contact directly at initial locations of future minima, for lag c=m_FG−m_FH. Dijkstra shift can move one color spatially in common past but order unknown (G-H Brownian). Alternatives via periodic cylinder moment identities, profile invariance, distinguishing future independent halves.
../shape.md:15:Idea consider finite strip mean m_n(t)=E d(0,(n,[nt])). Exact Monge + spatial stationarity implies convex in vertical displacement j integer. Want prove m_n''≥c n as distribution in t (discrete second ∆²_j≥c/n), perhaps preserved under min-plus composition of independent slabs via stationary flow lifting. Moment of cost Monge measure via expected number of disjoint geodesics with different endpoints (cross slack) of order 1/n. Deterministic Hopf-Lax sees curvature harmonic under chain. Need derive quantitative lower for composition via random shear of layers.
../collision2.md:20:Very important: if scaling limit has stationary Busemann profiles b^p(y)=b(y)+p y in distribution independent of p (e.g. Brownian), h(p)=E min_y D(0,0;1,y)−b(y)−p y exactly. Brownian change of drift via Cameron-Martin on fixed interval yields C^∞ effective flux h, ruling out superquadratic kinetic. For finite n use quantitative convergence or recursive regularity. Need characterize a family of stationary profiles via scale-local p
… [1961 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:08:29</summary>

````text
<current_time_reminder>It is 2026-12-13 19:08:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:08:40*

````text
exec
await eval(load('k'))("cat ../benz.md|sed -n '25,52p'; cat src/07.tex | head -116",3400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4457)
Total output lines: 144

Use short independent prefix compression: if incoming disjoint for short cut, shift entire lower tube. Derivative wrt gap then localized to later start profiles. Probability of poor compression can tend to zero uniformly as cut shrinks. Need split derivative exactly for rare exceptional early meet to avoid additive error overwhelming Doeblin coefficient. 
Extremal *unconditional* D=1/2 ∂gap E(F1−F2)^2 bounded C by J. All ordered deterministic interval groups, same terminal with λ pin. Prefix tube translation gives D≈E D(ξ') where new profiles random lower/upper disjoint intervals, same normalized duration shortened. Arbitrarily small error for small cut. Use maximum principle + rare forcing events whose cost smaller than error. Need handle extremality over arbitrary gaps and external configurations relative multiplicity.
Goal deterministic κ as unique harmonic extension. Profiles evolve independently until coalescence. D bounded harmonic for this evolution on abstract cone. Boundary coincident yields universal local coefficient by Harnack. Need exact positivity/localization via test events. 
Alternative: relation v(r)=Var spatial stationary. Shift oriented covariance for finite gap translations computes derivative via local seam. Need prove independent of r. 
Triple event G-Palm: a+,b+ from prior notes. Need use structure S,T for independent time-reversed fields and 3-way source crossing. Pursue independent inequalities. 
Velocity t_p= Palm derivative of local flux functional of monotone G slopes. Laws G^p finite intervals Lipschitz W1. Need second derivative of expected local law. Coupled iteration may yield parabolic max principle in p by stationarity.
For directed site minimization C_i update gradient recursion ξ'_i=ξ_{i-1,+}-ξ_{i,-}+noise. dH/dp=mass direction. Invariant distribution ordered. Could derive t constants via cyclic permutation of increments under random shifts exact local Gibbs. 
Goal C1,1 via shear at sparse layers distributed adaptively using sign of local path tangent, cost first-order conditional canceled by stationarity. Need strong measure-preserving coupling of lattice with approximate translations.
Random shear noise translation iid columns observables distribution only through endpoint shift. Weak tilt relative entropy n u² gives second derivative upper Q_n. Need dissociate near-cost effect from macroscopic displacement via local adapted Gaussian Ward identity.
Possible direct collision via simultaneous F,G,H using *spatial stochastic calculus of min over all 3*: define q vector at center, mixed variation under Dijkstra. Desired 1/√W probability exactly ratio spatial derivative / gradient energy. Seek functional on vector profiles with nonnegative branch interactions only at star events.
U=inf(F+G),V=inf(F+H). Event Y=Z at y means competing functions G,H cross at y at lag c=U−V. Dijkstra applied
… [10692 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:08:40</summary>

````text
<current_time_reminder>It is 2026-12-13 19:08:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:08:47*

````text
exec
text((await tools.web__run({search_query:[{q:"2026 universal directed landscape convergence criterion random metric Brownian invariant KPZ fixed point first passage percolation two dimensional arxiv"},{q:"arxiv 2026 directed landscape Brownian invariance characterization spatial Markov KPZ universality Gabrielli Gu"},{q:"martingale coalescence Brownian convergence stationary Busemann functions KPZ nonintegrable 2026 conjecture"}],response_length:"medium"})))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

Characterization of the directed landscape from the KPZ fixed point (https://arxiv.org/abs/2412.13032)
citeturn196academia12 [wordlim: 200] Published: 2.0 years ago; Equivalently, we show that the directed landscape is the unique directed metric on $\mathbb R^2$ with independent increments and KPZ fixed point marginals. This gives a framework for proving convergence to the directed landscape given convergence to the KPZ fixed point. We apply this framework to prove convergence to the directed landscape for a range of models, some without exact solvability: asymmetric exclusion processes with potentially non-nearest neighbour interactions, exotic couplings of ASEP, the random walk and Brownian web distance, and directed polymer models.
--------------------------------------------------------------------------------
The directed landscape in half-space (https://arxiv.org/abs/2604.10020)
citeturn196academia13 [wordlim: 200] Published: 8 months ago; Date: Sat Apr 11 04:21:33 2026

We prove that two half-space models in the KPZ universality class, exponential last-passage percolation and a family of Poisson-avoiding metrics generalizing colored TASEP, converge to a common scaling limit. This scaling limit is the directed landscape in half-space, a random directed metric in the half-plane indexed by a parameter which determines the strength of the boundary interaction. As part of our analysis, we characterize the half-space directed landscape in terms of the half-space KPZ fixed point, and prove convergence of geodesics.
--------------------------------------------------------------------------------
The directed landscape in half-space (https://arxiv.science/abs/2604.10020)
citeturn196search0 [wordlim: 200] Published: 7 months ago; Crawled: 2 months ago; We prove that two half-space models in the KPZ universality class, exponential last-passage percolation and a family of Poisson-avoiding metrics generalizing colored TASEP, converge to a common scaling limit. This scaling limit is the directed landscape in half-space, a random directed metric in the half-plane indexed by a parameter which determines the strength of the boundary interaction. As part of our analysis, we characterize the half-space directed landscape in terms of the half-space KPZ fixed point, and prove convergence of geodesics. ...     2026-05-08
--------------------------------------------------------------------------------
The Annals of Probability (https://www.imstat.org/publications/aop/aop_54_2/aop_54_2.pdf#page=4)
citeturn196search14 [wordlim: 200] Published: 9 months ago; 2026, Vol. ... THE GEOMETRY OF COALESCING RANDOM WALKS, THE BROWNIAN WEB DISTANCE AND KPZ UNIVERSALITY ... Available at arXiv:2104.08210. ... Characterization of the directed landscape from the KPZ fixed point. ... *Markov Chains and Mixing Times. ... Scale invariance of the PNG droplet and the Airy process *J.
-----------------------------------------
… [21393 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:08:48</summary>

````text
<current_time_reminder>It is 2026-12-13 19:08:48 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:08:59</summary>

**Defining centered increments**

</details>

*Tool call — 2026-12-13 19:09:00*

````text
exec
await eval(load('k'))("ls -1 ../ | grep -E 'draft|final|review|audit|v3|planar|proof|combin|issue';ls ../book; cat ../response-check.md | head -65",1500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

growth-v3.inventory
growth-v3.sha256
growth-v3.tex
planar-v1.inventory
planar-v1.sha256
planar-v1.tex
planar-v2.inventory
planar-v2.sha256
planar-v2.tex
planar-v3.inventory
planar-v3.sha256
planar-v3.tex
review
BRIEF.md
NOTATION.md
SPINE.md
STYLE.md
assemble.py
audit
edit
freeze
layout
long
notes
out
run.sh
save
src
tests
tmp-prev
2026-12-13 05:59 response v1. Self review. This is a sufficient condition, not an unconditional conclusion. 
1. P0 and Pm recomputed at base p with N h(p) correction, δ=q-p and b=c+δ d. Pm must choose at b then charge at c. Terminal error in integral ≤2δ² d; signed difference cancels in tails by U_A translation, no integrability claim on random layer differences over infinite lag. Every mark integrated over bounded lag only.
2. Product coupling at z_i uses old past only. Imposing real price functions, no absence of atoms needed. Exact invariance at common lag shift checked.
3. Layer reshaping costs m L^1/64=o(n^1/12), all directions via N^.75=o(L) approximation on O(N) ball. Q_N(t_q)≤C√(N/n)Q from doubling and support window. Averaging multiples of L chosen to telescope exactly N→N+n.
4. Sign in spacing v Gaussian derivative from V0''=-Law(Δ); translation changes tested lag; smoothing existing price on that same gap stays throughout. κ−≤C n^-a0. Gaussian fourth error d²(ε Q)^−3, total divided Q ≤C n^β ε^-3 d/W, uses d/W≤n^−.01. Post-shortening gaps stay ≥s_*. Independent price drops OK conditional on all other noises. First common value has mean zero even with correlations.
5. Pressure estimate references Profiles 3.1, 4.1/4.2 (proof uses length gain n^ζ), 5.1 and Regularity 4.1. Positive coefficient via J(0,0)<0. One-sided dual differences ratio bounds same n and J, iterate final partial dyadic to get a uniform limit, Hölder via Lipschitz constants. At 0 use h even, at ±1 use g(t)=t g(1/t) for t>0.
6. Final PDF built 10 pages clean TeX; rendered pages 2 and 7 checked.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:09:00</summary>

````text
<current_time_reminder>It is 2026-12-13 19:09:00 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 19:09:08 UTC

I’ve rechecked the continuum step that turns the Brownian comparison into the joint landscape law. The most useful check now is upstream, where Planar exchanges two regions of the lattice. Both routes from the edge weights depend on that argument. I’ll check whether the exchange preserves the required quantities even when weights tie.

*Tool call — 2026-12-13 19:09:08*

````text
exec
await eval(load('ptx'))("3643,3794 5303,5612",13800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\subsection{Exact agreement after a change of exterior data}\label{i:match}

To compare prefixes we must let a rival use the same suffix even if it would carry a different label.

\begin{definition}\label{i:options}
An \emph{option} at~$o$ for class~$J$ is one of the following, ignoring labels and lag.
\begin{enumerate}
\item Use the ordinary layered walks.
\item Use a displacement of~$-d$ at cut~$i+1$.
\item Use the modified layer~$\widetilde K^{(i)}_z$ for any~$z\in J_o$ with or without a displacement of~$-d$ at cut~$i$.
\end{enumerate}
Here ordinary means with the original weights and no displacement. The displacements cost zero. Use~$A$ on actual walk pieces and prices~$D_0^J,H_m$ at the two ends.
\end{definition}

The walks to be tested at~$o$ will be all these options with priced cost
\begin{equation}\label{i:short}
 \text{value}\le M_J+4 b_L\,,\qquad J=A,B\,.
\end{equation}

We give a local criterion for two instances to have identical contributions. They have common~$n,t$ but may have different tilts, lengths, initial sets and prices. Denote the second instance by bars. Translate by~$\bar o-o$, identifying cut~$i+l$ with cut~$\bar i+l$ and cell~$J_o$ with~$J_{\bar o}$.

\begin{definition}[Matching conditions]\label{i:conditions}
Choose two cuts~$0<i_-<i<i+1<i_+\le m$ with corresponding cuts in the second instance. Choose the same nonempty finite windows of transition heights~$\mathcal W_-,\mathcal W_+$ on the corresponding cuts after translation. Specify a common region of ordinary vertices and edges in the intervening layers, keeping both copies of internal cuts. Require the following.
\begin{enumerate}
\item In both instances every walk in~\eqref{i:short} uses the windows at the two transitions and stays in the region between them. Include both ends of a displacement and use the final height if the later cut is terminal.
\item In the region the ordinary primary and secondary weights agree. For each~$z\in J_o$ the outputs of~\eqref{i:fill} agree on its edges of layer~$i$ for corresponding cutoffs. This includes the auxiliary weights used in vacancies.
\item On the windows, after identifying heights by translation,
\begin{equation}\label{i:windows}
 \bar D^{J}_{\bar i_-}=D^J_{i_-}+a_J\quad\text{on }\mathcal W_-\,,\qquad
 \bar H_{\bar i_+}=H_{i_+}+a_H\quad\text{on }\mathcal W_+\,.
\end{equation}
The secondary minima among the corresponding primary minimizers also differ by constants on these windows, one per class on the left and one common constant on the right.
\end{enumerate}
\end{definition}

The part of a walk between the cuts begins in the entrance copy at~$i_-$ and ends in the exit copy at~$i_+$. Record its two endpoints, its edges, its option and the heights immediately before and after each internal transition. The option fixes the displacement independently of any label. A constraint on such a part can thus be imposed before we decide which class supplies the prefix (Figure~\ref{fig
… [34001 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:09:08</summary>

````text
<current_time_reminder>It is 2026-12-13 19:09:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:09:12*

````text
exec
store("pcomp",`async(l,u,max=9000)=>await eval(load("k"))("sed -n '"+l+","+u+"p' ../../planar.tex | sed '/^\\\\\\\\begin{figure}/,/^\\\\\\\\end{figure}/d'",max)`);await eval(load('pcomp'))(4960,5302,9600)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Matching two exterior problems}\label{y:sec}

Cut an interval out of each of two samples. We want the exterior costs on its faces to agree up to additive constants. Section~\ref{v:sec} gives only approximate control. In an unchanged band next to each face, an intersection will turn this approximation into an identity. To choose the exchange we need the identity to survive a later replacement in the interior.

\subsection{The four assignments}

Fix~$o,\bar o$ as in~\eqref{i:sites} in two independent samples. The second may be the reference problem of Section~\ref{i:goal}. Label the samples~$1,2$. Their prices, tilts and end cuts need not agree. For~$r$ in~\eqref{m:radii} use~$u=(v_1-o_1)/r$ and~$y=P(v-o)/W_r$ in each sample, with~$\bar o$ replacing~$o$ in the second. Translation by~$\bar o-o$ identifies these coordinates, including the two copies of each cut. The required layers exist in both samples by the margins in~\eqref{i:sites}.
\emph{Use~$Q_r$ as cost unit throughout this section} unless physical units are explicit. This scales all primary costs and prices, including~$M_J,D^J,H,\Delta$. Thus~$\mathcal A=A/Q_r$ and the threshold in~\eqref{i:short} is~$M_J+4 b_L/Q_r$.

For large~$D$, $0<w_0<1/4$ and a small fixed dyadic number~$h=2^{-j}<1/16$, put
\begin{equation}\label{y:regions}
 \begin{split}
 \mathcal C_r&=\{|u|\le1,\ |y|\le D\}\,,\qquad
 \mathcal H_r=\{|u|\le h,\ |y|\le D\}\,,\\
 \mathcal W_\pm&=\{u=\pm h,\ |y|\le w_0\}\,.
 \end{split}
\end{equation}
Dyadic times are cuts for large~$n$. Round heights to nearest sites. Use edge midpoints for membership, including in the auxiliary field.

The \emph{assignment}~$(k,k')$, $k,k'\in\{1,2\}$, uses sample~$k$ with the weights in~$\mathcal C_r$ taken from sample~$k'$, including secondary and auxiliary weights. Call~$\mathcal H_r$ the hole. We allow replacements of both holes, called completions, before making assignments.

Call an assignment \emph{confined} if every walk in~\eqref{i:short} relative to its own ordinary minimum uses both windows~$\mathcal W_\pm$ and stays in~$|y|<D/2$ between them. Test both sides of any displacement. Exterior arrays \emph{match} if~\eqref{i:windows} holds in the two lexicographic coordinates separately, allowing constants for each class on~$\mathcal W_-$ and a common constant on~$\mathcal W_+$. In particular these arrays are independent of how the holes are filled.

For two confined assignments with matching arrays and identical holes, the matching conditions of Definition~\ref{i:conditions} hold. Take the two cuts at~$\pm h$ and the region between them in~$|y|<D/2$. Indeed, if the centers are~$(iL,jd),(\bar iL,\bar j d)$, the translated cutoff is~$\bar z=z+(\bar j-j)d$. The midpoint heights~$\theta_e$ of~\eqref{i:fill} increase by exactly the same amount, since time there is measured from the beginning of the layer. The same branch of that rule therefore applies. Both the tested midpoint and its upward tran
… [25837 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:09:12</summary>

````text
<current_time_reminder>It is 2026-12-13 19:09:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:09:17*

````text
exec
await eval(load('pcomp'))(4730,4959,6300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Prescribing a cost along a curve}\label{v:sec}

To obtain exact agreement in Proposition~\ref{i:equal}, we first bring paths with different exterior data close together. We will prescribe a crossing cost along each of two curves, offsetting the difference in prices of reaching them. Even for a two-point law we can approximate these costs accurately. We use just two strengths of change in each short interval, choosing the next one according to the actual minimum reached so far.

Take an interval of whole layers of length~$\alpha r$ for~$r$ in~\eqref{m:radii}, $\alpha=1$ or~$1/2$. Relative to a given point at its initial time use coordinates
\begin{equation}\label{v:coord}
 a=v_1/r\,,\qquad y=P(v)/W_r\,,\qquad
 \mathcal A(\pi)=A(\pi)/Q_r\,.
\end{equation}
Fix~$D\ge2$ and~$0<\delta_0<1$. Take one or two real functions~$f_l$ on~$[0,\alpha]$ with
\begin{equation}\label{v:curves}
 |f_l|\le D\,,\qquad \Lip(f_l)\le D\,,\qquad
 f_2-f_1\ge\delta_0\quad\text{in the two-curve case}\,.
\end{equation}
Round each end height to the nearest site, called an anchor. Given offsets~$\omega_l\in[-D,D]$, the target cost is~$-S+\omega_l$ with the same large deterministic~$S$.

Allow a fixed finite number of product environments agreeing in~$|y|\le D+1$ by edge midpoints. The common weights are independent of all remaining variables, which may be coupled arbitrarily across environments. The data~$f_l,\omega_l$ can use the full sample. Call any one or two functions satisfying~\eqref{v:curves}, together with offsets in~$[-D,D]$, admissible data. The anchors use the same rounding convention in all environments.

Fix~$H\ge D+1$ and~$0<\epsilon<\delta_0/20$. We seek a change in a union of boxes in the common region such that the following hold in all the environments.
\begin{enumerate}
\item[(P1)] For each~$l$ there is a walk through the interval between its anchors staying within~$\epsilon$ of~$f_l$, of scaled cost at most~$-S+\omega_l+\epsilon$.
\item[(P2)] Any walk within the interval that visits a box and has scaled cost at most~$-S+H$ has initial time at most~$\epsilon$, final time at least~$\alpha-\epsilon$ and for one index~$l$ satisfies
\begin{equation}\label{v:force}
 |y-f_l(a)|\le\epsilon\quad\text{at every visit}\,,\qquad
 \mathcal A(\pi)\ge -S+\omega_l-\epsilon\,.
\end{equation}
\end{enumerate}
A visit is to a vertex in its layer copy. Walks may start or stop in a box. Thus every segment visiting the boxes costs at least~$-S-D-\epsilon$ in scaled units. Other walks are unchanged.

\begin{proposition}\label{v:main}
Given~$\eta_{\rm in}>0$, there are a measurable input test of probability at least~$1-\eta_{\rm in}$, a number~$10H\le S\le C$ and a list of at most~$C$ random changes of the common weights on the interval. Each decreases weights weakly and has output density at most~$C$ relative to the joint input law. There is a measurable event~$E$ of inputs and fresh uniforms with the following properties.
\beg
… [13427 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:09:17</summary>

````text
<current_time_reminder>It is 2026-12-13 19:09:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:09:19*

````text
exec
await eval(load('pcomp'))(4281,4538,6800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Encounters at a fine cut}\label{o:sec}

We pass from boxes of width~$W_r$ to a single layer and a window of width~$W_L$. Two uses of Proposition~\ref{e:moment} will be needed. We first shift the boxes in time to make the tests independent at successive radii. Then we count inside a larger box, conditionally on its exterior.

Take the two problems of~\eqref{e:value} with deterministic prices, $N\le3 n^{1.01}$ a multiple of~$L$, and all the weights independent with law~$\nu$. Use~$\mathcal D=\mathcal D(\lambda_1,\lambda_2)$ of~\eqref{l:radii} and take
\begin{equation}\label{o:scale}
 0<\upsilon<\lambda_1/2\,,\qquad R_*=2 n^{1-\lambda_1+\upsilon}\,,\qquad
 P_n^*=(\log n)^{A_0}\,,\quad A_0\ge1\,.
\end{equation}
Consider fine locations~$o=(iL,jd)$ with integer~$i,j$, $|jd|\le n^3$ and time distance at least~$R_*$ from the two ends. We call such an~$o$ an \emph{encounter} if there are walks, one for each problem, with all the following properties.
\begin{enumerate}
\item They have slack at most~$P_n^* Q_L$ and share no ordinary edge up to the cut at~$o_1$.
\item Their sites at this cut have~$|P_o|\le P_n^* W_L$.
\item At each cut at time distance~$s\in[L,R_*]$ from~$o_1$, both have~$|P_o|\le P_n^* W_s$.
\end{enumerate}
Write~$\mathcal E$ for this set. The last condition replaces the control from a terminal tilt.

Fix an integer~$R_0\ge4$, $D_0\ge1$ and~$0<\eta_0<1/4$. For a location~$o$, $r\in\mathcal D$, consider all walks of a given problem with
\begin{equation}\label{o:walks}
 \text{slack at most }\sigma Q_r\,,\qquad
 |P_o|\le D_0 W_r\quad\text{in the layers with }|v_1-o_1|\le(R_0+4)r\,.
\end{equation}
Here~$\sigma>0$ is a fixed small number to be chosen. Say that~$r$ \emph{passes} at~$o$ if for each problem separately the following hold in~$[o_1-R_0r,o_1+R_0r]$.
\begin{enumerate}
\item At each cut in this interval the diameter of the heights of these walks is at most~$\eta_0 W_r$.
\item Every pair of these walks shares an ordinary edge in every subinterval of whole layers of length at least~$\eta_0 r$ in this interval.
\end{enumerate}
Disjoint prefixes belong to different problems. Each comparison here is within one problem.

\begin{theorem}\label{o:count}
Uniformly over the prices, for every fixed integer~$j\ge1$ and~$\epsilon>0$,
\begin{equation}\label{o:total}
 \E[|\mathcal E|^j]\le C_{j,\epsilon} n^\epsilon\,.
\end{equation}
Given any~$\delta>0$, there exist~$\sigma,c_1>0$ such that
\begin{equation}\label{o:many}
 \E\big[\#\{o\in\mathcal E:\text{more than }\delta|\mathcal D|\text{ radii fail at }o\}\big]
       \le C n^{-c_1}\,.
\end{equation}
\end{theorem}

In particular by Cauchy--Schwarz, for any event~$B$ of probability at most~$C n^{-b}$ with fixed~$b>0$,
\begin{equation}\label{o:rare}
 \E\left[|\mathcal E|\one_B\right]\le C_b n^{-b/4}\,.
\end{equation}

\subsection{Shifting the test boxes}

\begin{proof}[Proof of~\eqref{o:total}]
Take an arbitrarily small exponent~$\theta>0$ and use
… [18335 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:09:19</summary>

````text
<current_time_reminder>It is 2026-12-13 19:09:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:09:22*

````text
exec
await eval(load('pcomp'))(4063,4280,6000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{How many places can two paths approach?}\label{e:sec}

As the lag and layer in~\eqref{i:X} vary, we count places where \emph{some} nearly optimal pair can approach. A local change forces all such pairs to meet in a short strip while keeping the disjoint prefixes of one pair. This leaves only boundedly many possible strips.

For this section and the next take two layered problems of the form
\begin{equation}\label{e:value}
 U_J^*=\inf_{\pi:a\to b}\{f_J(a)+A(\pi)+g_J(b)\}\,,\qquad J=1,2\,.
\end{equation}
Prices at the two exterior faces are separate, real or~$+\infty$, with both infima finite almost surely. Measure slack from the respective infimum.

Let~$r\le N_*$ be a multiple of~$L$ with~$r/L$ large. Take a finite family~$\mathcal Z$ of sites~$z=(u,y)$ on cuts at least~$20r$ from either end. Require at most~$D_*$ per rectangle of sides~$r,W_r$ in coordinates~$(v_1,P(v))$. Put
\begin{equation}\label{e:box}
 \mathcal Q_z=\{v:u\le v_1\le u+r,\ |P_z(v)|\le4 W_r\}\,,\qquad
 P_z(v)=P(v-z)\,.
\end{equation}
Use just the indicated layers and edges with both endpoints in the box. A segment may start and end at arbitrary sites in the appropriate layer copies. Intersections below mean common ordinary edges.

Fix~$C_0\ge10$. Let~$E_z(C_0)$ require two walks, one for each problem, as follows.
\begin{enumerate}
\item They have slack at most~$C_0 Q_r$. They have no common ordinary edge before the cut at~$u-4r$.
\item In the layers of~$[u-20r,u+20r]$ both walks lie in~$|P_z|\le C_0 W_r$.
\item On either walk write~$a_J,b_J$ for its sites at cuts~$u-2r,u+2r$. The part between them has reduced cost at least~$-C_0 Q_r$. There are walks from~$a_J$ to every site~$v$ of~$\mathcal Q_z$ and from~$v$ to~$b_J$, each of reduced cost at most~$C_0 Q_r$ and staying in~$|P_z|\le C_0 W_r$.
\end{enumerate}

We may fix arbitrary nonnegative weights outside the union of the boxes, and prices given these outside data. Use independent weights of law~$\nu$ on the union of the boxes, requiring finiteness of the two infima under this law.

\begin{proposition}\label{e:moment}
For every integer~$j\ge1$ and~$\epsilon>0$ there are events~$G_z$, each using only the ordinary weights of~$\mathcal Q_z$, such that
\begin{equation}\label{e:mom}
 \PP(G_z)\ge1-\epsilon\,,\qquad
 \E\left[\left(\sum_{z\in\mathcal Z}\one_{E_z(C_0)\cap G_z}\right)^j\right]\le C\,.
\end{equation}
The tests can be specified without using the prices, the choice of other boxes or the fixed data. The bound and the lower thresholds for~$n,r/L$ depend only on~$C_0,D_*,j,\epsilon$ and the law.
\end{proposition}

\subsection{Decreasing weights in a finite set}

We use the coupling of Section~\ref{q:test} several times. It will be important to keep the original input, try several changes on it and test each output. We give the construction in this form.

\begin{lemma}\label{e:sampler}
Let~$G$ be a decreasing event of positive probability on a finite set of edges. There i
… [12826 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:09:22</summary>

````text
<current_time_reminder>It is 2026-12-13 19:09:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:09:27*

````text
exec
await eval(load('pcomp'))(4539,4729,5600)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\section{Where a layer contributes}\label{m:sec}

Both the cost change and the first common cut in Section~\ref{i:sec} are supported on encounters. To prove this we locate the cutoff when moving the displacement changes the minimum.

Use primes for units at~$t'=t_q$, and recall~\eqref{h:tilts}. We will repeatedly use
\begin{equation}\label{m:units}
 Q_L/Q\le C n^{-1/200}\,,\qquad d/W\le C n^{-1/100}\,,\qquad
 c n^{\zeta_*/10}Q\le Q_N'\le C n^{\zeta_*/2}Q\,,
\end{equation}
by~\eqref{w:growth} at both slopes. In particular~$|\delta|d\le C Q_L$ for~$\delta=q-p$.

\subsection{Repair in one layer}

Use Definition~\ref{i:options} at any layer~$i$, extending cutoffs to~$|z|\le n^3$ and both infinities. There are polynomially many choices of layer, cutoff and displacement. We first impose bounds on this entire list without consulting any labels.

\begin{lemma}\label{m:optional}
On an event of overwhelming probability each option minimum differs from~$M_J$ by at most~$\mathcal L_n Q_L$ and at every lag
\begin{equation}\label{m:uniform}
 |V_i^\pm(b)-V(b)|\le \mathcal L_n Q_L\,.
\end{equation}
For fixed~$B_1$, optional walks of value at most~$M_J+(\log n)^{B_1}Q_L$ have heights in~$[-n^2,n^2]$ and transverse motion at most~$\mathcal L_n W_L$ in layer~$i$. Replacing this layer and removing the displacement gives ordinary walks of slack at most~$\mathcal L_n Q_L$, preserving heights before any displacement at~$i$ and after any displacement at~$i+1$.
\end{lemma}

\begin{proof}
\step{The list of fields}
For a fixed choice, use~\eqref{i:fill} first, and undo the displacement by translating every subsequent layer up by~$d$, including the modified layer if the displacement precedes it. These are distinct coordinates of independent fields. After translation the problem has the ordinary law up to an additive terminal correction bounded by~$|\delta|d$. This also covers a displacement at the final cut. By Proposition~\ref{l:whole} with~$s_0=L$, in every field on the list the height and motion bounds hold relative to its own minimum, for any fixed polylogarithmic slack in units of~$Q_L$. Indeed the slack for the walk's own start is no larger. The probability assertion follows by a polynomial union, including over the starting sites.

In all these fields, for pairs across one layer of heights bounded by~$2n^2$ and transverse displacement at most~$\mathcal L_n W_L$, the minimum has absolute reduced cost at most~$\mathcal L_n' Q_L$ by~\eqref{l:sub} and~\eqref{g:upper}. Thus we can replace the layer of an ordinary minimizer by a crossing for a prescribed option, moving one endpoint by at most~$d$. The same replacement from an option minimizer gives an ordinary crossing. This proves the minimum comparison. Reapply the motion bounds with the enlarged tolerance to get the repair assertion.

\step{Putting the labels back}

For the lower bound in~\eqref{m:uniform} drop label constraints. For the upper bound in~\eqref{i:minus} use 
… [14540 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:09:27</summary>

````text
<current_time_reminder>It is 2026-12-13 19:09:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:09:31*

````text
exec
await eval(load('pcomp'))(3795,4062,7600)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Geometry on many nested intervals}\label{l:sec}

An estimate with small failure probability at any fixed site may fail at a site chosen by the paths. Instead we will obtain bounds with a fixed constant at most radii, simultaneously at every site. We first test independent intervals on either side of a cut, then join them, allowing larger errors very close to the cut and far from it.

\subsection{One interval of layers}

Extend past the end cuts by independent layers as needed. Fix~$|t|\le5/4$ and a line of slope~$t$ through~$o$. Recall that~$K(l,w)=l e_t(w/l)$, $Y(x)=P(x-o)$ and
\begin{equation*}
 H^{(l)}(x,y)=2+(|Y(x)|+|Y(y)|)/W_l\,.
\end{equation*}
Write~$S(x,y)$ for the minimum reduced cost between cuts. On an interval~$I$ of whole layers of total length~$h_I\le2N_*$ use three estimates for small fixed~$\epsilon>0$.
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
 E=C_\epsilon\left(Z_I+\log(2+h_I/l)+\log H^{(l)}(x,y)\right)^{C_\epsilon} Q_l
\end{equation}
with a variable~$Z_I=Z_I(o,t)\ge1$ measurable using only the ordinary weights in~$I$. Its stretched exponential tail bound is uniform in~$o,t$ and~$I$.
\end{lemma}

\begin{proof}
First test on time intervals of length at most~$8s$, $L\le s\le2N_*$. For~\eqref{l:lin} use units at~$s$ for all walks therein. Apply~\eqref{d:amp} to their projections from cells of sides~$s,W_s$ at parameter~$z+C_1\log(2+|i|)$ for transverse index~$i$. Sum over cells. For~\eqref{l:shape}--\eqref{l:up} take~$s\le l\le4s$ and apply the free bounds of Lemma~\ref{g:cost}. Use a free extension only to bound probabilities.

For the layered upper bound we have per pair
\begin{equation}\label{l:price}
 \PP\big(S(x,y)+\ell_t(y-x)-T(x,y)>v Q_s\big)
       \le C\exp(-c(n+v)^\omega)\qquad(v\ge1)\,.
\end{equation}
For~$v\le n$ use~\eqref{h:pinned}, valid up to~$16N_*$ with error~$O(n^{1/12})=o(Q_L)$. For~$v>n$ prescribe a walk of length~$O(s)$ along the chord rounded at the cuts and use~$n Q_L\gg N_*$. Test at~$v=C(z+\log(2+|i|))^C$ and sum over polynomially many pairs per initial cell and all~$i$.

Thus at scale~$s$ the error is~$C_\epsilon(z+\log H^{(s)})^{C_\epsilon} Q_s$ outside probability~$C_\epsilon \exp(-c_\epsilon z^\omega)$. For~$s=2^j L$ cover~$I$ by intervals of ste
… [18339 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:09:31</summary>

````text
<current_time_reminder>It is 2026-12-13 19:09:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:09:35*

````text
exec
await eval(load('ptx'))("2379,2429 2851,2961 3011,3034",3930)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

One can take~$\beta_-\ge1/10$.
\end{corollary}

\begin{proof}
For the lower bound in~\eqref{d:both} integrate over the inner half on the given side. By Theorem~\ref{d:doubling} the mass there is at least a constant times the mass of the full interval. When the radius is doubled, the latter mass increases by a factor bounded above and bounded away from one. Iteration proves~\eqref{d:power}. By~\eqref{w:growth}, $u_s\le u_r$ for~$s\ge r$. Apply~\eqref{d:power} to
\begin{equation*}
 \frac{\dd_t(u_r)}{\dd_t(u_s)}=\frac{sQ_r}{rQ_s}\,,
 \qquad \frac{u_r}{u_s}=\frac{s Q_r^2}{r Q_s^2}\,.
\end{equation*}
For sufficiently large~$r$, this gives~\eqref{d:ratio} with exponents~$(\alpha_\pm-1)/(2\alpha_\pm-1)$. Use~\eqref{w:growth} also for the stated lower exponent and enlarge constants for bounded smaller lengths.
\end{proof}

\subsection{A bound for all walks from a cell}\label{d:all}

Write~$z_\pm=\max\{\pm z,0\}$.

\begin{proposition}\label{d:allwalk}
Fix~$m\ge1$ and a rectangle of side lengths~$m,W_m$ in coordinates~$(v_1,P(v))$. For each~$v\ge1$, outside probability~$C\exp(-c v)$ every walk starting in that rectangle, with displacement~$z$, satisfies
\begin{equation}\label{d:amp}
 A(\pi)\ge c\,\frac{|P(z)|}{Q_m}
       +c\,\frac{(z_1)_-}{m}Q_m-C\left(v+\frac{(z_1)_+}{m}\right)Q_m\,.
\end{equation}
One can instead prescribe the rectangle containing the final point, with the same forward displacement in the estimate.
\end{proposition}

\begin{proof}
We first treat large integral~$m$. Use coordinates~$(r,x)=(z_1/m,P(z)/W_m)$ for displacements and divide reduced costs by~$Q_m$. The reduced norm for~$r>0$ in these units is
\begin{equation}\label{d:price}
 \frac{mr}{Q_m}e_t(xu_m/r)\,.
\end{equation}
It is bounded by~$2r$ for~$|x|\le r$ by convexity and~\eqref{d:units}. For~$1\le r\le 10$, $|x|\ge10$, $|x|u_m/r\le u_0$, it is at least~$c|x|^{\alpha_-}$ by~\eqref{d:both}--\eqref{d:power}.

\step{One piece}
Fix~$D$ large and~$a=D^{4/5}$. Partition the scaled plane into squares of small fixed side. From a given square all reduced free costs for~$|r|\le1$, $|x|\le D+1$ are at least~$-a/2$, and at least~$20a$ if~$|x|\ge D$ or~$r=-1$. This holds outside probability~$C\exp(-cD^\omega)$, $\omega>0$, for large~$m$ depending on~$D$.

Indeed cover the second points by~$O(D)$ squares. Extend at both ends by two units using Lemma~\ref{w:caps} at length~$2m$, allowing~$O(1)$ for changing to the tangent by~\eqref{w:bounds}. Anchor displacements are~$(r+4+O(1),x+O(1))$ with time between two and six. By~\eqref{w:pair} at parameter~$D^{1/10}$ we lose at most~$C D^{1/5}(1+\sqrt D)=o(a)$ from the anchor norm, outside probability~$C\exp(-D^{1/10})$ per pair. For~$m$ large the reduced norm is nonnegative, at least~$c D^{\alpha_-}$ if~$|x|\ge D$. For~$r=-1$ nonnegativity of weights gives~$(mg(t)-C(D+1)W_m)/Q_m\to\infty$.

\step{Stopping}
Erase loops. From each cut stop when~$|r|=1$, $|x|\ge D$, the reduced cost reaches or falls below~$
… [11895 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:09:35</summary>

````text
<current_time_reminder>It is 2026-12-13 19:09:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:09:38*

````text
exec
await eval(load('pcomp'))(3035,3054);await eval(load("k"))(`grep -n 'variation\\|k:typ\\|a:ind\\|P(.*o' ../../planar.tex|head -36`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\begin{proof}[Proof of Proposition~\ref{a:twin}]
By Lemma~\ref{a:decouple} for pairs satisfying~\eqref{a:close}, work in independent fields, dropping disjointness. Cut both paths at first hits as in Lemma~\ref{k:variation}, $l=\lfloor n/m\rfloor$, $l_j\in\{l,l+1\}$. Outside probability~$C\exp(-c m)$ their arrays in units~$W_l$ satisfy~\eqref{k:var}. The first has at most~$\exp(C_3 m)$ possibilities by summing the exponential of minus total variation and using polynomially many starts. On at least~$9m/10$ indices,
\begin{equation}\label{a:good}
 |h_j^1-h_{j-1}^1|\le 10 B_0\,.
\end{equation}
Take both crossings from last left visit before first right hit, to that hit. All four endpoints lie in windows of fixed parameter~$D_0$ at length~$l_j$ about~$P=h_{j-1}^1 W_l$, by~\eqref{a:close} including repeated visits and~$m^{-2}W\le2W_l/m$. Middle visits are within~$2W_l/m$ too.

In each full strip every crossing from the allowed initial window costs at least~$-C m^\gamma Q$ after reduction, outside probability~$C\exp(-c m^\gamma)$ by Corollary~\ref{d:many} and covering. Replacing all chosen short pieces simultaneously by optimal ones leaves a walk in this strip. Thus their slacks sum to at most~$C' m^\gamma Q$ on either path. For large~$C_4$ at least~$m/2$ indices satisfying~\eqref{a:good} have both slacks at most
\begin{equation*}
 C_4 m^{\gamma-1} Q\le C_5 m^{\gamma-1/2} Q_{l_j}\,.
\end{equation*}

For fixed first array these indices require the event in Corollary~\ref{a:ind} at~$D_0$, $\lambda=C_5 m^{\gamma-1/2}$ and~$r=2/m$. Its probability is bounded by~$p_m\to0$ uniformly since~$n\ge C m^2$. The events use only short strips at their indices, hence are independent before any paths are chosen. The bound is~$\exp(C_3 m)2^m p_m^{m/2}\le \exp(-m)$ besides the earlier exceptions.
\end{proof}

\begin{proof}[Completion of Theorem~\ref{a:main}]
Let~$\theta=\epsilon+n^{-1}$ be small and~$m\asymp\theta^{-\kappa}$ for small fixed~$\kappa>0$. Extract crossings of the band from~$\lceil un\rceil$ to~$\lfloor vn\rfloor$ of length~$s\asymp n$, so~$s\ge C m^2$. Except with probability~$C\exp(-c m^c)$ their reduced costs are at most~$m^\gamma Q_s$ and endpoint offsets at most~$m^\gamma W_s$ by~\eqref{g:compact} at a pair minimizing~$f$ and Lemma~\ref{a:control} with~$H$ a small multiple of~$m^\gamma$. Apply~\eqref{a:diam} on this interval. Outside probability~$C\theta^{c_1}$ it gives~\eqref{a:close} since~$C\theta^{c_1}W_n\le m^{-2} W_s$ for small~$\kappa$. Proposition~\ref{a:twin} excludes an edge-disjoint pair.
\end{proof}

\contentsgroup{From the response formula to curvature}

Warning: truncated output (original token count: 2355)
Total output lines: 36

257: $P(v),p$ & Transverse coordinate~$v_2-tv_1$ and slope~$g'(t)$ & \eqref{d:tangent}\\
276: \PP(\exists\text{ path }\pi\text{ from }0,\ \#\pi\ge r,\ T(\pi)\le c r)\le C\exp(-cr)\,.
434:Indeed, from any one start, routes within~$3h$ of optimal for that start stay w
… [8955 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:09:38</summary>

````text
<current_time_reminder>It is 2026-12-13 19:09:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:09:42*

````text
exec
await eval(load("pcomp"))(2960,3010,1600);await eval(load("k"))(`cat ../ties-check.md|head -18;ls ../book/audit | head -55`,780)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\subsection{All endpoint pairs at once}\label{a:all}

In a strip let~$\mathcal Y_n(D,\lambda)$ be all heights visited in column~$\lfloor n/2\rfloor$ by paths with endpoints in~$|P|\le D W$ on the faces and slack at most~$\lambda Q$ \emph{for their own endpoints}.

\begin{lemma}\label{a:net}
For every~$\delta>0$ there is an integer~$K_0=K_0(D,\delta)$ such that for every~$r>0$, all sufficiently large~$n$ and sufficiently small~$\lambda\ge0$, with probability at least~$1-\delta$, the set~$\mathcal Y_n(D,\lambda)$ is covered by~$K_0$ intervals of length~$r W$.
\end{lemma}


\begin{proof}
Use early and late bands with columns nearest~$n/8,n/5$ and~$4n/5,7n/8$. Take the early crossing as above. For the late crossing go from the last visit to its left column to the next visit to its right column. All middle visits lie between these crossings.

By~\eqref{g:compact} and Lemma~\ref{a:control}, outside probability~$\delta/4$ every path considered for~$\lambda\le1$ stays within~$|P|\le C_*W$ with all subpaths of reduced cost at most~$C_* Q$, $C_*$ depending on~$D,\delta$. On these finite bands of lengths comparable to~$n$ use Corollary~\ref{k:mass}, adjusting constants by~\eqref{w:growth}. Choose minimum covers~$a,b$ measurably using only the respective band weights. Outside another~$\delta/4$ the product mass is at most an integer~$K=K(D,\delta)$.

For each pair~$x,y$ in the two bands apply Lemma~\ref{a:separate} to the problem between them in the original strip, with~$1/2$ interior to~$J$. Subpaths considered have slack at most~$\lambda Q$ by substitution and satisfy~\eqref{a:basic} for~$H\ge C_*$. The common control event fails with probability below~$\delta/4$ for large~$H$. Call a pair exceptional if its diameter bound fails on this event. Given~$\mathcal G$ the expected~$a\otimes b$ mass of exceptional pairs is at most~$K H^{-d_1}$ when the product mass is at most~$K$, since the covers are~$\mathcal G$-measurable. Take~$2K H^{-d_1}<\delta/4$, $2/H<r$, then~$n$ large and~$\lambda$ small. Off the stated exceptions the exceptional mass is below~$1/2$.

Use the argument of Lemma~\ref{k:pairs} with an exceptional set of pairs. Take representatives at a maximal set of middle heights separated by more than~$W/H$. The product of the two pieces of each path has mass at least one. Any pair common to two products is exceptional as in Figure~\ref{fig:pairs}. The remainders are disjoint with mass at least~$1/2$ each. Thus~$2K$ intervals suffice.
\end{proof}

\begin{corollary}\label{a:ind}
Take the sets~$\mathcal Y_n^1,\mathcal Y_n^2$ in two independent strips of the same length and with the same parameters~$D,\lambda$. For every fixed~$D$ the probability of finding two heights, one from each, within~$r W$ of one another tends to zero as~$n\to\infty$ and~$\lambda,r\to0$, uniformly in the direction and the common reference line.
\end{corollary}

\begin{proof}
The chance of hitting any specified interval of length~$3rW$
… [3926 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:09:42</summary>

````text
<current_time_reminder>It is 2026-12-13 19:09:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:09:47*

````text
exec
await eval(load('k'))(`grep -nE '\\b(path is|simple (walk|path)|repeat|self-avoiding)' ../../planar.tex | head -8;sed -n '2790,2823p' ../../planar.tex`,1750)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

274:A path is simple. A walk can repeat edges and pays for each traversal. Write~$\#\pi,T(\pi)$ for length and cost. By Kesten's length bound~\cite[Proposition~5.8]{K86},
348:For consistent choices minimize lexicographically, using a fresh independent field of uniform~$[1,2]$ secondary weights. Cycles cost strictly positive secondary weight and distinct simple paths with a common start have different edge sets. Thus the choice is almost surely unique and consistent on subpaths. With a fixed terminal price paths continue together once they meet. Prices are primary unless specified otherwise.
522:Send each weight to its translate by~$\sigma e_2$ for type~$1$ and to its own edge for type~$2$. Discard it if the destination is occupied. Fill unused destinations independently. Equivalently, presample independent destination weights and read the requested value as the old weight, using a fresh independent one on repeated requests. This gives the old product law by predictability, and unused values stay independent of the exploration. Finite histories suffice since each destination has at most two preimages.
1012:With fewer than~$M k$ full pieces sum the first bound, choosing~$\theta$ so the deterministic loss is below~$c_0/2$. A lower deviation requires deficits totaling at least~$c_0/2$. Joint thresholds along the path imply disjoint occurrence of paths between the specified cells with those deficits, so~\eqref{u:sum} applies even to repeated cells.
1396:Theorem~\ref{c:main} gives the first hypothesis. With~$m$ growing, Sections~\ref{s:separate}--\ref{f:flat} yield the weak bound~\eqref{f:initial}. This suffices for Proposition~\ref{f:allC}, which gives~$(\cts_a)$ for every~$a$. We then repeat the argument with constant~$m$. Unless specified, the estimates hold for either choice.
1571:To make two paths meet, give them a common preferred terminal height~$a$, the \emph{pin}. The penalty will be weak enough to move the pin and strong enough that an optimal terminal vertex for one path is nearly optimal for the other.
2214:By repeating the cheap crossing we can make a whole cell of endpoints favorable. The variance test of Section~\ref{u:smooth}, with cells in place of edges, will then force growth at least as~$k^{1/2-\rho}$ in~\eqref{q:interval}.
2369:The left side is at least~$(a u/2)\varsigma([t-au/2,t])$ and the right at most~$C u\varsigma([t,t+u])$. Move the common endpoint left by~$au/2$ and repeat. Each right interval is covered by the preceding two, so~$\lceil2/a\rceil$ steps cover~$[t-u,t]$ at bounded cost. Reflect for the reverse. For lengths bounded below use compactness, since~$\varsigma$ has no atoms and charges every open interval.

For one path we will use a second counting argument which allows an initial interval wider than~$W_s$. Let~$m$ be a large integer with~$l=\lfloor s/m\rfloor\ge2$. Here we allow any prescribed integer lengths~$s/(2m)\le l_j\le2s/m$ with sum~$s$, using the correspondin
… [2164 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:09:47</summary>

````text
<current_time_reminder>It is 2026-12-13 19:09:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:09:55*

````text
exec
await eval(load('k'))(`cat src/10.tex; tail -10 status.md | cut -c1-320;curl --max-time 7 -sSf https://mempool.space/api/blocks/tip/height;echo`,2950)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 2999)
Total output lines: 112

\section{Profiles, paths and directions}\label{sec:consequences}

We finish with three consequences of the joint convergence. Throughout this section we assume the lattice hypotheses of Theorem~\ref{th:lattice} and use the coordinates~\eqref{eq:coord}.

\subsection{Evolution from a profile}

Let~$f$ be continuous with~$f(x)\le C(1+|x|)$. Assign to the site~$(0,i)$ reward~$f(i/(a n^{2/3}))$ in rescaled units. At lattice destinations take the maximum reward including the trip,
\begin{equation}\label{eq:latticeprofile}
 H^{(n)}_t(y)=\sup_{i\in\Z}\left\{f\left(\frac{i}{a n^{2/3}}\right)
       +K^{(n)}\left(\frac{i}{a n^{2/3}},0;y,t\right)\right\}\,,
\end{equation}
and interpolate as before.

\begin{corollary}\label{cor:profiles}
Jointly with~\eqref{eq:main}, the fields~$H^{(n)}$ for any finite list of such profiles converge locally uniformly in law on~$\R\times(0,\infty)$ to~\eqref{eq:KPZ} with~$s=0$.
\end{corollary}

\begin{proof}
On a compact set of destinations with time bounded by~$T$ take~$t$ in~\eqref{eq:linearwalk} greater than~$T$. Cover the destinations with finitely many end windows. Taking~$k$ large makes the negative linear coefficient of~$|x-y|$ greater in magnitude than~$C+1$ and the exceptional probability arbitrarily small. For fixed~$k$ the bound holds for all large~$n$. A competing value from~$i=0$ is bounded below in probability uniformly on the compact set by~\eqref{eq:main}. Thus the maximizing starts are tight uniformly there. For each sufficiently large~$n$ finiteness follows also by letting the tail parameter in~\eqref{eq:walk} increase at fixed scale. On compact sets of starts convergence follows from~\eqref{eq:main}, continuity and the vanishing mesh. The landscape supremum localizes by its parabolic bound, which completes the proof.
\end{proof}

\subsection{The paths of almost optimal trips}

Let~$u_n,v_n$ be deterministic sites tending in scaled coordinates to~$(x,s),(y,t)$ with~$s<t$. Given~$\eps_n\downarrow0$, include every walk~$\pi$ from~$u_n$ to~$v_n$ with
\begin{equation}\label{eq:neargeo}
 T(\pi)\le T(u_n,v_n)+\eps_n b n^{1/3}\,.
\end{equation}
Let~$G_n$ be the union of their scaled vertex sets. This is almost surely a finite set. Indeed for any fixed start the point estimate and positivity of the time constant give a linear lower bound on the cost to every sufficiently distant site, by summability. Edge weights are nonnegative.

\begin{corollary}\label{cor:path}
Jointly with~\eqref{eq:main}, $G_n$ converges in law in Hausdorff distance to the graph of the directed landscape geodesic from~$(x,s)$ to~$(y,t)$. This holds jointly for finitely many deterministic pairs. For any measurable selection of the walks in~\eqref{eq:neargeo}, the transverse coordinates at first hits of successive columns, linearly interpolated and with time rescaled affinely to~$[s,t]$, converge in law in the uniform to
… [8933 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:09:55</summary>

````text
<current_time_reminder>It is 2026-12-13 19:09:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:10:02*

````text
exec
text(ALL_TOOLS.filter(t=>t.name.includes("goals")||t.name.includes("up_next")));await eval(load("k"))(`grep -nE '^\\\\(section|subsection|begin\\{(maintheorem|thm|prop|theorem|proposition|lemma|corollary)\\})' ../../planar.tex|head -124`,2600)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

[{"name":"goals__create_goal","description":"Create a goal only when explicitly requested by the user or system/developer instructions; do not infer goals from ordinary tasks.\nSet token_budget only when an explicit token budget is requested. Fails if an unfinished goal exists; use update_goal only for status.\n\nTools in the goals namespace.\n\nexec tool declaration:\n```ts\ndeclare const tools: { goals__create_goal(args: {\n  // Required. The concrete objective to start pursuing. This starts a new active goal when no goal exists or replaces the current goal when it is complete.\n  objective: string;\n  // Positive token budget for the new goal. Omit unless explicitly requested.\n  token_budget?: number;\n}): Promise<unknown>; };\n```"},{"name":"goals__get_goal","description":"Get the current goal for this thread, including status, budgets, token and elapsed-time usage, and remaining token budget.\n\nTools in the goals namespace.\n\nexec tool declaration:\n```ts\ndeclare const tools: { goals__get_goal(args: {}): Promise<unknown>; };\n```"},{"name":"goals__update_goal","description":"Update the existing goal.\nSet status to `paused` only at the user's explicit request to pause this goal, never on your own initiative. Ask if unclear; a later resume revokes that request. Report the returned status and stop goal work. Budget limits take precedence over pausing.\nSet status to `complete` only when the objective has actually been achieved and no required work remains.\nSet status to `blocked` only when the same blocking condition has repeated for at least three consecutive goal turns, counting the original/user-triggered turn and any automatic continuations, and the agent cannot make meaningful progress without user input or an external-state change.\nIf the user resumes a goal that was previously marked `blocked`, treat the resumed run as a fresh blocked audit. If the same blocking condition then repeats for at least three consecutive resumed goal turns, set status to `blocked` again.\nOnce the blocked threshold is satisfied, do not keep reporting that you are still blocked while leaving the goal active; set status to `blocked`.\nDo not use `blocked` merely because the work is hard, slow, uncertain, incomplete, or would benefit from clarification.\nDo not mark a goal complete merely because its budget is nearly exhausted or because you are stopping work.\nYou cannot use this tool to resume, budget-limit, or usage-limit a goal; those status changes are controlled by the user or system.\nWhen marking a budgeted goal achieved with status `complete`, report the final token usage from the tool result to the user.\n\nTools in the goals namespace.\n\nexec tool declaration:\n```ts\ndeclare const tools: { goals__update_goal(args: {\n  // Required. `paused` requires an explicit user request. Set to `complete` only when the objective is achieved and no required work remains. Set to `blocked` only after the same bl
… [6340 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:10:02</summary>

````text
<current_time_reminder>It is 2026-12-13 19:10:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:10:08*

````text
exec
await eval(load("k"))(`for tx in 4e91b6b76dad228f6dd33350579992b9aae47270a6067dd61c3e36e860a2fba5 4421eaa42ee17690c22b9eff56be9463507f23e5bd31ce64c20cc4ee56a4b42c 33ecc75b8ff11b516ad7fa1c4c0e3831f2e76d8cc4f7a3dc347d1787fdd3b5c6; do curl --max-time 7 -sSf https://mempool.space/api/tx/$tx/status;echo;done;tail -9 ../stamps.md`,1000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

{"confirmed":true,"block_height":980013,"block_hash":"00000000000000000000e6f0de5db6fa28e3754487bc9a1c544b83ed0c976c38","block_time":1797187670}
{"confirmed":true,"block_height":980013,"block_hash":"00000000000000000000e6f0de5db6fa28e3754487bc9a1c544b83ed0c976c38","block_time":1797187670}
{"confirmed":true,"block_height":980012,"block_hash":"000000000000000000015f6a7d81808b843507bdb623c040af2caa16876be5c7","block_time":1797187469}
15:03 UTC guide links 47 matched comments to v1 & v3 with v3 pages derived via SyncTeX, 285a084cac6f72afb3729f3ccf2470a71b824376 pushed and verified. Both v3 PDFs byte-reproduced in clean directories from origin/main TeX with SOURCE_DATE_EPOCH set (1797173549 planar, 1797173302 growth), pdflatex 1.40.22 latexmk 4.76. README generator includes tested commands. checks/book/tests/check_local_logic.py tests only a finite model of first-success swaps and comparison thresholds. B22, B23, B24 await BTC calendar upgrade.
15:12:19 UTC B22 planar-v2 verified at Bitcoin height 979989 (14:39:29 UTC), 3/3 confirmed. Commit 46581aadfb3be4c6383392511ba2273d18c08e04 on main with reproducibility instructions. Both B23 and B24 share pending calendars Alice and Bob transactions at height 979994 (15:09:07 UTC), check both after tip 979999.
16:17:10 UTC B23 and B24 confirmed Bitcoin block 979994 at 15:09:07 UTC 000000000000000000001318a8f0cb1a6f47151f0331bd5a650010067ef80947. 55/55 direct proof pairs, 24 manifests, receipts replayed. 5c90f3b568a73f2a0198ccf8a27bdd258f16f196 confirmed origin/main. All 55 complete.
17:51:42 UTC Landscape v1 (28 pp) frozen at checks/limit/freeze/v1, SHA-256 fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c and reproducible with SOURCE_DATE_EPOCH=1797184258. Batch B25 timestamps/20261213T175129Z-landscape-v1 submitted 17:51:29 UTC. All three blinded receipts accepted by four calendars, Bitcoin pending.
17:53:25 UTC Landscape v1 sent to private research/archive/20261213T175129Z and checked on origin/main e701b9e14e01ffcdac1e060c23ffa77e3d7e8c7f with research/LANDSCAPE.md and checks/landscape_normalizations.py. Receipt confirmation is pending.
18:23:32 UTC Boundary v1 (13 pp) frozen at checks/limit/alt/freeze/v1. PDF SHA-256 0b2ec5b70d759f3c0852a91183dd76d145c2ea7187c43bc20bc3e1deae703931 and TeX 60e2c4f1db83ce2aaf7c58b4e3b2987dc3f8cce20fddc0857c538097442044fb rebuilt byte for byte with SOURCE_DATE_EPOCH=1797186187. Submitted blind commitments at 18:23:31 UTC in batch B26, four calendar receipts per file. B25 still waiting on confirmations.
18:24:32 UTC B26 Boundary v1 push 1303ad2a78958fbd5d7277f39af3f7e06e708dc6 with checks/boundary_order.py and LANDSCAPE.md. Verified 57 files pairs. B25/B26 pending Bitcoin receipts.
18:46:12 UTC B25 Landscape v1 3/3 confirmed and checked Bitcoin blocks 980006 17:58:02 UTC (00000000000000000000ce6b319a841b0c6c6708173f5115312f760eb935d737) and 980007 18:02:57 UTC, height 980012. Commit 8ca14d868f580207584b3a303e5854d
… [651 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:10:08</summary>

````text
<current_time_reminder>It is 2026-12-13 19:10:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:10:42*

````text
exec
await eval(load('kf'))('dependency-review.md', `# Personal checks on the route from the lattice to the directed landscape

Frozen SHA-256 for Planar v3 is 6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584b9e3b9dc49da5d (PDF). This log is for self-review only. No independent review is represented.

## Planar 21, 24–31

* 24. A fixed primary law with atoms poses two separate problems. Erasing primary cycles never raises their price and strictly reduces the secondary price. After erasure the orientation in each layer determines the path from its unoriented edge set. All possible distinct sets have distinct sums on one probability-one event. The label test is a separate primary comparison with at most countably many bad lags. Both tests are needed. In a transfer the unchosen class must be able to use the same displaced path. In 3728–3764 this is guaranteed by testing both classes on both options, so every rival that could change eligibility transfers back. The two sides of the displacement have the same continuation cost relative to this fixed choice of option. The slack threshold $4b_L$ covers $b_L+|v|$.
* 25. For the summation of shell estimates, two partial intervals plus two geometric sequences suffice. A nontrivial backtrack repeats no earlier whole layer. The linear displacement estimate uses the sum of absolute jumps and absorbs the logarithm of this sum. The second difference comparison consumes a small fraction of the deterministic shape. Endpoint continuity only needs a fixed multiple of the radius in this step.
* 21 and 27. In the cylinder the near alternatives are selected before making the downward change. A different record of each first hit is unnecessary because the common control test bounds all visits. After erasure, any original two walks lacking a shared edge still lack one, and their heights on the cuts are unchanged. During projection at a failing large radius the smaller cylinder retains a violation on at least one exterior side. The exterior prices can be lowered only as far as the global optimum. Conditional second moments use the product on the union of the smaller test boxes, all contained in the larger cylinder. The sum over children is bounded with a constant independent of the spacing between scales.
* 26. The strict lower threshold for two disjoint segments is available at a deterministic value by subdividing a fixed range of log probabilities. This avoids any assumption that the distribution function has no jumps. Bounds on the costs of excursions out of the enlarged tube use upper connections and lower bounds before the changes. The paths used in the moment induction for other sites stay feasible after prices are lowered, and their total possible gain is bounded by the decrease in the infimum plus slack. The tests for sites with disjoint boxes are unchanged.
* 28. A cheaper walk in the original layer transports with its prefix label. In the reverse direction, if the optimal prefix has changed label at the translated endpoint, the other backtracked path is still close at the earlier cut, by the continuation bound. The two sides of (28.4) force disjoint prefixes by the common-price exchange. At late times one uses a moment estimate, not the much larger number of possible layers, except in the shortest terminal range.
* 29. Candidates may overlap only while tested singly. The chosen list entries have disjoint boxes. Offsetting a single increment of cost by either of two strengths keeps the accumulated error below a fixed multiple of $B_2 Q_s$. At an internal bridge between runs, either the number of skipped intervals forces a loss, or the transverse motion costs at least a constant times $W_r/Q_h$. The latter diverges in units of $Q_r$ as $K$ increases. A repeated interval is counted with $m=-1$.
* 30. A changed path with wrong incoming index would supply two paths for the same problem that contradict the required common edge in the first band. The two unchanged bands are away from the cuts at which an option can be modified. Merging at a common vertex and exchanging suffixes in each direction gives equality in both coordinates, including when traversals of an edge have opposite orientations. The constants for the arrival shifts may depend on the class, the common suffix shift may not. Fresh uniforms used to prove existence are independent of the choice of data, and the actual change chooses among a fixed finite list.
* 31. The decision at a large radius is the intersection of an exterior zero-probability test with the actual inner test over all sub-swaps. A smaller swap cannot change either. For the random downward change the guard at the smaller radius is needed to preserve each earlier available-test indicator, including failures. Conditional probabilities here integrate out all the fresh uniforms and depend only on the specified coordinates. The exponential moment counts opportunities before the first success. The final exchange is on product law for one pair at a time. At constant test the swapped expression cancels exactly on success, without the error in the price lag.

No counterexample identified in this check. Tests of logical implications in finite examples do not establish the probabilistic estimates.`.replace('The two sides of (28.4)', 'The two strict labels in the cutoff calculation'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:10:42</summary>

````text
<current_time_reminder>It is 2026-12-13 19:10:42 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 19:10:46 UTC

The tie rules serve two different purposes. Secondary weights choose a unique walk, while the price comparison can tie at only countably many lags. I also checked that a smaller swap leaves each earlier failure intact. I haven’t found a gap in those steps. I’ll now trace the earlier estimates that supply the scale and the shape bounds.

*Tool call — 2026-12-13 19:10:47*

````text
exec
await eval(load('pcomp'))(109,269,2900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3403)
Total output lines: 129

\section{Introduction}\label{intro}

Give the unoriented nearest-neighbor edges of~$\Z^2$ independent, identically distributed nonnegative weights~$\tau_e$ of law~$\nu$. Write~$T(x,y)$ for the infimum of the sums of the weights along paths from~$x$ to~$y$. Subadditivity gives the time constant
\begin{equation*}
 \mu(z)=\lim_{k\to\infty}\frac{\E[T(0,kz)]}{k}\qquad(z\in\Z^2)\,.
\end{equation*}
Extend~$\mu$ to~$\R^2$ by homogeneity and continuity. Its unit ball is the \emph{limit shape}.

Let~$\Tmin=\inf\supp\nu$. Write~$p_c=1/2$ and~$\vec p_c$ for the critical probabilities of ordinary and oriented bond percolation on~$\Z^2$, respectively. The oriented steps are the two coordinate vectors~$e_1,e_2$. We assume
\begin{equation}\label{U}\tag{U}
 \E[\exp(b\tau_e)]<\infty\ \text{for some }b>0\,,
 \qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\Tmin=0\,,\\
  \nu(\{\Tmin\})<\vec p_c &\text{if }\Tmin>0\,.
 \end{cases}
\end{equation}
We call the condition on the atom at~$\Tmin$ \emph{usefulness}. We write~$|z|$ for the Euclidean norm and~$\asymp$ for two inequalities up to positive constant factors.

\begin{maintheorem}[Fluctuations and curvature]\label{th:main}
Assume~\eqref{U}. Uniformly for~$z\in\Z^2\setminus\{0\}$,
\begin{equation}\label{main:size}
 \Var[T(0,z)]\asymp |z|^{2/3}\,,\qquad \E[T(0,z)]-\mu(z)\asymp |z|^{1/3}\,.
\end{equation}
For every~$v\ge1$,
\begin{equation}\label{main:tail}
 \PP\big(|T(0,z)-\mu(z)|>C v^2 |z|^{1/3}\big)\le\exp(-v)\,.
\end{equation}
The boundary of the limit shape is uniformly convex and~$C^{2,\gamma}$ for some~$\gamma>0$.
\end{maintheorem}

The constants depend only on~$\nu$. Uniform convexity means that the curvature is bounded below by a positive constant. We assume no regularity of the limit shape.

\clearpage
\thispagestyle{plain}
\tableofcontents
\clearpage
\markboth{1\enspace Introduction}{}

\subsection{The shape and the size of the fluctuations}

Why should the exponent governing a random distance say anything about the smoothness of a deterministic curve? Put~$g(t)=\mu(1,t)$ for~$t\in\R$. Consider three destinations on the same vertical line. Start with~$(n,nt)$ and move the endpoint up or down by~$w$. The average increase in the time constant is
\begin{equation}\label{intro:second}
 n\dd_t(w/n)\,,\qquad \dd_t(u)=\tfrac12\big(g(t+u)+g(t-u)\big)-g(t)\,.
\end{equation}
The average removes the linear cost of changing direction. The remaining quantity is nonnegative by convexity. It makes sense even on a flat segment or at a corner (Figure~\ref{fig:chord}).


To compare~\eqref{intro:second} with a random change in cost, cross a strip of length~$n$ from height~$i$ on the left face to any site on the right. Credit the path~$q$ per unit of net height gained. Write~$F_{n,q}(i)$ for the minimum cost. Theorem~\ref{c:stat} shows that moving the start by~$w$ changes this minimum by at most~$C\sqr
… [8750 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:10:47</summary>

````text
<current_time_reminder>It is 2026-12-13 19:10:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:10:50*

````text
exec
await eval(load('pcomp'))(270,530,6790)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Passage times and crossings}\label{basics}

Throughout the paper we assume~\eqref{U}. Positive constants~$c,C$ may change at each occurrence and are uniform in translations and the indicated directions. We use numbered constants locally, in particular~$c_1,c_2,\ldots$ when~$c$ denotes a delay. An event holds with overwhelming probability at length~$n$ if its complement has probability~$O_D(n^{-D})$ for each~$D>0$.

A path is simple. A walk can repeat edges and pays for each traversal. Write~$\#\pi,T(\pi)$ for length and cost. By Kesten's length bound~\cite[Proposition~5.8]{K86},
\begin{equation}\label{b:length}
 \PP(\exists\text{ path }\pi\text{ from }0,\ \#\pi\ge r,\ T(\pi)\le c r)\le C\exp(-cr)\,.
\end{equation}
For a prescribed path the exponential moment gives
\begin{equation}\label{b:pres}
 \PP(T(\pi)>C\#\pi+u)\le C\exp(-c(\#\pi+u))\quad(u\ge0)\,.
\end{equation}
Thus almost surely there are only finitely many paths of bounded cost from each site. A path of minimum cost, called a geodesic, exists in any connected subgraph. Subadditivity of~$a(z)=\E[T(0,z)]$, the bound~$a(z)\le|z|_1\E[\tau_e]$ and~\eqref{b:length} give the norm~$\mu$ in Section~\ref{intro}, with~$c|z|\le\mu(z)\le a(z)$ and all the symmetries of the square.

\begin{proposition}\label{b:ordinary}
For~$z\ne0$, $n=|z|$ and~$u\ge1$,
\begin{align}
 \PP\big(|T(0,z)-a(z)|>C(\sqrt{nu}+u)\big)&\le \exp(-u)\,,\label{b:tail}\\
 0\le a(z)-\mu(z)&\le C\sqrt{n\log(2+n)}\,.\label{b:mean}
\end{align}
\end{proposition}

\begin{proof}
Restrict to paths with at most~$C_0 n$ edges and denote the minimum by~$Y$. Write~$Y'$ for its version with just~$\tau_e$ independently replaced by~$\tau'_e$. For~$Z=\exp(\lambda Y)$ use entropy tensorization, Jensen's inequality in each coordinate and exchangeability to get
\begin{align*}
 \E[Z\log Z]-\E[Z]\log\E[Z]
 &\le\sum_e\E[\one_{\{Y'>Y\}}(\exp(\lambda Y')-Z)\lambda(Y'-Y)]\\
 &\le \lambda^2\sum_e\E[Z\one_{\{e\in\pi\}}(\tau'_e)^2\exp(|\lambda|\tau'_e)]
 \le C n\lambda^2\E[Z]
\end{align*}
for~$|\lambda|\le b/2$. Indeed an increase requires~$e$ on the old minimizer~$\pi$ and is bounded by the independent~$\tau'_e$. Integrating the derivative of~$\lambda^{-1}\log\E[\exp(\pm\lambda Y)]$ from zero gives~$\log\E[\exp(\pm\lambda(Y-\E[Y]))]\le C n\lambda^2$. This gives~\eqref{b:tail} for~$Y$. By~\eqref{b:length} and~\eqref{b:pres} the restriction changes the answer with exponentially small probability for large~$C_0$, hence changes the mean exponentially little by Cauchy--Schwarz. This suffices for~$u\le c_1 n$, and a prescribed path suffices above that range.

For the mean use the planar fact that every continuous curve~$\eta$ from~$0$ to~$2z$ has a chord of displacement~$z$. Indeed~$\eta(t)-\eta(s)-z$ on the boundary of~$0\le s\le t\le1$ traces an arc from~$-z$ to~$z$, its negative and a point. If nonvanishing it winds an odd number of times, so it must vanish inside. This is the planar case of the chord part
… [17527 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:10:50</summary>

````text
<current_time_reminder>It is 2026-12-13 19:10:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:10:58*

````text
exec
await eval(load('k'))("grep 'bibitem{J}' ../../planar.tex; ls ../ |grep -E 'ref|source|raw'; ls ../../..|head -18");text(await tools.web__run({search_query:[{q:"Antonin Jacquet geodesics pattern theorem valid pattern definition 1.2 horizontal edge Definition 1.2 first passage percolation"}],response_length:"short"}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

\bibitem{J} A.~Jacquet, \emph{Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times}, \href{https://arxiv.org/abs/2310.04091}{arXiv:2310.04091} (2023).
references
FPP-collision-notes.zip
FPP-variation-notes.zip
checks
collision.pdf
collision.tex
endpoint
fluctuations.pdf
fluctuations.tex
separation.pdf
separation.tex
variation.pdf
variation.tex

Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://www.sciencedirect.com/science/article/pii/S0304414924002047)
citeturn197search0 [wordlim: 200] Published: 1.9 years ago; Crawled: 5 days ago; When we assume that the common distribution of the passage times satisfies a suitable moment assumption, it is shown in [Antonin Jacquet. Geodesics in first-passage percolation cross any pattern, arXiv:2204.02021, 2023] that, apart from an event with exponentially small probability, this number is linear in the distance between the extremities of the geodesic. ... Theorem 1.5 is a generalization of Theorem 2.3 in [1] (stated below as Theorem B) since, to get this result, we can take the pattern (reduced to one edge) $\mathfrak{P}=(\Lambda ,{u}^{\Lambda },{v}^{\Lambda },{\mathcal{A}}^{\Lambda })$ where ${u}^{\Lambda }=(0,\dots ,0)$, ${v}^{\Lambda }=(1,0,\dots ,0)$, $\Lambda =\{{u}^{\Lambda },{v}^{\Lambda }\}$ and ${\mathcal{A}}^{\Lambda }$ is the event on which the passage time of the only edge of the pattern is greater than $M$. ... On this event, we define the selected penalized geodesic denoted by $\gamma $: it is the first (for an arbitrary deterministic order) of the penalized geodesics satisfying the condition which appears in the definition of $\mathcal{G}$.
--------------------------------------------------------------------------------
Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://www.sciencedirect.com/science/article/abs/pii/S0304414924002047)
citeturn197search1 [wordlim: 200] Crawled: 4 months ago; When we assume that the common distribution of the passage times satisfies a suitable moment assumption, it is shown in [Antonin Jacquet. Geodesics in first-passage percolation cross any pattern, arXiv:2204.02021, 2023] that, apart from an event with exponentially small probability, this number is linear in the distance between the extremities of the geodesic. ... The existence of the two distinct vectors in the third condition of Definition 1.2 is equivalent to the fact that the endpoints of the pattern belong to two different faces. ... Theorem 1.5 is a generalization of Theorem 2.3 in [1] (stated below as Theorem B) since, to get this result, we can take the pattern (reduced to one edge) \mathfrak{P}=(\Lambda ,{u}^{\Lambda },{v}^{\Lambda },{\mathcal{A}}^{\Lambda }) where {u}^{\Lambda }=(0,\dots ,0), {v}^{\Lamb
… [12256 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:11:00</summary>

````text
<current_time_reminder>It is 2026-12-13 19:11:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:11:03*

````text
exec
await eval(load('pcomp'))(531,797,7400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{One fast crossing and two disjoint crossings}\label{rates}

To locate a contact, follow a minimizing tail and redraw a square farther along it. A large saving there should settle the competition. Two later strict witnesses would have to make comparable savings on disjoint prefixes. We need the probability of one fast path to dominate that of two disjoint paths, even when each of the two is allowed an extra~$Mh$.

\subsection{The cost of a small saving}\label{r:rate}

For a rational vector~$v$ with~$\mx{v}=1$ let~$D$ be a positive integer such that~$Dv$ is integral. Define
\begin{equation}\label{r:I}
 I_v(a)=\lim_{k\to\infty}-\frac1{kD}
 \log\PP\big(T(0,kD v)\le kD(\mu(v)-a)\big)\,.
\end{equation}
By~\eqref{b:strictest}, $\mu(v)-\Tmin |v|_1\ge4a_*$ for some uniform~$a_*>0$ in both charts, using physical~$\ell^1$ length. For~$a<2a_*$ a shortest coordinate path realizes the threshold at exponential cost by taking weights within~$a_*/3$ of~$\Tmin$. Positive association and concatenation give existence by subadditivity, independence of~$D$, and convexity at rational proportions. Local boundedness gives continuity and convexity. The rate vanishes on~$(-\infty,0]$ by Proposition~\ref{b:ordinary} and continuity, while~\eqref{b:tail} gives
\begin{equation}\label{r:quad}
 I_v(a)\ge c_1 a^2\qquad (0\le a\le a_*)\,.
\end{equation}

For the comparison in Proposition~\ref{r:onevstwo} we want the extra allowance~$Mh$ to change the logarithm of the probability of one fast path by little compared with its magnitude. We therefore bound the slopes of~$I_v$ near zero. Write~$(\mathsf I_K)$ for the following assertion, uniform in~$v$ for large integers~$s$,
\begin{equation}\label{r:flat}\tag{$\mathsf I_K$}
 I_v(y)-I_v(x)\le (\log s)^{-K}(y-x)
 \qquad(0\le x\le y\le 1/s)\,.
\end{equation}

\begin{proposition}\label{r:initial}
Under~\eqref{U}, $(\mathsf I_{1/20})$ holds.
\end{proposition}

To decrease weights economically we need a thin set containing the geodesic. At this stage we know nothing about its straightness at any specified scale.

\begin{lemma}\label{r:cover}
Fix~$C_0<\infty$. Let~$0<\eta<1/10$ and~$\log n\ge C\eta^{-2}$. There is a deterministic collection of edge sets, grouped by the scales~$l=n2^{-j}$ in~$[n^{1/10},n^{1/5}]$, with the following properties.
\begin{enumerate}
\item Every lattice path of at most~$C_0 n$ steps starting at zero is contained in some member.
\item At a fixed scale~$l$ there are at most~$\exp(C(n/l)\log(C/\eta))$ members and each contains at most~$C n\eta l$ edges.
\end{enumerate}
The constants may depend on~$C_0$.
\end{lemma}

\begin{proof}
Parametrize the path at constant speed by~$X:[0,n]\to\R^2$. On a dyadic interval~$H$ let~$e_H$ be the uniform distance from its linear interpolant divided by~$|H|$, and~$\delta_H$ the analogous midpoint error. Orthogonality of dyadic velocity increments, of magnitude~$2\delta_H$, gives~$\sum_{j\ge0}2^{-j}\sum_{H\text{ at level }j}\delta
… [17966 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:11:04</summary>

````text
<current_time_reminder>It is 2026-12-13 19:11:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:11:06*

````text
exec
await eval(load('pcomp'))(798,1018,5200)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{How a second difference sets a scale}\label{u:scales}

Return to the balance in~\eqref{intro:units}. At length~$s$, shifting the endpoint by~$\pm w$ costs~$s\dd_t(w/s)$ on average in the norm. Theorem~\ref{c:stat} gives the scale~$\sqrt w$ for the random change. Neither estimate requires a tangent.

For real~$s\ge1$ define~$R(s,t)>0$ and, for fixed~$0<\rho<1/2$, its increasing majorant~$\Rbar(s,t)$ by
\begin{equation}\label{u:R}
 s\dd_t\left(\frac{R(s,t)^2}{s}\right)=R(s,t)\,,\qquad
 \Rbar(s,t)=\sup_{1\le m\le s}(s/m)^\rho R(m,t)\,.
\end{equation}
The majorant gives a power decrease at shorter lengths. Section~\ref{q:natural} will remove it. Recall~$T_{n,t}=T(0,(n,\nearest{nt}))$.

\begin{theorem}\label{u:upper}
Under~\eqref{U}, uniformly on every bounded interval of slopes, for integer~$n\ge1$ and~$x\ge1$,
\begin{equation}\label{u:tail}
 \PP\big(|T_{n,t}-n g(t)|> C x^2 \Rbar(n,t)\big)\le \exp(-x)\,.
\end{equation}
The constant may depend on the interval and~$\rho$.
\end{theorem}

\paragraph{Strategy.}
If the bound fails, take~$Q$ much larger than~$R(n,t)$ and choose~$w$ by~$n\dd_t(w/n)=Q$. Then~$w\ll Q^2$, so moving the starts has small integrated expense in these units. Smooth penalties at both ends turn the comparison into an identity between two derivatives. This forces the limiting penalized cost to be deterministic. We first control shorter chords of nearby slopes. Section~\ref{u:short} rules out unbounded~$x$ and Section~\ref{u:pen} completes the proof.

\subsection{Comparison between lengths and directions}\label{u:comp}

For~$A\ge1$ introduce
\begin{equation}\label{u:RA}
 s\dd_t\left(\frac{R_A(s,t)^2}{A^2 s}\right)=R_A(s,t)>0\,,\qquad
 \Rbar_A(s,t)=\sup_{1\le m\le s}(s/m)^\rho R_A(m,t)\,.
\end{equation}
Thus~$R_1=R$ and~$\Rbar_1=\Rbar$. In this section comparisons are uniform on each fixed bounded slope interval. If the reciprocal of a slope also appears, both slopes must be in the interval.

\begin{lemma}\label{u:grow}
The scales are well defined. For~$r,b\ge1$,
\begin{align}
 cA^2\le R_A(s,t)&\le C(A^2+A\sqrt s)\,,\label{u:rough}\\
 R_A(s,t)\le R_A(r s,t)&\le\sqrt r\,R_A(s,t)\,,\label{u:timeR}\\
 r^\rho \Rbar_A(s,t)\le \Rbar_A(r s,t)&\le\sqrt r\,\Rbar_A(s,t)\,,\label{u:timeB}\\
 b \Rbar_A(s,t)\le \Rbar_{b A}(s,t)&\le b^2 \Rbar_A(s,t)\,.\label{u:ampl}
\end{align}
The last comparison holds also for~$R_A$. In particular
\begin{equation}\label{u:Rbound}
 \Rbar_A(s,t)\le C\big(A^2 s^\rho+A\sqrt s\big)\,,\qquad
 \Rbar(s,t)\le C s^\rho R(s,t)^{1-2\rho}\,.
\end{equation}
\end{lemma}

\begin{proof}
The even convex function~$\dd_t$ vanishes at zero, is bounded by~$Cu$ for~$u>0$ and bounded below by~$cu$ for large~$u$. Dividing the left side in~\eqref{u:RA} by the candidate value, dilation by~$b$ increases the ratio by a factor at least~$b$ once positive. This gives existence, uniqueness and~\eqref{u:rough}. Test~$R_A,\sqrt r R_A$ at length~$rs$ and~$bR_A,b^2R_A$ at parameter~$bA$, using co
… [13814 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:11:06</summary>

````text
<current_time_reminder>It is 2026-12-13 19:11:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:11:12*

````text
exec
await eval(load('pcomp'))(1019,1313,8430)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Balancing two endpoint penalties}\label{u:pen}

We are left with bounded~$x$ in~\eqref{u:fail}. To differentiate in a lattice endpoint we use it as the center of a smooth penalty. Penalizing both ends also lets us compare free paths with strip crossings.

\subsection{Choosing the faces}\label{u:adapt}

Pass to a subsequence with~$Q/w\to d_*\ge0$. The one-step comparison needs a transverse slope strictly smaller in absolute value than the transverse time constant. If necessary we tilt the faces.

Take~$\sigma=0$ if~$d_*>0$ or~$|p|\le7\mu(e_2)/8$. Otherwise take~$\sigma=\sign t$. Use the coordinates
\begin{equation}\label{u:orient}
 l=x_1+\sigma x_2\,,\qquad j=x_2\,,\qquad
 v=(-\sigma,1)\,,\qquad \Lambda=1+\sigma t\,.
\end{equation}
In these coordinates the transverse slope and time constant are~$p_v=\zeta\cdot v$ and~$\mv=\mu(v)$, respectively. We have~$1\le\Lambda\le2$ and for some fixed~$\kappa_0>0$,
\begin{equation}\label{u:strict}
 |p_v|\le\mv-\kappa_0
\end{equation}
for large~$n$. Indeed the ordinary case follows from~\eqref{u:wbd}. In the other case put~$m=\mu(e_2)$. Then~$|p-p_0|\le Q/w\le m/8$ by~\eqref{u:coerc}. Thus~$m\ge(\zeta_0)_1\ge|p_0|\ge3m/4$ by~\eqref{u:support}, so~$5m/8\le\zeta_1\le9m/8$. As~$p$ has the sign of~$t$, $|p_v|\le3m/8$ while~$\mv\ge m$.

Set~$w'=w/\Lambda$ and use scaled coordinates~$(r,Y)$ with
\begin{equation}\label{u:adapted}
 l=\Lambda nr\,,\qquad j=tnr+w'Y\,,\qquad
 (x_1,x_2)=nr(1,t)+w'Y v\,.
\end{equation}
In~\eqref{u:coord} this is~$(r-\sigma w'Y/n,Y)$. The form~$\zeta$ is unchanged.

\begin{lemma}\label{u:local}
Fix~$H<\infty$ and~$\epsilon>0$. There is~$c>0$ such that simultaneously for all pairs with~$-H\le r_1\le r_2\le H$ in~\eqref{u:adapted}, the reduced free cost from~$(r_1,Y_1)$ to~$(r_2,Y_2)$ is at least
\begin{equation}\label{u:global}
 c|Y_2-Y_1|-\epsilon(|Y_1|+|Y_2|)-J_n\,,
\end{equation}
where~$J_n\ge0$ has all fixed moments bounded uniformly in large~$n$.
\end{lemma}

\begin{proof}
First take~$w'|Y_2-Y_1|\le C_H n$ with~$C_H$ fixed large. Each unit band~$\lfloor Y_i\rfloor=d_i$ needs only boundedly many cells in~\eqref{u:coord}, since~$w'/n$ is bounded. Extend with~$a>C_H+2$ fixed as in Figure~\ref{fig:tilt}. The extended time lies between one and a fixed constant and physical slopes are bounded. By~\eqref{u:coerc} and~\eqref{u:extend} the reduced cost is at least
\begin{equation*}
 |Y_2-Y_1|-C-C v_0^2(1+|d_1-d_2|^{1/2})
\end{equation*}
outside probability~$C\exp(-v_0)$. Hence the chance that~\eqref{u:global} fails for~$J_n=b$ in these bands is at most~$C\exp(-c_\epsilon(b+|d_1|+|d_2|)^{1/4})$, summable with all powers of~$b$.


Otherwise the norm exceeds~$\zeta$ by at least~$c_1 S$, $S=n+w'|Y_2-Y_1|$, by~\eqref{u:strict} and the triangle inequality. Since~$Q/w'\le C$, failure with~$c$ small requires a lower deviation of at least~$c_2 S+\epsilon Q(|Y_1|+|Y_2|)+bQ$. Sum~\eqref{b:tail} over individual pairs, using~$O_H(n^2)$ sites per band an
… [16084 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:11:12</summary>

````text
<current_time_reminder>It is 2026-12-13 19:11:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:11:15*

````text
exec
await eval(load('pcomp'))(1314,1568,6240)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{The direction of a path at a contact}\label{s:orient}

We now move the starts apart. The aim is to save time on edges left unused by the translation. A loss requires a route to double back near a contact. To rule this out we compare supporting vectors along the path. Directions with a common support may still differ, but they point into a common half-plane.

For unit vectors~$e,e'$,
\begin{equation}\label{s:dual}
 |\zeta(e)-\zeta(e')|
 \le C\big(\mu(e)-\zeta(e')\cdot e\big)^{1/5}\,.
\end{equation}
Indeed~$\mu-\zeta(e')\cdot(\,\cdot\,)$ is nonnegative and~$C^{1,1/4}$ on~$1/2\le |x|\le2$. Testing opposite its gradient at~$e$ bounds the gradient by~$(\mu(e)-\zeta(e')\cdot e)/s+C s^{1/4}$ for~$0<s\le1/2$. Optimize.

For~$|p|\le\mv-\kappa$, the solutions of~$g'(t)=p$ form a nonempty bounded interval, uniformly bounded at fixed~$\kappa$, since~$g'(\pm\infty)=\pm\mv$. For some~$\beta>0$,
\begin{equation}\label{s:forward}
 |e|=1\,,\quad |\zeta(e)-\zeta(1,t)|\le \beta\,,\quad |g'(t)|\le\mv-\kappa
 \quad\Longrightarrow\quad e_1\ge\beta\,.
\end{equation}
It suffices by compactness to check positivity when the supporting vectors coincide. The first entry of~$\zeta(1,t)$ is positive since~$g(t)\ge\mv |t|$ and~$|g'(t)|<\mv$. A negative~$e_1$ is impossible by reflection and~$e_1=0$ would require~$|p|=\mv$.

On a walk within three of optimal between its endpoints, compare two displacements of lengths comparable to~$r$, both incident to~$x$ and oriented in path order. Suppose the relevant distances differ from the norm by at most~$C\delta r$, $\delta r\ge1$. For nested pieces with the first inside the second,
\begin{equation}\label{s:angle}
 \mu(v_1)+\mu(v_2-v_1)-\mu(v_2)\le C\delta r+3\,.
\end{equation}
Subtracting the support at~$v_2$ gives~$|\zeta(v_1)-\zeta(v_2)|\le C\delta^{1/5}$ by~\eqref{s:dual}. For pieces on opposite sides compare both to the support of their sum, which cannot vanish in displacement for small~$\delta$.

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
Test lower bounds locally by~\eqref{b:tail}, excluding cheap paths to the enlarged boundary by~\eqref{b:length}. Use~\eqref{b:pres} for prescribed connections. For upper bounds move endpoints inward by at most~$2\delta r+2$ to distance at least~$\delta
… [19939 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:11:15</summary>

````text
<current_time_reminder>It is 2026-12-13 19:11:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:11:20*

````text
exec
await eval(load('pcomp'))(1569,1874,7530)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Pinning the destination}\label{s:pin}

To make two paths meet, give them a common preferred terminal height~$a$, the \emph{pin}. The penalty will be weak enough to move the pin and strong enough that an optimal terminal vertex for one path is nearly optimal for the other.

Fix~$c_0>0$ and~$C_0<\infty$. Use starts in~$[-l,l]$, an interval of terminal heights of the same radius about~$a_0$, and a slope~$p$ with
\begin{equation}\label{p:regime}
 \begin{gathered}
 n^{c_0}\le l\le C_0 n\,,\qquad |a_0|\le C_0 n\,,\qquad
 |p|\le\mv-2\kappa\,,\\
 \sup_{|y-a_0|\le3l}|g'(y/n)-p|\le(\log n)^{-40}\,.
 \end{gathered}
\end{equation}
For an arbitrary deterministic centering~$b_0$ let
\begin{equation}\label{p:pin}
 \widehat F_i(a)=\min_{y\in\Z}\{D_n(i,y)-p(y-i)+\lambda|y-a|\}-b_0\,,
 \qquad \lambda=(\log n)^{-3}\,.
\end{equation}

We integrate a truncated minimum over the lag to obtain a function of the two costs bounded by~$2H^2$. By Proposition~\ref{s:save}, each displacement by~$m$ lowers its expectation by a fixed amount, up to the cost of moving the pin. Averaging over the pin controls this error. We can then sum over order~$l/m$ displacements.

\begin{proposition}\label{p:small}
Use either choice of~$m$ in Section~\ref{s:m}, fixing one sufficiently large constant in the second choice. Suppose~$H\to\infty$, $H=o(l)$ and
\begin{equation}\label{p:hyp}
 \PP(|\widehat F_i(a)|\le H/4)\ge0.95
 \qquad\text{for all }|i|\le l\,,\quad |a-a_0|\le l
\end{equation}
with integer~$i,a$. Then for all sufficiently large~$n$,
\begin{equation}\label{p:concl}
 H^2\ge c l/m\,.
\end{equation}
The constant is uniform in~$l,a_0,p,b_0$ in the indicated ranges.
\end{proposition}

\begin{lemma}\label{p:same}
For any~$i<j$ in~$[-l,l]$ and~$|a-a_0|\le l$, with probability tending to one an optimal terminal vertex for~$\widehat F_i(a)$ can be used for~$\widehat F_j(a)$ at additional cost at most one. Convergence is uniform in the indicated indices.
\end{lemma}

\begin{proof}
\step{Two comparisons with flat costs}
For~$q=p\pm\lambda/2$ put
\begin{equation*}
 Z_q(y)=\min_{k\in\Z}\{D_n(k,y)+q(k-y)\}\,.
\end{equation*}
By rotation these have the law of~$F_{n,q}(-y)$ as processes in~$y$. For~$q=p-\lambda/2$, with probability tending to one every optimizing start~$k_+$ in~$Z_q(a)$ lies above~$j$. Indeed at~$s=(a-j)/n$ we have~$g'(s)\ge q+\lambda/3$. Thus~$g(v)-qv$ is increasing for~$v\ge s$, and moving to~$s-c_1\lambda^4$ decreases it by at least~$c_2\lambda^5$ by~$1/4$-H\"older continuity. The advantage~$c_2 n\lambda^5$ dominates rounding and the simultaneous errors from Proposition~\ref{b:ordinary} and~\eqref{s:stripbd} on bounded slope ranges. The strip upper bound is needed only at the competitor. Sum~\eqref{b:tail} to exclude larger slopes using~$|q|\le\mv-\kappa$. Similarly for~$q=p+\lambda/2$ the optimizer lies below~$i$.

For~$y>a$, use~$q=p-\lambda/2$. Planarity gives for~$k=i,j$
\begin{align*}
 D_n(k,y)-D_n(k,a)
 &\ge D_n(k_+,
… [16071 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:11:20</summary>

````text
<current_time_reminder>It is 2026-12-13 19:11:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:11:24*

````text
exec
await eval(load('pcomp'))(1875,2099,5400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Fluctuations at the scale of a single second difference}\label{w:intrinsic}

The bound in Theorem~\ref{u:upper} uses an entire interval of lengths. We now show that the length at which the cost is measured suffices, and obtain a matching lower bound. We keep~$\rho=1/10$ and~$|t|\le1$.

\begin{theorem}\label{w:natural}
Under~\eqref{U}, uniformly for~$n\ge1$,
\begin{equation}\label{w:eqv}
 \Var[T_{n,t}]\asymp R(n,t)^2\asymp\Rbar(n,t)^2\,.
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

We prove the theorem in Section~\ref{q:natural}. In particular~$\Var[T_{n,t}]\asymp n^{2/3}$ at a slope exactly when~$\dd_t(u)\asymp u^2$ there. Indeed, to recover the second difference from the variance, put~$s=u/\dd_t(u)^2$. Then~$R(s,t)=u/\dd_t(u)$ and~\eqref{w:growth} allows us to round~$s$.

\begin{proposition}\label{w:cheap}
Fix~$C_*<\infty$. Along any sequence~$n\to\infty$, $|t|\le1$ with~$\Rbar(n,t)\le C_*R(n,t)$, there are a further subsequence, a fixed rational~$h>0$ and~$\eta>0$ such that
\begin{equation}\label{w:cheapbd}
 \PP\big(T_{\nearest{hn},t}<\nearest{hn}g(t)-\eta R(n,t)\big)\ge\eta\,.
\end{equation}
\end{proposition}

Sections~\ref{n:negative} and~\ref{z:zero} prove the proposition by contradiction. If a central crossing could never beat the time constant in the limit, all limiting costs would lie above one linear function. After subtracting it, long paths of small cost would require zero-cost crossings that join up in consecutive strips. We show that the zeros are either too sparse for this or so numerous as to violate Proposition~\ref{p:small}. Then we use cheap crossings to rule out slow growth of~$\Rbar$ over long ranges, which would be necessary if~$\Rbar/R$ were unbounded.

\subsection{Coordinates and centering}\label{w:coord}

It will be convenient to have estimates also at lengths where~$\Rbar/R$ may be large. Suppose
\begin{equation}\label{w:regime}
 R(n,t)\le Q\,,\qquad C_*^{-1}\Rbar(n,t)\le Q\le C_*\Rbar(n,t)\,.
\end{equation}
Use the symmetric choice
\begin{equation}\label{w:sec}
 n\dd_t(w/n)=Q\,,\qquad
 \widetilde p=\frac{g(t+w/n)-g(t-w/n)}{2w/n}\,,\qquad
 \widetilde\ell(v)=g(t)v_1+\widetilde p\,P(v)\,,
\end{equation}
where~$P(v)=v_2-tv_1$. As in~\eqref{u:wactual},
\begin{equation}\label{w:bounds}
 R(n,t)^2\le w\le Q R(n,t)\le Q^2\,,\qquad
 |\widetilde p-g'(t)|\le Q/w\,.
\end{equation}
By~\eqref{f:rough}, $w/n$ decays at a power rate, hence so does~$Q/w=\dd_t(w/n)/(w/n)\le C(w/n)^{1/4}$.

Use~$(r,x)$ for~$(nr,tnr+w x)$. Through Section~\ref{q:natural}, reduce costs by subtracting~$\widetilde\ell$ on the displacement and dividing by~$Q$. The reduced norm is
… [15730 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:11:24</summary>

````text
<current_time_reminder>It is 2026-12-13 19:11:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:11:26*

````text
exec
await eval(load('pcomp'))(2100,2303,4900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Zero costs in consecutive strips}\label{z:zero}

Two independent locally finite sets without fixed atoms cannot meet. Yet a long geodesic must join many nearly zero costs in consecutive strips. First control the total transverse motion.

\subsection{A counting estimate for large errors}\label{z:sparse}

\begin{lemma}\label{z:count}
Suppose~$Z_j(i)\ge0$, $i\in\Z$, are independent across~$j=1,\ldots,k$ and satisfy~$\PP(Z_j(i)>v)\le C\exp(-c_1 v^\omega)$ for~$v\ge1$. Given~$\epsilon>0$, with probability tending to one as~$k\to\infty$ every integer sequence starting at~$i_0=0$ satisfies
\begin{equation}\label{z:sparsebd}
 \sum_{j=1}^k Z_j(i_{j-1})
 \le C_\epsilon k+\epsilon\sum_{j=1}^k|i_j-i_{j-1}|\,.
\end{equation}
The bounds depend only on the tail constants and~$\epsilon$.
\end{lemma}

\begin{proof}
For a dyadic bound~$D$ on~$k+\sum|i_j-i_{j-1}|$, choose~$l$ visits by specifying their times, signs and displacement magnitudes of total at most~$D$. By independence across strips, the chance of~$l$ values above~$v$ along any such list is at most
\begin{equation*}
 (C D/l)^{C l}\exp(-c_1 l v^\omega)
\end{equation*}
for large~$v$. Take dyadic~$v\ge v_0$ and~$l=\lceil D/v^3\rceil$, omitting~$l>k$. For large~$v_0$ the bound is at most~$\exp(-c_2 l v^\omega)$. Reducing~$\omega$ to at most one and splitting at~$v=D^{1/3}$ gives a sum at most~$C\log(2D)\exp(-c_3 D^{\omega/3})$, summable over dyadic~$D\ge k$. Off these events take the least admissible~$D$. The sum is bounded by~$v_0 k+\sum_{v\ge v_0}2vD/v^3$ with dyadic summation. Increase~$v_0$ depending on~$\epsilon$.
\end{proof}

\subsection{A deterministic line of zeros}

\begin{proposition}\label{z:fixed}
Under the assumption at the start of Section~\ref{n:negative} there is a deterministic~$v\in\R$ such that almost surely
\begin{equation}\label{z:detzero}
 \mathcal A_1(x,x+v)=0\qquad\text{for all }x\in\R\,.
\end{equation}
\end{proposition}

\begin{proof}
Let~$k$ be a large even integer and let~$\COST_1^{(j)}$ be independent copies of the limit for~$j=1,\dots,k$. Put~$\mathcal A_1^{(j)}(x,y)=\COST_1^{(j)}(x,y)-q_0(y-x)$. With probability at least~$3/4$ there is a sequence of real numbers~$x_0,\dots,x_k$, $x_0=x_k=0$, with
\begin{equation}\label{z:chain}
 \sum_{j=1}^k\mathcal A_1^{(j)}(x_{j-1},x_j)\le C\sqrt k
\end{equation}
for a constant independent of~$k$.

Indeed cut a central free geodesic at length~$kn$ on its first visits to intermediate faces. By~\eqref{w:pair} its reduced cost is at most~$C\sqrt k$ with probability at least~$0.95$. For fixed~$k$ restrict cut positions to a compact window losing less than~$0.05$ by Corollary~\ref{w:loc}. Even if pieces leave their strips they cost at least the free distances between cuts, hence at least the strip costs minus~$o_\PP(1)$ uniformly by~\eqref{s:stripbd}. The~$q_0$ terms telescope to~$o(1)$. By Lemma~\ref{w:cells} and the bound on the sum, restrict individual costs to a compact interval losing le
… [15363 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:11:26</summary>

````text
<current_time_reminder>It is 2026-12-13 19:11:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:11:30*

````text
exec
await eval(load('pcomp'))(2304,2373,1920);await eval(load('pcomp'))(2429,2670,6100)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Adjacent intervals of slopes}\label{d:sec}

We need to pass from a symmetric second difference to a one-sided estimate. The key is that even with a free endpoint a properly centered crossing cannot have negative mean.

\paragraph{Conventions for Parts III--V.}
Theorem~\ref{w:natural} extends to fixed bounded slopes. For~$1<|t|\le C_0$, reflect and interchange axes, taking length~$\nearest{n|t|}$ and slope~$1/|t|$. Bounded rounding costs~$O(1)$ in the centering. Use~\eqref{u:timeR} and~\eqref{u:change} for the scales and~\eqref{b:pres} to transfer~\eqref{w:neg}, decreasing~$\eta$. Write
\begin{equation}\label{d:units}
 Q_s=R(s,t)\,,\qquad W_s=Q_s^2\,,\qquad u_s=W_s/s\,,
 \qquad s\dd_t(u_s)=Q_s\,.
\end{equation}
Unless otherwise specified,~$|t|\le1$. Constants may depend on the slope interval when it is enlarged. With~$P(v)=v_2-tv_1$, write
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
Rotation and reversal preserve the forward displacement, so freeing the start instead gives the same law.

\begin{lemma}\label{d:nonnegative}
For~$s\ge2$ we have
\begin{equation}\label{d:mean0}
 0\le \E[X_s]\,,\qquad \E[(X_s)_+]\le C Q_s\,.
\end{equation}
\end{lemma}

\begin{proof}
The minimizing height has all moments by~\eqref{b:tail},~\eqref{b:pres} and~$\mv-|p|\ge\kappa$. Concatenate optimal crossings in consecutive independent strips, translating the selection rule to start at each previous endpoint. Reduced costs and displacements form independent, identically distributed pairs. After~$k$ crossings the endpoint divided by~$k$ converges almost surely to a vector~$v$. Free costs from zero to all sites within distance~$C_0 k$ are at least the norm minus~$o(k)$ almost surely by~\eqref{b:tail} for each fixed~$C_0$. Thus~$\E[X_s]\ge\mu(v)-\ell_t(v)\ge0$. For the upper bound test~$\nearest{st}$ using~\eqref{u:tail},~\eqref{w:eqv},~\eqref{s:stripbd} and prescribed path moments on exceptions.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{d:doubling}]
For small~$u>0$ put~$t'=t+u/2$. Choose a small~$\delta>0$ and take
\begin{
… [19310 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:11:30</summary>

````text
<current_time_reminder>It is 2026-12-13 19:11:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:11:34*

````text
exec
await eval(load('pcomp'))(2671,2788,2450)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Cut~$k$ disjoint crossings into pieces at columns about~$s/k$ apart. Each piece must be long enough to cost a positive amount even after the initial point varies, yet short enough to give many tests. The order of the~$k$ heights at every cut makes both possible.

\begin{theorem}\label{k:crowd}
For a specified interval~$I$ of heights of length~$W_s$ on the initial face of a strip of length~$s$, and integers~$k_0\le k\le\epsilon s$,
\begin{equation}\label{k:sum}
 \PP\left(
 \begin{array}{c}
 \text{there are }k\text{ vertex-disjoint strip crossings }\pi_i\text{ from }I\\
 \text{with }\sum_{i=1}^k A(\pi_i)\le c k^2 Q_{s/k}
 \end{array}\right)\le \exp(-c k^2)
\end{equation}
for some~$c,\epsilon>0$ and~$k_0<\infty$. The terminal points are arbitrary.
\end{theorem}
At~$Q_s\asymp s^{1/3}$ the total cost scale is~$k^{5/3}s^{1/3}$. For related bounds on disjoint upright paths in last-passage percolation see Basu, Ganguly, Hammond and Hegde~\cite{BGHH}. We will use the theorem before knowing the exponent.

\begin{lemma}\label{k:positive}
There are~$\delta,\eta,\lambda,b>0$ such that for any sufficiently large~$l$, any~$l'\in\{l,l+1\}$ and a specified interval of initial heights of length~$\delta W_l$,
\begin{equation}\label{k:pos}
 \E\left[\exp\left(-\lambda\inf_\pi
     \left\{\frac{A(\pi)}{Q_l}-\eta\frac{|P(z)|}{W_l}\right\}\right)\right]\le \exp(-b)\,.
\end{equation}
The infimum uses paths in the full plane with the given starts, ending~$l'$ columns to the right, with arbitrary terminal height and displacement~$z$. The estimate holds also on decreasing~$\delta$.
\end{lemma}

\begin{proof}
In the strip at~$\eta=0$ the mean from one start in units~$Q_l$ exceeds~$c_1>0$ by Proposition~\ref{d:positive}. Minimizing over the interval loses at most~$C\sqrt\delta$ by~\eqref{g:holder}. Fix~$\delta$ small enough to leave~$c_1/2$, omitting empty intervals.

For small~$\eta\ge0$ the free expression inside braces is at least~$c_2|P(z)|/W_l-V$ with~$V$ of uniform exponential tail by Proposition~\ref{d:allwalk}. Let~$Z_\eta$ be its minimum. The positive parts of strip and free minima have bounded second moments by~\eqref{g:compact} at a central competitor. Thus~$|P(z)|/W_l\le C((Z_\eta)_++V)$ at the minimizer is tight. On bounded windows in these units Lemma~\ref{g:strip} holds simultaneously with error~$o_\PP(Q_l)$ by a polynomial union bound. Hence~$Z_0$ and the strip minimum differ by~$o(1)$ in mean by uniform integrability.

Thus~$\E[Z_\eta]\ge\E[Z_0]-C\eta$ stays positive for small~$\eta$. Use
\begin{equation*}
 \exp(-\lambda u)\le1-\lambda u+\tfrac12\lambda^2 u^2\exp(\lambda(-u)_+)
\end{equation*}
with the negative exponential moment and positive second moment to choose~$\lambda>0$ small. Reducing the interval only increases the infimum.
\end{proof}

For finitely many deterministic families~$\mathcal A_i$ of walks and nonnegative~$f_i(\pi)$ nonincreasing in cost for each walk,
\begin{equation}\label{k:prod}
 \E\Big[
… [6193 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:11:34</summary>

````text
<current_time_reminder>It is 2026-12-13 19:11:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:11:36*

````text
exec
await eval(load("pcomp"))(3184,3447,6500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\subsection{Exchanging distance for Gaussian variance}\label{h:exchange}

Assume~\eqref{R} and put
\begin{equation}\label{h:beta}
 a_0=\min(a,\theta,1/200)\,,\qquad s_*=\lceil W n^{-a_0}\rceil\,,
 \qquad\beta=a_0/20\,.
\end{equation}
By~\eqref{w:growth}, $d/W\le C n^{-1/100}$, so~$d=o(s_*)$.

\begin{lemma}\label{h:kappa}
Uniformly in~$n,t$ we have~$-C n^{-a_0}\le\Gamma_{n,t}\le C$.
\end{lemma}

\begin{proof}
Take two zero-price singletons at distance~$s=s_*+jd$, $j\ge0$. By~\eqref{h:constant},~\eqref{R} gives
\begin{equation*}
 G(s+d)-G(s)=d(\Gamma_{n,t}+O(n^{-\theta}))\,,\qquad
 G(s)=\tfrac12\E[(F(s)-F(0))^2]\,.
\end{equation*}
By~\eqref{g:rootinc} and~\eqref{h:join}, $0\le G(s)\le C(s+n^{1/6})$ for~$s\le W$. Sum up to the last grid point below~$W$, using~$W\ge c n^{1/2}$.
\end{proof}

Set~$\Gamma=\max(0,\Gamma_{n,t})$, changing the error in~\eqref{R} to~$C n^{-a_0}$. Let~$\Bw$ be standard two-sided Brownian motion.

\begin{proposition}\label{h:gauss}
Take~$j\le n^\beta$ integer sites~$y_1<\cdots<y_j$ in~$[-n^\beta W,n^\beta W]$ with successive spacings at least~$s_*$. For arbitrary real prices~$u_i$,
\begin{multline}\label{h:minima}
 \left|\E\big[\min_i\{u_i+F(y_i)-F(0)\}\big]
   -\E\big[\min_i\{u_i+\sqrt{2\Gamma}\,\Bw(y_i)\}\big]\right|\\
 \le C n^{-\beta}Q\,.
\end{multline}
This holds also for the ordinary profile~$F_{N,q}$ in place of~$F$.
\end{proposition}

\begin{proof}
For each successive interval add an independent centered normal of variance~$\epsilon^2 Q^2$, $\epsilon=n^{-3\beta}$, to all prices on its right. This costs at most~$C j\epsilon Q$ in either expectation. Keep each noise attached to its interval.

\step{One move}
Shorten an interval by~$d$ by moving the sites on its left up by~$d$, keeping length at least~$s_*$. Add a fresh centered normal of variance~$2\Gamma d$ to all prices on its right. All noises are independent of the strip. Condition on the existing noises except the original one on this interval, of density~$\varrho$. With conditioned prices the two groups give~$U_A,U_B$ at the new positions, $U_A^d,U_B$ before the move. The spatial change alone is
\begin{equation}\label{h:move}
 \int_\R\varrho(c)(V_0(c)-V_d(c))\,\diff c
   =d\Gamma\,\E[\varrho(\Delta)]
          +O\big(d Q^{-1}\epsilon^{-2}n^{-a_0}\big)\,,
\end{equation}
by~\eqref{R}, since~$Q\varrho(Q\,\cdot)$ has supremum and Lipschitz norms bounded by~$C\epsilon^{-2}$.

The distributional second derivative of~$V_0$ is~$-\operatorname{Law}(\Delta)$. Thus~$V_0*\varrho$ has second derivative~$-\E[\varrho(\,\cdot-\Delta)]$ and fourth derivative bounded by~$\|\varrho''\|_\infty\le C(\epsilon Q)^{-3}$. Evaluate at the fresh normal instead of zero. Taylor expansion through order three and symmetry give the change
\begin{equation}\label{h:noise}
 -d\Gamma\,\E[\varrho(\Delta)]+O\big(d^2(\epsilon Q)^{-3}\big)\,.
\end{equation}

\step{Accumulating the increments}
The leading terms in~\eqref{h:move} and~\eqref{h:noise} cancel. 
… [14957 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:11:36</summary>

````text
<current_time_reminder>It is 2026-12-13 19:11:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:11:41*

````text
exec
await eval(load('k'))(`cat src/08.tex src/09.tex | sed '/^\\\\begin{figure}/,/^\\\\end{figure}/d'`,4750)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Compactness and spatial localization}\label{sec:compact}

Continue to allow the slope~$\theta=\theta_n$ to vary. We use the units~$a,b$ in~\eqref{eq:units}. Both and their reciprocals are uniformly bounded. For a lattice site~$u$ put
\begin{equation*}
 x(u)=P_\theta(u)/(a n^{2/3})\,,\qquad s(u)=u_1/n\,.
\end{equation*}
In this section~$K^{(n)}$ denotes the field~\eqref{eq:Kn} in these coordinates. Denote by~$\widehat K^{(n)}$ the same normalized reward with the strip cost~$D$ replacing~$T$ for endpoints at least two columns apart. On any compact subset of~$\R^4_\uparrow$ the fields differ by~$o(1)$ in probability in supremum norm, by the strip comparison and a union bound over polynomially many pairs.

\subsection{Moving an endpoint}

\begin{lemma}\label{lem:tight}
The fields~$K^{(n)}$ are tight for local uniform convergence. Every limit satisfies~\eqref{eq:regular}.
\end{lemma}

\begin{proof}
Use a box~$|x|,|y|\le R$, $|s|,|t|\le T$, $t-s\ge\delta>0$, with~$R\ge1$. Constants below may depend on~$\delta,T$. Take~$n$ sufficiently large depending on the box, so the physical slopes are bounded. For every finite~$p\ge1$ the~$L^p$ norm at any point in the box is bounded by~$C_p(1+R)^2$. Indeed the point estimate controls the distance from the norm, and Taylor's formula bounds the norm minus the support by~$C R^2 n^{1/3}$.

We claim that moving the first endpoint from~$(x,s)$ to~$(x',s')$ changes the reward in~$L^p$ by at most
\begin{equation}\label{eq:move}
 C_p(1+R)^C\big(|x-x'|^{1/2}+|s-s'|^{1/3}\big)\,.
\end{equation}
The power of~$1+R$ is independent of~$p$. Start with distinct lattice sites~$u,u'$ and common destination~$v$. Set
\begin{equation*}
 l=\max\{2,|u_1-u'_1|,\lceil |P_\theta(u-u')|^{3/2}\rceil\}\,.
\end{equation*}
If the horizontal distance to~$v$ from the earlier site is at most~$4l$, then~$l\ge\delta n/4$ and the point estimate suffices. Otherwise take a column~$3l$ beyond the earlier site. The distances to it from the two starts are between~$2l$ and~$3l$.

Cut a geodesic from each start to~$v$ at its first hit of this column. The chord slopes differ from~$\theta$ by at most~$C R n^{-1/3}$. Use the path bound in Section~\ref{sec:precise} at the actual chord slopes. For~$z\ge1$, outside probability~$C\exp(-c z^\omega)$, the transverse displacements from \emph{either} start to \emph{either} hit are bounded by
\begin{equation}\label{eq:hit}
 C(R+z)l^{2/3}\,.
\end{equation}
Here we used~$l\le C_T n$ and~$|P_\theta(u-u')|\le l^{2/3}$.

Join the other start to each hit and then follow the old suffix. The support terms add exactly. It remains to bound four costs from the starts to the hits after subtraction of their supports. If~\eqref{eq:hit} is at most~$u_* l$, apply~\eqref{eq:window} at scale~$l$ with the reference line through the earlier start. The errors are bounded by~$C(1+R+z)^C l^{1/3}$ with stretched exponential error probability in~$z$. Otherwise~$l\le C(R+z)^3$. There are a
… [13632 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:13:43</summary>

````text
<current_time_reminder>It is 2026-12-13 19:13:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:13:45*

````text
exec
text([load('kroot'),load("k"),load("kf"),load("kr"),load("ff"),load("ffpush"),load("otscheck"),load("registrysync"),load("ffchecklimit"),load("otsboundary1"),load("otsmean1"),load("epfile")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["/home/scott/FPP-exponents/endpoint/checks/limit","async(cmd,max=2300,wait=5000)=>{let r=await tools.exec_command({cmd:\"umask 077; \"+cmd,workdir:load('kroot'),max_output_tokens:max,yield_time_ms:wait});text(r.output); if(r.exit_code!==0)text(r.exit_code??r.session_id)}","async(f,t,append=false)=>await eval(load('k'))(\"cat \"+(append?\">>\":\">\")+\" \"+f+\" <<'__KPROOF__'\\n\"+t.trimEnd()+\"\\n__KPROOF__\")","async f=>(await tools.exec_command({cmd:'cat '+f,workdir:load('kroot'),max_output_tokens:100000})).output","async(cmd,max_output_tokens=3500)=>{let r=await tools.exec_command({cmd:\"source /home/scott/data/fpp-lean/env.sh && \"+cmd,workdir:load(\"ffdir\"),max_output_tokens}); text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}","async(message)=>{if(!/^[A-Za-z0-9.,() /+-]+$/.test(message))throw Error(message); await eval(load(\"ff\"))(`set -eu\n[ \"$(git branch --show-current)\" = main ]\ntest -z \"$(git status --porcelain -- . ':(exclude)research/')\"\ngit fetch -q origin main\ngit diff --quiet HEAD origin/main -- research/ || { echo upstream-research-changed; exit 1; }\ngit merge --ff-only origin/main --quiet\ngit add -- research/\ngit diff --cached --stat | tail -7\ngit diff --cached --check -- research/GUIDE.md research/README.md research/verify.py research/index.json\ngit commit --quiet -m \"${message}\" -- research/\ngit push origin HEAD:main\ngit fetch -q origin main\ngit merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status --short --branch`)}","async(d=load(\"otsbase\"),upgrade=true)=>{let r=await tools.exec_command({cmd:`set -eu; cd /home/scott/FPP-exponents/endpoint; d=${d}\n${upgrade?`if [ ! -f \"$d/verified.json\" ]; then\n (cd \"$d\"; if [ ! -d pending-original ];then mkdir pending-original; cp -p *.ots pending-original/; fi\n if test -f SHA256SUMS.ots.bak; then mkdir -p backup; for f in *.ots.bak; do mv \"$f\" \"backup/$f.$(date -u +%s)\";done;fi\n ../../checks/ots-env/bin/ots --cache ../../checks/ots-cache upgrade SHA256SUMS.ots *.pdf.ots *.tex.ots > upgrade.txt 2>&1 || true; head -10 upgrade.txt)\nfi`:\"\"}\nchecks/ots-env/bin/python checks/verify_receipts.py \"$d\"`,yield_time_ms:1000});text(r)}","async()=>{await eval(load(\"ep\"))(\"python checks/registry.py && cd /home/scott/FPP-fluctuations/research && sha256sum --quiet --check SHA256SUMS && python3 verify.py && /home/scott/FPP-exponents/endpoint/checks/ots-env/bin/python verify.py --receipts && git status --short -- .\")}","async()=>await eval(load(\"ff\"))(\"set -eu; for path in 20261213T175129Z/landscape.pdf 20261213T175129Z/landscape.tex 20261213T182331Z/boundary.pdf 20261213T182331Z/boundary.tex 20261213T190401Z/mean.pdf 20261213T190401Z/mean.tex 20261213T145302Z/planar.pdf; do digest=$(git show origin/main:research/archive/$path|sha256sum|cut -c1-64);grep -F \\\"$digest  archive/$path\\\" research/SHA256SUMS; done; git status --short --branch; git log -1 --format=%H -- rese
… [316 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:13:45</summary>

````text
<current_time_reminder>It is 2026-12-13 19:13:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:13:49*

````text
exec
await eval(load('k'))(`curl --max-time 7 -sSf https://mempool.space/api/blocks/tip/height;echo; cat dependency-review.md;ls;ls ../;ls src;ls mean/src`,2500);text(load("kmap4"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

980016
# Personal checks on the route from the lattice to the directed landscape

Frozen SHA-256 for Planar v3 is 6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584b9e3b9dc49da5d (PDF). This log is for self-review only. No independent review is represented.

## Planar 21, 24–31

* 24. A fixed primary law with atoms poses two separate problems. Erasing primary cycles never raises their price and strictly reduces the secondary price. After erasure the orientation in each layer determines the path from its unoriented edge set. All possible distinct sets have distinct sums on one probability-one event. The label test is a separate primary comparison with at most countably many bad lags. Both tests are needed. In a transfer the unchosen class must be able to use the same displaced path. In 3728–3764 this is guaranteed by testing both classes on both options, so every rival that could change eligibility transfers back. The two sides of the displacement have the same continuation cost relative to this fixed choice of option. The slack threshold $4b_L$ covers $b_L+|v|$.
* 25. For the summation of shell estimates, two partial intervals plus two geometric sequences suffice. A nontrivial backtrack repeats no earlier whole layer. The linear displacement estimate uses the sum of absolute jumps and absorbs the logarithm of this sum. The second difference comparison consumes a small fraction of the deterministic shape. Endpoint continuity only needs a fixed multiple of the radius in this step.
* 21 and 27. In the cylinder the near alternatives are selected before making the downward change. A different record of each first hit is unnecessary because the common control test bounds all visits. After erasure, any original two walks lacking a shared edge still lack one, and their heights on the cuts are unchanged. During projection at a failing large radius the smaller cylinder retains a violation on at least one exterior side. The exterior prices can be lowered only as far as the global optimum. Conditional second moments use the product on the union of the smaller test boxes, all contained in the larger cylinder. The sum over children is bounded with a constant independent of the spacing between scales.
* 26. The strict lower threshold for two disjoint segments is available at a deterministic value by subdividing a fixed range of log probabilities. This avoids any assumption that the distribution function has no jumps. Bounds on the costs of excursions out of the enlarged tube use upper connections and lower bounds before the changes. The paths used in the moment induction for other sites stay feasible after prices are lowered, and their total possible gain is bounded by the decrease in the infimum plus slack. The tests for sites with disjoint boxes are unchanged.
* 28. A cheaper walk in the original layer transports with its prefix label. In the reverse direction, if the optimal prefix has changed label at the tran
… [23755 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:13:50</summary>

````text
<current_time_reminder>It is 2026-12-13 19:13:50 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 19:13:54 UTC

I’ve traced the earlier shape and scale estimates through to the lattice inputs. I’ll now check the main identification argument against the precise hypotheses of the published landscape theorems. That’s where a proof of one-time distributions could fall short of convergence of the whole field.

*Tool call — 2026-12-13 19:13:55*

````text
exec
await eval(load('k'))(`cat src/01.tex src/02.tex; cat status.md; cat ../martingale.md | head -68`,5700)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 10096)
Total output lines: 228

\begin{abstract}
We give a criterion for a random directed metric in one space dimension to have the law of the directed landscape. The main inputs are invariance of Brownian increments, the mean height change at small slopes and a local approximation by increasing functions of independent variables. The proof uses Brownian hitting probabilities. A change at one point of a barrier separates into a left and a right factor. This gives a family of determinant martingales for the KPZ fixed point. We apply the criterion to undirected first-passage percolation on the square lattice, conditional on the estimates specified in Section~\ref{sec:precise}. They imply convergence of the full passage field, in characteristic coordinates, to the directed landscape. In particular the limiting one-point fluctuation of the passage time has the reflected GUE Tracy--Widom law.
\end{abstract}

\section{Introduction}\label{sec:intro}

Consider a long trip across a random medium in the plane. How much does its duration change if we move the departure point, or the destination, or both? We study all these changes in the same environment. The random function that records their joint limit is the directed landscape~$\LL$ of Dauvergne, Ortmann and Vir\'ag~\cite{DOV}.

Give the unoriented nearest-neighbor edges of~$\Z^2$ independent, identically distributed nonnegative weights~$\tau_e$ of law~$\nu$. Write~$T(u,v)$ for the minimum total weight from~$u$ to~$v$. Let~$\mathfrak g$ denote the time constant, given at lattice points by~$\mathfrak g(z)=\lim_{k\to\infty}k^{-1}\E[T(0,kz)]$ and extended by homogeneity and continuity. Put~$g(\theta)=\mathfrak g(1,\theta)$.

The companion manuscript~\cite{P} studies laws with a finite exponential moment. It assumes the atom at the minimum of the support lies below the ordinary bond percolation threshold if that minimum is zero, and below the oriented threshold otherwise. Here we assume the estimates of that manuscript listed in Section~\ref{sec:precise}. They include a comparison with Brownian boundary data in long strips. The proof of the continuum criterion, Theorem~\ref{th:identify}, is independent of those estimates.

For a slope~$|\theta|\le1$ let~$\ell_\theta(z)=g(\theta)z_1+g'(\theta)(z_2-\theta z_1)$ be the tangent to the time constant. Use the scaled coordinates
\begin{equation}\label{eq:coord}
 (x,s)=\left(\frac{u_2-\theta u_1}{a_\theta n^{2/3}},\frac{u_1}{n}\right)\,,\qquad
 (y,t)=\left(\frac{v_2-\theta v_1}{a_\theta n^{2/3}},\frac{v_1}{n}\right)\,,
\end{equation}
and define the reward by
\begin{equation}\label{eq:Kn}
 K^{(n)}(x,s;y,t)=\frac{\ell_\theta(v-u)-T(u,v)}{b_\theta n^{1/3}}\,.
\end{equation}
Interpolate linearly in the transverse coordinates on each pair of columns and then in the column times at fixed transverse coordinates.

\begin{maintheorem}[Planar passage times]\label{th:lattice}
Ass
… [19712 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:13:55</summary>

````text
<current_time_reminder>It is 2026-12-13 19:13:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:13:58*

````text
exec
await eval(load('k'))(`cat src/06.tex; grep -n -A32 -B12 -e 'Theorem 1.3' refs/2412.13032.txt | head -96; cat status.md | tail -15`,4700)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 8684)
Total output lines: 254

\section{Recovering the transition law}\label{sec:fredholm}

We now use the fixed point formula of Matetski, Quastel and Remenik~\cite{MQR}. Its Brownian scattering kernel is a double integral of the tests~$Z_{\lambda,\mu}$. We give the contour argument because the parameters in Proposition~\ref{prop:minors} are real, and a direct exchange of the random Fredholm series and expectation would need a bound uniform in its order.

\subsection{The contours}

Use the upward oriented contour
\begin{equation}\label{eq:contour}
 \mathcal C=\{\sqrt{1+y^2}+\ie y\ \colon\ y\in\R\}\,.
\end{equation}
Along it~$\Rea z^2=1$ and~$\Rea z^3\le C-c|z|^3$. Thus the real parts of the two quadratic terms balance at every spatial anchor.

\begin{lemma}\label{lem:analytic}
For~$h(x)\le M-bx^2$, $Z_{\lambda,\mu}(h)$ extends analytically to~$\Rea\lambda,\Rea\mu>0$, locally bounded uniformly over these barriers. On~$\mathcal C^2$, writing~$a_1=\Rea\lambda$, $a_2=\Rea\mu$,
\begin{equation}\label{eq:complex}
 |Z_{\lambda,\mu}(h)|\le C_b\exp\big((a_1+a_2)M+C(a_1+a_2)^2\big)\,.
\end{equation}
\end{lemma}

\begin{proof}
First take finitely many heights and use~\eqref{eq:Lebesgue}. The integral defines an analytic function on the two right half-planes, by the Gaussian tails for a hit from a high starting point and the exponential weight at~$-\infty$.

Build the barrier from the origin by adding unit intervals alternately on the right and left. The initial contribution is at most~$\exp((a_1+a_2)M)/|\lambda+\mu|$. When adding~$(q,q+1]$ on the right, $q\ge0$, let the previously examined interval be~$[-l,q]$ with~$l\le q+1$. Anchor at~$q$ at height~$z$. The increment is
\begin{equation}\label{eq:cell}
 \exp\big(q(\lambda^2-\mu^2)\big)
 \int_\R A_\lambda(z)\,
   \E_z\left[\exp\big(\mu X(1)-\mu^2\big)\one_{\{\text{hit on the new interval}\}}\right]\diff z\,.
\end{equation}
Here~$\E_z$ starts Brownian motion at~$z$. The left factor weights avoidance of all old heights. If~$\sigma$ is the first hit looking left from~$q$ up to time~$q+l$ and is infinite if there is none, then
\begin{equation*}
 A_\lambda(z)=\exp(\lambda z)
  -\E_z\big[\exp(\lambda X(\sigma)-\lambda^2\sigma)\one_{\{\sigma<\infty\}}\big]\,.
\end{equation*}
This follows by integrating the increments after the hit. On the contour its modulus is at most~$\exp(a_1 z)+\exp(a_1 M)$. A hit on the right requires
\begin{equation*}
 z\le M-bq^2+\sup_{0\le s\le1}|X(s)-z|\,.
\end{equation*}
Integrate in~$z$ first with the Brownian increments fixed. Since~$a_1,a_2\ge1$, the absolute contribution is at most
\begin{equation*}
 C\exp\big((a_1+a_2)M+C(a_1+a_2)^2-a_2 b q^2\big)\,.
\end{equation*}
The left extension has the same bound with~$a_1$ in the last term. Summation gives~\eqref{eq:complex}. On compact subsets of the two half-planes the extra factors are bounded by~$C\exp(Cq)$ and~$a_1,a_2$ are bounded below by
… [15928 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:13:58</summary>

````text
<current_time_reminder>It is 2026-12-13 19:13:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:14:01*

````text
exec
await eval(load('k'))(`sed -n '105,139p' src/06.tex;grep -n -A35 -B15 -e '^Theorem 1.3' refs/2412.13032.txt| head -74`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2424)
Total output lines: 109

\end{equation}
By Lemma~\ref{lem:analytic} both sides are analytic for all parameters in the right half-plane, so the identity holds there.

Apply~\eqref{eq:stop} to any minor of~$A_{R-\sigma}^{h_\sigma}$. In its determinant use one integration variable~$\lambda_i$ per row and one~$\mu_j$ per column. By multilinearity the only random part of the integrand is exactly the expression inside the expectation in~\eqref{eq:stop}. Hence the expected minor is the corresponding minor of~$A_R^f$. The heat term in~\eqref{eq:Q} is deterministic and independent of the remaining time. Expansion in complementary minors gives the same assertion for~$Q$. Since~$R-\sigma\ge\eta$, the contour bounds and the uniform series estimate justify these integrations and summation. We have proved
\begin{equation*}
 \E[\Phi_{R-\sigma}(h_\sigma)]=\Phi_R(f)\,.
\end{equation*}
The advantage of summing before removing the stop is that the sum is a probability. As~$D\to\infty$ the stop eventually equals~$T$ almost surely. Bounded convergence gives
\begin{equation}\label{eq:unstop}
 \E[\Phi_\eta(h_T)]=\Phi_{T+\eta}(f)\,.
\end{equation}

Thus the vector of values of~$\mathfrak h_\eta(h_T)$ at the prescribed points, with an independent landscape, has the law of that for~$\mathfrak h_{T+\eta}(f)$. Let~$\eta\downarrow0$ in this equality in law. The right vector converges by continuity at positive times. On the left, for continuous~$h$ below a parabola, $\mathfrak h_\eta(h)(y)\to h(y)$ almost surely. Indeed the landscape shape bound~\cite[Proposition~2.5]{DZ} gives an error tending to zero on compact sets after adding~$(x-y)^2/\eta$, and its logarithmic growth in~$|x|$ excludes points outside any fixed neighborhood of~$y$ for sufficiently small~$\eta$. Apply this conditionally to~$h_T$. This argument needs no continuity of distribution functions at prescribed thresholds. Continuity of the profiles now gives
\begin{equation*}
 \K_T f\law \mathfrak h_T(f)\,.
\end{equation*}

Use~\cite[Theorem~1.3]{DZ} on rational times for all finite maxima of narrow wedges at rational sites and rational heights. Our operators have the just proved marginals by stationarity. They have independent increments, commute with vertical shifts, and satisfy the required monotonicity since~$g\le\K_{s,u}f$ implies~$\K_{u,t}g\le\K_{s,t}f$ by~\eqref{eq:composition}. At equal times take the identity. The theorem supplies a single directed landscape for these operators. Applying them to single wedges recovers all rational kernel values. Continuity finishes the identification.
\end{proof}

\subsection{The martingales for the KPZ fixed point}\label{sec:converse}

For completeness we check that the hypotheses used to derive the determinant martingales hold for the landscape itself. This also gives an identity for the KPZ fixed point independent of the application to lattice passage times.

\begin{c
… [6266 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:14:01</summary>

````text
<current_time_reminder>It is 2026-12-13 19:14:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:14:04*

````text
exec
await eval(load('k'))(`grep -n -E 'UC0|finite at|identically' refs/2412.13032.txt|head -18;cat src/03.tex`,5100)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

89:         UC0 ∶= {f ∶ R → R ∪ {−∞} ∶ f upper semicontinuous, f ≡/ −∞,           lim sup    ≤ 0},     (2)
91:which is the largest space on which ht is almost surely finite at all positive times, see [SV21,
157:a limiting version of (5). For f ∈ UC0 , the process
206:Let NW ⊂ UC0 be the set of functions f ∶ R → R ∪ {−∞} such that {x ∶ f (x) > −∞} is a finite subset
209:Theorem 1.3. Consider a family of random operators Ks,t ∶ NW → UC0 , s ≤ t ∈ Q such that:
254:Corollary 1.5. In the setting of Theorem 1.3, consider f ∈ UC0 satisfying
260:Suppose that for some s ≤ t ∈ Q, there is a random variable Ks,t f ∈ UC0 such that Ks,t f = ht−s f and
266:in practice Corollary 1.5 can be applied to any function in UC0 .
593:point is finite at all times, which is the space UC0 from (2).
595:f ∈ UC0 if and only if almost surely, ht f (x) < ∞ all x ∈ R, t > 0. Moreover, if f ∈ UC0 then ht f (x)
596:is continuous on the set x ∈ R, t > 0 and almost surely, ht f ∈ UC0 for all t > 0.
600:g ∈ UC0 we have fn ≤ g for all n. Then in the landscape coupling, ht fn (x) → ht f (x) a.s., uniformly
702:The symmetries 1 and 3 above imply that for any f ∈ UC0 and s ∈ R,
797:M ∶ R4↑ → R. Moreover, for any fixed function f ∈ UC0 and any t ∈ R, s ≥ 0, we have that
802:where here the equality in law is as functions in UC0 . Finally, almost surely, for any s < r < t we
807:Lemma 3.2. Let f ∈ UC0 with supp(f ) ⊂ Q and t − s, t ∈ Q. Then hs f ∣Q = (Mt−s,t ◇ f )∣Q .
809:Proof. Let g ∈ UC0 be any function supported on a finite set F ⊂ Q. Take r ∈ Q, r < t − s, and
810:A ⊂ {h ∈ UC0 ∶ h ≥ g} such that P[Lr,t−s (0, ⋅) ∈ A] > 0. Then
\section{One Brownian hitting probability}\label{sec:single}

For~$\lambda,\mu>0$, write~$a=\lambda+\mu$ and set
\begin{align}
 X_{\lambda,\mu}(x)&=B(x)+2\lambda x_-+2\mu x_+\,,\qquad x_\pm=\max(\pm x,0)\,,\nonumber\\
 Z_{\lambda,\mu}(h)&=\frac1{a}\,\E_B\left[\exp\left(a\sup_x
          \{h(x)-X_{\lambda,\mu}(x)\}\right)\right]\,.\label{eq:transform}
\end{align}
Only the auxiliary Brownian motion is averaged here. Indeed, integrating the indicator that~$z+X_{\lambda,\mu}$ hits the hypograph of~$h$ against~$\exp(az)\diff z$ gives~\eqref{eq:transform}. For example, a single wedge of height~$v$ at~$u$ has test value~$a^{-1}\exp(av+u(\lambda^2-\mu^2))$ by the Gaussian moment formula. For~$h(x)\le M-bx^2$,
\begin{equation}\label{eq:tailZ}
 Z_{\lambda,\mu}(h)\le C\exp(a M)\,,\qquad
 0\le Z_{\lambda,\mu}(h)-Z_{\lambda,\mu}(h|_{[-L,L]})
 \le C\exp(a M-c L^2)\,.
\end{equation}
Restriction sets the unlisted heights to~$-\infty$, and we assign the empty barrier value zero. To obtain these bounds sum over unit intervals, using the Gaussian exponential moment at the nearer endpoint and the reflection principle on the interval. Constants may depend on~$b,\lambda,\mu$. In particular~$Z$ is continuous for local uniform convergence with a common upper parabola.

\begin{proposition}\label{prop:one}
For~$h$ parabolically bounded ab
… [12465 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:14:04</summary>

````text
<current_time_reminder>It is 2026-12-13 19:14:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:14:09*

````text
exec
await eval(load('k'))(`cat src/04.tex src/05.tex`,6600)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Changing the height on a short interval}\label{sec:rank}

Fix finite lists~$(\lambda_i)$ and~$(\mu_j)$ of positive parameters. Write~$Z_{ij}=Z_{\lambda_i,\mu_j}$ and take a reference test~$Z_*=Z_{\alpha,\alpha}$ with
\begin{equation*}
 0<\alpha<\min_{i,j}(\lambda_i,\mu_j)\,.
\end{equation*}
A single change of height has a left factor and a right factor. For a rough barrier both factors may vanish at contact. We will compare them to the factors for~$Z_*$ \emph{before} going to contact.

\begin{proposition}\label{prop:rank}
For~$h\in\HH_A$ and~$x\in\R$ there are uniformly bounded coefficients~$v_{ij}(x,h)$ forming a matrix of rank at most one. Suppose~$g_0\le g_1$ are continuous, differ only on~$[x-r,x+r]$, and~$\|g_i-h\|_\infty\le r$ for~$i=0,1$. Then, writing~$\Delta Z=Z(g_1)-Z(g_0)$,
\begin{equation}\label{eq:rank}
 \big|\Delta Z_{ij}-v_{ij}(x,h)\Delta Z_*\big|
       \le \epsilon_A(r)\Delta Z_*\,,\qquad \epsilon_A(r)\longrightarrow0
         \quad(r\downarrow0)\,.
\end{equation}
The modulus is uniform in~$x,h,g_0,g_1$.
\end{proposition}

\subsection{The two sides of a contact}

For a barrier~$g$ on a finite grid~$J\subset[-R,R]$, use a Brownian path~$X$ with Lebesgue measure for its height at zero and independent Brownian increments on the two sides. Denote this measure by~$\mathsf W$. Its description is the same at every anchor by translation invariance of Lebesgue measure and symmetry of the heat kernel. The drift change in~\eqref{eq:transform} gives
\begin{equation}\label{eq:Lebesgue}
 Z_{\lambda,\mu}(g)=\int\one_{\{\exists x\in J\,:\, X(x)\le g(x)\}}
 \exp\big(\lambda X(-R)+\mu X(R)-R(\lambda^2+\mu^2)\big)\,\diff\mathsf W(X)\,.
\end{equation}
For~$x\in J$ and~$\nu>0$ define
\begin{equation}\label{eq:sides}
 H^\pm_\nu(z)=\exp(\nu z)\,
 \PP\big(z+B(s)+2\nu s>g(x\pm s)
      \text{ for all }s>0\text{ with }x\pm s\in J\big)\,.
\end{equation}
Here~$x,g,J$ are implicit. Vary only the height at~$x$. A path newly counted must avoid all other points. Anchoring~\eqref{eq:Lebesgue} at~$x$ therefore gives
\begin{equation}\label{eq:derivative}
 \frac{\partial Z_{\lambda,\mu}}{\partial g(x)}
 =\exp\big(x(\lambda^2-\mu^2)\big)\,H^-_\lambda(g(x))H^+_\mu(g(x))\,.
\end{equation}
The exponential accounts for the two durations~$R+x$ and~$R-x$. Differentiation follows from continuity of finite Gaussian probabilities in the starting height.

\begin{figure}[htb]
\centering
\begin{tikzpicture}[x=1.04cm,y=1cm,font=\small]
 \fill[window!70] (5,-.35) rectangle (5.36,2.52);
 \draw[thin,guide] (0,-.35)--(10.4,-.35);
 \foreach \x/\y in {0/.23, .6/.26,1.1/.67,1.6/.38,2.3/1.05,2.8/.85,3.35/.87,4/1.18,4.55/1.05,5.18/1.64,5.75/1.04,6.35/1.21,6.94/.9,7.36/.45,8.05/.65,8.7/.28,9.3/.34,10.4/.05}{
  \draw[guide!45] (\x,-.35)--(\x,\y);
  \fill (\x,\y) circle(1.15pt);}
 \draw[pathA] (5.18,1.64)--(4.85,1.93)--(4.6,1.63)--(4.35,1.67)--(4.1,1.47)--(3.77,1.74)--(3.5,1.66)--(3.25,1.44)--(3,1.47)--(2.84,1.26)--(2.64,1.31)--(2.35,
… [15634 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:14:09</summary>

````text
<current_time_reminder>It is 2026-12-13 19:14:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:14:13*

````text
exec
await eval(load('k'))(`cat mean/src/01.tex mean/src/08.tex; sed -n '3030,3144p' ../../planar.tex`,5000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 5316)
Total output lines: 242

\begin{abstract}
We give a criterion for convergence of planar first-passage percolation to the directed landscape. In a long strip, put prices on finitely many starting points. Test the saving from having this choice against one further increment of the passage time. We assume that their covariance vanishes after rescaling, together with the estimates through Section~19 of~\cite{P}. The proof recovers the fluctuation scale from a covariance which is additive in the length of the strip. A power bound in the test gives convergence in fixed units and a positive second derivative of the shape, using just one direction and one terminal tilt.
\end{abstract}

\section{One more starting point}\label{sec:intro}

Suppose we know the relative costs of starting a long trip from a list of points on a line. Move beyond the last point. Can the list predict the next cost increment? We show that asymptotically zero conditional mean is enough to identify the joint scaling limit of all passage times. There is also a question of units. We begin with scales defined by the norm and derive the powers of the distance from the test.

Give the unoriented nearest-neighbor edges of~$\Z^2$ independent nonnegative weights of common law~$\nu$ satisfying condition~\textup{(U)} of~\cite{P}. Thus~$\nu$ has a finite exponential moment and the mass at the minimum of the support is below the ordinary bond threshold if the minimum is zero, and below the oriented threshold otherwise. Write~$T$ for passage time, $\mg$ for the time constant and~$g(t)=\mg(1,t)$. We assume the intrinsic estimates of~\cite{P} specified in Section~\ref{sec:input}. In particular~$g$ is differentiable and strictly convex.

Fix~$|\theta|\le1$. Put~$p=g'(\theta)$, $P(z)=z_2-\theta z_1$, $\ell(z)=z_1 g(\theta)+p P(z)$ and
\begin{equation*}
 \en(v)=g(\theta+v)-g(\theta)-pv\,,\qquad
 \dd_\theta(v)=\tfrac12\big(\en(v)+\en(-v)\big)\,.
\end{equation*}
For real~$s\ge1$ define the cost, width and slope scales by
\begin{equation}\label{eq:Q}
 s\dd_\theta(Q_s^2/s)=Q_s\,,\quad Q_s>0\,,\qquad W_s=Q_s^2\,,\qquad u_s=W_s/s\,.
\end{equation}
The subscript on~$Q,W,u$ denotes length. All three depend on~$\theta$. The equation has a unique positive solution since~$\dd_\theta(v)/\sqrt v$ increases strictly from zero to infinity on~$(0,\infty)$.

Let~$D_m(i,j)$ be the minimum cost from~$(0,i)$ to~$(m,j)$ within the strip between the two columns, omitting vertical edges on its faces. Use integers~$m\ge2$ and set
\begin{equation}\label{eq:F}
 F_m(i)=\min_{j\in\Z}\{D_m(i,j)-p(j-i)\}\,,\qquad U_m(i)=F_m(i)-F_m(0)\,.
\end{equation}
The terminal credit uses the exact tangent throughout. Choose one sequence of integers~$M_n$ with~$M_n/n\to\infty$ and write
\begin{equation}\label{eq:X}
 X_n(i/W_n)=U_{M_n}(i)/Q_n\qquad(i\in\Z)\,,
\end{equation}
with linear interpolation. Thus~$X_n$ has centered increments. In the
… [17150 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:14:13</summary>

````text
<current_time_reminder>It is 2026-12-13 19:14:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:14:23*

````text
exec
await eval(load('k'))(`sed '/^\\\\begin{figure}/,/^\\\\end{figure}/d' mean/src/02.tex; sed '/^\\\\begin{figure}/,/^\\\\end{figure}/d' mean/src/03.tex`,4100)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Estimates on the lattice}\label{sec:input}

Here are the precise inputs from the companion manuscript~\cite{P}. We state them in the units of~\eqref{eq:Q}. Write~$Z$ for a variable with a uniform stretched exponential tail, $\PP(Z>v)\le C\exp(-c v^\omega)$ for~$v\ge1$. We take~$Z\ge1$. The variable, the positive constants~$c,C$ and the exponent~$\omega>0$ may change at each use. All estimates are uniform on the bounded slope intervals in question. We put~$h_s=\nearest{s\theta}$, rounding ties by the same rule throughout.

\paragraph{The norm and the scales.}
We assume strict convexity, differentiability of~$g$ with locally~$1/2$-H\"older derivative, and the doubling estimate of~\cite[Theorem~18.1]{P} for the measure~$\diff g'$. The estimates of~\cite[(6.5), Theorem~14.1, Corollary~18.3]{P} give~$Q_s\ge c s^{1/4}$, and for~$s\ge r\ge1$
\begin{equation}\label{eq:growth}
 1\le Q_s/Q_r\le\sqrt{s/r}\,,\qquad
 c(s/r)^{\beta_-}\le Q_s/Q_r\le C(s/r)^{\beta_+}\,,\quad
 0<\beta_-\le\beta_+<1/2\,.
\end{equation}
In particular~$u_s$ is nonincreasing and tends to zero at a power rate. For some~$1<\alpha_-\le\alpha_+<\infty$ and~$0<v\le w\le u_*$,
\begin{equation}\label{eq:shape}
 \en(\pm v)\asymp\dd_\theta(v)\asymp v\big(g'(\theta+v)-g'(\theta-v)\big)\,,\qquad
 c(w/v)^{\alpha_-}\le\frac{\dd_\theta(w)}{\dd_\theta(v)}
 \le C(w/v)^{\alpha_+}\,.
\end{equation}
We will use~$s\en(z/s)\le C(1+|z|/W_s)^{\alpha_+} Q_s$ as in~\cite[(19.4)]{P}. We also assume the cheap crossing estimate~\cite[(14.2)]{P}. For large integers~$n$,
\begin{equation}\label{eq:cheap}
 \PP\big(T(0,(n,h_n))<ng(\theta)-c Q_n\big)\ge c\,.
\end{equation}

\paragraph{Uniform costs.}
Write~$D(u,v)$ for the strip minimum between its two endpoints and~$T(\pi)$ for the cost of a walk, with multiplicity. We use~\cite[Proposition~18.4, Lemmas~19.1--19.2]{P}. For all walks starting in any given rectangle of side lengths~$s,W_s$ in coordinates~$(u_1,P(u))$, their displacements~$z$ satisfy
\begin{equation}\label{eq:walk}
 \ell(z)-T(\pi)\le C\big(Z+(z_1)_+/s\big)Q_s-c|P(z)|/Q_s\,.
\end{equation}
In~\eqref{eq:walk} we have the stronger tail~$\PP(Z>v)\le C\exp(-cv)$. We can prescribe the terminal rectangle instead. For each fixed pair of bounded physical slope with columns at least two apart, $0\le D-T\le Z$. Finally take a time window of length~$8s$, $s\ge2$, and a line of slope~$\theta$. Denote the vertical offset of~$u$ from the line by~$Y(u)$. Uniformly for all pairs in the window with~$l=v_1-u_1\in[s,4s]$ and~$|w|=|P(v-u)|\le u_* l$, and for either~$S=T$ or~$S=D$,
\begin{equation}\label{eq:window}
 |S(u,v)-\mg(v-u)|\le\eps l\en(w/l)
        + C_\eps Q_s\left(Z+\log\left(2+\frac{|Y(u)|+|Y(v)|}{W_s}\right)\right)^{C_\eps}\,.
\end{equation}
Here~$\eps>0$ is arbitrary and fixed, and~$u_*$ may be decreased.

\paragraph{Paths and profiles.}
We use~\cite[Proposition~19.3 and Theorem~19.4]{P}. For free geodesics to~$(m,h_m)$ and for minimizers of~$F_m(0)$, a
… [9939 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:14:23</summary>

````text
<current_time_reminder>It is 2026-12-13 19:14:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:14:31*

````text
exec
await eval(load('k'))(`cat program.md|head -80`,2550)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 4348)
Total output lines: 20

2026-12-13 17:08 UTC. User wants 1+1 KPZ scaling limit planar FPP. Stop other projects. Earlier frozen TeX left untouched. Treat all earlier claims as assumptions with exact labels when possible. Major idea (personal proposal in this turn, check exhaustively). Work max-plus, variance 2 Brownian stationarity. Normalize parabola -x^2/t, reverse action U* B(x)=inf_y B(y)-K_t(x,y), mean current H(0)-H'(0)=t slope^2/4 on variance-two BM of any drift. Need tightness of K, spatial locality (also from microscopic coupling), independent time slabs, uniform moment parabolic tails and this one Brownian preservation law. Show universality via MQR scattering. For barrier f bounded above by M-c x² define Z_{λ,μ}(f)=Lebesgue height Brownian integral testing B hits hypograph, weighting e^{λ B(-R)+μ B(R)-(λ²+μ²)R}, R→∞. For real λ,μ>0 equivalent 1/(λ+μ) E exp((λ+μ) max_x (f(x)-B(x)-2μ x_+-2λ x_-)). KPZ evolution K*f=H. AIM e^{-(λ³+μ³)t/3} Z(H_t) continuous martingale for every real pair AND every minor (sum rates).
1. Single transform: small t=ε³, use exact max-plus duality ∃y B(y)≤K*f(y) iff ∃x B'(x)≤f(x). B' also BM modulo height. Change in weights between endpoints H=B vs H'=B' is via boundary local currents. Factorize by finite range independence through tiny buffers (r=ε^{2-small}) with 5+ independent subsegments: expand exp of tilted B' increments through cubic, some untouched subsegment, hence factorizes out boundary even when tilting. Need integrate common height variable first. For fixed real λ,μ obtain boundary multiplier C_L(λ)C_R(μ)+o(t). Compute universal C via λ+μ=0 (opposite weights) yields product=1, and derivative in μ there gives expected current at origin under homogeneous input slope -2λ = tλ². Use polynomial identity coefficients over bounded real λ,μ, no complex errors. Can apply to *compact* input f then extend by monotone convergence. Or exact via locality for fixed t and long buffer with infinitesimal analytic tilts. Need exponential moments of short kernels only on high side, current negative via fast one-point slow bound. Can localize/truncate. 
2. Higher minors via quadratic covariation of these continuous martingales. For t step condition past and reveal independent small spatial cells of K using lattice approximate construction. On high event changing each cell affects output on only short interval I; factor difference of Z via Brownian Markov into product incoming and outgoing factors, integral over crossings, rank-one to relative o(1). Uniform projective continuity via monotonicity and coupling conditioned BM over/above a deterministic barrier from z,z' (nonnegative difference ≤z'-z). Need no explicit rate: microscopic product independent entries and positive association of all real Z imply total quadratic variation energy measured by sum over successive reveals is exactly Var(Z_{base}), finite as integrate
… [7186 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:14:31</summary>

````text
<current_time_reminder>It is 2026-12-13 19:14:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:14:43*

````text
exec
await eval(load('k'))(`ls refs; cat ../book/tests/check_local_logic.py | head -130; tail -10 ../stamps.md`,1600)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

1701.00018.pdf
1701.00018.txt
1812.00309.pdf
1812.00309.txt
2412.13032.pdf
2412.13032.txt
"""Small finite tests of the transfer and first-success arguments. These
exercise their scalar and permutation logic only, without any FPP hypotheses."""
from itertools import product

# Each bit records the orientation of a different pair of sites in an annulus.
# The same orbit occurs with every fixed choice of unordered pairs of weights.
N = 4
X = range(2**N)
swap = [2**k - 1 for k in range(N,0,-1)]
# Invariance under all swaps at or below j is exactly constancy on
# each of the 2**j possible patterns of exterior bits.
masks = [range(1 << (1 << j)) for j in range(N)]
def first(x, gates):
 for j, g in enumerate(gates):
  if (g >> (x >> (N-j))) & 1:
   return j
 return N
def apply(x,gates):
 j=first(x,gates)
 return (x ^ swap[j],j) if j<N else (x,j)
tested=0
for gates in product(*masks):
 images=[apply(x,gates) for x in X]
 # A permutation on each orbit preserves the product law, because the
 # points of a finite orbit of these swaps are equiprobable.
 assert len({y for y,_ in images})==len(X)
 for x,(y,j) in enumerate(images):
  assert images[y]==(x,j)
 tested+=1
print('First success:',tested,'families,',tested*len(X),'applications on four nested swaps')
# A control with invariance under the current swap alone fails.
# At 00 the first event is true and sends 00 -> 11.
# At 10 it is false and the second event sends 10 -> 11.
def broken(x): return x^3 if x in {0,3} else x^1
assert broken(0)==broken(2) and broken(broken(2))!=2

# Class minima and translated prices have been subtracted in (24.21).
# Units are half of b_L. Include prices far below the ordinary minimum
# as well as unconstrained pairs outside the comparison window.
excess=(-100,-7,-3,-2,-1,0,1,2,3,4,5,8,9,10,101,float('inf'))
twin=[(x,y) for x in excess for y in excess if x==y or min(x,y)>8]
def inspect(a,b,v,e):
 # Retain low eligible values, including values below the lower truncation.
 # At a tie the B branch is selected.
 best = min(a,b+v)-min(0,v)
 return best if best<=2 and ((a<b+v)==e) else None
tested=0
for (a,ap),(b,bp),v,e in product(twin,twin,range(-2,3),[0,1]):
 assert inspect(a,b,v,e)==inspect(ap,bp,v,e)
 # Ordinary near tests used to locate the cutoff in both directions.
 if a<=2 or b<=2:
  assert (a<b+v)==(ap<bp+v)
  assert (a==b+v)==(ap==bp+v)
 tested+=1
print('Eligible values and rival labels:',tested,'pairs of cases including infinities and tied values')
14:53:02 UTC planar-v3 129pp corrected version of planar-v2 after dropping orphan lines 4956-4959 (page 113). Timestamp batch B24 with 4 calendars load("otsplanar3"). Verified 610ac5f829d204d4e56170028a7efce199ae2fc7 in origin/main. All 55 archived pairs. B22 in 979989 on both explorers, continue to upgrade upon receipt availability.
15:03 UTC guide links 47 matched comments to v1 & v3 with v3 pages derived via SyncTeX, 285a084cac6f72afb3729f3ccf2470a71b824376 pushed and verified.
… [3019 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:14:43</summary>

````text
<current_time_reminder>It is 2026-12-13 19:14:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:14:50*

````text
exec
await eval(load('k'))(`sed -n '3484,3608p' ../../planar.tex; sed -n '5300,5350p' ../../planar.tex|head -60`,2800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3654)
Total output lines: 176

Put~$s=(m-i)L$. Since~$\mv-|q|\ge c_0>0$, for each fixed entrance~$y$ and~$u\ge0$, with probability at least~$1-C\exp(-cu)$ every layered walk from~$y$ to any exit~$w$ satisfies
\begin{equation}\label{i:escape}
 T(\pi)-q(w-y)-s\psi(p)\ge c|w-y|-Cs-u\,.
\end{equation}
Indeed project onto the lattice and use~$\mu(s,w-y)\ge\mv|w-y|$. If~$|w-y|\le c_1(s+u)$, with~$c_1$ small, nonnegativity suffices after increasing~$C$. Otherwise a violation requires a downward deviation of order~$s+u+|w-y|$ by~\eqref{b:tail}, summable over~$w$. The same estimate holds in any consecutive layers.

Apply~\eqref{i:escape} from each of the finitely many starts. It bounds~$D_i^J(y)-\delta y$ below by a positive linear function of~$|y|$ minus a random constant with all moments. Applied from~$y$ with~$u$ increased by~$C_1\log(2+|y|)$, and summed over~$y$, it bounds~$H_i(y)+\delta y$ below by
\begin{equation*}
 -Cs-C_1\log(2+|y|)-U\,,\qquad \PP(U>u)\le C\exp(-cu)\,.
\end{equation*}
Thus only finitely many heights can compete at a given cost. For fixed ends, erase cycles in each layer. The resulting paths project to simple paths since each cut vertex has degree one in its layer. By~\eqref{b:length} only finitely many such paths have bounded cost. Prescribed paths give the upper moment bounds by~\eqref{b:pres}.

\step{Selection}
Erasure strictly decreases secondary cost. Among primary minimizers it suffices to look at walks no longer than the secondary cost of any one such minimizer. There are finitely many from the permitted starts. For a simple crossing the set of ordinary edges determines the walk. In each layer it is a path oriented from the left face to the right, and the transitions are prescribed. Distinct finite edge sets have different secondary sums almost surely, by conditioning on one edge in the difference and taking a countable union. This works even when the primary law has atoms.

A suffix of a selected walk must minimize the pair of costs for its own start and terminal problem, since it can be replaced there. This comparison applies at a vertex within a layer as well. Two such minimizing suffixes have the same edges and hence coincide, with the direction now fixed by the common start.
\end{proof}

All these assertions concern countably many sites and finite walks. A minimum and its choice are measurable by enumerating the walks, taking the infimum of primary costs, then the infimum of secondary sums on the attaining set and the first attaining index. Use fixed defaults on exceptional sets. The conclusions persist under any countable list of changes whose output laws are absolutely continuous with respect to the product law.

We use~$b$ for the lag in these coordinates. When we move the starts of~$A$ down by~$d$, the term~$\delta y$ in~$D_0^A$ changes by~$-\delta d$, so the lag~$c$ of Section~\ref{h:sec} corresponds to~$b=c+\delta d$. 
… [8350 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:14:50</summary>

````text
<current_time_reminder>It is 2026-12-13 19:14:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:14:57*

````text
exec
await eval(load('k'))(`ls ../book; cat ../planar-check.md |tail -40; ls ../review;sed -n '135,260p' ../../planar.tex|head -60`,1400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

BRIEF.md
NOTATION.md
SPINE.md
STYLE.md
assemble.py
audit
edit
freeze
layout
long
notes
out
run.sh
save
src
tests
tmp-prev
cat: ../planar-check.md: No such file or directory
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
 \PP\big(|T(0,z)-\mu(z)|>C v^2 |z|^{1/3}\big)\le\exp(-v)\,.
\end{equation}
The boundary of the limit shape is uniformly convex and~$C^{2,\gamma}$ for some~$\gamma>0$.
\end{maintheorem}

The constants depend only on~$\nu$. Uniform convexity means that the curvature is bounded below by a positive constant. We assume no regularity of the limit shape.

\clearpage
\thispagestyle{plain}
\tableofcontents
\clearpage
\markboth{1\enspace Introduction}{}

\subsection{The shape and the size of the fluctuations}

Why should the exponent governing a random distance say anything about the smoothness of a deterministic curve? Put~$g(t)=\mu(1,t)$ for~$t\in\R$. Consider three destinations on the same vertical line. Start with~$(n,nt)$ and move the endpoint up or down by~$w$. The average increase in the time constant is
\begin{equation}\label{intro:second}
 n\dd_t(w/n)\,,\qquad \dd_t(u)=\tfrac12\big(g(t+u)+g(t-u)\big)-g(t)\,.
\end{equation}
The average removes the linear cost of changing direction. The remaining quantity is nonnegative by convexity. It makes sense even on a flat segment or at a corner (Figure~\ref{fig:chord}).

\begin{figure}[htb]
\centering
\begin{tikzpicture}[x=1cm,y=1cm,font=\small]
 \begin{scope}
  \draw[thin,guide] (0,-.36)--(0,2.77) (4.38,-.36)--(4.38,2.77);
  \fill[window!70] (0,1)--(4.38,2.49)--(4.38,-.03)--cycle;
  \draw[pathA] (4.38,2.49)--(0,1)--(4.38,-.03);
  \draw[pathB] (0,1)--(4.38,1.23);
  \node[markpoint] at (0,1) {};
  \node[left] at (0,1) {$0$};
  \foreach \y/\textlabel in {2.49/{nt+w},1.23/{nt},-.03/{nt-w}}{
    \node[markpoint] at (4.38,\y) {};
    \node[right] at (4.46,\y) {$\textlabel$};}
  \draw[guide,thin,<->,>=Stealth] (0,-.57)--(4.38,-.57);
  \node[fill=white,inner sep=2pt] at (2.19,-.57) {$n$};
 \end{scope}
 \begin{scope}[xshift=9.75cm]
  \draw[guide,thin] (-2.72,-.3)--(2.72,-.3);
  \foreach \x/\y/\slope in {-2.15/1.26/{t-u},0/.2/t,2.15/2.5/{t+u}}{
    \draw[trace] (\x,-.3)--(\x,\y);
    \node[below] at (\x,-.3) {$\slope$};}
  \draw[pathA] (-2.15,1.26) .. controls (-.71667,-.56667) and (.71667,-.15333) .. (2.15,2.5);
  \draw[pathB] (-2.15,1.26)--(2.15,2.5);
  \foreach \x/\y in {
… [1136 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:14:57</summary>

````text
<current_time_reminder>It is 2026-12-13 19:14:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:15:00*

````text
exec
await eval(load('k'))(`cat ../review/errata.md |head -35; sed -n '1,166p' ../review/brownian.md`,1600)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2556)
Total output lines: 20

2026-12-13. Open corrections and deliberate precision improvements for the integrated paper. Source snapshots in research/index.json.
1. Portal v1 Lemma 2.2 display in line 150: the endpoint displacement is at most j(D1+1)W_s. The full span need not obey that exact inequality because a stopped piece can visit both signs of P before a cut. Replace span_P(π) there by |P(z)|, z the displacement; get the simple path endpoint inequality, extend by loop erasure, then split at two extrema and sum as already indicated in v1. Alternatively cost argument gives span ≤(j+1)(D1+1)W_s via two boundary pieces. Conclusion unchanged. Include explicit change in Portal v2 and unified manuscript.
2. Ties v1 line 141, upper connection in any strip for arbitrary two opposite heights requires s≥2 (when s=1 and vertical face edges omitted, distinct heights are disconnected). Used only at large s. State s≥2 explicitly. Other uses involving prescribed costs at s bounded check this.
3. Gates statement original hypotheses item 3 W1 uses variant at ±h whose proof is given in Section 7 after use in Lemma 3.2. Move variant there. No circularity. 
4. Response 5.1 alternate length tilt averaging vs Profiles 4.2 single-join proof; state the single join separately. 

2026-12-13 08:07. New section after curvature; actually obtain the Brownian approximation as a theorem from Propositions 4.2 + Lemma 3.1 Response at ordinary horizon S=mL with m∈[M,2M). Normalize n=k^20,Q=Q_n,W=Q²~n^2/3 after curvature, p=g'(t). 
1. Variance parameter. Let κ=κ_{n,t} after (R), bounded between c,C by pressure at 0. For every m, q on inward side or equal p, use Gaussian replacement for two prices u=0,v=0 at - or +[W] and 0, plus ordinary profile approximation (join). For centered diff, E|F_{S,q}(w)-F_{S,q}(0)|=2 sqrt(κ w/π)+O(n^-β Q) at that and all w~W. Coupling horizons for nearby n=k^20 windows: S divisible by two L impossible! Use ordinary profiles at different horizons via tilt sandwich at common earlier r using monge, below. Thus compare κ_{n,t} also with limit D(t) using same underlying sequence of tilt p. Uniform dyadic ratios give convergence at rate. Lipschitz comparison in p at same horizon: for q≥p, G_{N,q}(j)-G_{N,q}(i) ≤ G_{N,p}(j)-G_{N,p}(i), i<j, G_{N,p}=F_{N,p}−p·. By Monge optimal terminal q(i) high relative p(j) gives interchange; otherwise directly compare own endpoints to optimize with other's slope to bound G_q(j)-G_p(j)≤−(q−p)y_{p,j}≤−(q−p)y_{q,i}≤G_q(i)-G_p(i). E gap exact (q-p)(j-i) via stationarity. Hence |E|F_{S,p}(w)-F_{S,p}(0)|−E|F_{S,q}(w)-F_{S,q}(0)||≤2|q-p|w. Choose n depending |p−q| balancing n^−β and √W |p−q| giving Hölder continuous variance parameter D(t)=2 lim κ_{n,t}. 
2. Coupled horizon comparison. Fix S large, |t|≤1, w≤c S^{2/3}. Compare G^±=G_{S,p±δ}, δ=S^-1/3 log^D S, bracketing G_N at larger horizon N≥2S or pinned strip point to (N,y), 
… [3450 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:15:00</summary>

````text
<current_time_reminder>It is 2026-12-13 19:15:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:15:07*

````text
exec
text((await tools.web__run({search_query:[{q:'site:arxiv.org directed landscape universality characterization 2026 KPZ fixed point Brownian invariance first passage percolation 2026 scaling limit'},{q:'site:arxiv.org 2026 FPP optimal fluctuations undirected planar first passage percolation one third upper bound KPZ law'},{q:'site:arxiv.org joint convergence Busemann process directed landscape stationary horizon Busani 2026 Seppalainen Sorensen'}],response_length:'medium'})))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Characterization of the directed landscape from the KPZ fixed point (https://arxiv.org/abs/2412.13032)
citeturn198academia0 [wordlim: 200] Published: 2.0 years ago; Title: Characterization of the directed landscape from the KPZ fixed point ... We apply this framework to prove convergence to the directed landscape for a range of models, some without exact solvability: asymmetric exclusion processes with potentially non-nearest neighbour interactions, exotic couplings of ASEP, the random walk and Brownian web distance, and directed polymer models.
Title: Characterization of the directed landscape from the KPZ fixed point
Authors: Duncan Dauvergne, Lingfu Zhang
Date: Tue Dec 17 15:51:18 2024

We show that the directed landscape is the unique coupling of the KPZ fixed point from all initial conditions at all times satisfying three natural properties: independent increments, monotonicity, and shift commutativity. Equivalently, we show that the directed landscape is the unique directed metric on $\mathbb R^2$ with independent increments and KPZ fixed point marginals. This gives a framework for proving convergence to the directed landscape given convergence to the KPZ fixed point. We apply this framework to prove convergence to the directed landscape for a range of models, some without exact solvability: asymmetric exclusion processes with potentially non-nearest neighbour interactions, exotic couplings of ASEP, the random walk and Brownian web distance, and directed polymer models. All of our convergence theorems are new except for colored ASEP and the KPZ equation, where we provide alternative proofs.--------------------------------------------------------------------------------
The directed landscape in half-space (https://arxiv.org/abs/2604.10020)
citeturn198academia1 [wordlim: 200] Published: 8 months ago; Date: Sat Apr 11 04:21:33 2026

We prove that two half-space models in the KPZ universality class, exponential last-passage percolation and a family of Poisson-avoiding metrics generalizing colored TASEP, converge to a common scaling limit. ... As part of our analysis, we characterize the half-space directed landscape in terms of the half-space KPZ fixed point, and prove convergence of geodesics.
Title: The directed landscape in half-space
Authors: Duncan Dauvergne, Lingfu Zhang
Date: Sat Apr 11 04:21:33 2026

We prove that two half-space models in the KPZ universality class, exponential last-passage percolation and a family of Poisson-avoiding metrics generalizing colored TASEP, converge to a common scaling limit. This scaling limit is the directed landscape in half-space, a random directed metric in the half-plane indexed by a parameter which determines the strength of the boundary interaction. As part of our analysis, we characterize the half-space directed landscape in terms of the half-space KPZ fixed point, and prove convergence of geodesics. We also give an explicit construction of joi
… [19782 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:15:08</summary>

````text
<current_time_reminder>It is 2026-12-13 19:15:08 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 19:15:14 UTC

The published [Dauvergne–Zhang theorem](https://arxiv.org/abs/2412.13032) does give the joint coupling needed here. It requires the one-time **profile law for every finite rational combination of starting points and heights**. Section 6 targets exactly that family, and the composition law gives the required monotonicity. I’ll focus next on whether the Brownian input can be derived independently of the late Planar argument.

*Tool call — 2026-12-13 19:15:39*

````text
exec
await eval(load('kf'))('dependency-review.md',String.raw`
## Planar 2–20 and 22–23

* 2–3. The light edge threshold for a heavy edge used by a geodesic may be below the upper end of a bounded law. The proper pattern condition from Jacquet must hold for the raised law as well. A small upward transfer preserves the usefulness inequality and a positive atom or interval of heavier edges remains. In the contact argument two contacts strictly separated relative to their arrival-time difference are incompatible with planar embedding after contracting the three arms. For Dijkstra's algorithm the decision to transfer an edge is made at its first finalized endpoint before the edge is read. A countable set of price lags is excluded separately.
* 4–5. The change on the thin set uses a mixture and an estimate on the second moment. In the fast tube comparison the one-path and two-disjoint-path bounds are separated by a strict gap in exponential rate. The unused edges supplied by the two-label exploration make the trial suffix feasible. The amplification recurrence has an elementary polynomial bound for each fixed problem to start the iteration.
* 6–9. A record sequence controls the ratios with every smaller length. The normalized lag is deliberately larger than the ratio of the actual width to the square of the amplified cost. Adding the two gradient identities shows that the expectation of the square of the sum vanishes. Independence of remote tubes then rules out a random spatial displacement in the degenerate limit. Gluing costs in the central chord uses a fixed subdivision count before increasing it. The second-moment confinement estimate requires a positive density of heavy edges, not just the norm lower bound.
* 10–13. Changes of supporting vector are summable over scale ratios even before a power bound for strict convexity. The ray test protects both winners. A common outgoing piece is exposed only after hitting the indicated side of the band. In the integration by parts for the lag and the moving pin, the total change of the difference of the two prices along the line is controlled by Monge ordering. The first choice of length growing slower than the logarithm gives decay faster than every power of the logarithm. This is the improvement that allows the later fixed choice.
* 14–17. The deterministic plane on the cheap crossings is obtained by concatenation and short connectors. For the random projections, positive association and disjoint occurrence give opposite inequalities. Local finiteness together with absence of deterministic atoms prevents intersections of two independent copies. A deterministic zero pair forces superadditivity on its translated line by Monge. The lower bound on transverse motion then rules out the compressed set of low-cost passages. The final block argument compares two different powers of the fixed block count before taking the large-scale limit.
* 18–20. Comparing with the trial at half the slope offset bounds ratios of nearby masses of the second derivative measure. The walk estimate uses disjoint bad pieces and the sum of absolute jumps, first for simple paths and then after erasing loops. Small mean of the flat problem is impossible by concatenating independent greedy strips and using the variance bound with exponent strictly below one half. The dyadic endpoint estimates also work at a bounded scale ratio. In the many-path estimate the partition must be made after sorting heights. The negative exponential moment uses the positive mean.
* 22–23. The smoothing and translation errors in the replacement argument are of orders $n^\beta(\epsilon^{-2}n^{-a_0}+\epsilon^{-3}d/W)$ with $\epsilon=n^{-3\beta}$. Both are small at a suitable power. Tilt comparisons use the same second derivative function at a given length before comparing at the next length. Successive approximations have summable errors. The slope chart extends by reciprocity and reflection.

## Full coupling in Landscape

Theorem 1.3 of Dauvergne–Zhang (arXiv 2412.13032v3) takes the marginal law for each finite rational combination of narrow wedges at each pair of rational times. It does not require the joint law over initial conditions. The nonempty finite supports match their class NW, by their (2). The bound by a parabola puts the output in UC0. The order implication in item 3 is an immediate consequence of variational composition, including the identity when the first two times agree. Time interval independence and commutation with vertical shifts are available simultaneously. For one wedge one recovers each kernel value without taking any limit of approximating profiles.

This review records the issues considered. It is not a full verification of all estimates.
`,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:15:39</summary>

````text
<current_time_reminder>It is 2026-12-13 19:15:39 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:16:01</summary>

**Deriving the asymptotic constant**

**Deriving translation covariance**

</details>

*Tool call — 2026-12-13 19:16:08*

````text
exec
await eval(load('k'))(`cat ../review/marks*md 2>/dev/null|head -15; cat ../marks-check.md|head -32; cat ../exchange-check.md | head -32;cat ../response-check.md|head -25`,2200)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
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
… [2603 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:16:08</summary>

````text
<current_time_reminder>It is 2026-12-13 19:16:08 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:16:28</summary>

**Checking covariance monotonicity**

**Analyzing gradient dependence**

</details>

<details><summary>Reasoning summary — 2026-12-13 19:16:44</summary>

**Checking covariance signs**

</details>

*Tool call — 2026-12-13 19:16:45*

````text
exec
await eval(load('k'))(`head -27 ../martingale.md;curl --max-time 7 -sSf https://mempool.space/api/blocks/tip/height;echo`,1700)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

2026-12-13 04:21 New effort spatial Brownian. In any scaling limit F centered stationary increments of tilted long flat at scales W=Q². N uniform. For ordered compact starting groups A,B with costs and gap h. H(F;A)=inf A+F. R=1/2∂gap E(H_A−H_B)^2 bounded positive by Dijkstra. IF R constant irrespective of A (B point) then differentiation wrt heights of A implies E[(F(y)−F(x)) f(F(z)−F(x),z≤x)]=0 by varying y≥x. Thus F continuous martingale (also reverse), stationary increments. If R independent given lag (lag density), ∂gap E min(H_A,H_B+c)=−κ E[tie], directly forces Gaussian. Need proof via regeneration at branch. 

Finite average R_h(A,B;r) over fixed h ≪r (marginal E response to gap change) bounded. For thin time ε(r), restricted strips with disjoint paths for A and B give exact average R_h forward on new random entrance inputs plus errors exp(-ε^-c)*r/h. For high/low extremal sequences, only need compare with probability much larger than this error, via forcing small d moves along cheap tubes in many independent thin slabs. Group support diameter may be L times gap. Aim contract via regenerating (moving center toward targets without long horizontal excursions). Hard because Markov support expands unconditionally and movement error proportional to 1/h. 

Idea restrict only interface gap g'=(1-d)g, supports allowed unbounded on far sides. At h fixed, R_h inputs of very large diameter relative g may actually have gap response dominated scale ≫h where merger happens. Transfer to smaller scales via growth of geodesic widths. 

Need comparison R(merged A0,A1;B)−R(A0;B) when A1 inactive w.h.p. equals Cov((A0−A1)_+, B(y+h)−B(y))/h. Cauchy gives p^.5/√h. Key improve via averaging other *spatial translations* on scale where competition independent. Could use spatial covariance smoothing from BV and Ward for pair-selection. 

Observation R_h fixed h can always split into R_{h/k} subgaps. h large compared to instantaneous gap supports helps error. Markov active state can keep h/g ratio small via discretization. 

Idea bypass fixed configurations via harmonic observable of randomness *paths chosen by actual mergers*. Need R(A,B) carried by selected pair and path overlap. 

NEW idea negative association of increments of tilted F_N. For x1<x2≤x3<x4, a given edge at fixed environment sensitivity of F along x S_e=1 if edge used, contiguous interval of starts by planarity. Thus (S2−S1)(S4−S3)≤0. For two-sample differences at edge fixed others, S_e indicator of interval? integrated threshold may be unimodal (not rectangle), differences of two rising slopes same sign. Need single edge switch threshold contiguous *unimodal heights*. Mixed environments covariance via interpolation challenging. Need explore exact NA via planar switching. If NA, linear variance growth + CLT by blocked independence approximation and monotone convergence, uniform in slopes and lengths via stationary limits. 

Directed vertex recursion F
… [2647 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:16:45</summary>

````text
<current_time_reminder>It is 2026-12-13 19:16:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:16:51*

````text
exec
await eval(load('k'))(`cat ../review/pressure.md |head -16; cat ../newangle.md|head -14;cat ../routes.md|tail -10`,1500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4085)
Total output lines: 33

2026-12-13 07:25. Own second pass from equations. Scope response + profiles, frozen at Exchange v1.
Direct citations, own comparison (IDs by checks/review/cites.py). No Lean status. 
- response-1,2,3 + profiles-1,2,3,4 qualitative inputs, ordinary bounds. Only need strict convexity+C1 and useful law prior. Profile citation to corridors as history only. 4-7, response regularity vs enlarged chart comparison, profiles-5:10 scale estimates rely on Intrinsic A,B, Power B + Regularity §§2-4 (Theorem A remainder not needed). R positive unique by strict convexity and d(u)~μ_v|u| at infinity. Shift reciprocal comparison at t=±1 and in [1,2] via swapping and rounding: |[s|t|]/|t|−s|<1/2 for integral s and |t|>1. r real comparisons follow d centred mass, bounded lengths compact. Shrink u_{2s} uniform gives power ratio <.5. 
- profiles-11:15 estimates adapted in situ. Coarse estimates at each dyadic scale use ordinary stretched tail and length bound. Triangle at intermediate point z on primal geodesic w.r.t. distant y forces defect μ(z)−ℓ_y(z)=O(r^.9) by supporting inequality and approximating all pairs. C1,1/4 -> support continuity at rate O(r^-.02), sums along doubled radii, inverse continuous by strict convexity. Free at endpoint local controls only needed in plane; strip at start for tilted free. Simple minimizing path cannot enter final column earlier, each site deg1. Profile simultaneous estimates fixed faces. Connecting tree height spread ∼W_s/2^j at length s/2^j: slope perturb O(u_s) except rounding, fluctuations scale ≤C 2^−.1j Q_s by slope comparison + growth; exponential union over O(2^j) edges. Uniform v exception at bounded scales direct exponential. 
- response-8:11 and esp. 12-14 use Profiles 2,3,4.2 for m≤2 n^(1+ζ)/L vs n^4 there, redo concatenation explicitly §5. L^1/64 m=O(n^(.05+ζ+.95/64))≤n^(1/12). Chord slope ≤2 uniformly as cost error o(L). Tilt averaging telescope k/M ~ n^-ζ times Q_N/Q≤C n^(ζ/2). Seam final charged lag sign computed independently, exact as given. α boundary counts harmless, product layer shift depends on past only. Assignment change integrated with φ uses c=b−δd for lower start moved down; suffix residual price −δY. 
- Gaussian movement transfers j ordered gaps with original fixed Gaussian attached to each gap, conditioned on all other old and fresh noises, kept additive original price data. Width stays in domain, gap s≥ceil n^-a0 W. Space change positive by (R) in signed integral; derivative V_0''=−Law U_A−U_B with parentheses, cancels, fourth derivative bound by sup φ''. Total n^(7β−a0)+n^(10β−.01)≤Cn^-β. Common values subtracted at end need mean zero only, not independence. 
- response-15:18 Profiles 4.1 allows any centered Hӧlder-process with fixed constants, including σ=0. Piecewise linear interpolation. Localizations on small annuli A u_n≤c and remote A W>cn: negative lower tails absorb 
… [3041 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:16:52</summary>

````text
<current_time_reminder>It is 2026-12-13 19:16:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:16:59*

````text
exec
text(await tools.web__run({search_query:[{q:'"stationary horizon" KPZ convergence multipath invariants Busemann speed process directed landscape joint scaling limits 2026 preprint multiple directions convergence Skorokhod'}],response_length:'short'}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

Scaling Limit of Multi-Type Invariant Measures via the Directed Landscape (https://academic.oup.com/imrn/article/2024/17/12382/7727191)
citeturn199search0 [wordlim: 200] Published: 2.4 years ago; Crawled: last month; This paper studies the large scale limits of multi-type invariant distributions and Busemann functions of planar stochastic growth models in the Kardar–Parisi–Zhang (KPZ) class. We identify a set of sufficient hypotheses for convergence of multi-type invariant measures of last-passage percolation (LPP) models to the stationary horizon (SH), which is the unique multi-type stationary measure of the KPZ fixed point. Our limit theorem utilizes conditions that are expected to hold broadly in the KPZ class, including convergence of the scaled last-passage process to the directed landscape. ... The joint distribution of finitely many Busemann functions/jointly stationary measures for Brownian (BLPP), exponential, geometric, and Poisson LPP, the Poisson lines model, and the Seppäläinen–Johansson (SJ) model, all converge, in the sense of finite-dimensional projections, to the SH under scaling around an arbitrary direction of curvature of the shape function. ... It is an open problem to show convergence of the ASEP speed process to the SH on the space |$D({\mathbb{R}},C({\mathbb{R}}))$|⁠.
--------------------------------------------------------------------------------
Scaling limit of multi-type invariant measures via the directed landscape (https://arxiv.org/abs/2310.09284)
citeturn199academia12 [wordlim: 200] Published: 3.2 years ago; This paper studies the large scale limits of multi-type invariant distributions and Busemann functions of planar stochastic growth models in the Kardar-Parisi-Zhang (KPZ) class. We identify a set of sufficient hypotheses for convergence of multi-type invariant measures of last-passage percolation (LPP) models to the stationary horizon (SH), which is the unique multi-type stationary measure of the KPZ fixed point. Our limit theorem utilizes conditions that are expected to hold broadly in the Kardar-Parisi-Zhang class, including convergence of the scaled last-passage process to the directed landscape.
--------------------------------------------------------------------------------
The Annals of Probability (https://www.imstat.org/publications/aop/aop_52_1/aop_52_1.pdf#page=4)
citeturn199search13 [wordlim: 200] Published: 2.9 years ago; THE STATIONARY HORIZON AND SEMI-INFINITE GEODESICS IN THE DIRECTED LANDSCAPE ... It was first introduced by the first author as the diffusive scaling limit of the Busemann process of exponential last-passage percolation. ... We show that SH is the unique invariant distribution and an attractor of the KPZ fixed point under conditions on the asymptotic spatial slopes. ... This creates two distinct families of coalescing geodesics in each Ξ direction. ... The TASEP speed process. ... (2016). ... Attractor, Brownian motion, Busem
… [11508 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:17:01</summary>

````text
<current_time_reminder>It is 2026-12-13 19:17:01 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:17:19</summary>

**Exploring variance-defect tensorization**

**Checking branch-derivative comparison**

</details>

*Tool call — 2026-12-13 19:17:20*

````text
exec
await eval(load('k'))(`head -12 ../separating-check.md;sed -n '3610,3694p' ../../planar.tex`,1600)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2587)
Total output lines: 97

# Separation lower proof scalar, own review v1, 2026-12-13

Frozen separating-v1.tex, SHA, inventory. First pass, no independent review or external distribution. Small clarity edits for v2. Relies on growth.tex.

* Uniform directional estimate at any point in a bounded-tolerance route (both sides, even near faces). Macroscopic horizontal by nonnegative Euclidean excess and tilted costs absent. Dyadic straightening down from one longer side, compare opposite to it. m,M deterministic, strip error r^.96. Overhang if wrong shifted square wins destination far below A path: compact disjoint prefix and translated label strict B, downward ray argument gives two route points same longitudinal up to O(1), conflict forces failed regularity at √R_* or larger. Implies E_p(C R_*), integrated loss by erasure radius C(r+R_*) times stretched-exponential failure. Near-copy loss bounded only O(1) from J(C_b). Transfer uses old distance paths, their locally identical length measures on open agreement regions and remaining arclength bounded per unit label. No assumption of existence of Borel scalar minimizers.
* Conditional product of hybrid ω^A when freezing exterior: predictably reading original-vs-independent choices inside any finite set, square with independent pair unread until label determined. Old exterior not conditioning on labels or on competing optimal paths. Hybrid law on interior conditional on exterior hence ordinary. Erasure lemma applies by conditioning on fixed p,c first and retaining only possible extensions satisfying old contact. Strict witnesses survive at time D(p)−(4M+4)d_0 before first visit by deterministic bypass. Near either face no problem when far from sources.
* Fine annular test Z_j cover rotated chords at dyadic length u by rectangles of transverse width c w(u), longitudinal length c u w(u)/(J w(r)); sin ≤ C J w(r)/u. Number polynomial and norm sum ∑(u/r)^ρ J^-τ log(2Jr/u). Independence across dyadic annuli after coloring. Multiplicity bound gives L^-A for any fixed A via B large, independent of fixed k. This beats polynomial erasure J(C D_*) even D_*≈L^1000000. Powers τ,ε=.001 small enough vs ρ=.01 and (1−β)/2=.15. 
* Greedy chord summation across annuli, uniform Y path excess through transverse maximum bounded by chord straight and error. Geodesic containment via m,M. Fine alignment through z: triangle excess test along doublings, divide by D_*^−.01+2^{2ε|j-i|}w(r_j)/r_j, summable 2^{ε range} terms even with angular feedback power τ/2. Uniform bound independent of k. For r~ks, seed D_*^-κ≤w(l)/l since l≤k L^4000. Old Q and P_* both near-optimal within bounded tolerance. 
* At c in fixed length interval, Q changes type at a unique coordinate except null plateau levels. Through strict A after switch obtain strict A route with near total cost. Rectangular patch ahead of translated path in transverse direction b
… [3516 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:17:20</summary>

````text
<current_time_reminder>It is 2026-12-13 19:17:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:17:40</summary>

**Formulating energy dissipation identity**

</details>

*Tool call — 2026-12-13 19:17:41*

````text
exec
await eval(load('k'))(`cat ../support-ideas.md |head -15;tail -4 ../martingale.md; curl --max-time 7 -sSf https://mempool.space/api/blocks/tip/height;echo`,900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 1145)
Total output lines: 11

2026-12-13 01:41 For useful law with exp moment (U) universal contact now done (corridors). New external source same author's FPP-Geodesics verified GITHUB remote Git and web, extracted checks/references/geodesics.txt/paper. Theorems C,D apply every law with exp moment and mass at minimum <1/2 (including every continuous). Therefore (G2) lower quadratic+differentiable applies in DENSE set of directions via maximizing small parabola from below on interval or full measure of NORMAL angles via a.e. derivative of inverse derivative g' on dual intervals.
For non-differentiable corners: can remove differentiability in support.tex if p_{±} both satisfy |p|<μ_v and expose at t0. When Q/w has positive subsequential limit choose asymmetric penalties φ_1(v)=w/Q[(μ_v−δ)√(v²+λ²)−p v], φ_2(v)=w/Q[(μ_v−δ)√(v²+λ²)+p v]; κ=δ, both φ≥(1−δ w/Q)|v| since p±Q/w secant. Apply same derivative balance, pressure via vertical trim at endpoints. Final upper by direct vertical free connection cost μ_v w|X|+o(Q) uniform all bounded X,Y (ordinary concentration). δ↓0, λ↓0. If Q/w→0, p may approach p_± slope touching another facet or boundary ±μ_v. Interior away enough for localization via extension for all off-axis |Y−X| up to cn; if far |j−i−tN|≥cn, deterministic gap relative p via coercivity f≥|y|−2 and Q/w vanishing yields excess ≥ (Q/w)n≥sqrt n? W large D→0, Q/w≥n^{-1/3} at central scales, at D near n^-1/18 Q≥n^1/2 / w, so n Q/w≥ n^.55 always, union possible. Thus no exposure needed for p_± if |p|<μ_v. p_±=±μ_v if g affine from t0 to infinity, can choose different coordinate axes depending p (e1,e2 or diagonal) with transverse norm gap by choosing direction outside facet. 
Current plan support.tex for (G2) first, Gamma via …245 tokens truncated… (w y/λ) v, so original coordinates for all pair/cell estimates (r+ρ y,y) with ρ=w v_1/(n λ)→0. N/(λ n)→h, j≈γ/λ N where γ second coord of (1,t). Linear form ζ. Compact-window p test trimming, pressure via same-face vertical, endpoint caps connectors. Far shape bound F(r,y)≥c |y|−C r by convexity testing |y|=4r, f≈; for far |w y|≥c n gives physical excess ≥ c(Q/w) (n+|wy|), tail n(Q/w)^2≥n^1/15 from size. Uniform sum over infinite grids with slack −(|X|+|Y|)/4. No need lower exposed except symmetric. 

Corollary sharp strip fixed point coalescence shifted endpoints: if paths (a,b) and (a',b') a≤a',b≤b' share v, then all intermediate paths through v via Monge cross property and sector uniqueness for fixed target (ordered subtree leaves). Thus central core labels contiguous along monotone pairs. For endpoint shifts r≤W, P(no common segment crossing central half)≤C r/W by stationarity counting bounded M central classes. Lower? may use supremum shifts larger than W, chaining requires label equivalence relation for central crossings. 

Core cut choices early [a,b] with last a before first b, late [c,d] first d af
… [632 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:17:41</summary>

````text
<current_time_reminder>It is 2026-12-13 19:17:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:17:50*

````text
exec
await eval(load('k'))(`tail -39 ../martingale.md; sed -n '2650,2715p' ../../planar.tex|head -60`,2400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4736)
Total output lines: 99

New note directions.tex: U all useful, every interval I length l, m=σ(I), θ=m/l, N_I=C/(l m²). For n≥N_I, Q³/n comparable effective inverse density w/σ(B), w=Q²/n, ν=1/Q. Since w ν²=1/n and σ(B)≈ν. Then ∫_I sd³ dσ≈n l and ∫_I sd^-3 dt≈m/n; sup over n reciprocal weak(1) via Hardy-Littlewood centered maximal. Q(n,t) comparable on B and w≤l, disjoint Vitali. Cubic average error and L³ normal sampling. Good uniform Frostman compact in each I with sd≈(n/θ)^1/3 simultaneous. Hausdorff bounds exceptional directions using σ(B) ≈ 1/Q and variable dimension via Hölder blowup sets dt_p~(1/p)^η. derive: χ high ≥χ0>1/3, Q≥n^χ' with χ'<χ0 ⇒ w=Q²/n ≥(1/Q)^{1/χ'−2}. σ(B)≤C w^{χ'/(1−2χ')}; image in normal dim≤(1−2χ')/χ'. For χ low ≤χ0<1/3, w≤(1/Q)^{1/χ'−2} gives σ(B)≥c w^{χ'/(1−2χ')}, slope exceptional dim≤χ0/(1−2χ0). At a.e. t Lebesgue and p normal, if derivative exists zero/finite determine lim Q³/n ~2/g'' (0→∞) resp 2 t'_p (0→0). 

Renew all-direction effort after directions-v1. Key observable D_p^q(x,y)=F^p(y)−F^p(x)−F^q(y)+F^q(x)≥0 mean (q−p)(y−x). Goal triple E D_p^q(0,1) D_q^r(1,2) ≤ C δ³. On triple event lags giving ordered optima, three disjoint geodesic arms, relations to line ensemble, determinant from angular Palm. Explore triple Dijkstra, BKR, affine geodesic tree. 

New approach: queue operation Q(F,G)=G+inf_{z≥x}(F−G)(z) for independent stationary slope profiles F^p,G^q. Under common propagation K, maybe Q(F*K,G*K) ≤/≥ Q(F,G)*K via Monge. Derivative order can yield inequalities analogous Burke for general FPP. Aim compare coupled ordered profiles at Palm with independence or derive subadditive variation. 

Queue inequality exact A(f,g)=g+inf_{z≥x}(f-g)(z) largest ≤f ordered relative g ⇒ KA ≤ A(Kf,Kg) by Monge preservation. Workload f−A nonnegative mean ~1/δ for independent pair. Apply common K in time; rights order established after natural scale n_δ≈δ^−2/(t(q)−t(p)). Need show total workload dissolution takes δ^−3. 

Audit corridors fine. NEW natural-scale contact bound needed to construct branch Palm local weights and IIC. Enlarge definition contact at columnized x, window L longitudinal, w_L=Q_L² transverse, cost Q_L. Use requirement ∃ strict A and B optimizers reaching near-spacetime points with remaining good tails U+H Q_L, and central path U+Q_L. J normalized by L W_L Q_L should be bounded uniformly by fresh rare fast crossing via BK and intrinsic lower+upper. Need erasure preserving candidate privilege near tube up to enlarged allowance ~(Q_R,R,W_R) vs earlier C R. 

New promising tractable theorem! Sharp linear coalescence probability via uniform disjoint geodesic count from interval of size W_s. If k disjoint paths with endpoints in fixed compact box, d_s all costs ~Q, use disjoint occurrence for cheap crossings. p=P(cheap at threshold C Q) maybe near one but need exponential in k for adaptive rare high costs. Tric
… [6586 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:17:50</summary>

````text
<current_time_reminder>It is 2026-12-13 19:17:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:17:58*

````text
exec
await eval(load('k'))(`cat mean/plan.md |head -12;curl --max-time 7 -sSf https://mempool.space/api/blocks/tip/height;echo`,900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 3051)
Total output lines: 12

2026-12-13 18:44 UTC. Proposed third argument for same scaling task. Frozen earlier sources untouched. New paper working outside repo. Need final self-review, compare exact reference labels, PDF inspect, hash, timestamp, archive new papers only. Memory if compacted. No subagents.

Aim Mean Theorem A conditional on early Planar P §§1–19 only (use P6.1 14.1 18.1,18.3,18.4 19.1–4), one direction θ, one deterministic M_n/n→∞, exact tilt p=g'. No P22 except as source for mean hypothesis, no shape or power assumed except intrinsic estimates. X_i=(F_M,p(i)-F_M,p(0))/Q_n, position i/W_n, W=Q², u=W/n, n d_sym(u)=Q. Test (M) E[(X_y−X_x)(min_{i≤x}(f_i+X_i)−X_x)]→0 for every finite fixed ascending spatial list x_i≤x<y with fixed prices incl anchor x, actual rounded sites. Equivalent to price insensitivity of increment with first moment, stronger conditional indicator via differentiation. Qualitative: set σ_n²=E[X_{floor W}²], a_n=(σ_n²/2)^{1/3}, b_n=a_n². Then bounded above/below, and full DL K=(ell-T)/(b_n Q_n), trans a_n W_n, time n. eθ(vu_n)/d(u_n)→v², Q_{rn}/Q_n→r^{1/3}. May have slowly varying factors. Necessity follows like [B] Boundary Lemma5.1. All statements apply to varying θ_n. Power form: for one fixed θ, N_n=ceil(n^{1+ζ}) or comparable, (M) ≤C n^-δ for all integer y>x≥max supp f in [-2W,2W] arbitrary finite f. Then σ_n→σ at power rate, Q_n³/n→2κ>0, g''(θ)=1/κ via symmetric difference and one-sided convex secants. No tilt interval. Uniform over θ gives C^{2,γ} via finite κ and finite σ with poly Lipschitz in p,θ. Absolute σ rate, curvature identification via additive response, no power for Q until uniformity. This is a new derivation independent of P22.15 and P23, not a derivation of the new M assumption solely f…2151 tokens truncated…attice. R cutoff W_s A error superpoly in A using localized D. Qualitative result gives κ_s/Q_s³→ b³/σ^4 *4α_1=1/2, uniform along θ. Approx invariance of Y_s on polynomial boxes in arbitrary price expected min: replace terminal BM by independent F_M via quantitative Gaussian price estimate. Cut composition with s + M approximates F_{s+M} via first hit at s, strip 19.1 and root 19.3, compare to F_M by horizon, all uniform. Approx κ_{s+t}=κ_s+κ_t+O(s^-c Q_s³) for comparable: choose R=A W_s, A=s^ε. Independent strips approximate D_{s+t} with D_t(0)+G up to O(s^ε); absorb rounding R and h_s+h_t−h_{s+t}. Replace ΔB² by ΔY² by exact locality trick above. Compare Cov(G,ΔY²) to same with independent BM via three coordinates ((min -K_s+Y°),Y_R°,Y_-R°), clip |·|≤A² normalized. Conditional on K_s hit localization suffices. Expectations of min arbitrary prices for those 3 and anchor 0 within O(s^-c) imply product moments via smoothing joint upper orthants and layer cake. κ_∞=lim κ_s/s exists at power rate >0 by dyadic doubling and comparable additivity (limits L_m=lim κ_{2^k m}/2^k, L_{m+n}=L_m+L_n for 
… [633 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:17:58</summary>

````text
<current_time_reminder>It is 2026-12-13 19:17:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:18:09*

````text
exec
await eval(load('k'))(`ls ../../ | head;cat ../routes.md|head -4`,400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

aperture.pdf
aperture.tex
boundary.pdf
boundary.tex
channels.pdf
channels.tex
checks
contact.pdf
contact.tex
corridors.pdf
# Working routes, 2026-12-12

Sources. Repo nitromannitol/FPP-variance at revision listed in frozen-v1. The endpoint target is for the passage time from the point source, with time constant subtracted, not just for flat initial data. To pass from flat to nondegenerate point-to-point fluctuations one should use spatial fluctuations of point-to-line potentials with a smooth deterministic terminal cost at the macroscopic scale, or a terminal strip with one fixed location, and the strip estimates of AB.


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:18:09</summary>

````text
<current_time_reminder>It is 2026-12-13 19:18:09 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 19:18:18 UTC

Shortening the strip gives independent approximations for distant increments. That controls their squares, but the error for the increments themselves is still too large to prove the conditional mean test. So far this route still needs the exchange argument. I’m checking whether the same estimates give a stronger joint limit for passage differences to distant destinations.

*Tool call — 2026-12-13 19:18:18*

````text
exec
text(await tools.web__run({open:[{ref_id:'https://arxiv.org/abs/2203.13242'},{ref_id:'https://arxiv.org/abs/2310.09284'}],response_length:'short'}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

[2203.13242] The stationary horizon and semi-infinite geodesics in the directed landscape (https://arxiv.org/abs/2203.13242)
citeturn200view0 [wordlim: 200] Crawled: today; Content type: text/html; Source: open({"ref_id":"https://arxiv.org/abs/2203.13242","lineno":null}); Total lines: 169
L0: 【0†Search】 【1†Submit】 【2†Donate†info.arxiv.org】 【3†Log in】
L1: 
L2: Search arXiv [Input: Search papers by title, author, abstract, or ID...] [Input] [Input]
L3: 
L4: Press Enter to search · 【4†Advanced search】
L5: 
L6: # Mathematics > Probability
L7: 
L8: [Submitted on 24 Mar 2022 (【5†v1】), last revised 13 Oct 2023 (this version, v8)]
L9: # Title:The stationary horizon and semi-infinite geodesics in the directed landscape
L10: 
L11: Authors:【6†Ofer Busani】, 【7†Timo Seppäläinen】, 【8†Evan Sorensen】
L12: 
L13: View a PDF of the paper titled The stationary horizon and semi-infinite geodesics in the directed landscape, by Ofer Busani and 2 other authors
L14: 
L15: 【9†View PDF】 【10†HTML (experimental)】
L16: > Abstract:The stationary horizon (SH) is a stochastic process of coupled Brownian motions indexed by their real-valued drifts. It was first introduced by the first author as the diffusive scaling limit of the Busemann process of exponential last-passage percolation. It was independently discovered as the Busemann process of Brownian last-passage percolation by the second and third authors.
L17: We show that SH is the unique invariant distribution and an attractor of the KPZ fixed point under conditions on the asymptotic spatial slopes. It follows that SH describes the Busemann process of the directed landscape. This gives control of semi-infinite geodesics simultaneously across all initial points and directions.
L18: The countable dense set $\Xi$ of directions of discontinuity of the Busemann process is the set of directions in which not all geodesics coalesce and in which there exist at least two distinct geodesics from each initial point. This creates two distinct families of coalescing geodesics in each $\Xi$ direction. In $\Xi$ directions, the Busemann difference profile is distributed like Brownian local time.
L19: We describe the point process of directions $\xi\in\Xi$ and spatial locations where the $\xi\pm$ Busemann functions separate.
L20: Comments:  | v8: Accepted version. To appear in Annals of Probability. The appendices contain some proofs that are omitted from the published version
L21: Subjects:  | Probability (math.PR)
L22: Cite as:  | 【11†arXiv:2203.13242】 [math.PR]
L23:    | (or 【12†arXiv:2203.13242v8】 [math.PR] for this version)
L24:    | 【13†https://doi.org/10.48550/arXiv.2203.13242†doi.org】 arXiv-issued DOI via DataCite
L25: Journal reference:  | Annals of Probability, 52(1) (2024), 1-66
L26: Related DOI (Digital Object Identifier):  | 【14†https://doi.org/10.1214/23-AOP1655†doi.org】 DOI(s) linking to related resources
L27: ## Submission history
L28: 
L29: From: Evan Sorensen [【15†view emai
… [8793 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:18:20</summary>

````text
<current_time_reminder>It is 2026-12-13 19:18:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:18:27*

````text
exec
await eval(load('k'))(`for id in 2203.13242v8 2310.09284v4; do if test ! -f refs/$id.pdf; then curl -sSfL --max-time 22 https://arxiv.org/pdf/$id -o refs/$id.pdf;fi; pdftotext -layout refs/$id.pdf refs/$id.txt; done; grep -nE 'Theorem [235]\\.|Busemann function|point-to-point|finite-dimensional' refs/2203.13242v8.txt |head -44;grep -nE 'Theorem [23]\\.|Skorokhod|open problem' refs/2310.09284v4.txt |head -36`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

26:                                                   the ξ± Busemann functions separate.
59:                                           Key words and phrases. Brownian motion, Busemann function, coalescence, directed landscape, Hausdorff dimension,
68:with the recent construction of individual Busemann functions by Rahman and Virág [RV21].
74:1.2. Semi-infinite geodesics and Busemann functions. In growth models of first- and last-
78:uniqueness and coalescence. Since the work of Hoffman [Hof05, Hof08], Busemann functions have
101:coalesce almost surely. This allowed [RV21] to construct a Busemann function for a fixed direc-
103:an independent construction of a Busemann function and semi-infinite geodesics, again for a fixed
112:reason is that the space is fully continuous. Another difficulty is that Busemann functions in DL
132:the diagonal, this process also converges to the SH, in the sense of finite-dimensional distributions.
146:satisfied by the Busemann process (Theorem 2.1). Our invariance result is an infinite-dimensional
170:all the possible configurations of non-unique point-to-point geodesics, along with the Hausdorff
173:ξ 7→ Wξ (y, s; x, s) = limt→∞ [L(y, s; tξ, t) − L(x, s; tξ, t)], which is exactly the Busemann function in
178:discrete set instead of on a set of Hausdorff dimension 12 (Theorem 5.5(iv) and Remark 5.6).
181:(Theorem 2.10(iii)). Up to the removal of an at-most countable set, this Hausdorff dimension 12 set
210:of the Busemann function in a fixed direction. Our results do not rely on [GZ22b]. After charac-
214:and 6.1(ii)), we use results about point-to-point geodesics from [BGH22] and [DSV22]. A result
215:from [Dau22] implies Lemma B.4 and the mixing in Theorem 5.3(ii).
218:correspondence [O’C03, OY02]. We also use results on point-to-point geodesics in [BGH22, DSV22]
224:ble without further definitions: Theorem 2.1 (proved in Section 3) on the unique invariance and
225:attractiveness of SH under the KPZ fixed point, Theorem 2.5 (proved in Section 7.2) on the global
226:structure of semi-infinite geodesics in DL, and Theorem 2.10 (proved in Section 8.3) on the fractal
228:tion 3 proves Theorem 2.1. Section 4 summarizes the results of [RV21] that we use as the starting
238:of geodesics. This culminates in the proof of Theorem 2.5. Section 8 develops the theory of random
239:measures for the Busemann process, culminating in the proof of Theorem 2.10. Section 9 collects
396:Theorem 2.1. Let (Ω, F, P) be a probability space on which the stationary horizon G = {Gξ }ξ∈R
422:Remark 2.2. Theorem 5.1(viii) in Section 5 states that the Busemann process is a global attractor
426:data h at time t, match those of the Busemann function in direction ξ. To prove Theorem 5.1(viii),
427:we first independently prove the attractiveness (and therefore uniqueness) of Theorem 2.1, then
429:is used in the proof of Theorem 5.1(viii).
432:finite-dimensional distributions, G is the unique invaria
… [5138 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:18:28</summary>

````text
<current_time_reminder>It is 2026-12-13 19:18:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:18:33*

````text
exec
text(await tools.web__run({search_query:[{q:'eternal solutions directed landscape all directions classification KPZ fixed point Busemann process 2026 arXiv'},{q:'directed landscape exceptional directions limits horofunction boundary stationary horizon competition interface eternal solution mixtures arxiv'}],response_length:'short'}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

Classification of the eternal solutions and multiple coalescing shocks in the KPZ fixed point (https://arxiv.org/abs/2605.26048)
citeturn201academia12 [wordlim: 200] Published: 6 months ago; Title: Classification of the eternal solutions and multiple coalescing shocks in the KPZ fixed point ... Date: Mon May 25 17:10:48 2026 ... The resulting evolution of the KPZ fixed point exhibits a shock at each of the boundaries between the different Busemann functions.
--------------------------------------------------------------------------------
Shocks, instability, and the twenty networks of infinite geodesics in the Directed Landscape (https://arxiv.org/abs/2604.12963)
citeturn201academia13 [wordlim: 200] Published: 8 months ago; Date: Tue Apr 14 16:57:03 2026 ... We describe the geometric structure of the instability region and give a detailed and precise analysis of its interplay with the shock structures of the two eternal solutions. ... Along the way, we obtain a complete classification of all possible configurations of semi-infinite geodesics emanating from arbitrary space-time points, in the directed landscape--the random environment in which the KPZ fixed point evolves.
--------------------------------------------------------------------------------
The Martin boundary of the Directed Landscape (https://borowiecki.dev/abs/2605.21366)
citeturn201search0 [wordlim: 200] Published: 6 months ago; Crawled: last month; > Abstract:In the directed landscape, the Martin boundary coincides with the horofunction boundary. ... Moreover, every eternal solution can be expressed as a max-plus convex combination of countably many Busemann functions. ... Cite as:  | arXiv:2605.21366 [math.PR]
--------------------------------------------------------------------------------
The Martin boundary of the Directed Landscape (https://arxiv.org/abs/2605.21366)
citeturn201academia14 [wordlim: 200] Published: 6 months ago; In the directed landscape, the Martin boundary coincides with the horofunction boundary. ... Moreover, every eternal solution can be expressed as a max-plus convex combination of countably many Busemann functions.
--------------------------------------------------------------------------------
Classification of the eternal solutions and multiple coalescing shocks in the KPZ fixed point (https://aixiv.online/abs/2609.01499)
citeturn201search1 [wordlim: 200] Published: 6 months ago; Crawled: 3 months ago; [Published 2026-05-25 on arXiv; indexed on aiXiv 4 Sep 2026]

# Classification of the eternal solutions and multiple coalescing shocks in the KPZ fixed point ... As a result, we show that the Busemann process gives a spectral decomposition of eternal solutions of the KPZ fixed point analogous to that for Hamilton-Jaccobi equations. ... Comments:  | 43 pages, 3 figures; We update our main theorem to Theorem 1.4 to show that there is a homeomorphism between the space of all eternal solutions and 
… [13631 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:18:34</summary>

````text
<current_time_reminder>It is 2026-12-13 19:18:34 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:18:49</summary>

**Proving lower inclusion**

</details>

*Tool call — 2026-12-13 19:18:49*

````text
exec
text(await tools.web__run({open:[{ref_id:'https://arxiv.org/abs/2605.21366'},{ref_id:'https://arxiv.org/abs/2605.26048'}],response_length:'short'}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.8 seconds
Output:

[2605.21366] The Martin boundary of the Directed Landscape (https://arxiv.org/abs/2605.21366)
citeturn202view0 [wordlim: 200] Crawled: yesterday; Content type: text/html; Source: open({"ref_id":"https://arxiv.org/abs/2605.21366","lineno":null}); Total lines: 162
L0: 【0†Search】 【1†Submit】 【2†Donate†info.arxiv.org】 【3†Log in】
L1: 
L2: Search arXiv [Input: Search papers by title, author, abstract, or ID...] [Input] [Input]
L3: 
L4: Press Enter to search · 【4†Advanced search】
L5: 
L6: # Mathematics > Probability
L7: 
L8: [Submitted on 20 May 2026 (【5†v1】), last revised 15 Oct 2026 (this version, v3)]
L9: # Title:The Martin boundary of the Directed Landscape
L10: 
L11: Authors:【6†Firas Rassoul-Agha】, 【7†Mikhail Sweeney】
L12: 
L13: View a PDF of the paper titled The Martin boundary of the Directed Landscape, by Firas Rassoul-Agha and Mikhail Sweeney
L14: 
L15: 【8†View PDF】 【9†HTML (experimental)】
L16: > Abstract:In the directed landscape, the Martin boundary coincides with the horofunction boundary. We show that functions in this boundary are precisely the eternal solutions possessing a spatial growth rate, and that the minimal Martin boundary is given by the Busemann functions. Moreover, every eternal solution can be expressed as a max-plus convex combination of countably many Busemann functions.
L17: Horofunctions are exactly those eternal solutions that admit a representation in terms of at most two Busemann functions with a common growth rate. As a consequence of instability, not all horofunctions are Busemann functions, and the Martin boundary is strictly larger than its minimal part.
L18: Comments:  | 28 pages. New part (d) in Theorem 3.27
L19: Subjects:  | Probability (math.PR); Dynamical Systems (math.DS); Metric Geometry (math.MG)
L20: MSC (Mathematical Subject Classification) classes:  | 60K35, 60K37, 60J50, 31C35, 35F21
L21: Cite as:  | 【10†arXiv:2605.21366】 [math.PR]
L22:    | (or 【11†arXiv:2605.21366v3】 [math.PR] for this version)
L23:    | 【12†https://doi.org/10.48550/arXiv.2605.21366†doi.org】 arXiv-issued DOI via DataCite
L24: ## Submission history
L25: 
L26: From: Firas Rassoul-Agha [【13†view email】]
L27: 【5†[v1]】 Wed, 20 May 2026 16:29:06 UTC (39 KB)
L28: 【14†[v2]】 Tue, 1 Sep 2026 15:46:56 UTC (41 KB)
L29: [v3] Thu, 15 Oct 2026 19:29:12 UTC (43 KB)
L30: 
L31: Full-text links:
L32: 
L33: ## Access Paper:
L34: 
L35: View a PDF of the paper titled The Martin boundary of the Directed Landscape, by Firas Rassoul-Agha and Mikhail Sweeney
L36: 
L37:   * 【8†View PDF】
L38:   * 【9†HTML (experimental)】
L39:   * 【15†TeX Source】
L40: 
L41: 【16†view license】
L42: ### Current browse context:
L43: 
L44: math.PR
L45: 
L46: 【17†< prev】   |   【18†next >】
L47: 
L48: 【19†new】 | 【20†recent】 | 【21†2026-05】
L49: 
L50: Change to browse by:
L51: 
L52: 【22†math】
L53: 【23†math.DS】
L54: 【24†math.MG】
L55: 
L56: ### References & Citations
L57: 
L58:   * 【25†SciX†scixplorer.org】
L59:   * 【26†Google Scholar†scholar.go
… [8924 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:18:52</summary>

````text
<current_time_reminder>It is 2026-12-13 19:18:52 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:19:09</summary>

**Deriving dyadic straightness bounds**

**Bounding dyadic geodesic visits**

</details>

*Tool call — 2026-12-13 19:19:13*

````text
exec
await eval(load('k'))(`for id in 2605.21366v3; do if test ! -f refs/$id.pdf; then curl -sSfL --max-time 22 https://arxiv.org/pdf/$id -o refs/$id.pdf;fi; pdftotext -layout refs/$id.pdf refs/$id.txt; done; grep -nE '^Theorem|^Definition|^Proposition|^Corollary|^Lemma' refs/2605.21366v3.txt|head -60;curl --max-time 7 -sSf https://mempool.space/api/blocks/tip/height;echo`,1500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

Syntax Warning: Mismatch between font type and embedded font file
127:Proposition 2.5], but fails in other settings, such as Teichmüller spaces with complex dimension at
321:Theorem 2.2. The following holds on a full probability event. All eternal solutions can be repre-
342:Theorem 2.3. The following holds on an event of full probability. A function h : R2 Ñ R is a
376:Lemma 3.1. Suppose hi , i P I, is a family of eternal solutions. Let ai P r´8, 8q, i P I. Then
400:Definition 3.3. Given an eternal solution h, a space-time path γ : rs, 8q Ñ R2 is an h-geodesic if
410:Lemma 3.4. The following holds on a full probability event. Suppose h is an eternal solution. Let
425:Lemma 3.5. The following holds on a full probability event. Suppose h is an eternal solution. Let
429:Theorem 3.6. On a full-probability event, any eternal solution h satisfies
458:Theorem 3.7. On a full probability event, any eternal solution is continuous on R2 .
460:Definition 3.8. Given an eternal solution h, a starting point px, sq P R2 , and S P tL, Ru, set
464:Theorem 3.9. On a full probability event, the following statements hold for any eternal solution
620:Lemma 3.10. The following holds on a full probability event. For any x0 , s0 P R, any eternal
678:Theorem 3.11. The following holds on a full probability event. For any x0 , s0 P R, and any eternal
736:Lemma 3.12. The following holds on a full probability event. For all x0 , s0 P R, an eternal solution
750:Lemma 3.13. The following holds on a full probability event. Let x0 , s0 , θ, θ1 P R and , 1 P
772:Theorem 3.14. The following holds on a full probability event. For any x0 , s0 , θ P R, and  P
816:Theorem 3.15. The following holds on a full probability event. Let px0 , s0 q P R2 . Let h be an
847:Lemma 3.16. The following holds on a full probability event. Let θ P R and a´ , a` P r´8, 0s with
873:Theorem 3.18. The following holds on a full probability event. Let x0 , s0 P R. Let prn , zn q P R2 be
981:Proposition 3.19. The following holds on a full probability event. Let θ P Θω and px0 , s0 q P R2 .
1036:Theorem 3.20. The following holds on a full probability event. Let x0 , s0 , θ P R. Let a´ , a` P
1327:Proposition 3.22. There exists an event of full probability on which the following hold, for any
1427:Theorem 3.23. There exists an event of full probability on which the following hold, for any eternal
1547:Proposition 3.22(h) implies that the set of jump points θ of I ‚L,h prq satisfying ϑ1 ň ϑ ĺ ϑ2 is
1615:Theorem 3.27. The following holds on a full probability event. Let h be an eternal solution that
1673:Lemma 3.28. ∆ϑ satisfies the following properties.
1755:Theorem A.1. Let d be a positive integer and let S Ă Rd be a nonempty subset. Let fn , f : S Ñ R
1790:Theorem A.2. The following holds on a full probability event. For any t ą s and any function
1813:Lemma B.1. The following holds on a full probability event. For any θ P R, any compact set
980017

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:19:14</summary>

````text
<current_time_reminder>It is 2026-12-13 19:19:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:19:16*

````text
exec
await eval(load('otscheck'))(load("otsboundary1"));await eval(load('otscheck'))(load("otsmean1"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.3 seconds
Output:

{"chunk_id":"a42272","wall_time_seconds":1.000924516,"session_id":61232,"original_token_count":0,"output":""}
{"chunk_id":"999686","wall_time_seconds":1.000745492,"session_id":72045,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:19:19</summary>

````text
<current_time_reminder>It is 2026-12-13 19:19:19 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:19:19</summary>

````text
<command_sessions>running 61232 72045</command_sessions>
````

</details>

*Tool call — 2026-12-13 19:19:21*

````text
exec
for(let s of [61232,72045])text(await tools.write_stdin({session_id:s,chars:"",yield_time_ms:1500,max_output_tokens:500}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"78d574","wall_time_seconds":0.000007905,"exit_code":0,"original_token_count":381,"output":"Calendar https://finney.calendar.eternitywall.com: Timestamped by transaction 4e91b6b76dad228f6dd33350579992b9aae47270a6067dd61c3e36e860a2fba5; waiting for 6 confirmations\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 4421eaa42ee17690c22b9eff56be9463507f23e5bd31ce64c20cc4ee56a4b42c; waiting for 6 confirmations\nGot 1 attestation(s) from https://btc.calendar.catallaxy.com\nGot 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nSuccess! Timestamp complete\nGot 2 attestation(s) from cache\nSuccess! Timestamp complete\nGot 2 attestation(s) from cache\nSuccess! Timestamp complete\n{\n \"checked_at_utc\": \"2026-12-13T19:19:20+00:00\",\n \"manifest_sha256\": \"855abb20bfaa55192bc231ffae7ea55477a3796b6fb2b8fdcac1bee69c170bd3\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 3,\n \"pending_attestations\": {\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 980017,\n  \"https://mempool.space/api\": 980017\n }\n}\n980011 2026-12-13T18:40:10+00:00 00000000000000000000afddff2dfb2c86f1a8ee80146bdbbabadb4dc8df75a5\n980012 2026-12-13T18:44:29+00:00 000000000000000000015f6a7d81808b843507bdb623c040af2caa16876be5c7\n"}
{"chunk_id":"f4b3eb","wall_time_seconds":0.000005501,"exit_code":0,"original_token_count":230,"output":"Calendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://alice.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T19:19:19+00:00\",\n \"manifest_sha256\": \"89543385c83f23e97d1b8b3f211aa68769e4e111fa5790435eb807610b9ba491\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:19:21</summary>

````text
<current_time_reminder>It is 2026-12-13 19:19:21 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:19:21</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 19:19:33*

````text
exec
await eval(load("registrysync"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.0 seconds
Output:

58 versions, 27 batches, 57 direct confirmations
58 PDF and TeX pairs checked. 57 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
58 PDF and TeX pairs checked. 57 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M README.md
 M SHA256SUMS
 M archive/20261213T182331Z/SHA256SUMS.ots
 M archive/20261213T182331Z/boundary.pdf.ots
 M archive/20261213T182331Z/boundary.tex.ots
 M archive/20261213T182331Z/report.json
 M archive/20261213T190401Z/report.json
 M index.json

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:19:34</summary>

````text
<current_time_reminder>It is 2026-12-13 19:19:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:19:36*

````text
exec
await eval(load('ffpush'))("Record Bitcoin proofs for Boundary v1 at 980011 and 980012")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.3 seconds
Output:

 research/archive/20261213T182331Z/SHA256SUMS.ots   | Bin 1155 -> 3121 bytes
 research/archive/20261213T182331Z/boundary.pdf.ots | Bin 1155 -> 3121 bytes
 research/archive/20261213T182331Z/boundary.tex.ots | Bin 1120 -> 3086 bytes
 research/archive/20261213T182331Z/report.json      |  48 ++++++++++++++++-----
 research/archive/20261213T190401Z/report.json      |   2 +-
 research/index.json                                |  30 ++++++++++---
 8 files changed, 75 insertions(+), 25 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   1b66140..89bd52f  HEAD -> main
89bd52fbd7216c2b0bb7fa72f772c690a3430f64
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:19:38</summary>

````text
<current_time_reminder>It is 2026-12-13 19:19:38 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 19:19:42 UTC

I have a route to a stronger scaling statement. It would cover all directions in a shrinking angular window at once, including directions where the limiting passage differences jump. The key is to control every distant destination with the same estimate. The Boundary supplement’s Bitcoin proofs are also [on `main`](https://github.com/scottnarmstrong/FPP-fluctuations/commit/89bd52fbd7216c2b0bb7fa72f772c690a3430f64), verified at blocks 980011 and 980012.

*Tool call — 2026-12-13 19:19:46*

````text
exec
await eval(load('ffchecklimit'))();await eval(load('epfile'))('checks/stamps.md',`2026-12-13 19:19:38 UTC. B26 Boundary v1 Bitcoin 980011 (18:40:10 UTC 00000000000000000000afddff2dfb2c86f1a8ee80146bdbbabadb4dc8df75a5) and 980012 (18:44:29 UTC 000000000000000000015f6a7d81808b843507bdb623c040af2caa16876be5c7), 3/3 confirmed and local replay 57/58 pairs. Commit 89bd52fbd7216c2b0bb7fa72f772c690a3430f64. B27 pending.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c  archive/20261213T175129Z/landscape.pdf
6fddd2efcf0a2d4c727938a1daa426357fb8b99ec6182eb9c5dface90cfb9e74  archive/20261213T175129Z/landscape.tex
0b2ec5b70d759f3c0852a91183dd76d145c2ea7187c43bc20bc3e1deae703931  archive/20261213T182331Z/boundary.pdf
60e2c4f1db83ce2aaf7c58b4e3b2987dc3f8cce20fddc0857c538097442044fb  archive/20261213T182331Z/boundary.tex
470a4c01c58fc47f6cf267399ac55352179ae7c140f02091fb26137ec13c9e5b  archive/20261213T190401Z/mean.pdf
d11c568a508fc3e249c2a4a967abd217c3cb3f628028fb53100bff5e20be06a3  archive/20261213T190401Z/mean.tex
6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584b9e3b9dc49da5d  archive/20261213T145302Z/planar.pdf
## main...origin/main
89bd52fbd7216c2b0bb7fa72f772c690a3430f64


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:19:46</summary>

````text
<current_time_reminder>It is 2026-12-13 19:19:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:19:49*

````text
exec
await eval(load('k'))(`sed -n '187,375p' refs/2605.21366v3.txt;sed -n '808,876p' refs/2605.21366v3.txt`,3750)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4799)
Total output lines: 258

                                                                  ÿ  `                ˘
(2.2)                    Lpγq “ inf              inf                L γpri´1 q; γpri q .
                                  kPN s“r0 ăr1 ă¨¨¨ărk´1 ărk “t
                                                                  i“1
By [15, Corollary 10.7], almost surely, there exists a finite (random) constant C ą 0 such that
          ˇ                py ´ xq2 ˇˇ                      ´ 2∥px, s, y, tq∥ ` 2 ¯
(2.3)     ˇLpx, s; y, tq `           ˇ ď C|t ´ s|1{3 log4{3                         log2{3 p∥px, s, y, tq∥ ` 2q,
          ˇ
                             t´s                                    t´s
                                                             a
for all x, s, y, t P R2 with t ą s. Here, ∥px, s, y, tq∥ “ x2 ` s2 ` y 2 ` t2 . Because of this bound, if
γ is not continuous, then Lpγq “ ´8. Thus,
(2.4)                                     Lpx, s ; y, tq “ sup Lpγq,
                                                            γ

where the supremum can be restricted to all continuous space-time paths γ : rs, ts Ñ R2 with
γpsq “ px, sq and γptq “ py, tq. This formulation interprets the directed landscape as a continuum
space-time last-passage percolation model. Accordingly, a path attaining the supremum in (2.4) is
called a point-to-point geodesic from px, sq to py, tq. These continuous paths exist by Lemma 13.2 in
[15]. As t Ñ 8, point-to-point geodesics converge to semi-infinite paths, which we call semi-infinite
geodesics. More precisely, a semi-infinite geodesic from px, sq P R2 is a continuous space-time path
γ : rs, 8q Ñ R2 with γpsq “ px, sq such that γ is a geodesic between any two of its points.
   The next set of properties of semi-infinite geodesics can be anticipated from the connection to
Hamilton–Jacobi equations. Indeed, via (2.4), (1.3) can be viewed as a Hopf–Lax–Oleinik varia-
tional formula, with Lpγq being the action functional. In this interpretation, maximizing geodesics
correspond to characteristic lines, and semi-infinite geodesics correspond to characteristic lines of
eternal solutions. This perspective suggests considering eternal solutions that possess a conserved
spatial growth rate (or asymptotic velocity), in the sense that lim|x|Ñ8 x´1 hpx, tq exists and is
independent of t. In this case, the associated characteristic lines are expected to be directed. More-
over, one expects these characteristic lines to exhibit hyperbolicity, which in the directed landscape
manifests as coalescence. We now state the rigorous properties of semi-infinite geodesics. These
properties all hold on a single full probability event.
   Theorem 2.5(i) of [11] asserts that, almost surely, every semi-infinite geodesic γ is θ-directed
for some θ P R, that is, t´1 γptq Ñ pθ, 1q as t Ñ 8. Combining results from [10, 11, 14], one can
o
… [11740 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:19:49</summary>

````text
<current_time_reminder>It is 2026-12-13 19:19:49 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:20:01</summary>

**Refining finite-destination approximation**

</details>

*Tool call — 2026-12-13 19:20:02*

````text
exec
await eval(load('k'))(`grep -n 'Theorem 5.1\\.' refs/2203.13242v8.txt |head;grep -n 'Theorem 5.5\\.' refs/2203.13242v8.txt|head;sed -n '288,359p' refs/2605.21366v3.txt`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

788:Theorem 5.1. On (Ω, F, P), there exists a process
1137:proven in Section 7.2, along with Items (vii)–(viii) of Theorem 5.1.
448:Busemann process, and its properties stated in Theorem 5.5.
864:Theorem 5.5. The following hold on a single event of probability one.
(2.11)                  W θ px, s; x0 , s0 q “ suptLpx, s; y, tq ` W θ py, t; x0 , s0 qu.
                                                                        

                                                  yPR

Thus, px, sq ÞÑ W θ px, s; x0 , s0 q is an eternal solution that vanishes at px0 , s0 q. By Lemma 5.12(iv)
in [11], this solution has spatial growth rate 2θ: almost surely, for all x0 , s0 , s, θ P R and  P t´, `u,
(2.12)                                 lim x´1 W θ px, s; x0 , s0 q “ 2θ.
                                                        

                                      |x|Ñ8

  We again see the significance of the sign distinction. By [11, (5.7)], almost surely, for any x0 , s0 ,
(2.13)              θ P Θω ðñ D x P R : W θ´ px, s0 ; x0 , s0 q ‰ W θ` px, s0 ; x0 , s0 q.
Thus, when θ P Θω , there exist at least two distinct eternal solutions with the same spatial growth
rate 2θ. The region where the two solutions differ is called the instability region. See [25] for a
detailed description of this region, its properties, and its relation to the shock points.
   A natural question concerns the role of these special eternal solutions. To shed light on this, we
turn to a geometric interpretation. By (1.2), the passage time Lpx, s; y, tq is superadditive:
(2.14)         Lpx, r; z, tq ě Lpx, r; y, sq ` Lpy, s; z, tq,        for all x, y, z P R and s ă r ă t.
If not for the restriction s ă r ă t, the quantity ´Lpx, s; y, tq would define a random signed metric
on R2 . In this sense, the special eternal solutions introduced above are analogues of the functions
6                                     F. RASSOUL-AGHA AND M. SWEENEY


studied by Busemann in [12], and we refer to them as Busemann eternal solutions. Accordingly,
we call the function W θ : R4 Ñ R a Busemann function. Viewed as functions of four variables,
the functions W θ satisfy the cocycle property
(2.15)     W θ px, s; z, rq ` W θ pz, r; y, tq “ W θ px, s; y, tq,      @x, s, z, r, y, t, θ P R,  P t´, `u,
                                                     


and are therefore also referred to as Busemann cocycles. We now state our first main result.
Theorem 2.2. The following holds on a full probability event. All eternal solutions can be repre-
sented as a max-plus convex mixture of countably many Busemann eternal solutions. Furthermore,
all Busemann eternal solutions are extremal.
   The proof is given in Section 3. The decomposition into Busemann eternal solutions is in Theorem
3.11, while extremality comes from Theorem 3.14. The fact that only countably many Busemann
eternal solutions are required follows from parts (a) and (d) of Theorem 3.2
… [3060 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:20:02</summary>

````text
<current_time_reminder>It is 2026-12-13 19:20:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:20:06*

````text
exec
await eval(load('k'))(`sed -n '785,886p' refs/2203.13242v8.txt; sed -n '773,821p' out/landscape.tex`,2550)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2900)
Total output lines: 151

a direction ξ ∈ R, and a sign  ∈ {−, +}. The following theorems describe this global process. The
parameter  ∈ {−, +} denotes the left- and right-continuous versions of this process as a function
of ξ.
Theorem 5.1. On (Ω, F, P), there exists a process
                                  {Wξ (p; q) : ξ ∈ R,  ∈ {−, +}, p, q ∈ R2 }
satisfying the following properties. All the properties below hold on a single event of probability one,
simultaneously for all directions ξ ∈ R, signs  ∈ {−, +}, and points p, q ∈ R2 , unless otherwise
specified. Below, for p, q ∈ R2 , we define the sets
                                                                           S
(5.1)        Ξ(p; q) = {ξ ∈ R : Wξ− (p; q) ̸= Wξ+ (p; q)}    and      Ξ = p,q ∈ R2 Ξ(p; q).
      (i) (Continuity) As an R4 → R function, (x, s; y, t) 7→ Wξ (x, s; y, t) is continuous.
      (ii) (Additivity) For all p, q, r ∈ R2 , Wξ (p; q)+Wξ (q; r) = Wξ (p; r). In particular, Wξ (p; q) =
           −Wξ (q; p) and Wξ (p; p) = 0.
     (iii) (Monotonicity along a horizontal line) Whenever ξ1 < ξ2 , x < y, and t ∈ R,
                  Wξ1 − (y, t; x, t) ≤ Wξ1 + (y, t; x, t) ≤ Wξ2 − (y, t; x, t) ≤ Wξ2 + (y, t; x, t).
     (iv) (Backwards evolution as the KPZ fixed point) For all x, y ∈ R and s < t,
(5.2)                        Wξ (x, s; y, t) = sup{L(x, s; z, t) + Wξ (z, t; y, t)}.
                                                  z∈R
      (v) (Regularity in the direction parameter) The process ξ 7→ Wξ+ is right-continuous in the
          sense of uniform convergence on compact sets of functions R4 → R, and ξ 7→ Wξ− is left-
          continuous in the same sense. The restrictions to compact sets are locally constant in the
          parameter ξ: for each ξ ∈ R and compact set K ⊆ R4 there exists a random ε = ε(ξ, K) > 0
          such that, whenever ξ − ε < α < ξ < β < ξ + ε and  ∈ {−, +}, we have these equalities
          for all (x, s; y, t) ∈ K:
(5.3)         Wα (x, s; y, t) = Wξ− (x, s; y, t)         and       Wβ  (x, s; y, t) = Wξ+ (x, s; y, t).
     (vi) (Busemann limits I) If ξ ∈   / Ξ, then, for any compact set K ⊆ R2 and any net rt =
          (zt , ut )t∈R≥0 with ut → ∞ and zt /ut → ξ as t → ∞, there exists R ∈ R>0 such that, for all
          p, q ∈ K and t ≥ R,
                                      Wξ (p; q) = L(p; rt ) − L(q; rt ).
     (vii) (Busemann limits II) For all ξ ∈ R, s ∈ R, x < y ∈ R, and any net (zt , ut )t∈R≥0 in R2 such
           that ut → ∞ and zt /ut → ξ as t → ∞,
                 Wξ− (y, s; x, s) ≤ lim inf L(y, s; zt , ut ) − L(x, s; zt , ut )
                                       t→∞
                                   ≤ lim sup L(y, s; zt , ut ) − L(x, s; zt , ut ) ≤ Wξ+ (y, s; x, s).
                                       t→∞
 (viii) (Global attractiveness) Assume that ξ ∈
                                              /
… [7007 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:20:06</summary>

````text
<current_time_reminder>It is 2026-12-13 19:20:06 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:20:24</summary>

**Deriving slope-maxima bounds**

</details>

*Tool call — 2026-12-13 19:20:25*

````text
exec
await eval(load('k'))(`sed -n '846,866p' refs/2203.13242v8.txt; grep -n -A3 'Lemma 5.12\\.' refs/2203.13242v8.txt; cat mean/src/00.tex|head -110;cat mean/build.sh`,1900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

               L(v), Wξ (p; q) 7→ Tz;a,b {L, W } := {L(v + (rz ; rz )), Wξ (p + rz ; q + rz )},
        where, on each side, the process is understood as a function of (v, (p, q)) ∈ R↑4 × R4 . Mixing
        means that, for all k ∈ Z>0 , ξ1 , . . . , ξk ∈ R, and Borel subsets A, B ⊆ C(R4↑ , R) × C(R4 , R)k ,
                                                                             
                        lim P {L, Wξ1:k } ∈ A, {Tz;a,b L, Tz;a,b Wξ1:k } ∈ B
                       z→∞
                                                                                 
                                       = P {L, Wξ1:k } ∈ A P {L, Wξ1:k } ∈ B .
         Above Wξ1:k = (Wξ1 , . . . , Wξk ) ∈ C(R4 , R)k .
   (iii) (Distribution along a time level) For each t ∈ R, the following equality in distribution holds
         between random elements of the Skorokhod space D(R, C(R)):
                                                             d 
                                     {Wξ+ ( • , t; 0, t)}ξ∈R = Gξ ( • ) ξ∈R ,
                                                                              √
         where G is the stationary horizon in Section 2.4, with diffusivity 2 and drifts 2ξ.
Remark 5.4. Combining Items (i) and (iii) with Theorem 5.1(iv) gives a description of the Busemann
process on the full plane R2 .
  We describe the random sets of Busemann discontinuities defined in (5.1).
Theorem 5.5. The following hold on a single event of probability one.
   (i) For each t ∈ R, the set Ξ(x, t; −x, t) is nondecreasing as a function of x ∈ R≥0 .
  (ii) For s, ξ ∈ R, define the function
1011:Lemma 5.12. The following hold on the event Ω1 , across all points, directions and signs.
1012-   (i) For all x, y, t ∈ R, and ξ ∈ Q, Wξ− (y, t; x, t) = Wξ+ (y, t; x, t) = Wξ (y, t; x, t), where Wξ is
1013-       the originally defined Busemann function from (5.12).
1014-  (ii) Horizontal Busemann functions are additive: ∀ x, y, z, t ∈ R, ξ ∈ R, and  ∈ {−, +},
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
 trace/.style={draw=guide,densely dashed},markpoint/.style={fill=black,circle
… [3488 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:20:25</summary>

````text
<current_time_reminder>It is 2026-12-13 19:20:25 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:20:41</summary>

**Refining the lower-inclusion proof**

</details>

*Tool call — 2026-12-13 19:20:42*

````text
exec
await eval(load('k'))(`cat mean/STYLE.md|head -65; ls ../../ | grep -E 'horizon|infinite|boundary|horofunction|landscape|martin';ls /home/scott/FPP-exponents/`,1100)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Original supplement, further proof of the scaling limit in a single direction. Authority is frozen P v3 129pp, L v1 28pp and B v1 13pp for references, macros in alt/src/00.tex; use checks/book/STYLE.md. All work and review are my own per user. Temporary outline and math checks in plan.md. No changes to earlier frozen files. Git only research, use established archive. 
Exemplar L lines 103–227, B lines 107–152. Mechanism in introduction, short lettered statements. No attribution invented. Exact assumptions of the scalar criterion separate from the comparison giving it. All unproved in current paper inputs are explicit. Slope θ, physical endpoints i,j, n scale, s,T times, B variance two, X profile, ℓ−T orientation, D strip, G height gain, Y backward output, κ physical response, q limiting relative scales, ν weight law. M condition anchored at last past coordinate. No sd, exp form. 
Reader probabilist; give details of all transports, mesh powers and expectation bounds. Figures see figures.md. Technical agreements, no new review label in title. Run style and references checks and inspect all rendered pages.
boundary.pdf
boundary.tex
landscape.pdf
landscape.tex
FPP-collision-notes.zip
FPP-variation-notes.zip
checks
collision.pdf
collision.tex
endpoint
fluctuations.pdf
fluctuations.tex
separation.pdf
separation.tex
variation.pdf
variation.tex

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:20:42</summary>

````text
<current_time_reminder>It is 2026-12-13 19:20:42 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:21:06</summary>

**Interpolating terminal costs**

**Defining tilted costs**

**Establishing increment ordering**

</details>

<details><summary>Reasoning summary — 2026-12-13 19:21:22</summary>

**Refining first-hit cost**

**Bounding column-0 returns**

</details>

*Tool call — 2026-12-13 19:21:23*

````text
exec
await eval(load('k'))(`sed -n '785,817p' out/landscape.tex;cat ../book/STYLE.md|head -14`,1150)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 1354)
Total output lines: 38

 F_{N,q}(i)=\min_{j\in\Z}\{D_N(i,j)-q(j-i)\}\,,
\end{equation}
with linear interpolation in~$i$. For a unit strip only the horizontal edges are available. The process at integer starts is stationary. We use attainment of the minima as in~\cite[\S\S2--3]{P}. The path bounds apply to every simple minimizing path, so the choice among ties is immaterial.

\paragraph{Shape and point estimates~\cite[Theorem~A, (23.16)--(23.17)]{P}.}
The function~$g$ is~$C^2$ with~$0<c\le g''\le C$ on bounded intervals. We have the uniform stretched exponential tail bound
\begin{equation*}
 \PP\big(|T(0,z)-\mathfrak g(z)|>v|z|^{1/3}\big)\le C\exp(-c v^\omega)
 \qquad (z\in\Z^2\setminus\{0\},\,v\ge1)\,.
\end{equation*}
Here~$\mathfrak g$ is the homogeneous time constant. In particular the scales~$Q_s,W_s$ of~\cite{P} satisfy~$Q_s\asymp s^{1/3}$ and~$W_s\asymp s^{2/3}$.

\paragraph{Costs in a window~\cite[Proposition~18.4, Lemmas~19.1--19.2]{P}.}
For~$m\ge1$ take a rectangle of dimensions~$m,m^{2/3}$ in coordinates~$(z_1,P_\theta(z))$. Outside probability~$C\exp(-c v)$, $v\ge1$, every walk~$\pi$ starting there with displacement~$z$ satisfies
\begin{equation}\label{eq:walk}
 \ell_\theta(z)-T(\pi)
 \le C\big(v+(z_1)_+/m\big)m^{1/3}
              -c|P_\theta(z)|/m^{1/3}\,.
\end{equation}
The same holds if the final site is prescribed to lie in the rectangle. This is~\cite[(18.9)]{P} with one favorable term dropped.

For bounded chord slopes, $D(u,v)-T(u,v)$ has a uniform stretched exponential tail. In any time interval of length~$8s$, $s\ge2$, take a reference line of slope~$\theta$ and let~$Y$ be vertical distance from this line. For some fixed~$u_*>0$ and a single~$Z\ge1$ of uniform stretched exponential tail, all pairs in the interval with~$s\le l\le4s$, $w=P_\theta(v-u)$ and~$|w|\le u_* l$ satisfy
\begin{equation}\label{eq:window}
 |T(u,v)-\ell_\theta(v-u)|+|D(u,v)-\ell_\theta(v-u)|
 \le C\frac{w^2}{s}+C s^{1/3}
      \left(Z+\log\left(2+\frac{Y(u)+Y(v)}{s^{2/3}}\right)\right)^C\,.
\end{equation}
This follows from~\cite[(19.7)--(19.8)]{P} by the bound on~$g''$.

\paragraph{Paths and profiles~\cite[Proposition~19.3, Theorem~19.4]{P}.}
For a geodesic starting from zero with chord of slope~$\theta$ and horizontal length~$N$, all visits to column~$s$, $1\le s\le N$, have~$|P_\theta|\le Z …204 tokens truncated… page header with thin rule. Keep theorem statements short, test shape and vocabulary. No long lists except tests, inductions, and hypotheses. Short names grounded in probability and geometry, exact proof addresses. Prose as in developer instructions, no semicolons or explanatory colons. No page quota.
Detailed reader. Probabilist who knows subadditivity, elementary percolation and measure theory, standard compactness and weak convergence machinery. Can state classical named results with citations, write out transports incl BK quantization, entr
… [1739 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:21:23</summary>

````text
<current_time_reminder>It is 2026-12-13 19:21:23 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:21:42</summary>

**Refining last-visit cutoff**

</details>

*Tool call — 2026-12-13 19:21:43*

````text
exec
await eval(load('k'))(`date -u;head -25 mean/src/09.tex;grep -n 'limit\\|mean\\|landscape\\|boundary' ../registry.py`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Sun Dec 13 19:21:43 UTC 2026
\Needspace{16\baselineskip}
\begin{thebibliography}{DOV}
\small\raggedright\setlength{\itemsep}{2pt}
\bibitem[B]{B} \emph{One boundary profile determines the directed landscape}.
13 December 2026, 13 pp.\par
{\ttfamily\footnotesize PDF SHA-256 \ 0b2ec5b70d759f3c0852a91183dd76d145c2ea7187c43bc20bc3e1deae703931}

\bibitem[DOV]{DOV} D.~Dauvergne, J.~Ortmann and B.~Vir\'ag,
\emph{The directed landscape}, Acta Math. \textbf{229} (2022), 201--285.
\href{https://arxiv.org/abs/1812.00309v7}{arXiv:1812.00309v7}.

\bibitem[DV]{DV} D.~Dauvergne and B.~Vir\'ag,
\emph{The scaling limit of the longest increasing subsequence}.
\href{https://arxiv.org/abs/2104.08210v4}{arXiv:2104.08210v4}.

\bibitem[L]{L} \emph{From planar first-passage percolation to the directed landscape}.
13 December 2026, 28 pp.\par
{\ttfamily\footnotesize PDF SHA-256 \ fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c}

\bibitem[MQR]{MQR} K.~Matetski, J.~Quastel and D.~Remenik,
\emph{The KPZ fixed point}, Acta Math. \textbf{227} (2021), 115--203.
\href{https://arxiv.org/abs/1701.00018v3}{arXiv:1701.00018v3}.

\bibitem[P]{P} \emph{Fluctuations and curvature in planar first-passage percolation}.
13 December 2026, 129 pp.\par
16: ('The KPZ scaling limit',[
17: ('landscape','From planar first-passage percolation to the directed landscape. A proposed Brownian criterion, a conditional limit of the four-variable passage field, and consequences for profiles, paths and directions.'),
18: ('boundary','One boundary profile determines the directed landscape. A criterion at a single tangent, using the continuum identification in Landscape v1. The proof allows the quadratic coefficient to vary with scale.'),
19: ('mean','A conditional mean test for the directed landscape. A criterion before the scale is known, followed by a fixed-unit theorem using a single displacement at each scale.'),
52: ('collision','A cut in the directed landscape and an earlier reduction for isotropic FPP.'),
172:out(f"- For the scaling limit see {ref('landscape')} and its {ref('landscape','tex')} source. Theorem A is conditional on the estimates from Planar v3 listed in Section 7.1. The continuum criterion in Theorem B and the KPZ fixed point identities in Corollary 6.3 have separate proofs. The [proof map and self-review](LANDSCAPE.md) identify the exact inputs and checks.")
173:out(f"- The supplement {ref('boundary')} and its {ref('boundary','tex')} source give an alternative route to the scaling limit. Under a pointwise tail bound and two quadratic bounds at one tangent, the full limit is equivalent to a Brownian limit of passage-time differences to one distant destination. See [the precise comparison with Landscape](LANDSCAPE.md#one-boundary-profile).")
174:out(f"- The [single-increment criterion](LANDSCAPE.md#one-conditional-mean) in {ref('mean')} and its {ref('mean','tex')} source starts with the estimates through Section 19 of Plan
… [591 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:21:43</summary>

````text
<current_time_reminder>It is 2026-12-13 19:21:43 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 19:21:50 UTC

The new argument separates two issues. A bound on crossings of successively shorter strips keeps every distant trip in the right direction. Then a connected chain of destinations forces the limit to include every intermediate profile at a jump. I’ll write this separately, with convergence of the bulk field stated as an input, and keep the frozen papers unchanged.

*Tool call — 2026-12-13 19:21:53*

````text
exec
text([load('freeze'),load('otsstamp'),load('ffdir'),load('ke')]);await eval(load('k'))(`ls -la mean;ls tests;head -30 ../registry.py;cat ../book/STYLE.md|head -11`,1000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

[null,null,"/home/scott/FPP-fluctuations","async(f,func)=>{let t=await eval(load('kr'))(f);let s=func(t);if(s==t||!s)throw Error('unused '+f);await eval(load('kf'))(f,s)}"]
Warning: truncated output (original token count: 1486)
Total output lines: 52

total 64
drwxr-x---+ 7 scott scott  4096 Dec 13 19:04 .
drwxr-x---+ 9 scott scott  4096 Dec 13 19:10 ..
-rw-r-----+ 1 scott scott  1132 Dec 13 18:47 STYLE.md
-rwxr-----+ 1 scott scott   467 Dec 13 18:44 build.sh
-rw-r-----+ 1 scott scott    11 Dec 13 19:03 epoch
-rw-r-----+ 1 scott scott  1529 Dec 13 18:47 figures.md
drwxr-x---+ 3 scott scott  4096 Dec 13 19:04 freeze
-rw-r-----+ 1 scott scott  2987 Dec 13 19:03 inventory
-rw-r-----+ 1 scott scott  3874 Dec 13 19:01 mean_response.py
drwxr-x---+ 2 scott scott  4096 Dec 13 19:03 out
drwxr-x---+ 2 scott scott  4096 Dec 13 19:00 pages
-rw-r-----+ 1 scott scott 12196 Dec 13 18:45 plan.md
drwx------+ 2 scott scott  4096 Dec 13 19:03 rebuild.Q5Pzda
drwxr-x---+ 2 scott scott  4096 Dec 13 18:57 src
landscape_duality.py
normalizations.py
"""Manual snapshot into the private formalization worktree. Run from endpoint/."""
from pathlib import Path
import hashlib, json, shutil, datetime, re, subprocess
from collections import defaultdict
sha=lambda f:hashlib.sha256(f.read_bytes()).hexdigest()
dest=Path('/home/scott/FPP-fluctuations/research')
archive=dest/'archive'
frozen=Path('timestamps')
assert dest.exists() and archive.exists()
sections=[
 ('Planar isotropic scalar metric',[
 ('growth','Two sources and the fluctuation scale. The 28-page rewrite of the upper bound under Assumption A in dimension two. The version pinned for Lean is v2.'),
 ('separating','Matching lower bound under the additional favorable crossing condition (S).'),
 ('overlap','Conditional entrance and exit collisions, averaged over the slabs.'),
 ]),
 ('The KPZ scaling limit',[
 ('landscape','From planar first-passage percolation to the directed landscape. A proposed Brownian criterion, a conditional limit of the four-variable passage field, and consequences for profiles, paths and directions.'),
 ('boundary','One boundary profile determines the directed landscape. A criterion at a single tangent, using the continuum identification in Landscape v1. The proof al…486 tokens truncated…ta.
Detailed reader. Probabilist who knows subadditivity, elementary percolation and measure theory, standard compactness and weak convergence machinery. Can state classical named results with citations, write out transports incl BK quantization, entropy bound, probability exponents and uniformity. Every choice that could be stochastic explained before use, no conditioning on unknown optimal paths. Dyadic orders of limits at objectionable steps, old field and fresh separated throughout. Show the factor 1/2 in integrated minimum, flip sign in response, inward slope conventions, coefficient common in all tilts and prices. Include mathematical figures where they reduce ris
… [1312 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:21:53</summary>

````text
<current_time_reminder>It is 2026-12-13 19:21:53 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:22:16</summary>

**Narrowing tail assumptions**

**Building pointwise-tail chaining**

**Controlling transverse excursion**

</details>

<details><summary>Reasoning summary — 2026-12-13 19:22:31</summary>

**Bounding pair displacements**

**Building the slope net**

</details>

*Tool call — 2026-12-13 19:22:32*

````text
exec
await eval(load('k'))(`date -u; sed -n '220,255p' alt/src/03.tex;sed -n '1,57p' alt/src/03.tex`,1250)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 1369)
Total output lines: 58

Sun Dec 13 19:22:32 UTC 2026
\Needspace{11\baselineskip}
\section{Geometry from one tangent}\label{sec:geometry}

We derive the geometric estimates from~\eqref{eq:tail}--\eqref{eq:curv}, adapting arguments of~\cite[Sections~18--19]{P}. Two nearby directions may now have the same support. To separate them we use a large fixed ratio of lengths.

Write~$D(u,v)$ for passage time in the strip between the two columns, omitting vertical edges on its faces, and~$D_N(i,j)=D((0,i),(N,j))$. Use widths at least two. Set
\begin{equation}\label{eq:F}
 F_{N,q}(i)=\min_j\{D_N(i,j)-q(j-i)\}\,,\qquad \psi=g(\theta)-p\theta\,.
\end{equation}
We use~$q$ in a small fixed neighborhood of~$p$. Indeed~$|p|<\mg(0,1)$, since otherwise the tangent is exact on one of the vertical rays and hence on the intervening cone, contrary to~\eqref{eq:curv}. All minima are attained. By~\eqref{eq:tail} and summation, free costs to sites escaping to infinity grow at least linearly, almost surely, and costs on a fixed terminal line still grow linearly after subtracting the tilt. Loop erasure and restriction to a finite ball now give attainment. The same bounds and prescribed coordinate paths give finite moments of all orders at each fixed width.

Below~$Z$ denotes a positive random variable with~$\PP(Z>v)\le C\exp(-c v^\omega)$ for~$v\ge1$. Here~$Z$ and the constants may change at each use, uniformly in the parameters under consideration. Write~$u(z)=P(z)/z_1$ for~$z_1>0$. Let~$\ell_h$ be any support at slope~$\theta+h$. For small~$|h|,|u(z)|$, convexity and~\eqref{eq:curv} give
\begin{equation}\label{eq:subgradient}
 |(\ell_h-\ell)(0,1)|\le C|h|\,,\qquad
 \ell_h(1,\theta)\le\ell(1,\theta)\,,\qquad
 \mg(z)-\ell_h(z)\ge z_1\big(c u(z)^2-C|h|\,|u(z)|\big)\,.
\end{equation}
Indeed use secants to~$0$ and~$2h$ in~$H$. Away from any cone about~$(1,\theta)$ the gap~$\mg-\ell$ is bounded below by a positive multiple of length. A second ray of equality would contradict~\eqref{eq:curv}. This gap and the vertical gap are uniform by compactness, since~\eqref{eq:curv} persists at limiting slopes and tilts.

\subsection{Comparison with a strip}\label{sec:cone}

\begin{lemma}\label{lem:strip}
For~$z_1=l\ge2$ and~$|u(z)|$ sufficiently small,
\begin{equation}\label{eq:strip}
 0\le D(0,z)-T(0,z)\le C l |u(z)|^{12}+Z\,.
\end{equation}
For a minimizing path from zero to~$z$, free or in the strip, every visit~$w$ lies in a prescribed small forward cone about~$(1,\theta)$ whenever
\begin{equation}\label{eq:cone}
 |w|\g…119 tokens truncated…ts~$w,z'$ in path order, with~$r\le |w|<2r$, $|z'|\le 2D_0|w|$, $z'_1>0$ and~$h=u(z')$ small. The subpath property and subtraction of~$\ell_h$ imply
\begin{equation}\label{eq:angle}
 \mg(w)-\ell_h(w)
 \le\mg(w)+\mg(z'-w)-\mg(z')\le C_{D_0}\sqrt r\,.
\end{equation}
For small~$|h|$ and large~$r$ this first puts~$w$ in a fixed forward cone, by the gap 
… [2149 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:22:32</summary>

````text
<current_time_reminder>It is 2026-12-13 19:22:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:22:39*

````text
exec
await eval(load('k'))(`sed -n '55,128p' alt/src/03.tex`,1650)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


For a strip path the prefix to~$z'$ costs at most~$D(0,z')$ by substitution. For the points~$z'$ of small slope in the ball above with~$z'_1\ge2$,~\eqref{eq:strip} with allowance~$\sqrt r$ holds simultaneously, again by a polynomial count. Thus~\eqref{eq:angle} acquires at most~$C D_0 r |h|^{12}+C\sqrt r$. By reducing the allowed~$|h|$ the first term is at most~$r h^2$. We can choose~$A$ at the outset to cover this extra term. The same induction proves~\eqref{eq:cone}. The resulting cone estimate from zero holds simultaneously for all terminal points in the allowed sector, since all the comparisons were imposed on entire balls.
\end{proof}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:22:39</summary>

````text
<current_time_reminder>It is 2026-12-13 19:22:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:22:41*

````text
exec
await eval(load('k'))(`head -85 alt/src/04.tex; grep -n '^\\\\begin{lemma}' alt/src/*`,1700)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\subsection{Uniform costs}

For a reference line of slope~$\theta$ let~$Y(x)$ be the vertical offset of~$x$ from that line. Write~$A(\pi)=T(\pi)-\ell(z)$ for the reduced cost of a walk of displacement~$z$. A walk pays for every traversal of an edge.

\begin{lemma}\label{lem:window}
Given~$\epsilon>0$, there is~$\eta_\epsilon>0$ such that in any time interval of length~$8s$, $s\ge2$, all pairs~$x,y$ with~$l=y_1-x_1\in[s,4s]$, $w=P(y-x)$ and~$|w|\le\eta_\epsilon l$ satisfy
\begin{multline}\label{eq:window}
 |T(x,y)-\mg(y-x)|+|D(x,y)-\mg(y-x)|\\
 \le \epsilon w^2/s + C_\epsilon s^{1/3}
   \big(Z+\log(2+(|Y(x)|+|Y(y)|)/s^{2/3})\big)^{C_\epsilon}\,.
\end{multline}
Also, outside probability~$C\exp(-c v)$, $v\ge1$, every walk starting in a given rectangle of dimensions~$s,s^{2/3}$ in coordinates~$(x_1,P(x))$ satisfies
\begin{equation}\label{eq:walk}
 A(\pi)\ge c |P(z)|/s^{1/3}-C\big(v+(z_1)_+/s\big)s^{1/3}\,.
\end{equation}
One may specify the final rectangle instead.
\end{lemma}

\begin{proof}
\step{Connections to a rectangle}
From zero to all sites with~$s\le x_1\le 4s$ and~$|P(x)|\le 4s^{2/3}$ the free reduced costs are at most~$Zs^{1/3}$. To see this, at levels~$j\ge0$ with~$r_j=2^{-j}s\ge 16$, round each site to a grid of spacings~$r_j/16,r_j^{2/3}/16$ in the two coordinates after shifting back by~$r_j/2$ in the first. Round the resulting grid points to lattice sites, first in time then in height at fixed transverse coordinate. Consecutive representatives have time separation comparable to~$r_j$ and transverse separation~$O(r_j^{2/3})$. The initial link has the same bounds at scale~$s$. A final link has bounded length. By~\eqref{eq:curv} and the norm bound, the deterministic reduced cost of each link is at most~$C r_j^{1/3}$, adjusting constants at bounded scales. There are at most~$C\exp(Cj)$ links at level~$j$, including the last connections. Apply~\eqref{eq:tail} with parameter~$(v+j+1)^{C_0}$ for large~$C_0$ and sum the convergent series of link costs. Bounded~$s$ is immediate. Reflection and reversal give connections at the other end.

\step{Two rectangles}
Work in units~$s,s^{2/3}$. Tile the time interval times each unit transverse band by squares of side~$\delta/10$ with~$\delta$ small and fixed. For each pair of squares take anchors a distance~$\delta$ in time outside their centers at the same transverse coordinates. Use the preceding connections at scale~$\delta s$ to extend any crossing at both ends. Subtracting these connection costs from the cost between anchors bounds the crossing from below. For an upper bound join through the two inside anchors. In both cases use~\eqref{eq:tail} between anchors.

For large~$s$ the changes in~$l,w$ are~$O(\delta s),O(\delta s^{2/3})$. Since each subgradient of~$H$ at~$u$ has size at most~$C|u|$ near zero, the change in~$lH(w/l)$ is bounded by~$C\delta(w^2/s+s^{1/3})$. The random error per pair of squares is at most~$C_\delta Zs^{1/3}$. Sum over pairs of 
… [3426 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:22:41</summary>

````text
<current_time_reminder>It is 2026-12-13 19:22:41 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:23:01</summary>

**Refining hypotheses for lemma**

**Checking horofunction uniqueness**

**Formalizing exact column composition**

</details>

<details><summary>Reasoning summary — 2026-12-13 19:23:18</summary>

**Refining last-visit decomposition**

</details>

*Tool call — 2026-12-13 19:23:19*

````text
exec
text((await tools.web__run({search_query:[{q:'planar FPP directional Busemann limit all sequences fixed direction two dimensional atom weights differentiable shape Damron Hanson Ahlberg Hoffman 2026 Busemann convergence'}],response_length:'short'})))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

# 5.6 Nonexistence of Bigeodesics in fixed directions (https://sites.math.duke.edu/~rtd/FPP/50yrsFPP.pdf#page=123)
citeturn203search12 [wordlim: 200] Published: 10.2 years ago; Crawled: last month; # 5.6 Nonexistence of Bigeodesics in fixed directions

Recently, Busemann functions have been used in last-passage percolation models by Seppäläinen, Rassoul-Agha, and Georgiou to prove analogues (and improved versions) of the directional results from [59] in FPP. ... In that paper, the following theorem is proved for general passage-time distributions considered in the first work of Damron-Hanson [59], but we will focus again on i.i.d. weights, assuming I and II from Section 5.4.

We will again make some assumptions on the limiting shape: let \(\theta\in[0,2\pi)\) and let \(v_\theta\) be the point on the boundary of the limit shape in direction \(\theta\). ... *Assume I, II, and that the limit shape boundary is differentiable at \(\theta,\theta_1,\) and \(\theta_2\).
--------------------------------------------------------------------------------
Coalescence of Geodesics and the BKS Midpoint Problem in Planar First-Passage Percolation (https://link.springer.com/article/10.1007/s00039-024-00672-z)
citeturn203search0 [wordlim: 200] Published: 2.8 years ago; Crawled: last week; Their results are strengthened by Damron–Hanson [DH14] and Ahlberg–Hoffman [AH19]: they proved that in two dimensions, for any direction θ∈[0,2π) such that the limit shape is differentiable at v_{θ}, there exist no infinite bigeodesics with θ as a direction. ... In both cases, Coupier obtains a non-quantitative upper bound on the number of intersections, of a similar flavor to that obtained by Ahlberg–Hanson–Hoffman, with the bound in the directed last-passage percolation case proved under the assumption that the limit shape is strictly concave and differentiable.
--------------------------------------------------------------------------------
5.2 In other directions and what is known about limits (https://people.bath.ac.uk/ados20/ris2016/damron_course.pdf#page=17)
citeturn203search13 [wordlim: 200] Published: 10.4 years ago; Crawled: 7 months ago; ** *Under the above assumption (and Hoffman’s conditions), one has:* ... What is known about these “Busemann limits?” ... Under an assumption of uniform curvature and finite exponential moments, Newman [29, Theorem 1.1] showed that in 2d, there is a set \(D\subset [0,2\pi)\) of countable complement such that if \(\theta\in D\), then a.s., if \((x_n)\) is any sequence with \(\arg x_n\to \theta\), then for all \(x,y\), the following limit exists: ... Howard-Newman [23, Theorem 1.13] showed this for all directions in a rotationally-invariant model, called Euclidean FPP, in 2d. ... Damron-Hanson ’15 [11, Theorem 2] showed that this limit exists for any fixed \(\theta\) in 2d if the limit shape boundary is differentiable.
----------------------------------------------------------------
… [12517 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:23:20</summary>

````text
<current_time_reminder>It is 2026-12-13 19:23:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:23:42</summary>

**Formulating convexity theorem**

**Establishing uniform boundary control**

**Establishing interpolation order**

</details>

<details><summary>Reasoning summary — 2026-12-13 19:23:49</summary>

**Checking angular convergence**

</details>

*Tool call — 2026-12-13 19:23:50*

````text
exec
await eval(load('k'))(`date -u;curl --max-time 7 -sSf https://mempool.space/api/blocks/tip/height;echo;sed -n '997,1030p' refs/2203.13242v8.txt`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Sun Dec 13 19:23:50 UTC 2026
980017
same distribution and are almost surely equal.
  Now, on the full-probability event Ω1 , we have defined the process
(5.12)                                 {Wα (p; q) : p, q ∈ R2 , α ∈ Q}.
18                         OFER BUSANI, TIMO SEPPÄLÄINEN, AND EVAN SORENSEN

On this event, for an arbitrary direction ξ, and t, x, y ∈ R, define
(5.13)         Wξ− (y, t; x, t) = lim Wα (y, t; x, t) and Wξ+ (y, t; x, t) = lim Wα (y, t; x, t).
                                   Q∋α↗ξ                                              Q∋α↘ξ

By Theorem 4.3(v), these limits exist for all t ∈ R. Complete the definition by setting,
                              for s < t, Wξ (x, s; y, t) = sup{L(x, s; z, t) + Wξ (z, t; y, t)},
(5.14)                                                        z∈R
               and finally for s > t, Wξ (x, s; y, t) = −Wξ (y, t; x, s).
With this construction in place, we prove an intermediate lemma.
Lemma 5.12. The following hold on the event Ω1 , across all points, directions and signs.
   (i) For all x, y, t ∈ R, and ξ ∈ Q, Wξ− (y, t; x, t) = Wξ+ (y, t; x, t) = Wξ (y, t; x, t), where Wξ is
       the originally defined Busemann function from (5.12).
  (ii) Horizontal Busemann functions are additive: ∀ x, y, z, t ∈ R, ξ ∈ R, and  ∈ {−, +},
                               Wξ (x, t; y, t) + Wξ (y, t; z, t) = Wξ (x, t; z, t).
     (iii) For every t, ξ ∈ R, the limits (5.13) hold uniformly over (x, y) on compact sets. Further,
           for each t, ξ ∈ R and  ∈ {−, +}, these limits hold in the same sense:
(5.15)          lim Wα (y, t; x, t) = Wξ− (y, t; x, t) and         lim Wα (y, t; x, t) = Wξ+ (y, t; x, t).
                α↗ξ                                               α↘ξ

     (iv) For every ξ ∈ R,  ∈ {−, +}, (p, q) 7→ Wξ (p; q) is continuous, and for each t ∈ R,
(5.16)                                     lim x−1 Wξ (x, t; 0, t) = 2ξ.
                                         x→±∞

Proof. We prove Item (i) last.
Item (ii) follows from the same property in rational directions (Theorem 4.3(ii)).
Item (iii): The monotonicity of the horizontal Busemann process from Theorem 4.3(v) extends to
all directions by limits. That is, for any two rational directions ξ1 < ξ2 and any real x < y, and t,
(5.17)            Wξ1 − (y, t; x, t) ≤ Wξ1 (y, t; x, t) ≤ Wξ1 + (y, t; x, t) ≤ Wξ2 − (y, t; x, t),
and when ξ1 ∈/ Q, the same monotonicity holds, removing the middle term that does not distinguish

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:23:50</summary>

````text
<current_time_reminder>It is 2026-12-13 19:23:50 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 19:24:01</summary>

**Ordering halfplane rewards**

</details>

*Tool call — 2026-12-13 19:24:02*

````text
exec
text(await tools.web__run({search_query:[{q:'Damron Hanson Busemann limits geodesic fixed direction Theorem 2 bigeodesics arxiv 2015'}],response_length:'short'}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Bigeodesics in first-passage percolation (https://arxiv.org/abs/1512.00804)
citeturn204academia12 [wordlim: 200] Published: 11.0 years ago; Authors: Michael Damron, Jack Hanson ... A distance-minimizing path between points x and y is called a geodesic, and a bigeodesic is a doubly-infinite path whose segments are geodesics. ... In this paper, we show that there are no bigeodesics with one end directed in any deterministic direction, assuming the shape boundary is differentiable.
--------------------------------------------------------------------------------
# Bigeodesics in first-passage percolation (https://arxiv.org/pdf/1512.00804#page=1)
citeturn204search13 [wordlim: 200] Published: 10.4 years ago; Crawled: 2 weeks ago; **Michael Damron*** ... **Jack Hanson**† ... A distance-minimizing path between points \(x\) and \(y\) is called a geodesic, and a bigeodesic is a doubly-infinite path whose segments are geodesics. ... In this paper, we show that there are no bigeodesics with one end directed in any deterministic direction, assuming the shape boundary is differentiable. ... **Document identifier:** arXiv:1512.00804v2 [math.PR]
--------------------------------------------------------------------------------
5.2 In other directions and what is known about limits (https://people.bath.ac.uk/ados20/ris2016/damron_course.pdf#page=17)
citeturn204search14 [wordlim: 200] Published: 10.4 years ago; Crawled: 7 months ago; What is known about these “Busemann limits?” ... Damron-Hanson ’15 [11, Theorem 2] showed that this limit exists for any fixed \(\theta\) in 2d if the limit shape boundary is differentiable.
--------------------------------------------------------------------------------
# 5.6 Nonexistence of Bigeodesics in fixed directions (https://sites.math.duke.edu/~rtd/FPP/50yrsFPP.pdf#page=123)
citeturn204search15 [wordlim: 200] Published: 10.2 years ago; Crawled: last month; Recently, Busemann functions have been used in last-passage percolation models by Seppäläinen, Rassoul-Agha, and Georgiou to prove analogues (and improved versions) of the directional results from [59] in FPP. ... These theorems address the “uniqueness” issue in Newman’s conjectures about infinite geodesics, and consequently rule out bigeodesics in fixed directions. ... In that paper, the following theorem is proved for general passage-time distributions considered in the first work of Damron-Hanson [59], but we will focus again on i.i.d. weights, assuming I and II from Section 5.4.

We will again make some assumptions on the limiting shape: let \(\theta\in[0,2\pi)\) and let \(v_\theta\) be the point on the boundary of the limit shape in direction \(\theta\). ... For each \(x\in\mathbb Z^2\), there is an infinite geodesic \(\Gamma_x\) that is directed in \(S_\theta\) such that for any (random) sequence \((x_n)\) of points directed in \(S_\theta\),
----------------------------------------------------------------------
… [12726 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:24:04</summary>

````text
<current_time_reminder>It is 2026-12-13 19:24:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 19:24:13*

````text
exec
await eval(load('k'))(`mkdir -p martin/src; curl -sSfL --max-time 12 https://arxiv.org/pdf/1512.00804v2 -o refs/1512.00804v2.pdf;pdftotext -layout refs/1512.00804v2.pdf refs/1512.00804v2.txt;grep -n -A14 '^Theorem 2\\.' refs/1512.00804v2.txt |head -19; sed -e 's/mean/martin/g' mean/build.sh >martin/build.sh;chmod 700 martin/build.sh;sed 's/A conditional mean test for the directed landscape/Passage times to infinity in planar first-passage percolation/g;s/A criterion for the KPZ scaling limit in planar first-passage percolation./The joint scaling limit of the bulk field and its horofunctions./g' mean/src/00.tex > martin/src/00.tex; du -h refs/*|tail -9; ls -la martin`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

200:Theorem 2. Assume A1’ or A2’. Further, for θ ∈ [0, 2π), assume (2.1) and (2.2). With
201-probability one, for each x, y ∈ Z2 and (possibly random) sequence (xn ) directed in S, the
202-limit
203-                              B(x, y) = lim [T (x, xn ) − T (y, xn )]
204-                                           n
205-
206-exists. Furthermore, letting ρ be the unique vector in R2 such that {r ∈ R2 : r · ρ = 1} is the
207-tangent line to B in direction θ, one has:
208-  1. EB(0, x) = ρ · x for x ∈ Z2 .
209-  2. For each ǫ > 0, the set of x ∈ Z2 such that |B(0, x) − ρ · x| > ǫkxk1 is almost surely
210-     finite.
211-   The limit B is sometimes called a Busemann function. See [3, Section 5].
212-
213-2.3    Connection to the disordered ferromagnet
214-Our main theorem on bigeodesics has implications for the ground states of disordered ferro-
--
275:Theorem 2.1. Assume A1’ or A2’. Further, for θ = 0, assume (2.1) and (2.2). Then
276-(2.3) holds.
277-Proof. Assume that lim supn P(⌊n/2⌋e1 is in a geodesic from 0 to ne1 ) > 0. Then by trans-
232K	refs/1812.00309.txt
1.9M	refs/2203.13242v8.pdf
304K	refs/2203.13242v8.txt
704K	refs/2310.09284v4.pdf
232K	refs/2310.09284v4.txt
808K	refs/2412.13032.pdf
192K	refs/2412.13032.txt
448K	refs/2605.21366v3.pdf
136K	refs/2605.21366v3.txt
total 16
drwxr-x---+  3 scott scott 4096 Dec 13 19:24 .
drwxr-x---+ 10 scott scott 4096 Dec 13 19:24 ..
-rwx------+  1 scott scott  483 Dec 13 19:24 build.sh
drwxr-x---+  2 scott scott 4096 Dec 13 19:24 src

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:24:13</summary>

````text
<current_time_reminder>It is 2026-12-13 19:24:13 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 19:24:17 UTC

The fixed-direction argument also handles tied edge weights. I split a trip at its last visit to a column, then compare the remaining passage differences with two tilted strip problems. Their expected gap tends to zero. This gives a route to actual lattice Busemann limits under the shape and tail bounds, without choosing a unique geodesic.

*Tool call — 2026-12-13 19:25:30*

````text
exec
await eval(load("kf"))('martin/plan.md',String.raw`2026-12-13 19:24 UTC. Separate supplement for scaling limit question. Proposed extension from bulk to all FPP horofunctions including exceptional directions and arbitrary distant endpoints. Work by me only, no claim external review. No editing frozen manuscripts or Lean code. Companion sources and hashes L frozen landscape.pdf 28pp fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c and P planar v3 129pp 6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584b9e3b9dc49da5d. Inputs for this paper: i.i.d. nonnegative finite exponential moment; norm, positive quadratic C^2 chart in neighborhood of deterministic slope t=θ (constant, can allow sequence with uniformity), pointwise stretched tail in 1/3 units for every T in all directions, and as separate assumption bulk convergence to the directed landscape as in L Thm A with positive a,b. FPP law with atoms included. No hidden ties assumptions.
Definitions x=P_θ(u)/(a n^2/3), s=u1/n, f_v(u)=T(0,v)-T(u,v) normalized, H_{n,v}(p)=(f_v(u)-ℓ_θ(u))/(b n^1/3) interpolated, ξ_n(v)=x_v/s_v. Compact direction I=[c,d]. Let G_n(m) closure of pairs in I×C_loc(R²) from v1≥m. G_n(∞)=intersection for all m, lattice horofunctions from vertex escapes within I. Critical point boundary slopes: define deterministic endpoint uniqueness independently below. Goal joint K, G_n(m_n), G_n(∞) with m_n/n→∞ both converge in law to same full graph G. Also graphs in [m_n,2m_n] and for vertex v1=m_n if weights bounded or log m_n=o(n^1/3). True directional Busemann and ordered arc solution.
Continuum: BSS arXiv:2203.13242v8 Theorems 5.1(i)-(vii),5.3(iii),5.5(ii)-(iii),Lemma5.12(iv) all on one event. Signed Busemann W^ξ±(p;0), η ξ increase means increments along horizontal nondecreasing. Exceptional ξ countable dense avoiding any fixed countable list, at instability difference on level 0 increasing unbounded both tails. At fixed level centered right choice stationary horizon with variance 2 and drifts 2ξ. Rassoul-Agha Sweeney [RS] arXiv:2605.21366v3 Thm2.3,3.15: h(0)=0 eternal h(x,s)=sup_y L(x,s;y,t)+h(y,t) for each s<t, x^{-1}h(x,0)→2ξ both ends implies exactly h=W^- ∨ W^+ max-plus combination with one zero shift other nonpositive. All are DL horofunctions. Graph compact by BSS 5.1(v). Order by ξ, fixed fiber d: M_d(f,g)=max(f,g+d)−d_+, d from −∞ to +∞. Continuous incl ends. J=ξ+∑2^-m arctan(h(m,0)-h(-m,0)); strictly increasing on G. Distinct combination coefficients seen from tails, sign of increments by increasing W^+−W^- and BSS ordering between ξ's. J image interval via right/left limits and intermediate d at jumps. Measurable using rational slopes and counting jumps with arctan sums, generalized inverses or dyadic interpolation. 
Lattice scale-free cone: point concentration T−μ ≤ |r|^1/2 outside stretched exceptional from any fixed base u all pairs in C r-ball, for r larger than Z. Chord slope exact near θ; compare μ(w)−ℓ_c(w) ≤ C sqrt r at earlier visit w with r≤|w|≤2r and subsequent z with |z|≤4r and chord slope in chart. Uniform curvature ⇒ |slope(w)-slope(z)|≤ C r^-1/4. March to doubled radii until terminal, then sum backwards (include final z even if much shorter than w), proves simultaneous every path toward compact subchart, no union on slopes. Thus visits to starting column within Z, each face cost bound D−T≤Z for deterministic pair via free recovery at both ends using prescribed paths; half-plane last-exit cost T_R(i,v) from (R,i) stays to right after first step, strip D within, and prefix substitution at intermediate vertex z via D. Repeat with D−T bounded by sqrt r for z in chart; yields same angle bound. 
Actual lattice Busemann: for fixed R,i<j, arrival difference C_R(i,v)−C_R(j,v) = change in reward, bounded. At first hit R+s both minima via D_s(i,l)+continuation depending only l in open half-plane (allowed to return). At any α interior and v→α infinity, first hits s large lie in α s±Cs^3/4+o_v(s), pathwise. Compare with G_s^p(i)=min_l D_s(i,l)−p l, p±=g'(α±ε), optimizing heights for all i,j eventually outside band by strict curvature and point tails. G_s^p(i)−G_s^p(j) increases with p, expected p(j-i). Squeeze all escape nets by deterministic s_r→∞ for ε_r=2^-r, gap shrinks a.s. by expectation, first/last-hit law. For random α arbitrary compare α1<α2 using common s or switches G_s^p. Last split T(u,v)=min_l(T(u,(R,l))+C_R(l,v)) for u1≤R; infinite minima reduce to finite random l uniform over rays by cone. Then actual free f_v(u)→f^α(u) for fixed α; monotone half-plane differences on dense countable deterministic yields càdlàg sides for all angles via maxima on finite exits. Every side is actual cluster point at that ray (diagonalize). All directions at continuity point have unique limits. At fixed R=0 and starts i<j, if last exits separated uniformly, compare optimizing free costs to obtain f^α(j)−f^α(i) ordered in α (free literal Monge false at microscopic scale). For distant opposite starts ±a n^2/3 m, m≥1, union bound over m summable simultaneous for all n large, uniform in α. Interpolate after max mixing at lattice sites, use same ξ on jump. Left/right profiles ordered in each J term. 
Bulk geometry (can cite B 3.2 at each tilt OR supply independent proof using point bound only): For every fixed A,D all starts in scaled box B_A, all v1≥2^j n, |ξ_n(v)|≤D, cut z at 2^j n along path. Need at least one z with |ξ_n(z)-ξ_n(v)| ≤ C_A Z(1+j)^C2^-j/3 for j≥J(Z,A). Use s=2^k n, v1∈[2s,4s], z at s. Volumes u,v in time O(s), transverse relative θ ≤C(A+D)(s/n)^1/3 s^2/3, unknown z. Uniform window estimate for T−μ all endpoints at time separation [s/2,5s] and bounded slope, error Cs^1/3 (Z+k+log(2+|P_θ(z)|/s^2/3))^C. Derive via inner/outer net chaining with slopes at mesh s^-1/3 & intercept s^2/3 through chord, chart slightly enlarged, number poly(B). For z outside chart plus triangle, use rough concentration over all sites (u,z,v) via polynomial count and strict gap of μ−ℓ_q away from cone to exclude. 
… [3263 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 19:25:30</summary>

````text
<current_time_reminder>It is 2026-12-13 19:25:30 UTC.</current_time_reminder>
````

</details>


---

[index](README.md) · [previous](part-013.md) · [next](part-015.md)
