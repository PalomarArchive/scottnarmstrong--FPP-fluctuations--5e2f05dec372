# Astra session, part 4 of 15 (2026-12-13 00:13:44 – 2026-12-13 02:26:58 UTC)

[index](README.md) · [previous](part-003.md) · [next](part-005.md)
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\end{lemma}

\begin{proof}
We use the following finite consequence of the disjoint occurrence inequality~\cite{BKR}. For a finite family of events~$E_i$ in a finite independent product, each determined by a specified set~$A_i$ of coordinates,
\begin{equation}\label{finiteBK}
 \PP\big(\exists\,i,j:\ E_i,E_j\ \text{occur and }A_i\cap A_j=\varnothing\big)
 \le \PP\big(\textstyle\bigcup_i E_i\big)^2 .
\end{equation}
One can approximate the finitely many events in probability by events using finite partitions of their own coordinates, and then apply the finite-product inequality to the union. This also covers completed sigma fields.

Fix~$\delta>0$ and require the two compact graphs to be at distance at least~$10\delta$. Use a fine dyadic time mesh of~$J$ with step~$r$. Test lists of consecutive mesh nodes with spatial positions on a finite grid in~$[-B-1,B+1]$, with steps at most~$c_0\delta$ for a small constant~$c_0$. Test that the sum of step costs minus the single endpoint kinetic cost is strictly less than~$-a''$, where~$a'<a''<a$. Require the two polygonal lists to be at distance at least~$6\delta$. Any two paths under consideration pass these strict cost tests for all sufficiently fine time meshes and then sufficiently fine spatial grids. Indeed restrict to mesh nodes inside each domain, use continuity of the action at the ends and the bound of each sum by the action, and approximate the finitely many positions. Spatial continuity allows the finite grids to exhaust a countable dense set.

At fixed meshes the event of two successful lists is open in the step values. Its probability in the limit is bounded by the lower limit of the original probabilities. In the original model restrict each step of a list to a~$\delta$ neighborhood of its graph in rescaled space-time. The chance of changing any of the tested step costs is bounded by~\eqref{inderr} summed over steps, uniformly in the spatial grid. Here one uses the longitudinal bound~$C r$ of Lemma~\ref{tube} as well as~\eqref{tube2}, taking~$r$ small compared with~$\delta$ and covering by cells as before. Use as coordinates the noise in unit squares in original units. The restricted tests for separated lists have disjoint determining sets for sufficiently large~$L$, even after the locality enlargement. Thus~\eqref{finiteBK} bounds the probability by the square of the probability of one successful restricted list, up to the stated error.

Such a list implies an unrestricted single chord satisfying the same strict test, by concatenation and the triangle inequality. The time endpoints range over a finite mesh. Taking the upper limit using closed inequalities and compact spatial endpoints bounds the last probability by the one in~\eqref{square}. Exhaust the spatial grids, let~$r\downarrow0$ using~\eqref{inderr}, and then let~$\delta\downarrow0$. This proves the assertion. Existence events can be read in the completion by projection in continuous path sp
… [6 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:13:44</summary>

````text
<current_time_reminder>It is 2026-12-13 00:13:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:15:14*

````text
exec
store("ablnote",`async(s,mode=">>")=>await eval(load("epfile"))("separating.tex",s,mode)`)
let head=(await eval(load("readEP"))("growth.tex")).split("\\title{")[0].replaceAll("Two sources and the fluctuation scale in planar first-passage percolation","Matching lower bound for a planar scalar metric").replaceAll("Two sources in planar first-passage percolation","Lower bound for a planar scalar metric")
await eval(load("ablnote"))(head+String.raw`\newcommand{\ang}{\operatorname{ang}}
\newcommand{\diam}{\operatorname{diam}}
\newcommand{\dX}{\mathfrak X}
\newcommand{\act}{\mathcal G}
\title{A matching fluctuation lower bound\\for a planar scalar metric}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This draft continues the two-source argument of~\cite{up} for the scalar metric of Armstrong and Bou-Rabee~\cite{AB}. We propose a variance lower bound of order~$n^{2/3}$ if there is a strictly favorable crossing on even one fixed scale. The proof moves one source away from the other. The gap between their translated regions supplies independent noise in which a favorable crossing can improve the old minimum. Because a single noise square can affect the metric on both sides of the interface, the proof needs a crossing with a large expected saving. We obtain it by choosing from many possible scales.

\section{Setting and result}

Let~$\omega$ be Gaussian white noise or a homogeneous Poisson process in~$\R^2$. The scalar density~$\varrho(\omega,x)$ is jointly Borel, determined at~$x$ by the noise in its closed unit ball, equivariant under translations and rotations and bounded above and below by positive constants. Write~$T$ for the distance obtained by minimizing the integral of the density against arclength, using the infimum over rectifiable curves. Rescale costs so that~$\lim_{s\to\infty}s^{-1}\E T(0,se_1)=1$. Denote the lower and upper density bounds after rescaling by~$m,M$ and put~$T_s=T(0,se_1)$. Assume the following condition of~\cite{up}.
\begin{description}
\item[(S)] For some~$s_0,b_0,\kappa_0>0$, with positive probability the cost from~$0$ to~$s_0e_1$ in~$[0,s_0]\times[-b_0,b_0]$, with the density set to~$M$ in its boundary layer of width one, is strictly less than~$(1-\kappa_0)s_0$.
\end{description}

\begin{thm}\label{both}
Under \textup{(S)}, for some~$c_1,C>0$ and all sufficiently large real~$n$,
\begin{equation}\label{goal}
 c_1 n^{2/3}\le \Var T_n\le C n^{2/3}.
\end{equation}
\end{thm}
The upper bound is Theorem~A of~\cite{up}. If \textup{(S)} fails, Corollary~9.1 of that draft instead gives a bound by every strictly positive power for the error in exponential norm. The distinction is necessary at least for constant densities.

\subsection{Estimates from the upper bound}

We recall the notation and main inputs. For~$s\ge1$ put
\begin{align}
 q(s)&=\ps{T_s-s},\qquad \ps{X}=\inf\{b>0:\E e^{|X|/b}\le2\},\nonumber\\
 R(t)&=t^\rho\max\big(1,\max_{1\le s\le t}q(s)s^{-\rho}\big),
 \qquad w(t)=\sqrt{tR(t)},\qquad \rho=1/100 .\label{scale}
\end{align}
Call a length~$s$ a record if~$q(s)=R(s)$. By~\cite[Sections~3, 4 and 8]{up}, with~$\beta=7/10$,
\begin{align}
 (t/s)^\rho&\le R(t)/R(s)\le C(t/s)^\beta\qquad(1\le s\le t),\label{growth}\\
 c_1 s^{1/20}&\le q(s)\le C s^{1/3}\qquad(s\text{ large}).\label{qbd}
\end{align}
For every sufficiently large~$L$ there are records in at least~$c_1\log L$ dyadic intervals contained in~$[L^{100},L^{4000}]$. At each sufficiently large record~$s$, with probability at least~$p_1>0$, one can cross from zero to~$se_1$ inside the rectangle of length~$s$ and half-width~$B_1 w(s)$ centered about the chord at cost at most~$s-g R(s)$, where~$g>0$ is fixed, even with the upper density in the unit boundary layer~\cite[Corollary~4.4]{up}. This event uses only the noise of the rectangle.

Use the strip~$\Sigma_n=[0,n]\times\R$ with density set to~$M$ at distance at most one from either face, and write~$d$ for its intrinsic distance and~$V$ for distance to the terminal face. Let~$F(a)=V((0,a))$. We use geodesics for the \emph{distance}, with lengths defined by partition sums. As explained in~\cite[Section~1]{up}, the deterministic metric bounds give compactness, existence and measurable choices. The scalar integral itself need not attain the infimum. The metric lengths of subpaths on open sets of agreement of densities are identical by locality and the deterministic bounds. In particular every minimizing subpath has Euclidean length at most~$M/m$ times the distance between its endpoints in the Euclidean metric. We use completed sigma fields throughout.

For~$a<b$ and~$c\in\R$ set
\begin{align}
 A(x)&=d((0,a),x),\qquad B(x)=c+d((0,b),x),\nonumber\\
 D(x)&=\min(A(x),B(x)),\qquad U=\min(F(a),F(b)+c).\label{arrival}
\end{align}
A point has strict type~$A$ if~$A(x)<B(x)$, with the opposite definition for~$B$. An incoming minimizing path to such a point from its preferred source stays entirely of that strict type. A contact at~$p\in\Z^2\cap\Sigma_n$ with allowance~$h\ge1$ means the event
\begin{equation}\label{contact}
 E_p(h,c)=\left\{D(p)+V(p)\le U+h,\ 
       \text{both strict types occur within distance~$h$ of~$p$}\right\},
\end{equation}
where the last distance is Euclidean. We use the polynomial estimate of~\cite[Proposition~7.1]{up},
\begin{equation}\label{J}
 J(h)=\int_\R\sum_p\PP(E_p(h,c))\,\diff c\le C h^C .
\end{equation}

\begin{lemma}\label{erase}
Suppose for each fixed~$p,c$ an event~$\mathcal E_{p,c}$, possibly using auxiliary randomness, has conditional probability at most~$\varepsilon$ given the original noise outside~$B(p,d_0)$. For~$1\le h\le d_0$, the contribution to~\eqref{J} with this extra condition, over~$p$ farther than~$C_* d_0$ from both sources, is at most~$C\varepsilon d_0^C$. If the event does not depend on~$c$, the distance condition on~$p$ can be omitted. Here~$C_*$ is a fixed sufficiently large constant.
\end{lemma}

\begin{proof}
Given th
… [9258 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:15:14</summary>

````text
<current_time_reminder>It is 2026-12-13 00:15:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:16:31*

````text
exec
await eval(load("ablnote"))(String.raw`
\section{Choosing a scale with accurate local costs}\label{tests}

We prepare a local estimate in the two fields~$\omega$ and~$\omega^A$. In this section coordinates are relative to a fixed label~$p$, writing~$\xi=x_1-p_1$ and~$\eta=x_2-p_2$. The random variables for a single field are defined with its \emph{free} metric. Write~$r_j=2^j$ for~$j\ge0$. Fix small positive constants
\begin{equation*}
 \tau=\varepsilon=\rho/10 .
\end{equation*}
For~$c_0>0$ sufficiently small depending on~$m,M$ define
\begin{equation}\label{Z}
 Z_j=\sup_{\substack{r_j\le |x-p|\le2r_j\\ |x-y|\le c_0 r_j}}
 \frac{\big|T(x,y)-|x-y|\big|}
 {R(r_j)\big(1+(|\eta(x)|+|\eta(y)|)/w(r_j)\big)^\tau}.
\end{equation}

\begin{lemma}\label{ann}
The norms~$\ps{Z_j}$ are bounded uniformly. Each~$Z_j$ for all large~$j$ uses only noise in the annulus of radii~$r_j/2$ and~$4r_j$ about~$p$.
\end{lemma}

\begin{proof}
The locality assertion follows from~$m,M$ by taking~$c_0$ small. The bounded initial indices have deterministic bounds. To prove the norm estimate take~$r=r_j$ and first consider chords of length between~$u$ and~$2u$, with dyadic~$1\le u\le r$. Bound the two absolute transverse positions by~$J w(r)$, where~$J\ge1$ is dyadic. Cover the relevant region by rectangles of transverse width~$c_2 w(u)$ and longitudinal length
\begin{equation*}
 c_2 u\,w(u)/(J w(r)).
\end{equation*}
For~$u$ sufficiently large and~$c_2$ small these are short compared with~$u$. For any two of them containing such a chord, both are within transverse distance~$C w(u)$ of the line of their center chord. Indeed the sine of the angle to the horizontal is bounded by~$C J w(r)/u$. The number of pairs is at most a fixed power of~$2J r/u$, by~\eqref{growth}. The rotated rectangle estimate of~\cite[Lemma~3.1]{up} with reference length~$u$ gives an exponential norm~$C R(u)$ for the supremum of the absolute error for each pair. The bound also follows from the deterministic metric bounds at bounded~$u$. Taking the maximum over the pairs costs a factor~$C\log(2J r/u)$.

Group positions by the smallest dyadic~$J$ covering them. After division in~\eqref{Z}, we may sum these estimates since
\begin{equation*}
 \sum_{u\le r}\sum_{J\ge1}(u/r)^\rho J^{-\tau}\log(2Jr/u)\le C
\end{equation*}
on the dyadic sets. Chords shorter than one satisfy a constant bound directly. This proves the lemma.
\end{proof}

Take a large number~$L$ and let~$D_*$ be the first dyadic number at least~$L^{1000000}$. Take a fixed positive integer~$k$, to be chosen large independently of~$L$. Use records~$s$ in the range from~$L^{100}$ to~$L^{4000}$, one in each of the dyadic intervals from~\eqref{qbd} and the assertion following it. Set
\begin{equation}\label{units}
 l=ks,\qquad H=kR(s),\qquad w=k w(s)=\sqrt{lH},\qquad i=\lfloor\log_2 l\rfloor .
\end{equation}
Keep only one such record per~$i$, giving an index set~$\cI$ with
\begin{equation*}
 c_1\log L\le|\cI|\le C\log L .
\end{equation*}
Indeed multiplication by the same~$k$ allows at most a bounded number of selected records from distinct original intervals to give the same index. The constants in the count are independent of~$k$.

For an index~$i$ require
\begin{equation}\label{test}
 Z_j\le B\,2^{\varepsilon |j-i|}\qquad
 (0\le j\le \log_2 D_*+C_0').
\end{equation}
Here~$C_0'$ is a fixed sufficiently large integer so the estimates below can use fixed enlargements of balls up to radius~$D_*$. We take~$B\ge1$ large.

\begin{lemma}\label{failure}
For any~$A_0<\infty$ one can take~$B$ large enough, independently of~$k$, so that for a single field the probability that at least one third of the indices fail~\eqref{test} is at most~$L^{-A_0}$ for sufficiently large~$L$. In particular, at centers~$p$ farther than~$D_*^2$ from the sources, the integrated contribution in~\eqref{J} at any fixed allowance~$h$ of having no index passing~\eqref{test} in both~$\omega$ and~$\omega^A$ is~$o_L(1)$ for a fixed sufficiently large~$B$.
\end{lemma}

\begin{proof}
For each~$j$ count the indices that fail by reason of~$Z_j$, writing~$N_j$ for the count. By Lemma~\ref{ann},
\begin{equation*}
 \PP(N_j\ge u)\le C\exp(-c_1 B\,2^{\varepsilon (u-2)/2})\qquad(u\ge1).
\end{equation*}
Indeed among~$u$ distinct integers one has distance at least~$(u-2)/2$ from~$j$. Thus~$\E e^{c_2 B N_j}\le 1+C e^{-c_3 B}$ for some fixed~$c_2,c_3>0$. The finitely many initial indices in Lemma~\ref{ann} can be made harmless by increasing~$B$. Within each residue class modulo a fixed integer the remaining counts are independent. If at least one third of the indices fail, then~$\sum_j N_j\ge c_1\log L$. There are at most~$C\log L$ values of~$j$, with fixed constants. Exponentiate within the residue classes to obtain the first assertion.

All tests use only the noise of a fixed multiple of~$B(p,D_*)$. For~$\omega^A$ their joint law conditional on the old noise outside a slightly larger ball is the ordinary law, by the conditional observation about~$\omega^A$ and the use of entire noise squares. Thus failure of at least one third in either field has conditional probability at most~$2L^{-A_0}$. Apply Lemma~\ref{erase} with erasure radius~$C D_*$ and~$A_0$ large enough to beat its polynomial cost. This proves the second assertion.
\end{proof}

\subsection{Consequences at a passing index}

In the following bounds a subscript on~$C$ indicates parameters on which the constant is allowed to depend in addition to the model. We keep the dependence on~$k$ separate from~$B$.

\begin{lemma}\label{chords}
If~\eqref{test} holds in a field, for dyadic~$r=r_j\le D_*$ put~$b_j=B\,2^{\varepsilon|j-i|}$. In~$B(p,C_0 r)$ for fixed~$C_0$ we have
\begin{equation}\label{chord}
 |T(x,y)-|x-y||\le C b_j^2 R(r)
 \big(1+(|\eta(x)|+|\eta(y)|)/w(r)\big)^\tau .
\end{equation}
Here~$C_0'$ in~\eqref{test} can be fixed in advance depending only on the fixed enlargement and the metric bounds.
\end{lemma}

\begin{proof}
Follow either the straight chord or a distance-minimizing path,
… [4543 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:16:31</summary>

````text
<current_time_reminder>It is 2026-12-13 00:16:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:17:20*

````text
exec
await eval(load("ablnote"))(String.raw`
\section{The gain from fresh noise}

Suppose~$P,Q$ are the chosen minimizing distance paths for~$F(a),F(b)$ and~$\Delta=F(a)-F(b)$. Fix a large constant~$b_0'$ and use starting time differences
\begin{equation}\label{time}
 \Delta+b_0'<c<\Delta+b_0'+1 .
\end{equation}
Use the tolerance~$b_*=b_0'+1$ in Lemma~\ref{loss}. Suppose~$Q$ starts in strict type~$B$ and enters strict type~$A$. Along~$Q$ the function~$A-B$ is nonincreasing, since~$B$ increases by distance length. For fixed old field, the path~$Q$ is chosen independently of~$c$, so except for countably many~$c$ there is no nontrivial interval of equality, by monotonicity. There is a switch point~$z$ with strict~$B$ before and strict~$A$ after it. Take a point~$z'$ of strict type~$A$ immediately after, at distance length at most one from~$z$. A minimizing~$A$ prefix to~$z'$ followed by~$Q$ from there onwards gives a strict~$A$ route~$P_*$ of total time at most~$U+b_*$. Put~$p=\lfloor z\rfloor$ coordinatewise. We have~$E_p(h_0,c)$ for fixed~$h_0$ depending only on the tolerance and density bounds. Indeed use the strict points on either side of~$z$ and the cost of~$Q$ through~$z$.

Assume that~$p$ is farther than~$D_*^2$ from the faces, regular above~$D_*/2$ as in Lemma~\ref{rough}, and passes~\eqref{test} in both fields at an index~$i$. We show how to improve the transferred route with the aid of a resampling at that index. We take~$R_*\ge D_*^2$.

\begin{prop}\label{saver}
There are a small fixed~$\lambda>0$ and a sufficiently large fixed~$k$ such that the following holds for all large~$L$. On the assumptions just given, a specified finite set of unused destination squares can be filled afresh, with conditional probability at least~$p_1^k$ of giving
\begin{equation}\label{gain}
 \widetilde U\le U+L(c)-gH/2 .
\end{equation}
The set is determined by~$p$ and~$i$. The values of~$\widetilde U$ in~\eqref{gain} refer to the field after this fresh filling.
\end{prop}

\begin{proof}
We first record that the error in~\eqref{chord} in either field for~$|x-p|,|y-p|\le C l$ and~$|\eta(x)|,|\eta(y)|\le C w$ is at most~$\delta_k H$, where~$\delta_k\to0$ as~$k\to\infty$ after~$B$. In fact~$w/w(l)=\sqrt{H/R(l)}$ and~$R(l)/H\le C k^{\beta-1}$ by~\eqref{growth}. The error divided by~$H$ is thus at most~$C B^2 k^{-(1-\beta)(1-\tau/2)}$. By Lemma~\ref{align} the two routes~$Q,P_*$ satisfy
\begin{equation}\label{lowpos}
 |\eta|\le \delta_k w\qquad(-5l\le\xi\le-l),
\end{equation}
after increasing~$\delta_k$ by another quantity tending to zero. This applies to~$P_*$ using~$z'$ in the lemma. These estimates are uniform for all large~$L$ at each fixed~$k$.

\paragraph{The exposed rectangle.}
Use coordinates relative to~$p$ and put
\begin{equation}\label{exposed}
 \cR=\{-3l\le\xi\le-2l,\quad \lambda w/2\le\eta\le3\lambda w/2\}.
\end{equation}
Take~$k$ sufficiently large after~$\lambda$ that~$\delta_k<\lambda/10$. Every point~$x$ of the ten-neighborhood of~$\cR$ has strict type~$B$. Indeed at its longitudinal coordinate there is a point~$q$ of~$Q$ before the switch. By~\eqref{lowpos}, the cost of the vertical connection is~$O(w)=o(l)$ as~$L\to\infty$. But~$D(q)\le D(z)-m l$ for large~$L$. Thus~$D(x)\le D(z)-m l/2$. Any minimizing arrival at~$x$ from the first source cannot meet the strict~$B$ part of~$Q$. It also cannot meet the part after the switch, since all along that part~$D\ge D(z)-b_*$ by near-optimality. The upward vertical ray from~$x$ misses~$Q$ by~\eqref{lowpos}. This contradicts the alternating boundary endpoints argument of Lemma~\ref{loss}, with the sources reversed. This proves strict type~$B$.

For any fixed sufficiently large~$C_1$, every point of the translate of~$B(p,C_1 l)$ down by~$R_*$ has strict type~$A$ in the old field. Its downward vertical ray misses~$P_*$ by Lemma~\ref{rough}, since all points on that ray are at transverse distance~$\ge R_*-C_1l-O(1)$ from~$z'$ and at longitudinal distance~$O(l)$ from it. A strict~$B$ prefix, or any minimizing arrival from the second source, would have to meet~$P_*$, which is strictly of type~$A$. The metric at these points and on the ray is the strip metric, since only transverse coordinates change.

It follows that in this ball, with a fixed margin removed at its boundary, the field after translation, pulled back to the original coordinates, agrees with~$\omega^A$. In fact all destination squares there have old label~$A$, so none is filled in place by~$B$. An old~$A$ square is copied exactly, and an old~$B$ square has the independent fill~$\sigma_J$ at its translated position. In particular every square meeting~$\cR$ has old label~$B$ by the strict assertion in its ten-neighborhood, and its translated destination is unused before the independent fills. These are the specified squares of the proposition.

\paragraph{Connections in the field~$\omega^A$.}
Take~$x_-,x_+$ on~$P_*$ in path order at~$\xi=-4l,-l$, respectively, before the visit to~$z'$. Such points exist by the distance from the initial face. Let~$u_-,u_+$ be the two longitudinal face centers of~$\cR$ in order. Define
\begin{equation*}
 v_-=u_--\gamma H e_1,\qquad v_+=u_++\gamma H e_1
\end{equation*}
where~$\gamma>0$ is fixed small compared with~$g/(1+M)$. In the free metric of~$\omega^A$ connect~$x_-$ to~$v_-$ and~$v_+$ to~$x_+$. Each connection costs at most
\begin{equation}\label{connector}
 l-\gamma H+C\lambda^2 H+\delta_k H ,
\end{equation}
by~\eqref{lowpos}, the Euclidean chord formula and~\eqref{chord}, increasing the error~$\delta_k$ by a constant factor if needed. By the deterministic metric bounds all minimizing connections here stay in~$B(p,C_1 l)$ with a margin on taking~$C_1$ sufficiently large in terms of~$m,M$. The connections stay outside the ten-neighborhood of~$\cR$. Otherwise even reaching that neighborhood from the corresponding~$x_\pm$ costs at least~$l-10-\delta_k H$ by~\eqref{chord}. This contradicts~\eqref{connector} on choosing~$\lambda$ small after~$\gamma$, $k$ large a
… [1289 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:17:20</summary>

````text
<current_time_reminder>It is 2026-12-13 00:17:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:18:30*

````text
exec
await eval(load("ablnote"))(String.raw`
\section{Meetings and a positive increment}

\begin{lemma}\label{meet}
Take a diverging sequence of records~$n$. Along a subsequence there are~$\delta_0,p_0>0$ with the following property. Put~$W=w(n)$. Uniformly for~$r=b-a\in[\delta_0 W,2\delta_0 W]$ and any large \emph{fixed} depth~$d_0$, the paths~$P,Q$ from the preceding section, stopped at their first visits to the line of longitudinal coordinate~$n-d_0$, pass within Euclidean distance ten of each other with probability at least~$p_0$ for all sufficiently large~$n$.
\end{lemma}

\begin{proof}
At records, the normalized variables~$(F(a)-n)/R(n)$ have bounded fourth moments and expectations~$\ge0$ by~\cite[Lemma~4.5]{up}. They have probability bounded away from zero of being at most~$-g$ by the favorable rectangle event. Pass to a subsequence with a nonconstant limiting law. The normalized flat fields on the transverse scale~$W$ are equicontinuous in probability on compact intervals. We recall the details. For free costs between the two faces, this follows for compact transverse windows from the modulus in~\cite[Lemma~3.3]{up}. Minimizing over the final point is legitimate there after first restricting to a larger compact window. Indeed, cover the fixed starting window by finitely many cells of length~$W$ and the final line by cells of that length indexed by~$j\in\Z$. The free lower estimate for relevant endpoints, in units~$R(n)$ above~$n$, is~$c_1 j^2-C-U_j$ with~$\ps{U_j}\le C$ by~\cite[Lemma~3.1]{up}. Only endpoint differences up to~$C n$ are relevant by the metric bounds, and an upper competitor uses the horizontal endpoint. Sum these tails. Free and strip costs differ by~$o(R(n))$ in probability uniformly on each fixed pair of windows. For this, apply the free endpoint cones of~\cite[Lemma~4.3]{up} on a unit net of endpoint pairs after rotating the chord, at radius~$(\log n)^C$ with~$C$ large. All these directions tend uniformly to~$e_1$. With high probability the optimizing connection is inside the strip away from the boundary layers outside the endpoint balls, so one can change its ends as in~\cite[Corollary~4.4]{up}. The bounded effect of unit rounding extends the comparison. This proves the claimed modulus.

Choose a continuity point~$u$ where the limiting distribution function has value~$p_2\in(0,1)$, and put~$a_n=n+u R(n)$. Choosing a slightly smaller continuity point of probability strictly greater than~$p_2^2$ and using the modulus, for some small fixed~$\delta_0>0$ we have
\begin{equation}\label{joint}
 \PP(F(a)\le a_n,\ F(b)\le a_n)\ge p_2^2+c_2
\end{equation}
uniformly for the stated~$r$.

On this joint event, if the stopped paths remain farther than ten apart, they give disjoint local witnesses of costs less than~$a_n+1$ to the intermediate line. Here are details for the arbitrary Borel dependence on the noise. At each start use as events the existence of an integral path of cost~$<a_n+1$ to the intermediate line inside a specified finite union of closed unit grid squares intersected with the strip. Use the original strip density including its terminal modification, and allow these paths to go on either side of the intermediate line. Each event is determined by the noise squares whose closures are within distance one of this union. Only a fixed deterministic large box is needed at given~$n,a,b$ by the metric bounds. For each stopped distance path take the union of closed squares meeting its closed~$1/4$-neighborhood. All its determining squares are within distance~$1/4+2\sqrt{2}+1<5$ of the path. The path can be approximated in cost there by concatenating short integral competitors along a fine partition, using~$m,M$ to keep them in the neighborhood. Thus the two events hold with disjoint determining sets.

The van den Berg--Kesten--Reimer inequality gives for the probability of such disjoint occurrence an upper bound by the product of the probabilities of the unions for the respective starts. Indeed this is a finite collection of events in independent coordinates, each with a specified determining set. Approximate each in probability using finite partitions of its own coordinates and apply the finite-product inequality to the unions, then let the approximation errors tend to zero. This also covers completed sigma fields~\cite{BKR}. Each union implies a full strip cost less than~$a_n+1+M d_0$ by straight completion. Hence the product is at most~$p_2^2+o(1)$ for any fixed~$d_0$. This and~\eqref{joint} prove the lemma.
\end{proof}

Put~$C_n(r)=\tfrac12\E[(F(a)-F(a+r))^2]$, independent of~$a$ by transverse stationarity. We now sum the expected gains.

\begin{prop}\label{pos}
Along the subsequence of Lemma~\ref{meet}, for a fixed sufficiently large integer~$R_*$ one has
\begin{equation}\label{posinc}
 C_n(r+R_*)-C_n(r)\ge1
\end{equation}
for all~$r$ in the interval of that lemma, for all sufficiently large~$n$.
\end{prop}

\begin{proof}
Choose~$b_0'>20M+2$ in~\eqref{time}. At every point of~$P$ the unshifted difference~$A(x)-d((0,b),x)$ is at most~$\Delta$ by testing the other source along its suffix. Thus any point of~$Q$ within distance ten of~$P$ has strict type~$A$ at every~$c$ in~\eqref{time}. At~$(0,b)$ itself the type is~$B$ throughout this interval except on an event of probability tending to zero, since~$m r\le d((0,a),(0,b))$ and~$\Delta=O_{\PP}(R(n))$ with~$R(n)/r\to0$ by Lemma~\ref{meet} and its proof.

Take~$d_0=3D_*^2$ in Lemma~\ref{meet}, fixed when letting~$n$ grow. Hence with probability at least~$p_0-o_n(1)$ a switch occurs at depth at least~$d_0$ from the terminal face throughout~\eqref{time}, except for null values of~$c$. The switch is also farther than~$2D_*^2$ from the initial face with probability tending to one on this event. Indeed the two routes through~$z,z'$ are within fixed tolerance of their respective optima, and at least one of the source displacements to these points is larger than~$r/3$. Apply the initial cone estimate of~\cite[Lemma~4.3]{up}
… [5559 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:


Pages:           13
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
602:Overfull \hbox (5.76065pt too wide) in paragraph at lines 290--291

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:18:31</summary>

````text
<current_time_reminder>It is 2026-12-13 00:18:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:18:35*

````text
exec
await eval(load("ep"))("cp separating.tex checks/separating-v1.tex; sha256sum separating.tex separating.pdf >checks/separating-v1.sha256; python3 checks/inspect_growth.py separating.tex | tee checks/separating-v1.inventory; sed -n '600,614p' checks/build/separating.log")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

separating.tex 7016efc28d6f4ba24781ebf57b3e9c114e5ebf5d94fab206f9f8b06bcac9c0d0
inventory 45509 410
missing [] multiple []
cites Counter({'up': 20, 'AB': 1, 'BKR': 1})
markers ['draft', 'Proposed', 'draft', 'gap', 'draft', 'open', 'open', 'open', 'draft', 'draft']
55-61 \section{Setting and result} 
62-69 \begin{thm}\label{both} 
70-101 \subsection{Estimates from the upper bound} 
102-109 \begin{lemma}\label{erase} J
110-113 \subsection{A coarse directional estimate} 
114-121 \begin{lemma}\label{rough} 
122-131 \section{The cost of separating the sources} 
132-148 \begin{lemma}\label{loss} J rough erase integral
149-161 \section{Choosing a scale with accurate local costs}\label{tests} 
162-196 \begin{lemma}\label{ann} growth Z qbd
197-210 \begin{lemma}\label{failure} test J ann erase
211-214 \subsection{Consequences at a passing index} 
215-237 \begin{lemma}\label{chords} test sumerr chord
238-270 \begin{lemma}\label{align} rough test chord anglequot stepangle growth aligned
271-280 \section{The gain from fresh noise} loss rough test
281-295 \begin{prop}\label{saver} gain chord growth align
296-306 \paragraph{The exposed rectangle.} lowpos loss rough
307-317 \paragraph{Connections in the field~$\omega^A$.} lowpos chord connector
318-329 \paragraph{Crossing the rectangle.} chord loss gain
330-331 \section{Meetings and a positive increment} 
332-351 \begin{lemma}\label{meet} joint
352-384 \begin{prop}\label{pos} meet time erase failure saver units qbd integral benefit posinc
385-410 \section{Passage to every length} both meet posinc qbd scale

{/var/lib/texmf/fonts/map/pdftex/updmap/pdftex.map}] [2] [3] [4] [5] [6] [7]
Overfull \hbox (5.76065pt too wide) in paragraph at lines 290--291
[]\T1/lmr/m/n/10.95 We first record that the er-ror in [] in ei-ther field for 
$\OMS/lmsy/m/n/10.95 j\OML/lmm/m/it/10.95 x \OMS/lmsy/m/n/10.95 ^^@ \OML/lmm/m/
it/10.95 p\OMS/lmsy/m/n/10.95 j\OML/lmm/m/it/10.95 ; \OMS/lmsy/m/n/10.95 j\OML/
lmm/m/it/10.95 y \OMS/lmsy/m/n/10.95 ^^@ \OML/lmm/m/it/10.95 p\OMS/lmsy/m/n/10.
95 j ^^T \OML/lmm/m/it/10.95 Cl$ \T1/lmr/m/n/10.95 and $\OMS/lmsy/m/n/10.95 j\O
ML/lmm/m/it/10.95 ^^Q\OT1/lmr/m/n/10.95 (\OML/lmm/m/it/10.95 x\OT1/lmr/m/n/10.9
5 )\OMS/lmsy/m/n/10.95 j\OML/lmm/m/it/10.95 ; \OMS/lmsy/m/n/10.95 j\OML/lmm/m/i
t/10.95 ^^Q\OT1/lmr/m/n/10.95 (\OML/lmm/m/it/10.95 y\OT1/lmr/m/n/10.95 )\OMS/lm
sy/m/n/10.95 j ^^T
 []

[8] [9] [10] [11] [12]

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:18:35</summary>

````text
<current_time_reminder>It is 2026-12-13 00:18:35 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 00:18:40 UTC

I’ve written a [matching lower-bound draft for the isotropic model](/home/scott/FPP-exponents/endpoint/separating.pdf). It assumes there is positive probability of a strict time saving in one fixed rectangle. That condition excludes constant media. I’ll check the part where the proof chooses a favorable scale after seeing the environment, since a choice made that way can bias the probability estimate.

<details><summary>Reasoning summary — 2026-12-13 00:19:00</summary>

**Checking annular test bounds**

**Checking auxiliary independence**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:19:11</summary>

**Checking the geodesic route**

</details>

*Tool call — 2026-12-13 00:19:17*

````text
exec
await eval(load("epedit"))("separating.tex",s=>s
.replace("We first record that the error in~\\eqref{chord} in either field for~$|x-p|,|y-p|\\le C l$ and~$|\\eta(x)|,|\\eta(y)|\\le C w$ is at most~$\\delta_k H$, where~$\\delta_k\\to0$ as~$k\\to\\infty$ after~$B$.","Consider points in~$B(p,C l)$ with absolute transverse coordinates at most~$C w$. In either field the error in~\\eqref{chord} for these points is at most~$\\delta_k H$, where~$\\delta_k\\to0$ as~$k\\to\\infty$ after~$B$.")
.replace("The proof moves one source away from the other.","The proof moves one source away from the other, following the lattice argument in~\\cite{out}.")
.replace("We use another field, on the \\emph{old} coordinates.","We use another field on the \\emph{old} coordinates.")
.replace("Every point~$x$ of the ten-neighborhood of~$\\cR$ has strict type~$B$.","Every point~$x$ in the closed ten-neighborhood of~$\\cR$ has strict type~$B$.")
.replace("This proves the claim without conditioning on the full array of labels.","This proves the claim. It is important here to leave the labels random when conditioning on exterior noise.")
.replace("On squares outside the exploration use independent substitutes in~$\\omega^A$.","On squares outside the exploration use independent substitutes in~$\\omega^A$.")
.replace("Choose~$b_0'>20M+2$ in~\\eqref{time}.","Take~$b_0'>20M+2$ in~\\eqref{time}.")
.replace("In this section coordinates are relative to a fixed label~$p$, writing","In this section coordinates are relative to a fixed label~$p$, writing")
.replace("The two routes~$Q,P_*$ satisfy","The two routes~$Q,P_*$ satisfy"))
await eval(load("compileEP"))("separating")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:


Pages:           13
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:19:19</summary>

````text
<current_time_reminder>It is 2026-12-13 00:19:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:19:52*

````text
exec
await eval(load("epfile"))("checks/separating-check.md",`# Separation lower proof scalar, own review v1, 2026-12-13

Frozen separating-v1.tex, SHA, inventory. First pass, no independent review or external distribution. Small clarity edits for v2. Relies on growth.tex.

* Uniform directional estimate at any point in a bounded-tolerance route (both sides, even near faces). Macroscopic horizontal by nonnegative Euclidean excess and tilted costs absent. Dyadic straightening down from one longer side, compare opposite to it. m,M deterministic, strip error r^.96. Overhang if wrong shifted square wins destination far below A path: compact disjoint prefix and translated label strict B, downward ray argument gives two route points same longitudinal up to O(1), conflict forces failed regularity at √R_* or larger. Implies E_p(C R_*), integrated loss by erasure radius C(r+R_*) times stretched-exponential failure. Near-copy loss bounded only O(1) from J(C_b). Transfer uses old distance paths, their locally identical length measures on open agreement regions and remaining arclength bounded per unit label. No assumption of existence of Borel scalar minimizers.
* Conditional product of hybrid ω^A when freezing exterior: predictably reading original-vs-independent choices inside any finite set, square with independent pair unread until label determined. Old exterior not conditioning on labels or on competing optimal paths. Hybrid law on interior conditional on exterior hence ordinary. Erasure lemma applies by conditioning on fixed p,c first and retaining only possible extensions satisfying old contact. Strict witnesses survive at time D(p)−(4M+4)d_0 before first visit by deterministic bypass. Near either face no problem when far from sources.
* Fine annular test Z_j cover rotated chords at dyadic length u by rectangles of transverse width c w(u), longitudinal length c u w(u)/(J w(r)); sin ≤ C J w(r)/u. Number polynomial and norm sum ∑(u/r)^ρ J^-τ log(2Jr/u). Independence across dyadic annuli after coloring. Multiplicity bound gives L^-A for any fixed A via B large, independent of fixed k. This beats polynomial erasure J(C D_*) even D_*≈L^1000000. Powers τ,ε=.001 small enough vs ρ=.01 and (1−β)/2=.15. 
* Greedy chord summation across annuli, uniform Y path excess through transverse maximum bounded by chord straight and error. Geodesic containment via m,M. Fine alignment through z: triangle excess test along doublings, divide by D_*^−.01+2^{2ε|j-i|}w(r_j)/r_j, summable 2^{ε range} terms even with angular feedback power τ/2. Uniform bound independent of k. For r~ks, seed D_*^-κ≤w(l)/l since l≤k L^4000. Old Q and P_* both near-optimal within bounded tolerance. 
* At c in fixed length interval, Q changes type at a unique coordinate except null plateau levels. Through strict A after switch obtain strict A route with near total cost. Rectangular patch ahead of translated path in transverse direction between −3l,−2l is entirely strict B before shifting by disjointness of A prefix and Q, cost order and upward ray parity. Its sites R_* below are strict A by P_* parity. Therefore noise seen after shift over ball B(p,Cl) is hybrid, patch unused. Hybrid upper connectors to face centers moved out by γH stay ten away from patch by old-hybrid chord lower tests, hence unchanged after patch redraw. k R(s)=H saving, errors C B² (R(l)/H)^{1−τ/2} H=o_k(H) after B. Success probability p_1^k always constant before L grows. 
* Resampling selection does not condition patch outcome on having passed a test. Given old field (hence p,c and unused indices fixed), for each i redraw its unused independent fills, preserving marginal of new field. Success comparison on passing old+hybrid events conditional initial draws gives expected Z≥p1^k gH/2. Sum over all i and divide by #indices O(log L), diverging gain balances O(1) loss at fixed b*. No interchange of limits requiring k or L to grow with n. 
* Probable approach via BKR applied to finite families of integral path witnesses in grid neighborhoods of stopped distance paths. Determining noise contained within 1/4+2√2+1<5; completed sigma-fields finite approximation. Early line n−3D_*², full distance cost threshold diff O(MD_*²) negligible for fixed L as n diverges. Equicontinuity from growth compact free comparison and uniform endpoints. Initial depth by cone with one source distance ≥r/3. 
* Summation gives q≥cn^1/3 at all records by subsequence extraction. Records continuous set and running maximum give bounded gap ratios. A bounded number of independent favorable crossings across consecutive strips yields sd at all n. 
* Additional adversarial checks, citations/notation, render needed. No claim of external verification.
`,">")
await eval(load("ep"))("cp separating.tex checks/separating-v2.tex; sha256sum separating.tex separating.pdf >checks/separating-v2.sha256; python3 checks/inspect_growth.py separating.tex > checks/separating-v2.inventory")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:19:52</summary>

````text
<current_time_reminder>It is 2026-12-13 00:19:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:19:55*

````text
exec
await eval(load("ep"))("grep -nE '^\\\\(section|subsection|begin\\{thm|begin\\{prop|begin\\{lemma)' ../{collision,variation,separation,fluctuations}.tex; ls ../checks | head -80")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

../collision.tex:50:\section{The common environment}
../collision.tex:58:\begin{thm}\label{DL}
../collision.tex:68:\section{A Brownian estimate}\label{wedge}
../collision.tex:72:\begin{lemma}\label{drift}
../collision.tex:102:\section{The upper bound with one shared slab}\label{upper}
../collision.tex:176:\section{The lower bound}
../collision.tex:206:\section{What suffices in planar isotropic FPP}\label{FPP}
../collision.tex:234:\begin{prop}\label{reduction}
../collision.tex:287:\section{The cost of observing only logarithmically many radii}
../collision.tex:291:\begin{lemma}\label{ou}
../collision.tex:327:\section{An obstruction to a direct Brownian comparison}\label{obstruction}
../collision.tex:331:\begin{prop}\label{smooth}
../variation.tex:59:\section{Moving the terminal face}
../variation.tex:72:\begin{thm}\label{variation}
../variation.tex:83:\section{Local control of the last crossing}
../variation.tex:87:\begin{lemma}\label{mark}
../variation.tex:130:\section{Summing the radii along moving levels}
../variation.tex:134:\begin{lemma}\label{animals}
../variation.tex:179:\section{A test for the exact upper exponent}\label{test}
../variation.tex:217:\begin{lemma}\label{detect}
../variation.tex:252:\begin{prop}\label{criterion}
../variation.tex:272:\section{An adjacent-interval criterion}\label{persistence}
../variation.tex:283:\begin{prop}\label{cascade}
../variation.tex:329:\section{A bound at every scale in the limiting metric}\label{limit}
../variation.tex:348:\begin{thm}\label{limitmom}
../variation.tex:411:\section{An interior comparison with conditional collisions}\label{gap}
../variation.tex:424:\begin{prop}\label{gap-prop}
../variation.tex:470:\section{What is missing}
../separation.tex:51:\section{Statement}
../separation.tex:64:\begin{thm}\label{main}
../separation.tex:75:\section{The limiting metric}\label{limit}
../separation.tex:86:\begin{lemma}\label{metric}
../separation.tex:137:\section{Choosing smaller scales with nonvanishing cost}\label{scales}
../separation.tex:141:\begin{lemma}\label{cube}
../separation.tex:170:\begin{lemma}\label{vscale}
../separation.tex:197:\section{Estimates at the selected scales}\label{estimates}
../separation.tex:212:\begin{lemma}\label{zoom}
../separation.tex:250:\begin{lemma}\label{mix}
../separation.tex:279:\begin{lemma}\label{density}
../separation.tex:299:\section{Concentration in one cell would imply predictability}\label{prediction}
../separation.tex:320:\begin{lemma}\label{weighted}
../separation.tex:357:\begin{lemma}\label{share}
../separation.tex:398:\section{Vanishing positional variance and the contradiction}\label{collapse-sec}
../separation.tex:400:\begin{lemma}\label{collapse}
../separation.tex:453:\section{From uniform decrease to the original chains}\label{transfer}
../separation.tex:485:\section{A variance bound in terms of the collision probability}\label{averaged}
../separation.tex:489:\begin{prop}\label{logloss}
../separation.tex
… [1273 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:19:55</summary>

````text
<current_time_reminder>It is 2026-12-13 00:19:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:19:59*

````text
exec
await eval(load("ep"))("sed -n '393,480p' ../fluctuations.tex; sed -n '48,78p;484,586p' ../separation.tex; sed -n '198,282p' ../collision.tex; sed -n '406,495p' ../variation.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


\section{A conditional route to the planar exponent}\label{collision}
With these local estimates, the numerical requirement on the variance step at a trial exponent~$\chi$ is transparent. A bound by~$C K Q_n^2 K^{-\beta}$ suffices when~$\beta>1-2\chi$, provided the local and comparison errors at that trial exponent are negligible. At~$\chi=1/3$ the factor~$K^{1/3}$ must be neutralized, and a small constant is needed at equality. Even for a fixed alphabet the entropy calculation in~\eqref{averaged} gives only a logarithm. A power gain at that step would require another argument. The specific auxiliary exponents in Section~\ref{geom} were chosen for~$\chi\ge .49$.

Here is one specific probability whose control would suffice. We restrict this reduction to the isotropic paper, so that its slab comparison is available at every trial exponent. Use the original continuum minimum~$F$ in~\iso, (1.4), with no truncation. Write~$\mathcal F_i$ for all noise in the first~$i$ slabs and~$J_{i-1}$ for the index of the unit cube of side~$W_n$ at which its selected chain enters slab~$i$. Use the measurable tie convention of~\iso. Define
\begin{equation}\label{overlap}
 p_{ij}=\PP(J_{i-1}=j\mid\mathcal F_i),\qquad
 \mathcal C_K=\frac1K\sum_{i=1}^K\E\sum_j p_{ij}^2\,.
\end{equation}
This is the average probability of equal entrance cubes for two minimizers whose first~$i$ slabs agree and whose remaining slabs are independent. The shared noise includes the slab being tested.

\begin{prop}\label{conditionalprop}
Fix~$1/3\le\chi<1/2$. In the setting of~\iso, (3.1) and (3.3), with~$Q_s=As^\chi$ and~$Kn\in[N/8,N]$, for every~$B'>0$ and all sufficiently large~$K$ and then~$N$,
\begin{equation}\label{criterion}
 \Var F\le C_{B',d,\mathrm{law}} KQ_n^2
 \big((\log K)^{d+1}\mathcal C_K+K^{-B'}\big)\,.
\end{equation}
Moreover, if the induction conclusion~\iso, (3.2), fails at~$N$, there is some~$Kn\in[N/8,N]$ for which
\begin{equation}\label{necessary}
 \mathcal C_K\ge c_{d,\mathrm{law}}\frac{K^{2\chi-1}}{(\log K)^{d+1}}\,.
\end{equation}
In particular, to prove~$\ps{T(0,x)-\mu|x|}\le C_\chi |x|^\chi$ for each~$\chi\in(1/3,1/2)$ and~$|x|\ge1$, it would suffice to show~$\mathcal C_K\le K^{-1/3+o(1)}$ uniformly at the scales in question where~$\Var T_{Kn}\ge c Q_{Kn}^2$, for every fixed~$c>0$.
\end{prop}

\begin{proof}
The estimates of~\iso, Sections~4--5, hold at these trial exponents. In Lemma~4.1 use the summable series~$\sum_j (1+j)2^{-j/3}$, in Lemma~4.4 choose the fixed subdivision with~$C_1M^{-1/3}$ small, and in Lemma~5.2 replace~$\lambda^{2/5}$ by~$\lambda^{1/3}$. The comparison error in~\iso, (2.3), is negligible for fixed~$K$ as~$N$ grows. Use the cells of width~$W_n$ as noise blocks, with unconditional resampling. As in~\eqref{path}, $\E\sum_i(Y_i^*)^{3/2}\le CK$. Indeed~\iso, (4.6), gives the requisite energy bound, and the proof of~\iso, Lemma~6.1, gives~\eqref{Y} with the higher moment by the same Gaussian tube tai
… [34636 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:19:59</summary>

````text
<current_time_reminder>It is 2026-12-13 00:19:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:20:09*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:20:09</summary>

````text
<current_time_reminder>It is 2026-12-13 00:20:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:20:20*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:20:20</summary>

````text
<current_time_reminder>It is 2026-12-13 00:20:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:20:28*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:20:28</summary>

````text
<current_time_reminder>It is 2026-12-13 00:20:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:20:31*

````text
exec
await eval(load("ep"))("sed -n '292,407p' ../separation.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

 (r/h)^\beta B(h)/2\le q(r)\le B(r)\le C(r/h)^{1/2}B(h)\,.
\end{equation*}
Thus~$r/h$ is bounded. For larger~$r$ this conclusion follows from~$B(h)\ge c\sqrt h$ and bounded~$q(r)$ when~$r$ is bounded below. Hence away from those neighborhoods all terms approaching the supremum have~$r<h$ separated from~$h$ by a fixed factor. For sufficiently small~$a>0$ the same terms in~$B(e^{-t-a})$ acquire the factor~$e^{-\lambda a}$. The secant bounds give equality, proving the claim.

Finally~$l(T)-l(0)\ge T/3-C$ while~$\lambda<1/3$. Integrating the derivative shows that the indicated neighborhoods have total length at least~$cT$ in~$[0,T]$. A maximal one-separated subset of regular logarithmic scales in that interval covers the neighborhoods up to a fixed enlargement and bounded end errors. This proves the lemma.
\end{proof}

\section{Concentration in one cell would imply predictability}\label{prediction}

We prove the following uniform decrease. For some fixed~$R>1$, $\eta>0$ and all sufficiently small regular scales~$h$,
\begin{equation}\label{gain}
 p(w)\ge h^{1/4}\quad\Longrightarrow\quad
 p(Rw)\ge(1+\eta)p(w/R)\,.
\end{equation}
Assume this fails. Along a sequence of possibly different limiting metrics and regular scales~$h\downarrow0$, put~$p_*=p(w)\ge h^{1/4}$. Then for some~$R_h\to\infty$,
\begin{equation}\label{flat}
 p(R_h w)-p(w/R_h)=o(p_*)\,.
\end{equation}
All subsequent limits through Section~\ref{collapse-sec} refer to this sequence. We work with cut times~$t\in J_h=[0,1-\sqrt h]$, losing at most~$\sqrt h=o(p_*)$ in any of the collision integrals.

\paragraph{One selected fine cell per coarse cell.}
Use nested grids of coarse width~$D_h w$ and fine width~$\delta_h w$, where~$D_h\to\infty$, $\delta_h\downarrow0$, $D_h\le R_h$, $\delta_h R_h\to\infty$ and~$D_h/\delta_h$ is an integer. In each coarse cell~$I_j$, omitting boundary fine cells as specified below, select a remaining fine cell~$A_j$ of largest conditional mass given~$\cF_t$, with a fixed tie rule. Write~$x_j$ for its center and~$a_j=\PP(X_t\in A_j\mid\cF_t)$. We may set~$a_j=0$ and~$A_j=\varnothing$ for discarded cells, retaining the center. All choices depend on~$t$ and its past. Write~$\langle Z\rangle=\int_{J_h}\E\sum_j Z_j\,\diff t$ for arrays. The grids and discards can be chosen so that
\begin{equation}\label{mass}
 \langle a^2\rangle=(1+o(1))p_*,\qquad
 \dist(x_j,\partial I_j)\ge \sqrt{D_h}\,w\quad\text{if }a_j>0\,.
\end{equation}
Indeed, shift the nested grids together uniformly over one coarse width. A pair within~$w/R_h$ lies in one fine cell with probability at least~$1-1/(\delta_h R_h)$, and outside the margins of width~$2\sqrt{D_h}\,w$ except with probability~$O(D_h^{-1/2})$. Thus one can fix a shift retaining an integrated sum of squared fine masses at least~$(1-o(1))p_*$ after excluding the boundary fine cells. Select the largest among the retained fine cells in each coarse cell. The sum of squares discarded by this selec
… [8148 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:20:31</summary>

````text
<current_time_reminder>It is 2026-12-13 00:20:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:20:39*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:20:39</summary>

````text
<current_time_reminder>It is 2026-12-13 00:20:39 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:20:55</summary>

**Projecting known positions backward**

</details>

*Tool call — 2026-12-13 00:20:55*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:20:55</summary>

````text
<current_time_reminder>It is 2026-12-13 00:20:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:21:01*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:21:01</summary>

````text
<current_time_reminder>It is 2026-12-13 00:21:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:21:10*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:21:10</summary>

````text
<current_time_reminder>It is 2026-12-13 00:21:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:21:18*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:21:18</summary>

````text
<current_time_reminder>It is 2026-12-13 00:21:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:21:27*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:21:27</summary>

````text
<current_time_reminder>It is 2026-12-13 00:21:27 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:21:40</summary>

**Building resampling lemma**

</details>

*Tool call — 2026-12-13 00:21:40*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:21:40</summary>

````text
<current_time_reminder>It is 2026-12-13 00:21:40 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:21:52</summary>

**Resampling step i locally**

</details>

*Tool call — 2026-12-13 00:21:52*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:21:53</summary>

````text
<current_time_reminder>It is 2026-12-13 00:21:53 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:22:11</summary>

**Bounding squared visit probabilities**

**Comparing affected minimizers**

</details>

*Tool call — 2026-12-13 00:22:13*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:22:13</summary>

````text
<current_time_reminder>It is 2026-12-13 00:22:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:22:21*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:22:21</summary>

````text
<current_time_reminder>It is 2026-12-13 00:22:21 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:22:34</summary>

**Preparing full-crossing resampling**

</details>

*Tool call — 2026-12-13 00:22:34*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:22:34</summary>

````text
<current_time_reminder>It is 2026-12-13 00:22:34 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:22:45</summary>

**Designing dyadic crossing criteria**

</details>

*Tool call — 2026-12-13 00:22:45*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:22:45</summary>

````text
<current_time_reminder>It is 2026-12-13 00:22:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:23:02</summary>

**Defining discrete skeleton costs**

</details>

*Tool call — 2026-12-13 00:23:02*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:23:02</summary>

````text
<current_time_reminder>It is 2026-12-13 00:23:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:23:21</summary>

**Checking event measurability**

</details>

*Tool call — 2026-12-13 00:23:21*

````text
exec
text(load("epfile"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(p,t,mode=">>")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'
${t}
ENDX`)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:25:58</summary>

````text
<current_time_reminder>It is 2026-12-13 00:25:58 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 00:26:02 UTC

The first probability check passed. The lower-bound argument pays for every possible scale choice before using the gain at the chosen scale. I’ll now return to the collision estimate and check whether the variance bounds give the sharp rate for the conditional entrance and exit probabilities.

*Tool call — 2026-12-13 00:26:02*

````text
exec
text([load("ep"),load("epfile"),load("compileEP"),load("readEP"),load("epedit")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}","async(p,t,mode=\">>\")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'\n${t}\nENDX`)","async(name)=>await eval(load(\"ep\"))(\"mkdir -p checks/build && latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=checks/build \"+name+\".tex > checks/build/\"+name+\".compile 2>&1 && cp checks/build/\"+name+\".pdf ./ && pdfinfo \"+name+\".pdf | grep Pages; grep -niE '^!|overfull|underfull|warning|^l\\\\.' checks/build/\"+name+\".log | head -40\")","async p=>(await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000})).output","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:26:02</summary>

````text
<current_time_reminder>It is 2026-12-13 00:26:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:26:21*

````text
exec
await eval(load("epfile"))('checks/overlap.md',String.raw`2026-12-13. Work towards sharp AB aggregate squared collision at natural n^2/3 bins.
Target compare Doob variance to aggregate entrance/exit probability K^2/3, using new growth and separating. Fixed K, n sufficiently large. Prefer direct prelimit and ignore o_{n;K}(1) errors.
V = sum E conditional square of visit to cell j within step i given F_i. Control rough cells by charging to V. For bad visit j and first dyadic good S steps from i (path inside D S^2/3 of j and cost >= S n-D S^1/3 and unit roughness <= D S^C), resample all those steps in enlarged cylinder of radius C_D S^2/3. With p_D probability get cheap connection all inner endpoints (first+last thirds regular, middle cheap trials from S). New path must visit cylinder. Old existence of bad choice is rare event E local to enlarged cylinder. Thus a=conditional prob given F_i of that bad choice <= p_D^-1 Pr(E | first step inside cylinder) b(F_i exterior) where b prob of visit to enlarged cylinder within S conditional only F_i outside. Multiply for independent replacement marks also. Sum E a^2 <= p_D^-2 Pr(E) S^C V. Prove Pr(E)<=S^-A via independent Z_h on dyadic annuli [0,1],[1,2],... up to S^5/6 and weighted dyadic errors B_h. For S good use anchor at S^5/6 and midpoints to control positions from cell j at 1 through S^1/3 if B_h bounded (a high fraction with failure S^-A for large threshold). Use tube for unit path and X_0. Restriction test failures up to S^5/6 cost exp(-S^c) by gap. If no good, terminal anchor via backwards dyadic position bounds near K, losing polynomial in K-i+1 and summable, with moments. 
V<=C min(Pin,Pout)+.1V+O(1) from good displacement. Var<=CV+O(1) conditional Efron-Stein resample step spatial cell, positive expense bounded by old error plus fresh connector toll (add as mark in E). Upper via test for Doob increment of i+1 against sum_j a_ij (G_j/p-1), a_ij=Pr(X_i in j|F_i), G_j local rare cheap route through middle third of next step, gain H>>M² with entrance in j on all good steps (same for any affected path) joining endpoints via unchanged first/last third connectors. Loss deterministic bounded by roughness^C independent H, paid by Cauchy and V erasure. Squared test norm <=C_H sum E a_ij² by bounded overlap. Alternative upper via future-only weighted CS.`
,">")
await eval(load("ep"))("cat checks/{growth,separating,lattice,outward}-check.md; ls -l ..")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


# Two sources and the fluctuation scale

## Scope and limitations

Only the assistant reviews these mathematical notes, per user instruction. This is a private proof check in the course of a research task. It cannot provide independent verification or satisfy the independent review gates of a full manuscript audit. The original repository at 95ee324efc21343ba0149ef092418dffaf728ace stays unchanged. All new drafts and checks are local to FPP-exponents/endpoint. No external sharing or expensive builds.

## Inputs and criteria

The first frozen source is growth-v1.tex, with hash in growth-v1.sha256 (the source and PDF names in that list are the original versions). The intended comparison is Assumption A of papers/IsotropicVariance.pdf with d=2, positive density bounded deterministically, unit noise radius, white noise or Poisson process and equivariance for translations and rotations. The goal is the uniform upper estimate on the centered-at-time-constant cost, including the stretched exponential as stated. No claim here about general planar graph weights or a lower KPZ bound.

The checks should give an inventory, check each logical implication including probability conditioning and exceptional sets, actively try to refute the new arguments, record issues against frozen anchors, keep proposed repairs separate, then recheck revised text. The final status will mention any unresolved mathematical problems, unverified references, omitted checks and the evidence for local document integrity. A successful build has no mathematical weight. Any new issues remain tentative until rechecked, and in any case the outcome is one person's proof proposal.


## First review of the frozen text cda2114a9599

The complete digest, references, statement intervals and internal links are in growth-v1.inventory, generated by python3 checks/inspect_growth.py checks/growth-v1.tex. No unresolved or duplicate labels. The frozen PDF build had 24 pages. The claim is conditional on the contrary hypothesis beginning at source line 203 within Sections 3 through 7. The final moment improvement must be checked without it.

### Model and contact definitions, lines 114–149

The source normalization agrees with the repository. Exact anchor "We use no assertion that the integral of a Borel density attains its infimum." Cutting distance geodesics gives equality of distance lengths. This avoids any assumption of lower semicontinuity of the density. A scalar path comparison uses near-minimizers separately. A type is defined using strict inequality at each site. A preferred-source prefix is entirely of that type. Via a type A witness, A(p) is within 2Mh of D(p), which gives the claimed cost bound through p. The band for c has length 2C0 h for each fixed field. All contact tests use continuous distance functions, reducing strict-witness tests to dense sets.

### Moving a source, lines 150–176

I tried to make assignment of an unknown square depe
… [36429 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:26:21</summary>

````text
<current_time_reminder>It is 2026-12-13 00:26:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:26:24*

````text
exec
await eval(load("ep"))("sed -n '1,115p;277,369p;447,564p' ../separation.tex; sed -n '1,155p' separating.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 12109)
Total output lines: 481

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.05in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[colorlinks=true,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Power decay of collisions in planar isotropic FPP}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Power decay of collisions in planar isotropic FPP}\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\Var}{\operatorname{Var}}
\newcommand{\Ent}{\operatorname{Ent}}
\newcommand{\dist}{\operatorname{dist}}
\newcommand{\one}{\mathbf 1}
\newcommand{\op}{\mathcal O_1}
\newcommand{\norm}[1]{\left\lVert #1\right\rVert}
\newcommand{\ps}[1]{\norm{#1}_{\psi_1}}
\newcommand{\diff}{\mathop{}\!{\rm d}}
\newcommand{\Ang}{\operatorname{ang}}
\newcommand{\eps}{\varepsilon}
\newcommand{\lat}{\textup{[L]}}
\newcommand{\iso}{\textup{[I]}}
\newtheorem{prop}{Proposition}
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{thm}[prop]{Theorem}
\newcommand{\cF}{\mathcal F}
\newcommand{\cC}{\mathcal C}
\newcommand{\cL}{\mathcal L}
\newcommand{\cG}{\mathcal G}
\newcommand{\cD}{\mathcal D}
\newcommand{\osc}{\operatorname{osc}}
\newcommand{\AB}{\textup{[AB]}}
\numberwithin{equation}{section}
\title{Power decay of collisions after resampling the future\\in planar isotropic first-passage percolation}
\author{\normalsize Proposed proof for discussion \quad\textbullet\quad Not independently verified}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This note addresses the collision probability of Section~7 of~\cite{first}. We propose a compactness argument for a power bound with an unspecified positive exponent. We also strengthen the variance bound by averaging over dyadic ancestors of a random step. The only FPP estimates used are those preceding the variance step of Armstrong and Bou-Rabee~\cite{AB}. The quantitative estimate~$K^{-1/3+o(1)}$ remains open.

\section{Statement}

Work under Assumption~A of~\cite{AB} in~$\R^2$, normalizing the time constant to one. Fix~$1/3\le\chi\le1/2$, and write
\begin{equation*}
 Q_s=A s^\chi,\qquad W_s=\sqrt{sQ_s},\qquad \xi=(1+\chi)/2\,.
\end{equation*}
Let~$A\ge1$, $N\ge2$ and~$L=Kn\in[N/8,N]$ satisfy the assumptions
\begin{equation}\label{assumptions}
 \ps{T_s-s}\le Q_s\quad(1\le s\le N/2),\qquad
 Q_N\le C_0\sqrt{N\log(2+N)},\qquad \Var T_L\ge c_0 Q_L^2
\end{equation}
for fixed~$C_0<\infty$ and~$c_0>0$. Here~$\ps{X}=\inf\{b>0:\E e^{|X|/b}\le2\}$. In the minimum~\cite[(1.4)]{AB} over~$K$ independent slabs choose a measurable minimizing ch
… [37152 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:26:24</summary>

````text
<current_time_reminder>It is 2026-12-13 00:26:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:26:28*

````text
exec
await eval(load("ep"))("sed -n '55,225p' ../checks/Isotropic.txt; sed -n '480,542p' ../separation.tex; sed -n '70,169p' growth.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Since TKn , for a large integer K, can be compared with a sum of K independent passage times
across slabs of width n, the Efron–Stein inequality gives Var[TKn ] ≤ CK Var[Tn ]. Replacing C
by 1/2 and iterating over the scales K j gives a power saving. To show that C can be replaced by 1/2,
Basu, Sidoravicius and Sly prove that the geodesic is chaotic, in the sense of Chatterjee [Cha08]:
after the noise is resampled in a small random fraction of space, the new geodesic has a small overlap
with the old one. This carries out a suggestion of Kesten, who noted that a power might be gained
by bounding the probability that an edge lies on the geodesic. Their proof uses the FKG inequality,
which holds under their assumptions χ ≥ 0 and ψ increasing. It also uses estimates from [BSS23],
which rely on planarity to bound the variance from below.
   We follow a different multiscale strategy: we induct not on the variance but on an exponential
                                              1
moment of |Tn − µn| on an explicit scale n 2 (1−ε) . Exponential tails give bounds that hold simulta-
neously for many pairs of points, and the induction controls the mean as well, so we need neither
the estimates of [BSS23] nor a lower bound on the variance. We also obtain the improvement on
the Efron–Stein inequality differently. As Benjamini, Kalai and Schramm did on the lattice, we
average the passage time over translations of its endpoints. Rotational invariance makes the limit
shape a ball, so the fluctuation bounds of the induction keep near-geodesics close to the segment
between their endpoints. Hence each piece of the noise affects only a small fraction of the translated
passage times, and the inequality of Benaı̈m and Rossignol [BR08] gives a gain logarithmic in K.
Our proof uses neither planarity nor the FKG inequality, so it applies in every dimension and to
every χ and ψ as above.

1.1. General densities.
Assumption A. Let d ≥ 2, and let ω be Gaussian white noise or a homogeneous Poisson process
on Rd . The density ρ(ω, x) is jointly Borel measurable, and:
   (1) Locality: ρ(ω, x) = ρ(ω ′ , x) whenever ω and ω ′ agree on the closed unit ball centered at x;
   (2) Boundedness: 0 < inf ω,x ρ(ω, x) ≤ supω,x ρ(ω, x) < ∞;
   (3) Equivariance under rigid motions: ρ(ω ◦ g −1 , gx) = ρ(ω, x) for every composition g of a
        rotation and a translation.
    The passage time T and the time constant µ are defined as above.
Theorem 1.2. Under Assumption A, there exist ε > 0 and C < ∞ such that, for every x ∈ Rd
with |x| ≥ 1,
                             h    |T (0, x) − µ|x|| i
                           E exp           1            ≤ 2.
                                      C|x| 2 (1−ε)
  Since ψ(χ ∗ ω) satisfies Assumption A also when ω is a Poisson process, Theorem 1.2 contains
Theorem 1.1 and the Poisson case of the theorem of Basu, Sidoravicius and Sly.

1.2. Proof overview. By stationarity and rotational invariance,
… [31126 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:26:28</summary>

````text
<current_time_reminder>It is 2026-12-13 00:26:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:26:42</summary>

**Comparing conditional probabilities**

</details>

*Tool call — 2026-12-13 00:26:43*

````text
exec
await eval(load("ep"))("grep -n '^(2\\.[123])\\|^Lemma [25]\\.[123]\\|^Proposition 4\\.2' ../checks/Isotropic.txt; sed -n '258,347p' ../checks/Isotropic.txt; sed -n '412,476p' growth.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

355:Lemma 2.1. For every t ≥ 1,
358:(2.1)                                          and
365:Lemma 2.2. Let r ≥ 1. There exists a random variable W with log(2 + r) ≤ W ≤ O2 (C log(2 + r))
380:Lemma 2.3. Let P be a slab of width s > 2, and let z ∈ Rd . Then
383:(2.2)
388:(2.3)                           0 ≤ F − TM s ≤ O1 (CM log2 (2 + M s)) ,
526:Proposition 4.2 (Passage times between cubes). If N is sufficiently large, depending only on K
625:Lemma 5.1 (Transverse fluctuations). If N is sufficiently large, depending only on K and β1 , then
637:Lemma 5.2 (Continuity in the endpoints). For every η > 0, there exists h > 0, depending only
change, a segment [xi−1 , xi ] of aPminimizing chain passes within distancePof order (nQn )1/2 of G.
Proposition 1.3 is useful only if G E[|f − EG [f ]|]2 is much smaller than G E[(f − EG [f ])2 ]. We
cannot prove this for F : the blocks containing 0 and Kne1 always matter, and elsewhere we would
need a lower bound on transverse fluctuations.
   Following the averaging trick of Benjamini, Kalai and Schramm [BKS03, Lemma 3], we therefore
apply Proposition 1.3 to the average of F over ⌈K 2/3 ⌉ translates, whose slabs and endpoints are
shifted by mL(nQn )1/2 e2 for 0 ≤ m < ⌈K 2/3 ⌉ (see also [BR08, Lemma 5.6] and [DHS15, Section 3.1]).
By Steps 1 and 2, for each block G, the near-geodesics joining the points of a minimizing chain of F
meet on average at most order K 1/2 of the blocks G + mL(nQn )1/2 e2 with m ∈ Z (Figure 3, left),
so, by stationarity, each block is met by the near-geodesics of at most order K 1/2 of the translates
on average (Figure 3, right). Let F be this average and f := E[F | (XG )G ]; by Steps 1 and 2,
the conditional variance E[Var[F | (XG )G ]] is small. Resampling ω|G changes f only through the
translates whose near-geodesics meet G, a fraction of order K 1/2 /K 2/3 = K −1/6 of them, so the two
sums in Proposition 1.3 satisfy
          X                                            X                 2
               E (f − EG [f ])2 ≤ CKQ2n                     E |f − EG [f ]| ≤ CK − /6 KQ2n .
                                                                                  1
                                              and
            G                                                  G

Proposition 1.3 then gives Var[f ] ≤ CKQ2n /(α log K).
   Since the shifts are much smaller than (KnQKn )1/2 , the continuity in the endpoints of Step 2,
at the distance Kn, and (1.4) show that F differs from TKn by a small multiple of QKn in mean
square, which gives (b).
   Step 4 (Section 7). We prove (c) by showing that E[Ts ] − s ≤ Qs /100 for s = Kn/4, which
gives (c) by subadditivity. We place ⌈s⌉ slabs of width s in a row, let F be the minimum (1.4) for
6                             SCOTT ARMSTRONG AND AHMED BOU-RABEE


this row, and bound E[F ] − s⌈s⌉ from both sides:
                       E[T ] − s        
                           s
                
… [11770 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:26:43</summary>

````text
<current_time_reminder>It is 2026-12-13 00:26:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:27:08</summary>

**Refining the macro-good test**

**Defining local roughness**

**Bounding restricted-tail counts**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:27:30</summary>

**Bounding unrestricted connector costs**

**Sizing the erasure cylinder**

**Deriving fixed-K estimate**

</details>

*Tool call — 2026-12-13 00:27:30*

````text
exec
await eval(load("ep"))("sed -n '353,407p;518,545p;616,642p' ../checks/Isotropic.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

passage times with T , and a bound for sums of independent arrays along a sequence. Throughout, ρ
satisfies Assumption A and, as in Section 1.2, µ = 1.
Lemma 2.1. For every t ≥ 1,
               |Tt − E[Tt ]| ≤ O2 (Ct /2 )            0 ≤ E[Tt ] − t ≤ C(t log(2 + t)) /2 .
                                      1                                                1
(2.1)                                          and
Proof. Both tails of the first bound follow from the inequalities of Boucheron, Lugosi and Mas-
sart [BLM03, Corollary 3 and Theorem 7], since resampling ω in one unit cube changes Tt by at
most C, and the squares of the increases of Tt sum over the cubes to at most Ct. The second bound
follows from the first as in Howard and Newman [HN01, Lemmas 4.1 and 4.2].                      □
   Lemma 2.1 implies that, away from its endpoints, a near-geodesic lies in narrow cones about the
segment between them, uniformly over the endpoints in a ball.
Lemma 2.2. Let r ≥ 1. There exists a random variable W with log(2 + r) ≤ W ≤ O2 (C log(2 + r))
such that, for all points a and b in the ball of radius r around 0, every point x of a near-geodesic
from a to b with |x − a| ≥ CW 2 satisfies ∠(x − a, b − a) ≤ 1/10.
Proof. We use Lemma 2.1 to make the straightness argument of Howard and Newman [HN01,
Theorem 2.6 and Lemma 2.7] uniform in the endpoints. The near-geodesics between points
of the ball lie in the ball of radius Cr around 0. Let W ≥ log(2 + r) be the smallest
number such that |T (x, y) − |y − x|| ≤ C(W |y − x|1/2 + W 2 ) for all x and y in this larger
ball. By Lemma 2.1, isotropy, the union bound (1.6) over the pairs of integer points in it,
and |T (x, y) − T (x′ , y ′ )| ≤ C(|x − x′ | + |y − y ′ |), we have W ≤ O2 (C log(2 + r)). With this bound
in place of their fluctuation bound, their argument proves the lemma.                                    □
   The proof uses the minimum (1.4) for several numbers of slabs. For a positive integer M and s > 2,
let F be the minimum (1.4) over the chains across the M slabs [(i − 1)s, is] × Rd−1 , with ρ(i) and T (i)
the ρP and TP of the ith slab. For τ ∈ Rd , let Fτ be defined by (1.4) with the slabs, the endpoints
and the points xi translated by τ . The next lemma compares slab passage times with T , and proves
the comparison of F with TM s stated in Section 1.2.
Lemma 2.3. Let P be a slab of width s > 2, and let z ∈ Rd . Then
                     0 ≤ sup TP (x, y) − T (x, y) ≤ O1 (C log2 (2 + s)) ,
                                                 
(2.2)
                                x,y

where x and y range over the points on different faces of P with |x − z| ≤ s and |y − x| ≤ 51/2 s.
Moreover,
(2.3)                           0 ≤ F − TM s ≤ O1 (CM log2 (2 + M s)) ,
and the same bound holds for Fτ − T (τ, τ + M se1 ), for every τ ∈ Rd .
Proof. By stationarity, we may assume that z = 0 and τ = 0. The lower bounds follow from TP ≥ T ,
which holds since ρP ≥ ρ on
… [5474 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:27:30</summary>

````text
<current_time_reminder>It is 2026-12-13 00:27:30 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:27:46</summary>

**Deriving dyadic regularity**

**Normalizing dyadic drift**

</details>

#### Astra — 2026-12-13 00:27:55 UTC

I found a way to handle long excursions without assuming the chosen path sees typical noise. I’ll resample a wider rectangle around a visit and charge the extra width to the small probability of the excursion. The next check is whether this comparison still works after conditioning on the current slab.

<details><summary>Reasoning summary — 2026-12-13 00:28:27</summary>

**Testing p_D redrawing**

**Defining measurable local events**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:28:41</summary>

**Deriving error moment bounds**

**Bounding terminal tails**

</details>

*Tool call — 2026-12-13 00:28:52*

````text
exec
await eval(load("ep"))("tail -80 separating.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


\begin{lemma}\label{meet}
Take a diverging sequence of records~$n$. Along a subsequence there are~$\delta_0,p_0>0$ with the following property. Put~$W=w(n)$. Uniformly for~$r=b-a\in[\delta_0 W,2\delta_0 W]$ and any large \emph{fixed} depth~$d_0$, the paths~$P,Q$ from the preceding section, stopped at their first visits to the line of longitudinal coordinate~$n-d_0$, pass within Euclidean distance ten of each other with probability at least~$p_0$ for all sufficiently large~$n$.
\end{lemma}

\begin{proof}
At records, the normalized variables~$(F(a)-n)/R(n)$ have bounded fourth moments and expectations~$\ge0$ by~\cite[Lemma~4.5]{up}. They have probability bounded away from zero of being at most~$-g$ by the favorable rectangle event. Pass to a subsequence with a nonconstant limiting law. The normalized flat fields on the transverse scale~$W$ are equicontinuous in probability on compact intervals. We recall the details. For free costs between the two faces, this follows for compact transverse windows from the modulus in~\cite[Lemma~3.3]{up}. Minimizing over the final point is legitimate there after first restricting to a larger compact window. Indeed, cover the fixed starting window by finitely many cells of length~$W$ and the final line by cells of that length indexed by~$j\in\Z$. The free lower estimate for relevant endpoints, in units~$R(n)$ above~$n$, is~$c_1 j^2-C-U_j$ with~$\ps{U_j}\le C$ by~\cite[Lemma~3.1]{up}. Only endpoint differences up to~$C n$ are relevant by the metric bounds, and an upper competitor uses the horizontal endpoint. Sum these tails. Free and strip costs differ by~$o(R(n))$ in probability uniformly on each fixed pair of windows. For this, apply the free endpoint cones of~\cite[Lemma~4.3]{up} on a unit net of endpoint pairs after rotating the chord, at radius~$(\log n)^C$ with~$C$ large. All these directions tend uniformly to~$e_1$. With high probability the optimizing connection is inside the strip away from the boundary layers outside the endpoint balls, so one can change its ends as in~\cite[Corollary~4.4]{up}. The bounded effect of unit rounding extends the comparison. This proves the claimed modulus.

Choose a continuity point~$u$ where the limiting distribution function has value~$p_2\in(0,1)$, and put~$a_n=n+u R(n)$. Choosing a slightly smaller continuity point of probability strictly greater than~$p_2^2$ and using the modulus, for some small fixed~$\delta_0>0$ we have
\begin{equation}\label{joint}
 \PP(F(a)\le a_n,\ F(b)\le a_n)\ge p_2^2+c_2
\end{equation}
uniformly for the stated~$r$.

On this joint event, if the stopped paths remain farther than ten apart, they give disjoint local witnesses of costs less than~$a_n+1$ to the intermediate line. Here are details for the arbitrary Borel dependence on the noise. At each start use as events the existence of an integral path of cost~$<a_n+1$ to the intermediate line inside a specified finite union of closed unit grid squares
… [8470 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:28:52</summary>

````text
<current_time_reminder>It is 2026-12-13 00:28:52 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 00:29:06 UTC

The conditioning step works by fixing all the noise outside the rectangle first. If one filling produces the exceptional visit, a fresh cheap crossing forces a visit with a fixed positive probability. The resulting comparison keeps the small probability factor after squaring. I’ll write out the proof and check the endpoints of the chain separately.

<details><summary>Reasoning summary — 2026-12-13 00:29:25</summary>

**Deriving annulus error bounds**

**Refining small-scale cases**

**Aligning the visit condition**

</details>

*Tool call — 2026-12-13 00:30:00*

````text
exec
let s=await eval(load("readEP"))("separating.tex");s=s.substring(0,s.indexOf("\\title{")).replace('Matching lower bound for a planar scalar metric','Conditional collisions in a planar scalar metric').replace('Lower bound for a planar scalar metric','Conditional collisions in a planar scalar metric');
store("ovn",`async t=>await eval(load('epfile'))('overlap.tex',t)`)
await eval(load("epfile"))('overlap.tex',s+String.raw`\newcommand{\cF}{\mathcal F}
\newcommand{\cH}{\mathcal H}
\newcommand{\cA}{\mathcal A}
\newcommand{\Hit}{\mathsf H}
\newcommand{\Good}{\mathsf G}
\newcommand{\Exc}{\mathsf E}
\newcommand{\kin}{\mathsf k}
\newcommand{\ng}{\mathsf N}
\newcommand{\pos}[1]{(#1)_+}
\newcommand{\cond}{\,\middle|\,}
\newcommand{\arr}[1]{\left\|#1\right\|_{\rm a}}
\newcommand{\ls}{\limsup_{n\to\infty}}
\title{Conditional collisions at the fluctuation scale\\in planar isotropic first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent When the future slabs of a minimizing chain are resampled, how often does the chain stay in the same transverse cell at the last shared step? We propose a two-sided estimate of order~$K^{-1/3}$, averaged over the~$K$ possible steps. We use both fluctuation estimates from the companion drafts~\cite{up,down}. The new part here is a comparison between conditional probabilities of visits and martingale variances. It deals with visits in exceptional environments under the \emph{squares} of the conditional weights, which is needed to avoid logarithmic losses.

\section{Setting and statement}

Use Assumption~A of Armstrong and Bou-Rabee~\cite{AB} in dimension two. The random scalar density is jointly Borel, determined at each point by Gaussian white noise or a homogeneous Poisson process in the closed unit ball there and equivariant under translations and rotations. Rescale to time constant one, and write~$m,M$ for positive deterministic lower and upper bounds, using the supremum for~$M$. The cost~$T$ is the infimum of the density integral against arclength. For a closed strip or rectangle the restricted cost uses only curves in it and replaces the density by~$M$ in the unit boundary layer. Assume the following condition of~\cite{up,down}.
\begin{description}
\item[(S)] For some~$a,b>0$ the restricted cost from~$0$ to~$ae_1$ in~$[0,a]\times[-b,b]$ is strictly less than~$a$ with positive probability.
\end{description}

Let~$K\ge2$ be an integer. In the minimum~\cite[(1.4)]{AB} from~$0$ to~$Kne_1$ write the face positions as~$(in,n^{2/3}X_i)$ with~$X_0=X_K=0$. Each step uses its own restricted strip of width~$n$. The only chain constraint is~$|X_i-X_{i-1}|\le n^{1/3}/4$ for every~$i$. Choose any minimizing chain measurably from the strip noises, and denote its cost by~$F$. Let~$\cF_i$ be the noise through step~$i$, with~$\cF_0$ trivial. For~$J_j=[j,j+1)$ and~$j\in\Z$ put
\[
 a^-_{ij}=\PP(X_{i-1}\in J_j\mid\cF_i),
 \qquad a^+_{ij}=\PP(X_i\in J_j\mid\cF_i),
 \qquad P_i^\pm=\E\sum_j(a^\pm_{ij})^2 .
\]
Thus~$P_i^-$ is the probability that in two copies with the same first~$i$ slabs and independent later slabs the two entrances to step~$i$ lie in the same cell. The same choice rule is used in each copy. Use the exits for~$P_i^+$.

\begin{thm}\label{main}
There are constants~$c,C>0$ depending only on the law such that, for every~$K$ and all sufficiently large~$n$ depending also on~$K$,
\begin{equation}\label{goal}
 c K^{-1/3}\le\frac1K\sum_{i=1}^K P_i^\pm\le C K^{-1/3}
\end{equation}
for each choice of sign.
\end{thm}

One may use any family of partitions into intervals with lengths between fixed positive constants in the rescaled coordinates. Indeed the numbers of cells of either partition meeting any cell of the other are bounded. Apply Cauchy--Schwarz to the sum of the probabilities of the meeting cells, in both directions. In particular consider the earlier formulation~\cite{earlier} with~$s^\chi A$ as trial cost scale, $A\ge1$, $\chi\ge1/3$ and~$\Var T(0,Kne_1)\ge c_0 A^2(Kn)^{2\chi}$. The upper bound from~\cite{up} implies~$1\le A n^{\chi-1/3}\le C(c_0)$. Thus the estimate also applies at cell width~$\sqrt{A n^{1+\chi}}$ in physical coordinates. The condition~\textup{(S)} then holds by~\cite[Corollary~9.1]{up} when such parameters exist at unbounded lengths.

\paragraph{Proof strategy.}
Use coordinates in units of~$n$ longitudinally and~$n^{2/3}$ transversely. Subtract the physical longitudinal displacement from costs and divide by~$n^{1/3}$. Put~$Y=(F-Kn)/n^{1/3}$. We use
\begin{equation}\label{var}
 c K^{2/3}\le \Var Y\le C K^{2/3}.
\end{equation}
This holds for all sufficiently large~$n$ at each fixed~$K$ by~\cite[(2.3)]{AB} and the two companion drafts.

For each step choose a minimizing path for the strip \emph{distance} between the selected endpoints. Let~$\Hit_{ij}$ be the event that the step visits~$[j-2,j+2]$ in the transverse coordinate. Put
\begin{equation}\label{v}
 \arr{b}^2=\sum_{i=1}^K\sum_{j\in\Z}\E b_{ij}^2,\qquad
 V=\arr{\PP(\Hit_{ij}\mid\cF_i)}^2,\qquad P^\pm=\arr{a^\pm}^2 .
\end{equation}
Both~$P^\pm$ lie between one and~$V$. We will bound~$V$ by a constant times \emph{either}~$P^\pm$. Further, in this squared norm we can weight a visit by a local travel cost and still get a bound by~$C\sqrt V$. With that estimate in hand, resampling one cell gives~$\Var Y\le C V$ by conditional Efron--Stein. Conversely we test each martingale increment against a weighted count of cheap crossings of the middle third of its step. The weights are the conditional exit probabilities for the preceding step. The resulting inequality gives~$P^+\le C(1+\Var Y)$.

All limits below are as~$n\to\infty$ at fixed~$K$. Bounds on limiting upper probabilities are uniform in~$K$. We keep the original variables throughout, so we need no uniqueness in a scaling limit.
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:30:00</summary>

````text
<current_time_reminder>It is 2026-12-13 00:30:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:30:57*

````text
exec
await eval(load("ovn"))(String.raw`
\section{Estimates for fixed chords}

We recall the metric conventions of~\cite[Section~1]{up}. We use completed sigma fields. Restricted distances are continuous in their endpoints and measurable by projection from bounded-speed Lipschitz curves for the sublevel tests. Distance geodesics exist by compactness, taking limits of curves whose integrals decrease to the infimum. Their lengths are defined by partition sums in the metric, including on each subpath. No attainment of the infimum by the integral itself is required. Such geodesics can be selected measurably by the closed conditions on distances at rational parameter values with a fixed constant-speed convention. Where two densities agree on an open set relative to the strip, metric lengths agree there by the deterministic metric bounds. Interior comparisons between a rectangle and the containing strip use this fact away from the added sides. The choices of paths in~\eqref{v} are made from the original noises only.

For an interval~$I$ of~$l$ whole steps let~$D_I(x,y)$ be the minimum chain cost there between transverse endpoints~$x,y$, centered and scaled as for~$Y$. A path for this minimum means a minimizing chain together with any strip distance geodesics realizing its steps. A subchain between two of its cuts is minimizing. On a single step we also use the unrestricted choice of endpoint displacement, still in the strip. For the first or last third of a step use the corresponding narrower strip with no constraint on displacement. For these pieces set~$l=1/3$. Write
\[
 \kin_l(x,y)=\frac{(y-x)^2}{2l},\qquad
 R_I(x,y)=\sup_{\pi,z}\operatorname{dist}(z,[x\wedge y,x\vee y]),
\]
where~$z$ runs over the transverse coordinates visited on all paths~$\pi$ for the minimum. The deterministic bounds ensure compactness at each fixed pair. All endpoints in a fixed bounded set are admissible for large~$n$.

\begin{lemma}\label{cells}
For~$x,y$ in two fixed intervals of length~$l^{2/3}$, respectively, and~$u\ge1$,
\begin{equation}\label{cell}
 \ls\PP\left(\sup_{x,y}
 \left(\frac{|D_I(x,y)-\kin_l(x,y)|}{l^{1/3}}+
       \frac{R_I(x,y)}{l^{2/3}}\right)>u\right)
 \le C e^{-cu}.
\end{equation}
The same holds for transverse distance at any specified cut from the \emph{linear interpolation} there, with the normalization of~$R_I$.
\end{lemma}

\begin{proof}
Theorem~A of~\cite{up} supplies~$\|T(0,se_1)-s\|_{\psi_1}\le C s^{1/3}$ for~$s\ge1$, where~$\|U\|_{\psi_1}=\inf\{b>0:\E e^{|U|/b}\le2\}$. The usual face estimates of~\cite[Proposition~4.2 and Lemma~5.1]{AB} apply with this scale. To specify the version needed here, for a chord of physical longitudinal length~$s$ and absolute slope at most~$1/2$, the free error from Euclidean length over the two cells of width~$s^{2/3}$ has~$\psi_1$ norm at most~$C s^{1/3}$. The same holds for a single strip by~\cite[(2.2)]{AB}. For any curve confined to the longitudinal slab with free metric length at most the free distance plus~$s^{1/3}$, the transverse deviation from the interpolating line divided by~$s^{2/3}$ has tail~$C e^{-cu^2}$ uniformly over those endpoints. In this last assertion it suffices to have the bound on sums of free distances after cutting the curve at any one point.

Here are details on the use of these estimates. The cell bound follows by the short dyadic connectors in~\cite[Lemma~3.1]{up}, with the upper envelope~$C s^{1/3}$ at every length. A connector of dyadic scale~$2^{-k}s$ uses error~$O((2^{-k}s)^{1/3}(k+1))$ in exponential norm, summable over~$k$. For the tube bound extend both ends to fixed points farther along the central line by a fixed multiple of~$s$. The two connectors together with the original upper cost have excess over the extended length bounded by~$s^{1/3}$ times a variable of bounded exponential norm. Indeed the linear parts of the length changes cancel and the quadratic parts are~$O(s^{1/3})$. At any intermediate point in the slab, the sum of the two Euclidean lengths to the extension points exceeds the extended length by at least~$c d^2/s$ for distance~$d$ to the central line, since all relevant distances are~$O(s)$ by the deterministic bounds. Use the rectangle estimate in~\cite[Lemma~3.1]{up} for the two free times. In a transverse band at distances~$[h,h+1]s^{2/3}$ from the central line, the region can be covered for either time by~$C(1+h)$ rectangles with cost error of norm~$C s^{1/3}$. Indeed take longitudinal length~$c s/(1+h)$ and transverse width~$c s^{2/3}$, rotating to the radial direction from the respective extension point, whose angle from the central line is~$O((1+h)s^{-1/3})$. The resulting transverse projection is~$O(s^{2/3})$. Sum the tails as in~\cite[Lemma~3.2]{up}. This proof allows a fixed multiple of~$s^{1/3}$ additional cost and proves the cut version too.

For fixed~$l$ the minimum over whole steps differs from the free time by~$o_{\PP}(n^{1/3})$ in physical units uniformly on the fixed endpoint sets. In the proof of~\cite[(2.3)]{AB} use the simultaneous endpoint cones of Lemma~2.2 there on a ball of radius~$C_l n$ and the strip comparisons for the steps. The total endpoint slope tends to zero, so successive first hits of the cuts have slopes at most~$1/4$ with probability tending to one. The error is~$O_{\PP}(l\log^2(2+ln))$. For each path realizing a chain, every free distance partition sum is bounded by the chain cost, by the upper boundary modification. The tube estimate therefore applies. Finally the centered Euclidean length divided by~$n^{1/3}$ tends uniformly on the fixed sets to~$\kin_l(x,y)$. This proves~\eqref{cell}.
\end{proof}

We will use two favorable events. Their probabilities need only be positive constants, possibly very small.

\begin{lemma}\label{gain}
\begin{enumerate}
\item For every~$H>0$ there is an event~$G_{ij}$ determined by the noise in the middle third of step~$i$ and transverse interval~$[j-1/2,j+1/2]$, of probability~$p_H(n)$ bounded below for all large~$n$. It gives a crossing 
… [2830 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:30:57</summary>

````text
<current_time_reminder>It is 2026-12-13 00:30:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:31:30*

````text
exec
await eval(load("ovn"))(String.raw`
\section{Visits and costs}

Write~$x=X_{i-1}$, $y=X_i$ when testing step~$i$, and~$D_i$ for its cost. Denote by~$D_i^{\,f}$ and~$D_i^{\,b}$ the costs of the first and last thirds, respectively. Let~$\eta_{ij}$ be independent fresh noise for the block~$J_j$ across step~$i$, and denote the full step cost after its replacement by~$D_i^{\,j}$. All these distances use the same centering and division as in Section~2. Define
\begin{align}
 L_{ij}={}&1+\max_{z\text{ on step }i}|z-j|+
    \pos{-D_i(x,y)}+\pos{D_i^{\,j}(x,y)}\nonumber\\
 &\hspace{20mm}+\pos{D_i^{\,f}(x,j)}+\pos{D_i^{\,b}(j,y)} ,
 \qquad \cA_{ij}=\cF_i\vee\sigma(\eta_{ij}).
 \label{L}
\end{align}
The maximum is over transverse coordinates of the chosen path. There is no restriction on displacements of the third-step connections. We prove the following weighted bound.

\begin{prop}\label{weighted}
For every fixed~$q>0$ and all~$n$ sufficiently large after~$K$,
\begin{equation}\label{weightedbound}
 \arr{\E[L_{ij}^q\one_{\Hit_{ij}}\mid\cA_{ij}]}\le C_q\sqrt V .
\end{equation}
\end{prop}

Some elementary tail and integrability facts will also be useful. For fixed~$K$ and every~$q>0$ we have uniform integrability as~$n\to\infty$ of
\begin{equation}\label{ui}
 \sum_{i,j}\one_{\Hit_{ij}} L_{ij}^q.
\end{equation}
Indeed, for each unit step and unit cell pair~$a,b$ of absolute physical slope at most~$1/3$ between centers, consider the supremum of the absolute error from Euclidean length in scaled units, also with a block~$j$ resampled. Include the tube radii in the original strips in transverse units. Include corresponding costs in the thirds, using the same slope cutoff for their own lengths. These have bounded exponential norm by the single strip estimates in Lemma~\ref{cells}, subdividing cells a bounded number of times. Thus all these variables are bounded by
\[
 Z_K\log(2+|a|+|b|+|j|),\qquad \|Z_K\|_{\psi_1}\le C_K ,
\]
using~$j=0$ when there is no replacement. We can take~$Z_K\ge1$. For~$R=\max_i|X_i|$, the sum of the excess Euclidean step lengths in scaled units is at least~$c R^2/K$ by convexity and the slope cutoff in the chain. Compare with the chain having every~$X_i=0$. This gives
\[
 c R^2/K\le C K Z_K\log(2+R),
\]
since all chosen step cell pairs are included for large~$n$. Thus~$R$ and then the absolute values of all visited coordinates are bounded by a fixed polynomial in~$Z_K$ depending on~$K$. For third-step pairs beyond the cutoff the straight segment gives a centered scaled upper bound~$C(1+|x-j|^2+|y-j|^2)$, since the displacement in such a pair is at least~$c n^{1/3}$ in transverse units. Within the cutoff the kinetic upper bound holds up to the stated errors. This proves~\eqref{ui} and allows us to restrict the indices~$j$ and the costs to bounded sets before taking limits at fixed~$K$. In particular~$V$ is bounded at fixed~$K$ by conditional Jensen.

\begin{lemma}\label{terminal}
For~$1\le t\le K$ integral and~$u\ge1$,
\begin{equation}\label{end}
 \ls\PP\big(|X_{K-t}|>u t^{2/3}\big)\le C e^{-cu}.
\end{equation}
For~$N=K-i+1$ and every fixed~$q>0$,
\begin{equation}\label{poly}
 \ls\E\left[\left(\sum_j\one_{\Hit_{ij}} L_{ij}^q\right)^2\right]\le C_q N^{C_q}.
\end{equation}
\end{lemma}

\begin{proof}
Test the position at remaining times~$r_h=2^h t$ up to the last~$r_h\le K$, with thresholds~$u(1+h/h_0) r_h^{2/3}$, where~$2^{-1/3}(1+1/h_0)<1$. If there is a violation take the largest violating~$h$. At the last time in this list it is bounded in probability by~$C\exp(-c u(1+h/h_0))$ in the limit by the tube estimate on the whole path. Otherwise the midpoint deviation on the final~$2r_h$ steps exceeds~$c u(1+h/h_0)r_h^{2/3}$ by linear interpolation. The initial position of that interval is in the next threshold window. Cover it by~$C(1+u(1+h/h_0))$ cells of width~$(2r_h)^{2/3}$ and apply Lemma~\ref{cells}. Summation proves~\eqref{end}.

For~\eqref{poly}, outside a limiting upper probability~$C e^{-cu}$ both step endpoints have absolute value~$\le C u N^{2/3}$. For every possible unit cell pair there, bound the tube radius by~$u$ using Lemma~\ref{cells}. This restricts~$|j|$ for hits to~$C u N^{2/3}$. On these windows bound every cost error in~\eqref{L} by~$u$ as well, including all the resampled costs, using their marginal laws. The total limiting upper probability discarded is~$C(uN)^C e^{-cu}$. The square in~\eqref{poly} is otherwise at most~$C_q(u N)^{C_q}$. Sum over dyadic~$u$ using~\eqref{ui}, first truncating the random variable and then removing the truncation.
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

<details><summary>Context added by the Codex harness — 2026-12-13 00:31:30</summary>

````text
<current_time_reminder>It is 2026-12-13 00:31:30 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 00:31:37 UTC

The draft now covers both parts of the cost comparison. Resampling one cell bounds the variance from above. For the other direction, a cheap passage through the middle third of the next slab tests how concentrated the current exit probabilities are. I’m checking that rare costly steps stay controlled in both calculations.

*Tool call — 2026-12-13 00:32:14*

````text
exec
await eval(load("ovn"))(String.raw`
\section{Finding a useful length after a visit}\label{lengths}

Fix~$i,j$, write time zero for the start of step~$i$, and put~$x_u=X_{i-1+u}$. In this section coordinates are relative to~$j$ when we take absolute values of displacements. For a dyadic~$S=2^m\le N=K-i+1$ call the length~$S$ \emph{good} if
\begin{equation}\label{good}
 \max_{z\text{ on first }S\text{ steps}} |z-j|\le D S^{2/3}
 \quad\text{and}\quad
 \sum_{u=1}^{S}D_{i-1+u}(x_{u-1},x_u)\ge-D S^{1/3}.
\end{equation}
We will choose~$D$ large but fixed. If the length is good, resampling in a larger region has a chance bounded below of improving the old route. We need strong estimates when many lengths fail before the first good one. They must be local, since ultimately the cost of the estimate has to be proportional to~$V$.

\subsection{Independent tests}

Consider the intervals~$I_0=[0,1]$ and~$I_b=[2^{b-1},2^b]$ for~$1\le b\le m$, with lengths~$l_b$. Fix a bounded endpoint window~$[j-U,j+U]$. Put~$\tau=\varepsilon=1/100$ and let~$Z_b\ge1$ be one plus the supremum of
\begin{equation}\label{Z}
 \frac{l_b^{-1/3}|D_{I_b}(v,w)-\kin_{l_b}(v,w)|+
       l_b^{-2/3}R_{I_b}(v,w)}
      {(1+l_b^{-2/3}(|v-j|+|w-j|))^\tau}
\end{equation}
over the window at both ends. These variables are independent as~$b$ varies. Their limiting upper tails are bounded by~$C e^{-cu}$ at~$u\ge1$, uniformly in the chosen window, by covering with cells, using~\eqref{cell} and summing the exponential bounds. Put
\[
 B_h=\max_{0\le b\le m}2^{-\varepsilon |b-h|} Z_b.
\]
For every~$A>0$ one can choose~$B_*>0$ such that
\begin{equation}\label{spoil}
 \ls\PP\left(\min_{0\le h\le\lfloor m/2\rfloor} B_h>B_*\right)
 \le C_A S^{-A}.
\end{equation}
Indeed a variable~$Z_b$ can spoil at most
\[
 W_b=\one_{\{Z_b>B_*\}}\big(1+2\varepsilon^{-1}\log_2(Z_b/B_*)\big)
\]
indices. The event in~\eqref{spoil} requires~$\sum W_b\ge(m+1)/2$. For any fixed~$\lambda>0$, the limiting upper expectation of~$\exp(\lambda\min(W_b,m+1))$ is at most~$1+o_{B_*\to\infty}(1)$ uniformly in~$m$ by summing the tail bounds at the finitely many integer thresholds, rounding the positive values up. Truncating at~$m+1$ preserves the implication. Use independence and the exponential Markov inequality, choosing~$\lambda$ large before~$B_*$.

\begin{lemma}\label{propag}
Suppose a minimizing path for the first~$S$ steps has a visit~$\Hit_{ij}$ on the first step, with its positions at the ends of the intervals~$I_b$ in the window. Put~$a=|x_0-j|$ and~$d_h=2^{-2h/3}|x_{2^h}-x_0|$. For~$0\le h\le m$,
\begin{equation}\label{prop}
 2^{-2h/3}a+d_h\le C\big((4/5)^{m-h}d_m+B_h^2\big).
\end{equation}
In particular if~$d_m\le C_0 S^{1/20}$ for any fixed~$C_0$ and some~$h\le m/2$ satisfies~$B_h\le B_*$, length~$2^h$ is good for~$D\ge D_0(B_*)$ and sufficiently large~$S$ depending also on~$C_0$.
\end{lemma}

\begin{proof}
Fix~$h$ and put~$l=2^h$. Let~$r$ be the maximum of~$l^{-2/3}|x_u-j|$ over~$u=0,1,2,4,\dots,l$. Let~$E$ be the sum of the kinetic energies of the selected chords on~$I_b$, $b\le h$. The actual cost differs from~$E$ by at most
\begin{equation}\label{error}
 C l^{1/3} B_h (1+r)^\tau .
\end{equation}
Indeed~$Z_b\le 2^{\varepsilon(h-b)}B_h$ for~$b\le h$ and the factors in the sum decay geometrically since~$1/3-\varepsilon-2\tau/3>0$. The same error works on the competitor using the linear interpolation from~$x_0$ to~$x_l$ at these cuts. All these points are in the window, and the interval minima for them can be concatenated for large~$n$. By optimality
\[
 0\le E-\kin_l(x_0,x_l)\le C l^{1/3}B_h(1+r)^\tau.
\]
The deviation at each of the cuts from interpolation is at most~$\sqrt{2l(E-\kin_l(x_0,x_l))}$ by Cauchy--Schwarz applied to the piecewise linear velocities minus the chord velocity. Consequently
\[
 r\le a/l^{2/3}+d_h+C\sqrt{B_h}(1+r)^{\tau/2},
 \qquad
 r\le C\big(a/l^{2/3}+d_h+B_h\big).
\]
For~$h\ge1$ apply the deviation bound to the midpoint. For any sufficiently small fixed~$\alpha>0$ we obtain
\begin{equation}\label{iterate}
 d_{h-1}\le \tfrac45 d_h+\alpha 2^{-2h/3}a+C_\alpha B_h^2,
\end{equation}
since the coefficient for interpolation is~$2^{-1/3}<4/5$ and the remaining term is at most~$C\sqrt{B_h}(1+a/l^{2/3}+d_h+B_h)^{\tau/2}$. The visit on the first step and its tube bound in~\eqref{Z} give
\[
 a\le 2+d_0+C B_0(1+2a+d_0)^\tau
 \le 2+d_0+\tfrac14(a+d_0)+C'B_0^2,
\]
hence~$a\le2d_0+C B_0^2$. Iterate~\eqref{iterate} down to~$h$. This gives
\[
 d_h\le (4/5)^{m-h}d_m+C\alpha 2^{-2h/3}a+C_\alpha' B_h^2 ,
\]
using~$B_b\le 2^{\varepsilon |b-h|}B_h$. At~$h=0$ absorb the term in~$a$ by fixing~$\alpha$ sufficiently small. Substitute the resulting bound back, using~$2^{-2h/3}B_0^2\le B_h^2$. This proves~\eqref{prop}.

Under the last hypotheses of the lemma the first term on the right of~\eqref{prop} tends to zero since~$(4/5)^{1/2}2^{1/20}<1$. Thus~$r$ is bounded in terms of~$B_*$. Equation~\eqref{error} gives the required lower bound on cost. The tube bounds on all~$I_b$, $b\le h$, give maximal distance from~$j$ at most
\[
 l^{2/3}\big(r+C B_h(1+r)^\tau\big)
\]
over those pieces, by the same geometric estimates. This proves~\eqref{good}.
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

<details><summary>Context added by the Codex harness — 2026-12-13 00:32:14</summary>

````text
<current_time_reminder>It is 2026-12-13 00:32:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:32:43*

````text
exec
await eval(load("ovn"))(String.raw`
\subsection{Local certificates and the last few steps}

For~$B\ge1$ let~$A_{ijSB}$ be the event of~$\Hit_{ij}$, $L_{ij}>B$, with~$S$ the first good dyadic length. Let~$\ng_{ij}$ be the event of~$\Hit_{ij}$ with no good dyadic length up to~$N$. Define
\begin{equation}\label{region}
 R=C_*(D)(S^2+B^2),\qquad \cR=[0,S]\times[j-R,j+R]
\end{equation}
in the local coordinates, where~$C_*(D)$ is large enough for Lemma~\ref{gain} and~$R\ge 10(1+D)S^{2/3}$.

\begin{lemma}\label{local}
For every~$A>0$ we can fix~$D$ so that both of the following hold.
\begin{enumerate}
\item There is an event~$\Exc_{ijSB}$ depending only on the noise in~$\cR$ and the mark~$\eta_{ij}$ such that~$A_{ijSB}\subset\Exc_{ijSB}$ and
\begin{equation}\label{cert}
 \ls\PP(\Exc_{ijSB})\le C_A(S+B)^{-A}.
\end{equation}
\item We have
\begin{equation}\label{none}
 \ls\PP\big(\text{some }j\text{ has }\ng_{ij}\big)\le C_A N^{-A}.
\end{equation}
\end{enumerate}
\end{lemma}

\begin{proof}
In~$\cR$ add the upper density in the unit layer of the two new sides, including for all third-step and resampled costs. Use as certificate the existence, between \emph{some} pair of endpoints of this rectangle on its two time faces, of a minimizing path for these restricted steps satisfying the visit, having first good length~$S$, and with~$L_{ij}>B$ using the restricted versions of the costs. This is measurable in the indicated variables. One can use the continuous distance functions as random elements, a compact bounded-speed path space and projection for the existence assertion. With the convention at the new sides, every such distance depends only on the indicated noise.

An actual selected path on~$A_{ijSB}$ stays well inside the transverse sides. Its step lengths are unchanged and it is still minimizing between its endpoints since added restrictions only increase costs. The three terms in~\eqref{L} involving other, possibly resampled, connections can only increase. This proves the inclusion for large~$n$.

To estimate the certificate probability, use the ordinary law on the whole plane. For endpoints in the inner window~$[j-D S^{2/3},j+D S^{2/3}]$, restricted and ordinary costs for the whole interval agree simultaneously off an event with limiting upper probability
\begin{equation}\label{wide}
 C_D S^C\exp(-c R/S^{2/3}).
\end{equation}
Indeed this follows from Lemma~\ref{cells} on cell pairs and the margin at the sides. The same exceptional bound suffices for the three additional connections in~\eqref{L}, including the replacement by~$\eta_{ij}$ by its marginal law. On agreement for the whole interval any realizing restricted path is also an ordinary minimizing path. Its lengths can only decrease when removing the sides, and no decrease is possible since the minimum is unchanged.

Use Lemma~\ref{propag} with~$U=D S^{2/3}$ and~$d_m\le2D$. For large~$S$, a certificate with all lengths below~$S$ failing implies the event in~\eqref{spoil} outside~\eqref{wide}. Thus the probability has limiting upper bound~$C_{A'}S^{-A'}$ for any prescribed~$A'$, by choosing~$B_*$ and then~$D$ large enough, with constants enlarged for bounded~$S$. When~$B\ge C_D' S^4$, the spatial term of~\eqref{L} and the kinetic terms for the three upper costs together are at most~$B/2-1$ on the certificate, for sufficiently large~$C_D'$. Apply Lemma~\ref{cells} on unit cell pairs in the inner window to the four cost errors. This gives the additional bound~$C_D S^C e^{-cB}$ outside~\eqref{wide}. The latter exceptional probability is itself smaller than any required inverse power of~$S+B$. Taking~$A'\ge4A$ proves~\eqref{cert}.

For~\eqref{none}, take~$S=2^m$ the largest dyadic at most~$N$. Except on an event of limiting upper probability~$C S^C e^{-c S^{1/20}}$, all cuts through time~$S$ have absolute transverse positions~$\le C S^{2/3+1/20}$ by~\eqref{end}, including the fixed terminal point if needed. The first step also stays in such a window, with a larger constant, by Lemma~\ref{cells} on polynomially many pairs. There are now only~$C S^C$ possible visited labels~$j$. For each use Lemma~\ref{propag} with a window of radius~$C S^{2/3+1/20}$ enlarged to include all the indicated positions relative to~$j$. Here~$d_m\le C_0 S^{1/20}$. For large~$S$, failure at every length implies the event in~\eqref{spoil}. Increasing~$A'$ in the preceding choice if necessary to pay for the labels gives~\eqref{none}.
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

<details><summary>Context added by the Codex harness — 2026-12-13 00:32:43</summary>

````text
<current_time_reminder>It is 2026-12-13 00:32:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:33:15*

````text
exec
await eval(load("ovn"))(String.raw`
\section{Comparison under the conditional squares}

\begin{proof}[Proof of Proposition~\ref{weighted}]
Fix~$q$ and choose~$A$ in Lemma~\ref{local} sufficiently large in terms of~$q$ and the exponent in~\eqref{poly}. On~$\ng_{ij}$, by conditional Jensen the contribution to the squared norm for this part alone is at most
\[
 \sum_i\E\left[\one_{\{\exists j:\ng_{ij}\}}
       \sum_j\one_{\Hit_{ij}} L_{ij}^{2q}\right].
\]
Its limiting upper bound is at most a constant independent of~$K$ by Cauchy--Schwarz,~\eqref{poly} and~\eqref{none}, summing over~$N$. This is sufficient since~$V\ge1$.

Fix~$S,B$ as in Lemma~\ref{local}. Write~$\cH_{ij}$ for the sigma field of all the original noises through step~$i$ \emph{outside}~$\cR$, and~$\zeta$ for the noise through~$i$ inside~$\cR$ together with~$\eta_{ij}$. Then~$\cA_{ij}=\cH_{ij}\vee\sigma(\zeta)$. Let~$U_{ij}$ be the event of a visit by the selected path within~$[j-R-2,j+R+2]$ in any of the~$S$ steps, and put
\[
 b_{ij}=\PP(U_{ij}\mid\cH_{ij}),\qquad
 e_{ij}=\PP(\Exc_{ijSB}\mid\zeta).
\]
We claim the comparison
\begin{equation}\label{erase}
 \PP(A_{ijSB}\mid\cA_{ij})\le p_D^{-1} e_{ij} b_{ij}.
\end{equation}

To see this, first fix the entire original exterior of~$\cR$, including later steps. If a filling realizes~$A_{ijSB}$, its selected segment has endpoints in the inner window and centered scaled cost at least~$-D S^{1/3}$. Now take an independent filling in~$\cR$. With probability at least~$p_D$ the event in part 2 of Lemma~\ref{gain} holds. It gives a competitor between the very same endpoints and makes the full minimum strictly lower than for the original filling. The other steps are untouched and all chain constraints are preserved. Every new minimizing path must then have~$U_{ij}$, since any path avoiding the enlarged region would be available with the same metric length also under the original filling. Thus for this exterior the conditional probability of~$U_{ij}$ is at least~$p_D$. More precisely this implication is needed only for exteriors with strictly positive conditional probability of~$A_{ijSB}$, so choices on null sections do not matter.

Given this exterior and~$\zeta$, the conditional probability of~$A_{ijSB}$ is at most~$e_{ij}$ by locality of the certificate and independence. For exteriors where its probability before observing~$\zeta$ is zero, it remains zero almost surely. We may therefore multiply the bound~$e_{ij}$ by~$p_D^{-1}$ times the probability of~$U_{ij}$ conditional on the entire exterior. Integrate over the future exterior, independent of~$\zeta$ given~$\cH_{ij}$, to obtain~\eqref{erase}. In particular~$e_{ij}$ and~$b_{ij}$ are independent and~$\E e_{ij}^2\le\PP(\Exc_{ijSB})$. This is where it matters that the exceptional event has a local certificate.

Set the arrays for this~$S$ equal to zero at steps with~$N<S$. The probability estimate in~\eqref{cert} is uniform in~$i,j$ for large~$n$ at each fixed~$K,S,B$ by translation of the certificate. Moreover
\begin{equation}\label{count}
 \arr{b}^2\le C S^2 (1+R)^2 V .
\end{equation}
Indeed~$U_{ij}$ is covered by~$\Hit_{i+d,l}$ with~$0\le d<S$ and~$|l-j|\le R+4$. Use Cauchy--Schwarz over these at most~$C S(1+R)$ terms, and for each term use conditional Jensen since~$\cH_{ij}\subset\cF_{i+d}$. In the sum over~$i,j$ each new index has at most the same multiplicity.

It follows from~\eqref{erase}--\eqref{count} that
\begin{equation}\label{sum}
 \ls\frac{\arr{\PP(A_{ijSB}\mid\cA_{ij})}}{\sqrt V}
 \le C_{A,D} S(1+R)(S+B)^{-A/2}.
\end{equation}
Sum in the array norm over dyadic~$S$ and dyadic~$B\ge1$, multiplying by~$(2B)^q$ to cover~$B<L_{ij}\le 2B$. The sum converges with a bound independent of~$K$ for~$A$ sufficiently large by~\eqref{region}. This argument applies first to any finite truncation in~$B$. Its remainder for fixed~$K$ tends to zero in the limiting upper norm by conditional Jensen and~\eqref{ui} with a larger power. The terms with~$L_{ij}\le1$ have norm at most~$\sqrt V$ since~$\eta_{ij}$ is independent of the original path and~$\cF_i$. This proves~\eqref{weightedbound} after enlarging the constant.
\end{proof}

\begin{cor}\label{vp}
For all sufficiently large~$n$ after~$K$,
\begin{equation}\label{compare}
 P^\pm\le V\le C P^\pm .
\end{equation}
\end{cor}

\begin{proof}
For~$L_{ij}\le B$ a visit implies both endpoints are within~$B$ of~$j$. In the array norm its conditional probability given~$\cF_i$ is bounded by~$C(1+B)\sqrt{P^\pm}$ by summing the neighboring cell probabilities. For~$L_{ij}>B$ the contribution has norm at most~$C B^{-1}\sqrt V$ by Proposition~\ref{weighted} and conditional Jensen. Fix~$B$ large enough to absorb this in~$\sqrt V$.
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

<details><summary>Context added by the Codex harness — 2026-12-13 00:33:15</summary>

````text
<current_time_reminder>It is 2026-12-13 00:33:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:33:41*

````text
exec
await eval(load("ovn"))(String.raw`
\section{Testing the martingale increments}

\begin{proof}[Proof of Theorem~\ref{main}]
Let~$Y^{ij}$ be the centered scaled cost after replacing block~$J_j$ in step~$i$ by~$\eta_{ij}$. By variance decomposition over the steps and conditional Efron--Stein in each step,
\begin{equation}\label{lower}
 \Var Y\le \sum_{i,j}
    \E\left[\left(\E[\pos{Y^{ij}-Y}\mid\cA_{ij}]\right)^2\right].
\end{equation}
In detail, conditional on~$\cF_{i-1}$ apply one-sided Efron--Stein to the function of step~$i$ obtained by integrating out the future. Couple the futures identically in a block difference and use convexity of the positive part. Only finitely many blocks can affect the paths at fixed~$n,K$, by the displacement constraints and deterministic metric bounds. A positive increase requires~$\Hit_{ij}$ by locality on the old distance path. Evaluating at the old chain bounds it by~$L_{ij}$. Proposition~\ref{weighted} gives~$\Var Y\le C V$.

For the other direction put
\[
 a_{ij}=\PP(X_{i-1}\in J_j\mid\cF_{i-1}).
\]
We have~$\arr{a}^2=1+\sum_{i=1}^{K-1}P_i^+=P^+$ because the first and last positions are deterministic. For~$H>0$ to be fixed, take~$G_{ij}$ from Lemma~\ref{gain}, put~$p=p_H(n)$, and define
\[
 Z=\sum_{i,j}a_{ij}\big(1-\one_{G_{ij}}/p\big).
\]
Each inner sum has conditional mean zero given~$\cF_{i-1}$. The middle rectangles in that step have disjoint interiors, and the noises are independent of the past. Thus
\begin{equation}\label{upper}
 \E[YZ]\le \sqrt{\Var Y\,\Var Z}
       \le C_H\sqrt{\Var Y\,P^+}.
\end{equation}

For each~$i,j$ separately replace the noise of the middle rectangle by a sample conditional on~$G_{ij}$, independent of all the original noises, and denote the result for~$Y$ by~$\widehat Y^{ij}$. Since the weight is measurable before step~$i$, we obtain
\begin{equation}\label{cov}
 \E[YZ]=\sum_{i,j}\E[a_{ij}(Y-\widehat Y^{ij})].
\end{equation}
In the modified step connect the two original endpoints to the ends of the crossing from~$G_{ij}$, using the costs of the first and last thirds. Their unit upper boundary layers ensure the validity of these connections regardless of the new noise. The endpoints of the step do not change, so the displacement constraint is satisfied. On~$\Hit_{ij}$ this gives
\[
 Y-\widehat Y^{ij}\ge H-L_{ij}.
\]
Off~$\Hit_{ij}$ the old path can simply be used, with no increase. In particular
\[
 Y-\widehat Y^{ij}\ge H\one_{\{X_{i-1}\in J_j\}}-
             L_{ij}\one_{\Hit_{ij}}.
\]
The cost of the error term is independent of the chosen~$H$. Indeed, using conditional Jensen, Proposition~\ref{weighted} and Corollary~\ref{vp}, we get
\begin{align*}
 \E[YZ]
 &\ge H P^+-\sqrt{P^+}\,
       \arr{\E[L_{ij}\one_{\Hit_{ij}}\mid\cF_{i-1}]}\\
 &\ge H P^+-C\sqrt{P^+ V}\ge (H-C')P^+ .
\end{align*}
Choose~$H>C'+1$ and apply~\eqref{upper}. We have proved
\[
 c V\le\Var Y\le C V,\qquad c V\le P^\pm\le V .
\]
Combining with~\eqref{var} and dividing by~$K$ proves~\eqref{goal}.
\end{proof}

\begin{thebibliography}{9}
\raggedright
\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Fluctuation bounds for rotationally invariant first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf}{version at \texttt{95ee324}}.
\bibitem{up} \emph{Two sources and the fluctuation scale in planar first-passage percolation}, companion research draft.
\bibitem{down} \emph{A matching fluctuation lower bound for a planar scalar metric}, companion research draft.
\bibitem{earlier} \emph{Power decay of collisions after resampling the future in planar isotropic first-passage percolation}, earlier research note. It treats the same collisions with an unspecified power.
\end{thebibliography}
\end{document}`)
await eval(load('compileEP'))('overlap')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:


276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
402:! LaTeX Error: Command \ng already defined.
409:l.53 \newcommand{\ng}{\mathsf N}
420:!  ==> Fatal error occurred, no output PDF file produced!

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:33:41</summary>

````text
<current_time_reminder>It is 2026-12-13 00:33:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:33:44*

````text
exec
await eval(load('epedit'))('overlap.tex',s=>s.replace(/\\ng\b/g,"\\nonepass"))
await eval(load('compileEP'))("overlap")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:


Pages:           11
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
614:LaTeX Warning: Command \ng invalid in math mode on input line 291.
618:LaTeX Warning: Command \ng invalid in math mode on input line 306.
622:LaTeX Warning: Command \ng invalid in math mode on input line 331.
625:LaTeX Warning: Command \ng invalid in math mode on input line 333.
650:pdfTeX warning (dest): name{prop.2.2} has been referenced but does not exist,

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:33:45</summary>

````text
<current_time_reminder>It is 2026-12-13 00:33:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:33:49*

````text
exec
await eval(load("ep"))("grep -n 'ng_\\|nonepass\\|begin{lemma}' overlap.tex; tail -45 checks/build/overlap.log; grep 'prop\\.2\\.2\\|{gain}' checks/build/overlap.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

53:\newcommand{\nonepass}{\mathsf N}
120:\begin{lemma}\label{cells}
141:\begin{lemma}\label{gain}
192:\begin{lemma}\label{terminal}
243:\begin{lemma}\label{propag}
291:For~$B\ge1$ let~$A_{ijSB}$ be the event of~$\Hit_{ij}$, $L_{ij}>B$, with~$S$ the first good dyadic length. Let~$\ng_{ij}$ be the event of~$\Hit_{ij}$ with no good dyadic length up to~$N$. Define
297:\begin{lemma}\label{local}
306: \ls\PP\big(\text{some }j\text{ has }\ng_{ij}\big)\le C_A N^{-A}.
331:Fix~$q$ and choose~$A$ in Lemma~\ref{local} sufficiently large in terms of~$q$ and the exponent in~\eqref{poly}. On~$\ng_{ij}$, by conditional Jensen the contribution to the squared norm for this part alone is at most
333: \sum_i\E\left[\one_{\{\exists j:\ng_{ij}\}}
File: t1lmtt.fd 2009/10/30 v1.6 Font defs for Latin Modern
)
Package microtype Info: Loading generic protrusion settings for font family
(microtype)             `lmtt' (encoding: T1).
(microtype)             For optimal results, create family-specific settings.
(microtype)             See the microtype manual for details.
 [11]
(checks/build/overlap.aux)
Package rerunfilecheck Info: File `overlap.out' has not changed.
(rerunfilecheck)             Checksum: 7FC2B0725EC786C9529B96D2142CFC09;1608.
 ) 
Here is how much of TeX's memory you used:
 13798 strings out of 478287
 216651 string characters out of 5849290
 562045 words of memory out of 5000000
 31710 multiletter control sequences out of 15000+600000
 547032 words of font info for 72 fonts, out of 8000000 for 9000
 1141 hyphenation exceptions out of 8191
 60i,12n,63p,1601b,435s stack positions out of 5000i,500n,10000p,200000b,80000s
pdfTeX warning (dest): name{prop.2.2} has been referenced but does not exist,
 replaced by a fixed one

{/usr/share/texmf/fonts/enc/dvips/lm/lm-ec.enc}{/usr/share/texmf/fonts/enc/dvip
s/lm/lm-mathsy.enc}{/usr/share/texmf/fonts/enc/dvips/lm/lm-mathit.enc}{/usr/sha
re/texmf/fonts/enc/dvips/lm/lm-rm.enc}{/usr/share/texmf/fonts/enc/dvips/lm/lm-m
athex.enc}{/usr/share/texmf/fonts/enc/dvips/lm/lm-ts1.enc}</usr/share/texmf/fon
ts/type1/public/lm/lmbx10.pfb></usr/share/texmf/fonts/type1/public/lm/lmbx12.pf
b></usr/share/texmf/fonts/type1/public/lm/lmex10.pfb></usr/share/texmf/fonts/ty
pe1/public/lm/lmmi10.pfb></usr/share/texmf/fonts/type1/public/lm/lmmi6.pfb></us
r/share/texmf/fonts/type1/public/lm/lmmi8.pfb></usr/share/texmf/fonts/type1/pub
lic/lm/lmr10.pfb></usr/share/texmf/fonts/type1/public/lm/lmr17.pfb></usr/share/
texmf/fonts/type1/public/lm/lmr6.pfb></usr/share/texmf/fonts/type1/public/lm/lm
r8.pfb></usr/share/texmf/fonts/type1/public/lm/lmri10.pfb></usr/share/texmf/fon
ts/type1/public/lm/lmss10.pfb></usr/share/texmf/fonts/type1/public/lm/lmss8.pfb
></usr/share/texmf/fonts/type1/public/lm/lmsy10.pfb></usr/share/texmf/fonts/typ
e1/public/lm/lmsy6.pfb></usr/share/texmf/fonts/type1/public/lm/lmsy8.pfb></usr/
share/texmf/fonts/type1/public/lm/lmtt10.pfb></usr/share/texlive/texmf-dist/fon
ts/type1/publi
… [371 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:33:49</summary>

````text
<current_time_reminder>It is 2026-12-13 00:33:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:33:54*

````text
exec
await eval(load('epedit'))('overlap.tex',s=>s.replaceAll("\\ng_","\\nonepass_").replace("\\label{gain}\n\\begin","\\label{gain}\nThe following two events have positive probability uniformly over the indicated lengths.\n\\begin"))
await eval(load('compileEP'))('overlap')
await eval(load("ep"))("cp overlap.tex checks/overlap-v1.tex; sha256sum overlap.{tex,pdf} > checks/overlap-v1.sha256; python3 checks/inspect_growth.py checks/overlap-v1.tex > checks/overlap-v1.inventory; grep -E '^\\\\(newlabel|bibcite)' checks/build/growth.aux | head -40")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.8 seconds
Output:


Pages:           11
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

\newlabel{main}{{A}{1}{}{thm.1}{}}
\newlabel{goal}{{1.1}{1}{}{equation.1.1}{}}
\newlabel{ell}{{1.2}{2}{Metric conventions}{equation.1.2}{}}
\newlabel{contacts}{{2}{3}{Contacts and spatial increments}{section.2}{}}
\newlabel{arrival}{{2.1}{3}{Contacts and spatial increments}{equation.2.1}{}}
\newlabel{near}{{2.2}{3}{Contacts and spatial increments}{equation.2.2}{}}
\newlabel{both}{{2.3}{3}{Contacts and spatial increments}{equation.2.3}{}}
\newlabel{count}{{2.4}{3}{Contacts and spatial increments}{equation.2.4}{}}
\newlabel{band}{{2.5}{3}{Contacts and spatial increments}{equation.2.5}{}}
\newlabel{shift}{{2.1}{3}{}{prop.2.1}{}}
\newlabel{increment}{{2.6}{3}{}{equation.2.6}{}}
\newlabel{top}{{2.2}{5}{}{prop.2.2}{}}
\newlabel{diam}{{2.7}{5}{}{equation.2.7}{}}
\newlabel{rank}{{2.8}{5}{Contacts and spatial increments}{equation.2.8}{}}
\newlabel{recordsec}{{3}{6}{Estimates at a record length}{section.3}{}}
\newlabel{env}{{3.1}{6}{Estimates at a record length}{equation.3.1}{}}
\newlabel{first}{{3.2}{6}{Estimates at a record length}{equation.3.2}{}}
\newlabel{cells}{{3.1}{6}{}{prop.3.1}{}}
\newlabel{allmom}{{3.3}{6}{}{equation.3.3}{}}
\newlabel{connect}{{3.4}{7}{Uniform bounds on short connections and on cells}{equation.3.4}{}}
\newlabel{slow}{{3.5}{7}{Uniform bounds on short connections and on cells}{equation.3.5}{}}
\newlabel{holder}{{3.6}{7}{Uniform bounds on short connections and on cells}{equation.3.6}{}}
\newlabel{amp}{{3.7}{7}{Uniform bounds on short connections and on cells}{equation.3.7}{}}
\newlabel{tube}{{3.2}{8}{}{prop.3.2}{}}
\newlabel{tube2}{{3.8}{8}{}{equation.3.8}{}}
\newlabel{array}{{3.2}{8}{Finite lists of cuts and a test from the time constant}{subsection.3.2}{}}
\newlabel{DL}{{3.9}{8}{Finite lists of cuts and a test from the time constant}{equation.3.9}{}}
\newlabel{arr}{{3.3}{8}{}{prop.3.3}{}}
\newlabel{comp}{{3.10}{8}{}{equation.3.10}{}}
\newlabel{unity}{{3.11}{9}{}{equation.3.11}{}}
\newlabel{pressure}{{3.12}{9}{}{equation.3.12}{}}
\newlabel{negative}{{3.4}{10}{}{prop.3.4}{}}
\newlabel{neg}{{3.13}{10}{}{equation.3.13}{}}
\newlabel{growthsec}{{3.3}{10}{Growth of the unknown scale}{subsection.3.3}{}}
\newlabel{ratio}{{3.5}{10}{}{prop.3.5}{}}
\newlabel{growth}{{3.14}{10}{}{equation.3.14}{}}
\newlabel{fixed}{{3.15}{10}{Growth of the unknown scale}{equation.3.15}{}}
\newlabel{finite}{{4}{11}{Consequences at finite lengths}{section.4}{}}
\newlabel{exp}{{4.1}{11}{}{prop.4.1}{}}
\newlabel{moment}{{4.1}{11}{}{equation.4.1}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:33:55</summary>

````text
<current_time_reminder>It is 2026-12-13 00:33:55 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 00:33:59 UTC

I have an [11-page draft of the collision estimate](/home/scott/FPP-exponents/endpoint/overlap.pdf). It gives order \(K^{-1/3}\) for both averages, with no logarithmic loss, under the favorable-crossing condition. It uses the proposed fluctuation proofs, so it doesn’t independently verify them. I’ll check the dependencies and the resampling argument again.

*Tool call — 2026-12-13 00:34:01*

````text
exec
await eval(load("ep"))("cat checks/scope.md checks/lattice.md checks/lower-ideas.md; head -100 checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 13464)
Total output lines: 182

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.
23:37 plan: define contacts with BOTH strict preferred witnesses in ball of radius h each via routes of total cost ≤L (absolute level e.g. U+h). Apply predictable tilt to edges ahead of p strictly colored A by first infected endpoint, in narrow tube.
Old A near-optimal through p via either strict A witness, suffix follows old geodesic which may enter B so choose color adaptively! Need g H drop along some near contact route. If first endpoint B in suffix, drop B edges. Choose by pigeonhole. Since drops monotone ↓, old preferred colors retained for all edges of targeted color by induction. Any later strict opposite witness near level L' < U requires route using drops but prefix cannot do so, locate near p. Preserve old contact via both witnesses: if lower A, B witness survives and B cost route to p can follow same suffix after p, plus O(h) via connectors. Need control connector old cost O(h) w.h.p., include in statistic. New has changed U' arbitrary, to sum bound use L' = old U−1 = new U' + m, m integer variable, sum polynomial possible m on regular. No negative fluctuation trial needed; only power lower via improvability of paths and typical tube width. Need predictable transformation absolute continuity at entropy ≤C log h. Already m=inf atom? can use noninvertible Bernoulli thinning edges, but old geodesic cherry-picks smallest values, prove enough improvable along path via shape. Tube follow direction near t0, geometric control at ell≫h^C, requires local direction at p predictable, see below.

Proof strict A retained: any new B-route to old strict A vertex avoiding changed edges loses. If using a changed edge, must hit an old strict A endpoint along route. Earliest such hit either before using first change (so can replace prefix by earlier old A arrival) or just after traversing first change from B endpoint; old A endpoint had earlier/equal old D by construction, so cannot be reached strictly from B. Need handle equal o
… [36358 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:34:01</summary>

````text
<current_time_reminder>It is 2026-12-13 00:34:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:34:14*

````text
exec
await eval(load('ep'))("sed -n '56,159p' lattice.tex; grep -E '^\\\\(section|subsection|begin\\{(prop|lemma|thm|cor))' lattice.tex; grep '^\\\\newlabel.*9\\.1' checks/build/growth.aux; head -25 checks/overlap-v1.inventory")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\vspace{-1em}

\noindent This draft proposes an upper bound at scale~$n^{1/3}$ under the local curvature assumption of Armstrong and Bou-Rabee for two-dimensional lattice first-passage percolation. The main estimate is a bound on the second moment of spatial increments of point-to-line costs. We use a competition between two sources. To count the places where the competition is close to an optimal path we lower a small random proportion of the weights reached first by one source. The exploration makes it possible to estimate the likelihood ratio of this change.

\section{Results}

Give the unoriented nearest-neighbor edges of~$\Z^2$ independent weights~$\tau_e$ with common law~$\nu$ on~$[0,\infty)$. We assume
\begin{equation}\tag{W}\label{W}
 \nu(\{0\})<p_c(\Z^2),\qquad \E e^{b\tau_e}<\infty\quad\text{for some }b>0,
\end{equation}
where~$p_c$ is the bond percolation threshold. Write~$T(x,y)$ for the minimum weight of a path from~$x$ to~$y$, and~$\mu$ for the time constant, a norm. Put~$g(t)=\mu(1,t)$, $\Tmin=\inf\operatorname{supp}\nu$. By symmetry we study a direction~$(1,t_0)$ with~$|t_0|\le1$. Assume for some~$a>0$, $b_0\in\R$ and~$0<\delta\le1$ that
\begin{equation}\tag{C}\label{C}
 g(t_0+u)=g(t_0)+b_0u+a u^2+O(|u|^{2+\delta})\qquad(u\to0).
\end{equation}
This follows from the assumption (Curv) in~\cite[Lemma~2.1]{AB}. The existence of such curvature is a separate problem.

Write~$\ps X=\inf\{b>0:\E\exp(|X|/b)\le2\}$. Throughout, $[x]$ denotes a nearest integer, using a fixed translation-equivariant rounding convention. Constants may depend on the law and the specified direction and curvature data.

\begin{thm}\label{main}
Assume~\eqref{W} and~\eqref{C}. For all integers~$n\ge1$,
\begin{equation}\label{mainpoint}
 \ps{T(0,(n,[nt_0]))-\mu(n,[nt_0])}\le C n^{1/3}.
\end{equation}
In particular the variance is at most~$C n^{2/3}$. If
\begin{equation}\label{gap}
 \mu(1,t_0)>\Tmin(1+|t_0|),
\end{equation}
then, writing~$p_0=2+\delta$, for all~$t$ sufficiently close to~$t_0$ and all~$u\ge1$,
\begin{align}
 &\PP\big(|T(0,(n,[nt]))-\mu(n,[nt])|
             > C n |t-t_0|^{p_0}+u n^{1/3}\big)
 \nonumber\\[-.25em]
 &\hspace{35mm}\le C\exp\big(-c_1\min(u^{3/2},u n^{1/3})\big).
 \label{mtail}
\end{align}
If equality holds in place of~\eqref{gap}, the right side of~\eqref{mainpoint} can instead be taken to be~$C n^{1/5}$.
\end{thm}

For instance~\eqref{mtail} gives the~$n^{1/3}$ bound at all transverse distances~$O(n^{2/3})$ from the ray. Its full range for that conclusion is~$O(n^{1-2/(3p_0)})$. We distinguish this range from the one in~\cite{AB}, which gives a different power in a neighborhood of width~$n^{3/4}$. The theorem concerns an upper bound and does not assert a matching lower bound.

Use the strip~$\Sd=[0,n]\times\R$ for integer~$n\ge2$. As in~\cite{AB}, omit the vertical edges on its faces. Write~$d$ for the resulting graph passage time and~$s_i=(0,i)$. For~$\zeta\in\subg(1,t)$, a supporting linea
… [9550 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:34:14</summary>

````text
<current_time_reminder>It is 2026-12-13 00:34:14 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:34:36</summary>

**Checking curvature-free covariance**

**Testing entropy-tilt contacts**

**Bounding the tube width**

</details>

*Tool call — 2026-12-13 00:34:37*

````text
exec
text([load("websearch"),load("lit")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(key,queries,opt={})=>{let r=await tools.web__run({search_query:queries.map(q=>({q})),response_length:'long',...opt});store(key,r);text(String(r).split(\"--------------------------------------------------------------------------------\").map(x=>x.trim().split(\"\\n\")[0].slice(0,200)).slice(0,24).join(\"\\n\"))}","async(key,queries)=>{let r=await tools.web__run({literature_search_query:queries.map(q=>({q})),response_length:'long'});store(key,r);text(String(r).split(\"--------------------------------------------------------------------------------\").map(x=>x.trim().split(\"\\n\")[0].slice(0,200)).slice(0,32).join(\"\\n\"))}"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:34:37</summary>

````text
<current_time_reminder>It is 2026-12-13 00:34:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:34:40*

````text
exec
await eval(load('websearch'))('curvsearch',['2026 arxiv first passage percolation curvature limit shape strict convexity differentiability planar lattice 2026 directions','arxiv 2026 FPP fluctuation exponent 1/3 unconditional variance planar 2D geodesics curvature','arxiv lattice last passage percolation strict curvature shape 2026  universality 1/3'])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Strict convexity and differentiability of the planar exponential first-passage limit shape (https://github.com/openai/math/tree/main/preprints/Strict-convexity-and-differentiability-of-the-planar-expo
Differentiability of the shape function in the planar corner growth model (https://arxiv.org/abs/2611.33433)
Strict convexity and differentiability of the planar exponential first-passage limit shape · oai-math-revised (https://mathcommunity.github.io/oai-math-revised/papers/Strict-convexity-and-differentiab
The shape function of last passage percolation up to constants (https://arxiv.org/abs/2611.24319)
Differentiability of Shape Function for Piecewise Smooth Lagrangians in Poissonian Random Environments (https://arxiv.org/abs/2610.29966)
Strict convexity of planar first-passage shapes for absolutely continuous laws (https://hexagonmath.org/pdf/2612.00567v1#page=1)
The shape function of last passage percolation up to constants (https://arxiv.cnoctave.top/pdf/2611.24319#page=1)
strict convexity of the first-passage percolation limit shape | aiXiv (https://aixiv.online/problems/strict-convexity-of-first-passage-percolation-limit-shape)
212 · Geodesics in planar first-passage percolation · Uruk (https://uruk.page/results/212/)
Regularity of the planar first-passage limit shape · AI Proof Watch (https://aiproofwatch.com/problems/planar-first-passage-limit-shape)
[2612.02354] Geodesics and the limit shape in planar first-passage percolation | aiXiv (https://aixiv.online/abs/2612.02354)
Publications · Ahmed Bou-Rabee (https://nitromannitol.github.io/publications.html)
Strict convexity and differentiability of the planar exponential first-passage limit shape (https://octoinform.axiomatic.ai/openai/firstpassage/)
Exponential First-Passage Limit Shapes Have No Corners or Flat Sides — Orply (https://orply.com/articles/perplexity/212-2-strict-convexity-and-differentiability-of-the-planar-exponential-first-passage
Strict convexity of planar first-passage shapes for absolutely continuous laws (https://hexagonmath.org/2612.00567v1)
Classification of the Limit Shape for 1+1-Dimensional FPP: Classification of the Limit Shape for 1+1-Dimensional FPPM. Haßler (https://www.researchgate.net/publication/408937091_Classification_of_the_
Strict Convexity of the Planar First-Passage Percolation… · Is it solved? (https://isitsolved.com/open/IIS-O-1485)
Surviving from the tip of a cone in competing first-passage percolation | alphaXiv (https://www.alphaxiv.org/id/abs/2607.07589)
Rotationally invariant first passage percolation: Breaking the $n/\log n$ variance barrier (https://arxiv.cnoctave.top/pdf/2604.01214#page=2)
First Passage Percolation (https://avilevy.org/fpp.pdf#page=17)
The universal relation between scaling exponents in first-passage percolation (https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p07-p.pdf#page=16)
Fluctuation bounds for rotationally invariant first-passage percolation (https://arx
… [292 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:34:42</summary>

````text
<current_time_reminder>It is 2026-12-13 00:34:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:34:47*

````text
exec
let r=await tools.web__run({open:[{ref_id:'https://arxiv.org/abs/2612.00567'},{ref_id:'https://arxiv.org/abs/2612.02354'},{ref_id:'https://arxiv.org/abs/2611.24319'},{ref_id:'https://arxiv.org/abs/2611.33433'}],response_length:'long'});store("curvPapers",r);text(String(r).split('\n').filter(l=>/Abstract|^#|\[260|^No |^Title|^open|: (We|The|Let|In )|^The |^We |^In this/.test(l)).map(x=>x.slice(0,2000)).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:

L16: > Abstract:Accurate molecular simulations of water require a faithful description of both the long-range, self-consistent electrostatic polarization response and the short-range quantum-mechanical interactions that govern hydrogen bonding.
L19: The neural network component is trained, via a difference-learning approach starting from the mace-mp-0 foundation model, to correct only the residual short-range interactions not captured by SCME, avoiding double counting of long-range electrostatics. We validate SCME-MACE against density-functional-theory reference data for water dimers, trimers, and clusters up to hexamers, as well as for liquid water and ice.
L20: The hybrid model reproduces reference interaction energies with sub-meV-per-atom accuracy, correctly recovers the long-range asymptotic decay of the interaction energy beyond the neural network's cutoff radius, where standard MACE fails, captures the induction-driven anisotropy of cluster polarizabilities, and reproduces infrared vibrational spectra, demonstrating a transferable and interpretable route to combining physical and data-driven potentials.
L16: > Abstract:Autonomous post-training has the potential to reduce the manual effort required to adapt foundation models to specialized clinical tasks, but it must operate under practical deployment constraints common in healthcare, including restricted internet access, reliance on open-source tooling, fixed computational budgets, and the need for reproducible experimentation.
L17: We present AutoCon, a multi-agent framework for autonomous post-training that separates experiment proposal, budget admission, execution, and diagnosis while preserving the ability to implement open-ended methods. Within this constrained setting, we compare three autonomy regimes under a common five-hour wall-clock budget: an unconstrained coding-agent baseline, literature-open AutoCon-OE, and template-based AutoCon-T.
L18: We evaluate a Sparse-EHR mixture-of-experts model for longitudinal ICD-code prediction on MIMIC-IV, running for each target metric (macro $F_1$, precision, and recall). AutoCon-T achieves the highest mean result across all three metrics. The baseline fails to produce a score for 48% of initiated experiments, compared with 9% for AutoCon-OE and 0% for AutoCon-T. AutoCon-T and AutoCon-OE also consume approximately $72\times$ and $11\times$ fewer LLM tokens than the baseline, respectively.
L16: > Abstract:We determine the diagonal shape function of lattice last passage percolation up to dimension-dependent constants and characterize its finiteness by a tail integral. The proof transfers estimates from an entropy-controlled Poisson model whose quadratic penalty makes the curvature dependence explicit.
L156: We gratefully acknowledge support from our 【43†major funders†info.arxiv.org】, 【44†member institutions†info.arxiv.org】, , and all contributors.
L16: > Abstract:We prove that the shape function of
… [866 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:34:48</summary>

````text
<current_time_reminder>It is 2026-12-13 00:34:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:34:54*

````text
exec
text(String(load("curvsearch")).slice(0,6300));await eval(load("ep"))("find ../checks -maxdepth 2 -type f | head -65; ls checks | grep -Ei 'curv|strict|shape|coalesc|flat|open|front|tilt|\.txt' ")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Strict convexity and differentiability of the planar exponential first-passage limit shape (https://github.com/openai/math/tree/main/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026)
citeturn78academia12 [wordlim: 200] Published: 2 months ago; Title: Strict convexity and differentiability of the planar exponential first-passage limit shape ... We prove that the limit shape of undirected nearest-neighbor first-passage percolation on ℤ^{2} with independent exponential edge weights is strictly convex and has a C^{1} boundary.
Title: Strict convexity and differentiability of the planar exponential first-passage limit shape
Authors: OpenAI
Date: Thu Sep 24 00:00:00 2026

We prove that the limit shape of undirected nearest-neighbor first-passage percolation on ℤ^{2} with independent exponential edge weights is strictly convex and has a C^{1} boundary. This resolves the strict convexity and differentiability conjectures for the planar exponential model. More generally, we prove differentiability of the time-constant norm for every Gamma edge-weight law with positive shape and rate.--------------------------------------------------------------------------------
Differentiability of the shape function in the planar corner growth model (https://arxiv.org/abs/2611.33433)
citeturn78academia13 [wordlim: 200] Published: 2 weeks ago; Date: Tue Nov 24 21:01:02 2026 ... The proof is a multiscale path-counting argument that uses the shape theorem, oriented percolation on a coarse-grained lattice, a simple change of measure in a finite region, and the van den Berg--Kesten inequality. Our Lean-formalized proof is an AI-assisted adaptation and improvement of the OpenAI proof of differentiability in planar first-passage percolation.
Title: Differentiability of the shape function in the planar corner growth model
Authors: Christopher Janjigian, Firas Rassoul-Agha, Timo Seppäläinen
Date: Tue Nov 24 21:01:02 2026

We prove that the shape function of planar directed last-passage percolation with general i.i.d.\ real-valued weights is differentiable on the open first quadrant, under a moment assumption of order $p''>4$ on the positive part of the weight and a nearly optimal order $p'>1$ on the negative part. Due to known results, only directions outside a percolation cone need be considered. The proof is a multiscale path-counting argument that uses the shape theorem, oriented percolation on a coarse-grained lattice, a simple change of measure in a finite region, and the van den Berg--Kesten inequality. Our Lean-formalized proof is an AI-assisted adaptation and improvement of the OpenAI proof of differentiability in planar first-passage percolation.--------------------------------------------------------------------------------
Strict convexity and differentiability of the planar exponential first-passage limit shape · oai-math-revised (https://mathco
… [5189 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:34:55</summary>

````text
<current_time_reminder>It is 2026-12-13 00:34:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:34:58*

````text
exec
await eval(load('ep'))(`ls checks | head -150; for i in 2612.00567 2612.02354; do curl -LsS --max-time 10 "https://arxiv.org/abs/$i" | grep -iE '<title>|dc:title|citation_title' | head -c500; echo; done; ls /tmp | grep '^fpp'`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

build
contact-v1.sha256
contact-v1.tex
euclidean-v1.sha256
euclidean-v1.tex
frozen-v1
growth-check.md
growth-v1.inventory
growth-v1.sha256
growth-v1.tex
growth-v2.inventory
growth-v2.sha256
growth-v2.tex
inspect_growth.py
kicks-v1.sha256
kicks-v1.tex
lattice-check.md
lattice-v1.inventory
lattice-v1.sha256
lattice-v1.tex
lattice-v2.inventory
lattice-v2.sha256
lattice-v2.tex
lattice.md
linear-v1.sha256
linear-v1.tex
links-v1.sha256
links-v1.tex
lower-ideas.md
lower-v1.sha256
lower-v1.tex
outward-check.md
outward-v1.inventory
outward-v1.sha256
outward-v1.tex
outward-v2.inventory
outward-v2.sha256
outward-v2.tex
overlap-v1.inventory
overlap-v1.sha256
overlap-v1.tex
overlap.md
powers-v1.sha256
powers-v1.tex
predictions-v1.sha256
predictions-v1.tex
rotations-v1.sha256
rotations-v1.tex
rotations-v2.sha256
rotations-v2.tex
routes.md
scope.md
separating-check.md
separating-v1.inventory
separating-v1.sha256
separating-v1.tex
separating-v2.inventory
separating-v2.sha256
separating-v2.tex
shears-v1.sha256
shears-v1.tex
<head><script>document.documentElement.classList.add('js');</script>  <title>[2612.00567] Equivariant Neural Network-Augmented Polarizable Force Fields for Solvent Simulations: Water as an Example</title>
  <script src="/static/browse/0.3.4/js/cite.js" type="text/javascript"></script><meta name="citation_title" content="Equivariant Neural Network-Augmented Polarizable Force Fields for Solvent Simulations: Water as an Example" /><meta name="citation_author" content="Nair, Anoop Ajaya Kumar" /><me
<head><script>document.documentElement.classList.add('js');</script>  <title>[2612.02354] AutoCon: A Multi-Agent System for Autonomous Clinical Model Post-Training</title>
  <script src="/static/browse/0.3.4/js/cite.js" type="text/javascript"></script><meta name="citation_title" content="AutoCon: A Multi-Agent System for Autonomous Clinical Model Post-Training" /><meta name="citation_author" content="Choube, Akshat" /><meta name="citation_author" content="Renani, Mohsen Sharifi" /><meta name="ci
fpp-land-1025072.log
fpp-land-117650.log
fpp-land-1177219.log
fpp-land-1352409.log
fpp-land-1461551.log
fpp-land-1687170.log
fpp-land-1768305.log
fpp-land-1811084.log
fpp-land-2278732.log
fpp-land-2536144.log
fpp-land-2702937.log
fpp-land-2794346.log
fpp-land-2869230.log
fpp-land-303412.log
fpp-land-35140.log
fpp-land-352672.log
fpp-land-3672145.log
fpp-land-3739369.log
fpp-land-3785107.log
fpp-land-3872390.log
fpp-land-3962136.log
fpp-land-407214.log
fpp-land-4075936.log
fpp-land-439042.log
fpp-land-593253.log
fpp-land-794464.log
fpp-land-fa-1025072.log
fpp-land-fa-117650.log
fpp-land-fa-1177219.log
fpp-land-fa-1352409.log
fpp-land-fa-1461551.log
fpp-land-fa-1687170.log
fpp-land-fa-1768305.log
fpp-land-fa-1811084.log
fpp-land-fa-2278732.log
fpp-land-fa-2536144.log
fpp-land-fa-2702937.log
fpp-land-fa-2794346.log
fpp-land-fa-2869230.log
fpp-land-fa-303412.log
fpp-land-fa-35140.log
fpp-land-fa-352672.log
fpp-land-fa
… [841 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:34:59</summary>

````text
<current_time_reminder>It is 2026-12-13 00:34:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:35:02*

````text
exec
text(String(load("curvsearch")).slice(6600,9050))
await eval(load("lit"))("curvarxiv",["Strict convexity of planar first-passage shapes for absolutely continuous laws", "Geodesics and the limit shape in planar first-passage percolation","regularity first-passage norm Gamma exponential shape"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

hors: Jnaneshwar Baslingker, Daniel Spivak, Bálint Virág
Date: Wed Nov 18 12:24:20 2026

We determine the diagonal shape function of lattice last passage percolation up to dimension-dependent constants and characterize its finiteness by a tail integral. The proof transfers estimates from an entropy-controlled Poisson model whose quadratic penalty makes the curvature dependence explicit. For critical tails of exponent $q$ in dimension $q\geq 2$, the mean passage time has order $n(\log n)^{(q+1)/(2q)}$, proving sharpness of the logarithmic exponent in the lower bound of Ganguly, Ginsburg and Nam.--------------------------------------------------------------------------------
Differentiability of Shape Function for Piecewise Smooth Lagrangians in Poissonian Random Environments (https://arxiv.org/abs/2610.29966)
citeturn78academia15 [wordlim: 200] Published: last month; Title: Differentiability of Shape Function for Piecewise Smooth Lagrangians in Poissonian Random Environments ... Date: Wed Oct 21 16:20:20 2026

We consider a family of models of directed first passage percolation type in continuous multi-dimensional Euclidean space and discrete time with admissible paths constrained to visiting a Poissonian point at each step. ... We show that the part of the boundary of the limit shape that can be called the effective front is also C1, and we describe the complementary part, the footprint.
Title: Differentiability of Shape Function for Piecewise Smooth Lagrangians in Poissonian Random Environments
Authors: Yuri Bakhtin, Benjamin Edidin
Date: Wed Oct 21 16:20:20 2026

We consider a family of models of directed first passage percolation type in continuous multi-dimensional Euclidean space and discrete time with admissible paths constrained to visiting a Poissonian point at each step. We show that even if the Lagrangian defining the cost or energy of a step is allowed to have gradient discontinuities, the resulting shape function, or effective Lagrangian, belongs to the class C1 and provide a formula for its gradient. We also study the limit shapes for the associated growth model. We show that the part of the boundary of the limit shape that can be called the effective front is also C1, and we describe the complementary part, the footprint. We include a study of several concrete examples and several simulations.--------------------------------------------------------------------------------
Strict convexity o
Percolation since Saint-Flour (https://aixiv.openai.com/1207.0373/snippet-39-45 ; rewritten summary of https://arxiv.org/abs/1207.0373)
The number of geodesics in planar first-passage percolation grows sublinearly (https://aixiv.openai.com/2208.11576/extended-abstract ; rewritten summary of https://arxiv.org/abs/2208.11576)
Infinite geodesics, asymptotic directions, and Busemann functions in first-passage percolation (https://aixiv.openai.com/1804.05720/extended-abstract ; rewritten summary of ht
… [4754 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:35:04</summary>

````text
<current_time_reminder>It is 2026-12-13 00:35:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:35:07*

````text
exec
text(String(load("curvsearch")).slice(9040,10810))
let x=await tools.web__run({open:[{ref_id:"https://github.com/openai/math/tree/main/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026"}],response_length:"short"});text(String(x).slice(-2500))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

onvexity of planar first-passage shapes for absolutely continuous laws (https://hexagonmath.org/pdf/2612.00567v1#page=1)
citeturn78search16 [wordlim: 200] Published: 6 days ago; Crawled: 6 days ago; We extend the strict-convexity argument for planar first-passage percolation with exponential weights to every absolutely continuous nonnegative edge-weight law with a finite exponential moment. ... **Keywords:** first-passage percolation, limit shape, strict convexity, quantile perturbation. ... OpenAI’s September 2026 manuscript proves strict convexity for exponential weights and, by a separate argument, differentiability for all Gamma laws [1].
# Strict convexity of planar first-passage shapes for absolutely continuous laws

Joseph M. Shunia*

December 6, 2026

## Abstract

We extend the strict-convexity argument for planar first-passage percolation with exponential weights to every absolutely continuous nonnegative edge-weight law with a finite exponential moment. A bounded density tilt, coupled through quantiles, lowers weights by a linear amount on a set of arbitrarily high probability and has quadratic relative entropy. Path counting makes the resulting savings uniform over all sufficiently long paths in a finite region. This replaces the exponential scaling in the positive-defect bound of OpenAI’s September 2026 road construction. We verify the general-law inputs and uniformities needed by its geometric contraction. The conclusion excludes flat boundary segments without a smoothness or positivity assumption on the density.

**2020 Mathematics Subject Classification:** 60K35 (primary), 60D05, 52A10 (secondary).

**Keywords:** first-passage percolation, limit shape, strict convexity, quantile perturbation.
------------------------------
Internal Error ()
citeturn81view0 [wordlim: 200] Source: open({"ref_id":"https://github.com/openai/math/tree/main/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026","lineno":null}); 
URL https://github.com/openai/math/tree/main/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026 is not accessible via this tool.
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:35:09</summary>

````text
<current_time_reminder>It is 2026-12-13 00:35:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:35:12*

````text
exec
store("strictdir","preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026")
await eval(load("ep"))(`curl -LsS --max-time 10 'https://api.github.com/repos/openai/math/contents/${load("strictdir")}' | head -c 1700`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

[
  {
    "name": "README.md",
    "path": "preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026/README.md",
    "sha": "7a6e38cc4e4f71a591fbeb9bfb59a4d24fcb7095",
    "size": 808,
    "url": "https://api.github.com/repos/openai/math/contents/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026/README.md?ref=main",
    "html_url": "https://github.com/openai/math/blob/main/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026/README.md",
    "git_url": "https://api.github.com/repos/openai/math/git/blobs/7a6e38cc4e4f71a591fbeb9bfb59a4d24fcb7095",
    "download_url": "https://raw.githubusercontent.com/openai/math/main/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026/README.md",
    "type": "file",
    "_links": {
      "self": "https://api.github.com/repos/openai/math/contents/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026/README.md?ref=main",
      "git": "https://api.github.com/repos/openai/math/git/blobs/7a6e38cc4e4f71a591fbeb9bfb59a4d24fcb7095",
      "html": "https://github.com/openai/math/blob/main/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026/README.md"
    }
  },
  {
    "name": "build",
    "path": "preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026/build",
    "sha": "b96d38a0409626e1d8da90c64c
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:35:13</summary>

````text
<current_time_reminder>It is 2026-12-13 00:35:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:35:17*

````text
exec
await eval(load("ep"))(`curl -LsS --max-time 10 'https://api.github.com/repos/openai/math/contents/${load("strictdir")}' | grep -E '"name":|download_url' ; curl -LsS --max-time 10 'https://api.github.com/repos/openai/math/contents/${load("strictdir")}/build' | grep -E '"name":|download_url' | head -6`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:

    "name": "README.md",
    "download_url": "https://raw.githubusercontent.com/openai/math/main/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026/README.md",
    "name": "build",
    "download_url": null,
    "name": "main.pdf",
    "download_url": "https://raw.githubusercontent.com/openai/math/main/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026/main.pdf",
    "name": "main.tex",
    "download_url": "https://raw.githubusercontent.com/openai/math/main/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026/build/main.tex",
    "name": "references.bib",
    "download_url": "https://raw.githubusercontent.com/openai/math/main/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026/build/references.bib",
    "name": "sections",
    "download_url": null,

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:35:17</summary>

````text
<current_time_reminder>It is 2026-12-13 00:35:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:35:22*

````text
exec
store("stricturl",`https://raw.githubusercontent.com/openai/math/main/${load('strictdir')}/main.pdf`)
let a=await tools.web__run({find:[{ref_id:load("stricturl"),pattern:"strict convexity"}],response_length:"short"}); text(String(a).slice(0,1000));store("strictweb",a)
await eval(load('ep'))(`mkdir -p checks/references; curl -LsS --max-time 20 '${load("stricturl")}' -o checks/references/strict.pdf && pdftotext -layout checks/references/strict.pdf checks/references/strict.txt && grep -nEi 'defect|contraction|road|strict convexity|quantitative' checks/references/strict.txt | head -55`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.1 seconds
Output:

Internal Error ()
citeturn82view0 [wordlim: 200] Source: find({"ref_id":"https://raw.githubusercontent.com/openai/math/main/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026/main.pdf","pattern":"strict convexity"}); 
URL https://raw.githubusercontent.com/openai/math/main/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026/main.pdf is not accessible via this tool.
1:Strict convexity and differentiability of the planar exponential
11:resolves the strict convexity and differentiability conjectures for the planar exponential model.
38:II   Strict convexity for exponential weights                   28
42:9 Calibration and local roads                                   29
44:10 Local gauges for nearly calibrated roads                     35
54:15 Improving a road while preserving locality                   78
98:    Strict convexity and differentiability exclude different features of a convex boundary: a flat face
100:at a point (Figure 1). Theorem 1.2 does not assume strict convexity. The proof of strict convexity
123:for strict convexity in the standard lattice model, involving asymptotic straightness and mean-zero
141:infinitely many extreme points, making the quantitative midpoint estimate of Dembin, Elboim, and
170:functional and with |B(x, y)| ≤ T (x, y). Thus a path from x to y has nonnegative defect τ (P ) −
171:B(x, y). Part II considers local random paths, called roads, tracking two directions near the ends
173:defect per period. A local perturbation gives b(n) ≥ c0 > 0. The main construction gives a fixed
178:generally nonlocal cocycle; interpolation controls every possible attachment in a bounded road in-
183:supply the quantitative metric input.
186:for the mean clipped cost of a local crossing. Comparing this crossing with the current road,
189:traverses an independently built spare road across each accepted cluster, with forward connections
191:first-moment estimates control the added cost. This reduces the full expected excess per road
194:     The two arguments use different endpoint corrections. In Part I, the deterministic defect τ (P )−
195:f (∆P ) can be negative. In Part II, the cocycle defect is nonnegative on every forward subpath.
288:   The defect of a path is its cost minus the value of a supporting functional on its displacement.
302:is unlikely to have defect below −εs when its length is much larger than s. The proof amplifies any
303:positive probability of such a crossing into an infinite concatenation whose defect decreases linearly,
451:   We now combine these ingredients. The relevant defect is measured against one of the extremal
452:supports fσ . Its one-sided contact with µ allows successive crossings to be connected with defect as
563:Prepend a vertical path from the lattice origin to the initial trial’s starting vertex; its defect 
… [2767 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:35:24</summary>

````text
<current_time_reminder>It is 2026-12-13 00:35:24 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:35:45</summary>

**Testing flat-covariance geometry**

**Deriving Busemann flux bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:36:10</summary>

**Exploring cocycle derivatives**

**Examining stationary correctors**

**Constructing stationary diversion fields**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:36:24</summary>

**Controlling boundary sensitivity**

**Bounding geodesic switch rates**

**Averaging vertical flux**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:36:37</summary>

**Deriving the toy recursion**

</details>

#### Astra — 2026-12-13 00:36:40 UTC

The collision review found no new gap so far. The main limitation for lattice FPP is still the curvature assumption. I’ll try to remove the upper Taylor bound on the time constant. A lower quadratic support bound alone would apply at directions where a disk enclosing the limit shape touches it.

*Tool call — 2026-12-13 00:37:02*

````text
exec
await eval(load("epfile"))('checks/overlap-check.md',String.raw`# Conditional collision draft, own first review
Frozen v1 inventory and SHA in checks/overlap-v1.*. No independent review or external distribution. This proof assumes the outputs of the two AB scalar drafts, including the fixed-probability favorable crossing at every length.

* The ordinary chain cost bound and variance comparison use AB 2.2, 2.3. Uniform admissibility after first hits follows from two applications of AB 2.2, first to start-to-current positions (or ending from current point towards terminal) and then successive chord. Requires endpoint slope o(1). Uniform unit-step tubes and cell errors even for large positions below 1/3 physical slope use actual Euclidean centering. Deterministic upper cost on a third handles beyond. Polynomial bound in Z_K gives uniform integrability at fixed K, sufficient to remove finite truncations.
* Disjoint cheap substrip events retain the upper density in all boundaries. Uniform connection from any inner pair uses quarters when S≥4. Middle low event at large coefficient transferred via whole-chain approximation, which holds in probability at fixed S. Choose the coefficient before the final corridor width. For the weighted Doob test the middle event uses fixed width independent of H via many independent small trials. Thus no error constant grows with H.
* Terminal tails by doubling from right until first failure counted from largest, drift 2^-1/3<1. Independent Z_b cover only fixed spatial windows at dyadic cuts, so no independence for chosen endpoints assumed. The midpoint kinetic excess calculation has coefficient 2^-1/3<4/5. Absorption of unknown x0 from visit via tube estimate is valid even for overhangs inside the step. The extraneous drift factor (4/5)^(m/2) S^(1/20) tends to zero.
* Enlarged restriction radius C_D(S²+B²) buys all possible original optimum certificates with margins from sides. Equality of costs on full interval suffices to make a restricted minimum between inner endpoints an ordinary one. On full interval length equality, metric lengths agree everywhere along this path in both metrics. If B dominates S^4, the four cost tails at inner endpoints in fixed windows suffice. All certificate bounds uniform by translation. No-good probability via terminal tails and union over polynomially many labels, then Cauchy with moment. 
* Conditional comparison first fixes exterior incl future. Positive old conditional chance for A implies new hit with probability at least p_D independently of the fresh mark. Given exterior, first inside and mark, conditional chance of the local certificate is e depending only on those inside data. Thus bound by e times exterior hit probability over p_D, conditional independence after integrating future exterior. Fresh mark appears in e, not b. Count C S²(1+R)² V by nested sigma fields and Jensen. Dyadic summation order legitimate via UI. 
* The Efron-Stein comparison uses independent identical future after two present fillings. The reverse variance test uses the previous exit probabilities and cheap middle third. First/last connectors unaffected even at boundaries thanks to upper collar, all positions are endpoints of the same original full step. If path does not visit H, path length unchanged by modification. E[YZ] centered because Z is Doob test with conditionally centered independent middle crossings. P+=predictable shifted sum by endpoints. Distinguish entrance (conditional on current) vs predictable one carefully.
* Further combined dependency checks and PDF rendering remain.`
,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:37:02</summary>

````text
<current_time_reminder>It is 2026-12-13 00:37:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:37:22</summary>

**Developing uniform tilt estimates**

**Balancing g via secants**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:37:38</summary>

**Checking contact estimates**

**Deriving secant angle bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:37:51</summary>

**Defining q(s) slope bounds**

**Defining Monge envelope bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:38:10</summary>

**Deriving the exact inequality**

**Discretizing asymmetric slope scales**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:38:23</summary>

**Choosing p_+ margin**

**Formalizing symmetric balancing**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:38:39</summary>

**Choosing a zero-mean tilt**

**Testing point-to-point bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:38:53</summary>

**Comparing parallel path costs**

**Designing two-front exploration**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:39:09</summary>

**Testing offset switching**

**Analyzing quadratic form U**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:39:25</summary>

**Derive Dijkstra shift algebra**

**Checking alternating shift recurrence**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:39:38</summary>

**Exploring shifted terminal penalties**

**Checking reverse Monge inequality**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:40:02</summary>

**Bounding shifted-target gap**

**Designing conditional shift**

**Choosing winner-based shift**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:40:18</summary>

**Integrating c,z comparisons**

**Centering expected convex cost**

**Following endpoint competition**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:40:32</summary>

**Refining a barrier coupling**

**Defining tapered q(n)**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:40:49</summary>

**Refining maximizer control**

**Testing time-scaling separation**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:41:04</summary>

**Analyzing local μ support**

**Focusing on Legendre recovery**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:41:22</summary>

**Refining the penalty window**

**Establishing tilted-deficit controls**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:41:37</summary>

**Checking the boundary case**

**Constructing the half-line target**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:41:56</summary>

**Defining sliding boundary suffix**

**Reexplaining flat-plateau stationarity**

**Extracting q-envelope estimates**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:42:11</summary>

**Checking flat-sector rigidity**

**Testing kernel variance**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:42:25</summary>

**Deriving terminal coupling**

**Deriving covariance identity**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:42:41</summary>

**Proving joint-law invariance**

**Deriving covariance transport**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:43:02</summary>

**Choosing a Lipschitz approximation**

**Analyzing convex payoff perturbations**

**Checking payoff-difference monotonicity**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:43:10</summary>

**Using stationarity identities**

</details>

#### Astra — 2026-12-13 00:43:13 UTC

I found a potentially stronger use of the two-source argument. By adding smooth costs at both ends of a path, I can test whether the two endpoint slopes balance. If the balance holds for every pair of costs, it would force an oversized fluctuation limit to be deterministic. I’ll check the discrete shift calculation before using that conclusion.

<details><summary>Reasoning summary — 2026-12-13 00:43:35</summary>

**Comparing shifted minima**

**Analyzing block-shift setup**

**Simplifying shifted-field setup**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:43:50</summary>

**Defining two-source costs**

</details>

*Tool call — 2026-12-13 00:43:50*

````text
exec
await eval(load("ep"))("sed -n '227,407p' lattice.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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
Take from each source minimizing prefixes to its strict witnesses at both contacts, and take minimizing terminal paths from~$p,q$ in~\eqref{V}. The two families of prefixes are disjoint by strict types. On a prefix to a witness at~$p$, one has~$D(x)\le D(p)+2h-d(p,x)$. On a tail from~$q$ one has~$D(x)\ge D(q)+d(q,x)-h$, by testing~$U$ at~$x$. Thus a prefix and a tail for distinct contacts cannot intersect if~\eqref{planbd} fails. For the same contact all such intersections are inside its closed~$d$-ball of radius~$2h$.

If~\eqref{planbd} fails, the two closed balls of radius~$2h$ in~$d$ are disjoint connected vertex sets, and a prefix or tail for one contact misses the other ball by these same bounds and~$|D(x)-D(y)|\le d(x,y)$. Truncate the prefixes at first entry into their respective balls. Truncate the tails in reverse order in the same way. To include a source or a terminal vertex even if it is in its ball, first attach a separate exterior edge at each source going left, and extend the two tails to the right, joining their ends on a distant vertical line. Exterior edges are disjoint from the strip except at attachment, and coincident terminal extensions may be shared. There are now three disjoint connected sets outside the two balls, namely the two families of truncated prefixes with their extensions and 
… [14974 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:43:50</summary>

````text
<current_time_reminder>It is 2026-12-13 00:43:50 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:44:12</summary>

**Constructing translated source sets**

**Restricting initial starts**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:44:30</summary>

**Defining finite truncation**

**Testing central cone support**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:44:48</summary>

**Checking starting-cost truncation**

**Proving endpoint compactness**

**Checking point-kernel tightness**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:45:08</summary>

**Refining localized approximation**

**Testing tilted strip orientation**

**Comparing translated costs**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:45:16</summary>

**Defining tilted deficit q(s)**

</details>

*Tool call — 2026-12-13 00:45:49*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`2026-12-13 after overlap. AIM lattice under sole quadratic lower supporting inequality μ(z)−ζ·z≥c|z| angle(z,t0)^2, (W), gap. This would give unconditional n^1/3 at supporting disk contacts for many lattice laws incl iid exponential.
KEY NEW IDENTITY. Use spatial competition Dijkstra shift for inf over starts a, targets b of G(a)+d((0,a),(n,b))+F(b). Move all type A starts by ±1, same for their associated endpoints along winning path, type B unchanged. Need groups ordered on left: set G=min(G1,G2+c) with strictly increasing G1−G2, offers of each group at every vertex, F common. Compare with same min in new field: new true min ≤ old plus move derivative of G_l+F on winner of type A plus integrated contact expense O(1). Start/terminal energy O(Q) smooth varying on w scale, average c over Q times small δ. Hence E[1_typeA (G' + F')]≈0 error O(w/Q²) in normalized derivative for shifts ±. Can implement selection test h(X)=G'(X) by smooth penalty split (G1−G2 linear with small slope times x, integrate c cuts) or same test via interpolation. Also trivial total translation identity. Mirror using terminal sources get same for F'(Y). Thus E(G'(X)+F'(Y))²=0 at limit w≪Q²! Sharp deterministic balance of momenta at every optimizer with smooth external profiles. At every center shifting both penalties derivative zero a.s., variational costs invariant under translations → deterministic by tube decoupling. Avoid measurability of derivatives by integrating variational envelopes. Need precise test via adjustable separation perturbation preserving ties.
J extension to smooth f,g profiles: ordered origin intervals in strip can join by external left lines. A,B origins where G1−G2 increasing threshold deterministic. Infinite offers G(x)=ζ2 x+Q g(x/w) and F(y)=−ζ2 y+Q f((y−t0n)/w), g,f linearly growing; to use Dijkstra exhaust finite interval origins first. Need physical slope |G',F'|≤μ(e2)−δ, and outside core window n^{1−α} deviations from central linear tilt penalize (can be convex), so any near-optimal path through regular p has global direction t0+O(n^−α') from combined cheap route and shape + lower support; dyadic angular propagation near each p via both-side route straightening as outward.tex, not terminal slope. For initial erasure if one strict prefix starts inside erasure region and cannot stop early, p near initial face. vcoerc + regular above 2R forces all start points of witness prefixes within C R of p. Thus deterministic G1−G2 threshold i(c) within C R. After fresh fill, at i(c)±C' R minimize incoming offers from corresponding side; opposite type impossible via vertical lower and gap to Lipschitz constant. Can guarantee vertical lower outside old region via old regularity and fresh bypass. Thus two strict witnesses near p. Domains finite allow threshold too close boundary by counting centers near domain ends directly (c-band). Terminal count by vcoerc as in lattice, no cost if f,g nonlinear. Coarse J(h) poly n ok, then iteration. 
Ideas for removing upper curvature and q family: normalized width w≤W=√nQ by symmetric convex f_t(v)=[g(t+v)+g(t−v)−2g(t)]/2=Q/n at u=w/n, choose p=(g(t+u)−g(t−u))/(2u). Adjusted shape has f(0)=0, f±1=1, f≥|x| outside. For |t−t0|≤C√(Q/n), w≤C W by convexity lower at t0. q records of sup of ψ1(T−μ) with penalty n(t−t0)^2. Earlier s control for |v|≤M w/n, but terminal slopes for coercion if tilted to p may not point t0 globally (facet adjacent to near corner). Use extended contact with curved confining profiles and local angular as above. Need lower shape tails for far chords either via similar negative deficits tracked in q, or by restricted compact competition until first failure. Issue: if w≪W, translation invariance via derivative test gives only o(Q) over w, need o(Q) over W by mixing or repeated multiscale penalties. Also if w≈Q lipschitz penalty cannot be taken arbitrarily large physical; point approximates via local slope bound |subgradient|<μ(e2) for directions near t0 (derive local ending via chord at CQ, angular + shape at that scale). 
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:45:49</summary>

````text
<current_time_reminder>It is 2026-12-13 00:45:49 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:46:10</summary>

**Constructing exact smooth split**

**Bounding smoothing differences**

**Estimating random slope effects**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:46:28</summary>

**Controlling V_r across scales**

**Testing slope-window control**

**Analyzing Monge crossings**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:46:46</summary>

**Testing U₍r,L₎ convexity**

**Bounding Hᵣ against Uᵣ**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:47:00</summary>

**Testing shifted optimizers**

**Testing narrower smoothing**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:47:21</summary>

**Exploring translated U_0 values**

**Formalizing dyadic comparison**

**Bounding displacement with endpoint tilts**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:47:34</summary>

**Locating diagonal-pair p level**

**Exploring the p-range**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:47:52</summary>

**Exploring parallel derivative bound**

**Developing spatial contact estimate**

**Checking center-bound divergence**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:48:02</summary>

**Selecting p via compactness**

</details>

*Tool call — 2026-12-13 00:48:14*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`Ideas on smoothing and p. For fixed Q≫√W, W=√nQ, regularize point kernel A(x,y)=d−ζ as U_{p,r}(z)=min_{x,y} A−p(y−x)+Q/r²((x−z)²+(y−z)²). W≥r≥Q. For each fixed p contact derivative yields control of center m=(x+y)/2−z, as m/r is sum of normalized endpoint gradients for same translation. Thus U nearly invariant over center shifts r with cost Q times (r/Q²)^c. If V_r=sup_p U_{p,r}, maximizing p ensures mixture of optimizing pairs with E_π(y−x)=0. Can take comonotone (Monge), hence E_π(x−y)²≤E_π(x+y−2z)². Thus V_r variation along scales r to 2r controlled by center bounds at random p, dyadic sum finite. V_Q approximates A(0,0) via local regularity. At W, translation invariance along W+ mixing leads deterministic V_W and point T. Main issue p random could lie far outside range O(Q/r). Large |p| allowable up to constant physical slope, but union at resolution Q/r multiplying r/Q leads poor bound at r closer to W. Restricting |p|≤LQ/r via pressure floor on A controls displacement O(r/L) if maximizer at boundary (no crossing). However changing cap during dyadic progression costs LQ/r times O(r/L)=O(Q), not small. Need new argument to extend. Smooth penalties need compact domains ±C r around chosen endpoints at each r or linear extensions to keep all directions controlled via coarse t0 angles at n. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:48:14</summary>

````text
<current_time_reminder>It is 2026-12-13 00:48:14 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 00:48:18 UTC

The slope calculation now gives a useful test for fixed endpoint penalties. The difficult case is a penalty chosen after observing the environment to make the two endpoints line up. I’m looking for a way to control that choice without a union bound over all possible slopes.

<details><summary>Reasoning summary — 2026-12-13 00:48:41</summary>

**Testing a centered partition**

**Checking symmetric confinement**

**Bounding broad-slope tails**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:48:57</summary>

**Deriving tube confinement**

**Refining the bootstrap bound**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:49:11</summary>

**Testing substep scaling**

**Refining small-scale control**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:49:27</summary>

**Defining the deterministic scale**

**Analyzing angular regularity**

**Bounding subpath slope deviations**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:49:47</summary>

**Examining slope oscillation control**

**Estimating facet counts**

**Estimating facet growth**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:50:03</summary>

**Setting up multiscale triangle**

**Exploring local error cancellation**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:50:11</summary>

**Testing the support-bound estimate**

</details>

*Tool call — 2026-12-13 00:50:31*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`NEW SOLUTION to p issue. Use q(s,t)=ψ1 point error vs μ tracked at all slopes with penalty ε s(t−t0)². Take record A n^β+ε nD²=Q≫n^1/3 (if theorem at β=1/3 fails). Work on small FIXED sublength L=η n with Q_L=η^β Q, so |t−t0|≤√(Q/(εn))=o_η(√(Q_L/L)), choose ε tiny absolute then η sufficiently small in terms of it. Natural transverse width w=L u via symmetric excess \bar g_t(u)=Q_L/L. Convexity at t0 gives w≤C W_L=C√(LQ_L) independent ε. p_mid from secants. For slopes t±R u, q(L,t±R u)≤C(1+ε R²) Q_L. Take R fixed large before ε. Thus at both sides shifted by w, deterministic chord excess Q_L relative p_mid. Monge in strip implies coercive linear lower for arbitrary endpoint y via telescoping start shifts of length R w, summing local cost differences (slope differences at ±R w vs central). Need positive drift vs typical errors, choose R large, ε tiny. Tails via spatial variance derivative? If differences dependent across many shifts, need summable lower-tail for all far cell endpoints, or alternative BK. Need think.
At w natural, p-adaptive range O(Q_L/w) by point q at t±cu and uniform lower near endpoints). Goal spatial stationarity of regularized kernel via gradient-balance in w window ⇒ deterministic via mixing (tube width w). Need pin constant by BK pressure and zero μ-error via all directions composition, avoid Lipschitz steep outer shape. Then contradict q large by fixed subdivision k=1/η on original n.
Angular ingredient: contact and strip comparison require all routes with endpoints at slope near t0±n^{-a} locally straight at radii r≫1. With only lower supporting quadratic, neighboring subgradients can vary arbitrarily slowly ⇒ unclear. Under g at t0 upper O(|u|^{1+δ}) (no Taylor), get subgradient diff O(|u|^δ), so angles at r from R=r²⁻η (tests error R^.55), by triangle defect ≤C R^.55/r and parent angle^δ. Iterating gives e^(−(log r)^α) bound α small. Then tilt cost choose l=exp(C(log h)^{1/α}), J(h) growth similar allowed by erasure exp(−h^c), likelihood failure exp(−h^c) etc. Strip approximation only needs uniform angular →0 w.h.p. At C^{1,1} upper no expansion needed ordinary power. Can treat lower quadratic relative both extreme subgradients at corner and one-sided C^{1,δ} similarly. Further aim no upper by controlling entropy of tilt near any route.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:50:31</summary>

````text
<current_time_reminder>It is 2026-12-13 00:50:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:50:53</summary>

**Determining remaining context**

**Deriving Monge shift bounds**

**Analyzing low-cost branch events**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:51:07</summary>

**Checking flat-deficit bounds**

**Defining the cost envelope**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:51:24</summary>

**Tracking flat deficits**

**Testing kernel-difference control**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:51:40</summary>

**Checking shifted-radius bounds**

**Bootstrapping tube quantiles**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:51:56</summary>

**Deriving Monge coercive bounds**

**Building disjoint cylinder bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:52:12</summary>

**Placing corridor barriers**

**Refining barrier decomposition**

**Defining local calibrations**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:52:26</summary>

**Developing barrier-event bounds**

**Establishing lower-tail control**

</details>

*Tool call — 2026-12-13 00:52:34*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`Idea q also tracks tube quantile or tail at radius M w(s,t,Q), w inverse symmetric excess. For shift t' within R w/s, w(s,t',Q')≤C_R w by comparison of integrated curvature triangular kernels (since Q'≤C_RQ). Hence local chord costs have spatial mixing if prior tube. Coercive lower to arbitrary far y via Monge on strip: telescoping start shifts Δ=R w, A(x,y)≥A(x+Δ,y)+A(x,x+Δ)−A(x+Δ,x+Δ) with positions centered on t. Deterministic difference ≥R Q, random errors O(Q) via small ε and earlier η. Need spatial average of errors controlled. Integrable tube tail would give polynomially many moments of spatial sum via truncation growing with number of terms, loses exponent at each induction. Alternate: use restricted barrier paths (near-optimal t) as short residual, lower on remote crossing by shifted endpoint costs in each intervening corridor by swapping paths. Must address ordering of visits on barriers. For disjoint occurrence or independent tests, use original path crossing segments with restricted subactions and local telescoping. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:52:34</summary>

````text
<current_time_reminder>It is 2026-12-13 00:52:34 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:52:56</summary>

**Refining the q(t) bound**

**Checking endpoint tilt coverage**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:53:18</summary>

**Defining symmetric deficit Z**

**Setting up first crossings**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:53:27</summary>

**Refining the tail bound**

**Deriving additive tail bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:53:41</summary>

**Testing penalty scaling**

**Adapting fluctuation scale**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:53:54</summary>

**Choosing normalized target Q**

</details>

*Tool call — 2026-12-13 00:54:05*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`PROMISING SOLUTION TO Q-RECORD AND TAIL. Use scale Q(n,t,A)=A^{4/3}n^{1/3}+A√(n|t−t0|). Since W=max(√(nQ), n|D|) width by curvature at t0, √W≲Q/A. Stable q under all local shifts |v|n≲W with constant independent A and only grows like √shift (so for far v≥KW/n absorb ε v² n). Track tail P(|T(n,t)−μ|>Q(n,t,A x))≤exp(−x), x≥1. Study divergent records A with equality at some t,x. x→∞ can be ruled out via fixed large k subdivision (prior at x multiplied to Cx). Since Q(n,t,A x) superlinear in x, one large step possible but shorter step scale gains k^{1/3}, if far offset y ≈W jumps in one interval, deterministic shape penalty ≳k y²/n unless t in flat regime |t−t0|=D large, but any v_i≫D then sum of shape defects ≥c s∑_{large} v_i²−? when t lies near steep side; use convexity via matching signs. Need coefficients. For x bounded, η fixed no issue. w=L u via symmetric excess \bar g_t. q at all other slopes allows point lower/upper for kernel compact windows via monotone/chaining. Desired tube and pressure via point lower/upper **no additional q** for arbitrary slopes. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:54:05</summary>

````text
<current_time_reminder>It is 2026-12-13 00:54:05 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:54:24</summary>

**Analyzing distant-slope pressure bounds**

**Testing mixed tilted costs**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:54:43</summary>

**Preparing space-time partition**

**Exploring quantile-record scaling**

**Handling large-step convexity**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:54:58</summary>

**Deriving the cell lemma**

**Extending the lower bound**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:55:18</summary>

**Subdividing via time coordinate**

**Establishing scale envelope**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:55:35</summary>

**Deriving normalized-shape coercivity**

**Bounding oscillation penalties**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:55:42</summary>

**Checking large-w bounds**

</details>

*Tool call — 2026-12-13 00:56:06*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`SOLUTIONS. Choose divergent regular records n,A so q(s)≤A s≤n, ≤C (s/n)^b A s>n with b in (1/8,1/2), via elementary upper q≤C n^1/8 log^C. Thus q bounds at 3n and all M n with sublinear growth in M at fixed t, no pressure needed if deterministic translation-invariant convex kernel by Monge. W=max(√(nQ),nD), w=nu≤C W with symmetric excess =Q/n, secant p. Normalize spacetime z=(x_1/n,(x_2−t x_1)/w), normalized shape f(v)=n/Q·(g(t+u v)−g(t)−p u v), f(±1)=1, |f|≤1 inside and f≥|v| outside. For all z endpoints in bounded sets, lower T by extending at both ends by small fixed lengths δ n along t, using point q at extended displacement, uniform short connector via dyadic scales with widths w2^−j => costs ≤C Q2^−j/3 and log summable, no knowledge of shape outside center needed. Growth q at transverse shifts R w ≤C(1+√R)Q, beats linear f, yields tube and tails for all remote endpoints. Thus tube radius O(w) immediately. Exponential bound Q(n,t,A x) vs e^-x. To rule x→∞ at record, for negative tail chop path 0→(n,nt) at first exit of spacetime square 1/k, k large fixed. Each piece time≤1/k, transverse≤1/k, backward allowed. Cover labels fine δ'/k mesh rectangles. Uniform lower costs via extension along t by δ/k at both ends for small backward or forward pieces. True subgradient at t gives nonnegative kinetic. If vertical step |Δy|=1/k but small forward Δx<.3/k, secant p gives positive kinetic ≳1/k in Q units. Large backward time raw cost nonnegative beats centered (w≪n). Thus summed deterministic ≥0 for O(k) pieces, ≳#pieces/k for many by secant on all pieces. Random cost errors have tails at size C Q k^−1/3 (v/x) or (v/x)^{4/3} for v≥1, more carefully shortest steps k^-1/3, since all y increments ≤1/k. BK disjoint witnesses + permutation fixed paths union gives exp(−c x k^{1/4}) for O(k) pieces: tail variable exponent 3/4, concavity sum. For many pieces require ≥x (#pieces)^{3/4} k^-1/2 which does not beat path count exp(C #pieces) if #pieces≫x^4; avoid via first **coarse return** inside tube compact R w, along any repeated label loops? Or use fixed directional cone via all vertices high-prob exp(−c n^σ) to ensure backward >δ/k excluded; vertical variation still unbounded unless shape lower on sequences. Need handle many via stopping after Ck pieces and controlling remaining tail via single lower over long interval and bounded endpoint position (tube). 
Problem t→t0 polynomial for contacts if q normal n^1/2√D and known classical bias O(√n log n) only. Need aperture adjust/angular envelope, or contact localization via shape angular gap of unknown t→t0.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:56:07</summary>

````text
<current_time_reminder>It is 2026-12-13 00:56:07 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:56:25</summary>

**Refining fixed-strip decomposition**

**Choosing angular weight Q**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:56:40</summary>

**Checking the tail-ratio bounds**

**Constructing localized endpoint paths**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:56:54</summary>

**Developing lattice W bounds**

**Testing quadratic smoothing**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:57:08</summary>

**Checking small-scale bounds**

**Testing point-kernel monotonicity**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:57:24</summary>

**Showing U(c)=0**

**Ensuring smoothed-kernel Monge**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:57:36</summary>

**Defining coercive smooth penalties**

</details>

*Tool call — 2026-12-13 00:58:01*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`SOLVED RECORD. Choose γ=2/3 (any 1/2<γ<1). Q(n,t,A)=A^{4/3}n^{1/3}+A^{(4-2γ)/3} n^{(1+γ)/3}|D|^γ, W=max(√(nQ),n |D|). Then √W/Q≤C/A and at x bounded with Q≤C√n log n, D≤n^{-α} (γ=2/3 → α<1/12), so contact. x→∞ record by Kesten exp tail implies Q=o(n), D=o(1), x=o(√n); high upper via short free chord localized balls error tails incl e^−cn bound. For negative first-exit subdivision earlier idea use cap M k pieces, if reaches cap before endpoint, append single remaining lower via fixed length extensions (only need ≥−C M^γ Q with high prob), skeleton positions ≤M; choose M large first, k large, fixed. For x→∞ and k,M fixed, probabilities sum with BK high exponent. 
SOLVED DETERMINISM. For fixed positive relative duration h, scaled endpoint cost kernel A(x,y) with p_mid centering. Consider regularized inf U(a,b)=min_{x,y} A+φ(x−a)+φ(y−b) for φ(v)=M√(δ²+v²), fixed M large,δ small. No tightness or non-degeneracy needed for raw costs. U upper via point A(0,0)+penalties; lower and localization via free endpoint extension by length n both ends, q(3n), cost error for cell pair i,j ≲(1+|i−j|^γ)Q, deterministic f≥|v| for |v|≥1 dominates. Tube via through z lower extended chords. Lipschitz → tight random function all a,b locally. G1(x)=φ(x−a+ρ), G2=φ(x−a−ρ), c=2ρQ r with r uniform on [−M−1,M+1]. Type A active when normalized derivative φ'(x−a)<r approximately. J(O(1)) shift ± one lattice unit integrated over c, expense divided by Q/w·ρQ=o(1) if ρ→0 slowly, derivative approximations uniform. At almost all a,b, U_limit differentiable, every selected optimizer of perturbed problem has gradients converging to −∇U by supporting inequality and smoothness. Thus E[(G'+F')(M+1−G')]=0. Swap starts and targets gives analogous F' identity. E(G'+F')=0 via stationarity → E(G'+F')²=0 → U_limit depends only on b−a. Independence of translates far apart by cylinder localization then deterministic. Smoothed U is exactly Monge by composition and convex penalty, so function of b−a convex.
SOLVED PRESSURE. For each h, M,δ regularization, long point cost at kh≥ sum of k translated copies of U_h on minimizing path cuts minus 2k M δ. Cuts tight via same tube; all limiting U_h deterministic. Jensen ≥k U_h(0,0)−2kMδ, but mean cost ≤C(kh)^β' by s>n record bound sublinear β'<1, so U_h(0,0)≤2Mδ. For point upper T_n attach two short outer caps from 0 to minimizing endpoints of regularized U_{1−2τ}, first M huge to confine endpoints within cτ w via lower bound, then δ tiny. Cost of caps ≤C τ^{1/3} Q in probability via uniform connectors. Hence T_n ≤ µ + o_P(Q). With UI and E≥μ, T_n−μ=o(Q), contradiction for bounded x. No need Legendre or kernel point agreement! Strip/free approx for t close n^−α via angular subpower under Hölder upper.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:58:01</summary>

````text
<current_time_reminder>It is 2026-12-13 00:58:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:58:10*

````text
exec
let r=await tools.web__run({find:[{ref_id:'https://arxiv.org/pdf/1511.03262',pattern:'Theorem 3.13'},{ref_id:'https://arxiv.org/pdf/1511.03262',pattern:'Theorem 3.10'}],response_length:'short'});store("adh-2",r);text(String(r).slice(0,3500))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

 (https://arxiv.org/pdf/1511.03262)
citeturn83view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 160; Source: find({"ref_id":"https://arxiv.org/pdf/1511.03262","pattern":"Theorem 3.13"}); Total lines: 8357
L2001@P38: Proof of Theorem 3.5. We use Lemma 3.6 on each ∆k:
L2002@P38: Xn
L2003@P38: k=1
L2004@P38: Ent(∆2
L2005@P38: k
L2006@P38: ) ≥
L2007@P38: Xn
L2008@P38: k=1
L2009@P38: E(∆2
L2010@P38: k
L2011@P38: ) log E(∆2
L2012@P38: k
L2013@P38: )
L2014@P38: (E|∆k|)
L2015@P38: 2
L2016@P38: = −(Var f)
L2017@P38: Xn
L2018@P38: k=1
L2019@P38: E(∆2
L2020@P38: k
L2021@P38: )
L2022@P38: Var f
L2023@P38: log (E|∆k|)
L2024@P38: 2
L2025@P38: E(∆2
L2026@P38: k
L2027@P38: )
L2028@P38: .
L2029@P38-39: 39As Var f =
L2030@P39: Pn
L2031@P39: k=1 E(∆2
L2032@P39: k
L2033@P39: ), we can apply Jensen’s inequality with the function x 7→ − log x
L2034@P39: to get the lower bound
L2035@P39: −(Var f) logXn
L2036@P39: k=1
L2037@P39: E(∆2
L2038@P39: k
L2039@P39: )
L2040@P39: Var f
L2041@P39: (E|∆k|)
L2042@P39: 2
L2043@P39: E(∆2
L2044@P39: k
L2045@P39: )
L2046@P39: .
L2047@P39: The above equation is exactly the left-side of (3.2).
L2048@P39: With Falik-Samorodnitsky’s inequality in our hands, we turn back to the proof of
L2049@P39: Theorem 3.4. As mentioned before, we will prove this theorem under the assumption
L2050@P39: that the passage times are uniformly distributed in the interval [0, 1]. This assumption
L2051@P39: allow us to use the fact that this probability measure satisfies a log-Sobolev inequality.
L2052@P39: Precisely, for any n ≥ 1, under uniform measure on [0, 1]n, there exists C > 0 such that
L2053@P39: for any f : [0, 1]n → R that is smooth, one has
L2054@P39: Ent(f
L2055@P39: 2
L2056@P39: ) ≤ CEk∇fk
L2057@P39: 2
L2058@P39: 2
L2059@P39: .
L2060@P39: The above inequality combined with Theorem 3.5 leads to
L2061@P39: Var f log "
L2062@P39: Var f
L2063@P39: Pn
L2064@P39: k=1 (E|∆k|)
L2065@P39: 2
L2066@P39: #
L2067@P39: ≤ C
L2068@P39: Xn
L2069@P39: k=1
L2070@P39: Ek∇∆kk
L2071@P39: 2
L2072@P39: 2 = CEk∇fk
L2073@P39: 2
L2074@P39: 2
L2075@P39: , (3.5)
L2076@P39: where in the last equality we used the fact that ∂i∆k = 0 if i 6= k and Pn
L2077@P39: k=1 E|∂k∆k|
L2078@P39: 2 =
L2079@P39: Ek∇fk
L2464@P44: Theorem 3.9. Let µ ∈ Mp for p ∈ [~pc, 1) and θ ∈ [0, θp). Suppose that Eτ
L2465@P44: 2
L2466@P44: e < ∞. Then
L2467@P44: there exists Cθ > 0 such that for all n,
L2468@P44: Var T(0, nwθ) ≥ Cθ log n . (3.11)
L2469@P44: Fix y > 1 such that
L2470@P44: q = ν([y, ∞)) > 0.
L2471@P44: Assume that there exists ρ > 0 such that given ε > 0 we may find 0 < ζ < 1 and n0 ∈ N
L2472@P44: such that n > n0 and n
L2473@P44: ζ ≤ M ≤ n/2 imply that with probability at least 1 − ε/2,
L2474@P44: (A) every geodesic from 0 to nwθ contains at least ρM edges in the set MBν with
L2475@P44: weights at least equal to y.
L2483@P44: Lemma 3.10. Let C be a closed subset of ∂Bν that does not intersect the flat edge [M
… [548 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:58:12</summary>

````text
<current_time_reminder>It is 2026-12-13 00:58:12 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:58:29</summary>

**Checking k-subdivision growth**

**Checking small-y tail bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:58:42</summary>

**Refining secant lower bounds**

**Bounding remaining costs**

</details>

#### Astra — 2026-12-13 00:58:50 UTC

I found a way around the random-slope issue. I can smooth the two endpoints separately, prove translation invariance for those costs, then connect them back to the original endpoints with short paths. The current argument still uses some regularity above the supporting line. It may allow substantially less than the repository’s Taylor expansion.

<details><summary>Reasoning summary — 2026-12-13 00:59:07</summary>

**Checking C1δ bounds first**

**Testing annulus stacking**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:59:27</summary>

**Examining microscopic shift costs**

**Evaluating low-edge surgery**

**Analyzing multiscale annuli**

</details>

*Tool call — 2026-12-13 00:59:36*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`NEXT angle idea for lattice J without any curvature. Tail d(p,x) increases ≥cℓ on annulus by Kesten; D(x)≥D(p)+d(p,x)−h for minimizing tail; no prescribed direction needed for nearby tube. Cover any rectifiable curve of length Cℓ by O(1/δ) boxes of side δℓ in ball, entropy exp(C/δ), area O(δℓ²). Single-scale thinning ε=h/ℓ yields RN exp(C h²δ), cover count makes optimum exp(C h). Need e^{o(h)} for erasure (if tests failure exp(−cR) via strict comparison and fixed path large deviations). Potential improvement by multiscale approximations exploiting Jones beta-number square summability/entropy. Need choose δ,ℓ annuli counts to beat constant or avoid erasure. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:59:36</summary>

````text
<current_time_reminder>It is 2026-12-13 00:59:36 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:59:55</summary>

**Planning multiscale tilt**

**Exploring annulus scales**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:00:09</summary>

**Preparing compressible annuli**

**Testing L² change-of-measure**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:00:23</summary>

**Comparing likelihood costs**

</details>

*Tool call — 2026-12-13 01:00:32*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`Entropy fix: any Cℓ chord-arc polygon/crossing tail confined to annulus, among widths δ∈[c_ε/h,C_ε/h] some compressible: velocity dyadic square functions imply few large slope deviations at that scale, polygonal quantization entropy ≤ε²/δ (take dyadic jumps L zones, small δ sample errors). Tilt ε_i≈H_i/ℓ on each chosen thin cover width δ_i, H_i≈ε/δ_i ∈[c'_ε h,h], RN energy O(ε H_i). Use K_ε disjoint annuli, each chooses H_i adaptively to good log-width, use minimal subset with total ∈[30h,31h] giving entropy+RN ≤C εh independent ℓ. Radii from C h to C_ε h only! Under useful law ν(m)<p_oriented, vBK strict gap all directions, compactness, choose path segment fraction even if arbitrary. Exponential test failure for coarse shape at fixed relative tolerance via Kesten Gaussian lower + upper block. Thus J(h) target e^{ε h} any ε. Likelihood threshold e^{C εh} fails with prob e^{-c ε h}, erasure J(C_ε h) coefficient undesirably too big. Need fix this. Potential use typical resampling errors in thin tube ≤h, probability e^{-c h²/ℓ} may have c/C_ε≪ε; consider ERASING BAD likelihood by monotone coupling differently.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:00:32</summary>

````text
<current_time_reminder>It is 2026-12-13 01:00:32 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:01:01</summary>

**Testing a distribution-preserving tilt**

**Testing path-local thinning**

**Bounding original probability**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:01:09</summary>

**Work out comparison constants**

</details>

*Tool call — 2026-12-13 01:01:16*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`Likelihood breakthrough idea: if old empirical S=∑α_i f(old weight on eligible)≫b h (f bounded likelihood score for min with fresh), good tilt likelihood impossible. Raise weights instead at rate ρ α_i by max with fresh (score −f). RN on raised field then ≤exp(−ρ b h/2) whp since energy e0 h tiny. Upward changes avoid improvements, so old contacts retained with increased h ≈ h+Cρ h; doesn't close δ vs b≤δ. Need avoid tail entirely by changing **outer shell only** away from chosen tail; good code at finer scales also entropy o(δ h). Maybe multi-scale density cascade: if density concentrated near tail use even narrower tube and/or adjust scale of tilt; worst case all density within path itself area ∼h, choose ℓ≫C_ε h so max contribution path <δ h. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:01:16</summary>

````text
<current_time_reminder>It is 2026-12-13 01:01:16 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:01:43</summary>

**Refining annulus selection**

**Exploring scale recursion**

**Building thinning coupling**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:01:57</summary>

**Bounding the tilted integral**

</details>

*Tool call — 2026-12-13 01:02:34*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`PRIORITY PROVE new theorem under Hölder upper and quadratic lower. No need solve general J yet. Write aperture.tex with:
(W) iid nonnegative P(0)<p_c exp moment. g(t)=μ(1,t), |t0|≤1, ζ=∂g, c v²≤g(t0+v)−g0−ζv≤C |v|^{1+δ} for |v|≤r. gap g0>m(1+|t0|). Goal P(|T−μ|>C[n^{1/3}x^{4/3}+n^{5/9}|D|^{2/3} x^{8/9}])≤e^−x x≥1. Can upgrade at t0 to ψ1 and 3/2 tails at end via k variable. Equality strict-free under new shape threshold? If ν at m critical and equality direction t0=±1 then DCTT lattice §10, curv one direction excludes regular cone. 
Admit lattice §§2–6 core results (prior draft) as with clear modifications. J extension for profiles f,g normalized gradients Lipschitz ≤n^−a deviations from ζ, each consists of min of two functions g1,g2+c with strictly increasing g1−g2 on common finite interval starts, f terminal Lipschitz globally within n^-a of linear term. Vcoerc. Prefix/suffix all local contacts pointing into t0±exp(−c(log r)^α) via shape tests and triangle with endpoints. Use terminal f to get outgoing direction at any scales near face via compare V(p) and free μ from p to endpoint ∆ uniform at chosen radius; Dijkstra geometry only needs *outgoing*, as lattice directions. At radius n-p compare directly V(p) to aligned t0 competitor, then go down through R=r^{3/2} parent test with error R^.55 or R^.6 <<r! lattice strip shape currently r^.85, need improve via partition or adjust exponent R=r^1.05. Using strip estimate r^.9 and triangle difference along parent at slope u_R, subgradient p_R differs O(u_R^δ) near t0, so u_r²≤C R^.9/r + C u_R^δ. Iterate over powers w/ α small and ε. Thin tube width l exp(−c(log l)^α), use l=exp(C(log(2+h))^{1/α}) with C large to get N ε²≤ h^−10. Positive term J growth l^C=exp(C(log h)^{1/α}), erasure tail e^−h^c closes. Terminal count by Lipschitz gap. Initial erasure threshold i(c), if near finite domain endpoints (for starts only) count via O(R²) and c-band. If far and either witness origin within CR of p, p near initial line, both starts near by vcoerc + old regularity. threshold also near p. After fresh fill, at i(c)±C'R ensure strict preferred by vertical lower outside and Lipschitz bound, obtain contacts enlarged as before. Dijkstra finite intervals only. For unbounded starts and profiles coercive total via penalties, truncate to finite then limit. 
Point kernel convergence: Slope t=z/n, durations h, integer endpoints elements in scaled coords x,y lattice. Smooth cost deterministic shift ±1 works with full infinite start by first finite L perturbation, compare new true inf (all), send L→∞. Unrestricted and slab free approx angular via cone at radius r=n^.1 for compact endpoints t0+O(n^−a), directions enough no return except o(Q). Attach caps to free path at h=1−2τ via 1/3 connector. 
Prelim q scaling: use exponential mgf bound ||T−ET||ψ1≤C√n from variance of exponential via one-sided Efron-Stein, restricting ≤Cn edges, Kesten length tail + fixed path. Mean bias O√n log n via earlier. s real integer cutoff |z|≤2s, x≥1 tail. record envelope b=1/4>1/8 → a(s)≤ A max(1,(s/n)^b). At threshold Ax/2, deviation cQ. Q≤C√n(log n+x) ⇒ x≤C(log n+√n/A^4), Q=o(n); D≤ C n^−1/12 (log n)^C for x bounded; D→0 all. For x→∞, high upper via k free segments localized balls (use deterministic Kesten lengths, C colors). Lower BK skeleton capped M k as above, ∆ times strongly backward raw ≥0, remaining interval if time <−1 raw huge otherwise fixed extensions length ~1. For remaining time h∈[−1,M+1], shape centered secant ≥−(h+2), centered tangent ≥0, errors Q times C M^{7/9} smaller than M using b=1/4 and slope displacement O(M) in extension. Choose M large, k large, fixed. For sums errors v_i/Q thresholds rate x min((v_i k^{1/3})^{9/8},(v_i k^{1/3})^{3/4}) for fixed k and constants, if sum v_i≥c and at most C M k pieces, total rates ≥c_M x k^{1/4}. Rounded thresholds, BK cert valid because path segment cost small, union over finite labels. Tube tight for fixed x via full free point cost upper, cut at z, extension chords along t from augmented endpoints at times ±n (or larger outside chord). For remote |z| physical >c n use Kesten and shape/flat vcoerc because p→ζ. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:02:34</summary>

````text
<current_time_reminder>It is 2026-12-13 01:02:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:02:37*

````text
exec
await eval(load("ep"))("sed -n '169,226p;403,467p' lattice.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\end{equation}
of probability at most~$C e^{-c_1 R^{c_2}}$. We include off-strip edges in the probability space. Outside this event, for all~$x,y$ within distance~$R$ of~$p$,
\begin{enumerate}
\item the free costs differ from~$\mu(y-x)$ by at most~$R^{0.6}$. The same holds for~$T^+,\mu^+$ when used. All free geodesics for~$T$ between these points have length in edges at most~$C(|y-x|+R^{0.6})$.
\item In the strip, for endpoints in the strip, $d(x,y)\le C(|y-x|+R^{0.6})$. If~$n\ge R^{0.9}$, then
\begin{equation}\label{stripshape}
 |d(x,y)-\mu(y-x)|\le C R^{0.85}.
\end{equation}
\end{enumerate}
All constants are uniform in the center and the width. Indeed use~\eqref{basic}, \eqref{fixedpath}, Kesten's bound and union bounds. To localize the free comparisons first test the costs restricted to the square, and exclude cheap self-avoiding paths of~$\lfloor C_* R/2\rfloor$ steps from the smaller ball using Kesten's bound. Taking~$C_*$ large makes this a certificate that the restricted minima are the free ones for both laws. Shorter excessive lengths of geodesics are excluded by the same test for lengths from~$\lceil R^{0.6}\rceil$ up to this cutoff. The strip upper estimates use the prescribed paths above. For~\eqref{stripshape}, apply the free estimates also in a ball of radius~$2R$ about~$p$, increasing~$C_*$ if needed. Move both endpoints inward by at most~$2R^{0.82}$ to secure margins~$R^{0.82}$, divide their new chord into at most~$C R^{0.18}$ pieces of length at most~$c_1 R^{0.82}$, and round the vertices. Free geodesics for these pieces stay off the faces by the length bound with~$c_1$ small. The errors sum to~$O(R^{0.78})$ plus the cost of the end modifications. The free cost gives the lower bound.

Say~$p$ is regular above~$l$ if no~$\mathcal X(p,R)$ occurs at dyadic~$R\ge l$. For such~$p$ we may use the estimates at every radius~$r\ge l$ by taking the next dyadic radius and adjusting constant factors. In particular for each fixed~$L_1$, for all large~$l$ and every~$l\le r\le L_1 n$, estimates~\eqref{stripshape} and the free estimates hold in~$B(p,L_1 r)$, the Euclidean ball, with the corresponding errors multiplied by constants depending on~$L_1$.

\begin{lemma}\label{directions}
Fix~$\alpha,L$ as in Theorem~\ref{increments}. There is~$\eta>0$ such that for every sufficiently large~$l$ the following holds at a vertex~$p$ regular above~$l$ with~$n-p_1\ge 4l$. Let~$\pi$ be any minimizing path in~\eqref{V}. Every vertex~$x$ on~$\pi$ with~$|x-p|\ge l$ satisfies
\begin{equation}\label{dir}
 \angle(x-p,(1,t_0))\le C |x-p|^{-\eta}.
\end{equation}
Also a free geodesic between prescribed points at longitudinal distance~$n$ and slope~$t$ satisfies the analogous estimate from either end for distances~$\ge l$ if both ends pass the free tests above~$l$. At the second end reverse the orientation.
\end{lemma}

\begin{proof}
Put~$r_0=n-p_1$ and let~$y$ be the terminal point of~$\pi$. First~$|y-p|\le C r_0$ by co
… [8086 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:02:37</summary>

````text
<current_time_reminder>It is 2026-12-13 01:02:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:02:44*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`WARNING (01:02): naive angular recurrence u_r≤C u_R^{δ/2}+r^−a for R=r^1.05 fails for subpower, since (δ/2)(1.05)^α <1, exponent constants shrink when going down, cannot be iterated uniformly. Need better angular proof, or J entropy fix independently.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:02:45</summary>

````text
<current_time_reminder>It is 2026-12-13 01:02:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:03:02</summary>

**Refining adaptive boundary subdivision**

</details>

*Tool call — 2026-12-13 01:03:08*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`FIX δ>1/2. At parent radius R=r^γ, angle u_R near t0, use supporting plane there. μ(v)−ζ0 v≥cv_angle², (ζ_R−ζ0)·v≤C |u_R|^δ |v_angle| since at t0 nonpositive and perpendicular component. Thus u_r≤C u_R^δ+C√(R^{1/2+ε}/r). Take 1/δ<γ<2 and ε tiny then get power! Need strip shape upper at exponent .5+ε only on parent chord NEAR t0: use dyadic subdivision close to faces, segment lengths small fixed fraction of margin, O(log R) pieces with bounds O(R^{1/2+ε/2}) each in good ball because original Kesten estimates refined locally for any exponent >1/2. Angles global near t0 by rough .85 comparison for full terminal. Thus target δ>1/2 first, J polynomial.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:03:08</summary>

````text
<current_time_reminder>It is 2026-12-13 01:03:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:03:13*

````text
exec
let s=await eval(load("readEP"))("lattice.tex");text(s.split('\\title')[0])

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
\hypersetup{pdftitle={Competition and the fluctuation scale on the square lattice}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Competition on the square lattice}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\Cov}{\operatorname{Cov}}
\newcommand{\Var}{\operatorname{Var}}
\newcommand{\one}{\mathbf 1}
\newcommand{\norm}[1]{\left\lVert #1\right\rVert}
\newcommand{\ps}[1]{\norm{#1}_{\psi_1}}
\newcommand{\diff}{\mathop{}\!{\rm d}}
\newcommand{\eps}{\varepsilon}
\newcommand{\cB}{\mathcal B}
\newcommand{\cD}{\mathcal D}
\newcommand{\cI}{\mathcal I}
\newcommand{\cS}{\mathcal S}
\newcommand{\sd}{\operatorname{sd}}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{cor}[prop]{Corollary}
\numberwithin{equation}{section}
\newcommand{\cR}{\mathcal R}
\newcommand{\cX}{\mathcal X}
\newcommand{\cK}{\mathcal K}
\newcommand{\Sd}{\Sigma_n}
\newcommand{\dd}{\mathfrak d}
\newcommand{\subg}{\partial\mu}
\newcommand{\Tmin}{\tau_*}
\newcommand{\diam}{\operatorname{diam}}
\newcommand{\arr}{\mathcal A}
\newcommand{\Rr}{\mathcal R}
\newcommand{\bK}{\mathcal K}
\newcommand{\fl}{\mathcal F}
\newcommand{\prp}{\mathcal P}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:03:13</summary>

````text
<current_time_reminder>It is 2026-12-13 01:03:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:04:08*

````text
exec
store("apnote",`async t=>await eval(load("epfile"))('aperture.tex',t)`)
let s=(await eval(load('readEP'))('lattice.tex')).split('\\title')[0].replace('Competition and the fluctuation scale on the square lattice','Endpoint penalties and fluctuations in planar lattice percolation').replace('Competition on the square lattice','Endpoint penalties and the fluctuation scale')
await eval(load('epfile'))('aperture.tex',s+String.raw`\newcommand{\Lip}{\operatorname{Lip}}
\newcommand{\dual}{\zeta^0}
\newcommand{\EP}{\mathsf P}
\newcommand{\mF}{\mathfrak F}
\newcommand{\uc}{\mathfrak u}
\newcommand{\ang}{\operatorname{ang}}
\newcommand{\ellh}{\mathcal L}
\newcommand{\Hit}{\mathcal H}
\title{Endpoint penalties and fluctuations\\in planar lattice first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This draft proposes a fluctuation bound of order~$n^{1/3}$ under a quadratic lower bound on the time constant and a weaker power bound from above. In particular no quadratic Taylor expansion is required. The argument uses the competition construction of the companion draft~\cite{lat}. We allow a cost for the choice of each endpoint. Translating one of two competing families of paths then gives an identity between the derivatives of these two costs in a scaling limit. This identifies the limit even when the transverse length determined by the time constant is much smaller than the usual parabolic scale.

\section{Result and plan of the proof}

The unoriented nearest-neighbor edges of~$\Z^2$ have independent weights with common law~$\nu$ on~$[0,\infty)$. Assume that
\begin{equation}\tag{W}\label{W}
 \nu(\{0\})<p_c(\Z^2),\qquad \E e^{b\tau_e}<\infty\quad\text{for some }b>0 .
\end{equation}
Here~$\tau_e$ is the edge weight and~$p_c$ is the bond percolation threshold. Write~$T(x,y)$ for the minimum path cost, $\mu$ for the time constant norm and~$g(t)=\mu(1,t)$. Fix~$|t_0|\le1$. Assume for some~$d_0,D_0>0$, $b_0\in\R$ and~$1/2<\delta\le1$ that for all sufficiently small~$v$,
\begin{equation}\tag{G}\label{G}
 d_0 v^2\le g(t_0+v)-g(t_0)-b_0 v\le D_0 |v|^{1+\delta}.
\end{equation}
First consider the case
\begin{equation}\tag{S}\label{S}
 g(t_0)>\Tmin(1+|t_0|),\qquad \Tmin=\inf\operatorname{supp}\nu .
\end{equation}

\begin{thm}\label{main}
Assume~\eqref{W}, \eqref{G} and~\eqref{S}. For all~$n\ge1$ and~$nt\in\Z$ with~$|t|\le2$, and all~$x\ge1$,
\begin{align}
 &\PP\left(\left|T(0,(n,nt))-n g(t)\right|>
 C\left(n^{1/3} x^{4/3}+n^{5/9}|t-t_0|^{2/3}x^{8/9}\right)\right)
 \le e^{-x}.\label{goal}
\end{align}
Here and throughout~$n$ is integral. In particular, if~$|nt-nt_0|\le H n^{2/3}$ then
\[
 \Var T(0,(n,nt))\le C_H n^{2/3},\qquad
 0\le \E T(0,(n,nt))-n g(t)\le C_H n^{1/3}.
\]
\end{thm}

For~$\delta=1$, \eqref{G} only bounds the quotient by~$v^2$ between two positive constants. A second-order Taylor expansion with positive quadratic coefficient and~$o(v^2)$ remainder suffices. For example this applies at any point of twice differentiability with positive second derivative. The hypothesis in~\cite{AB} requires a power saving in the remainder. For the case of equality in place of~\eqref{S}, the argument of~\cite[Section~10]{lat} gives even the upper scale~$n^{1/5}$ on the specified ray. Indeed~\eqref{G} excludes a flat segment through or ending at the specified point by differentiability and the strict lower bound. Thus equality is possible only at the critical oriented diagonal by the results used there. The assertion of Theorem~\ref{main} away from the ray will only be used under~\eqref{S}.

\paragraph{Why the doubly minimized cost matters.}
Let~$Q$ be a candidate scale larger than the one claimed, and take~$w$ so that
\[
 \frac n2\big(g(t+w/n)+g(t-w/n)-2g(t)\big)=Q .
\]
Allowing a direction~$t$ very near~$t_0$ is important to close the estimates. Convexity and~\eqref{G} give~$w\le C(\sqrt{nQ}+n|t-t_0|)$. We choose the powers in~\eqref{goal} to ensure~$w=o(Q^2)$ in a contradiction argument, while including directions on both sides of this window. A comparison on cells is available from the bounds on the smaller scales. The resulting estimates confine low-cost paths to transverse windows of order~$w$.

In coordinates centered on the chord of slope~$t$, subtract an affine function of the displacement and divide costs by~$Q$. For a strictly convex smooth approximation~$\varphi$ to~$M|\cdot|$, consider the minimum~$U(a,b)$ of the scaled strip cost plus
\begin{equation}\label{pen}
 \varphi(X-a)+\varphi(Y-b)
\end{equation}
over the scaled start and end coordinates~$X,Y$ in units of~$w$. We will show that every limiting function is deterministic and depends only on~$b-a$. Write~$g_1,g_2$ for the two derivatives of~$\varphi$ in~\eqref{pen} at an optimum. Moving the starts on one side of a threshold and their corresponding endpoints one lattice step yields, in the limit,
\[
 \E[(g_1+g_2)\one_{\{g_1<r\}}]=0
\]
for almost every threshold~$r$. The reversed argument holds for~$g_2$. Together these imply~$g_1+g_2=0$ almost surely. This gives invariance under simultaneous translations of the two centers. Distant transverse windows are independent after restriction, giving determinism.

By planarity the limiting function is convex in~$b-a$. Cut a long path between prescribed endpoints into many pieces. The lower bound on its cost from these deterministic functions and Jensen's inequality shows that the cost per piece at~$a=b$ is small. A short connection at each end then proves the same upper bound for a prescribed pair. This avoids needing any strict convexity of a limiting rescaled shape, or control of a slope selected after seeing the environment.

\section{A comparison for two families of starts}\label{shiftsec}

We first extend the part of~\cite{lat} that counts places where a shift of the environment could add cost. We work in a strip~$\Sigma_N=[0,N]\times\R$ with the vertical edges on its faces omitted, 
… [2253 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:04:08</summary>

````text
<current_time_reminder>It is 2026-12-13 01:04:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:04:45*

````text
exec
await eval(load('apnote'))(String.raw`
\subsection{Local direction estimates}

We recall the tests from~\cite[Section~2]{lat}. In particular one can take~$v_*>\Tmin$ so that for the law of~$\tau_e^+=\tau_e+\one_{\{\tau_e\ge v_*\}}$ its time constant~$\mu^+$ satisfies
\begin{equation}\label{strict}
 \mu^+(1,t)-\mu(1,t)\ge c_1
\end{equation}
in a neighborhood of~$t_0$. This is precisely where~\eqref{S} is used, by strict comparison as explained in~\cite{lat}. Put~$a_*=1/2+\epsilon$ with~$\epsilon$ small enough that~$a_*<\min(\delta,0.6)$. At a center~$p$ and a dyadic radius~$R$ the following tests can be imposed with failure probability at most~$C e^{-c_1 R^{c_2}}$, determined in a square of radius~$C_*R$ about~$p$.
\begin{enumerate}
\item For points in the ball of radius~$2R$, free distances for both laws have error at most~$R^{a_*}$ from the respective norm. All original free geodesics there have at most~$C(|y-x|+R^{a_*})$ edges for endpoints~$x,y$.
\item Strip distances for such points in the strip are at most~$C(|y-x|+R^{a_*})$. In a ball of radius~$R$, when~$N\ge R^{0.9}$ they differ from~$\mu$ by at most~$C R^{0.85}$.
\end{enumerate}
These are the same tests with~$0.6$ replaced by~$a_*$ in the free and crude strip bounds. The classical estimate, prescribed paths and Kesten length bound used in~\cite{lat} apply without change. A center is called regular above~$l$ if the tests hold at all dyadic radii~$\ge l$. At a regular center we may use the tests on any fixed enlargement by increasing the radius.

We need one improvement on the strip upper test. For a chord of length comparable to~$R$ in the ball of radius~$R$, of absolute slope at most two and with endpoints in the strip, the upper error is at most~$C R^{a_*}\log R$. In fact, place cut points along the chord beginning at distance~$B R^{a_*}$ from either end. Space the successive cuts by a sufficiently small fixed fraction of the distance to the nearer end, stopping at the middle. Round to vertices. The longitudinal distances from the two faces are at least a constant times the distance along the chord to the nearer end before rounding. Take the fraction small and then~$B$ large. The free geodesics on these interior pieces stay off the faces by the length bound. Connect the ends with the crude strip upper test. There are~$O(\log R)$ pieces, and the norm errors from rounding are bounded per piece. We only apply this observation on balls for which the corresponding tests hold, with a fixed enlargement allowed.

\begin{lemma}\label{dirs}
There is~$\eta>0$ depending also on~$\alpha$ such that at any~$p$ regular above a large~$l$, with~$N-p_1\ge4l$, every minimizing path for
\[
 V(p)=\min_j(d(p,z_j)+F(j))
\]
has the following property. At each vertex~$x$ on it of radius~$r=|x-p|\ge l$,
\begin{equation}\label{dir}
 \angle(x-p,(1,t_0))\le C r^{-\eta}.
\end{equation}
The same holds from either endpoint of a free geodesic of longitudinal displacement~$N$ and slope within~$N^{-\alpha}$ of~$t_0$, assuming regularity there and reversing the orientation at the second end.
\end{lemma}

\begin{proof}
Put~$r_0=N-p_1$. Comparing with the horizontal endpoint and using~\eqref{dual}, \eqref{lips} and the free lower tests gives~$|z_j-p|\le C r_0$ for every minimizing endpoint. The unadjusted cost is at most~$C r_0$, so all radii on the path are at most~$C r_0$. Compare now with the rounded endpoint of slope~$t_0$. The ordinary strip upper test and the free lower test give
\[
 \mu(z_j-p)-\dual\cdot(z_j-p)\le C(r_0^{0.85}+N^{-\alpha}r_0).
\]
In particular the terminal direction has error at most~$C r_0^{-\eta_0}$ for some~$\eta_0>0$ by~\eqref{angle}. For the free version the endpoint is prescribed, and the same bounds hold with~$r_0=N$.

Choose~$\gamma$ with~$1/\delta<\gamma<1/a_*$. For a vertex~$x$ at radius~$r$ compare with a later vertex~$y$ at the first radius at least~$r^\gamma$, if the terminal radius exceeds~$r^\gamma$. Otherwise use the terminal point for~$y$. Write~$R=|y-p|$, so~$c_1r\le R\le 2r^\gamma$. Suppose the direction of~$y-p$ is already close to~$(1,t_0)$ with slope~$s$. By the improved strip upper bound for this chord and the free lower tests,
\[
 \mu(x-p)+\mu(y-x)-\mu(y-p)\le C R^{a_*}\log(2R).
\]
Use any supporting functional~$\xi$ at~$(1,s)$. Then~$\mu(x-p)-\xi\cdot(x-p)$ is at most the right hand side. For the unit vector~$e$ in the direction~$(1,t_0)$, we have~$(\xi-\dual)\cdot e\le0$, and~$|\xi-\dual|\le C|s-t_0|^\delta$ by~\eqref{dual}. Consequently, writing~$\theta=\angle(x-p,e)$,
\[
 c_1\theta^2\le C |s-t_0|^\delta\theta+C r^{\gamma a_*-1}\log(2r).
\]
This implies~$\theta\le C(|s-t_0|^\delta+r^{-\eta_1})$ for some~$\eta_1>0$. Iterate the comparisons backwards from the terminal point. At the final comparison the terminal error gives~$C r^{-\min(\eta_0\delta,\eta_1)}$. At all other comparisons a bound~$R^{-\eta}$ at the larger radius gives~$C(r^{-\gamma\delta\eta}+r^{-\eta_1})$ at~$r$. Take~$\eta<\min(\eta_0\delta,\eta_1)$ and use~$\gamma\delta>1$ to close the induction for large~$l$.
\end{proof}

In particular the free and strip costs between any polynomial number of pairs with the indicated slopes differ by at most~$C(\log N)^C$ with probability tending to one. Use the proof of~\cite[Corollary~2.2]{lat} with~\eqref{dir}, taking~$l$ a sufficiently large power of~$\log N$. Outside the endpoint balls the path stays strictly between the faces. Connect the ends with the crude strip upper tests, using the length bound within either ball to exclude a return after visiting the other one.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:04:45</summary>

````text
<current_time_reminder>It is 2026-12-13 01:04:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:05:41*

````text
exec
await eval(load('apnote'))(String.raw`
\subsection{Contacts for ordered families}

Use
\[
 A_1(x)=\min_{i\in I}\{G_1(i)+d(s_i,x)\},\qquad
 A_2(x)=\min_{i\in I}\{G_2(i)+c+d(s_i,x)\},\qquad
 D(x)=\min(A_1(x),A_2(x)).
\]
Write~$U=U_I(c)$. A strict type at a vertex means that one family is strictly earlier there. Along a minimizing prefix to that vertex from the earlier family, every vertex has that strict type. For almost every~$c$, almost surely there are no ties between types anywhere. Every start of a first-type prefix is below every start of a second-type prefix, since a used offer must be preferred at its vertex and~$G_1-G_2$ is strictly increasing.

As in~\cite[Section~3]{lat} let a contact at~$p$ with allowance~$h\ge1$ be the event
\begin{equation}\label{meet}
 E_p(h,c)=\{D(p)+V(p)\le U+h,\quad
          \text{both strict types in the closed }d\text{-ball of radius }h\text{ about }p\}.
\end{equation}
Let~$J(h)=\int\sum_p\PP(E_p(h,c))\,\diff c$. The two separate family minima with the lag omitted must differ by~$c$ up to~$3h$, using the Lipschitz bounds for~$V,D$. Thus after fixing the field the possible~$c$ have measure at most~$6h$. For fixed~$N,I$ we have~$J(h)\le C_{N,I}(1+h)^3$ by the crude radius bound of~\cite[Section~2]{lat}, applied to each start. Indeed each witness gives a route costing within~$3h$ of the optimum for its own start. The radius argument there uses just the strict vertical gap in~\eqref{lips}, \eqref{dual}, comparing to the horizontal endpoint.

We claim
\begin{equation}\label{J}
 J(h)\le C h^C
\end{equation}
with constants independent of~$N,I$. We describe the changes to the proof of~\cite[Sections~3--6]{lat} in detail.

\paragraph{Planarity.}
Two contacts satisfy
\begin{equation}\label{plan}
 d(p,q)\le |D(p)-D(q)|+10h .
\end{equation}
The proof of~\cite[Lemma~3.1]{lat} extends each of the two systems of incoming prefixes outside the left face. Join the extensions of each system by a vertical segment on a remote line to the left. The two segments are disjoint by the ordering of their starts. The terminal tails are still connected to each other on the right, and their intersections with any prefix are controlled by~$D+V\ge U$ as before. If~\eqref{plan} failed, truncating arms at the two disjoint~$d$-balls of radius~$2h$ would give three disjoint connected sets, each accessible from outside and adjacent to both balls. This is the same forbidden~$K_{3,3}$ minor. The exterior extensions are attached before truncating.

\paragraph{Erasure near the starting face.}
Let~$R$ be large and dyadic, $h\le R$. Suppose an extra event~$\cB_p$ has probability at most~$\epsilon_0$ conditional on the exterior of the test square of radius~$C_*R$, allowing dependence on~$c$. The bound for contacts regular above~$2R$ with this extra event is
\begin{equation}\label{erase}
 \int_{\R}\sum_{p}^{*}\PP\big(E_p(h,c),\
      p\text{ regular above }2R,\ \cB_p\big)\,\diff c
 \le C\epsilon_0\big(R^3+J(CR)\big).
\end{equation}
The star omits centers within distance~$C_3R$ of either \emph{end} of the starting interval if the extra event depends on~$c$. If it is independent of~$c$ we include these centers by the band of measure~$6h$ and counting. For omitted centers without this extra probability factor the bound is~$C R^3$.

Fix the exterior, and suppose an old filling gives the required regular contact. Use a fresh filling with all pairs in the square connected there in the strip for cost at most~$C_4 R$, of conditional probability at least~$1/2$ by prescribed paths. By old regularity and a bypass in either field, every distance changes by at most~$C_4'R$. This holds for~$D,V,U$ too. The two witnesses lie within ordinary distance~$C_5 R$ of~$p$ by the lower tests. If both their minimizing prefixes start at distance greater than~$B R$ from~$p$, for a large fixed~$B$, stop each at a vertex of distance~$B R/2$ up to rounding. By the old lower tests arrival there is earlier than the first possible visit to the square, using~$D(\text{witness})\le D(p)+h$. Their types are unchanged and they are within fresh passage time~$C R$ of~$p$, as in~\cite[Lemma~4.1]{lat}.

Otherwise~$p$ is within~$BR$ of the initial face and its transverse coordinate is within~$BR$ of~$I$. Write~$G=\min(G_1,G_2+c)$ and let~$i_*$ be a nearest index in~$I$ to~$p_2$. We have~$D(p)\le G(i_*)+C_B R$ by the strip tests. Both minimizing starts for the witnesses are within~$C'_B R$ of~$p$. In fact, for a start~$i$ farther away, the lower estimate on distance to its witness is at least
\[
 \mu(e_2)|i-i_*|-C_B R-C_B |i-i_*|^{a_*}.
\]
This follows from the free tests above~$2R$ and the Lipschitz bound on the norm. The starting offer is at least~$G(i_*)-(\mu(e_2)-c_1)|i-i_*|$ by~\eqref{lips}. These bounds rule out such a start if~$C'_B$ is large. It follows that the change of preference for the two offers occurs within~$C'_B R+1$ of~$i_*$.

Take indices~$i_*\pm\lceil B'R\rceil$ with~$B'$ much larger than~$C'_B$, and then choose~$C_3$ large so both are in~$I$ at the centers under consideration. At the lower of these two vertices the first type must still win in the fresh field. Indeed a minimizing start for the other type would have to be on the other side of the change of preference and would therefore have to travel a vertical distance~$d_1\ge B'R/2$. Its passage time is at least
\[
 \mu(e_2)d_1-C d_1^{a_*}-C_4' R
\]
by the old tests and the bypass. The coefficient of~$d_1^{a_*}$ is independent of~$B'$ since the test radius can be a fixed multiple of~$d_1$. This costs more than the maximal decrease of~$G$ over that distance. The upper vertex has the opposite type by the same reasoning. These new witnesses are within fresh distance~$C R$ of~$p$. Thus in either case the fresh field has~$E_p(CR,c)$. Conditioning on the exterior proves~\eqref{erase} exactly as in the two-start case.

\paragraph{Regular contacts.}
Take~$l=\lceil h^B\rceil$, $B>10/\eta$ large, where~$\eta$ is from Lemma~\ref{dirs}. At a regular center with~$N-p_1<4l$, t
… [3162 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:05:41</summary>

````text
<current_time_reminder>It is 2026-12-13 01:05:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:06:34*

````text
exec
await eval(load('apnote'))(String.raw`
Combining these estimates and applying~\eqref{erase} at the largest failing dyadic radius for irregular centers gives, with~$l_1$ the first dyadic at least~$l$,
\begin{align*}
 J(h)\le C l^4 &+ C e^{-c_1 h^{c_2}}\big(l_1^3+J(C l_1)\big)\\
 &+C\sum_{R\ge l\ {\rm dyadic}}e^{-c_1R^{c_2}}\big(R^3+J(C R)\big).
\end{align*}
Divide by~$h^d$ for~$d>4B+4$ and take a supremum over~$h$ above a large fixed threshold. The supremum is finite at fixed~$N,I$ by the crude bound. The terms involving it on the right have total coefficient below~$1/2$ if the threshold is sufficiently large, proving~\eqref{J} by monotonicity.

\begin{proof}[Proof of Proposition~\ref{move}]
Use the shift coupling of~\cite[Proposition~3.2]{lat}. Send the weight of an edge first reached by family one to its translate by~$\sigma e_2$, that of an edge first reached by family two to itself. Discard a weight if the destination has already been used, and fill unread destinations independently. By predictable exploration the field has the original law. Test the new minimum using an old self-avoiding winner translated if it is of the first type. The starting and terminal changes are those in~\eqref{moveineq}. A missing edge on the transferred path requires an opposite-type label one step away. Thus one may take
\[
 L_I(c)=\sum_p H_p\one_{E_p(H_p,c)},\qquad
 H_p=1+\sum_{e\subset B(p,10)\cap\Sigma_N}\tau_e ,
\]
where the sum uses strip edges. Indeed each edge on the old winning path has the winning label, and the expense and the passage time to the opposite-type vertex are bounded by~$H_p$ at the initial vertex of that path edge. For bounded~$H_p$ use~\eqref{J}. For~$h/2<H_p\le h$ dyadic use~\eqref{erase} at the largest failed radius~$R\ge h$, or at~$h$ with extra event~$H_p>h/2$ if none failed. The extra event is independent of~$c$, so the bound includes the centers near the ends of~$I$. The exponential tails and~\eqref{J} give a summable bound after multiplication by~$h$. This proves~\eqref{charge}.
\end{proof}

\section{Scales for a contradiction}\label{records}

We record explicitly the classical estimate we use for~$r=|z|\ge1$:
\begin{equation}\label{basic}
 \E T(0,z)-\mu(z)\le C\sqrt r\log(2+r),\qquad
 \ps{T(0,z)-\E T(0,z)}\le C\sqrt r,
\end{equation}
where~$\ps X=\inf\{b>0:\E e^{|X|/b}\le2\}$. The first is the usual nonrandom error bound used in~\cite{AB,lat}. To see the second directly, restrict first to paths of at most~$\lceil C_1 r\rceil$ edges, with minimum~$T_*$. This changes the cost with probability at most~$C e^{-c_1 r}$ by the prescribed path and length bounds of~\cite[Section~2]{lat}. The change is dominated by the cost on a prescribed path with at most~$2r$ edges. Thus its exponential norm is bounded by a constant, using also the exponential tail on that path at deviations above~$C r$. Apply Efron--Stein to~$\exp(\lambda T_*/2)$ for either sign of~$\lambda$. By exchangeability count the differences in the direction in which~$T_*$ increases. An increase requires an edge on a chosen old minimizing path and is at most the fresh weight. Independence of that weight and~\eqref{W} give
\[
 \Var(e^{\lambda T_*/2})\le C r\lambda^2\E e^{\lambda T_*}
 \qquad(|\lambda|\le c_1).
\]
For~$|\lambda|\le c_2/\sqrt r$ this bounds the logarithm of the moment generating function at~$\lambda$ by twice its value at~$\lambda/2$ plus~$C r\lambda^2$. Iteration proves the assertion.

For~$s\ge1$ and~$z\ge1$ put
\begin{equation}\label{Q}
 q(s,t,z)=s^{1/3}z^{4/3}+s^{5/9}|t-t_0|^{2/3}z^{8/9}.
\end{equation}
For integral~$s$ let~$a(s)$ be the infimum of~$a\ge1$ for which, for every~$|t|\le2$ with~$st\in\Z$ and every~$x\ge1$,
\begin{equation}\label{trial}
 \PP\big(|T(0,(s,st))-s g(t)|>q(s,t,ax)\big)\le e^{-x}.
\end{equation}
The infimum is admissible by continuity from below of probabilities. By~\eqref{basic}, $a(s)\le C s^{1/8}\log^{3/4}(2+s)$. Suppose~$a(s)$ is unbounded. Then there are arbitrarily large records~$n$ with~$A=a(n)\to\infty$ such that
\begin{equation}\label{reg}
 a(s)\le A\max(1,(s/n)^{1/4}) \qquad(s\ge1).
\end{equation}
Indeed, starting from any running maximum, maximize~$a(s)/s^{1/4}$ at or beyond it, using decay at infinity. At such~$n$ take~$t,x$ witnessing failure with~$A/2$. Write
\[
 D=|t-t_0|,\quad z=Ax,\quad Q=q(n,t,z),\quad W=\max(\sqrt{nQ},nD).
\]
For a fixed~$c_0>0$ (one can use~$1/3$),
\begin{equation}\label{fail}
 \PP(|T(0,(n,nt))-ng(t)|>c_0 Q)>e^{-x}.
\end{equation}
All subsequent limits through the proof are along such records.

\begin{lemma}\label{sizes}
One has~$x=o(\sqrt n)$, $Q=o(n)$, $D=o(1)$ and
\begin{equation}\label{size}
 W\le C Q^2/z^2,\qquad
 n^{5/9}(D+W/n)^{2/3}z^{8/9}\le C Q.
\end{equation}
When~$x$ stays bounded, $D\le n^{-c_1}$ and~$Q\le C\sqrt n\log n$ for large~$n$.
\end{lemma}

\begin{proof}
By~\eqref{basic} and~\eqref{fail}, $Q\le C\sqrt n(\log(2+n)+x)$. For~$x\ge\log(2+n)$ comparison with the first term of~\eqref{Q} gives~$x\le C\sqrt n/A^4$. Comparison with the second then gives~$D^{2/3}\le C A^{-8/9}(x/\sqrt n)^{1/9}$. For smaller~$x$ the second term gives~$D\le C n^{-1/12}\log^{3/2}(2+n)$. For~\eqref{size} set~$Q_0=n^{1/3}z^{4/3}$ and~$W_0=\sqrt{n Q_0}$. Then
\[
 Q=Q_0(1+(nD/W_0)^{2/3}),\qquad Q_0^2=z^2 W_0.
\]
Substitution proves both bounds.
\end{proof}

\subsection{The symmetric transverse width}

Let~$u>0$ be the solution of
\begin{equation}\label{sym}
 \frac{g(t+u)+g(t-u)-2g(t)}2=\frac{Q}{n},\qquad
 w=nu,\qquad p=\frac{g(t+u)-g(t-u)}{2u}.
\end{equation}
The continuous convex left side is zero at zero, tends to infinity, and is strictly increasing where positive. We have
\begin{equation}\label{width}
 c_1 Q\le w\le C W,\qquad
 |p-b_0|+Q/w\le C(D+u)^\delta .
\end{equation}
The first lower bound is the Lipschitz bound for~$g$. For the upper bound subtract the supporting line at~$t_0$ and denote the nonnegative convex remainder by~$g_*$. For~$v\ge5D$ small, the larger of~$g_*(t\pm v)$ is at least~$6g_*(t)$ by extending from~$t_0$ through~$t$ (the clai
… [1115 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:06:34</summary>

````text
<current_time_reminder>It is 2026-12-13 01:06:34 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:06:41 UTC

The new argument now has a precise hypothesis. It uses a quadratic lower bound and an upper error \(O(|v|^{1+\delta})\) for \(\delta>1/2\). That includes two-sided quadratic bounds even when the quadratic coefficient has no limit. I’ll check the large-deviation estimates, where an unusually steep short part of a path could otherwise escape the argument.

*Tool call — 2026-12-13 01:07:33*

````text
exec
await eval(load('apnote'))(String.raw`
\section{Uniform estimates on small cells}\label{cells}

For~$v>0$ define~$B(v)=\max(v^{8/9},v^{4/3})$. By~\eqref{trial}, \eqref{reg}, \eqref{size} and~\eqref{width}, for a fixed pair with displacement~$(r,y)$, $nr\ge1$ and absolute physical slope at most two, the error from~$\mu$ in units of~$Q$ is at most
\begin{align}
 C B(v/x)\Big(
 &r^{1/3}\max(1,r^{1/3})\nonumber\\
 &+(r^{5/9}+r^{-1/9}|y|^{2/3})\max(1,r^{2/9})\Big)
 \label{pair}
\end{align}
except on an event of probability~$\le e^{-v}$, for~$v\ge1$. Indeed the physical slope differs from~$t$ by~$u y/r$ and~$u\le C W/n$. In particular the factor in parentheses is~$O(r^{1/3})$ for~$0<r\le1$ and~$|y|\le C r$, and~$O(M^{7/9})$ when~$1\le r\le C M$, $|y|\le C M$, $M\ge1$. In the latter observation use~$-1/9+2/9=1/9$. Constants in~\eqref{pair} do not use a bound on~$x$.

Here are two useful consequences. All cells in the rest of the proof are in the coordinates~\eqref{coords}. Fixed points used as anchors can be rounded to nearest physical vertices. Throughout this section~$a\in(0,1]$ is fixed when sending~$n$ to infinity. We include the error from rounding in the estimates.

\begin{lemma}\label{connect}
Take a square of side~$\theta a$ centered at~$(r_0,y_0)$ and an anchor at~$(r_0-a,y_0)$, where~$\theta>0$ is a sufficiently small fixed constant. Uniformly for all lattice sites in the square, the free cost from the anchor minus~$\ellh_p$ of the actual displacement, divided by~$Q$, is at most
\begin{equation}\label{connector}
 C\theta a+C a^{1/3} B(v/x)
\end{equation}
except on an event of probability~$\le C e^{-v}$, for~$v\ge1$ and all sufficiently large~$n$. The same holds for connections to a later anchor and with~$p_*$ in place of~$p$. The constants are independent of~$a,\theta$.
\end{lemma}

\begin{proof}
Subdivide the square dyadically in both variables. At depth~$j$ assign to each subsquare its center moved back by~$a 2^{-j}$ in time, so the root is the anchor. Round to lattice sites. Follow the nested chain for each point until~$na2^{-j}$ is between a large fixed constant and twice that constant. The displacements before rounding have time comparable to~$a2^{-j}$ and transverse component of absolute value~$\le C\theta a 2^{-j}$ at a parent of depth~$j$. In particular~\eqref{coerc} gives reduced shape cost at most~$C\theta a2^{-j}$. Rounding adds~$O(1/Q)$ per piece by Lipschitz continuity of~$\mu$ and boundedness of the coefficients. Take the stopping constant large enough for the physical slopes after rounding to have absolute value below two, since~$t\to t_0$ and~$u\to0$. In~\eqref{pair} the extra transverse displacement from rounding is~$O(1/w)$. This term also gives a bound~$C (a2^{-j})^{1/3}B(v/x)$. Indeed one may use the second term of~\eqref{Q} directly for the extra slope~$O((na2^{-j})^{-1})$, giving~$C(na2^{-j})^{-1/9} z^{8/9}/Q\le C(a2^{-j})^{1/3}$ before the factor~$B$.

Use~\eqref{pair} with~$v+C_1(j+1)$ for the~$O(4^{j+1})$ pairs at this depth. The bound sums to~$C a^{1/3} B(v/x)$ since~$B((v+C_1(j+1))/x)\le C(j+1)^{4/3}B(v/x)$. The last bounded physical distances can be connected by prescribed paths for cost~$C(v+\log(2+n))$ simultaneously outside probability~$C e^{-v}$, by~\eqref{W}. This and the rounding errors divided by~$Q$ are absorbed for all large~$n$, since~$Q B(v/x)\ge n^{1/3} A^{4/3} v^{4/3}$. Summing the deterministic errors proves~\eqref{connector}. Time reversal with negation of the transverse displacement proves the other orientation.
\end{proof}

We give details about the lower estimates obtained by extension since they will be used on paths with no predetermined direction. Let two cells have centers differing by~$(r,y)$ and sides at most~$\theta a$. Extend to a fixed anchor at time~$a$ earlier than the first center on its line of slope~$t$ and one at time~$a$ later than the second on its line of slope~$t$. If~$r+2a\ge c_1 a$ and the extended slope stays within~$[-2,2]$ after rounding, then uniformly for pairs in the two cells the reduced free costs are bounded below by
\begin{equation}\label{extend}
 (r+2a) f\big(y/(r+2a)\big)-C\theta a
       - C B(v/x)\big(a^{1/3}+P(r+2a,y)\big)-O(1/Q)
\end{equation}
except on an event of probability~$\le C e^{-v}$. Here~$P$ is the factor in parentheses in~\eqref{pair}. Indeed, subtract the two upper connectors of Lemma~\ref{connect} from the free time between the anchors. Use~\eqref{pair} for that time, taking~$n$ sufficiently large. Constants can depend on~$c_1$ in the comparison of the rounded parameters. With~$p_*$ in place of~$p$ we can use zero in place of the first term. When the event being bounded asks for the existence of an unusually cheap path between the cells, the certificate consists just of the edges of the path. The anchors used to estimate its probability are not needed to certify the event.

\section{Large values of the tail parameter}\label{large}

We show that~$x$ in~\eqref{fail} stays bounded. Suppose along a subsequence~$x\to\infty$. Write~$k$ for a large fixed integer. We use constants independent of~$k$ until choosing~$n$ sufficiently large after~$k$.

\subsection{The cost of a collection of steps}

We spell out the probability calculation used twice below. Suppose there are at most~$C_0 k$ tests. Each positive error in units of~$Q$ is bounded above by
\begin{equation}\label{unit}
 C k^{-1/3} B(v/x)
\end{equation}
except with probability at most~$C e^{-v}$ for every~$v\ge1$. Assume that for thresholds on any subset of the tests the joint event being estimated costs at most the product of those tail bounds raised to a fixed positive power. This holds for events of disjoint occurrence of cheap paths by the van den Berg--Kesten inequality~\cite[Section~7]{lat}. It also holds for a bounded number of classes independent within each class, by H\"older's inequality.

For any~$d>0$, the probability that the indicated errors add up to at least~$d$ is at most
\begin{equation}\label{sumtail}
 C_{k,C_0,d} \ex
… [1706 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:07:33</summary>

````text
<current_time_reminder>It is 2026-12-13 01:07:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:08:03*

````text
exec
await eval(load("apnote"))(String.raw`
\subsection{Steps small in both coordinates}

For a lower deviation it is important to cut also when the transverse displacement becomes large. Otherwise, when~$nD\gg \sqrt{nQ}$, a single piece could use almost the entire transverse displacement relative to~$t_0$.

Follow a self-avoiding geodesic from~$(0,0)$ to~$(1,0)$ in~\eqref{coords}. Cut at the first vertex where the displacement from the previous cut has maximum norm at least~$1/k$ in these coordinates. Stop at the endpoint or after~$M k$ full pieces, whichever occurs first. Here~$M$ is a large fixed integer to be chosen before~$k$. If the cap is not reached, include the possible short last piece. Otherwise reserve the entire remainder for a separate estimate. Displacements have overshoot~$o(1/k)$ since~$w,n\to\infty$ at fixed~$k$. Assign each cut to a cell of a fixed square grid of side~$\theta a$, where~$a=1/(20k)$ and~$\theta>0$ is sufficiently small. The lists of cells are in a fixed bounded set depending on~$M$, and there are only finitely many at fixed~$M,k,\theta$.

Let~$(r_i,y_i)$ denote the displacement of one cut piece, excluding the reserved remainder. We have the following two simultaneous types of lower estimates, used separately depending on the list. In each estimate the random deficits have marginal bounds~\eqref{unit} for a fixed pair of cells. Each deficit event can be taken to be the existence of a cheap path for that pair.
\begin{enumerate}
\item Subtracting~$\ellh_{p_*}$, every piece has reduced cost at least~$-C\theta/k$ up to the random deficit.
\item Subtracting~$\ellh_p$, every full piece has reduced cost at least
\begin{equation}\label{positive}
 c_1/k-C_1 r_i
\end{equation}
up to its random deficit, where~$c_1,C_1$ are absolute positive constants.
\end{enumerate}
Indeed if the time difference~$r$ of the cell centers is below~$-a$, nonnegativity of the unadjusted cost suffices. The negative longitudinal term has absolute size at least~$c_2 n/k$ in physical units, whereas~$w+Q=o(n)$. Otherwise apply~\eqref{extend}. The extended longitudinal displacement is at least~$a$, at most~$2/k$, and the absolute transverse displacement is at most~$2/k$. This gives~\eqref{unit} for the errors. For the first assertion use the nonnegative shape after subtracting the support. For the second, if~$r_i\le1/(3k)$, a full piece in this case has transverse displacement at least~$1/k$ in absolute value. Thus the extended slope in normalized coordinates has absolute value above one, and~\eqref{coerc} gives a shape term at least~$(1-C\theta)/k$. For~$r_i>1/(3k)$ the shape term is bounded below by~$-2/k$. These observations prove~\eqref{positive}, for example by taking~$C_1=12$, $c_1=1/10$ and then~$\theta$ small. The errors in the thresholds from using cell centers in~\eqref{positive} can be absorbed by decreasing~$c_1$. For the first assertion, the fixed~$O(1/Q)$ term can be absorbed in~$C\theta/k$.

If the cap is not reached, use the first assertion and choose~$\theta$ so small that the total deterministic loss is below~$c_0/2$. For a lower deviation by~$c_0 Q$ the sum of random deficits must then exceed~$c_0/2$. The original path certifies the positive deficits with disjoint edge sets. For example, take as a test the positive part of the largest shortfall from the claimed deterministic bound over pairs in the two specified cells, with the actual reduced cost and time difference for each pair. The deficit along the path itself has that test as an upper bound. When lower thresholds for the shortfalls along the path are imposed together, the corresponding cheap path events occur disjointly. This justifies~\eqref{sumtail}, including repeated labels. The inequality for arbitrary weight laws follows by finite boxes, monotone quantization and strict inequalities as in~\cite[Section~7]{lat}.

If the cap is reached, let~$(r',y')$ be the displacement of the remainder. Then~$|r'|,|y'|\le M+2$. Sum~\eqref{positive}; the deterministic bound is at least~$c_1 M-C_1(1-r')$. If~$r'<-1$, nonnegativity gives a reduced cost for the remainder exceeding any fixed constant for large~$n$ at fixed~$M$. For~$r'\ge-1$ extend the two endpoint cells by one time unit on each side as in~\eqref{extend}, with~$v=4x$. The extension can use cells of side~$\theta a$ as before. Outside an event of probability~$C_{M,k,\theta}e^{-4x}$, the reduced cost of the remainder is at least
\[
 -(r'+3)-C (M+3)^{7/9}.
\]
Indeed~$f\ge-1$, the extended longitudinal length is bounded below by a positive constant, and~\eqref{pair} applies. Thus the sum of deterministic bounds in this case exceeds one when~$M$ is sufficiently large, since~$C_1\ge1$. Again~\eqref{sumtail} applies to the full pieces.

Choose~$M$, then~$\theta$, then~$k$ so that the exponential rate in~\eqref{sumtail} is greater than two. The finite list factors do not affect the result as~$x\to\infty$. The entire lower probability is~$o(e^{-x})$. This contradicts~\eqref{fail} and proves that~$x$ stays bounded.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:08:03</summary>

````text
<current_time_reminder>It is 2026-12-13 01:08:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:08:42*

````text
exec
await eval(load("apnote"))(String.raw`
\section{Penalties at both ends}\label{penalties}

We now have~$x$ bounded. We use strips of longitudinal length~$N$ with~$N/n\to h\in(0,\infty)$. Transverse coordinates at the two ends are~$X=i/w$ and~$Y=(j-t N)/w$ for integers~$i,j$. Let
\begin{equation}\label{cost}
 K_N(X,Y)=
 \frac{d((0,i),(N,j))-N g(t)-p(j-i-t N)}{Q}.
\end{equation}
The free version uses~$T$ in place of~$d$. On every fixed pair of compact windows the two agree up to~$o_{\PP}(1)$ uniformly, by Lemma~\ref{dirs} and its consequence. Indeed by Lemma~\ref{sizes} and~\eqref{width} the physical slopes differ from~$t_0$ by~$O(n^{-c_1})$. We use the notation~$o_{\PP}(1)$ for convergence to zero in probability.

For fixed~$M\ge1$ and~$0<\lambda\le1$ let
\begin{equation}\label{moll}
 \varphi(v)=M\sqrt{\lambda^2+v^2},\qquad
 U_N(a,b)=\inf_{X,Y}
 \left(K_N(X,Y)+\varphi(X-a)+\varphi(Y-b)\right).
\end{equation}
The variables~$X,Y$ in the infimum are on the indicated grids. For the proof of the limit identity we allow any fixed~$M,\lambda$. Later we take~$M$ large before taking~$\lambda$ small.

\begin{lemma}\label{tight}
The minima in~\eqref{moll} are attained and integrable for large~$n$. The functions~$U_N$ are tight in the topology of local uniform convergence. For centers in compact windows the minimizing endpoints and all the scaled transverse positions of their strip paths are bounded in probability. Moreover, uniformly for~$M\ge1$, if~$X,Y$ attain~$U_N(0,0)$ then
\begin{equation}\label{collapse}
 M(|X|+|Y|)\le 2M\lambda+Z_N
\end{equation}
with~$Z_N$ bounded in probability, independently of~$M,\lambda$.
\end{lemma}

\begin{proof}
We give the localization argument to make explicit the role of the two terms in~\eqref{Q}. First, for each fixed~$h$ there is a constant~$C_h$ such that with probability tending to one
\begin{equation}\label{global}
 K_N(X,Y)\ge -C_h N/Q-\tfrac14(|X|+|Y|)
 \qquad\text{for all }X,Y .
\end{equation}
Indeed, for~$|j-i|\le C N$ use nonnegativity and the bounded coefficients in~\eqref{cost}. For larger displacements use~$|p|\le\mu(e_2)-c_1$ by~\eqref{dual}, \eqref{width}. A shortfall below~$-C_h N/Q-(|X|+|Y|)/4-r$, with~$r\ge0$, requires the free time to fall below its shape by at least
\[
 c_2(N+|i-j|)+Q((|X|+|Y|)/4+r)
\]
for a sufficiently large choice of constants. The tails of~\eqref{basic} are summable over~$i,j$ and integrable in~$r$ for fixed~$n$. The sum at~$r=0$ tends to zero. For example group first by~$|i-j|$ and sum a geometric series in~$|i|$, using~$w\le Cn$. This proves the assertion and gives a finite integrable lower bound even on the exceptional event by allowing a random additional constant. Together with a prescribed endpoint pair this proves attainment and integrability.

We strengthen~\eqref{global} to the following bound with~$Z'_N$ bounded in probability:
\begin{equation}\label{global2}
 K_N(X,Y)\ge c_2 |X-Y|-Z'_N-\tfrac14(|X|+|Y|).
\end{equation}
It suffices first to consider~$|j-i-tN|\le c_3 n$ for fixed small~$c_3>0$. Apply~\eqref{extend} with~$a=1$ on a grid of cells of small fixed side on the two faces, grouping by the integer parts~$d,e$ of~$X,Y$. The shape term is at least~$|X-Y|-C_h$. The coefficient of~$B(v/x)$ is at most~$C_h(1+|d-e|^{2/3})$. These constants are uniform on the stated range since the extended physical slope stays strictly between~$-2$ and~$2$. The lower error tail at a fixed fraction of~$1+|d|+|e|$ is summable over~$d,e$, since~$B(v/x)\le v^{4/3}$ for~$v\ge1$. Increasing the additive allowance makes the total failure probability tend to zero uniformly in large~$n$. For the other pairs use~\eqref{angle}, $p\to b_0$, $t\to t_0$ to obtain
\[
 \mu(N,j-i)-N g(t)-p(j-i-tN)\ge c_4(N+|j-i|)
\]
when~$|j-i-t N|>c_3 n$. Since~$Q/w\to0$, a violation of~\eqref{global2} again costs at least a linear lower deviation plus a fixed multiple of~$Q(|X|+|Y|)$, with summable probabilities tending to zero. This proves~\eqref{global2}.

Testing~\eqref{moll} at~$X=0$, $j$ nearest to~$tN$, we have~$K_N(0,Y)=O_{\PP}(1)$ by~\eqref{pair} and the strip comparison. For a fixed~$M,\lambda$ this and~\eqref{global2} give boundedness in probability of~$U_N(0,0)$ and of the minimizing endpoints for all centers in any compact window. Each~$U_N$ is~$M$-Lipschitz in each coordinate, giving tightness. For~\eqref{collapse} these same inequalities give, more precisely,
\begin{equation}\label{collapse2}
 (M-\tfrac14)(|X|+|Y|)\le2M\lambda+M/w+O_{\PP}(1).
\end{equation}

For path localization fix bounded windows for~$X,Y$ and an upper bound on the reduced cost. Cut a realizing path at any point with coordinates~$(r,z')$, $0\le r\le N/n$. The two pieces are bounded below by the free costs to that point. On the range~$|w z'|\le c_3 n$, cover the possible cuts by cells of a fixed small side in both coordinates, and apply~\eqref{extend} with~$a=1$ to the two pieces. In each unit transverse band the number of cells is bounded by a constant depending on~$h$. For each piece the shape term is at least~$|z'|-C$ and the coefficient of~$B(v/x)$ is at most~$C(1+|z'|^{2/3})$. These bounds include cuts next to either face. The failure probabilities of a lower bound~$|z'|/2$ are summable for large~$|z'|$. For~$|w z'|>c_3 n$, each displacement is at a fixed angle from the specified direction. By~\eqref{angle} the reduced deterministic excess in physical units is at least~$c_4(n+|w z'|)$. The free lower tests from~\eqref{basic} now sum over all vertices and the polynomially many possible endpoints. This proves the required path localization.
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

<details><summary>Context added by the Codex harness — 2026-12-13 01:08:42</summary>

````text
<current_time_reminder>It is 2026-12-13 01:08:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:08:47*

````text
exec
await eval(load('epedit'))("aperture.tex",s=>s.replace(" M(|X|+|Y|)\\le 2M\\lambda+Z_N"," (M-\\tfrac14)(|X|+|Y|)\\le 2M\\lambda+M/w+Z_N").replace(/For~\\eqref\{collapse\} these same inequalities give, more precisely,[\s\S]*?\\end\{equation\}/,String.raw`These same inequalities give~\eqref{collapse} since the rounding cost in the test penalty is at most~$M/w$.`))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:08:47</summary>

````text
<current_time_reminder>It is 2026-12-13 01:08:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:09:32*

````text
exec
await eval(load('apnote'))(String.raw`
\section{Balance of the endpoint derivatives}

\begin{prop}\label{balance}
Every subsequential limit of~$U_N$ is a deterministic function of~$b-a$, convex in that variable.
\end{prop}

\begin{proof}
Pass to a further subsequence so that~$U_N$ converges in law locally uniformly to~$U_\infty$. It is enough to identify this limit. For Lebesgue almost every~$a,b$ the limiting function is almost surely differentiable there by the Lipschitz bound, Rademacher's theorem and Fubini's theorem. At such a point put
\[
 P_1=-\partial_a U_\infty(a,b),\qquad P_2=-\partial_b U_\infty(a,b).
\]
We will show
\begin{equation}\label{zero}
 \E[(P_1+P_2)(M+1-P_i)]=0\quad (i=1,2),\qquad
 \E[P_1+P_2]=0 .
\end{equation}

Let~$\rho\downarrow0$ depend on~$n$ so slowly that~$w/(\rho Q^2)\to0$, possible by~\eqref{size} and~\eqref{width}. Replace the first penalty in~\eqref{moll} by
\begin{equation}\label{two}
 \min\big(\varphi(X-a+\rho),\ \varphi(X-a-\rho)+2\rho r\big),
 \qquad -M-1\le r\le M+1 .
\end{equation}
Use a measurable minimizing pair~$X_r,Y_r$, and let~$A_r$ be the event that the first offer wins. The change in the objective is bounded by~$C_M\rho$ uniformly. For fixed~$r$, and also jointly with an independent uniform~$r$ in this interval, we have
\begin{equation}\label{gradconv}
 \big(\varphi'(X_r-a),\varphi'(Y_r-b)\big)
 \ \Longrightarrow\ (P_1,P_2)
\end{equation}
jointly with the cost function and, in the latter case, with~$r$. To verify this, take a joint subsequential limit of the function, the bounded derivatives and~$r$. The chosen pair gives an additive~$O_M(\rho)$ approximation for the original minimum at~$(a,b)$. Testing it at~$(a+s,b+t')$ bounds the increment of~$U_N$ from above by
\[
 -s\varphi'(X_r-a)-t'\varphi'(Y_r-b)+C_{M,\lambda}(s^2+(t')^2)+C_M\rho.
\]
Pass to the limit for rational~$s,t'$ and use differentiability. The limiting pair is necessarily as in~\eqref{gradconv}. In particular it is independent of the uniform~$r$. The winning inequality in~\eqref{two} now gives, jointly for this random~$r$,
\begin{equation}\label{wins}
 \one_{A_r}\ \Longrightarrow\ \one_{\{P_1<r\}},
\end{equation}
since the difference quotient of the two unshifted-in-value penalties converges uniformly to~$\varphi'$ and~$\PP(P_1=r)=0$.

Apply Proposition~\ref{move} in physical units. The offers, apart from the lag~$c=2\rho Qr$, and the terminal cost are
\begin{align*}
 G_1(i)&=p i+Q\varphi(i/w-a+\rho),\\
 G_2(i)&=p i+Q\varphi(i/w-a-\rho),\\
 F(j)&=-p j+Q\varphi((j-t N)/w-b).
\end{align*}
The omitted constant in the objective is deterministic and independent of the endpoints. Strict convexity of~$\varphi$ makes~$G_1-G_2$ strictly increasing. By~\eqref{width} and the polynomial decay of~$D+u$, condition~\eqref{lips} holds with some fixed~$\alpha>0$ for large~$n$. A shift~$\sigma=\pm1$ of both chosen endpoints has no linear expense since the two linear terms cancel. The change for a winner of type one is therefore
\[
 \frac{\sigma Q}{w}\big(\varphi'(X_r-a+\rho)+\varphi'(Y_r-b)\big)
       +O_{M,\lambda}(Q/w^2)
\]
in physical units.

Here is the passage from~\eqref{moveineq} to the derivative identity. First truncate the starts in the old field to~$I=[-L,L]\cap\Z$. The new unrestricted minimum has the same expectation as the original unrestricted minimum. Subtract the old truncated expectation, integrate in~$r$ and then let~$L\to\infty$ at fixed~$n$. The minimum expectations converge by monotonicity and the integrable bounds of Lemma~\ref{tight} for the bounded perturbation~\eqref{two}. For each realization and~$r$ all minimizing pairs lie in a bounded set, so we may use the same fixed tie rule and the indicators and bounded derivatives converge too. After dividing by~$Q/w$, the expected integrated charge is at most~$C w/(\rho Q^2)$ by~\eqref{charge}. Using both signs gives
\begin{equation}\label{avgshift}
 \left|\int_{-M-1}^{M+1}\E\left[\one_{A_r}
 \big(\varphi'(X_r-a+\rho)+\varphi'(Y_r-b)\big)\right]\diff r\right|
 \le C_{M,\lambda}\left(\frac{1}{w}+\frac{w}{\rho Q^2}\right).
\end{equation}
The limit by~\eqref{gradconv} and~\eqref{wins} gives the first identity in~\eqref{zero} for~$i=1$. The argument in reverse, starting from the terminal face, gives it for~$i=2$. Explicitly rotate the strip by~$\pi$ and translate to start on its left face again. The new transverse coordinates are the negatives of the former ones, up to a common deterministic translation. Since~$\varphi$ is even, the two derivatives become~$-P_2,-P_1$ in this argument. This gives
\[
 \E[(-P_2-P_1)(M+1+P_2)]=0 .
\]
Finally the law of~$U_N$ is invariant under a simultaneous shift of~$a,b$ by any integer multiple of~$1/w$. The limit is thus stationary under all simultaneous shifts. Taking expectations of bounded difference quotients gives~$\E[P_1+P_2]=0$. This last argument requires no integrability assumption on~$U_\infty$ itself, since identically distributed random variables with bounded difference have mean difference zero by truncation. It converts the reversed identity to the assertion in~\eqref{zero}.

It follows that~$\E(P_1+P_2)^2=0$. By Fubini's theorem the directional derivative of~$U_\infty$ along~$(1,1)$ vanishes almost everywhere almost surely. Absolute continuity on lines, first on almost every such line and then continuity, give
\begin{equation}\label{pathinv}
 U_\infty(a+h',b+h')=U_\infty(a,b)
 \qquad(a,b,h'\in\R)
\end{equation}
in the same realization.

For any fixed centers we can restrict both endpoints and the paths in~\eqref{moll} to a transverse window of radius~$L$ about the reference chord in scaled coordinates with error probability tending to zero as~$L\to\infty$, taking~$n\to\infty$ first. This is Lemma~\ref{tight}. At centers shifted by~$\lceil4L w\rceil/w$ the corresponding restricted variables are independent of the first ones, and the same error probability applies by translation invariance. Apply this to a bounded continuous strictly increasing function of the cost. By~\eqref{p
… [976 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:09:32</summary>

````text
<current_time_reminder>It is 2026-12-13 01:09:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:10:06*

````text
exec
await eval(load('apnote'))(String.raw`
\section{Identifying the central cost}

Fix the parameters in~\eqref{moll} and any limit of~$U_N$ with~$N/n\to h>0$. Write it as~$H(b-a)$. We claim that
\begin{equation}\label{value}
 H(0)\le 2M\lambda .
\end{equation}
This holds without needing to identify~$H$ away from zero.

Let~$k$ be a fixed integer with~$kh\ge2$. Consider the free cost from zero to the vertex at longitudinal coordinate~$k N$ with transverse coordinate nearest to~$tkN$. Use the same linear subtraction and division by~$Q$ as in~\eqref{cost} and denote the result by~$Y_k$. By~\eqref{pair} and boundedness of~$x$ on the present sequence,
\begin{equation}\label{sublinear}
 \limsup_{n\to\infty}\E Y_k\le C(kh)^{7/9},
\end{equation}
with uniform integrability at each fixed~$k$. The rounding error from the exact central direction is~$O(1/Q)$. The transverse coordinates on a minimizing path are tight in the units~$w$ by the last part of the proof of Lemma~\ref{tight} applied directly to the free cost of this chord. That proof uses only free lower bounds after cutting the path, and for this use it suffices to consider vertices between the two longitudinal faces.

Cut at successive first hits of the~$k-1$ intermediate faces. Write~$X_j$ for the transverse coordinate relative to the reference chord in the units~$w$ on the~$j$th face, including~$X_0=0$ and~$X_k=o(1)$. Each piece costs at least its free distance. On compact windows we can lower bound each reduced piece cost by
\[
 U_N^{(j)}(X_{j-1},X_j)-2M\lambda-o_{\PP}(1)
\]
using the strip comparison and testing the corresponding minimum at those endpoints. Here the penalty functionals of the~$k$ strips have the law of~$U_N$ up to a common translation in the two arguments of size~$O(1/w)$ from the transverse grid phase. This follows by translation by the integer part of the reference ordinate at the left of each strip. They converge locally uniformly in probability to the same deterministic function of the difference. Since the cut positions are tight, convexity gives
\[
 Y_k\ge \sum_{j=1}^k H(X_j-X_{j-1})-2kM\lambda-o_{\PP}(1)
       \ge k H(X_k/k)-2kM\lambda-o_{\PP}(1).
\]
Using uniform integrability,~\eqref{sublinear} implies~$k(H(0)-2M\lambda)\le C(kh)^{7/9}$. This proves~\eqref{value} on letting~$k$ tend to infinity.

\begin{proof}[Proof of Theorem~\ref{main}]
In the counterexample sequence, put two cuts at distances~$s=\lfloor\tau n\rfloor$ from either end of the chord, for small fixed~$\tau>0$. Apply~\eqref{moll} in the middle strip with~$N=n-2s$, the two penalty centers on the reference chord. Rounding the initial reference ordinate has only the~$O(1/w)$ common translation effect above. From tightness and~\eqref{value}, for fixed~$M,\lambda,\tau$ the reduced cost between the selected endpoints is at most~$2M\lambda+o_{\PP}(1)$ in the sense that the positive part of its excess tends to zero in probability. This follows by taking a subsequence for any alleged violation and using Proposition~\ref{balance}.

Fix a small probability tolerance~$\epsilon_0>0$. By~\eqref{collapse}, for any fixed~$\tau$ we may take~$M$ sufficiently large and then~$\lambda$ sufficiently small so both endpoints are within transverse distance~$\theta\tau/4$ of the reference chord in scaled coordinates with probability at least~$1-\epsilon_0$ for large~$n$. Here~$\theta$ is fixed as in Lemma~\ref{connect}. The quantity~$2M\lambda$ can be made arbitrarily small. Connect these endpoints to the original ones by two free paths. Lemma~\ref{connect} with~$a=s/n$ bounds the sum of their reduced costs by
\[
 C\theta\tau+C \tau^{1/3}B(v/x)
\]
outside probability~$C e^{-v}$. Rounding the reference anchor by a bounded lattice displacement has negligible effect by the prescribed path bound. Take~$v$ large in terms of~$\epsilon_0$ and~$\tau$ sufficiently small before fixing~$M,\lambda$ as above. The linear subtractions telescope. Thus
\begin{equation}\label{upper}
 Q^{-1}(T(0,(n,nt))-ng(t))_+\longrightarrow0
 \quad\text{in probability}.
\end{equation}
The signed quantities before taking the positive part are uniformly integrable by~\eqref{trial}, \eqref{reg}, and have nonnegative expectation by subadditivity. Consequently they tend to zero in~$L^1$. This contradicts~\eqref{fail} for bounded~$x$, proving that the~$a(s)$ are bounded. Equation~\eqref{trial} is then~\eqref{goal} after a constant adjustment.
\end{proof}
`)
let old=await eval(load('readEP'))('lattice.tex')
text(old.slice(old.indexOf("\\begin{thebibliography}"),old.indexOf("\\begin{thebibliography}")+970))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


\begin{thebibliography}{99}
\raggedright
\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/CurvatureVariance.pdf}{version at \texttt{95ee324}}.
\bibitem{ABI} S.~Armstrong and A.~Bou-Rabee, \emph{Fluctuation bounds for rotationally invariant first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf}{version at \texttt{95ee324}}.
\bibitem{AD} A.~Auffinger and M.~Damron, \emph{Differentiability at the edge of the percolation cone and related results in first-passage percolation}, \href{https://arxiv.org/abs/1105.4172}{arXiv:1105.4172}.
\bibitem{ADH} A.~Auffinger, M.~Damron and J.~Hanson, \emph{50 years of first-passage percolation}, \href{https://arxiv.org/abs/1511.03262}{arXiv:1511.03262}.
\bibitem{
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:10:06</summary>

````text
<current_time_reminder>It is 2026-12-13 01:10:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:10:10*

````text
exec
let old=await eval(load('readEP'))('lattice.tex')
text(old.match(/\\title\{[\s\S]*?\n\\author/)[0])
await eval(load('ep'))("grep -E 'newlabel\\{(basic|freeapprox|planar|shift|erase|likelihood|nouse|drop|last|critical)\\}' checks/build/lattice.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

\title{Competition and the fluctuation scale\\on the square lattice}
\author
\newlabel{basic}{{2.1}{3}{Standard estimates and strict comparison}{equation.18}{}}
\newlabel{freeapprox}{{2.2}{5}{}{prop.35}{}}
\newlabel{planar}{{3.1}{6}{}{prop.43}{}}
\newlabel{shift}{{3.2}{7}{}{prop.45}{}}
\newlabel{erase}{{4.1}{8}{}{prop.48}{}}
\newlabel{likelihood}{{5.1}{9}{}{prop.53}{}}
\newlabel{nouse}{{5.2}{9}{}{prop.55}{}}
\newlabel{drop}{{5.3}{10}{}{prop.60}{}}
\newlabel{last}{{5.4}{11}{}{prop.66}{}}
\newlabel{critical}{{10.1}{20}{}{prop.116}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:10:10</summary>

````text
<current_time_reminder>It is 2026-12-13 01:10:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:10:28</summary>

**Selecting variable substeps**

**Bounding truncated skeleton counts**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:10:41</summary>

**Refining the trial function**

**Developing block upper bound**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:10:56</summary>

**Checking exponents for stability**

**Generalizing the exponent**

</details>

*Tool call — 2026-12-13 01:11:14*

````text
exec
await eval(load('epfile'))('checks/newangle.md',String.raw`IMPROVE ψ1 BY CHANGING Q exponents. Rewrite aperture v1 (currently γ=2/3,x^4/3,t power 5/9) after audit to γ=3/5, q(s,t,z)=s^{1/3} z+s^{8/15}|D|^{3/5} z^{7/10}, z=A x. Natural W_0=n^{2/3}√z, Q²≥z^{3/2}W. a(s)≤s^{1/6}log by Kesten log√(s x) (second q term x^.7 avoids if |D|≥ etc). Need x big D small by coarse probability tails at threshold C(√(n x) log(2n)+x) via fixed number k~x localized independent prescribed shorter segments with ψ1 √s and length cutoff C s (modify segment if rare, log mgf L2; upper), lower via ADH Gaussian. x≤n using prescribed (q large), Q=o(n), D≪n^{-c} even x→∞. B(v/x)=max(z^{7/10},z), unit threshold small exponent k^{1−(2/3)10/7}=k^1/21, large k^1/3, M^{7/9} replaced M^{max(1/3+1/4,8/15+7/40)=17/24} or M^.8. Width penalty coefficient. Then deduce full 3/2 tails at |D|≤H n^−1/3 via variable s=n/k≥1 and W_s=s u from symmetric excess s^1/3/s; k∼(deviation/n^1/3)^{3/2}. Upper independent colored localized chords; lower via BK all path pieces at first exit boxes scale s longitudinal, R w_s transverse. R large fixed ensures deterministic vertical excess R s^1/3 dominates entropy and exp error O(R^γ) via extension bounds. For many pieces deterministic total excess c R #−C R k, absorb all. Few (≤C k) use true supporting tilt and threshold large C k s^1/3. Gives e^−ck. Can even get near-ray n|t−t0|² deterministic plus optimal shape tails.`,">>")
let old=await eval(load('readEP'))('lattice.tex')
await eval(load("apnote"))(old.slice(old.indexOf("\\begin{thebibliography}"),old.indexOf("\\bibitem{ABI}"))+String.raw`\bibitem{lat} \emph{Competition and the fluctuation scale on the square lattice}, companion research draft.
\end{thebibliography}
\end{document}`)
await eval(load('compileEP'))('aperture')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:



Pages:           18
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
603:Overfull \hbox (18.31573pt too wide) detected at line 216

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:11:16</summary>

````text
<current_time_reminder>It is 2026-12-13 01:11:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:11:19*

````text
exec
await eval(load("ep"))("sed -n '209,221p' aperture.tex; sed -n '596,615p' checks/build/aperture.log; df -h . | tail -1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\subsection{Contacts for ordered families}

Use
\[
 A_1(x)=\min_{i\in I}\{G_1(i)+d(s_i,x)\},\qquad
 A_2(x)=\min_{i\in I}\{G_2(i)+c+d(s_i,x)\},\qquad
 D(x)=\min(A_1(x),A_2(x)).
\]
Write~$U=U_I(c)$. A strict type at a vertex means that one family is strictly earlier there. Along a minimizing prefix to that vertex from the earlier family, every vertex has that strict type. For almost every~$c$, almost surely there are no ties between types anywhere. Every start of a first-type prefix is below every start of a second-type prefix, since a used offer must be preferred at its vertex and~$G_1-G_2$ is strictly increasing.

As in~\cite[Section~3]{lat} let a contact at~$p$ with allowance~$h\ge1$ be the event
\begin{equation}\label{meet}
 E_p(h,c)=\{D(p)+V(p)\le U+h,\quad
File: ts1lmr.fd 2009/10/30 v1.6 Font defs for Latin Modern
)
LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <10.95> on input line 66.
 [1

{/var/lib/texmf/fonts/map/pdftex/updmap/pdftex.map}] [2] [3] [4]
Overfull \hbox (18.31573pt too wide) detected at line 216
\OML/lmm/m/it/10.95 A[]\OT1/lmr/m/n/10.95 (\OML/lmm/m/it/10.95 x\OT1/lmr/m/n/10
.95 ) = []\OMS/lmsy/m/n/10.95 f\OML/lmm/m/it/10.95 G[]\OT1/lmr/m/n/10.95 (\OML/
lmm/m/it/10.95 i\OT1/lmr/m/n/10.95 ) + \OML/lmm/m/it/10.95 d\OT1/lmr/m/n/10.95 
(\OML/lmm/m/it/10.95 s[]; x\OT1/lmr/m/n/10.95 )\OMS/lmsy/m/n/10.95 g\OML/lmm/m/
it/10.95 ;  A[]\OT1/lmr/m/n/10.95 (\OML/lmm/m/it/10.95 x\OT1/lmr/m/n/10.95 ) = 
[]\OMS/lmsy/m/n/10.95 f\OML/lmm/m/it/10.95 G[]\OT1/lmr/m/n/10.95 (\OML/lmm/m/it
/10.95 i\OT1/lmr/m/n/10.95 ) + \OML/lmm/m/it/10.95 c \OT1/lmr/m/n/10.95 + \OML/
lmm/m/it/10.95 d\OT1/lmr/m/n/10.95 (\OML/lmm/m/it/10.95 s[]; x\OT1/lmr/m/n/10.9
5 )\OMS/lmsy/m/n/10.95 g\OML/lmm/m/it/10.95 ;  D\OT1/lmr/m/n/10.95 (\OML/lmm/m/
it/10.95 x\OT1/lmr/m/n/10.95 ) = [](\OML/lmm/m/it/10.95 A[]\OT1/lmr/m/n/10.95 (
\OML/lmm/m/it/10.95 x\OT1/lmr/m/n/10.95 )\OML/lmm/m/it/10.95 ; A[]\OT1/lmr/m/n/
10.95 (\OML/lmm/m/it/10.95 x\OT1/lmr/m/n/10.95 ))\OML/lmm/m/it/10.95 :
/dev/md2        1.9T  1.7T  100G  95% /

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:11:19</summary>

````text
<current_time_reminder>It is 2026-12-13 01:11:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:11:28*

````text
exec
await eval(load('epedit'))("aperture.tex",s=>s.replace(String.raw`Use
\[
 A_1(x)=\min_{i\in I}\{G_1(i)+d(s_i,x)\},\qquad
 A_2(x)=\min_{i\in I}\{G_2(i)+c+d(s_i,x)\},\qquad
 D(x)=\min(A_1(x),A_2(x)).
\]`,String.raw`Put~$D(x)=\min(A_1(x),A_2(x))$ with
\[
 A_1(x)=\min_{i\in I}\{G_1(i)+d(s_i,x)\},\qquad
 A_2(x)=\min_{i\in I}\{G_2(i)+c+d(s_i,x)\}.
\]`))
await eval(load('compileEP'))('aperture')
store("epfreeze",`async (n,v)=>await eval(load("ep"))("cp "+n+".tex checks/"+n+"-v"+v+".tex; sha256sum "+n+".{tex,pdf} > checks/"+n+"-v"+v+".sha256; python3 checks/inspect_growth.py checks/"+n+"-v"+v+".tex > checks/"+n+"-v"+v+".inventory; head -6 checks/"+n+"-v"+v+".inventory")`)
await eval(load('epfreeze'))("aperture",1)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.1 seconds
Output:


Pages:           18
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

aperture-v1.tex 12ef531efca6938e20f889a26060d22fb82ef6f63bdd0a712ede98b527dc7607
inventory 61214 647
missing [] multiple []
cites Counter({'lat': 23, 'AB': 2, 'AB,lat': 1})
markers ['draft', 'Proposed', 'draft', 'draft', 'gap', 'gap', 'draft']
68-82 \section{Result and plan of the proof} 

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:11:29</summary>

````text
<current_time_reminder>It is 2026-12-13 01:11:29 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:11:33 UTC

The [weaker-curvature draft](/home/scott/FPP-exponents/endpoint/aperture.pdf) now gives the proposed \(n^{1/3}\) upper bound. Its proof cuts a path whenever it moves too far in either coordinate, so a short steep section can’t pass untested. I’ll try to strengthen the tail estimate and check whether the argument can use just the lower curvature bound.

*Tool call — 2026-12-13 01:11:37*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`aperture.tex/pdf v1 18p 61214 chars complete proposed proof. Need own audit and upgrade, see prior. Contact extension referenced lattice.tex exactly. Includes old AB strict cone. Remaining no upper work may be possible via improved universal J direct proof or entropy approach. Repo untouched.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:11:37</summary>

````text
<current_time_reminder>It is 2026-12-13 01:11:37 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:11:54</summary>

**Checking projection invariance**

**Checking the entropy proof**

</details>

*Tool call — 2026-12-13 01:11:57*

````text
exec
await eval(load('ep'))("grep -nE '5/9|8/9|4/3|2/3|9/8|3/4|7/9|1/9|4/9|1/8|1/4|1/6|z\\^2|z\\^\\{|x\\^|3/9|bounded~\\$x|sumtail|sqrt r|sqrt n' aperture.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

87: C\left(n^{1/3} x^{4/3}+n^{5/9}|t-t_0|^{2/3}x^{8/9}\right)\right)
90:Here and throughout~$n$ is integral. In particular, if~$|nt-nt_0|\le H n^{2/3}$ then
92: \Var T(0,(n,nt))\le C_H n^{2/3},\qquad
299: \E T(0,z)-\mu(z)\le C\sqrt r\log(2+r),\qquad
300: \ps{T(0,z)-\E T(0,z)}\le C\sqrt r,
307:For~$|\lambda|\le c_2/\sqrt r$ this bounds the logarithm of the moment generating function at~$\lambda$ by twice its value at~$\lambda/2$ plus~$C r\lambda^2$. Iteration proves the assertion.
311: q(s,t,z)=s^{1/3}z^{4/3}+s^{5/9}|t-t_0|^{2/3}z^{8/9}.
317:The infimum is admissible by continuity from below of probabilities. By~\eqref{basic}, $a(s)\le C s^{1/8}\log^{3/4}(2+s)$. Suppose~$a(s)$ is unbounded. Then there are arbitrarily large records~$n$ with~$A=a(n)\to\infty$ such that
319: a(s)\le A\max(1,(s/n)^{1/4}) \qquad(s\ge1).
321:Indeed, starting from any running maximum, maximize~$a(s)/s^{1/4}$ at or beyond it, using decay at infinity. At such~$n$ take~$t,x$ witnessing failure with~$A/2$. Write
332:One has~$x=o(\sqrt n)$, $Q=o(n)$, $D=o(1)$ and
334: W\le C Q^2/z^2,\qquad
335: n^{5/9}(D+W/n)^{2/3}z^{8/9}\le C Q.
337:When~$x$ stays bounded, $D\le n^{-c_1}$ and~$Q\le C\sqrt n\log n$ for large~$n$.
341:By~\eqref{basic} and~\eqref{fail}, $Q\le C\sqrt n(\log(2+n)+x)$. For~$x\ge\log(2+n)$ comparison with the first term of~\eqref{Q} gives~$x\le C\sqrt n/A^4$. Comparison with the second then gives~$D^{2/3}\le C A^{-8/9}(x/\sqrt n)^{1/9}$. For smaller~$x$ the second term gives~$D\le C n^{-1/12}\log^{3/2}(2+n)$. For~\eqref{size} set~$Q_0=n^{1/3}z^{4/3}$ and~$W_0=\sqrt{n Q_0}$. Then
343: Q=Q_0(1+(nD/W_0)^{2/3}),\qquad Q_0^2=z^2 W_0.
385:For~$v>0$ define~$B(v)=\max(v^{8/9},v^{4/3})$. By~\eqref{trial}, \eqref{reg}, \eqref{size} and~\eqref{width}, for a fixed pair with displacement~$(r,y)$, $nr\ge1$ and absolute physical slope at most two, the error from~$\mu$ in units of~$Q$ is at most
389: &+(r^{5/9}+r^{-1/9}|y|^{2/3})\max(1,r^{2/9})\Big)
392:except on an event of probability~$\le e^{-v}$, for~$v\ge1$. Indeed the physical slope differs from~$t$ by~$u y/r$ and~$u\le C W/n$. In particular the factor in parentheses is~$O(r^{1/3})$ for~$0<r\le1$ and~$|y|\le C r$, and~$O(M^{7/9})$ when~$1\le r\le C M$, $|y|\le C M$, $M\ge1$. In the latter observation use~$-1/9+2/9=1/9$. Constants in~\eqref{pair} do not use a bound on~$x$.
405:Subdivide the square dyadically in both variables. At depth~$j$ assign to each subsquare its center moved back by~$a 2^{-j}$ in time, so the root is the anchor. Round to lattice sites. Follow the nested chain for each point until~$na2^{-j}$ is between a large fixed constant and twice that constant. The displacements before rounding have time comparable to~$a2^{-j}$ and transverse component of absolute value~$\le C\theta a 2^{-j}$ at a parent of depth~$j$. In particular~\eqref{coerc} gives reduced shape cost at most~$C\theta a2^{-j}$. Rounding adds~$O(1/Q)$ per piece by Lipschitz continuity of~$\mu$ and bou
… [6306 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:11:57</summary>

````text
<current_time_reminder>It is 2026-12-13 01:11:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:12:28*

````text
exec
let f='aperture.tex';let s=await eval(load('readEP'))(f);let r=String.raw
s=s.replaceAll("x^{4/3}","x").replaceAll("8/9","7/10").replaceAll("9/8","10/7").replaceAll("5/9","8/15").replaceAll("7/9","17/24").replaceAll("-1/9","-1/15").replaceAll("2/9","7/40").replaceAll("2/3}x^{7/10}","3/5}x^{7/10}").replaceAll("2/3}z^{7/10}","3/5}z^{7/10}").replaceAll("z^{4/3}","z").replaceAll("v^{4/3}","v").replaceAll("(j+1)^{4/3}","(j+1)").replaceAll("A^{4/3} v","A v").replaceAll("(nD/W_0)^{2/3}","(nD/W_0)^{3/5}").replaceAll("z^2 W_0","z^{3/2} W_0").replaceAll("Q^2/z^2","Q^2/z^{3/2}").replaceAll("r^{1/3}\\max(1,r^{1/3})","r^{1/3}\\max(1,r^{1/4})").replaceAll("-1/15+7/40=1/9","-1/15+7/40=13/120").replaceAll("|y|^{2/3}","|y|^{3/5}").replaceAll("|d-e|^{2/3}","|d-e|^{3/5}").replaceAll("|z'|^{2/3}","|z'|^{3/5}").replaceAll("k^{1/4}x","k^{1/21}x").replaceAll("(k^{1/3}u_i)^{3/4}","k^{1/3}u_i").replaceAll("Otherwise use subadditivity of the power~$3/4$ on the larger terms.","Otherwise sum the linear terms, obtaining a power~$1/3$ of~$k$.").replaceAll("s^{1/8}\\log^{3/4}","s^{1/6}\\log").replaceAll("x=o(\\sqrt n)","x=o(n)")
let a=s.indexOf("We record explicitly"),b=s.indexOf("For~$s\\ge1$ and~$z\\ge1$ put")
s=s.slice(0,a)+r`For clarity we record the concentration estimates needed here. With~$r=|z|\ge1$,
\begin{align}
 0\le \E T(0,z)-\mu(z)&\le C\sqrt r\log(2+r),\nonumber\\
 \PP\big(|T(0,z)-\E T(0,z)|>C(\sqrt{rv}+v)\big)&\le e^{-v}\qquad(v\ge1).
 \label{basic}
\end{align}
The first is the usual nonrandom error bound in~\cite{AB,lat}. Here is the entropy argument for the second. Restrict to paths with at most~$\lceil C_1 r\rceil$ edges, and write~$T_*$ for this minimum. This changes the cost with probability at most~$C e^{-c_1 r}$ by the prescribed path and length bounds of~\cite[Section~2]{lat}. Moreover the change is dominated by the cost on a prescribed path with at most~$2r$ edges. Thus its tail satisfies the second estimate of~\eqref{basic} up to changes of constants, using the exponential tail on that path above~$C r$.

For~$Z=e^{\lambda T_*}$ denote by~$Z^i$ the version with edge~$i$ independently resampled. By entropy tensorization and conditional Jensen,
\[
 \operatorname{Ent}(Z)
 \le\tfrac12\E\sum_i (Z^i-Z)(\log Z^i-\log Z)
 \le C r\lambda^2 \E Z
 \qquad(|\lambda|\le c_1).
\]
Here~$\operatorname{Ent}(Z)=\E[Z\log Z]-\E[Z]\log\E[Z]$. For the last inequality, by exchangeability use just the terms with~$T_*^i>T_*$. They require an edge on a chosen old minimizing path, and the increase is bounded by the independent fresh weight~$\sigma_i$. Each product is at most~$Z\lambda^2\sigma_i^2 e^{|\lambda|\sigma_i}$, before using that path indicator. This proves the estimate by~\eqref{W}. Integrating the derivative of~$\lambda^{-1}\log\E Z$ from zero gives~$\log \E e^{\lambda(T_*-\E T_*)}\le C r\lambda^2$ for either sign of~$\lambda$. This proves~\eqref{basic}.

`+s.slice(b)
a=s.indexOf("By~\\eqref{basic} and~\\eqref{fail}");b=s.indexOf("For~\\eqref{size} set",a)
s=s.slice(0,a)+r`By~\eqref{basic} and~\eqref{fail},
\[
 Q\le C(\sqrt n\log(2+n)+\sqrt{nx}+x).
\]
The term~$x$ on the right can be absorbed for large~$n$ by the first term of~\eqref{Q}. Thus~$x\le C(n^{1/6}\log(2+n)+n^{1/3})$ and~$Q=o(n)$. The second term of~\eqref{Q} gives~$D^{3/5}\le C n^{-1/30}\log(2+n)$ since~$x^{1/2}\le x^{7/10}$. `+s.slice(b)
await eval(load("epfile"))(f,s.trimEnd(),">")
await eval(load("ep"))("grep -nE '8/15|2/3|7/10|1/15|4/3|7/40|17/24|1/21|10/7' aperture.tex | cut -c1-210")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


87: C\left(n^{1/3} x+n^{8/15}|t-t_0|^{3/5}x^{7/10}\right)\right)
90:Here and throughout~$n$ is integral. In particular, if~$|nt-nt_0|\le H n^{2/3}$ then
92: \Var T(0,(n,nt))\le C_H n^{2/3},\qquad
316: q(s,t,z)=s^{1/3}z+s^{8/15}|t-t_0|^{3/5}z^{7/10}.
340: n^{8/15}(D+W/n)^{3/5}z^{7/10}\le C Q.
350:The term~$x$ on the right can be absorbed for large~$n$ by the first term of~\eqref{Q}. Thus~$x\le C(n^{1/6}\log(2+n)+n^{1/3})$ and~$Q=o(n)$. The second term of~\eqref{Q} gives~$D^{3/5}\le C n^{-1/30}\log(2
394:For~$v>0$ define~$B(v)=\max(v^{7/10},v)$. By~\eqref{trial}, \eqref{reg}, \eqref{size} and~\eqref{width}, for a fixed pair with displacement~$(r,y)$, $nr\ge1$ and absolute physical slope at most two, the err
398: &+(r^{8/15}+r^{-1/15}|y|^{3/5})\max(1,r^{7/40})\Big)
401:except on an event of probability~$\le e^{-v}$, for~$v\ge1$. Indeed the physical slope differs from~$t$ by~$u y/r$ and~$u\le C W/n$. In particular the factor in parentheses is~$O(r^{1/3})$ for~$0<r\le1$ and
414:Subdivide the square dyadically in both variables. At depth~$j$ assign to each subsquare its center moved back by~$a 2^{-j}$ in time, so the root is the anchor. Round to lattice sites. Follow the nested cha
440: C_{k,C_0,d} \exp(-c(C_0,d) k^{1/21}x)
444: c_1 x\min\{(k^{1/3}u_i)^{10/7},k^{1/3}u_i\}.
446:It is legitimate to take the corresponding~$v\ge1$ since~$x\to\infty$ at fixed~$k$. If at least~$d/4$ comes from~$k^{1/3}u_i\le1$, use convexity of the power~$10/7$ on at most~$C_0k$ terms. Otherwise sum th
472: -(r'+3)-C (M+3)^{17/24}.
621: \limsup_{n\to\infty}\E Y_k\le C(kh)^{17/24},
634:Using uniform integrability,~\eqref{sublinear} implies~$k(H(0)-2M\lambda)\le C(kh)^{17/24}$. This proves~\eqref{value} on letting~$k$ tend to infinity.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:12:29</summary>

````text
<current_time_reminder>It is 2026-12-13 01:12:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:12:32*

````text
exec
await eval(load("ep"))("sed -n '346,355p;396,401p;414,417p' aperture.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

By~\eqref{basic} and~\eqref{fail},
\[
 Q\le C(\sqrt n\log(2+n)+\sqrt{nx}+x).
\]
The term~$x$ on the right can be absorbed for large~$n$ by the first term of~\eqref{Q}. Thus~$x\le C(n^{1/6}\log(2+n)+n^{1/3})$ and~$Q=o(n)$. The second term of~\eqref{Q} gives~$D^{3/5}\le C n^{-1/30}\log(2+n)$ since~$x^{1/2}\le x^{7/10}$. For~\eqref{size} set~$Q_0=n^{1/3}z$ and~$W_0=\sqrt{n Q_0}$. Then
\[
 Q=Q_0(1+(nD/W_0)^{3/5}),\qquad Q_0^2=z^{3/2} W_0.
\]
Substitution proves both bounds.
\end{proof}
 C B(v/x)\Big(
 &r^{1/3}\max(1,r^{1/4})\nonumber\\
 &+(r^{8/15}+r^{-1/15}|y|^{3/5})\max(1,r^{7/40})\Big)
 \label{pair}
\end{align}
except on an event of probability~$\le e^{-v}$, for~$v\ge1$. Indeed the physical slope differs from~$t$ by~$u y/r$ and~$u\le C W/n$. In particular the factor in parentheses is~$O(r^{1/3})$ for~$0<r\le1$ and~$|y|\le C r$, and~$O(M^{17/24})$ when~$1\le r\le C M$, $|y|\le C M$, $M\ge1$. In the latter observation use~$-1/15+7/40=13/120$. Constants in~\eqref{pair} do not use a bound on~$x$.
Subdivide the square dyadically in both variables. At depth~$j$ assign to each subsquare its center moved back by~$a 2^{-j}$ in time, so the root is the anchor. Round to lattice sites. Follow the nested chain for each point until~$na2^{-j}$ is between a large fixed constant and twice that constant. The displacements before rounding have time comparable to~$a2^{-j}$ and transverse component of absolute value~$\le C\theta a 2^{-j}$ at a parent of depth~$j$. In particular~\eqref{coerc} gives reduced shape cost at most~$C\theta a2^{-j}$. Rounding adds~$O(1/Q)$ per piece by Lipschitz continuity of~$\mu$ and boundedness of the coefficients. Take the stopping constant large enough for the physical slopes after rounding to have absolute value below two, since~$t\to t_0$ and~$u\to0$. In~\eqref{pair} the extra transverse displacement from rounding is~$O(1/w)$. This term also gives a bound~$C (a2^{-j})^{1/3}B(v/x)$. Indeed one may use the second term of~\eqref{Q} directly for the extra slope~$O((na2^{-j})^{-1})$, giving~$C(na2^{-j})^{-1/15} z^{7/10}/Q\le C(a2^{-j})^{1/3}$ before the factor~$B$.

Use~\eqref{pair} with~$v+C_1(j+1)$ for the~$O(4^{j+1})$ pairs at this depth. The bound sums to~$C a^{1/3} B(v/x)$ since~$B((v+C_1(j+1))/x)\le C(j+1)B(v/x)$. The last bounded physical distances can be connected by prescribed paths for cost~$C(v+\log(2+n))$ simultaneously outside probability~$C e^{-v}$, by~\eqref{W}. This and the rounding errors divided by~$Q$ are absorbed for all large~$n$, since~$Q B(v/x)\ge n^{1/3} A v$. Summing the deterministic errors proves~\eqref{connector}. Time reversal with negation of the transverse displacement proves the other orientation.
\end{proof}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:12:32</summary>

````text
<current_time_reminder>It is 2026-12-13 01:12:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:13:12*

````text
exec
let tail=String.raw`
\section{A stronger tail at the central scale}

\begin{thm}\label{tails}
Under the assumptions of Theorem~\ref{main} one has, for~$nt\in\Z$, $|t|\le2$, $n\ge1$ and~$u\ge1$,
\begin{align}
 &\PP\left(\left|T(0,(n,nt))-ng(t)\right|>
 C n |t-t_0|^2+u n^{1/3}\right)\nonumber\\[-.25em]
 &\hspace{35mm}\le C\exp\left(-c_1\min(u^{3/2},u n^{1/3})\right).
 \label{mtails}
\end{align}
\end{thm}

\begin{proof}
Use a length~$s\ge s_0$ with~$s\le n$, such that~$D=|t-t_0|\le s^{-1/3}$. Take~$s$ real. Use the coordinates, secant and reduced shape of~\eqref{sym}--\eqref{coerc} with~$s$ in place of~$n$ and~$Q_s=s^{1/3}$ in place of~$Q$, writing~$w_s$ for the width. Then~$c_1 s^{1/3}\le w_s\le C s^{2/3}$ by~\eqref{width}. Write~$k=n/s$. We prove
\begin{equation}\label{bigtail}
 \PP\big(|T(0,(n,nt))-ng(t)|>C_0 k s^{1/3}\big)
 \le C e^{-c_1 k}.
\end{equation}

The upper bound follows by cutting the prescribed chord into~$\lfloor k\rfloor$ equal lengths up to rounding. By~\eqref{goal}, the free errors from~$\mu$ in units of~$s^{1/3}$ have uniformly bounded exponential norm. So do the errors with the paths restricted to balls of radius~$C s$ about their initial vertices. Indeed the restriction increases the cost only on an event of probability~$C e^{-c_1 s}$, and the prescribed path bound controls all deviations beyond~$C s$ in physical units. The restricted costs are independent within each of a bounded number of classes. Use H\"older and the exponential Markov inequality, increasing~$C_0$ to include the bounded rounding errors per step.

For the lower bound we repeat the stopping construction of Section~\ref{large} with fixed step size in the present coordinates. Fix a large constant~$R$. Stop the self-avoiding geodesic successively at the first vertex where the absolute longitudinal displacement is at least one or the absolute transverse displacement is at least~$R$. Include a possible final short piece. This time there is no cap on the number of pieces. Use a grid of cells of side~$\epsilon$ in both coordinates, with~$\epsilon$ sufficiently small and fixed independently of~$R$. There are at most~$(C R)^m$ lists of cell labels of length~$m$ after the initial label, since each step changes the coordinates by at most~$1+o(1),R+o(1)$ as~$s_0$ increases.

For each pair of cells in a step, writing~$r$ for the actual longitudinal displacement in scaled units, the following bounds hold up to random deficits:
\begin{enumerate}
\item the reduced cost using~$p_*$ is at least zero,
\item on a full piece, the reduced cost using~$p$ is at least~$c_2 R-C_2 R r$.
\end{enumerate}
Each nonnegative deficit, taken as a supremum of the requisite shortfall over possible pairs of vertices, has exponential norm at most~$C R^{3/5}$, with~$C$ independent of~$R$ for sufficiently large~$s_0$ after~$R$.

Here are the details. For cell centers with time displacement below~$-1/20$, nonnegativity suffices since~$R w_s=o(s)$ at fixed~$R$. Otherwise extend by~$1/20$ on either side as in~\eqref{extend}. The two short connectors have uniformly bounded upper errors in exponential norm in the present units by the dyadic proof of Lemma~\ref{connect} using~\eqref{goal}. The longer chord has physical length comparable to~$s$ with absolute slope differing from~$t$ by at most~$C R s^{-1/3}$. Thus its error from the norm in units of~$s^{1/3}$ has exponential norm at most~$C R^{3/5}$ by~\eqref{goal}. This gives the first assertion by the support bound. For the second, if~$r\le1/3$ the transverse change in a full piece is at least~$R$ in absolute value, in the case requiring extension. The shape lower bound after extension is at least~$R-C\epsilon$ by~\eqref{coerc}. For~$r>1/3$ use the uniform lower bound~$-2$ on the extended shape. This proves both estimates including the stated errors.

For a fixed list let~$S_m$ be the sum of the positive shortfalls along the actual pieces from the corresponding lower estimates, using just one of the two rules. For any~$b>0$ the probability of such a path on this list with~$S_m>b$ is at most
\[
 C^m\exp(-c_3 b/R^{3/5}).
\]
To see this, round each shortfall down in units~$C R^{3/5}$ to the largest strictly smaller nonnegative integer, using zero also at zero. Joint positive thresholds give disjoint occurrences of cheap path events by the actual pieces. The probability for a given vector of integers is at most~$C^m$ times the exponential of minus their sum, by the preceding bounds and the van den Berg--Kesten inequality. Reserve half the exponent to sum over vectors, allowing a rounding loss of one per piece.

When~$m\ge C_3 k$ with~$C_3$ sufficiently large, the second estimates on the full pieces have sum at least~$c_4 R m$ since their total longitudinal displacement is at most~$k+2$. A possible last short piece has lower bound~$-C R$ up to the same type of error by the first estimate and~\eqref{coerc}. Thus even to have total reduced cost negative requires~$S_m\ge c_5 R m$. Fix~$R$ large enough that~$c_3 c_5 R^{2/5}$ pays for the list count, the factor~$C^m$ and the geometric sum. For~$m<C_3 k$ use the first estimates. A lower deviation as in~\eqref{bigtail} requires~$S_m>C_0 k$. Choose~$C_0$ sufficiently large after~$R$. Summing gives~\eqref{bigtail}.

Finally take~$s$ such that~$C_0 n s^{-2/3}=C nD^2+u n^{1/3}$, clamping at~$n$ for small deviations. The requirement~$D\le s^{-1/3}$ holds if~$C\ge C_0$, and the estimate is trivial after a constant adjustment when~$u$ is bounded. If the proposed~$s$ is below~$s_0$, the threshold is at least a fixed multiple of~$n$ and~\eqref{basic} gives the claimed tail, increasing constants for bounded~$n$. This proves~\eqref{mtails}.
\end{proof}
`
await eval(load('epedit'))("aperture.tex",s=>s.replace("\\begin{thebibliography}",tail+"\n\\begin{thebibliography}").replace("Here and throughout~$n$ is integral.","Here and throughout~$n$ is integral.").replace("For~$\\delta=1$,","Theorem~\\ref{tails} below also gives a tail with exponent~$3/2$ for moderate devi
… [92 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:


Pages:           20
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:13:14</summary>

````text
<current_time_reminder>It is 2026-12-13 01:13:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:13:20*

````text
exec
await eval(load('epfreeze'))("aperture",2)
await eval(load("epfile"))('checks/newangle.md',String.raw`aperture v2 frozen 20pp: exponent changes done γ=3/5. Strong coarse Gaussian via elementary tensorization by resampling restricted to C n edges (entropy E exp). Variable k amplification done. Need own audit and next steps.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

aperture-v2.tex fbb41bf6815ba247f1155ef8d8d7e6032d5b4967918577d3e897c60f70779a3d
inventory 67283 701
missing [] multiple []
cites Counter({'lat': 23, 'AB': 2, 'AB,lat': 1})
markers ['draft', 'Proposed', 'draft', 'draft', 'gap', 'gap', 'proposed', 'draft']
68-82 \section{Result and plan of the proof} 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:13:20</summary>

````text
<current_time_reminder>It is 2026-12-13 01:13:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:13:43</summary>

**Verifying aperture consistency**

**Checking penalized-minimum bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:13:59</summary>

**Checking tail-test exponents**

**Checking negative-tail bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:14:09</summary>

**Testing angular bootstrapping**

</details>

*Tool call — 2026-12-13 01:14:36*

````text
exec
await eval(load('epfile'))('checks/aperture-check.md',String.raw`# Endpoint penalties, first private check
Own review only, no subagents. v1 and v2 inventories. All assessments conditional on inputs from lattice.tex. No new gaps located on first review.

* v2: entropy tensorization of e^{λ T_*} works for both signs under exponential moment of fresh edge and a deterministic length cutoff. Error tail on truncation via Kesten and prescribed paths. (G) gives strict vertical gap, slope Hölder on neighboring subgradients relative central. Direction recursion power feasible exactly γ δ>1 and γ a*<1, hence δ>1/2. For parent chord upper need R^{a*} log R, obtained by chaining at distances from endpoint growing by fixed fraction. Length test C(|y−x|+R^a*) keeps pieces inside faces even with lattice rounding. 
* Multiple initial offers order by strict signs and same family cost profiles. Exterior extensions disjoint even if both origins for either family differ. Initial erasure: if either origin within fixed multiple of R, all others close by base Lipschitz gap. Threshold deterministic near p for fixed c. If p near end of interval sum crude O(R^3), otherwise starts beyond threshold on both sides within I. Opposite-type route requires paying vertical separation with strict margin under fresh filling by old regularity and bypass. No assumption of exact independence conditional on chosen minimizer. 
* Record λ exponent a(s)≤s^1/6 log, selecting maximizer a(s)/s^1/4 beyond running record valid. V2 Q with γ=.6, growth exponent .7 in x, D≤n^-1/18 log^{5/3}, widths algebra Q²/W0=z^{3/2}. Bounds on P have r exponents r^1/3 and r^8/15 plus large r powers .25 and .175, largest 17/24. Anchor rounding f term O(Q^-1), no uniform modulus needed since subtract true physical norm. 
* Large-x proof using BK for decreasing thresholds on full pieces. For capped number of pieces remaining displacement r' may be negative but bounded by M+2. Strongly backward actual cost−linear is positive large. Other remainder extended by two unit lengths, reduced shape ≥−(r'+3), +C1 r' from previous pieces absorbs. Tail loss power M^17/24. Small values in sum estimates give k^{1−20/21}=k^1/21 and large values k^1/3, sufficient at fixed k. 
* Localization using unrestricted lower even if optimizing strip path chosen adaptively. Extension along t gives shape ≥|Y−X|−2h−C for arbitrary cells; coefficient grows only 3/5 power of transverse displacement. Large physical displacements use original support at t0 with linear angular gap and p→b0. All tails summable even after including penalty weight for unbounded starts and ends. 
* Derivative identity: perturb G1,G2 by shifts ±ρ on normalized start coordinate. The indicator limit P1<r uses r continuous and independent after recovering P_i by partials. Shift either way in lattice gives inverse cost-Q product w/(ρQ²)→0. End reversal with π yields gradient signs reversed as in text. Stationarity gives E sum=0 and the two identities yield square expectation zero. Limit deterministic due clip to fixed diagonal window about chord followed by comparison after far spatial shift. Monge by planar crossing, persists under kernel infimal composition and implies convexity. Long chord pressure uses free path cuts in bounded spatial windows, and free-vs-strip approximation by cone direction at prescribed vertex pairs. Estimate at kh has genuinely sublinear exponent 17/24. Endcaps on either side evaluated after taking M large and λ small. 
* Tail upgrade variable s: use uniform s→∞ estimates from already proved theorem, no moving limiting windows. BK geometric sum needs R^{2/5} rate >log R from spatial label count. One last possibly shorter piece absorbs O(R) via slope change p to p*. Clarify full-piece tests when taking all endpoints in cells and rounding thresholds. Further self review and PDF checks remain.`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:14:36</summary>

````text
<current_time_reminder>It is 2026-12-13 01:14:36 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:14:44 UTC

The [updated draft](/home/scott/FPP-exponents/endpoint/aperture.pdf) now includes exponential moments and a \(3/2\) moderate-deviation exponent. The remaining use of upper shape regularity is geometric. It keeps an optimal path inside a thin region where changing a few weights is affordable. I’ll try to replace that step with a direct estimate on the path.

<details><summary>Reasoning summary — 2026-12-13 01:15:08</summary>

**Reconsidering strip comparison**

**Bounding angular drift**

**Testing curvature-based angle bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:15:23</summary>

**Determining tube-width rate**

**Constructing transcript-based modification**

**Verifying geodesic-tail recovery**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:15:30</summary>

**Checking modification bound**

</details>

*Tool call — 2026-12-13 01:15:33*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`Idea exact-path surgery: Decrease weights along *chosen optimal tail* from p to terminal only. Chosen tail remains minimizing with fixed tie rule after lowering any subset, so for fixed p can recover tail from new field, no path entropy. Even if targeting one color old labels for nouse not recoverable, dominate by all-edge decrease min/scale on known recovered tail, costing e^{C h} via probability α=h/ℓ over length ℓ. Need overcome erasure of rare stretching low segments when J(Cℓ)≈e^{C'ℓ} or avoid erasure by ranking time by # improvable edges.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:15:33</summary>

````text
<current_time_reminder>It is 2026-12-13 01:15:33 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:15:54</summary>

**Exploring far-tail modification**

**Testing bad-patch erasure bounds**

**Refining uniform J bound**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:16:17</summary>

**Checking J shape regularity**

**Deriving fixed-tilt J inequality**

**Refining entropy geometry**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:16:30</summary>

**Decomposing events via paths**

**Controlling selected-path bias**

**Thinning unused path regions**

</details>

*Tool call — 2026-12-13 01:16:38*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`Idea likelihood selected-path conditioning: after fixing geodesic tree of D prefixes to p,witnesses and V and short witness paths, the remaining weights are conditionally biased upward (increasing event all competitors more expensive; U lower constraint from D+V−h). Predictable sequence of scores f(old weight) decreasing for downward tilt exhibits nonpositive drift by Harris on unselected edges, even conditional on selected path values. Selected edges contribute O(h) to score; goal charge o(h).`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:16:38</summary>

````text
<current_time_reminder>It is 2026-12-13 01:16:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:16:48*

````text
exec
await eval(load('ep'))("sed -n '145,185p;250,320p' checks/references/strict.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Excluding a corner. Suppose two distinct extreme supporting functionals f− , f+ touch the
norm in a direction u, and let f = (f− + f+ )/2. Their gap gives a linear penalty for transverse
motion. Part I turns this penalty into a positive excess over f for every sufficiently long simple
path, contradicting the shape theorem along u.
     First, a crossing confined to a long narrow strip is unlikely to save a fixed multiple of the strip
width over either extreme support. Otherwise independent parallel trials, connected using one-sided
first-order contact with the norm, would yield macroscopic travel below that support. Second, a
finite-region change of measure produces characteristic lengths L for widths s, with L/s → ∞ and
L ≤ s3 . Nested grids then extend the crossing estimate to arbitrary endpoints, with a summable
cost. Third, every cheap path chunk contains a witness for a rare decreasing event. The van den
Berg–Kesten inequality [32], applied to disjoint edge witnesses, handles repeated visits to the same
coarse box and yields a bound for all long simple paths at once. The counting builds on Kesten’s
rectangle itineraries and crossing-multiplicity estimates [22, Section 3]; here the local witnesses
certify negative excess relative to a supporting functional.
     The Gamma extension is built into this proof. Its distributional inputs are exponential tails
for short coordinate paths, a continuous quantile representation for the witness inequality, and an


                                                   4
exact likelihood calculation: scaling one Gamma weight by 1 − δ gives likelihood second moment
(1 − δ 2 )−κ . Scaling O(ns) weights with δ of order s/n has bounded second moment when n = s3 .
No differentiability or curvature estimate for µ enters these inputs.

Excluding a flat face. Under a hypothetical flat face, the stationary cocycle construction of
Damron and Hanson [9] supplies an additive random function B(x, y), with mean the supporting
functional and with |B(x, y)| ≤ T (x, y). Thus a path from x to y has nonnegative defect τ (P ) −
B(x, y). Part II considers local random paths, called roads, tracking two directions near the ends
of the face. At lattice scale n, let b(n) be the infimum of a common upper bound for their mean
defect per period. A local perturbation gives b(n) ≥ c0 > 0. The main construction gives a fixed
integer D and ρ < 1 such that
                                           b(Dn) ≤ ρb(n).
Iteration contradicts the positive lower bound.
     A finite-cell projection constructs local endpoint potentials approximating increments of the
generally nonlocal cocycle; interpolation controls every possible attachment in a bounded road in-
terval (Section 10). A physical routing argument bounds the savings obtainable from a selected
collection of local shortcuts (Proposition 13.5). An area-preserving deformation then controls those
savings along paths concentrated near an extr
… [4353 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:16:48</summary>

````text
<current_time_reminder>It is 2026-12-13 01:16:48 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:17:12</summary>

**Developing adaptive scale subsets**

**Quantifying likelihood costs**

**Partitioning boxes by scale**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:17:22</summary>

**Checking old-score bounds**

**Checking segment erasure costs**

**Checking concentration exponents**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:17:38</summary>

**Checking BKS fluctuation bounds**

**Deriving improved lower-tail rates**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:17:56</summary>

**Choosing strip scales**

**Testing translation coupling**

**Assessing large-scale corridor events**

</details>

*Tool call — 2026-12-13 01:18:05*

````text
exec
await eval(load('websearch'))('ldshape',['lower large deviation rate first passage percolation behavior near time constant quadratic derivative zero FPP Kesten','arxiv planar first passage percolation lower tail rate function nontrivial optimal near shape slow deviation entropy 2026','Delocalization first passage percolation large deviation conditioning lower tail FPP rate function near mean'])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

On the time constant and path length of first-passage percolation (https://www.cambridge.org/core/journals/advances-in-applied-probability/article/on-the-time-constant-and-path-length-of-firstpassage-
The Annals of Applied Probability (https://ir.cwi.nl/pub/1540/1540D.pdf#page=1)
Harry Kesten’s work in probability theory (https://link.springer.com/article/10.1007/s00440-021-01046-4)
Differentiability of the shape function in the planar corner growth model (https://arxiv.org/abs/2611.33433)
Lower bounds on non-random fluctuations in planar first passage percolation (https://arxiv.org/abs/2511.06166)
Abstract We survey the published work of Harry Kesten in probability theory, (https://www.statslab.cam.ac.uk/~grg/papers/kesten-ptrf5.pdf#page=26)
Upper Tail Large Deviations in First Passage Percolation (https://onlinelibrary.wiley.com/doi/10.1002/cpa.22010)
First passage percolation and large deviations (https://n.ethz.ch/~bdembin/First_passage_percolation_class-3.pdf#page=41)
The Annals of Applied Probability (https://www.imstat.org/publications/aap/aap_32_6/aap_32_6.pdf#page=34)
Electron. Commun. Probab. 19 (2014), no. 18, DOI: 10.1214/ECP.v19-3268 (https://projecteuclid.org/journals/electronic-communications-in-probability/volume-19/issue-none/Law-of-large-numbers-for-critic
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=11)
Large deviation principle at speed $n$ for the random metric in first-passage percolation (https://arxiv.org/abs/2412.03320)
UNIVERSALITY OF THE TIME CONSTANT FOR 2D CRITICAL FIRST-PASSAGE PERCOLATION (https://scholars.lib.ntu.edu.tw/entities/publication/8850f3f7-0cab-458d-a289-6606636ad9d1)
FIRST-ORDER BEHAVIOR OF THE TIME CONSTANT IN BERNOULLI FIRST-PASSAGE PERCOLATION | JSTOR (https://www.jstor.org/stable/27211888)
A variational formula for large deviations in First-passage percolation under tail estimates (https://arxiv.org/abs/2101.08113)
Lower bounds on non-random fluctuations in planar first passage percolation (https://www.alphaxiv.org/abs/2511.06166)
Delocalization of Polymers in Lower Tail Large Deviation - arXiv Combinatorics (https://arxiv.symmetricfunctions.com/paper/1710.11623v1)
Upper large deviations for the maximal flow in first-passage percolation (https://www.sciencedirect.com/science/article/pii/S0304414906001955)
First Passage Percolation, Local Uniqueness for Interlacements and Capacity of Random Walk (https://link.springer.com/article/10.1007/s00220-024-05195-0)
Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://www.sciencedirect.com/science/article/abs/pii/S0304414924002047
Moderate deviations in first-passage per... (https://axi.lims.ac.uk/paper/2502.12797)
Strict convexity and differentiability of the planar exponential first-passage limit shape · oai-math-revised (https://mathcommunity.github.io/oai-math-revised/pape
… [323 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:18:07</summary>

````text
<current_time_reminder>It is 2026-12-13 01:18:07 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:18:24</summary>

**Developing lower-tail argument**

**Exploring zero-tangent proof**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:18:37</summary>

**Checking path defect bounds**

</details>

*Tool call — 2026-12-13 01:18:48*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`NEW BREAKTHROUGH universal very cheap event via compression! Goal for any direction τ: ∀δ>0 there exist finite rectangle/box length l giving P(T along τ below μ by h)≥exp(−δ h), h arbitrarily large, delay h/l small fixed for this δ. Use typical free geodesic length Cn true endpoints cost μ+O(n^.6), positive fraction high edges via strict comparison (all directions useful law). Multiscale β numbers deterministic for every Cn length curve imply for some spatial resolution d∈[n^.05,n^.2] (or fixed large range), d→∞, the entire path can be covered in area C n d by a member of family cardinal ≤exp(δ² n/d) (! piecewise velocity discrete approximation). Thinning all edges in that tube rate α=δ/d gives cost gain ≳δ n/d≫n^.6, energy Nα²≲δ² n/d. Union bound over tubes, Cauchy likelihood via ordinary old event probability ~1 gives unconditional probability exp(−Cδ h) for lower deviation of order h along any fixed direction needed. No likelihood exception because no Palm contact. Can choose one n depending δ large, uniform across directions (cover scale/h chosen). Then use independent cheap events for universal J via monotone decreases coupling of conditioned cheap tube, cost e^{δ h} directly! Need one-color property and nouse to locate last.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:18:48</summary>

````text
<current_time_reminder>It is 2026-12-13 01:18:48 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:19:05</summary>

**Preparing conditioned edge patch**

**Preparing conditional route comparison**

</details>

*Tool call — 2026-12-13 01:19:06*

````text
exec
await eval(load("ep"))("sed -n '578,660p' growth.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


Consider the two segments
\begin{equation}\label{offset}
 \xi(y)=(P-2)\ell,\qquad
 |\eta(y)-\sigma K w|\le K w/2\qquad(\sigma=\pm1).
\end{equation}
At least one of these two segments consists entirely of points of strict type~$A$. We give the topological argument, which does not require the profiles on a transverse line to be ordered.

Let~$\alpha$ be the strict~$A$ prefix to~$p_A$, followed by the straight connection to~$p$ and the chosen tail to the terminal line. An old arrival path from the second source realizing~$D(y)$ for a point~$y$ of~\eqref{offset} cannot intersect this prefix. At each point~$x$ on the connector or the tail,
\begin{equation*}
 D(x)\ge r+d(p,x)-C h
\end{equation*}
by~\eqref{rank} and the length of the connector. Thus an intersection there would imply
\begin{equation*}
 D(y)\ge r+d(p,y)-C h
 \ge r+\xi(y)+K^2 H/(12P)-\delta H-C h\,,
\end{equation*}
using~\eqref{regular} and~$|\eta(y)|\ge K w/2$. This contradicts~\eqref{aff} and~\eqref{smallgamma}, with~$\delta$ small. The entire arrival path avoids~$\alpha$.

Suppose there were such a second-source path to one point of each sign. Join their endpoints along the transverse line in~\eqref{offset}. The two paths, one reversed, and this segment make a closed curve in the strip. Its intersection number modulo two with~$\alpha$ is odd. Indeed the prefix and connector of~$\alpha$ have~$D\le r+C h$, while on the joining segment~$D\ge r+(P-2)\ell-\gamma H$. On the tail after~$x_+$ we have~$D\ge r+E-\delta H-h$, also excluding this segment. Between~$p$ and~$x_+$ the tail stays within~$C\sqrt{\delta E H}+o(1)$ of the axis by cutting at each point, using~\eqref{regular} and the Euclidean excess. This is less than~$K w/4$ on taking~$\delta$ sufficiently small after~$\Lambda$. The tail therefore crosses the transverse segment from one side to the other with odd parity.

For precision one may take polygonal approximations in the strip. The disjoint compact sets in these avoidance assertions have positive separation. The approximations can preserve these separations and the bounds on the transverse positions of the middle portion with a small margin. Perturb to have transverse intersections with the joining segment, retaining the endpoints of~$\alpha$ on the strip faces. The middle portion starts and ends on opposite sides of its supporting line and every crossing lies inside the segment. But both endpoints of~$\alpha$ are in the unbounded complement of the closed polygonal curve, since they are on the strip boundary and disjoint from the curve. The parity must be even, for example by the change of winding number modulo two. This contradiction proves the assertion. Fix a sign for which the segment is strictly of type~$A$.

\subsection{Access to the low crossing}

Suppose now that~\eqref{goodlow} and~\eqref{goodlower} hold with the direction and sign just chosen. The old arrival time of any first visit to~$\cB$ is at least~$r+P\ell-2-\gamma H
… [4188 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:19:06</summary>

````text
<current_time_reminder>It is 2026-12-13 01:19:06 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:19:27</summary>

**Developing a common-vertex bottleneck**

**Calibrating disjoint-crossing estimates**

**Conditioning on fixed exterior**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:19:35</summary>

**Choosing adaptive thresholds**

</details>

*Tool call — 2026-12-13 01:19:44*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`KEY BK TRICK: no need one-color changes or angular! Resample whole box ahead near minimizing tail (position chosen from finitely many possible deterministic p-based boxes) conditioned on rare cheap global completion H. On old regular E, can use fast crossing along calibrated old tail chord with gain ≥20h via compression fixed rectangle. Every path below old U−10h has atypical fast crossing in modified box. If late contact q after new activation at level m, its two strict prefixes must use disjoint cheap crossings. Use BK on new box noise conditional on exterior to bound by square of single path probability; compare to H. Need compare P(H) for path through p with P(any H' slightly less saving). Idea: use absolute level m, demand one cheap path through p and no two cheap. First crossing route from any through p? D,V calibration at modified box via selecting thin tube along p→tail such that D(x)≈D(p)+d(p,x), V(x)≈V(p)−d(p,x) for all modification points, error o(h). Then any single activated global completion implies through p within o(h), and two disjoint witness completions at level lower by O(h). Need log regularity ratio or separate witness scale in recursion.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:19:44</summary>

````text
<current_time_reminder>It is 2026-12-13 01:19:44 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:20:07</summary>

**Choosing bounded-edge paths**

**Refining the erasure radius**

**Bounding the resampling shift**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:20:25</summary>

**Refine scale-R regularity**

**Checking strict boundary contacts**

**Checking boundary distances**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:20:35</summary>

**Finding adjacent small-d pair**

</details>

*Tool call — 2026-12-13 01:20:42*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`Simplify J: use witness allowance K fixed large (or εh) independent route h. BK comparison H_low vs H_high using O(1) gaps between levels ensures for some level double disjoint probability negligible. Erasure mapping to J(CR) with K fixed via finding nearby strict pair at adjacent vertices with d≤K by connecting two long prefixes (stopped before erasure) using edges with τ≤K, upper bound total O(R) ensures near-optimal. Coarse regularity can require existence of such cheap bridge between any two connected sets diameter~R w.failure exp(−cR) via percolation of bad high edges. After fresh replacement, need same; possible by many outgoing boundary slots. Alternative define J with witnesses spatially separated by fixed distance and use contact edges only if both D costs near-optimal, then same via cheap paths.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:20:42</summary>

````text
<current_time_reminder>It is 2026-12-13 01:20:42 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:21:04</summary>

**Refining a two-level scheme**

**Analyzing cheap patch placement**

**Calibrating route allowance**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:21:20</summary>

**Choosing an old-path patch**

**Refining route condition H**

**Testing logarithmic level count**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:21:33</summary>

**Bounding stitched crossing costs**

</details>

*Tool call — 2026-12-13 01:21:45*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`RESOLUTION for erasure: J with witness only ε h relative small (no need if using LD below). Can impose at most C/ε heavy edges τ>εR in any CR-square with failure exp(−cR) via binomial and fixed count. Connect two long stopped prefixes via grid polylines avoiding few heavy edges to find adjacent strict pair with τ≤εR, maintaining D+V≤U+CR by coarse costs. However not needed if using LD.
BREAKTHROUGH LD: To overcome O(h) slack between path via p and arbitrary H, use lower rate I(v,ρ)=lim −1/r log P(T(0,rv)≤r(μ(v)−ρ)). Compression above gives I(ρ)=o(ρ) uniformly in directions (useful laws). Convex ⇒ Lipschitz constant →0 near 0! Thus choose small ρ>0, L=ρ R gain at radius R huge fixed multiple h, with I(ρ)R=b h tiny desired, while I(ρ−C h/R)≥.9 I(ρ), since Lipschitz slope ≪ b. Can choose ρ(v) so/common rate I(v,ρ(v))=b h/R, uniform. In tube along [x,y] near-minimizing tail chord length R (|x−y|=R), impose full cheap crossing between patch endpoints saving ρR with probability ≥e^{-1.1b h}, giving via p within slack h. Any disjoint improving path must gain ≥ρR−C h on some subsegment of same tube. Via convexity/subadditivity its rate ≥R I(v,ρ−C h/R) when tube width o(h) (fixed tiny η R). Thus BK for two disjoint costs negligible. No likelihood exception, J≤e^{εh} pays erasure e^{-c R} with sufficiently small ε. Need handle multiple visits/reentries outside tube (use exterior typical, BK conditional or comparison to full crossings via deterministic extension). 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:21:45</summary>

````text
<current_time_reminder>It is 2026-12-13 01:21:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:22:10</summary>

**Planning thin-tube resampling**

**Handling exterior connections**

**Conditioning on localized filling**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:22:29</summary>

**Preparing full-square resampling**

**Calibrating outer-region bounds**

**Constructing larger-box bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:22:38</summary>

**Comparing c to LC**

</details>

*Tool call — 2026-12-13 01:22:45*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`NEXT KEY conditional issue: resample bigger square radius C_*R centered at point of tail distance L R from p (L≫C_*). Central cheap tube length R thin ηR. First arrivals at square high by proximity to calibrated tail, so old D and witnesses retained. If old and *new* ordinary costs for paths avoiding central patch through square lower calibrated ≥μ−ηR, any low path must touch central, and between first and last visits geodesic restricted to square by high crossing to boundary. Conditional on fresh interior, cheap crossing prob and disjoint two upper via BK. Need ensure outer region avoids exterior rare contamination (old geometry lower tolerance ηR can be atypical; erasure exponent cη²R not enough vs e^{δ CR} if η=h/R≪δ). Also old tail cost calibration ±ηR with rare exp(−c(η)R) insufficient unless improve erasure. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:22:45</summary>

````text
<current_time_reminder>It is 2026-12-13 01:22:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:23:12</summary>

**Testing deficit-based erasure**

**Fixing block boundaries**

**Defining inside-square paths**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:23:23</summary>

**Reframing the conditional ratio**

</details>

*Tool call — 2026-12-13 01:23:29*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`CORE TRICK: select tube of physical width ε h *along actual old optimal tail*, length R=L h ahead. Deterministic covers by coarse path (finite number independent h since L fixed); cost along tail exactly calibrated up to h, neighbors within ε h of it have d≤C ε h w.h.p. linear shape, so D(p)+d(p,z)≤D(z)+C h for any site in tube. If new field obtained via monotone conditioning on any cheap event in tube (couple ≤old), V'(p)≤U'+C h whenever U' improves. Conditional on exterior, any two improving disjoint prefixes bounded by P(U≤m+2h)^2 via BK (no exterior issue). Need comparison lower for P(U≤m) vs P(old E & chosen tube, cost threshold) and concentration of U for fixed exterior. Susceptibility of fast event log probability via entropy compression and conditional Cauchy. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:23:29</summary>

````text
<current_time_reminder>It is 2026-12-13 01:23:29 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:23:52</summary>

**Checking the likelihood bound**

**Setting up fixed-chord subadditivity**

</details>

*Tool call — 2026-12-13 01:24:00*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`DECISIVE: fixed R=L h≫h, tube radius εh around actual old tail, break into J∼L/ε short pieces length cεh. Record endpoints, costs discretized (polynomial choices). Old conditional occurrence given exterior ≤product marginal probabilities T≤oldcost per piece by BK disjoint witnesses inside tube. Fresh force ALL pieces to realize same chords faster by C h/J each via thin local crossings within tube; FKG lower product. LD I(v,ρ)=o(ρ) uniform via compression ⇒ uniform Lipschitz small δ on ρ small, giving cost ≤e^{δ h} vs old product even if old pieces atypically fast. Ensure not too many severe old deficit pieces by coarse regularity (exp(−c(δ)R) probability; need erasure cost pay chosen δ small independent of c(δ) via tuning). Can choose subset typical pieces with enough high saving, leave others *untouched* by restricting tube to subset(s)! Guaranteed by useful weight gap high edges? Need **only one** long macroscopic subannulus all typical on average with failure e^{-cR} as small δ depending on desired J**.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:24:00</summary>

````text
<current_time_reminder>It is 2026-12-13 01:24:00 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:24:20</summary>

**Developing partial-resampling comparison**

**Testing sublinear rate slack**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:24:39</summary>

**Deriving crude growth bounds**

**Testing route contradiction**

**Refining receipt-ratio bounds**

</details>

*Tool call — 2026-12-13 01:24:44*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`Remaining obstacle: rare old extremely fast pieces fixed ρ0 where I' not small, rate e^{-c(ρ0)R} erasure pays J(CR) requiring b≪c(ρ0), while b ≥ I'(ρ0) for ordinary good lowering. Need avoid or iterate. Explore adaptive annuli activation, change-of-measure for increasing path if I' large, or powers J(h)=e^{h^β}.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:24:44</summary>

````text
<current_time_reminder>It is 2026-12-13 01:24:44 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:24:57</summary>

**Exploring alternate J proof**

</details>

*Tool call — 2026-12-13 01:25:02*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`BREAKTHROUGH HETEROGENEOUS ITERATION: Only need J(h0) uniform, e^{b h} for any b. Use level-dependent rates: J(h)≤C_b e^{b h}+∑_{R≥L_b h}e^{-c(b)R}J(C R). At next stage use b'<c(b)/(2C), etc. Can choose L_b as large as needed AFTER c(b),b' constants; but constants C_{b'} may depend on further L_{b'} choice; need explicit envelope growth. Consider recursion in universal n or scale-indexed sequence where every step uses cost poly R and fixed b h, with rare exponent c(b) times R. Need choose R_i growing fast enough for next stage threshold, while log R_i≤c(prev)h_i to absorb polynomial. Quantify c(b),L_b via exponential towers.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:25:02</summary>

````text
<current_time_reminder>It is 2026-12-13 01:25:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:25:16</summary>

**Choosing h_i by induction**

</details>

*Tool call — 2026-12-13 01:25:22*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`FINAL FIX: activation length ℓ=L(b) h fixed; search for one regular subsegment ANYWHERE within huge R≤exp(bh) along optimal tail. Every segment failure along long tail implies connected chain of bad local ℓ-boxes, prob e^{-c(b)R} via independent finite-range. Thus permission choose R huge *after* c(b) to handle thresholds for b'≪c(b) at enlarged J(CR). Use heterogeneous b(h)≈(log log h)^−η? need h→exp(δ b h) each step, b_{i+1}=exp(−b_i^{-a}) tower, h_i≥exp(b_i^−B) suffices. Can choose b(h) directly e.g. 1/(log log h)^a, but c(b) smaller than b(exp bh) unless choose a slow enough! b(h)=(log log h)^−d, c(b)≥exp(−b^{-A})=exp(−(log log h)^{d A}) ≫ b(exp(b h))≈(log h)^−d if dA<1. Then e^{C b(h) h} uniformly supersolution. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:25:22</summary>

````text
<current_time_reminder>It is 2026-12-13 01:25:22 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:25:45</summary>

**Selecting compressible widths**

**Deriving multi-chord tail tube**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:26:01</summary>

**Defining boundary-fitted patch**

**Bounding conditional patch gain**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:26:16</summary>

**Resampling local strip tests**

**Calibrating conditional thresholds**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:26:28</summary>

**Calibrating unconditional threshold**

</details>

*Tool call — 2026-12-13 01:26:35*

````text
exec
await eval(load('epfile'))('checks/newangle.md',String.raw`Current local activation outline: seek regular segment [x,y] Euclidean ℓ=L h along optimal tail, shifted horizontally if needed for narrow modified strip inside FPP strip width h. Local tests old/fresh conditional probability of shape errors >h for all chords ≤ exp(−c L^−P h), union over all possible fixed patch choices. Old D(z) on patch around chord ≥D(p)+d(p,x)+μ(z−x)−C h via old y and V; fresh gives upper d'(p,z) ≤d(p,x)+μ(z−x)+C h even if old prefix already entered patch. First arrivals high. Thus any new improvement via patch also via p within C h. Conditional BK compare disjoint improving global paths vs single U≤T for threshold T+O(h). Issue c(b)~L^−P tiny ⇒ log L levels needed with extra gain log L h; L~exp((G/b)^C) circular. Need LD convexity trick, quantitative, or better BK.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:26:35</summary>

````text
<current_time_reminder>It is 2026-12-13 01:26:35 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:26:58</summary>

**Choosing square and gate**

**Defining convex rate envelope**

**Bounding witness geodesic**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:27:09</summary>

**Choosing finite directions**

</details>

*Tool call — 2026-12-13 01:27:31*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`FINAL LD quantitative plan: use rational v=z/R with integer R=||z||∞ (or norm), define I(v,a)=lim −1/(kR) log P(T(0,kz)≤kR a) via FKG. Convex/perspective on rational directions and costs. Elementary mgf Gaussian gives lower c ρ² at a=μ(v)−ρ. Upper ≤b'ρ at ρ≥exp(−b'^−C) via deterministic compression typical geodesic length n0=exp(b'^−C), then extends to all smaller by convexity and all e by rounding displacement O(1/n0). Slopes ≤2b' near 0. Choose L=exp(b^−C'), ℓ=L h integral rounded, b'≪b, I(v,μ−ρ)=b/L for chord v ⇒ ρℓ≫Ch, ρ in small-slope regime, I(v,μ−ρ+C h/ℓ)≥.9b/L. Uniform finite lower within narrow tube: take huge multiple realizing I, Kesten length ≤CkR w.o. e^{-c kR}. Cut cheap path into pieces at spatial radius m, round costs up, BK product for constrained m-ball crossings, entropy count exp(C log m/m kR). Some list total weights and rates ≤targets+δ at m=(L/b)^C. Convex hull (displacement,cost,rate,dummy mass) ≤5 piece types with same averages. Concatenate correct numbers in each batch of normalized length m (floor cumulative counts) keeping all intermediate points within O(m) of ideal line. Rounding final error O(m) connected cheaply with e^{-Cm}, use FKG. h≫m, δ=b/100L gives thin crossing probability ≥e^{-1.1b h}, cost ≤μ−ρℓ+O(h).
Use full *large* fresh box radius C_*ℓ centered along old tail distance radial ∼R_h from p, with inner thin tube width ~h along chord [x,y], ℓ=||y−x||∞. Shift tube horizontally by O(h) to fit. Outer-to-inner avoidance typical event independent of cheap tube via using paths avoiding it (fresh outside inner + old exterior). Conditional probability high at good center by Markov/local shape. Require upper ordinary connections within full box via FKG as well. If late contact two disjoint low prefixes must use inner tube. Between first and last visits of each prefix cost ≥0, shape old upper implies any improvement corresponds to savings ≥ρℓ−C h vs μ on a chord between two inner tube vertices; must stay inside whole fresh box via cost upper Cℓ on stretch and prohibit long cheap excursions by outer lower test. Each chord cost event has prob ≤e^{−.9b h} via I(v) since chord sits on [x,y]+O(h), use subadditive cost extension by remaining displacement at zero rate (or FKG concatenation to integer multiples). Conditional BK two disjoint ≤poly ℓ e^{-1.8b h}, negligible. Count labels via last rank at allowance m≈U_old−ρℓ+C h−U', O(R_h).`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:27:31</summary>

````text
<current_time_reminder>It is 2026-12-13 01:27:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:27:50</summary>

**Checking local path bounds**

**Bounding late route costs**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:28:04</summary>

**Establishing J(h) recursion**

**Developing strip comparison**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:28:21</summary>

**Ruling out macroscopic backtracking.**

</details>

*Tool call — 2026-12-13 01:28:27*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`FINAL STRIP FIX: no angular needed for aperture penalty proof. Compare long free path to sum U_h via trimming each substrip to last hit of initial face before first next cut, to first next cut. Removed pieces have endpoints on SAME face, cost≥μ(e2)|dy|−o(Q) by free lower uniform, dominates |p| change plus penalty Lipschitz M Q/w on endpoint adjustments when Q/w→0, |p|<μ(e2). U_N upper tightness at centers via free path similarly trimming and changing selected ends. Cap upper via free connectors. Thus no Hölder upper or angular, need differentiability only to ensure p→b0 and Q/w→0 (no rate), vcoerc. For corners use bounded slopes inside support and w≈Q, M arbitrary issue may need extra argument. J applicable globally all penalty profiles Lip<μ(e2)−gap.`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:28:27</summary>

````text
<current_time_reminder>It is 2026-12-13 01:28:27 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:28:34 UTC

I found two ways to reduce the shape assumptions further. One counts unusually fast crossings using disjoint paths. The other trims paths at slab boundaries and charges each removed piece to the vertical distance it covers. Together they may leave only differentiability and a quadratic lower bound for a broad class of lattice laws. I’ll write out the probability comparison, which is the main new step.

*Tool call — 2026-12-13 01:29:00*

````text
exec
await eval(load("epfile"))('checks/newangle.md',String.raw`2026-12-13 01:28. Plan write UNIVERSAL CONTACT first as corridors.tex standalone note with lattice.tex §2–4 prelims as inputs (topological, Kesten length, strict comp useful). Then new weaker direction theorem e.g. support.tex adapting aperture by cross-references, or replace long angular section with reference to corridors and append trimmed corrections. Verify Gamma differentiability source OpenAI 2026 via load('stricturl'), checks/references/strict.txt (actual manuscript). Statement unconditional at least one slope for useful differentiable laws e.g. Gamma by maximizing directional limit radius (disk from outside: pick min μ(e) on Euclidean S1, supporting line there). Actually condition μ−ζ·z≥c angle² holds at any external circle support, and contacts of e.g. any exterior sufficiently large disk; dense such directions if strict convex limit shape via maximizing dual. Need ensure theorem rigorous incl. cost concentration usage.
Fresh conditions details: Kesten upper/lower at scale η h for cells length Cℓ via concentration basic exp(−c h/L^C) all free & strip. Strip upper use subdivide into steps length η h/C with h≫poly L, ensure away from boundary and number C L steps, each error ≤h/(C L). local event uses only fixed O(ℓ) neighborhood edges, constants independent b. For new filling entire B0 radius C_*ℓ, require (i) upper comparisons between all points therein (event decreasing in all weights) (ii) lower comparisons between all pairs for paths avoiding inner tube including first,last B0 comparisons, and no length excursions from inner to outside B0 cheap, imposed only on paths/parts avoiding inner, high probability conditional good via Markov using exterior and independent of inner. Intersect with independent cheap tube law using FKG for (i) and subtraction for (ii). Any improving path must hit inner, old prefix/suffix costs until first/after last inner ≥old−Ch by bypass using (ii) and old upper. Middle between first & last inner realizes gain ≥ρℓ−Ch, cost ≤Cℓ, stays inside fresh B0 by (ii) lower crossing excluding excursions. Conditional probability two disjoint low middles via BK in full fresh block ≤poly ℓ e^{-1.8b h}. p retains witnesses early because D≥D(p)+cR at B0, path to endpoint along tail through gate gives cost ≤ U−ρℓ+Ch using old positions and (i) for replacing portions in B0 between first/last visits and short vertical offsets. New label allowance m= floor(U−ρℓ+C_0 h−U'), m∈[h,Cℓ] via old bypass, witnesses radius h, p contact. For late contact q with D'(q)>D'(p)+C R, both opposite prefixes need each improved path across inner tube: any visit z has route time ≤U−V'(z)+C h≤D(p)+CR via bypass, so both *last* visits precede witnesses. BK applies. Count as lattice last label via coarse regularity at radius R (linear probability e^-cR, angular not needed) and diameter. Sum over patch choices x,y within C R of p, O(R^4), all m, cost exp(C b h) R^C. R choose dyadic comparable exp(b h). Bad boxes event existence of connected chain of bad local ℓ-boxes in [R,2R] along any candidate tail, prob ≤e^{-c R/L^C} uniform finite dependence, uses only O(R) square. Erase by lattice/aperture comparison at radius R with linear tests (choose fixed relative error tiny after vertical gap). No need erasure at small ℓ or likelihood. Supersolution b(h)=(log log h)^−d, L=exp(b^-C), d tiny. exp(C b h) bound. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:29:00</summary>

````text
<current_time_reminder>It is 2026-12-13 01:29:00 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:29:20</summary>

**Deriving compression proof details**

**Bounding quantized covers**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:29:33</summary>

**Preparing a cut-lemma proof**

**Defining rational rate function**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:29:46</summary>

**Constructing finite path types**

**Defining local geometry tests**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:30:02</summary>

**Checking local path bounds**

**Quantifying conditional failure**

</details>

*Tool call — 2026-12-13 01:30:52*

````text
exec
let s=(await eval(load('readEP'))('aperture.tex')).split("\\title")[0].replace('Endpoint penalties and fluctuations in planar lattice percolation','Contacts in planar lattice first-passage percolation').replace('Endpoint penalties and the fluctuation scale','Contacts without curvature on the square lattice')
store("conote",`async t=>await eval(load("epfile"))('corridors.tex',t)`)
await eval(load("epfile"))('corridors.tex',s+String.raw`\newcommand{\mt}{\mu_{\rm v}}
\newcommand{\bx}{\mathsf B}
\newcommand{\mI}{\mathcal I}
\newcommand{\mT}{\mathcal T}
\newcommand{\mP}{\mathcal P}
\newcommand{\mV}{\mathcal V}
\newcommand{\mE}{\mathcal E}
\newcommand{\mH}{\mathcal H}
\newcommand{\mL}{\mathcal L}
\newcommand{\cA}{\mathcal A}
\newcommand{\cG}{\mathcal G}
\newcommand{\mJ}{\mathfrak J}
\newcommand{\mQ}{\mathcal Q}
\newcommand{\mB}{\mathcal B}
\newcommand{\db}{d_\infty}
\newcommand{\mb}{\mathfrak b}
\title{Contacts without curvature\\in planar lattice first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This draft proposes a contact bound for the competition of two ordered populations in a strip. The only geometric assumption on the initial and terminal costs is a strict Lipschitz bound in the vertical direction, together with the ordering of the populations at the start. In particular we use no smoothness or curvature hypothesis on the time constant. We restrict here to useful weight laws. The central result can replace the contact estimates of~\cite{lat,pen} for these laws.

\section{Setup}

On the unoriented nearest-neighbor edges of~$\Z^2$ take independent weights~$\tau_e$ of common law~$\nu$ on~$[0,\infty)$. Put~$\Tmin=\inf\operatorname{supp}\nu$. Assume
\begin{equation}\tag{U}\label{use}
 \E e^{b_*\tau_e}<\infty\ \text{for some }b_*>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\Tmin=0,\\
  \nu(\{\Tmin\})<\vec p_c &\text{if }\Tmin>0,
 \end{cases}
\end{equation}
where the thresholds are those for ordinary and oriented bond percolation on~$\Z^2$. Write~$T$ for free passage time, $\mu$ for the time constant norm and~$\mt=\mu(e_2)$. In this draft~$|x|$ denotes the maximum norm, and balls and lengths of displacements use this norm unless indicated otherwise. All squares are axis-parallel.

Let~$d$ be the graph passage time in~$\Sigma_N=[0,N]\times\R$ for integer~$N\ge2$ with the vertical edges on both faces omitted. Fix~$\kappa>0$. On a finite integer interval~$I$ give the starts~$s_i=(0,i)$ offers~$G_1(i)$ and~$G_2(i)+c$ with lag~$c\in\R$. Give the terminal points~$z_j=(N,j)$, $j\in\Z$, an additional cost~$F(j)$. The functions on~$\Z$ satisfy
\begin{equation}\label{lip}
 \max(\Lip G_1,\Lip G_2,\Lip F)\le\mt-\kappa,\qquad
 G_1-G_2\ \text{strictly increasing on }I .
\end{equation}
We will also allow just one start of each family, with the first strictly below the second, and arbitrary fixed offers plus lag on the second. Put
\begin{align*}
 A_1(x)&=\min_{i\in I}\{G_1(i)+d(s_i,x)\},&
 A_2(x)&=\min_{i\in I}\{G_2(i)+c+d(s_i,x)\},\\
 D(x)&=\min(A_1(x),A_2(x)),&
 V(x)&=\min_{j\in\Z}\{d(x,z_j)+F(j)\},\qquad U=\min_x(D(x)+V(x)).
\end{align*}
For two single starts use the respective singleton indices. These minima exist almost surely by the classical estimates below. A vertex has strict type~$i$ if family~$i$ is strictly earlier there. For~$h\ge1$ a contact at~$p$ means
\begin{equation}\label{contact}
 E_p(h,c)=\{D(p)+V(p)\le U+h,\quad
      \text{both strict types in the closed }d\text{-ball of radius }h\text{ about }p\}.
\end{equation}
The two vertices in this ball are called witnesses. Define
\begin{equation}\label{J}
 J(h)=\int_{\R}\sum_{p\in\Sigma_N\cap\Z^2}\PP(E_p(h,c))\,\diff c .
\end{equation}

\begin{thm}\label{main}
Under~\eqref{use} and~\eqref{lip}, for every~$\epsilon>0$,
\begin{equation}\label{subexp}
 J(h)\le C_\epsilon e^{\epsilon h}\qquad(h\ge1)
\end{equation}
uniformly in~$N,I$ and the offers, with constants allowed to depend on~$\kappa$ and the law.
\end{thm}

The importance of subexponential growth here is that we can sum the charge for moving one family by a single lattice step, even with unbounded edge weights. We record the comparison after proving the theorem.

\paragraph{Strategy.}
In~\cite{lat}, curvature confines a minimizing path in a thin tube ahead of a contact. Decreasing a few weights there for one type locates the last possible contact. For the present theorem, the chosen path can head in any direction. We resample a square farther along the path and ask for a fast crossing in its interior. If the original contact has allowance~$h$, a saving substantially larger than~$h$ suffices. We show that for suitable crossing lengths the price can be as small as~$\exp(-b h)$ with arbitrarily small~$b>0$. A contact much later in the new field would need \emph{two} such crossings, with disjoint edge sets. A lower large-deviation rate estimate lets us absorb an~$O(h)$ error in matching the two thresholds.

One difficulty is that at such lengths an ordinary local shape estimate of accuracy~$h$ may have a failure exponent much smaller than~$b h$. We search for a suitable square along a much longer piece of the path. If none exists, the path crosses a long connected sequence of exceptional boxes. We erase the exceptional region and enlarge the allowance. The price parameter~$b$ decreases as the allowance increases. The quantitative dependence on~$b$ in the fast crossing construction is needed for this last step.

\section{Elementary inputs}

For~$r=|x-y|\ge1$, the estimates we use are
\begin{align}
 0\le \E T(x,y)-\mu(y-x)&\le C\sqrt r\log(2+r),\nonumber\\
 \PP\big(|T(x,y)-\E T(x,y)|>C(\sqrt{r u}+u)\big)&\le e^{-u}\qquad(u\ge1).
 \label{ordinary}
\end{align}
The first bound is the classical nonrandom error estimate used in~\cite{AB}. For the second one may apply entropy tensorization to the minimum restricted to self-avoiding paths of at most~$C r$ edges as in~
… [2607 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:32:32</summary>

````text
<current_time_reminder>It is 2026-12-13 01:32:32 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:32:36 UTC

I’m writing out the fast-crossing estimate for lattice FPP. The key question is whether a single fast path can be made substantially more likely than two disjoint fast paths, uniformly over direction and scale. That comparison would let me remove a shape assumption from the upper bound.

*Tool call — 2026-12-13 01:32:36*

````text
exec
text([load("ep"),load("epfile"),load("epedit"),load("conote"),load("compileEP")]); await eval(load("ep"))("ls -l; cat corridors.tex; tail -65 checks/newangle.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 14150)
Total output lines: 249

["async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}","async(p,t,mode=\">>\")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'\n${t}\nENDX`)","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}","async t=>await eval(load(\"epfile\"))('corridors.tex',t)","async(name)=>await eval(load(\"ep\"))(\"mkdir -p checks/build && latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=checks/build \"+name+\".tex > checks/build/\"+name+\".compile 2>&1 && cp checks/build/\"+name+\".pdf ./ && pdfinfo \"+name+\".pdf | grep Pages; grep -niE '^!|overfull|underfull|warning|^l\\\\.' checks/build/\"+name+\".log | head -40\")"]
total 6072
-rw-r-----+ 1 scott scott 382057 Dec 13 01:13 aperture.pdf
-rw-r-----+ 1 scott scott  67283 Dec 13 01:13 aperture.tex
drwxr-x---+ 4 scott scott   4096 Dec 13 01:14 checks
-rw-r-----+ 1 scott scott 349953 Dec 12 22:11 contact.pdf
-rw-r-----+ 1 scott scott  44701 Dec 12 22:11 contact.tex
-rw-r-----+ 1 scott scott  10223 Dec 13 01:30 corridors.tex
-rw-r-----+ 1 scott scott 316328 Dec 12 18:26 euclidean.pdf
-rw-r-----+ 1 scott scott  33062 Dec 12 18:25 euclidean.tex
-rw-r-----+ 1 scott scott 421473 Dec 12 23:30 growth.pdf
-rw-r-----+ 1 scott scott  85774 Dec 12 23:30 growth.tex
-rw-r-----+ 1 scott scott 324452 Dec 12 18:49 kicks.pdf
-rw-r-----+ 1 scott scott  39524 Dec 12 18:49 kicks.tex
-rw-r-----+ 1 scott scott 401263 Dec 12 23:54 lattice.pdf
-rw-r-----+ 1 scott scott  75730 Dec 12 23:54 lattice.tex
-rw-r-----+ 1 scott scott 302175 Dec 12 19:11 linear.pdf
-rw-r-----+ 1 scott scott  23996 Dec 12 19:11 linear.tex
-rw-r-----+ 1 scott scott 301451 Dec 12 18:05 links.pdf
-rw-r-----+ 1 scott scott  31304 Dec 12 18:05 links.tex
-rw-r-----+ 1 scott scott 275108 Dec 12 21:37 lower.pdf
-rw-r-----+ 1 scott scott  24157 Dec 12 21:37 lower.tex
-rw-r-----+ 1 scott scott 363581 Dec 13 00:10 outward.pdf
-rw-r-----+ 1 scott scott  56341 Dec 13 00:10 outward.tex
-rw-r-----+ 1 scott scott 348385 Dec 13 00:33 overlap.pdf
-rw-r-----+ 1 scott scott  38532 Dec 13 00:33 overlap.tex
-rw-r-----+ 1 scott scott 263198 Dec 12 21:10 powers.pdf
-rw-r-----+ 1 scott scott  27211 Dec 12 21:10 powers.tex
-rw-r-----+ 1 scott scott 280633 Dec 12 20:24 predictions.pdf
-rw-r-----+ 1 scott scott  17137 Dec 12 20:24 predictions.tex
-rw-r-----+ 1 scott scott 310878 Dec 12 20:50 rotations.pdf
-rw-r-----+ 1 scott scott  37868 Dec 12 20:50 rotations.tex
-rw-r-----+ 1 scott scott 326628 Dec 13 00:19 separating.pdf
-rw-
… [36447 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:32:36</summary>

````text
<current_time_reminder>It is 2026-12-13 01:32:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:32:40*

````text
exec
await eval(load("ep"))("grep -nE '^\\\\(section|subsection|paragraph|begin\\{(thm|lemma|prop|cor)\\}|bibitem)' aperture.tex lattice.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

aperture.tex:68:\section{Result and plan of the proof}
aperture.tex:83:\begin{thm}\label{main}
aperture.tex:100:\paragraph{Why the doubly minimized cost matters.}
aperture.tex:119:\section{A comparison for two families of starts}\label{shiftsec}
aperture.tex:147:\begin{prop}\label{move}
aperture.tex:162:\subsection{Local direction estimates}
aperture.tex:177:\begin{lemma}\label{dirs}
aperture.tex:210:\subsection{Contacts for ordered families}
aperture.tex:232:\paragraph{Planarity.}
aperture.tex:239:\paragraph{Erasure near the starting face.}
aperture.tex:262:\paragraph{Regular contacts.}
aperture.tex:296:\section{Scales for a contradiction}\label{records}
aperture.tex:337:\begin{lemma}\label{sizes}
aperture.tex:358:\subsection{The symmetric transverse width}
aperture.tex:393:\section{Uniform estimates on small cells}\label{cells}
aperture.tex:406:\begin{lemma}\label{connect}
aperture.tex:427:\section{Large values of the tail parameter}\label{large}
aperture.tex:431:\subsection{The cost of a collection of steps}
aperture.tex:452:\subsection{Steps small in both coordinates}
aperture.tex:480:\section{Penalties at both ends}\label{penalties}
aperture.tex:497:\begin{lemma}\label{tight}
aperture.tex:532:\section{Balance of the endpoint derivatives}
aperture.tex:534:\begin{prop}\label{balance}
aperture.tex:612:\section{Identifying the central cost}
aperture.tex:653:\section{A stronger tail at the central scale}
aperture.tex:655:\begin{thm}\label{tails}
aperture.tex:698:\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/CurvatureVariance.pdf}{version at \texttt{95ee324}}.
aperture.tex:699:\bibitem{lat} \emph{Competition and the fluctuation scale on the square lattice}, companion research draft.
lattice.tex:60:\section{Results}
lattice.tex:74:\begin{thm}\label{main}
lattice.tex:101:\begin{thm}\label{increments}
lattice.tex:108:\paragraph{Strategy.}
lattice.tex:120:\section{Preliminaries}
lattice.tex:124:\subsection{Standard estimates and strict comparison}
lattice.tex:142:\subsection{Curvature}
lattice.tex:164:\subsection{Local tests}
lattice.tex:182:\begin{lemma}\label{directions}
lattice.tex:212:\begin{cor}\label{freeapprox}
lattice.tex:223:\section{Competition and the cost of a shift}
lattice.tex:252:\begin{lemma}\label{planar}
lattice.tex:265:\begin{prop}\label{shift}
lattice.tex:288:\section{Erasing exceptional events}
lattice.tex:292:\begin{lemma}\label{erase}
lattice.tex:321:\section{A small change of the weights}\label{small}
lattice.tex:323:\subsection{The exploration and its likelihood ratio}
lattice.tex:327:\begin{lemma}\label{likelihood}
lattice.tex:347:\begin{lemma}\label{nouse}
lattice.tex:355:\subsection{Where to make the change}
lattice.tex:374:\begin{lemma}\label{drop}
lattice.tex:396:\subsection{Counting at an absolute cost lev
… [3082 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:32:40</summary>

````text
<current_time_reminder>It is 2026-12-13 01:32:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:32:42*

````text
exec
await eval(load("ep"))("sed -n '119,161p;209,295p' aperture.tex; sed -n '224,321p;396,481p' lattice.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{A comparison for two families of starts}\label{shiftsec}

We first extend the part of~\cite{lat} that counts places where a shift of the environment could add cost. We work in a strip~$\Sigma_N=[0,N]\times\R$ with the vertical edges on its faces omitted, as in~\cite{AB}. Its graph distance is denoted by~$d$, and~$s_i=(0,i)$, $z_j=(N,j)$. Write
\[
 \dual=(g(t_0)-b_0 t_0,b_0).
\]
The following facts are immediate consequences of~\eqref{G} and convexity, with~$\angle$ denoting the angle in~$[0,\pi]$:
\begin{align}
 \mu(y)-\dual\cdot y&\ge c_1 |y|\angle(y,(1,t_0))^2 \qquad(y\ne0),\label{angle}\\
 |b_0|&<\mu(e_2),\qquad
 |p-b_0|\le C |v|^\delta \quad(p\in\partial g(t_0+v),\ |v|\text{ small}).
 \label{dual}
\end{align}
For~\eqref{angle}, equality with the supporting functional in another direction would give equality on the intervening segment, which is impossible near the specified ray. The opposite ray is excluded by positivity of the norm. For~\eqref{dual}, test the two vertical unit vectors and use secants of length~$|v|$ at~$t_0+v$.

Fix~$\alpha>0$. Let~$G_1,G_2,F$ be functions on~$\Z$ such that
\begin{equation}\label{lips}
 \Lip(G_i-b_0\,\mathrm{id})\le N^{-\alpha},\qquad
 \Lip(F+b_0\,\mathrm{id})\le N^{-\alpha},\qquad
 G_1-G_2\ \text{strictly increasing}.
\end{equation}
Restrict starts to a finite integer interval~$I$. For~$c\in\R$ define
\begin{equation}\label{min}
 U_I(c)=\min_{i\in I,\ j\in\Z}
   \big(\min(G_1(i),G_2(i)+c)+d(s_i,z_j)+F(j)\big).
\end{equation}
All these minima exist almost surely for~$N$ large by vertical coercivity~\eqref{dual} and the shape bound of~\cite[(2.1)]{lat}. For almost every~$c$ almost surely the winning family is unique. Use any measurable minimizing pair~$i,j$ and put~$A=\{\text{the first family wins}\}$. Denote the minimum with no restriction on~$i$ by~$U_\Z(c)$, using an infimum if necessary.

\begin{prop}\label{move}
Under the assumptions of Theorem~\ref{main}, for~$N$ sufficiently large there is a nonnegative measurable charge~$L_I(c)$ with
\begin{equation}\label{charge}
 \int_{\R}\E L_I(c)\,\diff c\le C_\alpha
\end{equation}
uniformly in~$N,I$ and the functions in~\eqref{lips}. For either sign~$\sigma=\pm1$ one can couple a field with the original law to the old field so that the new minimum satisfies
\begin{align}
 U_\Z^{\,\mathrm{new}}(c)\le U_I(c)+L_I(c)
 +\one_A\big(G_1(i+\sigma)-G_1(i)+F(j+\sigma)-F(j)\big)
 \label{moveineq}
\end{align}
for almost every~$c$. The coupling may depend on~$c$ and the sign.
\end{prop}



\subsection{Contacts for ordered families}

Put~$D(x)=\min(A_1(x),A_2(x))$ with
\[
 A_1(x)=\min_{i\in I}\{G_1(i)+d(s_i,x)\},\qquad
 A_2(x)=\min_{i\in I}\{G_2(i)+c+d(s_i,x)\}.
\]
Write~$U=U_I(c)$. A strict type at a vertex means that one family is strictly earlier there. Along a minimizing prefix to that vertex from the earlier family, every vertex has that strict type. For almost every~$c$, almost surely there are no ties between types
… [27297 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:32:42</summary>

````text
<current_time_reminder>It is 2026-12-13 01:32:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:32:47*

````text
exec
await eval(load("ep"))("sed -n '119,181p' lattice.tex; ls checks/references; cat checks/aperture-check.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


\section{Preliminaries}

Write~$|x|$ for the Euclidean norm and~$|x|_1$ for the coordinate sum norm. We use~$C,c_1,c_2,\ldots$ for positive constants that may change at each occurrence, reserving~$c$ for a difference of starting times. A path realizing a minimum may always be taken self-avoiding.

\subsection{Standard estimates and strict comparison}

Here are the classical inputs under~\eqref{W}, in the form recalled in~\cite[Section~2]{AB}. Uniformly in~$x,y$ with~$r=|x-y|\ge1$,
\begin{equation}\label{basic}
 \ps{T(x,y)-\mu(y-x)}\le C\sqrt r\,\log(2+r).
\end{equation}
We use the concentration and nonrandom error estimates in~\cite{ADH}, with the ordinary exponential bound on a fixed path for the largest deviations. The latter bound also gives, for any prescribed path of~$k$ distinct edges,
\begin{equation}\label{fixedpath}
 \PP\bigg(\sum_{e\text{ in path}}\tau_e>C k+u\bigg)\le C e^{-c_1(k+u)} \qquad(u\ge0).
\end{equation}
For some~$c_1>0$, the probability of a self-avoiding path from a given vertex with~$k\ge l$ edges of total cost at most~$c_1 k$ is at most~$C e^{-c_1 l}$, by Kesten's bound as in~\cite[Section~2]{AB}. In particular bounded passage-time balls are almost surely finite. Geodesics exist in the plane and in the strip. Two strip vertices have a prescribed connecting path of at most~$|x-y|_1+2$ edges.

Suppose~\eqref{gap} holds. Choose~$v>\Tmin$ with~$\nu([v,\infty))>0$. This is possible since~\eqref{C} excludes a constant law. Put~$\tau_e^+=\tau_e+\one_{\{\tau_e\ge v\}}$. Use~$T^+,\mu^+$ for this law. There is a neighborhood of~$t_0$ and~$b_1>0$ such that
\begin{equation}\label{strict}
 \mu^+(1,t)-\mu(1,t)\ge b_1
\end{equation}
in this neighborhood. This is the strict comparison of van den Berg and Kesten and of Marchand~\cite{vBK,Mar}. Indeed the original law is strictly more variable in the increasing concave order. When~$\Tmin>0$ and the atom there is at least the critical oriented bond probability, divide both laws by~$\Tmin$. They have the same atom at one, and~\eqref{gap} puts the direction strictly outside the percolation cone, so the version in~\cite[Theorem~4.2 and Lemma~9]{AD} applies. In the other cases the original strict comparison for useful laws applies, by~\eqref{W}. Continuity gives the neighborhood. In particular every geodesic from~$x$ to~$y$ contains at least~$T^+(x,y)-T(x,y)$ edges with~$\tau_e\ge v$, by testing this same path in the increased weights. Estimate~\eqref{basic} applies to~$T^+$ as well.

\subsection{Curvature}
For~$t$ close to~$t_0$ and~$\zeta\in\subg(1,t)$ one has
\begin{align}
 &|\zeta|\le C,\qquad |\zeta_2|\le\mu(e_2)-c_1,\label{vcoerc}\\
 &\mu(z)-\zeta\cdot z\ge c_1 |z|\,\angle(z,(1,t))^2-C|z|\,|t-t_0|^{p_0}
 \qquad(z\ne0).\label{ang}\\
 &\zeta_2=b_0+2a(t-t_0)+O(|t-t_0|^{p_0/2}).\label{grad}
\end{align}
The angular inequality is~\cite[Lemma~2.2]{AB}. It follows by bounding the second difference at~$t,t+u/2,t+u$ from below by~$a u^2/2-C(|t-t_0|^{p
… [7868 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:32:47</summary>

````text
<current_time_reminder>It is 2026-12-13 01:32:47 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:33:03</summary>

**Compressing LD rate details**

</details>

*Tool call — 2026-12-13 01:33:40*

````text
exec
await eval(load('conote'))(String.raw`
\section{Small savings per unit length}\label{fastsec}

We first prove a uniform estimate on the rate function. In this section the paths are in the whole plane. If $v$ is a rational vector with~$|v|=1$, put
\[
 I_v(a)=\lim_{k\to\infty}\frac{-1}{kD}
  \log\PP\big(T(0,kD v)\le kD(\mu(v)-a)\big),
\]
where~$D v$ is integral and~$D$ is a positive integer. Here~$a$ denotes a \emph{saving} per unit length. On the common interval~$-\infty<a<c_3/2$, using~\eqref{gap}, the limit is finite, independent of the denominator, convex, continuous and nondecreasing. Indeed a shortest coordinate path realizes the threshold at an exponential price by taking every weight within~$c_3/8$ of~$\Tmin$. Positive association and concatenation give subadditivity of the negative logarithm, so the limit is the infimum. Concatenation also gives convexity at rational proportions, which extends by local boundedness. The limit vanishes for~$a<0$ by~\eqref{ordinary}, hence at zero. Also
\begin{equation}\label{quadrate}
 I_v(a)\ge c_4 a^2\qquad (0\le a\le c_3/4)
\end{equation}
by the lower tail in~\eqref{ordinary}.

\begin{prop}\label{rates}
There is a finite~$A$ such that, for all sufficiently small~$d_0>0$ and all such~$v$,
\begin{equation}\label{smallrate}
 0\le I_v(t)-I_v(s)\le d_0(t-s)
 \qquad(0\le s\le t\le \exp(-d_0^{-A})).
\end{equation}
\end{prop}

The quantitative assertion is weak. Its purpose is to allow a later change of the parameter~$d_0$ when an exceptional event occurs. We give the geometric counting detail behind it.

\begin{lemma}\label{covers}
Fix~$C_0<\infty$. Let~$0<\eta<1/10$ and~$\log n\ge C\eta^{-2}$. There is a deterministic collection of edge sets, grouped by the scales~$s=n2^{-j}$ in~$[n^{1/10},n^{1/5}]$, with the following properties:
\begin{enumerate}
\item Every lattice path of at most~$C_0 n$ steps starting at zero is contained in some member.
\item At a fixed scale~$s$ there are at most~$\exp(C(n/s)\log(C/\eta))$ members and each contains at most~$C n\eta s$ edges.
\end{enumerate}
The constants may depend on~$C_0$.
\end{lemma}

\begin{proof}
Parametrize the path at constant speed by~$X:[0,n]\to\R^2$, using linear interpolation. On every dyadic subinterval~$H$ of~$[0,n]$ let~$e_H$ be the maximal distance from this interpolant to its chord at the same parameter, divided by~$|H|$. Use~$\delta_H$ for the analogous quantity at the midpoint. The increments of successive dyadic chord velocities on halves of~$H$ have magnitude~$2\delta_H$. Orthogonality in the two coordinates and the Lipschitz bound give
\[
 \sum_{j\ge0}2^{-j}\sum_{H\text{ at level }j}\delta_H^2\le C .
\]
Expanding by successive linear interpolations,
\[
 e_H\le\sum_{k\ge0}2^{-k}
    \max_{H'\subseteq H,\ |H'|=2^{-k}|H|}\delta_{H'} .
\]
By Cauchy--Schwarz the square is bounded by the sum of~$C2^{-3k/2}\delta_{H'}^2$ over these~$k,H'$. Averaging on level~$j$ costs a factor~$2^k$ in passing to the average on level~$j+k$. Thus the displayed square sum for~$\delta_H$ holds for~$e_H$ as well. There is a level in the stated range with average~$e_H\le\eta$, since there are at least~$c_1\log n$ levels.

At this level record the endpoint positions on a grid of mesh~$\eta s$ by nearest point rounding, starting at zero. Each new position has at most~$C\eta^{-2}$ choices. Record also~$k_H=\lceil e_H/\eta\rceil$. Their sum is at most~$2n/s$, so these nonnegative integers have at most~$\exp(C n/s)$ possible lists. Use all edges meeting the neighborhoods of radii~$(k_H+3)\eta s$ of the quantized chords. These include the path. Since~$e_H\le 2C_0$ and~$\eta s\ge1$, the number of edges per chord is at most~$C (1+k_H)\eta s^2$, as required.
\end{proof}

\begin{proof}[Proof of Proposition~\ref{rates}]
Let~$d>0$ be small, set~$\eta=d^4$, and use
\[
 n=\lceil\exp(d^{-10})\rceil,\qquad z=\text{a closest lattice point to }nv .
\]
With probability at least~$1/2$ a selected minimizing path from~$0$ to~$z$ has length at most~$C_0n$, has at least~$c_2 n$ edges of weight at least~$v_*$, and costs at most~$\mu(z)+n^{3/5}$, by~\eqref{ordinary} and~\eqref{strict}. Take~$C_0$ large enough and the path self-avoiding. Assign the path a covering set from Lemma~\ref{covers}. Some scale carries probability at least~$c_1/\log n$. At that scale some fixed member carries probability at least
\[
 \exp\big(-C(n/s)\log(C/d)\big).
\]
On that fixed member independently at each edge, with probability~$\alpha=d/(\eta s)$, replace the weight by the minimum of itself and an independent fresh weight. Given the old configuration on the stated event, with conditional probability at least~$1/2$ the selected path saves at least~$c_5\alpha n$, by independent trials on its heavy edges with fresh weights at most~$(v_*+\Tmin)/2$. Here~$\alpha n\gg n^{3/5}$. Write~$H=c_5\alpha n/2$.

The new single-edge density relative to~$\nu$ is~$1+\alpha(f-1)$ with~$0\le f\le2$, $\int f\,\diff\nu=1$, including for atomic laws. Thus the second moment of the full density is at most~$\exp(C n\eta s\alpha^2)$. Cauchy--Schwarz gives in the ordinary field
\begin{align}
 \PP(T(0,z)\le\mu(z)-H)
 &\ge\exp\big(-C(n/s)\log(C/d)-C n\eta s\alpha^2\big)
 \ge \exp(-C d H).
 \label{onecheap}
\end{align}
All constants are independent of~$v,d$.

Concatenate~$k$ translates of this event with~$k$ a multiple of~$D$. Correct the displacement by one further step of vector~$k(nv-z)$, with cost at most~$C k$ with probability tending to one by~\eqref{ordinary}. Positive association and~$|\mu(z)-n\mu(v)|\le C$ give
\[
 I_v(H/(2n))\le C d\, H/(2n).
\]
The right endpoint~$a_0=H/(2n)$ tends to zero and satisfies~$a_0\ge \exp(-d^{-11})$. On~$[0,a_0/2]$ convexity bounds every secant slope by~$2C d$. Take~$d$ a sufficiently small fixed multiple of~$d_0$ and increase~$A$. This proves~\eqref{smallrate}.
\end{proof}`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:33:40</summary>

````text
<current_time_reminder>It is 2026-12-13 01:33:40 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:33:45 UTC

I have a proof of the first comparison. For useful edge laws, the exponential cost per unit of time saved tends to zero uniformly in direction as the requested saving shrinks. The proof covers a typical geodesic by a small family of narrow regions and lowers weights inside one region. I’ll now check that the estimate survives confinement to a finite strip.

*Tool call — 2026-12-13 01:34:23*

````text
exec
await eval(load('conote'))(String.raw`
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
At parameter values~$s=0,m,2m,\ldots$ up to~$\ell$, including~$\ell$ as the final value, require a cumulative number~$\lfloor s\lambda_i\rfloor$ of occurrences of piece~$i$. Concatenate the new pieces between parameter values in a fixed order. The endpoint at~$s$ differs from~$sv$ by at most~$5m$, and each batch has bounded size. All piece boxes stay within~$C m$ of~$[0,z]$. Finish by a prescribed path with at most~$10m$ edges to~$z$, requiring that all its weights be below a fixed finite constant of positive lower-tail probability. Its cost and its negative log probability are at most~$C m$. All piece events use deterministically translated boxes and are decreasing in the weights. By positive association their intersection, including the final correction, has negative log probability at most~$\ell(I_v(a)+\delta/3)+C m$. The total cost is at most~$\ell(\mu(v)-a+\delta/4)+C m$. Since~$h\ge C\delta^{-C}$ we have~$C m\le\delta h/2$ and the paths are in the required tube. Loops can be removed.
\end{proof}

\begin{prop}\label{onevstwo}
Fix any large number~$M$. For a fixed sufficiently large~$P$, take
\begin{equation}\label{lengths}
 0<b\ll1,\qquad L=\exp(b^{-P}),\qquad
 h\ge L^{C_1},\qquad \ell=\lceil L h\rceil .
\end{equation}
Here~$P,C_1$ can be chosen independently of~$M$, and the smallness threshold for~$b$ can depend on~$M$. For each~$z$ of length~$\ell$ there is a saving~$S=S(z,b,h)$ with
\[
  2M h\le S\le \mu(z)/2
\]
having both of the following properties.
\begin{enumerate}
\item With probability at least~$e^{-1.1b h}$ there is a path from~$0$ to~$z$ within~$\cR(z,h)$ of cost at most~$\mu(z)-S+h$.
\item With probability at most~$e^{-1.7b h}$ there are two edge-disjoint paths, each between some~$u,w\in\cR(z,h)$ and of cost at most~$\mu(w-u)-S+M h$. The endpoints of the two paths may differ, and the paths may leave the tube.
\end{enumerate}
\end{prop}

\begin{proof}
Choose~$d_0=b/(100(M+C_2))$ with~$C_2$ a sufficiently large absolute constant depending on the norm. By~\eqref{quadrate},~\eqref{smallrate} and continuity there exists~$a\in(0,\exp(-d_0^{-A}))$ with
\[
 I_v(a)=b h/\ell,\qquad v=z/\ell.
\]
Indeed take~$P>A+1$, so the rate at the far endpoint exceeds the target. Then~$S=a\ell\ge b h/d_0$ by~\eqref{smallrate}, while~$a=o(1)$ as~$b\to0$. Lemma~\ref{finitelower} with~$\delta=b/(100 L)$ implies the first assertion for sufficiently large~$C_1$.

For the second, order the endpoints~$u,w$ by their nearest points along the chord. With~$q=w-u$,
\[
 \mu(q)+\mu(z-q)\le\mu(z)+C_2 h
\]
by homogeneity and the triangle inequality. If~$p_{u,w}$ is the probability of the indicated cheap path between them, then
\[
 p_{u,w}\le\exp\!\left(-\ell I_v\big((S-(M+C_2)h)/\ell\big)\right)
           \le e^{-0.98b h}.
\]
For the first inequality concatenate~$k$ translates of the event (with endpoints ordered as above) with an ordinary connection of displacement~$k(z-q)$ and cost at most~$k\mu(z-q)+k\epsilon$. The latter probability tends to one as~$k\to\infty$. Use positive association, then continuity as~$\epsilon\downarrow0$. The second inequality follows by~\eqref{smallrate}. Now use disjoint occurrence and a union bound over the at most~$C\ell^8$ choices of endpoints. Under~\eqref{lengths} this gives the claimed bound.
\end{proof}`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:34:23</summary>

````text
<current_time_reminder>It is 2026-12-13 01:34:23 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:34:45</summary>

**Checking fresh-block conditions**

**Defining local path tests**

**Verifying escape-path cost**

</details>

*Tool call — 2026-12-13 01:35:21*

````text
exec
await eval(load('conote'))(String.raw`
\section{Regular squares and fresh fillings}\label{reg}

Define a coarse test at any~$p$ and large dyadic radius~$r$. Require for~$u,w\in B(p,r)\cap\Sigma_N$ that
\begin{equation}\label{coarse}
 d(u,w)\ge\mu(w-u)-\epsilon_* r,\qquad d(u,w)\le C r .
\end{equation}
Here~$\epsilon_*>0$ is fixed sufficiently small depending only on the norm and~$\kappa$. We can use a certificate depending only on edges internal to~$B(p,C_*r)$ with failure probability at most~$C e^{-c_1 r}$. For the upper bound use prescribed paths of at most~$4r+2$ edges, through an interior column if needed. For the lower bound apply~\eqref{ordinary} to all pairs, testing on paths inside the enlarged square. Also exclude paths from the smaller square to the boundary of the enlarged one costing less than~$C' r$ with~$C'$ larger than all the norm values divided by~$r$. This uses Kesten's bound with large~$C_*$ and removing loops. Call~$p$ regular above~$r$ if the certificates hold at all dyadic radii at least~$r$. In particular the lower test loses at most~$2\epsilon_* s$ at arbitrary radii~$s\ge r$.

Now use~\eqref{lengths} and~$N\ge10\ell$. For~$x$ in the strip let
\[
 B_x=B(x,K\ell)\cap\Sigma_N
\]
where the large integer~$K$ is fixed below. The edges internal to this set are the ones that can be replaced. The following two certificates will be used:
\begin{itemize}
\item $\mathcal U_x$ guarantees for every pair~$u,w$ in~$B_x$ a path inside~$B_x$ in the strip with cost at most~$\mu(w-u)+C_K h$. Use this event itself, which is decreasing in the weights.
\item $\mathcal D_x$ guarantees cost at least~$\mu(w-u)-h$ for paths in the strip between all such pairs. Test this for paths in~$B(x,K'\ell)$ and exclude paths from~$B_x$ to the boundary of that square of cost below~$C'_K\ell$, as for~\eqref{coarse}. Use~$K'$ large enough in terms of~$K$. For a specified subset~$A$ of the edges internal to~$B_x$, let~$\mathcal D_x^{\setminus A}$ be the same tests restricted to paths avoiding these edges. They guarantee the same lower bound for \emph{all} paths avoiding~$A$ and are independent of its weights. In particular~$\mathcal D_x\subseteq\mathcal D_x^{\setminus A}$.
\end{itemize}
Each of the first two certificates has failure probability at most
\begin{equation}\label{rare}
 C\exp(-c_1 h/L^{C_2}).
\end{equation}
For~$\mathcal D_x$ this follows from~\eqref{ordinary}, using~$\ell\le2 L h$. For~$\mathcal U_x$ move endpoints into the rectangle by at most~$3h+3$ in maximum norm to ensure a margin of at least~$h$ on all sides. Its side lengths are at least~$10\ell$ for~$K\ge10$. Join the end offsets by prescribed paths within it of cost~$O(h)$ with exponentially small failure probability. Split the new chord into at most~$C_K L$ steps of length at most~$c_2 h$, rounded to the lattice. Each can be joined in the plane with cost at most its norm plus~$h/L$ by~\eqref{ordinary}, with failure probability of the form~\eqref{rare}, taking~$C_1$ in~\eqref{lengths} sufficiently large. Choose~$c_2$ small and then~$L$ large so these costs are too small to reach the margin, outside a further event exponentially small in~$h$ by Kesten's bound. Rounding costs~$O_K(L)$ in the norm sum. All polynomial factors in~$\ell$ from these estimates can be absorbed in~\eqref{rare}.

Call~$x$ good if~$\mathcal U_x,\mathcal D_x$ hold and the conditional probability of~$\mathcal D_x$ given all weights outside the internal edges of~$B_x$ is at least~$0.99$. This last condition is local, depending only on~$B(x,K'\ell)$. By Markov's inequality,~\eqref{rare} bounds the failure probability up to a constant. For any good~$x$, redraw all weights internal to~$B_x$ independently. Thus in the new field, conditionally on the entire old field,~$\mathcal D_x^{\setminus A}$ has probability at least~$0.99$ and is independent of every event on the redrawn edges in~$A$.

\begin{lemma}\label{find}
For~$R\ge100\ell$ the probability of a nearest-neighbor path of non-good vertices in~$B(p,2R)$ of diameter at least~$R/2$ is at most
\begin{equation}\label{avoid}
 C\exp(-c_1 R/L^{C_3}) .
\end{equation}
This event can be tested using only edges internal to~$B(p,C_*R)$, increasing~$C_*$ by a fixed factor.
\end{lemma}

\begin{proof}
Tile by disjoint lattice squares of side~$\ell$ and mark a tile if it contains a non-good vertex. The mark probability is bounded by~\eqref{rare} with adjusted constants by a union bound, and marks have fixed finite dependence range in tile units. Such a path gives a simple chain of at least~$c_2 R/\ell$ touching marked tiles. There are~$C(R/\ell)^2$ possible first tiles and at most eight choices at each step. A fixed fraction along a simple chain can be selected at mutual distances beyond the dependence range. Multiplying probabilities for this selection and summing the geometric series gives~\eqref{avoid}, since~$h/L^{C_2}$ is large and~$\ell\le2 L h$.
\end{proof}`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:35:21</summary>

````text
<current_time_reminder>It is 2026-12-13 01:35:21 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:35:26 UTC

The finite crossing estimate now has explicit bounds. A fast crossing in a narrow tube costs at most \(1.1bh\) in negative log probability, while two disjoint crossings cost at least \(1.7bh\), even with slack in the second threshold. I’m checking the conditioning carefully because the location of the tube is chosen from the old minimizing path.

*Tool call — 2026-12-13 01:36:06*

````text
exec
await eval(load('conote'))(String.raw`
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

Extend all used starts to the left on horizontal segments and join the two starts of each type on a remote vertical line, allowing coincident starts within a type. The two connections are disjoint by ordering. Extend tails similarly to the right and join them there. Truncate each extended arm at first entry from the exterior into its ball. This leaves three disjoint connected sets outside the two balls, each adjacent to both balls and accessible from the outer face. Add an exterior vertex with edges to the three sets. Each ball is finite almost surely by Kesten's bound, and connected by minimizing paths. Contracting the sets and the balls gives a~$K_{3,3}$ minor of a finite planar graph, a contradiction.
\end{proof}

\begin{lemma}\label{eraselemma}
Let~$r\ge h$ be large and dyadic. Let~$\mathcal E_p$ depend only on weights internal to~$B(p,C_*r)$, be independent of the lag in its definition and have probability at most~$\epsilon$. Then
\begin{equation}\label{erasebd}
 \int_\R\sum_p\PP(E_p(h,c),\ p\text{ regular above }2r,\ \mathcal E_p)\,\diff c
 \le C\epsilon\big(r^3+J(Cr)\big).
\end{equation}
\end{lemma}

\begin{proof}
This is the replacement argument of~\cite[Section~4]{lat} and~\cite[Section~2]{pen} with the coarse tests. Within distance~$C_4 r$ of either endpoint of the starting interval (or either singleton start), count directly by~\eqref{band}, at total cost~$C\epsilon r^3$. Choose~$C_4$ large at the end. At other centers fix~$c$ and the exterior of~$B(p,C_*r)$. If an old filling realizes the regular contact, a fresh filling realizes~$E_p(Cr,c)$ with probability at least~$1/2$, as we now show.

In the fresh field require all pairs of strip vertices of the square to be joined within it at cost at most~$C_5 r$, an event of at least the stated probability by prescribed paths. There is an interior column next to any face in the square. In the old field~\eqref{coarse} at a larger dyadic radius gives the same cost bound, allowing paths to leave the square. In either direction replace the portion between first and last visits to the square. This changes every distance by at most~$C_5 r$, and gives the same bound for~$D,V,U$. In particular the route condition at~$p$ holds in the fresh field with allowance~$Cr$.

The old witnesses are within ordinary distance~$C_6r$ of~$p$ by~\eqref{coarse} at all larger scales. The time of first arrival to the square in either field is at least~$D(p)-C_5r$ with~$D$ old. If both old strict prefixes start at distance greater than~$B r$ from~$p$, stop each at distance~$B r/2$ up to rounding. By~\eqref{coarse} and~$D(\text{witness})\le D(p)+h$, both stops have arrival time strictly less than~$D(p)-C_5r$ when~$B$ is a sufficiently large fixed constant. They retain their strict types and are within fresh passage time~$Cr$ of~$p$ by the old upper tests and the replacement. This covers the singleton case for~$C_4>B$.

Otherwise~$p$ is within~$Br$ of the starting face and its height is within~$Br$ of~$I$. Write~$G=\min(G_1,G_2+c)$ and take~$i_*$ nearest to~$p_2$ in~$I$. Then~$D(p)\le G(i_*)+C_B r$. Both used starts for the witnesses are within~$C'_B r$ of~$p$. Indeed a start~$i$ pays at least~$G(i_*)-(\mt-\kappa)|i-i_*|$ and has distance to the witness at least
\[
  \mt|i-i_*|-C_B r-2\epsilon_*|i-i_*|
\]
by~\eqref{coarse} at the dyadic radius covering it and the witness. Here and below take~$\epsilon_*<\kappa/20$, also sufficiently smal
… [1080 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:36:06</summary>

````text
<current_time_reminder>It is 2026-12-13 01:36:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:36:45*

````text
exec
await eval(load('conote'))(String.raw`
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

The old and new upper tests give the first distance estimate by replacement between first and last visits to~$B_x$. It applies to~$U,D,V$ as well. If the cost on the old tail between~$p$ and~$x$ is~$l_0$, then
\[
 D(x)\ge U-V(x)\ge D(p)+l_0-h\ge D(p)+c_1 R
\]
by~\eqref{coarse}. Every vertex of~$B_x$ therefore has old arrival at least~$D(p)+c_2 R$ by~$\mathcal U_x$ and~$R\gg\ell$. Up to a first visit the field is unchanged. Hence the arrivals and strict types at~$p$ and its witnesses are preserved, as are connecting paths to them of cost at most~$h$. This proves the first assertion.

On the old tail let~$u$ be its first vertex in~$B_x$ and~$w$ its last. The portion from~$u$ to~$w$ costs at least
\[
 \mu(x-u)+\mu(z)+\mu(w-y)-3h
\]
by~$\mathcal D_x$ applied to the three subpaths, regardless of exits and returns. In the new field use~$\mathcal U_x$ for~$u$ to~$\bar x$ and~$\bar y$ to~$w$, and use the fast crossing between~$\bar x,\bar y$. This saves at least~$S-C_K h$ including the translation errors and gives~\eqref{gained} with a constant depending on~$K$.

Consider now any new route satisfying~\eqref{threshold}. On a subpath avoiding~$A$ we can go back to the old field with an increase of at most~$(C_K+1)h$. Indeed between first and last visits to~$B_x$ the new lower test~$\mathcal D_x^{\setminus A}$ and the old upper test~$\mathcal U_x$ give exactly this comparison. The increase is zero if there is no visit. Thus the route must hit~$\mathcal H$ for large~$M$, since otherwise its old cost would be less than~$U$. Let~$v_1,v_2$ be its first and last visits to~$\mathcal H$. Apply the comparison on the portions before and after those visits. Join~$v_1,v_2$ in the old field at cost at most~$\mu(v_2-v_1)+C_K h$. Since the resulting old route costs at least~$U$, the new middle portion has cost at most
\begin{equation}\label{middle}
 \mu(v_2-v_1)-S+(C_7+7+3C_K)h\le\mu(v_2-v_1)-S+M h .
\end{equation}
Take~$M$ larger than the fixed constant on the left. This cost is at most~$C_9\ell$ with~$C_9$ depending only on the norm, since~$S\ge2M h$ and the tube has diameter at most~$2\ell$. The middle stays in~$B_x$. Otherwise between a last tube visit before an exit and the corresponding vertex on the square boundary it would avoid~$A$ and cost at least~$(K-3)\ell\min_{|v|=1}\mu(v)-h$ by~$\mathcal D_x^{\setminus A}$. Choose~$K$ large enough to rule this out before fixing~$C_K,C_7,M$.

For any visit to~$\mathcal H$ on such a route the time~$t$ including the starting offer satisfies, at its vertex~$v$,
\[
 t\le U-V'(v)\le U-V(p)+C R\le D'(p)+C R .
\]
This follows from~\eqref{threshold}, the uniform distance comparison, and the old upper test~\eqref{coarse} about~$p$. If both prefixes in the last assertion ended later than this time bound, every tube visit of both routes would be on their respective prefixes by nonnegativity. The prefixes are disjoint by strict types. We would have two disjoint paths satisfying~\eqref{middle} within~$B_x$, an event that was excluded. This proves the last assertion.
\end{proof}`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:36:45</summary>

````text
<current_time_reminder>It is 2026-12-13 01:36:45 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:36:49 UTC

The conditioning step works by redrawing a whole square around the chosen crossing. Outside the narrow tube, I can test for cheap detours using only edges that the crossing doesn’t use. This leaves the crossing probability intact and lets the disjoint-path bound rule out a later pair of competing arrivals. I’m now summing the exceptional cases.

*Tool call — 2026-12-13 01:37:45*

````text
exec
await eval(load('conote'))(String.raw`
\section{Counting and iteration}

For each integer~$m\ge h$ let
\[
 \cA_m=\{q:\ D(q)+V(q)\le U+m,\ 
     \text{both strict types within passage time }h\text{ of }q\}.
\]
In particular~$\cA_m$ consists of contacts at allowance~$m$. A vertex~$p$ is marked at~$m,R$ if
\begin{equation}\label{marked}
 p\in\cA_m,\qquad
 \max_{q\in\cA_m} D(q)\le D(p)+C_{10}R,\qquad
 \{q:d(p,q)\le C_{11}R\}\subseteq B(p,C_{12}R).
\end{equation}
All sets here are finite almost surely by the argument for~\eqref{apriori}. We will only use~$h\le m\le C_{13}\ell$. First choose~$C_{10},C_{13}$ below, then~$C_{11}>C_{10}+10C_{13}$, and finally~$C_{12}$ sufficiently large.

On the event in Lemma~\ref{activation}, take
\[
 m=\lfloor U-S+(C_7+2)h-U'\rfloor .
\]
Then~$h\le m\le C_{13}\ell$ by~\eqref{gained} and the distance comparison. In the new field~$p\in\cA'_m$. For any~$q\in\cA'_m$ its witnesses give two routes as in~\eqref{threshold}, since each costs at most~$U'+m+2h$. By the lemma~$D'(q)\le D'(p)+C_8 R+h$. Also~$d'(p,q)\ge d(p,q)-C\ell$ and the old lower tests bound the ordinary radius of the new ball in~\eqref{marked} by~$C_{12}R$. Thus~$p$ is marked in the new field for one such~$m$.

For a fixed field and lag, two vertices marked at the same~$m,R$ have arrivals within~$C_{10}R$. By Lemma~\ref{top} and the last bound in~\eqref{marked} there are at most~$C R^2$ such vertices. Their existence requires a band of lags of length at most~$6m$ by~\eqref{band}. Consequently
\begin{equation}\label{marktotal}
 \int_\R\sum_p\sum_{h\le m\le C_{13}\ell}
    \PP(p\text{ marked at }m,R)\,\diff c\le C R^4 .
\end{equation}
For fixed~$p,c$, on~\eqref{old} some~$x\in B(p,2R)$ gives conditional probability at least~$e^{-1.2b h}$ of a mark in the field with~$B_x$ redrawn. Sum over all such~$x$ and take expectations, dropping the old conditions on the right. For each fixed choice of~$x$ the redrawn field has the ordinary law. There is no need to identify the chord in this field. Thus~\eqref{marktotal} bounds the contribution from~\eqref{old} to~$J(h)$ by
\begin{equation}\label{goodcontrib}
 C R^6 e^{1.2b h}.
\end{equation}

The remaining regular centers within~$4R$ of the terminal face contribute at most~$C h R^2$. Indeed~$|V(p)-F(p_2)|\le C R$ there. For the upper bound use the horizontal terminal point and~\eqref{coarse}. For the lower bound use~\eqref{coarse} at larger radii and~$\Lip F\le\mt-\kappa$. Thus at two such contacts~$p,q$ at the same lag
\[
 d(p,q)\le |D(p)-D(q)|+10h\le (\mt-\kappa)|p_2-q_2|+C R .
\]
The lower test gives~$d(p,q)\ge(\mt-2\epsilon_*)|p_2-q_2|-C R$, so the diameter is at most~$C R$. Count and use~\eqref{band}.

\begin{proof}[Proof of Theorem~\ref{main}]
Take~$h$ sufficiently large. With fixed~$P$ as in Proposition~\ref{onevstwo} and~$0<\theta<1/(2P)$ set
\begin{equation}\label{choice}
 b=b(h)=(\log\log h)^{-\theta},\qquad L=\exp(b^{-P}),\qquad
 e^{b h}\le R<2e^{b h}\quad(R\ \text{dyadic}).
\end{equation}
These parameters satisfy all the size conditions, in particular~$h\ge L^{C_1}$ and~$R/\ell\to\infty$.

The contribution from centers failing regularity above~$R$ is bounded by applying Lemma~\ref{eraselemma} at the largest failing dyadic radius~$r\ge R$, almost surely finite. For regular centers farther than~$4R$ from the terminal face with the event of Lemma~\ref{find}, apply Lemma~\ref{eraselemma} at~$R$ with that extra event. It is local and independent of the lag in its definition, even though the path in the application would have been chosen depending on the lag. Together with~\eqref{goodcontrib} and the terminal count this yields, with fixed constants,
\begin{equation}\label{finalrec}
 \begin{split}
 J(h)\le {}& e^{C_{14} b h}
  +C\exp(-c_1 R/L^{C_3})\big(R^3+J(CR)\big)\\
 &+C\sum_{r\ge R\ {\rm dyadic}}e^{-c_1 r}\big(r^3+J(Cr)\big).
 \end{split}
\end{equation}
When the far region is empty we simply omit that step.

Take~$D_0>C_{14}+1$ and put~$f(u)=\exp(D_0 b(u)u)$. The essential separation of scales is
\[
 b(CR)L^{C_3}\le C(\log h)^{-\theta}
     \exp\big(C_3(\log\log h)^{P\theta}\big)\longrightarrow0 .
\]
Thus for large~$h$ the second term with~$J(CR)$ replaced by~$f(CR)$ is bounded by~$C\exp(-c_1 R/(2L^{C_3}))$, and the dyadic sum with~$f$ is exponentially small in~$R$. At fixed~$N,I$ the supremum of~$J(u)/f(u)$ for~$u\ge h_0$ is finite by~\eqref{apriori}. Dividing~\eqref{finalrec} by~$f(h)$ and taking this supremum bounds it by one plus half itself for a fixed sufficiently large~$h_0$, uniformly in all parameters. Monotonicity below~$h_0$ proves~\eqref{subexp}.
\end{proof}

\section{Consequence for vertical shifts}\label{shift}

Let~$H_p$ be one plus the sum of strip weights on all edges internal to~$B(p,10)$. We have
\begin{equation}\label{integrable}
 \int_\R \E\sum_p H_p\one_{E_p(H_p,c)}\,\diff c\le C .
\end{equation}
Indeed, for large dyadic~$h$ and~$h/2<H_p\le h$, use allowance~$h$. For centers regular above~$h$ apply Lemma~\ref{eraselemma} at~$h$ with~$\mathcal E_p=\{H_p>h/2\}$ of probability~$C e^{-c_1 h}$ or less. For the other centers sum over the largest failing radius as in~\eqref{finalrec}. These contributions remain summable after multiplication by~$h$ by taking~$\epsilon$ sufficiently small in~\eqref{subexp}. The bounded~$H_p$ range follows directly from that theorem.

\begin{cor}\label{move}
In the ordered family case of~\eqref{lip}, let~$i,j$ be the endpoints of a self-avoiding minimizing route, and~$W_1$ the event that the first family wins. For each~$\sigma=\pm1$ one can couple a field with the original law to the given one such that, for almost every lag, almost surely,
\begin{align}
 U^{\rm new}_{\Z}(c)\le U+\sum_p H_p\one_{E_p(H_p,c)}
  +\one_{W_1}\big(G_1(i+\sigma)-G_1(i)+F(j+\sigma)-F(j)\big).
 \label{shiftbound}
\end{align}
Here the new infimum allows every integer start, and the functions in~\eqref{lip} are given on all integers. The coupling can depend on the lag and sign.
\end{cor}

\begin{proof}
Run the exploration of~\cite[P
… [2552 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:37:45</summary>

````text
<current_time_reminder>It is 2026-12-13 01:37:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:37:48*

````text
exec
await eval(load("ep"))("grep -A2 '^\\\\title' aperture.tex lattice.tex; cat checks/inspect_growth.py | head -55")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

aperture.tex:\title{Endpoint penalties and fluctuations\\in planar lattice first-passage percolation}
aperture.tex-\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
aperture.tex-\date{}
--
lattice.tex:\title{Competition and the fluctuation scale\\on the square lattice}
lattice.tex-\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
lattice.tex-\date{}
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
    if re.match(r"\\(?:section|subsection|paragraph|begin\{(?:lemma|cor|prop|thm)\})",l): starts.append((i,l))
for j,(i,l) in enumerate(starts):
    e=starts[j+1][0] if j+1<len(starts) else len(s.splitlines())+1
    z='\n'.join(s.splitlines()[i-1:e-1])
    print(f'{i}-{e-1}',l[:120], ' '.join(dict.fromkeys(re.findall(r"\\(?:eqref|ref)\{(.*?)\}",z))))


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:37:48</summary>

````text
<current_time_reminder>It is 2026-12-13 01:37:48 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:37:52 UTC

The exceptional cases now sum. The important choice is to let the price per unit of saving decrease slowly as the allowed error grows. That gives a uniform contact bound without a curvature or differentiability assumption on the lattice shape. I’ll build the draft and check the proof before using it.

*Tool call — 2026-12-13 01:37:54*

````text
exec
let s=await eval(load('readEP'))('lattice.tex')
let bib=s.split('\n').filter(l=>/^\\bibitem\{(AB|ADH|BK|vBK|Mar)\}/.test(l)).join('\n')
await eval(load('conote'))(String.raw`\begin{thebibliography}{10}
${bib}
\bibitem{lat} \emph{Competition and the fluctuation scale on the square lattice}, companion research draft.
\bibitem{pen} \emph{Endpoint penalties and fluctuations in planar lattice first-passage percolation}, companion research draft.
\end{thebibliography}
\end{document}`)
await eval(load("compileEP"))("corridors")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.7 seconds
Output:


Pages:           15
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
604:Overfull \hbox (13.82176pt too wide) in paragraph at lines 516--518
625:Underfull \hbox (badness 2856) in paragraph at lines 558--559

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:37:56</summary>

````text
<current_time_reminder>It is 2026-12-13 01:37:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:37:59*

````text
exec
await eval(load('ep'))("nl -ba corridors.tex | sed -n '511,562p'; sed -n '600,635p' checks/build/corridors.log; python checks/inspect_growth.py corridors.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

   511	
   512	Take~$D_0>C_{14}+1$ and put~$f(u)=\exp(D_0 b(u)u)$. The essential separation of scales is
   513	\[
   514	 b(CR)L^{C_3}\le C(\log h)^{-\theta}
   515	     \exp\big(C_3(\log\log h)^{P\theta}\big)\longrightarrow0 .
   516	\]
   517	Thus for large~$h$ the second term with~$J(CR)$ replaced by~$f(CR)$ is bounded by~$C\exp(-c_1 R/(2L^{C_3}))$, and the dyadic sum with~$f$ is exponentially small in~$R$. At fixed~$N,I$ the supremum of~$J(u)/f(u)$ for~$u\ge h_0$ is finite by~\eqref{apriori}. Dividing~\eqref{finalrec} by~$f(h)$ and taking this supremum bounds it by one plus half itself for a fixed sufficiently large~$h_0$, uniformly in all parameters. Monotonicity below~$h_0$ proves~\eqref{subexp}.
   518	\end{proof}
   519	
   520	\section{Consequence for vertical shifts}\label{shift}
   521	
   522	Let~$H_p$ be one plus the sum of strip weights on all edges internal to~$B(p,10)$. We have
   523	\begin{equation}\label{integrable}
   524	 \int_\R \E\sum_p H_p\one_{E_p(H_p,c)}\,\diff c\le C .
   525	\end{equation}
   526	Indeed, for large dyadic~$h$ and~$h/2<H_p\le h$, use allowance~$h$. For centers regular above~$h$ apply Lemma~\ref{eraselemma} at~$h$ with~$\mathcal E_p=\{H_p>h/2\}$ of probability~$C e^{-c_1 h}$ or less. For the other centers sum over the largest failing radius as in~\eqref{finalrec}. These contributions remain summable after multiplication by~$h$ by taking~$\epsilon$ sufficiently small in~\eqref{subexp}. The bounded~$H_p$ range follows directly from that theorem.
   527	
   528	\begin{cor}\label{move}
   529	In the ordered family case of~\eqref{lip}, let~$i,j$ be the endpoints of a self-avoiding minimizing route, and~$W_1$ the event that the first family wins. For each~$\sigma=\pm1$ one can couple a field with the original law to the given one such that, for almost every lag, almost surely,
   530	\begin{align}
   531	 U^{\rm new}_{\Z}(c)\le U+\sum_p H_p\one_{E_p(H_p,c)}
   532	  +\one_{W_1}\big(G_1(i+\sigma)-G_1(i)+F(j+\sigma)-F(j)\big).
   533	 \label{shiftbound}
   534	\end{align}
   535	Here the new infimum allows every integer start, and the functions in~\eqref{lip} are given on all integers. The coupling can depend on the lag and sign.
   536	\end{cor}
   537	
   538	\begin{proof}
   539	Run the exploration of~\cite[Proposition~3.2]{lat} from the given offers. Finalize vertices in increasing order of arrival, reading incident edges still unread when finalizing a vertex. Resolve ties by fixed rules. The first reached endpoint of each edge and its strict type are known before revealing that edge. This is Dijkstra's algorithm with nonnegative weights. It reaches every vertex, since each sublevel of~$D$ is finite, and works also for zero weights. For almost every lag types are strict almost surely.
   540	
   541	Send an edge first reached by family one to its translate by~$\sigma e_2$, and one first reached by family two to itself. Discard its weight if that destination is 
… [6369 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:37:59</summary>

````text
<current_time_reminder>It is 2026-12-13 01:37:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:38:04*

````text
exec
text([load("websearch"),load("epfreeze")])
await eval(load("ep"))("grep -n '[:;]' corridors.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(key,queries,opt={})=>{let r=await tools.web__run({search_query:queries.map(q=>({q})),response_length:'long',...opt});store(key,r);text(String(r).split(\"--------------------------------------------------------------------------------\").map(x=>x.trim().split(\"\\n\")[0].slice(0,200)).slice(0,24).join(\"\\n\"))}","async (n,v)=>await eval(load(\"ep\"))(\"cp \"+n+\".tex checks/\"+n+\"-v\"+v+\".tex; sha256sum \"+n+\".{tex,pdf} > checks/\"+n+\"-v\"+v+\".sha256; python3 checks/inspect_growth.py checks/\"+n+\"-v\"+v+\".tex > checks/\"+n+\"-v\"+v+\".inventory; head -6 checks/\"+n+\"-v\"+v+\".inventory\")"]
180:Fix~$C_0<\infty$. Let~$0<\eta<1/10$ and~$\log n\ge C\eta^{-2}$. There is a deterministic collection of edge sets, grouped by the scales~$s=n2^{-j}$ in~$[n^{1/10},n^{1/5}]$, with the following properties:
189:Parametrize the path at constant speed by~$X:[0,n]\to\R^2$, using linear interpolation. On every dyadic subinterval~$H$ of~$[0,n]$ let~$e_H$ be the maximal distance from this interpolant to its chord at the same parameter, divided by~$|H|$. Use~$\delta_H$ for the analogous quantity at the midpoint. The increments of successive dyadic chord velocities on halves of~$H$ have magnitude~$2\delta_H$. Orthogonality in the two coordinates and the Lipschitz bound give
234: \cR(z,h)=\{w\in\Z^2:\ \operatorname{dist}_\infty(w,[0,z])\le h\}.
319:where the large integer~$K$ is fixed below. The edges internal to this set are the ones that can be replaced. The following two certificates will be used:
461: \cA_m=\{q:\ D(q)+V(q)\le U+m,\ 
468: \{q:d(p,q)\le C_{11}R\}\subseteq B(p,C_{12}R).
557:\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/CurvatureVariance.pdf}{version at \texttt{95ee324}}.
558:\bibitem{ADH} A.~Auffinger, M.~Damron and J.~Hanson, \emph{50 years of first-passage percolation}, \href{https://arxiv.org/abs/1511.03262}{arXiv:1511.03262}.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:38:04</summary>

````text
<current_time_reminder>It is 2026-12-13 01:38:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:38:08*

````text
exec
let r=await tools.web__run({find:[{ref_id:'https://arxiv.org/pdf/1511.03262',pattern:'useful'},{ref_id:'https://arxiv.org/pdf/1105.4172',pattern:'useful'}],response_length:'short'})
text(r)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

 (https://arxiv.org/pdf/1511.03262)
citeturn85view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 160; Source: find({"ref_id":"https://arxiv.org/pdf/1511.03262","pattern":"useful"}); Total lines: 8357
L424@P11: dating back over thirty years, say simply that the time constant is a continuous function
L425@P11: of the edge-weight distribution.
L426@P11: Theorem 2.7 (Cox-Kesten [54], Kesten [113]). The time constant µ(e1) is continuous
L427@P11: under weak convergence of i.i.d. distribution. That is, if (Fn)n is a sequence of distribution functions for the edge weight τe with Fn ⇒ F, and if (µn(e1)), µ(e1) denote the
L428@P11: respective time constants, then
L429@P11: limnµn(e1) = µ(e1) .
L430@P11: While the preceding result is not strong enough to preserve curvature, it does guarantee a certain semicontinuity property of the set of extreme points of B. In [58], this was
L431@P11: used to establish the existence of limit shapes with arbitrarily many extreme points for
L432@P11: some nonatomic edge weight distributions; improvements to Theorem 2.7 could be useful
L433@P11: for similar constructions. One existing improvement of Theorem 2.7 is the recent work of
L434@P11: Garet, Marchand, Procaccia and Th´eret [83], which establishes an analogous continuity
L435@P11: result in the case that the edge weights are allowed to assume the value τe = +∞.
L436@P11: On the other hand, when comparing distributions F, F˜ which obey certain stochastic
L437@P11: orderings, much more can be said [54, Theorem 3] (see also [98, Section 6.4] and [52]).
L438@P11: When F˜(t) ≤ F(t) for all t ∈ R, it is possible to provide an easy answer to this question, as
L439@P11: we can straightfowardly couple the passage times to obtain µ(e1) ≤ µ˜(e1). The question
L440@P11: above was considered by several authors [113, 132, 164]. A gorgeous answer came with
L441@P11: the work of van den Berg and Kesten [164] proving the strict inequality µ(e1) < µ˜(e1) if
L442@P11: F is strictly more variable than F˜. Here we follow an extension of the van den Berg -
L443@P11: Kesten comparison theorem provided by Marchand [132].
L444@P11: Definition 2.8. Let F and F˜ be two distributions on R. We say that F is more
L1658@P33: t = 20000. In blue, the shape of a circle of radius T(0, te1). Simulations and figures are
L1659@P33: courtesy of S.-E. Alm and M. Deijfen.
L1660@P33: 3 Fluctuations and concentration bounds
L1661@P33: The passage time between 0 and a vertex x ∈ Z
L1662@P33: d
L1663@P33: can be approximated (almost surely)
L1664@P33: as
L1665@P33: T(0, x) = µ(x) + o(kxk1),
L1666@P33: due to the shape theorem. Quantifying the error term is the main subject of this section.
L1667@P33: It has been traditionally analyzed in two pieces:
L1668@P33: o(kxk1) = T(0, x) − ET(0, x)
L1669@P33: | {z }
L1670@P33: random f luctuations
L1671@P33: + ET(0, x) − µ(x)
L1672@P33: | {z }
L1673@P33: non−random f luctuations
L1674@
… [8381 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:38:10</summary>

````text
<current_time_reminder>It is 2026-12-13 01:38:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:38:13*

````text
exec
let r=await tools.web__run({open:[{ref_id:'turn85view0',lineno:460}],response_length:'short'})
text(String(r).split(/\n/).filter(l=>/^L(44|45|46|47|48)/.test(l)).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

L440@P11: above was considered by several authors [113, 132, 164]. A gorgeous answer came with
L441@P11: the work of van den Berg and Kesten [164] proving the strict inequality µ(e1) < µ˜(e1) if
L442@P11: F is strictly more variable than F˜. Here we follow an extension of the van den Berg -
L443@P11: Kesten comparison theorem provided by Marchand [132].
L444@P11: Definition 2.8. Let F and F˜ be two distributions on R. We say that F is more
L445@P11: variable than F˜ if for every concave increasing function φ : R → R,
L446@P11: Z
L447@P11: φ dF ≤
L448@P11: Z
L449@P11: φ dF˜
L450@P11: when the two integrals exist. If in addition F 6= F˜ then we say that F is strictly more
L451@P11: variable than F˜.
L452@P11-12: 12Example 2.9. If F˜ stochastically dominates F then F is more variable than F˜.
L453@P12: Example 2.10. For any non-negative random variable X and any constant M the
L454@P12: distribution of X ∧ M is more variable than the distribution of X.
L455@P12: Example 2.11. For 0 < p < 1 and ρ a probability measure, consider the probability
L456@P12: measures ˜ν = pδa + (1−p)ρ and ν = (p/2)δa− + (p/2)δa+ + (1−p)ρ. Writing Fπ for the
L457@P12: probability distribution associated to a probability measure π, then Fν is strictly more
L458@P12: variable than Fν˜.
L459@P12: Theorem 2.12 (van den Berg-Kesten [164], Marchand [132]). Assume that d = 2 and
L460@P12: suppose that F(0) < pc. If F is strictly more variable than F˜ then µ(e1) < µ˜(e1).
L461@P12: For x 6= e1 a version of µ(x) < µ˜(x) can also be found in [132, 164]. Van den BergKesten-Marchand’s comparision theorem also comes with a nice remark that gets rid of
L462@P12: some na¨ıve intuition. Suppose that the distribution of the passage time has unbounded
L463@P12: support. One may (wrongly) imagine that there exists a threshold M such that an
L464@P12: optimal path between 0 and ne1, n large, never takes a linear fraction of edges with
L465@P12: weights above M. However, the theorem above implies that, if one truncates the passage
L466@P12: time at level M, the time constant µM(e1) of the truncated model is strictly less than the
L467@P12: original µ(e1). Thus, it is more efficient for the model to use a certain positive proportion
L468@P12: of edges with very large passage time than to try to always avoid them.
L469@P12: This remark leads also to the following question, which seems to be open.
L470@P12: Question 2. Suppose that the support of the distribution of τe equals R
L471@P12: +. Let
L472@P12: Xn = max{τe : e is in a geodesic from 0 to ne1}.
L473@P12: How does Xn scale with n?
L474@P12: The assumption F(0) < pc in Theorem 2.12 cannot be removed because of Theorem
L475@P12: 2.5. Now, let r be the infimum of the support of F. In higher dimensions, a version of
L476@P12: the theorem above is known [164] if F(r) < ~pc(d), where ~pc(d) is the critical probability
L477@P12: for directed edge percolation. The only missing case at this point i
… [970 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:38:14</summary>

````text
<current_time_reminder>It is 2026-12-13 01:38:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:38:19*

````text
exec
let r=await tools.web__run({find:[{ref_id:'https://arxiv.org/pdf/2311.12955',pattern:'useful'}],search_query:[{q:'van den berg kesten strict monotonicity passage time constant all directions useful law d≥2 Marchand arxiv'}],response_length:'short'})
text(String(r).split(/\n/).filter(l=>/arxiv\.org\/|all directions|strict monotonicity|useful distribution/.test(l)).map(t=>t.slice(0,200)).slice(0,16))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

["where \\(\\mu_G(x)\\) is a deterministic constant depending only on the distribution \\(G\\) and the point \\(x\\). This result was proved by Cox and Durrett in [5] in dimension 2 under some integrability co","citeturn87search16 [wordlim: 200] Published: 8.2 years ago; Crawled: 2 weeks ago; We assume here that the passage times are independent identically distributed with common law \\(\\nu\\) satisfying ..","A Hsu–Robbins–Erdos strong law in first-passage percolation (https://arxiv.org/pdf/1305.6260#page=2)","citeturn87search17 [wordlim: 200] Published: 11.3 years ago; Crawled: 2 weeks ago; A particular fact dating back to these early studies is that, under weak conditions, travel times grow linearly wi","Strict monotonicity for first passage percolation on graphs of polynomial growth and quasi-trees (https://arxiv.org/abs/2208.13922)","citeturn87academia18 [wordlim: 200] Published: 4.3 years ago; In 1993 van den Berg and Kesten proved a strict monotonicity theorem for first passage percolation on $\\mathbb{Z}^d$, $d \\ge 2$: given "," (https://arxiv.org/pdf/2311.12955)","citeturn87view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 10; Source: find({\"ref_id\":\"https://arxiv.org/pdf/2311.12955\",\"pattern\":\"useful\"}); Total lines: 808"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:38:20</summary>

````text
<current_time_reminder>It is 2026-12-13 01:38:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:38:24*

````text
exec
let r=await tools.web__run({open:[{ref_id:'https://arxiv.org/pdf/2208.13922',lineno:20}],response_length:'short'})
text(String(r).split(/\n/).slice(0,55))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

[" (https://arxiv.org/pdf/2208.13922)","citeturn88view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 55; Source: open({\"ref_id\":\"https://arxiv.org/pdf/2208.13922\",\"lineno\":20}); Total lines: 4621","L0@P0: Strict monotonicity for first passage percolation on","L1@P0: graphs of polynomial growth and quasi-trees","L2@P0: Christian Gorski *","L3@P0: Northwestern University","L4@P0: August 31, 2022","L5@P0: Abstract","L6@P0: In [20] van den Berg and Kesten prove a strict monotonicity theorem for first passage per\u0002colation on Z","L7@P0: d","L8@P0: , d ≥ 2: given two probability measures ν and ˜ν with finite mean, if ˜ν is strictly","L9@P0: more variable than ν and ν is subcritical in an appropriate sense, the time constant associated","L10@P0: to ˜ν is strictly smaller than the time constant associated to ν. In this paper, an analogous re\u0002sult is proven for (not necessarily almost-transitive) graphs of strict polynomial growth and","L11@P0: for bounded degree graphs quasi-isometric to trees which satisfy a certain geometric condition","L12@P0: we call “admitting detours.” It is also proven that if a bounded degree graph does not admit","L13@P0: detours, then such a strict monotonicity theorem with respect to variability cannot hold. Large","L14@P0: classes of graphs are shown to admit detours, and we conclude that for example any Cayley","L15@P0: graph of a virtually nilpotent group which is not isomorphic to the standard Cayley graph of Z","L16@P0: satisfies strict monotonicity with respect to variability, as does any Cayley graph of F o Fk, F","L17@P0: a nontrivial finite group and Fk a free group.","L18@P0: Moreover, it is proven that for graphs of strict polynomial growth and bounded degree","L19@P0: graphs quasi-isometric to trees, if the weight measure is subcritical in an appropriate sense,","L20@P0: then it is “absolutely continuous with respect to the expected empirical measure of the geodesic.”","L21@P0: This implies a strict monotonicity theorem with respect to stochastic domination of measures,","L22@P0: whether or not the graph admits detours.","L23@P0: 1 Introduction","L24@P0: Given an infinite graph G and a probability measure ν supported on [0, ∞), we can create a random","L25@P0: metric T on the vertex set V of G in a natural way; the “length” or “weight” of each edge is","L26@P0: an independent random variable sampled according to ν, and the distance between two vertices","L27@P0: is simply the total “length” of the “shortest” edge path between them. This model is called first","L28@P0: passage percolation and was introduced by Hammersley and Welsh [12] as a model for the spread","L29@P0: *Department of Mathematics, Northwestern University, Email: [email redacted], research","L30@P0: partially supported by NSF Grant DMS-1502632 RTG: Analysis on Manifolds.","L31@P0: 1","L32@P0-1: arXiv:2208.13922v1 [math.PR] 29 Aug 2022of fluid through 
… [930 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:38:25</summary>

````text
<current_time_reminder>It is 2026-12-13 01:38:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:38:28*

````text
exec
let r=await tools.web__run({open:[{ref_id:'turn88view0',lineno:121}],response_length:'short'})
text(String(r).split(/\n/).filter(l=>/^L(9\d|1[0123]\d)/.test(l)).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

L90@P1: not isomorphic as a graph to the standard Cayley graph of Z, then G has the vdBK property.
L91@P1: One might wonder if all graphs have the vdBK property. This is not true; the easiest counterexample is when the graph G is a tree. In this case, since there is only one self-avoiding path between
L92@P1: any two points, we have that ET(x,y)
L93@P1: d(x,y)
L94@P1: is a constant equal to the mean of ν. It is easy to produce two
L95@P1: different probability measures ν, ν˜ with the same mean such that ˜ν is more variable than ν (see the
L96@P1: proof of Theorem 4.1). This is, of course, why the standard Cayley graph of Z had to be excluded
L97@P1: from the above theorem.
L98@P1: However, trees are not the only counterexample. Consider the Cayley graph of the free group
L99@P1: F(a, b) on the two letters a, b which is associated to the [redundant] generating set {a, b, ab} (see
L100@P1: Figure 1). It is not hard to see that, although there is more than one self-avoiding path between
L101@P1: any two points, each self-avoiding path between two points must pass through every vertex of the
L102@P1-2: 2Figure 1: The Cayley graph of the free group F(a, b) with respect to the generating set {a,b,ab}.
L103@P2: In green is the unique edge-geodesic path from 1 to ab−1ab. Every self-avoiding path from 1 to
L104@P2: ab−1ab in this graph must visit all the vertices of the green path and can only use green or black
L105@P2: edges.
L106@P2: edge-geodesic path between those two points, and that each step, one only has the choice to travel
L107@P2: along the edge lying in the geodesic, or to take a particular path of length two. Hence, in this case
L108@P2: ET(x,y)
L109@P2: d(x,y)
L110@P2: is a constant given by E min(w1,w2 + w3), where w1,w2,w3 are independent variables with
L111@P2: distribution ν. One can again produce two distinct distributions, one more variable than the other,
L112@P2: such that their “time constants” are equal, contradicting the vdBK property.
L113@P2: It turns out that the crucial property for determining whether a graph is vdBK is a property of
L114@P2: the graph which we call “admitting detours” (defined in Section 4). If a bounded degree graph
L115@P2: does not admit detours, then it is not vdBK (Theorem 4.1 below). On the other hand, our main
L116@P2: theorems prove that given one of two quite different “large scale” assumptions on the geometry of
L117@P2: G, admitting detours implies the vdBK property:
L118@P2: Theorem 1.2. Let G be a graph of strict polynomial growth. Then G is vdBK if and only if G
L119@P2: admits detours.
L120@P2: Theorem 1.3. Let G be a bounded degree graph which is quasi-isometric to a tree. Then G is
L121@P2: vdBK if and only if G admits detours. In fact, if G admits detours, then whenever ν˜ is strictly more
L122@P2: variable than ν, we have ET˜
L123@P2:  ET.
L124@P2: The first theorem is used to prove Theorem 1.1: the latter follows from the former once we
L1
… [1567 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:38:29</summary>

````text
<current_time_reminder>It is 2026-12-13 01:38:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:38:41*

````text
exec
await eval(load("epedit"))("corridors.tex",s=>s
.replace('with the following properties:', 'satisfying both conditions below.')
.replace('The following two certificates will be used:', 'We use two local certificates for this square.')
.replace(String.raw`Thus for large~$h$ the second term with~$J(CR)$ replaced by~$f(CR)$ is bounded by~$C\exp(-c_1 R/(2L^{C_3}))$, and the dyadic sum with~$f$ is exponentially small in~$R$.`, String.raw`Substituting~$f$ for~$J$ on the right, the second term is at most~$C\exp(-c_1 R/(2L^{C_3}))$ for large~$h$. The dyadic sum with~$f$ is exponentially small in~$R$.`)
.replace(String.raw`\begin{thebibliography}{10}`,String.raw`\begin{thebibliography}{10}\raggedright`)
.replace(String.raw`as in~\cite[Section~7]{lat}`,String.raw`as in~\cite{BK} and~\cite[Section~7]{lat}`)
.replace('There is~$v_*',String.raw`In particular the bounds in~\eqref{ordinary} are uniform over all directions. Constants~$C,c_1,c_2,\ldots$ can change between uses, and we reserve~$c$ for the starting lag. We take minimizing paths self-avoiding unless specified otherwise.

There is~$v_*`)
)
await eval(load("compileEP"))("corridors")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:


Pages:           15
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:38:43</summary>

````text
<current_time_reminder>It is 2026-12-13 01:38:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:38:52*

````text
exec
await eval(load('epfreeze'))('corridors',1)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

corridors-v1.tex f4f061e4a2bb459ad034638b3876a57cc3ca764026a8a68556d6b3789aa137d9
inventory 49687 567
missing [] multiple []
cites Counter({'lat': 7, 'pen': 2, 'lat,pen': 1, 'AB': 1, 'ADH': 1, 'vBK,Mar': 1, 'BK': 1})
markers ['draft', 'Proposed', 'draft', 'draft', 'gap', 'gap', 'draft', 'draft']
84-117 \section{Setup} 

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:38:52</summary>

````text
<current_time_reminder>It is 2026-12-13 01:38:52 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:38:56 UTC

The [15-page contact draft](/home/scott/FPP-exponents/endpoint/corridors.pdf) builds cleanly. Its main consequence is a linear bound on the second moment of spatial increments for flat passage times under the useful-law assumptions, in every tilt strictly below the vertical time constant. I’m now using it to weaken the shape assumptions in the point-to-point argument.

*Tool call — 2026-12-13 01:39:19*

````text
exec
await eval(load('epfile'))("checks/corridors-check.md",String.raw`# Contacts without curvature, first pass
Own review only, no subagents. v1 inventory. No open flaw found in first pass.
* Hypotheses useful law with exp moment. vBK strict comparison applied in direction where old strictly more variable (subcritical oriented mass, both new and old laws useful). Both laws pass Kesten and moment bounds. Any old geodesic cost comparison to T+ gives heavy density. Norm angular restrictions nowhere used. (U) excludes deterministic positive law. 
* Compressed covers: orthogonality L2 of both coordinate velocities, Cauchy with summable 2^{-k/2} ensures weight 2^{-3k/2} before summing descendants. e_H ≤C0; ceil radius +3 allows both rounding and 1-step edges. α=d^{-3}/s and η=d^4 give exp(C d α n) Cauchy with exp(C log(d^-1)n/s) selection. H/n≫exp(−d^−11), ratio U converges to zero. Rational v correction by concatenating congruent vector repetitions, mean cost per step bounded. 
* Rate extension valid for atoms via positive association, continuity from rational convexity/local boundedness. Carathéodory at most five triples (two coordinates, two real scalars), normalized frequencies λ. Balanced cumulative floors give O(m) rounding, O(1) pieces per batch, no rate loss from overlapping boxes by FKG. Piece decomposition for large k exact disjoint occurrence inside length-m boxes. Cost threshold for connection by ordinary weight event exp(−Cm), no need that correction itself is optimal. Tube endpoints swapped to orient partial chord. BK on translated fully fresh edges only. 
* Fresh upper all pairs fine near faces by step sizes c h and endpoint cost O(h). Avoidance lower conditional on exterior uniform after Markov. Event avoiding A independent of inner fast event, exterior fixed. Upper intersects by positive association. Unknown conditioning on chosen location removed by unconditional sum over deterministic centers x only. Ordered family covers all starts in I, orientation of winner at point and along entire prefix strict. Planarity truncation joins outside face. Old regular above 2r implies vertical lower even for enormous starts by next dyadic. In erasure only exp(−c r) events independent of lag near interval ends. Good center forced despite nonlocal optimizing path by union bound on chains of bad tiles. Old tail between u,x,y,w could exit some times but lower tests apply globally. Cost bypass on new outside/inside tube via new restricted lower and old upper, ensures middle improvement ≥S−O(h), stays entirely in fully redrawn square since last inner to outer edge avoids internal weights. Bound on arrival at every inner visit uses old D(p)+V(p)≥U with new global cost comparison O(ℓ) and coarse d(p,v)≤CR. Thus two strict late witnesses give disjoint fresh crossings. m chosen after redraw need not be recovered. End labels count poly R enough, b(h) slow deterioration absorbs exp(O(bh)). Compile clean v1.
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:39:19</summary>

````text
<current_time_reminder>It is 2026-12-13 01:39:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:39:22*

````text
exec
let s=await eval(load('readEP'))('aperture.tex')
store("aptex",s)
text(s.split('\n').filter((l,i)=>i>=67&&i<118||i>=295&&i<426).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Result and plan of the proof}

The unoriented nearest-neighbor edges of~$\Z^2$ have independent weights with common law~$\nu$ on~$[0,\infty)$. Assume that
\begin{equation}\tag{W}\label{W}
 \nu(\{0\})<p_c(\Z^2),\qquad \E e^{b\tau_e}<\infty\quad\text{for some }b>0 .
\end{equation}
Here~$\tau_e$ is the edge weight and~$p_c$ is the bond percolation threshold. Write~$T(x,y)$ for the minimum path cost, $\mu$ for the time constant norm and~$g(t)=\mu(1,t)$. Fix~$|t_0|\le1$. Assume for some~$d_0,D_0>0$, $b_0\in\R$ and~$1/2<\delta\le1$ that for all sufficiently small~$v$,
\begin{equation}\tag{G}\label{G}
 d_0 v^2\le g(t_0+v)-g(t_0)-b_0 v\le D_0 |v|^{1+\delta}.
\end{equation}
First consider the case
\begin{equation}\tag{S}\label{S}
 g(t_0)>\Tmin(1+|t_0|),\qquad \Tmin=\inf\operatorname{supp}\nu .
\end{equation}

\begin{thm}\label{main}
Assume~\eqref{W}, \eqref{G} and~\eqref{S}. For all~$n\ge1$ and~$nt\in\Z$ with~$|t|\le2$, and all~$x\ge1$,
\begin{align}
 &\PP\left(\left|T(0,(n,nt))-n g(t)\right|>
 C\left(n^{1/3} x+n^{8/15}|t-t_0|^{3/5}x^{7/10}\right)\right)
 \le e^{-x}.\label{goal}
\end{align}
Here and throughout~$n$ is integral. In particular, if~$|nt-nt_0|\le H n^{2/3}$ then
\[
 \Var T(0,(n,nt))\le C_H n^{2/3},\qquad
 0\le \E T(0,(n,nt))-n g(t)\le C_H n^{1/3}.
\]
\end{thm}

Theorem~\ref{tails} below also gives a tail with exponent~$3/2$ for moderate deviations on the specified ray.
For~$\delta=1$, \eqref{G} only bounds the quotient by~$v^2$ between two positive constants. A second-order Taylor expansion with positive quadratic coefficient and~$o(v^2)$ remainder suffices. For example this applies at any point of twice differentiability with positive second derivative. The hypothesis in~\cite{AB} requires a power saving in the remainder. For the case of equality in place of~\eqref{S}, the argument of~\cite[Section~10]{lat} gives even the upper scale~$n^{1/5}$ on the specified ray. Indeed~\eqref{G} excludes a flat segment through or ending at the specified point by differentiability and the strict lower bound. Thus equality is possible only at the critical oriented diagonal by the results used there. The assertion of Theorem~\ref{main} away from the ray will only be used under~\eqref{S}.

\paragraph{Why the doubly minimized cost matters.}
Let~$Q$ be a candidate scale larger than the one claimed, and take~$w$ so that
\[
 \frac n2\big(g(t+w/n)+g(t-w/n)-2g(t)\big)=Q .
\]
Allowing a direction~$t$ very near~$t_0$ is important to close the estimates. Convexity and~\eqref{G} give~$w\le C(\sqrt{nQ}+n|t-t_0|)$. We choose the powers in~\eqref{goal} to ensure~$w=o(Q^2)$ in a contradiction argument, while including directions on both sides of this window. A comparison on cells is available from the bounds on the smaller scales. The resulting estimates confine low-cost paths to transverse windows of order~$w$.

In coordinates centered on the chord of slope~$t$, subtract an affine function of the displacement and div
… [11566 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:39:22</summary>

````text
<current_time_reminder>It is 2026-12-13 01:39:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:39:25*

````text
exec
text(load("aptex").split('\n').slice(426,655).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Large values of the tail parameter}\label{large}

We show that~$x$ in~\eqref{fail} stays bounded. Suppose along a subsequence~$x\to\infty$. Write~$k$ for a large fixed integer. We use constants independent of~$k$ until choosing~$n$ sufficiently large after~$k$.

\subsection{The cost of a collection of steps}

We spell out the probability calculation used twice below. Suppose there are at most~$C_0 k$ tests. Each positive error in units of~$Q$ is bounded above by
\begin{equation}\label{unit}
 C k^{-1/3} B(v/x)
\end{equation}
except with probability at most~$C e^{-v}$ for every~$v\ge1$. Assume that for thresholds on any subset of the tests the joint event being estimated costs at most the product of those tail bounds raised to a fixed positive power. This holds for events of disjoint occurrence of cheap paths by the van den Berg--Kesten inequality~\cite[Section~7]{lat}. It also holds for a bounded number of classes independent within each class, by H\"older's inequality.

For any~$d>0$, the probability that the indicated errors add up to at least~$d$ is at most
\begin{equation}\label{sumtail}
 C_{k,C_0,d} \exp(-c(C_0,d) k^{1/21}x)
\end{equation}
for large~$n$ at each fixed~$k$. More precisely we bound the union of the corresponding joint threshold events. Truncate each error at~$d$, round down to multiples of~$d/(4C_0 k)$, decreasing once more if needed for strict inequalities, and sum over the finitely many lists. The remaining positive thresholds~$u_i$ have sum~$\ge d/2$. By inverting~\eqref{unit} each threshold gives an exponent at least
\[
 c_1 x\min\{(k^{1/3}u_i)^{10/7},k^{1/3}u_i\}.
\]
It is legitimate to take the corresponding~$v\ge1$ since~$x\to\infty$ at fixed~$k$. If at least~$d/4$ comes from~$k^{1/3}u_i\le1$, use convexity of the power~$10/7$ on at most~$C_0k$ terms. Otherwise sum the linear terms, obtaining a power~$1/3$ of~$k$. Both give a total exponent at least~$c(C_0,d) k^{1/21}x$, before adjusting for the fixed power in the joint bound.

For an upper deviation in~\eqref{fail}, concatenate~$k$ chords on the prescribed straight line with longitudinal lengths~$n/k$ up to rounding. Take the connecting paths inside balls of radius~$C n/k$ about the successive starting points. For a fixed sufficiently large~$C$, except with probability~$C k e^{-c_1 n/k}$ these restrictions do not increase the costs by Kesten's length bound and the prescribed path estimate. The restricted costs depend on independent sets of weights within each of a bounded number of classes. Thus for the finitely many thresholds just used the single chord bounds~\eqref{unit} apply, by~\eqref{pair} and~$x=o(n)$, adding the exceptional probability to each marginal. Rounding has total error~$O(k/Q)$. Equation~\eqref{sumtail} bounds the upper probability by~$o(e^{-x})$ on choosing~$k$ large.


\subsection{Steps small in both coordinates}

For a lower deviation it is important to cut also when the transverse displacement
… [21711 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:39:25</summary>

````text
<current_time_reminder>It is 2026-12-13 01:39:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:39:27*

````text
exec
text(load("aptex").split('\n').slice(655).join('\n'))
text(load("stricturl"))
await eval(load('ep'))("head -85 checks/references/strict.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Under the assumptions of Theorem~\ref{main} one has, for~$nt\in\Z$, $|t|\le2$, $n\ge1$ and~$u\ge1$,
\begin{align}
 &\PP\left(\left|T(0,(n,nt))-ng(t)\right|>
 C n |t-t_0|^2+u n^{1/3}\right)\nonumber\\[-.25em]
 &\hspace{35mm}\le C\exp\left(-c_1\min(u^{3/2},u n^{1/3})\right).
 \label{mtails}
\end{align}
\end{thm}

\begin{proof}
Use a length~$s\ge s_0$ with~$s\le n$, such that~$D=|t-t_0|\le s^{-1/3}$. Take~$s$ real. Use the coordinates, secant and reduced shape of~\eqref{sym}--\eqref{coerc} with~$s$ in place of~$n$ and~$Q_s=s^{1/3}$ in place of~$Q$, writing~$w_s$ for the width. Then~$c_1 s^{1/3}\le w_s\le C s^{2/3}$ by~\eqref{width}. Write~$k=n/s$. We prove
\begin{equation}\label{bigtail}
 \PP\big(|T(0,(n,nt))-ng(t)|>C_0 k s^{1/3}\big)
 \le C e^{-c_1 k}.
\end{equation}

The upper bound follows by cutting the prescribed chord into~$\lfloor k\rfloor$ equal lengths up to rounding. By~\eqref{goal}, the free errors from~$\mu$ in units of~$s^{1/3}$ have uniformly bounded exponential norm. So do the errors with the paths restricted to balls of radius~$C s$ about their initial vertices. Indeed the restriction increases the cost only on an event of probability~$C e^{-c_1 s}$, and the prescribed path bound controls all deviations beyond~$C s$ in physical units. The restricted costs are independent within each of a bounded number of classes. Use H\"older and the exponential Markov inequality, increasing~$C_0$ to include the bounded rounding errors per step.

For the lower bound we repeat the stopping construction of Section~\ref{large} with fixed step size in the present coordinates. Fix a large constant~$R$. Stop the self-avoiding geodesic successively at the first vertex where the absolute longitudinal displacement is at least one or the absolute transverse displacement is at least~$R$. Include a possible final short piece. This time there is no cap on the number of pieces. Use a grid of cells of side~$\epsilon$ in both coordinates, with~$\epsilon$ sufficiently small and fixed independently of~$R$. There are at most~$(C R)^m$ lists of cell labels of length~$m$ after the initial label, since each step changes the coordinates by at most~$1+o(1),R+o(1)$ as~$s_0$ increases.

For each pair of cells in a step, writing~$r$ for the actual longitudinal displacement in scaled units, the following bounds hold up to random deficits:
\begin{enumerate}
\item the reduced cost using~$p_*$ is at least zero,
\item on a full piece, the reduced cost using~$p$ is at least~$c_2 R-C_2 R r$.
\end{enumerate}
Each nonnegative deficit, taken as a supremum of the requisite shortfall over possible pairs of vertices, has exponential norm at most~$C R^{3/5}$, with~$C$ independent of~$R$ for sufficiently large~$s_0$ after~$R$.

Here are the details. For cell centers with time displacement below~$-1/20$, nonnegativity suffices since~$R w_s=o(s)$ at fixed~$R$. Otherwise extend by~$1/20$ on either side as in~\eqref{extend}. The two short connecto
… [6553 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:39:27</summary>

````text
<current_time_reminder>It is 2026-12-13 01:39:27 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:39:47</summary>

**Deriving asymmetric slope parameters**

**Checking boundary-slope cases**

</details>

#### Astra — 2026-12-13 01:39:52 UTC

I found a way to handle possible corners of the limit shape. A vertical connection has a known asymptotic cost, so I can price the two endpoint displacements separately and use those prices to join the chosen path back to the prescribed endpoints. I’m checking which directions this covers when a supporting line also touches a flat segment.

<details><summary>Reasoning summary — 2026-12-13 01:40:12</summary>

**Extending directionless support**

**Checking transverse cost fit**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:40:24</summary>

**Checking equality-case geometry**

</details>

*Tool call — 2026-12-13 01:40:25*

````text
exec
text(load("aptex").split('\n').filter(l=>l.includes("D+u")||l.includes("strip comparison")||l.includes("eqref{dual}")||l.includes("eqref{angle}")).map(l=>l.slice(0,155)))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["For~\\eqref{angle}, equality with the supporting functional in another direction would give equality on the intervening segment, which is impossible near th","All these minima exist almost surely for~$N$ large by vertical coercivity~\\eqref{dual} and the shape bound of~\\cite[(2.1)]{lat}. For almost every~$c$ almos","Put~$r_0=N-p_1$. Comparing with the horizontal endpoint and using~\\eqref{dual}, \\eqref{lips} and the free lower tests gives~$|z_j-p|\\le C r_0$ for every mi","In particular the terminal direction has error at most~$C r_0^{-\\eta_0}$ for some~$\\eta_0>0$ by~\\eqref{angle}. For the free version the endpoint is prescri","Use any supporting functional~$\\xi$ at~$(1,s)$. Then~$\\mu(x-p)-\\xi\\cdot(x-p)$ is at most the right hand side. For the unit vector~$e$ in the direction~$(1,","Let~$J(h)=\\int\\sum_p\\PP(E_p(h,c))\\,\\diff c$. The two separate family minima with the lag omitted must differ by~$c$ up to~$3h$, using the Lipschitz bounds "," |p-b_0|+Q/w\\le C(D+u)^\\delta .","The first lower bound is the Lipschitz bound for~$g$. For the upper bound subtract the supporting line at~$t_0$ and denote the nonnegative convex remainder","Indeed, for~$|j-i|\\le C N$ use nonnegativity and the bounded coefficients in~\\eqref{cost}. For larger displacements use~$|p|\\le\\mu(e_2)-c_1$ by~\\eqref{dual","It suffices first to consider~$|j-i-tN|\\le c_3 n$ for fixed small~$c_3>0$. Apply~\\eqref{extend} with~$a=1$ on a grid of cells of small fixed side on the tw","Testing~\\eqref{moll} at~$X=0$, $j$ nearest to~$tN$, we have~$K_N(0,Y)=O_{\\PP}(1)$ by~\\eqref{pair} and the strip comparison. For a fixed~$M,\\lambda$ this an","For path localization fix bounded windows for~$X,Y$ and an upper bound on the reduced cost. Cut a realizing path at any point with coordinates~$(r,z')$, $0","The omitted constant in the objective is deterministic and independent of the endpoints. Strict convexity of~$\\varphi$ makes~$G_1-G_2$ strictly increasing.","using the strip comparison and testing the corresponding minimum at those endpoints. Here the penalty functionals of the~$k$ strips have the law of~$U_N$ u"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:40:25</summary>

````text
<current_time_reminder>It is 2026-12-13 01:40:25 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:40:46</summary>

**Refining uniform contact bounds**

**Investigating strict corner exclusion**

</details>

*Tool call — 2026-12-13 01:40:50*

````text
exec
await eval(load("websearch"))("diamond",["FPP shape diamond strict triangle inequality mu(1,1)<2mu(1,0) corner axes limit shape 8 sides 2026 first passage percolation","limit shape diamond excluded 2d independent nearest neighbor first passage percolation square 2026 Ahlberg Hanson differentiability"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

DOI: 10.1214/ECP.v8-1089 (https://projecteuclid.org/journals/electronic-communications-in-probability/volume-8/issue-none/Strict-Convexity-of-the-Limit-Shape-in-First-Passage-Percolation/10.1214/ECP.v
Strict convexity and differentiability of the planar exponential first-passage limit shape (https://github.com/openai/math/tree/main/preprints/Strict-convexity-and-differentiability-of-the-planar-expo
Coalescence of Geodesics and the BKS Midpoint Problem in Planar First-Passage Percolation (https://link.springer.com/article/10.1007/s00039-024-00672-z)
Classification of the Limit Shape for 1+1-Dimensional FPP: Classification of the Limit Shape for 1+1-Dimensional FPPM. Haßler (https://www.researchgate.net/publication/408937091_Classification_of_the_
GitHub - nitromannitol/FPP-Geodesics: First-passage percolation on Z^2: geodesics and limit-shape regularity, with Lean formalization · GitHub (https://github.com/nitromannitol/FPP-Geodesics)
Strict convexity of planar first-passage shapes for absolutely continuous laws (https://hexagonmath.org/pdf/2612.00567v1#page=1)
CHAPTER 1. INTRODUCTION                                                                 13 (https://www.mathematics.utoronto.ca/sites/www.mathematics.utoronto.ca/files/Complete%20copy%20of%20Julian%27
Brochette first-passage percolation (https://multimediafluids.uam.elogim.com/core/journals/journal-of-applied-probability/article/brochette-firstpassage-percolation/FE47BFFCC3029987963BFD12A012A0AD)
THE WANDERING EXPONENT IN FIRST PASSAGE PERCOLATION — 5 (https://math.uchicago.edu/~may/REU2025/REUPapers2025/ZZZFinal/Wang%2CAlice.pdf#page=5)
212 · Geodesics in planar first-passage percolation · Uruk (https://uruk.page/results/212/)
Chapter A: Participant Contributions (https://aimath.org/WWN/firstpercolation/firstpercolation.pdf#page=3)
Surviving from the tip of a cone in competing first-passage percolation (https://arxiv.org/abs/2607.07589)
strict convexity of the first-passage percolation limit shape | aiXiv (https://aixiv.online/problems/strict-convexity-of-first-passage-percolation-limit-shape)
Speed of convergence and moderate deviations of FPP on random geometric graphs (https://www.sciencedirect.com/science/article/pii/S0304414925000936)
From stability to chaos in last-passage percolation (https://londmathsoc.onlinelibrary.wiley.com/doi/10.1112/blms.12941)
Strict convexity and differentiability of the planar exponential first-passage limit shape (https://octoinform.axiomatic.ai/openai/firstpassage/)
Annales de l’Institut Henri Poincaré - Probabilités et Statistiques (https://www.imstat.org/publications/aihp/aihp_60_2/aihp_60_2.pdf#page=52)
Differentiability of Limit Shapes in Continuous First Passage Percolation Models (https://www.researchgate.net/publication/394456979_Differentiability_of_Limit_Shapes_in_Continuous_First_Passage_Perco
Classification of the limit shape for 1+1-dimensional FPP (https://pith.science/paper/2411.13030)
Differe
… [620 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:40:51</summary>

````text
<current_time_reminder>It is 2026-12-13 01:40:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:40:55*

````text
exec
let r=await tools.web__run({open:[{ref_id:"https://github.com/nitromannitol/FPP-Geodesics"}],response_length:"short"})
text(String(r).split(/\n/).filter(l=>/theorem|ifferenti|convex|expone|law|paper|lattice|improv/i.test(l)).join('\n').slice(-4000))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

: Give each edge $e$ of the square lattice $\mathbb Z^2$ a random weight $\omega_e\ge0$. The passage time between two vertices $x$ and $y$ is the least total weight of a lattice path from $x$ to $y$,
L222: which is called the limit shape. It is a compact convex set with the symmetries of the lattice. Two kinds of questions are studied here.
L223:   * Is the limit shape smooth? Its boundary is differentiable if it has no corners, that is, a single tangent line at every boundary point. The limit shape is strictly convex if its boundary contains no line segment.
L224:   * Are there bigeodesics? A geodesic ray is an infinite path $(g_0,g_1,g_2,\dots)$ every finite piece of which is a geodesic. A bigeodesic is a path that is infinite in both directions, $(\dots,g_{-1},g_0,g_1,\dots)$, with the same property. It is conjectured that for independent weights with a continuous law there is almost surely no bigeodesic.
L226: In September 2026 OpenAI released two preprints on these questions. 【90†[OpenAI-SD]】 proves that the limit shape is differentiable when the weights have a Gamma law, and strictly convex when they are exponential. 【90†[OpenAI-B]】 states that there is no bigeodesic for independent weights with a continuous law and a mild moment condition; its proof takes as inputs the structure theorems on geodesic rays of Ahlberg and Hoffman 【91†[AH]†arxiv.org】.
L227: OpenAI's Lean formalization of these preprints (【92†scope】) covers the differentiability of the limit shape for Gamma weights. It does not cover the strict convexity, or the absence of bigeodesics.
L228: The paper proves all of these results, most of them in much greater generality, and Lean checks the proofs:
L229:   * The five theorems of Ahlberg and Hoffman, under both of their assumptions, several of them in stronger forms (【93†list】). The proofs use none of their lemmas.
L230:   * Differentiability for general laws. The limit shape is differentiable for every law of independent weights that gives probability less than $1/2$ to its smallest value and satisfies the moment condition $(\ast)$ below. This includes every continuous law with that moment condition, and no finite mean is needed. OpenAI: Gamma laws. Lean checks it for all these laws, together with the existence of the time constant.
L231:   * Strict convexity for general laws. The limit shape is strictly convex for every law of independent weights that gives probability less than $1/2$ to its smallest value and has a finite moment of some order $p\gt1$. OpenAI: exponential laws. Some condition on the smallest value is needed: for some laws whose smallest value has large probability, the limit shape has flat edges. Lean checks the theorem with exactly these hypotheses.
L232:   * No bigeodesics for independent weights. With the theorems of Ahlberg and Hoffman proved here as its inputs, the argument of OpenAI gives a complete proof, and Lean checks it.
L237: Apart from strict convexit
… [1048 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:40:56</summary>

````text
<current_time_reminder>It is 2026-12-13 01:40:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:40:59*

````text
exec
await eval(load("ep"))("git ls-remote https://github.com/nitromannitol/FPP-Geodesics HEAD; curl -LsS https://raw.githubusercontent.com/nitromannitol/FPP-Geodesics/main/README.md | head -90")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:

9e730be7ed4d18f8fbc5b5d78447c65f77e258cd	HEAD
# Geodesics and the limit shape in planar first-passage percolation, formalized in Lean 4

[![Build and verify](https://github.com/nitromannitol/FPP-Geodesics/actions/workflows/build.yml/badge.svg?branch=main)](https://github.com/nitromannitol/FPP-Geodesics/actions/workflows/build.yml)
[![Comparators](https://github.com/nitromannitol/FPP-Geodesics/actions/workflows/comparators.yml/badge.svg?branch=main)](https://github.com/nitromannitol/FPP-Geodesics/actions/workflows/comparators.yml)

This repository contains [*Geodesics and the limit shape in planar first-passage percolation*](papers/simplified/Combined/paper.pdf) and Lean proofs of its main results. The paper and the Lean were written by AI agents.

A geodesic minimizes the sum of the edge weights between its endpoints. The limit shape describes the set that can be reached in a large time.

| Result | Setting of the Lean proof |
| --- | --- |
| The five theorems of Ahlberg and Hoffman | Their independent-weight and stationary-weight assumptions [A1 and A2](#the-two-assumptions-of-ahlberg-and-hoffman). |
| Differentiability of the limit shape | Independent weights, with a moment condition on the minimum of four weights and probability less than $1/2$ at the smallest weight. |
| Strict convexity of the limit shape | Independent weights with a finite moment of order $p>1$ and probability less than $1/2$ at the smallest weight. |
| Absence of bigeodesics | Both A1 and A2. A bigeodesic is an infinite geodesic in both directions. |

The [results in Lean](#the-results-in-lean) link the theorems and their comparator statements.

An [earlier release](#release-v10) formalizes stronger results with longer proofs.

## The problem

Give each edge $e$ of the square lattice $\mathbb Z^2$ a random weight $\omega_e\ge0$. The
*passage time* between two vertices $x$ and $y$ is the least total weight of a lattice path from $x$
to $y$,

$$T(x,y)=\inf_{\pi:\,x\to y}\ \sum_{e\in\pi}\omega_e ,$$

and a path that attains it is a *geodesic*. Under mild conditions the passage time grows linearly
in every direction: there is a norm $\mu$ on $\mathbb R^2$, the *time constant*, such that for each
$z\in\mathbb Z^2$, almost surely,

$$\frac{T(0,nz)}{n}\longrightarrow\mu(z)\qquad\text{as }n\to\infty .$$

Equivalently, the set of points within passage time $t$ of the origin, scaled down by $t$, converges
to the unit ball of $\mu$,

$$\mathcal B=\lbrace x\in\mathbb R^2:\ \mu(x)\le1\rbrace ,$$

which is called the *limit shape*. It is a compact convex set with the symmetries of the lattice.
Two kinds of questions are studied here.

- **Is the limit shape smooth?** Its boundary is *differentiable* if it has no corners, that is, a
  single tangent line at every boundary point. The limit shape is *strictly convex* if its boundary
  contains no line segment.
- **Are there bigeodesics?** A *geodesic ray* is an infinite path $(g_0,g_1,g_2,\do
… [3040 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:41:00</summary>

````text
<current_time_reminder>It is 2026-12-13 01:41:00 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:41:04 UTC

I found a relevant result in [FPP-Geodesics](https://github.com/nitromannitol/FPP-Geodesics). Its paper reports differentiability and strict convexity for a much wider class of laws than Gamma weights. I’ll check the precise hypotheses against the new argument. If they match, the upper bound applies on a dense set of directions for every continuous law with an exponential moment.

*Tool call — 2026-12-13 01:41:07*

````text
exec
store("georef","9e730be7ed4d18f8fbc5b5d78447c65f77e258cd")
store("geopaper",`https://raw.githubusercontent.com/nitromannitol/FPP-Geodesics/${load("georef")}/papers/simplified/Combined/paper.pdf`)
await eval(load("ep"))(`cd checks/references; curl -fsSL '${load("geopaper")}' -o geodesics.pdf && pdfinfo geodesics.pdf | head -20 && pdftotext -layout geodesics.pdf geodesics.txt && head -80 geodesics.txt`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

Title:           Geodesics and the limit shape in planar first-passage percolation
Subject:         
Keywords:        
Author:          Scott Armstrong and Ahmed Bou-Rabee
Creator:         LaTeX with hyperref
Producer:        pdfTeX-1.40.25
CreationDate:    Sat Nov 28 16:47:19 2026 UTC
ModDate:         Sat Nov 28 16:47:19 2026 UTC
Custom Metadata: yes
Metadata Stream: no
Tagged:          no
UserProperties:  no
Suspects:        no
Form:            none
JavaScript:      no
Pages:           117
Encrypted:       no
Page size:       612 x 792 pts (letter)
Page rot:        0
File size:       1052967 bytes
   GEODESICS AND THE LIMIT SHAPE IN PLANAR FIRST-PASSAGE
                       PERCOLATION

                           SCOTT ARMSTRONG AND AHMED BOU-RABEE


     Abstract. In first-passage percolation on the square lattice, edges carry random nonnegative
     weights, and geodesics are paths of least total weight. We prove the five theorems on infinite
     geodesics stated by Ahlberg and Hoffman (2016), for independent weights and for a class of station-
     ary weights. For independent weights whose smallest value has probability less than one half, we
     show that the limit shape of large balls has no corners and, under a moment condition, no flat edges;
     OpenAI (2026) proved these for Gamma and for exponential weights, respectively. We also prove
     that there are no bi-infinite geodesics in both settings; for independent weights, OpenAI (2026)
     derived this from the theorems of Ahlberg and Hoffman. This paper was written by AI agents; its
     main theorems are formalized in Lean.




                                                Contents
Introduction                                                                                                  2
Part I. Independent weights: geodesics, differentiability and bigeodesics                                     9
1. Statements and inputs                                                                                      9
2. Ordinary distances                                                                                        11
3. A crossing between two prescribed columns                                                                 11
4. A rare length at one width                                                                                12
5. Joining a whole narrower crossing                                                                         14
6. Disjoint witnesses exclude a corner                                                                       15
7. Differences of passage times to distant vertices                                                          16
8. Ordinary passage-time differences at a prescribed contact                                                 21
9. Convergence and coalescence from a single decrease                                                        23
10. Finite trees and branching of big
… [4323 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:41:08</summary>

````text
<current_time_reminder>It is 2026-12-13 01:41:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:41:11*

````text
exec
await eval(load('ep'))("grep -nE 'Theorem.*(ifferenti|convex)|strict convexity of|main theorem|smallest value' checks/references/geodesics.txt | head -23; sed -n '95,134p' checks/references/geodesics.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

10:     ary weights. For independent weights whose smallest value has probability less than one half, we
15:     main theorems are formalized in Lean.
98:whose smallest value has probability less than 1/2 and which satisfies the moment condition of the
221:smallest value of the law is positive and carries mass larger than the critical probability of oriented
222:bond percolation. For independent weights with a continuous law, strict convexity of B is Question 4
224:laws and strict convexity of B for exponential laws. The next two theorems keep only a condition
225:on the mass of the smallest value of the law and a moment condition.
226:Theorem C (Differentiability). Let the weights be independent with common law ν on [0, ∞), let
234:Theorem D (Strict convexity). Let the weights be independent with common law ν on [0, ∞), let
239:   Theorem D is Part V, Theorem 1.1. It extends the strict convexity theorem of OpenAI [2026a]
241:smallest value has probability less than 1/2, among them all continuous laws with such a moment.
242:By the example of Marchand [2002], some condition on the mass of the smallest value is necessary;
379:Formalization. The main theorems of this paper are formalized in Lean in the repository https:
1704:differentiability, curvature or strict convexity of the limit shape is assumed: it may have corners
2716:Theorem 4.1. Let U be a nonempty compact set of differentiability directions with one common
(Theorems A and B). The proofs work with the same objects as theirs, namely Busemann functions
of rays, coalescing families of rays and changes of single weights, and use no lemma of Ahlberg and
Hoffman [2019] as an input. For independent weights, the limit shape has no corners for every law
whose smallest value has probability less than 1/2 and which satisfies the moment condition of the
shape theorem (Theorem C), and no flat edges for every such law with a finite moment of some
order greater than one (Theorem D). Finally, almost surely no geodesic is infinite in both directions,
for independent weights with a continuous law (Theorem E) and for the stationary weights of their
second assumption (Theorem F).
   The paper has five parts. Part I proves Theorems A, C and E. Part II sets up the stationary
weights of the second assumption below and proves the estimates that Parts III and IV share.
                                   GEODESICS AND THE LIMIT SHAPE                                          3


Part III proves Theorem B, and Part IV proves Theorem F; each of them uses Part II but not the
other. Part V proves Theorem D. Parts I and V can be read independently of the rest. Each part
has its own numbering, and its first section states its setting and the results it quotes. We therefore
cite a numbered result together with its part, as in Part III, Lemma 3.2.

Setting. Let E be the set of nearest-neighbor edges of Z2 . A configuration ω = (ωe )e∈E ∈ [0, ∞)E
assigns a weight to every e
… [1641 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:41:11</summary>

````text
<current_time_reminder>It is 2026-12-13 01:41:11 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:41:24</summary>

**Analyzing (U) corner behavior**

</details>

*Tool call — 2026-12-13 01:41:24*

````text
exec
await eval(load("ep"))("sed -n '224,243p' checks/references/geodesics.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

laws and strict convexity of B for exponential laws. The next two theorems keep only a condition
on the mass of the smallest value of the law and a moment condition.
Theorem C (Differentiability). Let the weights be independent with common law ν on [0, ∞), let
a0 be the essential infimum of ν, and assume (∗) and ν({a0 }) < 1/2. Then µ is differentiable at
every nonzero vector of R2 , and ∂B is a regular C 1 curve.
   Theorem C is stated in Section 1 of Part I and proved in Sections 2–6 there. Every law without
atoms satisfies ν({a0 }) < 1/2, so B is differentiable under A1; atoms of ν other than at a0 are
allowed, and no finite mean is needed. Gamma laws satisfy both hypotheses, so Theorem C contains
the differentiability theorem of OpenAI [2026a]. In Part I it makes every direction a direction of
differentiability, which gives the forms of (ii), (iii) and (v) in Theorem A.
Theorem D (Strict convexity). Let the weights be independent with common law ν on [0, ∞), let
a0 be the essential infimum of ν, and assume that E ωep < ∞ for some p > 1 and ν({a0 }) < 1/2.
Then the limit µ(x) = limk→∞ k −1 E T (0, ⌊kx⌋) over positive integers k, with the floor taken in each
coordinate, exists for every x ∈ R2 and is a norm on R2 . For all distinct x, y in its closed unit ball
and every t ∈ (0, 1), we have µ((1 − t)x + ty) < 1.
   Theorem D is Part V, Theorem 1.1. It extends the strict convexity theorem of OpenAI [2026a]
from exponential laws to all laws with a finite moment of some order greater than one whose
smallest value has probability less than 1/2, among them all continuous laws with such a moment.
By the example of Marchand [2002], some condition on the mass of the smallest value is necessary;
we do not treat the laws with a0 > 0 for which ν({a0 }) lies between 1/2 and the critical probability

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:41:24</summary>

````text
<current_time_reminder>It is 2026-12-13 01:41:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:41:51*

````text
exec
await eval(load("epfile"))('checks/support-ideas.md',String.raw`2026-12-13 01:41 For useful law with exp moment (U) universal contact now done (corridors). New external source same author's FPP-Geodesics verified GITHUB remote Git and web, extracted checks/references/geodesics.txt/paper. Theorems C,D apply every law with exp moment and mass at minimum <1/2 (including every continuous). Therefore (G2) lower quadratic+differentiable applies in DENSE set of directions via maximizing small parabola from below on interval or full measure of NORMAL angles via a.e. derivative of inverse derivative g' on dual intervals.
For non-differentiable corners: can remove differentiability in support.tex if p_{±} both satisfy |p|<μ_v and expose at t0. When Q/w has positive subsequential limit choose asymmetric penalties φ_1(v)=w/Q[(μ_v−δ)√(v²+λ²)−p v], φ_2(v)=w/Q[(μ_v−δ)√(v²+λ²)+p v]; κ=δ, both φ≥(1−δ w/Q)|v| since p±Q/w secant. Apply same derivative balance, pressure via vertical trim at endpoints. Final upper by direct vertical free connection cost μ_v w|X|+o(Q) uniform all bounded X,Y (ordinary concentration). δ↓0, λ↓0. If Q/w→0, p may approach p_± slope touching another facet or boundary ±μ_v. Interior away enough for localization via extension for all off-axis |Y−X| up to cn; if far |j−i−tN|≥cn, deterministic gap relative p via coercivity f≥|y|−2 and Q/w vanishing yields excess ≥ (Q/w)n≥sqrt n? W large D→0, Q/w≥n^{-1/3} at central scales, at D near n^-1/18 Q≥n^1/2 / w, so n Q/w≥ n^.55 always, union possible. Thus no exposure needed for p_± if |p|<μ_v. p_±=±μ_v if g affine from t0 to infinity, can choose different coordinate axes depending p (e1,e2 or diagonal) with transverse norm gap by choosing direction outside facet. 
Current plan support.tex for (G2) first, Gamma via external G theorem C,D. Then aim all directions, eliminate curvature via quantitative strict convexity. Need honest statement scope. 
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:41:51</summary>

````text
<current_time_reminder>It is 2026-12-13 01:41:51 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:42:03</summary>

**Deriving the sharp threshold**

</details>

#### Astra — 2026-12-13 01:42:06 UTC

The hypotheses match. [Theorems C and D](https://github.com/nitromannitol/FPP-Geodesics/blob/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd/papers/simplified/Combined/paper.pdf) also give a stronger way to describe the directions covered. The inverse slope is monotone, so it has finite derivative almost everywhere. That gives the required quadratic lower bound for almost every **supporting normal**. This distinction matters because a full-measure set of normals needn’t give a full-measure set of radial directions.

*Tool call — 2026-12-13 01:42:14*

````text
exec
text(load("aptex").split('\n').slice(0,68).join('\n'))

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
\hypersetup{pdftitle={Endpoint penalties and fluctuations in planar lattice percolation}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Endpoint penalties and the fluctuation scale}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\Cov}{\operatorname{Cov}}
\newcommand{\Var}{\operatorname{Var}}
\newcommand{\one}{\mathbf 1}
\newcommand{\norm}[1]{\left\lVert #1\right\rVert}
\newcommand{\ps}[1]{\norm{#1}_{\psi_1}}
\newcommand{\diff}{\mathop{}\!{\rm d}}
\newcommand{\eps}{\varepsilon}
\newcommand{\cB}{\mathcal B}
\newcommand{\cD}{\mathcal D}
\newcommand{\cI}{\mathcal I}
\newcommand{\cS}{\mathcal S}
\newcommand{\sd}{\operatorname{sd}}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{cor}[prop]{Corollary}
\numberwithin{equation}{section}
\newcommand{\cR}{\mathcal R}
\newcommand{\cX}{\mathcal X}
\newcommand{\cK}{\mathcal K}
\newcommand{\Sd}{\Sigma_n}
\newcommand{\dd}{\mathfrak d}
\newcommand{\subg}{\partial\mu}
\newcommand{\Tmin}{\tau_*}
\newcommand{\diam}{\operatorname{diam}}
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
\title{Endpoint penalties and fluctuations\\in planar lattice first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This draft proposes a fluctuation bound of order~$n^{1/3}$ under a quadratic lower bound on the time constant and a weaker power bound from above. In particular no quadratic Taylor expansion is required. The argument uses the competition construction of the companion draft~\cite{lat}. We allow a cost for the choice of each endpoint. Translating one of two competing families of paths then gives an identity between the derivatives of these two costs in a scaling limit. This identifies the limit even when the transverse length determined by the time constant is much smaller than the usual parabolic scale.

\section{Result and plan of th
… [8 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:42:15</summary>

````text
<current_time_reminder>It is 2026-12-13 01:42:15 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:42:31</summary>

**Preparing support.tex framework**

**Updating limit-strip coordinates**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:42:46</summary>

**Establishing the convexity bound**

</details>

*Tool call — 2026-12-13 01:42:58*

````text
exec
await eval(load('epfile'))("checks/support-ideas.md",String.raw`RESOLUTION all typical support directions with only \bar g(u)≥c u² symmetric, no vertical gap (W)<->(U) useful law. Use limiting strips oblique when Q/w→0, choose coordinate \rho=x,y,x±y so that λ=L(1,t)>0 uniform and limiting ζ=(g(t0)−t0p,p) strict |ζ·v|<μ(v) on transverse lattice primitive v spanning ker L. If p strictly interior choose vertical, else |p|=m and horizontal comp a<m and |t0|>0 choose horizontal, else |p|=m, a=m (diamond) choose diagonal L=x+sign(p)y, λ=1+|t|→1+|t0|, v=(−sign p,1) so ζ·v=0. Tilt not limit support p when Q/w bounded below? choose vertical (|p|≤μ_v−Q/w). Work in coords (L,j) unimodular det ±1; for case y horizontal strip take L=sign(t0)y, v=−sign(t0)e1, c=sign(t0)e2, j=−sign t0 x; diagonal v as above, c=e1 j=y. det +1 convention; normalized coords (r,y) physical =n r (1,t)+ (w y/λ) v, so original coordinates for all pair/cell estimates (r+ρ y,y) with ρ=w v_1/(n λ)→0. N/(λ n)→h, j≈γ/λ N where γ second coord of (1,t). Linear form ζ. Compact-window p test trimming, pressure via same-face vertical, endpoint caps connectors. Far shape bound F(r,y)≥c |y|−C r by convexity testing |y|=4r, f≈; for far |w y|≥c n gives physical excess ≥ c(Q/w) (n+|wy|), tail n(Q/w)^2≥n^1/15 from size. Uniform sum over infinite grids with slack −(|X|+|Y|)/4. No need lower exposed except symmetric. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:42:58</summary>

````text
<current_time_reminder>It is 2026-12-13 01:42:58 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:43:02 UTC

I can also handle the case where a limiting tilt reaches the vertical time constant. The fix is to choose a horizontal or diagonal strip for the comparison, keeping the original direction of travel. That would leave only a lower bound on the symmetric second difference of the shape, with no differentiability requirement.

*Tool call — 2026-12-13 01:43:16*

````text
exec
await eval(load("epedit"))("corridors.tex",s=>s.replace(String.raw`\begin{thebibliography}`,String.raw`\begin{cor}\label{oblique}
Theorem~\ref{main}, \eqref{integrable} and Corollary~\ref{move} remain valid in lattice coordinates~$(l,j)$ in which the unoriented step set is
\[
  \pm(1,0),\qquad \pm(1,\sigma),\qquad \sigma\in\{1,-1\}.
\]
The two faces are~$l=0,N$, the translation in Corollary~\ref{move} is by one in the~$j$ coordinate with either sign, and~$\mt$ is the norm of the physical vector corresponding to~$(0,1)$.
\end{cor}

\begin{proof}
These are unimodular changes of coordinates of the square lattice, with planar straight edges. Use the maximum norm, squares, tubes and coordinates of vertices in the new coordinates. Every step has length one in this norm and changes each coordinate by at most one. For~\eqref{gap} and the shortest path in the rate argument, use physical coordinate sum norm, which is at most three times the new maximum norm. Thus in the rate argument weights within~$c_3/8$ still suffice. Likewise in the prescribed path estimates use the corresponding fixed multiple in the length bounds. Neither the concentration estimates nor strict comparison are changed apart from constants. The interval decompositions, path covers and rate comparisons are in the new coordinates with the same proofs.

For the strip and rectangle arguments a step of~$(0,\pm1)$ can be made in two edges via either adjacent column, staying between the two heights. Thus in any lattice rectangle with at least two columns, all pairs have paths inside of length at most~$|l_1-l_2|+2|j_1-j_2|$, first moving horizontally and then using these steps. This also supplies the short paths in the definition of~$H_p$. No edge lies on the vertical faces, and all edges and interior vertices stay between them on a path stopped at first crossing. The planarity argument uses only the ordered vertices on these faces. Every other estimate uses the preceding bounds or depends only on the edge labels and product law. This proves the assertions.
\end{proof}

\begin{thebibliography}`))
await eval(load("compileEP"))("corridors")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:


Pages:           15
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:43:18</summary>

````text
<current_time_reminder>It is 2026-12-13 01:43:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:43:20*

````text
exec
await eval(load('epfreeze'))('corridors',2)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

corridors-v2.tex b0de40bc7cb2474c488d145f85dd5ba3901310df62df84b8ec7b38e8e138f89b
inventory 51642 581
missing [] multiple []
cites Counter({'lat': 7, 'pen': 2, 'lat,pen': 1, 'AB': 1, 'ADH': 1, 'vBK,Mar': 1, 'BK': 1})
markers ['draft', 'Proposed', 'draft', 'draft', 'gap', 'gap', 'gap', 'draft', 'draft']
84-117 \section{Setup} 

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:43:20</summary>

````text
<current_time_reminder>It is 2026-12-13 01:43:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:43:50*

````text
exec
let s=load("aptex"), head=s.slice(0,s.indexOf("\\noindent This draft")).replace("Endpoint penalties and fluctuations in planar lattice percolation","Planar passage times at directions with a quadratic second difference").replace("Endpoint penalties and the fluctuation scale","Quadratic second differences and lattice passage times").replace(String.raw`Endpoint penalties and fluctuations\\in planar lattice first-passage percolation`,String.raw`The fluctuation scale at directions with\\a quadratic lower bound on second differences`)
let main=s.slice(s.indexOf("\\begin{thm}"),s.indexOf("For~$\\delta=1$")).replace(String.raw`Assume~\eqref{W}, \eqref{G} and~\eqref{S}`,String.raw`Assume~\eqref{W} and~\eqref{G}`)
let intro=String.raw`${head}\noindent We propose a proof of the upper fluctuation scale~$n^{1/3}$ under a one-sided estimate on centered second differences of the time constant. We require neither differentiability nor an upper bound on the second differences. We use the companion draft~\cite{cor} on contacts and give the rest of the proof here. For a large class of weight laws, the shape results of Armstrong and Bou-Rabee~\cite{ABG} give applications with no additional shape hypothesis, for a dense set of directions parametrized by almost every supporting normal. The argument does not give the bound in every prescribed direction.

\section{Results}

The unoriented nearest-neighbor edges of~$\Z^2$ have independent weights with common law~$\nu$ on~$[0,\infty)$. Put~$\Tmin=\inf\operatorname{supp}\nu$ and assume
\begin{equation}\tag{U}\label{W}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\Tmin=0,\\
  \nu(\{\Tmin\})<\vec p_c &\text{if }\Tmin>0 .
 \end{cases}
\end{equation}
The thresholds are those for ordinary and oriented bond percolation on~$\Z^2$. Write~$T(x,y)$ for the minimum path cost, $\mu$ for the time constant norm and~$g(t)=\mu(1,t)$. Fix~$|t_0|\le1$. Assume for some~$d_0>0$ and all sufficiently small~$v>0$ that
\begin{equation}\tag{D}\label{G}
 \frac{g(t_0+v)+g(t_0-v)-2g(t_0)}{2}\ge d_0 v^2 .
\end{equation}

${main}
The constants can depend on the law and the constants and range in~\eqref{G}. We use~$C,c_1,c_2,\ldots$ for positive constants that may change between uses, and the maximum norm for distances between lattice points.

The hypothesis~\eqref{G} includes a positive quadratic term with an~$o(v^2)$ remainder, and hence the hypothesis of~\cite{AB}, within the class~\eqref{W}. A quadratic lower supporting inequality also suffices. The two sides of the ray need not both curve. A corner is allowed by~\eqref{G}. There is no exclusion of any direction in the following consequence other than a null set of normals.

\begin{cor}\label{dense}
Suppose that the weights have an exponential moment and~$\nu(\{\Tmin\})<1/2$. For almost every unit normal to the limit shape (with respect to angular measure), the ray through the contact point of its supporting line satisfies~\eqref{G} after a lattice symmetry. In particular Theorem~\ref{main} and Theorem~\ref{tails} apply to these rays, which are dense among all rays. This includes every continuous law with an exponential moment.
\end{cor}

\begin{proof}
We use Theorems C and D of the preprint~\cite{ABG}. The moment assumption implies both their moment condition on the minimum of four weights and a finite moment of order greater than one. Thus the norm is differentiable away from zero and strictly convex on noncollinear pairs. In particular~$g'$ is continuous and strictly increasing. Its local inverse~$t=t(b)$ is monotone and has finite derivative at almost every~$b$ in its range. Fix such a~$b_0$ and set~$t_0=t(b_0)$. For~$b$ close to~$b_0$,
\[
 |t(b)-t_0|\le C |b-b_0|.
\]
Taking~$b=g'(t_0+v)$ and integrating in~$v$ gives
\[
 g(t_0+v)-g(t_0)-b_0v\ge v^2/(2C).
\]
The supporting normal is the normalization to unit length of
\[
 \big(g(t(b))-b t(b),b\big).
\]
On bounded slope charts this map of~$b$ is Lipschitz, since the first component is the minimum of~$g(t)-bt$ attained in a bounded interval and the vector is bounded away from zero. Thus the exceptional set of normals has angular measure zero. Cover by finitely many charts using lattice symmetries. Strict convexity and differentiability make the correspondence of radial directions and normals a homeomorphism, so the good rays are dense. No absolute continuity of the correspondence in that direction is asserted.
\end{proof}

${s.slice(s.indexOf("\\paragraph{Why"),s.indexOf("\\section{A comparison"))}`
store("sintro",intro)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:43:50</summary>

````text
<current_time_reminder>It is 2026-12-13 01:43:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:44:06*

````text
exec
let s=load("aptex")
let middle=s.slice(s.indexOf("\\section{Scales"),s.indexOf("\\section{Penalties at both"))
middle=middle.replace(String.raw`|p-b_0|+Q/w\le C(D+u)^\delta`,String.raw` |p|+Q/w\le\mu(e_2),\qquad n(Q/w)^2\ge c_1 n^{1/15}`).replace(String.raw`Both end values are at least~$c_1 v^2$ by~\eqref{G}. Thus the symmetric remainder at~$v$ is at least~$c_2 v^2$. This gives the upper bound by taking~$v=C W/n$. For the last estimate use~\eqref{dual} on the two one-sided secants of~\eqref{sym}.`,String.raw`Their sum is at least~$2d_0(v-D)^2$ by monotonicity on either side of~$t_0$ and~\eqref{G} there with increment~$v-D$. Thus after subtracting twice~$g_*(t)$ the remainder is still at least~$c_2 v^2$. Take~$v=C W/n$ for the upper bound. The two one-sided secants in~\eqref{sym} are~$p\pm Q/w$ and each has absolute value at most~$\mu(e_2)$. For the final bound, when~$W=\sqrt{nQ}$ use~$n(Q/W)^2=Q$. When~$W=nD$ use~$Q\ge n^{8/15}D^{3/5}$ and~$D\le1$.`)
.replaceAll(String.raw`\cite[Section~7]{lat}`,String.raw`\cite[Section~2]{cor}`).replaceAll(String.raw`\cite[Section~2]{lat}`,String.raw`\cite[Section~2]{cor}`).replace(String.raw`\cite{AB,lat}`,String.raw`\cite{AB,cor}`)
.replace("Sum~\\eqref{positive}; the deterministic bound is at least","Summing~\\eqref{positive} gives a deterministic bound of at least")
let head=load("sintro")+String.raw`The strategy develops the endpoint comparison in~\cite{pen}. We explain the changes to the proof. A contact estimate without any directional assumption from~\cite{cor} lets us use different endpoint costs according to the ratio~$Q/w$. When it tends to zero, we use symmetric penalties in suitably chosen strip coordinates. When it stays bounded away from zero, we instead price the two vertical connections to the prescribed endpoints separately. We compare free and strip paths by removing all returns to the starting face and all motion after the first visit to the terminal face. The removed costs pay for the change in the endpoint penalties.

`+middle
store("shead",head)
await eval(load("epfile"))('support.tex',head,'>')
store("supnote",`async t=>await eval(load("epfile"))('support.tex',t)`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:44:06</summary>

````text
<current_time_reminder>It is 2026-12-13 01:44:06 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:44:10 UTC

The diagonal-strip comparison is now in the [contact draft](/home/scott/FPP-exponents/endpoint/corridors.pdf). I’ve also checked the geometric step for almost every normal. I’m writing out how to cut a free path into strips without assuming that it stays close to a straight line near the cut.

*Tool call — 2026-12-13 01:44:51*

````text
exec
await eval(load("supnote"))(String.raw`
\section{Choosing the strip direction and the two penalties}\label{penalties}

We now have~$x$ bounded along the records. Pass to a subsequence so that~$p$ and~$Q/w$ converge. In physical coordinates the linear function subtracted from the costs is given by the vector
\[
 \zeta=(g(t)-tp,p).
\]
Its limit supports~$\mu$ in direction~$(1,t_0)$, since~$p$ is a secant between slopes tending to~$t_0$.

\subsection{Integer coordinates}

Choose fixed lattice coordinates~$(l,j)$ with physical position~$l c+j v$ for basis vectors~$c,v$ of determinant one. Write
\[
 (1,t)=\Lambda c+\Gamma v,\quad \Lambda\ge c_1>0,\quad
 w'=w/\Lambda,\qquad p'=\zeta\cdot v,\qquad m_v=\mu(v).
\]
We can take them with
\begin{equation}\label{vstrict}
 |p'|\le m_v-\kappa_0
\end{equation}
for fixed~$\kappa_0>0$ on our subsequence. Use~$c=e_1,v=e_2$ if~$\lim|p|<\mu(e_2)$, in particular whenever~$\lim Q/w>0$ by~\eqref{width}. Otherwise set~$m=\mu(e_1)=\mu(e_2)$, and write~$(a_*,p_\infty)$ for the limiting support. We have~$0\le a_*\le m$, $|p_\infty|=m$ and~$t_0 p_\infty\ge0$ by the symmetries of the norm. If~$a_*<m$, then~$t_0\ne0$, and we take~$c=\sigma e_2$, $v=-\sigma e_1$ with~$\sigma=\operatorname{sign}(t_0)$. If~$a_*=m$, take~$c=e_1$ and~$v=(-\sigma,1)$ with~$\sigma=\operatorname{sign}(p_\infty)$. Then~$\Lambda=1+\sigma t\to1+|t_0|$ and~$p'\to0$. This last choice has step set~$\pm(1,0),\pm(1,\sigma)$ in the new coordinates, to which the last corollary of~\cite{cor} applies.

Use~$(r,Y)$ in the chosen coordinates to mean the physical position
\begin{equation}\label{adapt}
 nr(1,t)+w'Y v,\qquad
 r=\frac{l}{n\Lambda},\qquad Y=\frac{j-\Gamma l/\Lambda}{w'}.
\end{equation}
In the original coordinates of~\eqref{coords} this position is
\begin{equation}\label{relation}
 (r+\eta Y,Y),\qquad \eta=w'v_1/n\longrightarrow0,
\end{equation}
since~$v_2-tv_1=\Lambda$. The reduced cost always uses~$\zeta$ in physical coordinates. In particular for any~$r\ge0$ the reduced deterministic shape
\[
 F_*(r,Y)=Q^{-1}\big(\mu(nr(1,t)+w'Yv)-\zeta\cdot(nr(1,t)+w'Yv)\big)
\]
satisfies
\begin{equation}\label{far}
 F_*(r,Y)\ge |Y|-C r .
\end{equation}
Indeed, for~$r>0$ and~$|Y|=4r$, use~\eqref{relation} and~\eqref{coerc} to obtain a lower bound of~$|Y|$. Convexity and the zero value at~$Y=0$ extend the bound farther out. For~$|Y|<4r$ we have~$f\ge-1$ and~$r+\eta Y\le2r$ for large~$n$. Use continuity for~$r=0$.

\subsection{Endpoint costs}

Consider a strip~$0\le l\le N$ in these lattice coordinates, with~$N/(n\Lambda)\to h\in(0,\infty)$. Omit edges along both faces and denote the strip passage time by~$d$. For integer heights~$i,j$ write
\[
 X=i/w',\qquad Y=(j-\Gamma N/\Lambda)/w',
 \qquad
 K_N(X,Y)=
 \frac{d((0,i),(N,j))-\zeta\cdot(N c+(j-i)v)}{Q}.
\]
The free kernel has~$T$ in place of~$d$. Define
\begin{equation}\label{moll}
 U_N(a,b)=\inf_{X,Y}
 \left(K_N(X,Y)+\varphi_1(X-a)+\varphi_2(Y-b)\right).
\end{equation}
The infimum uses these grids. Here are the two choices, with parameters fixed as~$n$ tends to infinity and~$0<\lambda\le1$.
\begin{enumerate}
\item If~$Q/w\to0$, take~$M\ge1$ and use
\begin{equation}\label{sympen}
 \varphi_1(s)=\varphi_2(s)=M\sqrt{\lambda^2+s^2}.
\end{equation}
\item If~$Q/w\to d>0$, then~$w'=w$, $p'=p$. For~$0<\delta<d/4$ use
\begin{align}
 \varphi_1(s)&=\frac{w}{Q}\left((m_v-\delta)\sqrt{\lambda^2+s^2}-p s\right),\nonumber\\
 \varphi_2(s)&=\frac{w}{Q}\left((m_v-\delta)\sqrt{\lambda^2+s^2}+p s\right).
 \label{asympen}
\end{align}
\end{enumerate}
The notation~$\varphi_i$ allows dependence on~$n$. Both are smooth strictly convex, with uniformly bounded first and second derivatives for fixed parameters. They obey
\begin{gather}
 \varphi_i(s)\ge \tfrac12|s|,\qquad
 \varphi_1(0)=\varphi_2(0)=:\lambda_N\longrightarrow\lambda_\infty,\label{penlb}\\
 \left|p'+\tfrac{Q}{w'}\varphi'_1(s)\right|,\
 \left|-p'+\tfrac{Q}{w'}\varphi'_2(s)\right|\le m_v-\kappa
 \qquad(s\in\R)
 \label{penlip}
\end{gather}
for some~$\kappa>0$ and all sufficiently large~$n$. For the second choice use~$m_v-|p|\ge Q/w$ in the first assertion. In both cases $\lambda_\infty$ can be made arbitrarily small with~$\lambda$.

\subsection{Removing excursions at the two faces}\label{trim}

The two Lipschitz bounds~\eqref{penlip} are for the physical starting offer and terminal cost. They show that a free path from the initial to the terminal face with endpoints~$X,Y$ satisfies
\begin{equation}\label{trimineq}
  \text{reduced cost of the path}
  +\varphi_1(X-a)+\varphi_2(Y-b)\ \ge\ U_N(a,b)-o_\PP(1).
\end{equation}
Here the error is uniform over all such paths in a fixed polynomial-size box in physical space and all~$a,b$ for fixed penalty parameters. We write~$o_\PP(1)$ for a quantity tending to zero in probability.

Indeed retain the subpath from the last visit to the initial face before the first visit to the terminal face, to that first visit. The retained path stays in the strip and uses no edges on its faces, since longitudinal coordinates change by at most one. Each removed part joins two vertices on the same face with some height difference~$l_1$. With probability tending to one, simultaneously for all possible pairs in the box its cost is at least
\[
 (m_v-\kappa)|l_1|-C_\kappa\log^2(2+n).
\]
To see this, for~$|l_1|$ at least a large multiple of~$\log^2(2+n)$ apply the lower bound in~\eqref{basic} and a union bound, and for smaller displacements use nonnegativity. By~\eqref{penlip} this pays, up to~$O_\kappa(\log^2(2+n)/Q)=o(1)$ in reduced units, for changing to the two new endpoints in the penalized objective, including the linear subtraction. This proves~\eqref{trimineq}. In particular a free minimizing path between any two endpoints of polynomial size can be used in this argument, by the length bound with high probability. No estimate on its direction at the faces is needed.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:44:51</summary>

````text
<current_time_reminder>It is 2026-12-13 01:44:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:45:26*

````text
exec
await eval(load("supnote"))(String.raw`
\section{Localization of penalized paths}\label{loc}

\begin{lemma}\label{tight}
The minima in~\eqref{moll} are attained and integrable for large~$n$. The functions~$U_N$ are tight for local uniform convergence. For centers in compact windows the minimizing endpoints and all scaled transverse positions of their strip paths are bounded in probability. For the first choice~\eqref{sympen}, minimizing endpoints at~$(0,0)$ satisfy
\begin{equation}\label{collapse}
 (M-\tfrac14)(|X|+|Y|)\le 2M\lambda+M/w'+Z_N
\end{equation}
on events of probability tending to one at each fixed~$M,\lambda$, with~$Z_N$ bounded in probability independently of~$M,\lambda$. For~\eqref{asympen} the same statement holds with~$1/4$ in place of~$M-1/4$ on the left and~$C\lambda+C/w'$ in place of the first two terms on the right, independently of~$\delta,\lambda$.
\end{lemma}

\begin{proof}
We first prove
\begin{equation}\label{global2}
 K_N(X,Y)\ge c_2 |X-Y|-Z'_N-\tfrac14(|X|+|Y|)
 \quad\text{for all }X,Y
\end{equation}
with~$Z'_N$ bounded in probability. It suffices to prove the same lower bound for the free kernel.

On the range~$|w(Y-X)|\le c_3 n$ for fixed small~$c_3>0$, apply~\eqref{extend} with~$a=1$ in the original coordinates. Group~$X,Y$ by their integer parts~$d_1,d_2$. Each unit interval on a face is covered by a bounded number of original cells of small fixed side by~\eqref{relation}. The time difference of the cell centers differs from~$N/(n\Lambda)$ by at most~$C c_3$ plus the cell error. Thus the extended time is between one and~$C_h$, and the physical slope after extension is strictly between~$-2,2$ for small~$c_3$. The shape term is at least~$|X-Y|-C_h$. The coefficient of~$B(v_0/x)$ for tail parameter~$v_0$ is at most~$C_h(1+|d_1-d_2|^{3/5})$. The tails of errors exceeding a fixed fraction of~$1+|d_1|+|d_2|$ are summable over~$d_1,d_2$, since~$B(v_0/x)\le v_0$ for~$v_0\ge1$. Increasing an additive allowance thus makes the total failure probability tend to zero uniformly in large~$n$.

For~$|w(Y-X)|>c_3 n$ use~\eqref{far}. Since~$w=o(n)$, the reduced shape at~$(N/(n\Lambda),Y-X)$ is at least~$|Y-X|/2$ for all large~$n$. Put~$s=n+w|Y-X|$. The physical displacement has length at most~$C_h s$. A violation of~\eqref{global2} with~$Z'_N=0$ and small~$c_2$ requires a lower deviation from the norm at least
\[
 c_4(Q/w)(s+w|X|+w|Y|).
\]
Since~$Q/w\le C$, the resulting probabilities from~\eqref{basic} are bounded by
\[
 C\exp\big(-c_5 (Q/w)^2(n+w|X|+w|Y|)\big).
\]
Their sum tends to zero by~\eqref{width}. The number of pairs with~$w(|X|+|Y|)\le s'$ grows at most quadratically in~$1+s'$. This also gives an integrable random allowance for fixed~$n$ in~\eqref{global2}. Indeed the positive shortfall per pair is bounded by~$C(n+w|X|+w|Y|)$ by nonnegativity in physical units. In the first range the cell probabilities with added allowance~$l$ give a summable bound of the form~$C_h\exp(-c_h(1+l+|d_1|+|d_2|)^{2/5})$ for each cell pair for all sufficiently large~$l$. Thus~\eqref{global2} with~\eqref{penlb} and a prescribed test pair proves attainment and integrability.

Use the free minimizing path with~$X=0$, $j$ nearest to~$\Gamma N/\Lambda$. Its reduced cost is bounded in probability by~\eqref{pair}, the deterministic shape term being~$O(1/Q)$ from rounding. By~\eqref{trimineq} this gives
\[
 U_N(0,0)\le 2\lambda_N+\|\varphi'_2\|_\infty/w'+O_\PP(1).
\]
The bound on the free cost is independent of the penalties, and the error from trimming tends to zero at each fixed choice. The derivative is bounded by~$M$ in~\eqref{sympen} and uniformly bounded in~\eqref{asympen}. Combining with~\eqref{global2} gives the asserted endpoint bounds. This argument also works at centers shifted from zero by~$O(1/w')$, with a constant multiple of the rounding error. Boundedness in probability of~$U_N(0,0)$ and the deterministic Lipschitz bounds for~$U_N$ now give tightness. The endpoints stay bounded in probability uniformly on compact windows by~\eqref{global2}.

For path localization fix bounded windows for~$X,Y$ and an upper bound on the reduced path cost. Cut the path at any point with coordinates~$(r,Z)$ in~\eqref{adapt}, $0\le r\le N/(n\Lambda)$. Both pieces are bounded below by the free costs to that point. On~$|w Z|\le c_3 n$ cover the possible cuts by cells of a fixed small side in the original coordinates and apply~\eqref{extend} with~$a=1$ to the two pieces. In each unit transverse band the number of cells is bounded by a constant depending on~$h$ by~\eqref{relation}. As above, for each piece the shape term is at least~$|Z|-C$ and the coefficient of~$B(v_0/x)$ is at most~$C(1+|Z|^{3/5})$. These estimates include cuts next to either face. The failure probabilities of a lower bound~$|Z|/2$ are summable over large bands. For~$|w Z|>c_3 n$ use~\eqref{far} for each displacement as before, with~$s=n+w|Z|$, to obtain failure probabilities of order~$C\exp(-c_4 (Q/w)^2 s)$ for the lower bound~$|Z|/2$. Again~\eqref{width} allows us to sum over all vertices and the polynomially many possible endpoints. This proves path localization. The proof also covers cuts of free paths at any points lying between the two longitudinal faces, for the same cost and endpoint bounds.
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

<details><summary>Context added by the Codex harness — 2026-12-13 01:45:27</summary>

````text
<current_time_reminder>It is 2026-12-13 01:45:27 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:45:31 UTC

The path-cutting estimate works with a logarithmic error, which is negligible at the \(n^{1/3}\) scale. I keep the part between the last visit to the starting face and the first visit to the ending face. Each discarded piece joins two points on one face, and its cost pays for moving the endpoint. I’ve also checked localization when the strip is diagonal.

*Tool call — 2026-12-13 01:45:52*

````text
exec
let s=load("aptex")
let balance=s.slice(s.indexOf("\\section{Balance"),s.indexOf("\\section{Identifying"))
balance=balance.replace("It is enough to identify this limit.",String.raw`It is enough to identify this limit. Let~$M_0\ge1$ be a fixed uniform bound on the absolute values of both penalty derivatives.`)
.replaceAll('M+1','M_0+1').replaceAll('-M-1','-M_0-1').replaceAll('C_M','C_{M_0}').replaceAll('C_{M,\\lambda}',"C_{M_0,\\lambda,d}").replaceAll('O_M','O_{M_0}').replaceAll('O_{M,\\lambda}',"O_{M_0,\\lambda,d}")
.replaceAll("w", "w")
.replaceAll('\\varphi(X','\\varphi_1(X')
.replaceAll("\\varphi'(X","\\varphi'_1(X").replaceAll("\\varphi'(Y","\\varphi'_2(Y")
.replaceAll('\\varphi(Y','\\varphi_2(Y')
.replace("the difference quotient of the two unshifted-in-value penalties converges uniformly to~$\\varphi'$", "the difference quotient of the two penalties without the lag differs from~$\\varphi'_1$ by~$O(\\rho)$ uniformly")
.replace(String.raw`Apply Proposition~\ref{move} in physical units.`,String.raw`Use the vertical shift comparison of~\cite[Section~9]{cor} in physical units, including its diagonal-coordinate version when needed.`)
.replaceAll(String.raw`p i+Q\varphi(i/w`,String.raw`p' i+Q\varphi_1(i/w'`)
.replace(String.raw`-p j+Q\varphi((j-t N)/w-b)`,String.raw`-p' j+Q\varphi_2((j-\Gamma N/\Lambda)/w'-b)`)
.replace(String.raw`Strict convexity of~$\varphi$ makes~$G_1-G_2$ strictly increasing. By~\eqref{width} and the polynomial decay of~$D+u$, condition~\eqref{lips} holds with some fixed~$\alpha>0$ for large~$n$.`,String.raw`Strict convexity of~$\varphi_1$ makes~$G_1-G_2$ strictly increasing. By~\eqref{penlip} these three functions have Lipschitz constants at most~$m_v-\kappa$. Thus for starts restricted to a finite interval in the old field the expected minimum over all starts is bounded above by the old restricted expectation plus the expected changes of the two endpoint costs on a first-family win and a nonnegative expected charge. The integral of the expected charge over all~$c$ is bounded by a constant depending on~$\kappa$ and the law, uniformly in the interval.`)
.replace("Here is the passage from~\\eqref{moveineq} to the derivative identity.", "We justify the limit in this comparison.")
.replace(' by~\\eqref{charge}', '')
.replaceAll("{\\sigma Q}{w}", "{\\sigma Q}{w'}")
.replaceAll("Q/w^2", "Q/(w')^2")
.replaceAll("$Q/w$", "$Q/w'$")
.replaceAll(" w/(", " w'/(")
.replaceAll("\\frac{1}{w}+\\frac{w}", "\\frac{1}{w'}+\\frac{w'}")
.replaceAll("$1/w$","$1/w'$")
.replaceAll("\\lceil4L w\\rceil/w","\\lceil4L w'\\rceil/w'")
.replace(String.raw`Since~$\varphi$ is even, the two derivatives become~$-P_2,-P_1$ in this argument.`,String.raw`Use the two penalties in reversed order with their arguments negated. This is the same pair of functions by~\eqref{sympen} or~\eqref{asympen}. The two derivatives become~$-P_2,-P_1$ in this argument.`)
.replaceAll(String.raw`\varphi(X`,String.raw`\varphi_1(X`)
.replaceAll(String.raw`\varphi(Y`,String.raw`\varphi_2(Y`)
.replaceAll('C_{M_0,\\lambda,d}', 'C_*').replaceAll('O_{M_0,\\lambda,d}', 'O_*')
.replace("Let~$\\rho\\downarrow0$", "Write~$C_*,O_*$ for constants allowed to depend on the fixed parameters of the penalties. Let~$\\rho\\downarrow0$")
store("sbal",balance)
text(balance.split("\n").filter(l=>l.includes("w")&&/(w[+\/\^}]|w'\b|w\))/.test(l)||/\\varphi(?!'_|_)/.test(l)))
await eval(load("supnote"))(balance)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

["Write~$C_*,O_*$ for constants allowed to depend on the fixed parameters of the penalties. Let~$\\rho\\downarrow0$ depend on~$n$ so slowly that~$w/(\\rho Q^2)\\to0$, possible by~\\eqref{size} and~\\eqref{width}. Replace the first penalty in~\\eqref{moll} by"]

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:45:52</summary>

````text
<current_time_reminder>It is 2026-12-13 01:45:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:46:27*

````text
exec
await eval(load("supnote"))(String.raw`
\section{Identifying the central cost}

Fix the parameters in~\eqref{moll} and any limit of~$U_N$ with~$N/(n\Lambda)\to h>0$. Write it as~$H(b-a)$. We claim that
\begin{equation}\label{value}
 H(0)\le 2\lambda_\infty .
\end{equation}
This holds without needing to identify~$H$ away from zero.

Let~$k$ be a fixed integer with~$kh\ge2$. Consider the free cost from zero to the vertex at longitudinal coordinate~$k N$ with height nearest to~$\Gamma kN/\Lambda$. Subtract the same linear function and divide by~$Q$, denoting the result by~$Y_k$. By~\eqref{pair} in the original coordinates and boundedness of~$x$ on the present sequence,
\begin{equation}\label{sublinear}
 \limsup_{n\to\infty}\E Y_k\le C(kh)^{17/24},
\end{equation}
with uniform integrability at each fixed~$k$. The rounding error from the exact central direction is~$O(1/Q)$. The transverse coordinates at cuts between the two longitudinal faces of a free minimizing path are tight in the units~$w'$ by the last part of the proof of Lemma~\ref{tight} applied directly to this chord.

Cut at successive first hits of the~$k-1$ intermediate faces. Write~$X_j$ for the transverse coordinate relative to the reference chord in~\eqref{adapt} on the~$j$th face, including~$X_0=0$ and~$X_k=o(1)$. By~\eqref{trimineq} with penalty centers at the actual cut positions, the reduced cost of each resulting piece is bounded below by
\[
 U_N^{(j)}(X_{j-1},X_j)-2\lambda_N-o_{\PP}(1).
\]
Here the penalty functionals of the~$k$ strips have the law of~$U_N$ up to a common translation in the two arguments of size~$O(1/w')$ from the grid phase. This follows by translation by the integer part of the reference height at the left of each strip. They converge locally uniformly in probability to the same deterministic function of the difference. Since the cut positions are tight, convexity gives
\[
 Y_k\ge \sum_{j=1}^k H(X_j-X_{j-1})-2k\lambda_\infty-o_{\PP}(1)
       \ge k H(X_k/k)-2k\lambda_\infty-o_{\PP}(1).
\]
Using uniform integrability,~\eqref{sublinear} implies~$k(H(0)-2\lambda_\infty)\le C(kh)^{17/24}$. This proves~\eqref{value} on letting~$k$ tend to infinity.

\begin{proof}[Proof of Theorem~\ref{main}]
First suppose~$Q/w\to0$. Use the penalties~\eqref{sympen}. Put two cuts at longitudinal distances~$s=\lfloor\tau n\Lambda\rfloor$ from either end of the chord, for small fixed~$\tau>0$. The full longitudinal length~$n\Lambda$ is integral since~$(n,nt)$ is a lattice vector. Apply~\eqref{moll} in the middle strip with~$N=n\Lambda-2s$ and the two centers on the reference chord. Rounding the initial reference height has only the~$O(1/w')$ common translation effect above. From tightness and~\eqref{value}, for fixed~$M,\lambda,\tau$ the reduced cost between the selected endpoints is at most~$2M\lambda+o_{\PP}(1)$ in the sense that the positive part of its excess tends to zero in probability. This follows by taking a subsequence for any alleged violation and using Proposition~\ref{balance}.

Fix a small probability tolerance~$\epsilon_0>0$. By~\eqref{collapse}, for any fixed~$\tau$ we may take~$M$ sufficiently large and then~$\lambda$ sufficiently small so both endpoints are within transverse distance~$\theta\tau/8$ of the reference chord in~\eqref{adapt} with probability at least~$1-\epsilon_0$ for large~$n$. Here~$\theta$ is fixed as in Lemma~\ref{connect}. The quantity~$2M\lambda$ can be made arbitrarily small. Connect these endpoints to the original ones by two free paths. By~\eqref{relation} both selected endpoints lie in the squares of Lemma~\ref{connect} in the original coordinates with~$a=s/(n\Lambda)$. The lemma bounds the sum of their reduced connection costs by
\[
 C\theta\tau+C\tau^{1/3}B(v_0/x)
\]
outside probability~$C e^{-v_0}$. Take~$v_0$ large in terms of~$\epsilon_0$ and~$\tau$ sufficiently small before fixing~$M,\lambda$ as above. The linear subtractions telescope. Thus
\begin{equation}\label{upper}
 Q^{-1}(T(0,(n,nt))-ng(t))_+\longrightarrow0
 \quad\text{in probability}.
\end{equation}

Now suppose~$Q/w\to d>0$. Use the full strip with~$N=n$ and the penalties~\eqref{asympen}. At fixed~$\lambda,\delta$, every subsequential limit of~$U_n(0,0)$ is at most~$2\lambda_\infty$ by~\eqref{value}. For minimizing~$X,Y$ connect the original endpoints by free paths on the two ends of the route, with vertical displacements~$wX,-wY$. On bounded windows the two free costs are at most~$m_v w(|X|+|Y|)+o_\PP(Q)$ in sum, uniformly by~\eqref{basic} since~$w=O(Q)$ and~$Q\ge n^{1/3}$. Thus the reduced costs of these connections are at most
\[
 \varphi_1(X)+\varphi_2(Y)+(\delta w/Q)(|X|+|Y|)+o_\PP(1).
\]
The two endpoint positions are bounded in probability uniformly as~$\lambda,\delta$ decrease, with~$n$ tending to infinity first, by Lemma~\ref{tight}. For any probability tolerance choose a fixed window giving that tolerance, then~$\delta$ small and~$\lambda$ small. The bound~\eqref{upper} follows again.

In both cases the signed quantities before taking the positive part in~\eqref{upper} are uniformly integrable by~\eqref{trial}, \eqref{reg}, and have nonnegative expectation by subadditivity. Consequently they tend to zero in~$L^1$. This contradicts~\eqref{fail} for bounded~$x$, proving that the~$a(s)$ are bounded. Equation~\eqref{trial} is then~\eqref{goal} after a constant adjustment.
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

<details><summary>Context added by the Codex harness — 2026-12-13 01:46:27</summary>

````text
<current_time_reminder>It is 2026-12-13 01:46:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:46:33*

````text
exec
let s=load("aptex")
let rest=s.slice(s.indexOf("\\section{A stronger")).replace(String.raw`\bibitem{lat} \emph{Competition and the fluctuation scale on the square lattice}, companion research draft.`,String.raw`\bibitem{ABG} S.~Armstrong and A.~Bou-Rabee, \emph{Geodesics and the limit shape in planar first-passage percolation}, \href{https://github.com/nitromannitol/FPP-Geodesics/blob/${load("georef")}/papers/simplified/Combined/paper.pdf}{version at \texttt{9e730be}}.
\bibitem{cor} \emph{Contacts without curvature in planar lattice first-passage percolation}, companion research draft.
\bibitem{pen} \emph{Endpoint penalties and fluctuations in planar lattice first-passage percolation}, companion research draft.`)
await eval(load("supnote"))(rest)
await eval(load("compileEP"))("support")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.8 seconds
Output:


Pages:           17
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:46:35</summary>

````text
<current_time_reminder>It is 2026-12-13 01:46:35 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:46:39 UTC

The [new 17-page upper-bound draft](/home/scott/FPP-exponents/endpoint/support.pdf) builds cleanly. It proposes \(n^{1/3}\) bounds for both random fluctuations and the error in the mean, with a \(3/2\) moderate-deviation tail. I’ll audit the two endpoint regimes and then look for a way to cover directions where the shape could be flatter than quadratic.

*Tool call — 2026-12-13 01:46:40*

````text
exec
text(load("sbal"))
await eval(load("ep"))("grep -nE '^\\\\(section|subsection|begin\\{(thm|lemma|prop|cor)\\}|bibitem)' support.tex; grep -nE '[:;]' support.tex | head -23")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Balance of the endpoint derivatives}

\begin{prop}\label{balance}
Every subsequential limit of~$U_N$ is a deterministic function of~$b-a$, convex in that variable.
\end{prop}

\begin{proof}
Pass to a further subsequence so that~$U_N$ converges in law locally uniformly to~$U_\infty$. It is enough to identify this limit. Let~$M_0\ge1$ be a fixed uniform bound on the absolute values of both penalty derivatives. For Lebesgue almost every~$a,b$ the limiting function is almost surely differentiable there by the Lipschitz bound, Rademacher's theorem and Fubini's theorem. At such a point put
\[
 P_1=-\partial_a U_\infty(a,b),\qquad P_2=-\partial_b U_\infty(a,b).
\]
We will show
\begin{equation}\label{zero}
 \E[(P_1+P_2)(M_0+1-P_i)]=0\quad (i=1,2),\qquad
 \E[P_1+P_2]=0 .
\end{equation}

Write~$C_*,O_*$ for constants allowed to depend on the fixed parameters of the penalties. Let~$\rho\downarrow0$ depend on~$n$ so slowly that~$w/(\rho Q^2)\to0$, possible by~\eqref{size} and~\eqref{width}. Replace the first penalty in~\eqref{moll} by
\begin{equation}\label{two}
 \min\big(\varphi_1(X-a+\rho),\ \varphi_1(X-a-\rho)+2\rho r\big),
 \qquad -M_0-1\le r\le M_0+1 .
\end{equation}
Use a measurable minimizing pair~$X_r,Y_r$, and let~$A_r$ be the event that the first offer wins. The change in the objective is bounded by~$C_{M_0}\rho$ uniformly. For fixed~$r$, and also jointly with an independent uniform~$r$ in this interval, we have
\begin{equation}\label{gradconv}
 \big(\varphi'_1(X_r-a),\varphi'_2(Y_r-b)\big)
 \ \Longrightarrow\ (P_1,P_2)
\end{equation}
jointly with the cost function and, in the latter case, with~$r$. To verify this, take a joint subsequential limit of the function, the bounded derivatives and~$r$. The chosen pair gives an additive~$O_{M_0}(\rho)$ approximation for the original minimum at~$(a,b)$. Testing it at~$(a+s,b+t')$ bounds the increment of~$U_N$ from above by
\[
 -s\varphi'_1(X_r-a)-t'\varphi'_2(Y_r-b)+C_*(s^2+(t')^2)+C_{M_0}\rho.
\]
Pass to the limit for rational~$s,t'$ and use differentiability. The limiting pair is necessarily as in~\eqref{gradconv}. In particular it is independent of the uniform~$r$. The winning inequality in~\eqref{two} now gives, jointly for this random~$r$,
\begin{equation}\label{wins}
 \one_{A_r}\ \Longrightarrow\ \one_{\{P_1<r\}},
\end{equation}
since the difference quotient of the two penalties without the lag differs from~$\varphi'_1$ by~$O(\rho)$ uniformly and~$\PP(P_1=r)=0$.

Use the vertical shift comparison of~\cite[Section~9]{cor} in physical units, including its diagonal-coordinate version when needed. The offers, apart from the lag~$c=2\rho Qr$, and the terminal cost are
\begin{align*}
 G_1(i)&=p' i+Q\varphi_1(i/w'-a+\rho),\\
 G_2(i)&=p' i+Q\varphi_1(i/w'-a-\rho),\\
 F(j)&=-p' j+Q\varphi_2((j-\Gamma N/\Lambda)/w'-b).
\end{align*}
The omitted constant in the objective is deterministic and independent of the endpoints. Strict convexity of~$\varphi_1$ mak
… [7351 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:46:40</summary>

````text
<current_time_reminder>It is 2026-12-13 01:46:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:46:50*

````text
exec
await eval(load('ep'))("grep -nE '\\\\eqref\\{G\\}|\\bb_0\\b|\\bp_\\*\\b|d>0|\\$d\\$' support.tex | head -23; sed -n '206,220p' support.tex; grep -nE '^(Theorem|Corollary|Lemma|Proposition)' <(pdftotext -layout support.pdf -) | head -18")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

84:Assume~\eqref{W} and~\eqref{G}. For all~$n\ge1$ and~$nt\in\Z$ with~$|t|\le2$, and all~$x\ge1$,
99:The constants can depend on the law and the constants and range in~\eqref{G}. We use~$C,c_1,c_2,\ldots$ for positive constants that may change between uses, and the maximum norm for distances between lattice points.
101:The hypothesis~\eqref{G} includes a positive quadratic term with an~$o(v^2)$ remainder, and hence the hypothesis of~\cite{AB}, within the class~\eqref{W}. A quadratic lower supporting inequality also suffices. The two sides of the ray need not both curve. A corner is allowed by~\eqref{G}. There is no exclusion of any direction in the following consequence other than a null set of normals.
104:Suppose that the weights have an exponential moment and~$\nu(\{\Tmin\})<1/2$. For almost every unit normal to the limit shape (with respect to angular measure), the ray through the contact point of its supporting line satisfies~\eqref{G} after a lattice symmetry. In particular Theorem~\ref{main} and Theorem~\ref{tails} apply to these rays, which are dense among all rays. This includes every continuous law with an exponential moment.
108:We use Theorems C and D of the preprint~\cite{ABG}. The moment assumption implies both their moment condition on the minimum of four weights and a finite moment of order greater than one. Thus the norm is differentiable away from zero and strictly convex on noncollinear pairs. In particular~$g'$ is continuous and strictly increasing. Its local inverse~$t=t(b)$ is monotone and has finite derivative at almost every~$b$ in its range. Fix such a~$b_0$ and set~$t_0=t(b_0)$. For~$b$ close to~$b_0$,
110: |t(b)-t_0|\le C |b-b_0|.
128:Allowing a direction~$t$ very near~$t_0$ is important to close the estimates. Convexity and~\eqref{G} give~$w\le C(\sqrt{nQ}+n|t-t_0|)$. We choose the powers in~\eqref{goal} to ensure~$w=o(Q^2)$ in a contradiction argument, while including directions on both sides of this window. A comparison on cells is available from the bounds on the smaller scales. The resulting estimates confine low-cost paths to transverse windows of order~$w$.
218:The first lower bound is the Lipschitz bound for~$g$. For the upper bound subtract the supporting line at~$t_0$ and denote the nonnegative convex remainder by~$g_*$. For~$v\ge5D$ small, the larger of~$g_*(t\pm v)$ is at least~$6g_*(t)$ by extending from~$t_0$ through~$t$ (the claim at~$D=0$ is automatic). Their sum is at least~$2d_0(v-D)^2$ by monotonicity on either side of~$t_0$ and~\eqref{G} there with increment~$v-D$. Thus after subtracting twice~$g_*(t)$ the remainder is still at least~$c_2 v^2$. Take~$v=C W/n$ for the upper bound. The two one-sided secants in~\eqref{sym} are~$p\pm Q/w$ and each has absolute value at most~$\mu(e_2)$. For the final bound, when~$W=\sqrt{nQ}$ use~$n(Q/W)^2=Q$. When~$W=nD$ use~$Q\ge n^{8/15}D^{3/5}$ and~$D\le1$.
287:For any~$d>0$, the probability that the indicated errors add
… [3300 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:46:50</summary>

````text
<current_time_reminder>It is 2026-12-13 01:46:50 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:47:07</summary>

**Exploring curvature averaging**

</details>

*Tool call — 2026-12-13 01:47:12*

````text
exec
await eval(load("epedit"))("support.tex",s=>s
.replace("the supporting line at~$t_0$ and denote","any supporting line at~$t_0$ and denote")
.replaceAll("Q/w\\to d>0","Q/w\\to d_*>0").replace("0<\\delta<d/4","0<\\delta<d_*/4")
.replace("a strictly convex smooth approximation~$\\varphi$ to~$M|\\cdot|$, consider", "the symmetric choice of a smooth strictly convex approximation~$\\varphi$ to~$M|\\cdot|$, consider")
.replace("the following bounds hold up to random deficits:", "we use two lower bounds with random deficits.")
.replace("Strict convexity and differentiability make", "Strict convexity and differentiability make")
.replace("above~$C r$.","above~$C r$.")
.replace("as in~\\cite[Section~2]{cor}", "as in~\\cite[Section~2]{cor}")
.replace("A shift~$\\sigma", "A shift~$\\sigma"))
await eval(load("compileEP"))("support")
await eval(load("epfreeze"))("support",1)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.9 seconds
Output:


Pages:           17
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

support-v1.tex 8b29c24696e09f427839e4e2cacf5f11f50774d15eea43975b619f821105e6ba
inventory 58210 642
missing [] multiple []
cites Counter({'cor': 7, 'ABG': 2, 'AB': 1, 'pen': 1, 'AB,cor': 1})
markers ['draft', 'Proposed', 'draft', 'proposed', 'draft', 'draft']
68-82 \section{Results} 

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:47:12</summary>

````text
<current_time_reminder>It is 2026-12-13 01:47:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:47:33*

````text
exec
await eval(load('epfile'))("checks/support-check.md",String.raw`# Quadratic second differences, first pass
Own review only, no subagents. v1 inventory. No open flaw found in first pass.
* Inherits aperture v2 sections on records, connector estimates and tails, with symmetric shape lower assumption (D). Shape at v≥5D controls sum by 2 d0 (v−D)^2 via monotonicity on sides and g*(t) via convexity. |\zeta| and m_v gaps: if p→m then a→m too only possible when dual supports L1 diamond, in which case diagonal strip is sufficient. If p→m and a<m use sign(t0)y, t0≠0. ∂g(t) needn't converge except subsequential. Far deterministic estimate n(Q/w)^2≥cn^{1/15} via n^{8/15} D^{3/5} and W=max(nD,sqrt(nQ)); true for all records. Thus no strict local support needed separately.
* Lattice changes: det=1 in all cases. γe2 decomposition slope NΓ/Λ. Y=(j−Γl/Λ)/w' gives original y=Y. Physical cost shift Q/w'; derivative reversal after π interchanges asymmetric pair since φ_1(−x)=φ_2(x). oblique contact corollary steps ±(1,0),±(1,σ). 
* Trim: first terminal, last start-face before it. Each removed end bounded below by (m_v−κ) times vertical displacement via coarse physical concentration plus O(log² n). End penalties physically κ below m_v even in asymmetric case by cancellation. Can cut at random since event uniform on polynomial box, path length restriction Kesten. Upper cost trial uses free time unaffected by oblique planarity. 
* Localization uses extension at time 1 in original coords, r+ηY ∈[−small,C] for bounded adapted r and |wY|≤cn. Far events union over polynomial pairs at each radial band plus exp slope n(Q/w)^2. Integrability across all pairs by nonnegative time and stated truncation. 
* Limiting pair U∞ with fixed M,λ (or δ,λ) gradient under time lag near unperturbed envelope uniformly tight. No distributional derivative convergence needed beyond tests at differentiability points with fixed parameter subsequences and independent uniform r. Simultaneous stationarity in law by integer translates. Pressure kN exact common translation phases only O(1/w'), endpoints cut tight using free lower in adapted coords. Terminal connection cases: if Q/w→0 cover endpoints in original cells by |η|→0, M→∞ then λ→0 at fixed τ. If Q/w→d_*>0 take full strip and free vertical edges at cost m_v |X| w+o(Q), δ/d_* error uniform for endpoints because φ≥.5|s|. 
* External input for Cor 1.1 actually pinned at 9e730be… FPP-Geodesics via web, git, and pdftotext lines 224-241. Full angular measure of normals implies dense set, no claim of full-measure radial directions by singular monotone map. Clean compile.
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:47:33</summary>

````text
<current_time_reminder>It is 2026-12-13 01:47:33 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:47:38 UTC

The first review found no gap in either endpoint regime. The remaining limitation is precise. The proof uses a lower bound of order \(v^2\) on the symmetric second difference at the chosen direction. Strict convexity by itself doesn’t give that rate. I’ll look for a probabilistic argument that controls how flat the shape can be.

*Tool call — 2026-12-13 01:47:40*

````text
exec
await eval(load("websearch"))("recentcurvature",["first passage percolation curvature limit shape exponent 1/3 fluctuations December 2026 first passage percolation planar Armstrong","site:github.com FPP-variance FPP shape curvature 1/3 2026","lattice FPP curvature quantitative lower bound shape Busemann strict Lipschitz first passage 2026 conjecture"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.2 seconds
Output:

Fluctuation bounds for rotationally invariant first-passage percolation (https://arxiv.org/abs/2610.42124)
[2612.02354] Geodesics and the limit shape in planar first-passage percolation | aiXiv (https://aixiv.online/abs/2612.02354)
First passage percolation and large deviations (https://n.ethz.ch/~bdembin/First_passage_percolation_class-3.pdf#page=30)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=73)
Publications · Ahmed Bou-Rabee (https://nitromannitol.github.io/publications.html)
First Passage Percolation (https://avilevy.org/fpp.pdf#page=4)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=33)
212 · Geodesics in planar first-passage percolation · Uruk (https://uruk.page/results/212/)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=31)
FIRST PASSAGE PERCOLATION: EXCEPTIONAL EVENTS AND (https://repository.gatech.edu/bitstreams/733a1048-dbdf-4bdc-aebf-d76121d5923c/download#page=32)
GitHub - nitromannitol/FPP-Geodesics: First-passage percolation on Z^2: geodesics and limit-shape regularity, with Lean formalization · GitHub (https://github.com/nitromannitol/FPP-Geodesics)
Limiting shape for first-passage percolation models on random geometric graphs (https://www.cambridge.org/core/journals/journal-of-applied-probability/article/abs/limiting-shape-for-firstpassage-perco
Geodesics, bigeodesics, and coalescence in first passage percolation in general dimension (https://arxiv.org/abs/2001.08736)
Strict Convexity of the Limit Shape in First-Passage Percolation (https://www.maths.tcd.ie/EMIS/journals/EJP-ECP/article/view/1089/0.html)
Shape curvatures and transversal fluctuations in the first passage percolation model (https://scixplorer.org/abs/2007math......1689Z/abstract)
Exponential First-Passage Limit Shapes Have No Corners or Flat Sides — Orply (https://orply.com/articles/perplexity/212-2-strict-convexity-and-differentiability-of-the-planar-exponential-first-passage
Fluctuation lower bounds in planar random growth models (https://arxiv.org/abs/1810.03656)
Differentiability at the edge of the percolation cone and related results in first-passage percolation (https://arxiv.org/abs/1105.4172)
Geodesic trees and exceptional directions in FPP on hyperbolic groups (https://www.sciencedirect.com/science/article/pii/S0001870826002525)
Strict convexity and differentiability of the planar exponential first-passage limit shape · oai-math-revised (https://mathcommunity.github.io/oai-math-revised/papers/Strict-convexity-and-differentiab
Differentiability and strict convexity of the limit shape in directed FPP (https://www.emergentmind.com/open-problems/limit-shape-differentiability-strict-convexity-directed-fpp)
Probability (https://www-math.umd.edu/gcal_rss.php?html=&seminar_key=PROB&year=2026)
Geodesics of FPP (Lecture 3) by Michael Damron - YouTube (https://w
… [140 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:47:42</summary>

````text
<current_time_reminder>It is 2026-12-13 01:47:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:47:45*

````text
exec
await eval(load('cc'))("ls -1; cat endpoint/checks/lower-ideas.md | tail -18")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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
Gap at final exponent: if consecutive records m≪N, then all s≤N/2 have q_*(s)/(s/N)^ρ ≤ o(N^1/3) using q≤Cs^1/3 and no records. Choose Q=o(N^1/3) still ≥N^ρ and dominating all these bounds. Then nearq holds for all s≤N/2 at centered t_N and any fixed Mθ by aperture. Cell estimates and BK upper bound q_*(N)≤C Q contradiction.

Actually no need early encounter. At near terminal p, forward portions stopping in depth <r/4 either short or controlled by tilted strip profile locally. Endpoints of displacements >cr all follow via V estimates. Backward flat cone holds with no terminal distance requirement. Thus can force strict B patch strictly before p even at terminal. p far from initial face forced by regularity since both starting points r→∞ apart and close witnesses via near optimal routes. Full BK on geodesics enough. Lattice vertical connectors from translated A near route at x=p1−2L and x=p1−L heights O(L^{1−η}) from center to patch at εL above. Their costs covered by prescribed path bounds (add tests) and fresh small weights. Strict B patch admits monotone path approximating t0, low by μ>m(1+|t0|). For any connector/detour point, location R below old path must be strict A by vertical ray and no directional overhang at p. A shift may have no local conflict otherwise. H_p large along switch adjacent edge use E_p(H_p+δ) tail erasure.

Unified local cone proof: for a route with fixed total tolerance, p regular at all radii ≥l, vertex z near p physically O(1). Initially n≥l or else all vertices O(l+n). Any nontrivial radius r≫l thus n≥c r. Indeed compare from start s to prescribed horizontal endpoint using upper fixed path C(n+|s−p|^.6+l^.6) and lower cost via z against tilted terminal using μ(e2)>|ζ2| to bound both |s−p| and |target−p| by C(n+l^.6), then intermediate too. For n≥l use strip shape at scale Cn for whole tilted comparison to endpoint slope t, gives μ−ζ≤C n^.85 on every segment with one end z. At least one side before/after z reaches radius n/2. Propagate cone on that side down via same proof as directions lemma. For other side at r<n/2 use triangle with opposite comparable displacement in t0 direction, excess o(r). Compactness, unique support and unique exposed ray at t0 imply other direction o(1) too. Uniform all z through adjacent p, all large l and α>0. For overhang conflict at path point p regular ≥√R, other vertex same longitudinal lower by R−2 violates cone (if n<l bound C(n+l^.6) suffices). 

00:11 Proposed complete matching lattice lower under W C gap, outward.tex/pdf v2, initial private audit checks/outward-check.md. Goal next AB isotropic matching lower under (S) using large fresh patch and multiscale. Need full own review later, no subagents. 

AB lower design Z_j, 00:11: dyadic spatial annulus radi
… [4018 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:47:45</summary>

````text
<current_time_reminder>It is 2026-12-13 01:47:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:48:08</summary>

**Developing curvature bounds**

**Analyzing speed response**

</details>

*Tool call — 2026-12-13 01:48:08*

````text
exec
await eval(load('ep'))("cat checks/routes.md | tail -14")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



## Time 23:26, candidate full pure scale in growth.tex complete and first self review

growth.tex/pdf v1 24p + checks/growth-v1.tex, SHA, inventory, growth-check.md. Own geometry/coupling/rate/iteration check no fatal gap located. Need edit white-noise phrase, add some margin details, change overbroad contrary assumption sections (prelim unconditional except unbounded records, see below), self review more, pdf layout, etc. FPP-variance clean. User already got draft link. Next goals lattice curvature upper, matching lower if possible. No agents.

Potential lower via outward shift inequality. Need integrate c expected *improvement* E U_far ≤ E U_near−c0 when r≲W; outward (moving lower source further down) shift opens gap at interface. In directed iid site model inserting unused row opens independent options without loss. In continuum density, conflicts assigned at interface. Need strict improvement in expectation, maybe arrange continuous outward split sweeping away fresh fastest routes. Another angle: occupancy bound J(T) may give lower by Cauchy with BKR paths near each other at collisions; need read.


Refine v2: remove dependence on contradiction throughout. Use fixed alternative (S): normalized density can make one fixed finite rectangle horizontal crossing between face centers at cost strictly below face distance, with density set M on unit boundary, positive probability. If (S) fails, q(s)≤C s^ρ via negative trial at records; no J needed. If (S) holds, fast ball lemma from fixed rectangle, lower polynomial at all lengths via covariance. Then J universal (property appearing in v1 under contradiction), record q bounded by C n^1/3 via nondegenerate flat variance lower with p, Cauchy. Upgrade. Additional sd≥c n^{1/6} for all under (S) using width C n^{2/3} high (fixed) probability after result. If no (S) implies T≥|x−y|−C uniformly by clipping to two face contacts, allowing offset repetition, deterministic. Could include dichotomy. 


Improvement available J(h)≤C h^C using k=ceil(A log h) with A fixed large chosen LAST after g, B2, K, P, Λ, δ, ν, to absorb net entropies C log h in fresh tests and annuli; rare probability e^{-c log² h} beats h^{6000C}. Current cubic recursion already fine for main result, decide. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:48:08</summary>

````text
<current_time_reminder>It is 2026-12-13 01:48:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:48:19*

````text
exec
await eval(load("websearch"))("landscape",["directed landscape uniqueness characterization independent increments variational Brownian Busemann classification nonintegrable last passage percolation KPZ universal 2026","2026 inverse directed landscape characterization KPZ fixed point noise stochastic flow metrizable limits planarity Brownian spatial"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

The Annals of Probability (https://www.imstat.org/publications/aop/aop_52_1/aop_52_1.pdf#page=4)
Acta Math., 229 (2022), 201–285 (https://www.intlpress.com/site/pub/files/_fulltext/journals/acta/2022/0229/0002/ACTA-2022-0229-0002-a001.pdf#page=5)
The Annals of Probability (https://www.imstat.org/publications/aop/aop_54_3/aop_54_3.pdf#page=12)
Characterization of the directed landscape from the KPZ fixed point (https://arxiv.org/abs/2412.13032)
The Annals of Applied Probability (https://www.imstat.org/publications/aap/aap_36_2/aap_36_2.pdf#page=23)
The directed landscape (https://arxiv.org/abs/1812.00309)
OWR-2025-26 (https://publications.mfo.de/bitstream/handle/mfo/4339/OWR_2025_26.pdf?isAllowed=y&sequence=1#page=23)
The directed landscape (https://pith.science/paper/1812.00309)
SCALING LIMIT OF THE (https://www.math.columbia.edu/~milind/papers/colored_ASEP_S6V_scaling_limit.pdf#page=12)
Scaling Limit of Multi-Type Invariant Measures via the Directed Landscape (https://academic.oup.com/imrn/article/2024/17/12382/7727191)
The directed landscape from Brownian motion (https://arxiv.org/abs/2405.00194)
Permutation invariance in last-passage percolation and the distribution of the Busemann process (https://link.springer.com/article/10.1007/s00440-026-01516-7)
The stationary horizon and semi-infinite geodesics in the directed landscape (https://arxiv.org/abs/2203.13242)
Proceedings of the International Congress of Mathematicians 2026 - Volume 2: Plenary Lectures | The KPZ Fixed Point (https://epubs.siam.org/doi/10.1137/25M1805643)
Non-existence of three non-coalescing infinite geodesics with the same direction in the directed landscape (https://link.springer.com/article/10.1007/s00440-025-01451-z)
The directed landscape in half-space (https://arxiv.science/abs/2604.10020)
Bálint Virág - Papers (https://www.math.utoronto.ca/balint/papers.html)
The directed landscape from Brownian motion (https://www.researchgate.net/publication/404958552_The_directed_landscape_from_Brownian_motion)
Universality of the geodesic tree in last passage percolation (https://ouci.dntb.gov.ua/en/works/lxYgbMV9/)
Scaling Limit of Multi-Type Invariant Measures via the Directed Landscape (https://academic.oup.com/imrn/article/2024/17/12382/7727191?searchresult=1)
The directed landscape (https://www.researchgate.net/publication/329387649_The_directed_landscape)
Duncan Dauvergne | arXiv Science (https://arxiv.science/authors/Duncan%20Dauvergne)
SPMES: From the KPZ Fixed Point to the Directed Landscape - Lingfu Zhang - YouTube (https://www.youtube.com/watch?v=Rrs5ke4sPlk)
Busemann Functions in Random Growth and Polymer Models  by  Timo Seppäläinen - YouTube (https://www.youtube.com/watch?v=rf4WdfLGY20)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:48:21</summary>

````text
<current_time_reminder>It is 2026-12-13 01:48:21 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:48:43</summary>

**Deriving crossing estimates**

**Analyzing finite-segment tilts**

</details>

*Tool call — 2026-12-13 01:48:45*

````text
exec
await eval(load('ep'))("grep -nE 'strict convex|link density|per unit|two families|road directions|density of|wall|angular separation' checks/references/geodesics.txt | tail -38")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

5382:   Form one integer walk by expanding each piece outside I0 ∪ R into its qi positive unit wall steps
5416:      B-wall. When both incident pieces belong to G, their rows agree by the argument for closed
5417:      time intervals above, and they use the same selected wall occurrence, so they request the same
5550:In these coordinates wall j tracks ξ1 = j. We take s < 1/10. The changes to and from (v, w)
5553:9.1. The path used for comparison. For each wall index j, we compare the forward portion
5554:of the longitudinal road between its intersections with walls j and j + 1 with two paths through
5559:   Fix a deterministic wall phase ϕ ∈ Φ, with Φ the finite set of wall phases of Section 5. Write
5563:verse walls Wj with origins jA + ϕB. Preparation and the local gauges are those of Sections 3.2
5576:   At cj , cj+1 use the labels of their respective walls. Let L− , L+ be the two unnormalized corrected
5580:The definition (8.2) telescopes against the two physical wall trips. The remaining corrected signed
5586:to j + 1 + s/(20d) up to rounding. On a wall, |ξ2 | is at most 9s/16 + s/50 + 10r + O(1/n). For
5589:The all-pairs drawdown bound on the crossing and the narrow abscissa windows on the two walls
5597:two switches to wall labels use Lemma 4.3. For the negative part also use (8.3) and (9.1) on both
5611:above sξ1 . Thus the strip misses the prepared G strip, both transverse wall strips and the upper
5614:and L+ are fixed. Expanding the lower candidate’s price gives the two actual forward wall costs
5675:paths along the walls.
5714:l = t + 1, k = u′ − 1, p = k − l, so p is the number of columns between the inner walls. In column
5722:transverse walls use fresh private arrays, with the prescribed phase ϕ as in Section 5. In this
5732:    Let bl , bk be the local vertices where G meets the alternative’s walls at l, k. From ct go forward on
5733:G to bl . Travel on wall l to the minimizing crossing at yl . Take the successive minimizing crossings
5734:in (9.5), joining each exit to the next entry along their common wall. After the last crossing take
5735:wall k to bk , then G to cu′ . Use the prescribed occurrence on each of these roads.
5737:The gaps of one nominal unit on G exceed 12r. At an intermediate wall the row rises by s/4. The
5739:attachments are in the required order. The nominal gap at the first wall is s/4. At the last wall
5745:On an intermediate wall, |ξ1 − j| ≤ 2r + O(1/n). The nominal heights of the forward interval lie
5747:By (9.6) all these bonds are physical. The end walls stay in the two retained end windows. The
5749:wall occurrences and zero weights.
5755:        and the vertical gray lines are walls l and k. The solid path rises by a quarter of the
5756:        rise of G in each column and follows wall k to G.
5767:To prove this formula, add the signed costs in (8.2). At an intermediate wall the remaining term is
5769:the walls are the corrected intervals from bl to the
… [764 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:48:45</summary>

````text
<current_time_reminder>It is 2026-12-13 01:48:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:48:56</summary>

**Exploring endpoint inequality**

**Comparing shifted path costs**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:49:10</summary>

**Checking curvature bounds**

</details>

*Tool call — 2026-12-13 01:49:11*

````text
exec
await eval(load('ep'))("sed -n '3700,3765p' checks/references/geodesics.txt | head -52")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

at w give −rσv (h) = µ(h), where rσv is the support at σv. Thus −h belongs to the singleton contact
at σv, impossible by transversality. This proves (6.2) for each marked line before another row site
is chosen.
    On a row xi = o0 + iτ , mark the sites whose selected forward direction lies in the interior of
J, and mark no sites off the invariant full event. For each direction occurring on the row, retain
its last marked site. This site exists by the same four-line and positive-half-row argument, now
applied pathwise to each occurring direction. The retained set is stationary because the test at i
only compares its direction vi with every later marked direction. Every direction originally present
occurs exactly once in the retained set.
    Subdivide J into nested dyadic cells, assigning division points consistently to one side. For
each deterministic cell, the retained sites in it form a stationary set on the row, so by the last-site
argument above this set is almost surely empty or unbounded above. Count the cells. At depth
d, let j = jd (i) > i be the next retained site in the cell of a retained i, and write qi = q(xi ). As
d grows, jd (i) → ∞, because every finite set of later retained sites has directions different from vi
and the mesh tends to zero.
    The two orientations of (6.1) give
                                                      X
(6.3)                       dqi (xj ) + dqj (xi ) =       (Bqjσ − Bqiσ )(xi , xj ) .
                                                      σ=±
Let Xd (i) be the sum of the absolute differences on the right over the individual links between i
and j, for both signs, and zero off the retained sites. Additivity and nonnegativity of both excesses
give Xd (i) ≥ dqi (xj ).
   We bound the mean of Xd (0) independently of d. Each spatial link is charged by at most one pair
per cell. For a given sign, the two ends of that pair lie in the signed angular cell. Different signed
cells are disjoint in angular order since J ∩ (−J) = ∅. These charges are nonclosing differences
in disjoint blocks of one cyclic list, as in the proof of (5.1). By Part II, Lemma 4.1, their sum on
the link is at most 4T (xt , xt+1 ). Moving these nonnegative charges to their starting sites gives, by
stationarity and Tonelli’s theorem,
                                      EXd (0) ≤ 4ET (0, τ ) < ∞ .
   At a retained site i, we have Xd (i) ≥ dqi (xjd (i) ) → ∞ by (6.2). By Fatou’s lemma and the
uniform mean bound, every prescribed site is retained with probability zero. Count the sites,
arcs and translated rows. Every nonempty set of original marks would have retained a site of an
occurring direction. Thus every occupied vertex is excluded on one event of the original physical
law. This proves Theorem 1.1.
74                            SCOTT ARMSTRONG AND AHMED BOU-RABEE


                    Part V. Strict convexity of the limit shape


                                     1. Statement and i
… [883 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:49:11</summary>

````text
<current_time_reminder>It is 2026-12-13 01:49:11 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:49:14 UTC

I’m checking whether the contact estimate can control the response to a change in tilt. A uniform bound on how quickly the preferred direction changes with the tilt would give the missing quadratic estimate. The current spatial increment bound controls changes of the starting point, so that inference needs a separate argument.

*Tool call — 2026-12-13 01:49:29*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`2026-12-13 01:49. Target all directions uniform susceptibility of dual h(p)=inf_t g(t)−pt, −h''≤C (shape quadratic lower). Key insight: in planar FPP Busemann gradients B^p, finite-thickness analog from stationary propagation, use determinant identity for stationary cocycles/compensated compactness.
 E det(grad(B^q−B^p),grad(B^r−B^q)) = det(ζ_q−ζ_p,ζ_r−ζ_q) = (q−p)(r−q)(t_{q,r}−t_{p,q}), ζ_p=(h(p),p), t=−h'.
Equivalent expected weighted incidence of 3 independent competition paths/tilts at one plaquette via monotone order. Need O(Δ³) for q−p=r−q=Δ to prove upper scale. First moments O(Δ) (nonnegative increment along transverse in strip/half-plane). Independent two gives O(Δ²), need 3-arm Vandermonde repulsion. Explore via BK/BKR, gluing and FKG or synchronous coupling of stationary gradients. Alternative finite strips Burgers evolution shock coalescence. 
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:49:29</summary>

````text
<current_time_reminder>It is 2026-12-13 01:49:29 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:49:51</summary>

**Linking determinant to flows**

**Examining mixed Busemann fields**

</details>

*Tool call — 2026-12-13 01:49:54*

````text
exec
await eval(load('ep'))("grep -nEi 'determinant|oriented area|area formula|signed area|telescope(s| )' checks/references/geodesics.txt | head -22")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

800:give Dµ(u) = Fu and continuity of the derivative. For e(θ) = (cos θ, sin θ) the determinant of
2654:with determinant −∆, this also gives the converse, since three distinct ends are in one of the two
4198:corrected cost is Qn (γ) − ψ(y) + ψ(x). The gauge corrections telescope whenever successive pieces
5580:The definition (8.2) telescopes against the two physical wall trips. The remaining corrected signed

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:49:54</summary>

````text
<current_time_reminder>It is 2026-12-13 01:49:54 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:50:09</summary>

**Checking three-route factorization**

</details>

*Tool call — 2026-12-13 01:50:15*

````text
exec
await eval(load('epfile'))("checks/shape.md",String.raw`Finite strips [0,N] adjacent ordered starts 0,1,2, terminal tilt p<q<r. Define F^p(i)=min_j d(i,j)−p j, spatial slopes D^p_i=F^p(i)−F^p(i+1), increasing in p by Monge, E D^p_i=p. A_i=D^q_i−D^p_i, B_i=D^r_i−D^q_i ≥0 mean Δ. E A_0 B_1 = ∫P(first wins at p, second at q, third at r for starts 0,1,2 with lags α,β on adjacent pairs) dαdβ. Thus three disjoint geodesic arms to terminal, two competition interfaces survive. Determinant estimate may be equivalent to E A_0 B_1 ≤C Δ³. Need three-arm repulsion. One approach condition middle geodesic form wall, disjoint events in independent sectors, all three arms force pair tests AB,BC,AC. Dynamic directed FPP d_i(t) spatial profiles update by local truncation, discrepancy masses a,b evolve as prioritized conservation shifts. Flux difference equals same-cell crossings, need O(Δ³) local co-occurrence.
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:50:15</summary>

````text
<current_time_reminder>It is 2026-12-13 01:50:15 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:50:19 UTC

I’ve reduced the tilt question to a more concrete probability estimate. Two neighboring tilt intervals each give a nonnegative difference with known mean. To get quadratic curvature, I need a stronger bound on how often both differences occur together near one point. Planarity turns that into a question about three competing paths.

<details><summary>Reasoning summary — 2026-12-13 01:50:35</summary>

**Checking deterministic row correlations**

**Checking random flux variance**

</details>

*Tool call — 2026-12-13 01:50:44*

````text
exec
await eval(load('epfile'))("checks/shape.md",String.raw`Correlations C_AB(r)=E A_0 B_r. Block length R~Δ^{-2} gives ∑_{r≤R} C(r)≤C by variance and mean, average O(Δ²). Conservation of two discrepancy fields means skew product E A(0) J^B(r)−J^A(0) B(r) = Δ²(v_B−v_A) for all r. Summing C gives only O(1) velocity. Need extra Δ via local repulsion/variation. H(i,j,k)= E(∑A_i..j)(∑B_j..k) weighted triple competition area. Compare via changing gaps using spatial shift coupling acting on middle labels or outer labels. Goal H(0,1,2) ≤ C Δ³: natural growth H(0,R,2R) ~ R²Δ² by R=Δ^-2, so amplification H(R)≳R^{5/2} (not R³!) needed for flux alias. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:50:44</summary>

````text
<current_time_reminder>It is 2026-12-13 01:50:44 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:51:00</summary>

**Checking mixed cubic moments**

**Setting up determinant identity**

</details>

*Tool call — 2026-12-13 01:51:05*

````text
exec
await eval(load('ep'))("sed -n '3760,3805p' checks/references/geodesics.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

     • All comparisons of paths in one environment use ordinary distances in that environment.
     • At each integer scale, both road directions use the same deterministic multiple of this form.
       The stationary potential at that scale (Section 3.1) is defined on the physical edge space. Its
       values enter estimates, and its expectations give deterministic constants in the local prices.
     • Additional independent coordinates implement the local path rules. Every portion used in the
       output walk is priced in the original physical weights.
     • Inside each auxiliary product completion, comparisons use its edge weights, its passage metric,
       and the law of that completion.
   We use the rooted square-lattice shape theorem of Auffinger, Damron, and Hanson [2017, Theo-
rem 2.16]: if ν({0}) < pc and the minimum of four independent weights has finite second moment,
then there is a deterministic positive norm µ for which T (0, z) = µ(z) + o(|z|1 ) almost surely, uni-
formly as |z|1 → ∞. We use the bond threshold pc (Z2 ) = 1/2 from Grimmett [1999, Theorem 11.11].
We also use product integration and conditional expectation, elementary moment inequalities and
convergence theorems, finite-dimensional separation and Carathéodory’s theorem, and planar sep-
aration for crossings of a rectangle. Sections 4–9 prove the estimates for the two path rules and
their successive dilations.
   The raw mean m1 = Eτ is finite, so the minimum of four copies is integrable. Moreover ν({0}) <
1/2, and the tail of the minimum of four copies is at most (Eτ p )4 t−4p . Both shape hypotheses
therefore hold.
   For a lattice displacement of ℓ1 -length R, a coordinate path gives ∥T (0, z)∥p ≤ R∥τ ∥p . Hence, by
uniform integrability, the rooted norm limit along the coordinatewise floors in the theorem passes
to expectations. In particular, g(kz)/k → µ(z). Subadditivity gives µ(z) ≤ g(z) ≤ m1 |z|1 . On the
intersection of countably many events of probability one, all rooted shape statements also hold at
every lattice translate.
                                  GEODESICS AND THE LIMIT SHAPE                                     75


1.1. Proof overview. We follow the road construction of OpenAI [2026a, Definition 9.1], the local
gauges in Section 10 of that paper, and the signed links in Section 14.1. We prove the estimates
for our weight laws.
   Fix a supporting form h of the deterministic norm ball at a flat face. It agrees with µ on the
cone of the face. We compare local paths tracking two rational directions in this cone. At scale n,
we subtract the linear form (1 − 1/(2n2 ))h to measure a path’s excess. Replacing h by this form
costs O(1/n) per macroscopic unit, also on the long comparison path. The lower deviation estimate
for ordinary distances makes the supremum in (3.1) integrable. Stationarity then gives an exact
mean identity at every translated cut (Lemma 3.1).
   To price a wall cut, condition th
… [860 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:51:05</summary>

````text
<current_time_reminder>It is 2026-12-13 01:51:05 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:51:22</summary>

**Exploring uniform curvature bounds**

**Analyzing tube confinement costs**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:51:31</summary>

**Estimating variance via concentration**

</details>

*Tool call — 2026-12-13 01:51:38*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`NEW COLLISION ROUTE to bypass curvature. Need universal upper Var≤ C n /√w at effective width w by conditional collisions across cuts + spatial increment variance or tube saturation Var≤Cw. At n^{1/3} ≪Q, choose width r≪Q² large, show conditional overlap ≤C/√r per time. Past profile F(y) + independent future copies G(y),H(y) ⇒ minima Y1,Y2. Given F, two copies. For stationary BROWN spatial increments F,G,H, simultaneous minimizers within unit have probability w × w^{-3/4} × w^{-3/4} via planar correlated Brownian survival cone angle 2π/3 on both sides. Need universal 3-profile combinatorics, contact shift, determinant or stationarity. Equivalent desired E entropy dissipation rate ≤ C/√r for two independent homogeneous stationary tilt inputs evolved in same rows? 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:51:38</summary>

````text
<current_time_reminder>It is 2026-12-13 01:51:38 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:51:42 UTC

I’m pursuing a second route through the collision estimate you asked about earlier. The target is to bound the overlap of two paths that share the past and have independent futures. A bound of order \(w^{-1/2}\) across a transverse window of width \(w\) would give a way to control fluctuations even when the shape is unusually flat.

<details><summary>Reasoning summary — 2026-12-13 01:52:03</summary>

**Deriving collision via profiles**

**Assessing self-repulsion mechanisms**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:52:16</summary>

**Comparing shifted field copies**

**Testing cubic max-min coupling**

</details>

*Tool call — 2026-12-13 01:52:24*

````text
exec
await eval(load('epfile'))('checks/shape.md',String.raw`Operator interpretation: for independent iid stationary profiles F,G,H define kernel A_i(f,g)=1_{f(y)+g(y) minimum at i} symmetric (choose deterministic/random translation invariant rule). P(Y_FG=Y_FH=i)=⟨1,A_i² 1⟩. E A_i≈1/r. If PSD, bound by ||A||HS E A_i = r^-3/2 as desired, but Heaviside threshold indefinite. Star-like graph distinct from positive triangle; need prevent spectral cancellations by exploiting stationary law and FPP structure. May instead use signed covariance with positive combination via Dijkstra shift coupling or Brownian shock. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:52:24</summary>

````text
<current_time_reminder>It is 2026-12-13 01:52:24 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:52:45</summary>

**Computing covariance bounds**

**Comparing coupled stationary copies**

</details>

*Tool call — 2026-12-13 01:52:47*

````text
exec
await eval(load('ep'))("grep -nE 'Last|collision|identity|square|two arms' overlap.tex | head -14")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

9:\hypersetup{pdftitle={Conditional collisions in a planar scalar metric}}
14:\fancyhead[L]{\small Conditional collisions in a planar scalar metric}
58:\title{Conditional collisions at the fluctuation scale\\in planar isotropic first-passage percolation}
65:\noindent When the future slabs of a minimizing chain are resampled, how often does the chain stay in the same transverse cell at the last shared step? We propose a two-sided estimate of order~$K^{-1/3}$, averaged over the~$K$ possible steps. We use both fluctuation estimates from the companion drafts~\cite{up,down}. The new part here is a comparison between conditional probabilities of visits and martingale variances. It deals with visits in exceptional environments under the \emph{squares} of the conditional weights, which is needed to avoid logarithmic losses.
104:Both~$P^\pm$ lie between one and~$V$. We will bound~$V$ by a constant times \emph{either}~$P^\pm$. Further, in this squared norm we can weight a visit by a local travel cost and still get a bound by~$C\sqrt V$. With that estimate in hand, resampling one cell gives~$\Var Y\le C V$ by conditional Efron--Stein. Conversely we test each martingale increment against a weighted count of cheap crossings of the middle third of its step. The weights are the conditional exit probabilities for the preceding step. The resulting inequality gives~$P^+\le C(1+\Var Y)$.
207:For~\eqref{poly}, outside a limiting upper probability~$C e^{-cu}$ both step endpoints have absolute value~$\le C u N^{2/3}$. For every possible unit cell pair there, bound the tube radius by~$u$ using Lemma~\ref{cells}. This restricts~$|j|$ for hits to~$C u N^{2/3}$. On these windows bound every cost error in~\eqref{L} by~$u$ as well, including all the resampled costs, using their marginal laws. The total limiting upper probability discarded is~$C(uN)^C e^{-cu}$. The square in~\eqref{poly} is otherwise at most~$C_q(u N)^{C_q}$. Sum over dyadic~$u$ using~\eqref{ui}, first truncating the random variable and then removing the truncation.
329:\section{Comparison under the conditional squares}
332:Fix~$q$ and choose~$A$ in Lemma~\ref{local} sufficiently large in terms of~$q$ and the exponent in~\eqref{poly}. On~$\nonepass_{ij}$, by conditional Jensen the contribution to the squared norm for this part alone is at most
435:\bibitem{earlier} \emph{Power decay of collisions after resampling the future in planar isotropic first-passage percolation}, earlier research note. It treats the same collisions with an unspecified power.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:52:47</summary>

````text
<current_time_reminder>It is 2026-12-13 01:52:47 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:53:06</summary>

**Exploring a 3-copy split**

</details>

*Tool call — 2026-12-13 01:53:10*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`Star collision analogue: at split i consider independent stationary profiles F past and G,H future. Simultaneous minima yield near-arrival competition contact directly at initial locations of future minima, for lag c=m_FG−m_FH. Dijkstra shift can move one color spatially in common past but order unknown (G-H Brownian). Alternatives via periodic cylinder moment identities, profile invariance, distinguishing future independent halves.
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:53:10</summary>

````text
<current_time_reminder>It is 2026-12-13 01:53:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:53:24</summary>

**Exploring geodesic overlap bounds**

</details>

#### Astra — 2026-12-13 01:53:26 UTC

The collision route has a dependence issue. Both minimizers see the same past, so multiplying two single-path probabilities would underestimate the chance of a match. I’m keeping that step open and checking whether the new contact estimate can also weaken the hypotheses for the matching lower bound.

*Tool call — 2026-12-13 01:53:27*

````text
exec
await eval(load('ep'))("cat checks/outward-check.md; grep -nE '^\\\\(section|subsection|paragraph|begin\\{(thm|lemma|prop|cor)\\})' outward.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Outward draft own review v1, 2026-12-13

No independent review or external distribution. First review of the proposed proof, small clarity edits for v2. Relies on lattice.tex exclusively (plus BK/FKG, Efron-Stein).

* Geometry at any near-optimal point p: comparison with horizontal strip route and coercivity controls physical radius of endpoints and whole curve even near terminal. Comparison with rounded tilted terminal gives all segments with an endpoint near p angular control at radius n. On longer side of route propagate to all radii by dyadic triangles as in lattice.tex; on shorter side use triangle with comparable known slope and exposed differentiable direction. Uniform as lower test radius→∞. O(1) neighbor w near p acceptable. 
* Planarity of rays: two left sources ordered i<j; A path from lower to right boundary disjoint from B prefix ⇒ vertical ray down from endpoint of B must intersect A. Rectangle boundary endpoints alternate, extend to exterior if needed. Similar above. Correct for walks; ray at face still valid. 
* Outward shift R: Dijkstra labels every strict winner edge exactly on path. Loss only at conflict with opposite shifted edge; opposite prefix forces point of P at same x ±1 at least R−1 away. Cannot occur if regular above √R. Integrated L_R ≤stretched exp even allowing O(R) possible slack via erasing up to R² in presence of union of failures, then use weighted H dyadic bounds. Works for chosen alternative P_* with at most two uses per vertex, total adjusted cost ≤U+2. 
* Switch at c∈(Δ+1,Δ+2) occurs if P,Q meet and B source initially strict. Q changes from B to A because A−B nonincreasing there. Prefix to successor w on A plus remaining Q strictly A, cost ≤U+2. Contact at predecessor p with allowance O(2+edge weight). Large weights/failed regularity have vanishing integrated probability via erasure as S→∞, before R choice. Near p, overlong backward returns from either side excluded by cones, p far from initial face since r→∞. B band above the two paths remains strict B by cost ordering and ray topology. Translated band down R lies inside A, all inner edges have fresh destinations since neither old translated preimage nor destination claims these locations in coupling. Outer vertical connectors copied or fresh; prescribed path controls and conditional open path near τ_* give fixed success probability p_S. Shape gap μ>m∥·∥1 beats costs. Choose R large after S. 
* Flat nondegenerate somewhere via tilted pressure and Legendre as in lattice.tex, same step arguments valid if q near slopes known up to n/2 with exponent ρ. BK full geodesics gives positive meeting probability from continuity and nonconstant law. Sum outward gain ⇒ Q²≥cW. 
* Seed lower: edge covariance summed over strict high-edge count in middle tube by strict comparison ⇒ sd ≥n^1/6. Bootstrap angular aperture by increasing β, records use ρ just below previous β. Record property on s≤n/2 contains all needed t' since 
… [3491 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:53:27</summary>

````text
<current_time_reminder>It is 2026-12-13 01:53:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:53:30*

````text
exec
let s=await eval(load("readEP"))("outward.tex")
store("outtex",s)
text(s.split("\n").slice(60,234).join("\n"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Setting and statement}

As in~\cite{up}, give the unoriented edges of~$\Z^2$ independent nonnegative weights of common law~$\nu$ with~$\nu(\{0\})<p_c(\Z^2)$ and~$\int e^{b x}\,\diff\nu(x)<\infty$ for some~$b>0$. Write~$T$ for passage time, $\mu$ for the time constant, $\Tmin=\inf\operatorname{supp}\nu$ and~$g(t)=\mu(1,t)$. Assume that~$|t_0|\le1$ and
\begin{equation}\label{ass}
 \begin{split}
 g(t_0+u)&=g(t_0)+b_0 u+a u^2+O(|u|^{p_0})\quad(u\to0),\\
 g(t_0)&>\Tmin(1+|t_0|),\qquad a>0,\quad p_0=2+\delta,\quad 0<\delta\le1.
 \end{split}
\end{equation}
The first condition follows from (Curv) in~\cite{AB}. The second excludes the directions where the shape cost equals the least possible path cost per unit distance. Neither condition will be derived here.

\begin{thm}\label{main}
Under these assumptions, for every fixed~$L<\infty$ there are~$c_1,C>0$ such that
\begin{equation}\label{two}
 c_1 n^{2/3}\le\Var T(0,(n,y))\le C n^{2/3}
 \quad\text{for all sufficiently large $n$ and } |y-nt_0|\le L n^{2/3}.
\end{equation}
\end{thm}

The upper bound follows from~\cite[Theorem~A]{up}. We give an outline of the lower bound. We compare flat costs for two sources on the initial face of a strip. When the old geodesics meet, a small range of starting times makes one of the geodesics switch from one preferred source to the other. We move one part of the environment away from the other and fill the gap independently. At a switch the new weights in the gap can produce a saving. Far from switches we need to control the expense of this movement. Planarity implies an expense can occur only where a near-minimizer has two points at nearly the same longitudinal coordinate and separated by about the amount of the movement. Taking a sufficiently large, fixed movement makes this error small in comparison with the saving.

At suitable lengths write~$Q$ for the size of the cost errors and~$W=\sqrt{nQ}$. The disjoint occurrence inequality gives a positive chance of a meeting for source separations of order~$W$ when the normalized flat costs have a nonconstant limit law. Summing the gains forces~$Q^2\ge c_1 W$, as in the spatial covariance argument for directed Gaussian actions. We apply this on successively wider windows of slopes. It gives nonconstant limiting costs \emph{somewhere} at the natural scales~$n^{1/3},n^{2/3}$.

We then show that if the point cost were deterministic in the limit at even one specified displacement, the entire limiting family of point costs would be deterministic. In suitable coordinates all costs would be nonnegative and waiting at fixed position would be free. We could then compose across spatial intervals in place of time intervals. To bound the variance we then resample one spatial interval at a time.

\subsection{Notation from the upper bound}

We recall the portion of~\cite{up} used in the proof. In~$[0,n]\times\R$ omit the vertical edges on the faces, write~$d$ for the strip distance, and
… [17374 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:53:30</summary>

````text
<current_time_reminder>It is 2026-12-13 01:53:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:53:38*

````text
exec
text(load("outtex").split("\n").slice(234,359).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


We use the following notation for the scales. For integer~$s\ge1$, slope~$t$ and~$\zeta\in\partial\mu(1,t)$ define, as in~\cite[Section~8]{up},
\begin{equation}\label{q}
 q(s,t,\zeta)=\ps{\max\left(
  |T(0,(s,[st]))-\mu(s,[st])|,
  \sup_{z\in\Z}\{\zeta\cdot(s,z)-T(0,(s,z))\}_+\right)} .
\end{equation}
Write~$[x]$ for a fixed nearest integer rounding and~$\ps X=\inf\{b>0:\E\exp(|X|/b)\le2\}$. In particular the upper bound in the companion draft is
\begin{equation}\label{known}
 q(s,t,\zeta)\le C\big(s^{1/3}+s|t-t_0|^{p_0}\big)
\end{equation}
for~$t$ close to~$t_0$.

\subsection{Consequences of estimates at shorter lengths}

We state exactly which scale estimates we use from~\cite{up}, including how to apply the proofs there when the estimates are assumed only below half the reference length. Suppose along~$n\to\infty$ we have~$n^\rho\le Q\le C n^{1/3}$ for a fixed~$0<\rho\le1/3$, and set~$W=\sqrt{nQ}$, $\theta=W/n$. Assume
\begin{align}
 &n |t-t_0|^{p_0}=o(Q),\label{smallrem}\\
 &q(s,t',\zeta')\le C(s/n)^\rho Q,\quad
 1\le s\le n/2,\quad |t'-t|\le M\theta,\quad \zeta'\in\partial\mu(1,t') ,
 \label{recordbound}
\end{align}
where for every fixed~$M$ the constant is the same and~$n$ is sufficiently large depending on~$M$. Let~$\zeta_v$ be any supporting plane at~$(1,t+v\theta)$, and~$\zeta=\zeta_0$. Consider the free field
\begin{equation}\label{field}
 D^n(x,y)=Q^{-1}\big(T((0,[xW]),(n,[nt]+[yW]))
                 -\zeta\cdot(n,[nt]+[yW]-[xW])\big)
\end{equation}
with continuous interpolation from the spatial grid.

\begin{lemma}\label{compact}
Under~\eqref{smallrem}--\eqref{recordbound}, the following hold.
\begin{enumerate}
\item The fields~$D^n$ are tight locally uniformly. The normalized maximum in~\eqref{q} at~$(n,t,\zeta)$, with denominator~$Q$, has bounded exponential moments of every fixed order. Thus~$q(n,t,\zeta)\le C Q$.
\item On a subsequence giving a limiting continuous field~$D_{0,1}$, the strip flat costs with tilt~$\zeta_v$ from~$(0,[xW])$, divided by~$Q$, converge jointly with the field, locally uniformly in~$x$ after interpolation, to
\begin{equation}\label{flat}
 f_v(x)=\min_y\big(D_{0,1}(x,y)-2a v(y-x)+a v^2\big)
\end{equation}
for each fixed~$v$. The same holds for free flat costs. The normalized strip costs at zero have bounded second moments.
\item If~$q(n,t,\zeta)\ge c_1 Q$ along this subsequence, some rational~$v$ gives a nonconstant random variable~$f_v(0)$.
\end{enumerate}
\end{lemma}

\begin{proof}
These are the arguments of~\cite[Sections~8--9]{up}. We detail the dependence on the assumptions. For fixed~$M$ the expansion errors~$n|t'-t_0|^{p_0}$ are~$o(Q)$ by~\eqref{smallrem} and~$n\theta^{p_0}/Q=\theta^\delta$. The support expansions in~\cite[(8.11)--(8.12)]{up} apply. At a length~$s$ with fixed positive ratio to~$n$, use
\begin{equation}\label{short}
 Q_s=(s/n)^\rho Q,\qquad W_s=\sqrt{s Q_s}.
\end{equation}
In the proof of the connection estimate~\cite[Lemma~8.1]{up}, su
… [8848 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:53:38</summary>

````text
<current_time_reminder>It is 2026-12-13 01:53:38 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 01:53:57</summary>

**Defining implicit amplitude Q**

**Bounding the Q(n) envelope**

</details>

*Tool call — 2026-12-13 01:54:18*

````text
exec
await eval(load('epfile'))("checks/lower-ideas.md",String.raw`
BREAKTHROUGH remove O(|v|^{2+δ}) remainder completely for matching at any strict positive second derivative (Peano o(u²)), W + gap. Cone/local contact via aperture (G) gamma1 and vBK, sharpen angular propagation if needed since e(r)≤(1+ε)e(2r)+C r^−.075, (1+ε)<2^η. Uniform q(s,t,ζ) ψ1 point + flat deficit via upper support/aperture and BK earlier at central, plus simple extension q≤C s^1/3+ε sD² near t0 needed for Q_K growth. Instead define q point-only! use short-length record Q_K(s)=sup_{t: q(s,t)≥s D²/K²} q(s,t) over fixed slope neighborhood. Then q(s,t')≤max(Q_K(s),sD'²/K²). If n record Q=Q_K(n) wrt s^ρ, D≤K √(Q/n), for slopes t' within M θ of t=record slope (θ=√(Q/n)), sD'²/K²≤(s/n)Q(1+M/K)^2. Thus recordbound uniformly for each M as K→∞ and C=4. Need q flat or point-only. Upper point q≤C s^1/3(1+s^1/3 D)^.6 ⇒ Q_K≤C K^{6/7}s^{1/3}. If for each fixed K no c_K lower at all large records, take K→∞ diagonal with n huge such that o(D²) error K² is o(1), Q=o(n^1/3), Q≥n^ρ via seed and running maxima. Then forced proposition contradiction. Thus fixed K works. Bounded ratios via Q_s envelope before gap o(n^1/3) plus D≤K√(Q_n/n)=O_K(n^-1/3), long gap endpoint q≥c n^{1/3}. At n/2 q(s,t') may be non-small far D. Can use Q_{K'} with K' fixed larger to bound arbitrary bounded slope windows under hypothetical deterministic subsequence at all ratios, or directly full field limit contradiction: if any point deterministic along subsequence → all natural window/duration costs deterministic via rigidity, q_K(s)=o(s^1/3) uniformly at s∼n; want record subscale with Q=o(n^1/3) despite gaps. Choose K→∞ slow and H=max_{s≤n} q_K(s)(n/s)^ρ=o(n^1/3) by seed and all smaller ratios e.g. s≤ηn via s^1/3 upper. H witness at s'≪n, Q(s') natural (past remote). Need find scale λ entering new near-record between deterministic and natural. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:54:18</summary>

````text
<current_time_reminder>It is 2026-12-13 01:54:18 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:54:32 UTC

I found a way to remove the extra power in the Taylor remainder for the lower bound. The slope window can be chosen from the size of the observed fluctuations. That lets the argument use an \(o(v^2)\) remainder at a point with positive second derivative. I’m now checking that this yields a lower bound at every large distance, including between the selected scales.

<details><summary>Reasoning summary — 2026-12-13 01:54:47</summary>

**Establishing the q estimate**

**Upgrading large-tail control**

</details>

<details><summary>Reasoning summary — 2026-12-13 01:54:55</summary>

**Choosing terminal-face cells**

</details>

*Tool call — 2026-12-13 01:55:06*

````text
exec
await eval(load('epfile'))("checks/lower-ideas.md",String.raw`RESOLVED. Q_K includes q flat. Get q(s,t,ζ) ≤ C_ε s^{1/3}+ε sD² for all ε with D in small fixed ε-dependent neighborhood via aperture (W G S) Theorem A Young: s^{8/15}D^.6 v^.7 ≤η sD²+Cη s^1/3 v. For flat negative deficit extend terminal cells of width λ s^2/3 at time s by step s/4 along t; shifted anchors; Peano supplies ζ lower c(v−t)²−ηD² and upper C(v−t)²+ηD² near t0. Connect to anchor via dyadic pieces densities slope t+O(s^-1/3), errors Cη s^1/3 v+ηsD² uniform in cell (sum dyadic), deterministic O(s^1/3)+ηsD². Direct to anchor lower c m² s^1/3 absorbs net log m factors. Far endpoints rough basic lower. Therefore Q_K≤C_K s^1/3 for D≤r_K. For s≤n, |t'−t|≤Mθ covered fixed r_K for n sufficiently large. 
Gap removed by rigidity! First establish forced via K→∞ diagonal unbounded records Q=o(n^1/3) using q≤max. Some fixed K gives q_K(n)≥c_K n^1/3 at all large records. If consecutive records m≪n, at duration n/2 all central t0 q≤B_n=o(n^1/3) since q_K includes central. Natural limit along n deterministic point at time 1/2, by rigidity deterministic everywhere, contradict q_K(n) witness t in compact n^{-1/3} slope on full duration1. Same gives all large lower. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:55:06</summary>

````text
<current_time_reminder>It is 2026-12-13 01:55:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:55:10*

````text
exec
let s=await eval(load('readEP'))("lattice.tex")
store("lattex",s)
text(s.split("\n").slice(527,721).filter(l=>/record|p_0|curvature|alpha|support|\\delta|theta|regular|aperture|given|\\rho|\\eps/.test(l)).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\begin{equation}\label{record}
 Q=q(n,t,\zeta),\quad W=\sqrt{nQ},\quad \theta=W/n ,
 n |t-t_0|^{p_0}\le Q/A,\qquad A\theta^\delta\longrightarrow 0 .
For the first inequality absorb~$C n|t-t_0|^{p_0}\le C Q/A$ into~$Q$. In particular~$t\to t_0$ at least as fast as a fixed negative power, as required in Theorem~\ref{increments}. For all~$s>0$ put
For every fixed~$M_1<\infty$ and all large~$n$, uniformly for~$|t'-t|\le M_1\theta$, $\zeta'\in\subg(1,t')$ and integers~$1\le s\le n$,
 n|t'-t_0|^{p_0}&=o(Q).\label{rem}
 A s (M_1\theta)^{p_0}=M_1^{p_0} A\theta^\delta (s/n)Q=o((s/n)Q).
where~$\zeta_v$ is any support at~$(1,t+v\theta)$. This follows by~\eqref{C}, \eqref{grad} and~\eqref{rem}, using~$\zeta\cdot(1,t)=g(t)$ and likewise at the other slope. Bounded rounding of the coordinates has vanishing effect. The same statements hold at a fixed positive length ratio~$s/n$, by homogeneity.
Use a slope~$t'$ and support~$\zeta'$ as in~\eqref{nearq}. For a point~$x$ on a longitudinal cut and a target set of vertices~$z$ with
For an unrounded step use its slope~$t''$, differing from~$t'$ by at most~$C D W_s/s$. This lies within a fixed multiple of~$\theta$ of~$t$, since the ratio~$s/n$ is fixed. With rounded longitudinal size~$b$ the transverse coordinate differs from~$[bt'']$ by a bounded amount. Thus its error above~$\mu$ in absolute value has norm at most~$C Q_b$ by~\eqref{nearq}, using fixed short connections and the Lipschitz bound for~$\mu$ for the rounding. For the deterministic excess, \eqref{C} and~\eqref{grad} give
 \le C\big(|t''-t'|^2+|t'-t_0|^{p_0}\big).
First suppose~$s\le n/2$. For the lower bound choose the two supports~$\zeta_\pm$ at slopes~$t'\pm W_s/s$. By~\eqref{grad}, \eqref{rem}, their vertical components differ from~$\zeta'_2$ by~$\pm(2a+o(1)) W_s/s$. Their loss against~$\zeta'$ at~$(s,st')$ is at most~$C Q_s$ by~\eqref{detex}. Thus
This holds for \emph{all} target heights without any restriction on the slope of~$z-x$. Take a fixed lattice point~$x_-$ a longitudinal distance~$[s/4]$ before the starting cell, on the line of slope~$t'$ through its center up to rounding. By~\eqref{nearq}, the free reduced costs from~$x_-$ to the entire final cut for either support are bounded below by~$-U_s$. Subtract the cost of connecting~$x_-$ to~$x$, reduced by that same support. These connecting costs are bounded above by~$C Q_s+U_s$ by Lemma~\ref{connect}, since the cell lies at bounded transverse distance in the connector units for either slope. Using~\eqref{linearcost} gives
For~\eqref{cellerr} apply~\eqref{moment} at the slope of the centers and use~\eqref{detex} for the deterministic difference between the shape and the supporting plane over this pair. For the upper bound shorten the center chord by~$[s/4]$ at both ends, rounding the two new points. Bound the fixed middle cost by~\eqref{nearq}, subdividing along the chord into a bounded number of steps if needed. The two connections are bounded by Le
… [3315 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:55:10</summary>

````text
<current_time_reminder>It is 2026-12-13 01:55:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:55:17*

````text
exec
text(load("aptex").split('\n').slice(161,208).join('\n'))
text(load("outtex").split('\n').slice(355,412).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\subsection{Local direction estimates}

We recall the tests from~\cite[Section~2]{lat}. In particular one can take~$v_*>\Tmin$ so that for the law of~$\tau_e^+=\tau_e+\one_{\{\tau_e\ge v_*\}}$ its time constant~$\mu^+$ satisfies
\begin{equation}\label{strict}
 \mu^+(1,t)-\mu(1,t)\ge c_1
\end{equation}
in a neighborhood of~$t_0$. This is precisely where~\eqref{S} is used, by strict comparison as explained in~\cite{lat}. Put~$a_*=1/2+\epsilon$ with~$\epsilon$ small enough that~$a_*<\min(\delta,0.6)$. At a center~$p$ and a dyadic radius~$R$ the following tests can be imposed with failure probability at most~$C e^{-c_1 R^{c_2}}$, determined in a square of radius~$C_*R$ about~$p$.
\begin{enumerate}
\item For points in the ball of radius~$2R$, free distances for both laws have error at most~$R^{a_*}$ from the respective norm. All original free geodesics there have at most~$C(|y-x|+R^{a_*})$ edges for endpoints~$x,y$.
\item Strip distances for such points in the strip are at most~$C(|y-x|+R^{a_*})$. In a ball of radius~$R$, when~$N\ge R^{0.9}$ they differ from~$\mu$ by at most~$C R^{0.85}$.
\end{enumerate}
These are the same tests with~$0.6$ replaced by~$a_*$ in the free and crude strip bounds. The classical estimate, prescribed paths and Kesten length bound used in~\cite{lat} apply without change. A center is called regular above~$l$ if the tests hold at all dyadic radii~$\ge l$. At a regular center we may use the tests on any fixed enlargement by increasing the radius.

We need one improvement on the strip upper test. For a chord of length comparable to~$R$ in the ball of radius~$R$, of absolute slope at most two and with endpoints in the strip, the upper error is at most~$C R^{a_*}\log R$. In fact, place cut points along the chord beginning at distance~$B R^{a_*}$ from either end. Space the successive cuts by a sufficiently small fixed fraction of the distance to the nearer end, stopping at the middle. Round to vertices. The longitudinal distances from the two faces are at least a constant times the distance along the chord to the nearer end before rounding. Take the fraction small and then~$B$ large. The free geodesics on these interior pieces stay off the faces by the length bound. Connect the ends with the crude strip upper test. There are~$O(\log R)$ pieces, and the norm errors from rounding are bounded per piece. We only apply this observation on balls for which the corresponding tests hold, with a fixed enlargement allowed.

\begin{lemma}\label{dirs}
There is~$\eta>0$ depending also on~$\alpha$ such that at any~$p$ regular above a large~$l$, with~$N-p_1\ge4l$, every minimizing path for
\[
 V(p)=\min_j(d(p,z_j)+F(j))
\]
has the following property. At each vertex~$x$ on it of radius~$r=|x-p|\ge l$,
\begin{equation}\label{dir}
 \angle(x-p,(1,t_0))\le C r^{-\eta}.
\end{equation}
The same holds from either endpoint of a free geodesic of longitudinal displacement~$N$ and slope within~$N^{-\alpha}$ of~$t
… [11103 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:55:17</summary>

````text
<current_time_reminder>It is 2026-12-13 01:55:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:55:25*

````text
exec
text(load("lattex").split("\n").slice(504,566).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


For~$s\ge1$ integer, $t$ near~$t_0$ and~$\zeta\in\subg(1,t)$ put
\begin{align}
 Z(s,t,\zeta)&=\sup_{z\in\Z}\big(\zeta\cdot(s,z)-T(0,(s,z))\big)_+,\nonumber\\
 q(s,t,\zeta)&=\ps{\max\big(|T(0,(s,[st]))-\mu(s,[st])|,\ Z(s,t,\zeta)\big)},\nonumber\\
 B_\beta(s,t)&=s^\beta+s|t-t_0|^{p_0} .\label{scale}
\end{align}
The initial bound we will use is
\begin{equation}\label{initq}
 q(s,t,\zeta)\le C s^{0.55}
\end{equation}
on a fixed small closed neighborhood of~$t_0$. Here and below we take this neighborhood small enough for~\eqref{vcoerc}--\eqref{grad}. To see~\eqref{initq}, for~$|z|\le C s$ use~\eqref{basic}, the support inequality and the elementary bound~$C A\log(2k)$ for the norm of the maximum of~$k$ absolute values of norm at most~$A$. For~$|z|>C s$, the deterministic excess~$\mu(s,z)-\zeta\cdot(s,z)$ is at least~$c_1|z|$. For these endpoints a linear lower deviation of fixed relative size has probability~$C e^{-c_1 |z|}$ by the Gaussian lower tail in~\cite[Theorem~3.13]{ADH} as used in~\cite[Section~2]{AB}. The deficit, if positive, is at most~$C|z|$, so the supremum in this outer region has bounded exponential norm. This proves~\eqref{initq}.

We will prove
\begin{equation}\label{targetq}
 q(s,t,\zeta)\le C B_{1/3}(s,t).
\end{equation}
It suffices to prove that a bound at exponent~$\beta'$ implies one at~$\beta$ whenever
\begin{equation}\label{stepsize}
 1/3\le\beta<\beta'\le0.55,\qquad
 \Delta:=\beta'-\beta\le\delta/100 .
\end{equation}
This requires only finitely many steps.

Suppose the implication fails. There are~$n\to\infty$ and choices~$t,\zeta$ for which, writing
\begin{equation}\label{record}
 A=\frac{q(n,t,\zeta)}{B_\beta(n,t)}\longrightarrow\infty,\qquad
 Q=q(n,t,\zeta),\quad W=\sqrt{nQ},\quad \theta=W/n ,
\end{equation}
we have for all~$s\le n$ and all~$t',\zeta'$ in the allowed range
\begin{equation}\label{ind}
 q(s,t',\zeta')\le 2 A B_\beta(s,t').
\end{equation}
Indeed choose within a factor two of the supremum up to successive lengths with diverging supremum. The prior bound at~$\beta'$ implies
\begin{equation}\label{asym}
 Q\le C n^{\beta'},\qquad A\le C n^\Delta,\qquad
 n |t-t_0|^{p_0}\le Q/A,\qquad A\theta^\delta\longrightarrow 0 .
\end{equation}
For the first inequality absorb~$C n|t-t_0|^{p_0}\le C Q/A$ into~$Q$. In particular~$t\to t_0$ at least as fast as a fixed negative power, as required in Theorem~\ref{increments}. For all~$s>0$ put
\begin{equation}\label{stepscales}
 Q_s=(s/n)^\beta Q,\qquad W_s=\sqrt{s Q_s}.
\end{equation}
For every fixed~$M_1<\infty$ and all large~$n$, uniformly for~$|t'-t|\le M_1\theta$, $\zeta'\in\subg(1,t')$ and integers~$1\le s\le n$,
\begin{align}
 q(s,t',\zeta')&\le C Q_s,\label{nearq}\\
 n|t'-t_0|^{p_0}&=o(Q).\label{rem}
\end{align}
Here~$C$ in~\eqref{nearq} is independent of~$M_1$. Indeed, by~\eqref{asym},
\begin{equation*}
 A s (M_1\theta)^{p_0}=M_1^{p_0} A\theta^\delta (s/n)Q=o((s/n)Q).
\end{equation*} In particular slopes differing from~$t$ 
… [711 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:55:25</summary>

````text
<current_time_reminder>It is 2026-12-13 01:55:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:55:37*

````text
exec
await eval(load('epfile'))("checks/lower-ideas.md",String.raw`RESOLVED uniform q(s,t) constant independent M needed for natural limits dyadic path continuity and rigidity. For fixed K define L_K=limsup Q_K(s)/s^{1/3}, finite by above preliminary. If unbounded K→∞ choose n arbitrarily large at each K near L_K/2, q(s,t')≤max(Q_K(s),sD'²/K²) ≤ C (s/n)^ρ Q with universal C for t' within Mθ of witness: for s≥s_K ratio≤2L_K, smaller s absorbed at n large by ρ=1/4<1/3. Peano expands with K² o(1) diagonal, Q=O_K(n^1/3) may exceed n^1/3 by divergent factor, still ≤n^.4. Lattice Lemma 8-9 compactness all moments with q≥Q/2 implies nonconstant tilted flat limit, contradict spatial contact C W/Q²→0. Thus sup_K L_K finite! Natural limits uniform every M via q≤max(Q_K, sD²/K²) for fixed K≥M. Gaps as above.
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:55:37</summary>

````text
<current_time_reminder>It is 2026-12-13 01:55:37 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:55:41 UTC

The gap between selected scales can be ruled out using the limiting passage times. An arbitrarily large gap would force the cost at half the selected distance to become deterministic. The rigidity argument would then force every cost in the limit to be deterministic, contradicting the fluctuation measured at the selected distance. I’ll write this up with the revised slope estimates.

*Tool call — 2026-12-13 01:55:46*

````text
exec
text(load("lattex").split("\n").slice(593,653).join("\n"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


\begin{lemma}\label{cells}
For~$s/n$ as in Lemma~\ref{connect} let~$I$ be an interval of length~$W_s$ on an integer cut, and~$z$ range over the cut a longitudinal distance~$s$ farther on. For a fixed~$\gamma>0$ sufficiently small define
\begin{equation}\label{coerc}
 Z_I=\sup_{x\in I,z}
 \left(\gamma Q_s\frac{|z_2-x_2-st'|}{W_s}-X_{\zeta'}(x,z)\right)_+ .
\end{equation}
For every fixed~$\lambda>0$,
\begin{equation}\label{moment}
 \E e^{\lambda Z_I/Q_s}\le C_\lambda .
\end{equation}
Also if~$I,J$ have length at most~$W_s$ on the two cuts and their centers have chord slope~$t'$ in the range of~\eqref{nearq}, then
\begin{equation}\label{cellerr}
 \ps{\sup_{x\in I,\,z\in J}|T(x,z)-\mu(z-x)|}\le C Q_s .
\end{equation}
For a single pair with such slope the absolute error divided by~$Q_s$ has bounded exponential moments of every fixed order. The constants are independent of the fixed slope range parameter~$M_1$ in~\eqref{nearq}.
\end{lemma}

\begin{proof}
First suppose~$s\le n/2$. For the lower bound choose the two supports~$\zeta_\pm$ at slopes~$t'\pm W_s/s$. By~\eqref{grad}, \eqref{rem}, their vertical components differ from~$\zeta'_2$ by~$\pm(2a+o(1)) W_s/s$. Their loss against~$\zeta'$ at~$(s,st')$ is at most~$C Q_s$ by~\eqref{detex}. Thus
\begin{equation}\label{linearcost}
 \max_{\pm}(\zeta_\pm-\zeta')\cdot(z-x)
 \ge c_1 Q_s |z_2-x_2-st'|/W_s-C Q_s .
\end{equation}
This holds for \emph{all} target heights without any restriction on the slope of~$z-x$. Take a fixed lattice point~$x_-$ a longitudinal distance~$[s/4]$ before the starting cell, on the line of slope~$t'$ through its center up to rounding. By~\eqref{nearq}, the free reduced costs from~$x_-$ to the entire final cut for either support are bounded below by~$-U_s$. Subtract the cost of connecting~$x_-$ to~$x$, reduced by that same support. These connecting costs are bounded above by~$C Q_s+U_s$ by Lemma~\ref{connect}, since the cell lies at bounded transverse distance in the connector units for either slope. Using~\eqref{linearcost} gives
\begin{equation}\label{onepar}
 X_{\zeta'}(x,z)\ge c_1 Q_s |z_2-x_2-st'|/W_s-C Q_s-U_s
\end{equation}
simultaneously. In particular with cells of width between~$W_s/2$ and~$W_s$, centered on translates of a common line of slope~$t'$ up to rounding, their step minimum~$Y(i,j)$ for~$X_{\zeta'}$ satisfies
\begin{equation}\label{decay}
 \E e^{-\lambda_0 Y(i,j)/Q_s}\le C e^{-c_2|j-i|}
\end{equation}
for a fixed~$\lambda_0>0$ sufficiently small.

Now subdivide a general length~$s$ into~$k$ nearly equal integer steps with~$k$ large and fixed. Write~$b=s/k$. Use cells of integer width~$\lfloor W_b\rfloor$ with row zero following slope~$t'$ through the initial cell center. On each cut round the row-zero translation to the nearest integer. The number of initial cells needed is at most~$C(1+W_s/W_b)$. For a cell list write~$d_r=j_r-j_{r-1}$. The absolute transverse displacement in~\eqref{coerc} is at most~$C W_b(1+\sum_
… [2948 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:55:46</summary>

````text
<current_time_reminder>It is 2026-12-13 01:55:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:55:54*

````text
exec
text(load("lattex").split('\n').slice(0,120).join('\n'))
text(load("outtex").split('\n').slice(410).join('\n').slice(-2600))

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
\hypersetup{pdftitle={Competition and the fluctuation scale on the square lattice}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Competition on the square lattice}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\Cov}{\operatorname{Cov}}
\newcommand{\Var}{\operatorname{Var}}
\newcommand{\one}{\mathbf 1}
\newcommand{\norm}[1]{\left\lVert #1\right\rVert}
\newcommand{\ps}[1]{\norm{#1}_{\psi_1}}
\newcommand{\diff}{\mathop{}\!{\rm d}}
\newcommand{\eps}{\varepsilon}
\newcommand{\cB}{\mathcal B}
\newcommand{\cD}{\mathcal D}
\newcommand{\cI}{\mathcal I}
\newcommand{\cS}{\mathcal S}
\newcommand{\sd}{\operatorname{sd}}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{cor}[prop]{Corollary}
\numberwithin{equation}{section}
\newcommand{\cR}{\mathcal R}
\newcommand{\cX}{\mathcal X}
\newcommand{\cK}{\mathcal K}
\newcommand{\Sd}{\Sigma_n}
\newcommand{\dd}{\mathfrak d}
\newcommand{\subg}{\partial\mu}
\newcommand{\Tmin}{\tau_*}
\newcommand{\diam}{\operatorname{diam}}
\newcommand{\arr}{\mathcal A}
\newcommand{\Rr}{\mathcal R}
\newcommand{\bK}{\mathcal K}
\newcommand{\fl}{\mathcal F}
\newcommand{\prp}{\mathcal P}
\title{Competition and the fluctuation scale\\on the square lattice}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This draft proposes an upper bound at scale~$n^{1/3}$ under the local curvature assumption of Armstrong and Bou-Rabee for two-dimensional lattice first-passage percolation. The main estimate is a bound on the second moment of spatial increments of point-to-line costs. We use a competition between two sources. To count the places where the competition is close to an optimal path we lower a small random proportion of the weights reached first by one source. The exploration makes it possible to estimate the likelihood ratio of this change.

\section{Results}

Give the unoriented nearest-neighbor edges of~$\Z^2$ independent weights~$\tau_e$ with common law~$\nu$ on~$[0,\infty)$. We assume
\begin{equation}\tag{W}\label{W}
 \nu(\{0\})<p_c(\Z^2),\qquad \E e^{b\tau_e}<\infty\quad\text{for some }b>0,
\end{equation}
where~$p_c$ is the bond percolation threshold. Write~$T(x,y)$ for the minimum weight of a path from~$x$ to~$y$, a
… [7798 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:55:54</summary>

````text
<current_time_reminder>It is 2026-12-13 01:55:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:56:02*

````text
exec
text(load("lattex").split('\n').slice(720,769).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\subsection{Tails on the natural scale}

\begin{proof}[Proof of~\eqref{mtail}]
Write~$d_0=|t-t_0|$. Divide the length~$n$ into~$k$ nearly equal integer steps of size about~$s=n/k$, with~$s$ larger than a fixed sufficiently large constant. Whenever~$s d_0^{p_0}\le s^{1/3}$, we have
\begin{equation}\label{post}
 \E \exp\left(c_1 |T(0,(n,[nt]))-\mu(n,[nt])|/s^{1/3}\right)
 \le C^k .
\end{equation}
We justify uniformity here since~$k$ can vary. At step lengths use the scale~$s^{1/3}$ with cell width~$\lfloor s^{2/3}\rfloor$. For slopes within~$D s^{-1/3}$ of~$t$ for any fixed~$D$, \eqref{targetq} gives the bound~$C_D b^{1/3}$ at all integer lengths~$b\le 3s$. Indeed~$d_0^{p_0}\le s^{-2/3}$, and the additional term from the slope change is smaller. Therefore the connection bound of Lemma~\ref{connect} holds at step length, by the very same dyadic sum using~\eqref{detex}. To obtain~\eqref{linearcost} use slopes~$t\pm D s^{-1/3}$ for a sufficiently large fixed~$D$. In~\eqref{grad} the error at the original slope is at most~$C s^{-1/3}$, and the error at either new slope is at most~$C (s^{-1/3}+D^{p_0/2}s^{-p_0/6})$. The leading difference~$2a D s^{-1/3}$ dominates for large fixed~$D$ then large~$s$, since~$p_0>2$. The loss against the original plane on the central chord is at most~$C_D s^{1/3}$. Thus the proof of~\eqref{decay} gives a uniform step estimate. Summing lists by~\eqref{BK} gives the lower tail in~\eqref{post}. The upper tail follows by the restricted boxes and residue classes at the end of Lemma~\ref{cells}. Rounding the steps costs~$O(k)$, and the difference between the support and~$\mu$ at the final rounded endpoint is bounded. This proves~\eqref{post}.

For~$z\ge C(n^{1/3}+n d_0^{p_0})$ and~$z\le C_0 n$, with~$C_0$ fixed large, choose~$k=\lfloor\varepsilon (z/n^{1/3})^{3/2}\rfloor$. First take~$\varepsilon$ sufficiently small, and then~$C$ sufficiently large. This ensures~$s$ is sufficiently large, $k\ge1$ and~$s d_0^{p_0}\le s^{1/3}$. Markov's inequality in~\eqref{post} gives probability at most
\begin{equation*}
 \exp(C_1 k-c_1 z k^{1/3}/n^{1/3})
 \le \exp\big(-c_2 (z/n^{1/3})^{3/2}\big)
\end{equation*}
for an error exceeding~$z$. For~$z>C_0 n$ use~\eqref{fixedpath} and nonnegativity. This gives~\eqref{mtail}, enlarging constants for bounded~$u$. In particular~\eqref{mainpoint} holds in case~\eqref{gap}.
\end{proof}


\section{The exceptional diagonal}\label{diag}

Here is a separate estimate for which no curvature is required. Write~$\vec p_c$ for the oriented bond threshold with allowed steps~$e_1,e_2$.

\begin{prop}\label{critical}
Suppose~\eqref{W} holds, $\Tmin>0$ and~$\nu(\{\Tmin\})\ge\vec p_c$. Then
\begin{equation}\label{criticalest}
 \ps{T(0,(n,n))-2n\Tmin}\le C n^{1/5}.
\end{equation}
\end{prop}

\begin{proof}
Declare edges of weight~$\Tmin$ open. Use time~$x_1+x_2$ and transverse position~$x_1-x_2$. We use the lower bound of Duminil-Copin, Tassion and Teixeira~\cite[Theorem~1.1]
… [3239 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:56:02</summary>

````text
<current_time_reminder>It is 2026-12-13 01:56:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:56:08*

````text
exec
let s=load("lattex"),o=load("outtex")
text(s.split('\n').filter(l=>l.includes("p_0")||l.includes("\\delta")||l.includes("up}")||l.includes("\\rho")).map(l=>l.slice(0,200)).slice(0,13))
text(o.split("\n").slice(415,510).filter(l=>l.includes("\\cite")||l.includes("\\ref{array}")||l.includes("\\begin{prop}")||l.includes("\\begin{lemma}")||l.includes("contradict")))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["where~$p_c$ is the bond percolation threshold. Write~$T(x,y)$ for the minimum weight of a path from~$x$ to~$y$, and~$\\mu$ for the time constant, a norm. Put~$g(t)=\\mu(1,t)$, $\\Tmin=\\inf\\operatorname{s"," g(t_0+u)=g(t_0)+b_0u+a u^2+O(|u|^{2+\\delta})\\qquad(u\\to0).","then, writing~$p_0=2+\\delta$, for all~$t$ sufficiently close to~$t_0$ and all~$u\\ge1$,","             > C n |t-t_0|^{p_0}+u n^{1/3}\\big)","For instance~\\eqref{mtail} gives the~$n^{1/3}$ bound at all transverse distances~$O(n^{2/3})$ from the ray. Its full range for that conclusion is~$O(n^{1-2/(3p_0)})$. We distinguish this range from th"," &\\mu(z)-\\zeta\\cdot z\\ge c_1 |z|\\,\\angle(z,(1,t))^2-C|z|\\,|t-t_0|^{p_0}"," &\\zeta_2=b_0+2a(t-t_0)+O(|t-t_0|^{p_0/2}).\\label{grad}","The angular inequality is~\\cite[Lemma~2.2]{AB}. It follows by bounding the second difference at~$t,t+u/2,t+u$ from below by~$a u^2/2-C(|t-t_0|^{p_0}+|u|^{p_0})$, then using convexity to extend the bou"," |s_1-t_0|\\le |s_2-t_0|+C\\big((r')^{-0.075}+|s_2-t_0|^{1+\\delta/2}\\big),"," C(r^{-\\alpha}+r^{-0.075})+C B^{1+\\delta/2} r^{-\\eta(1+\\delta/2)}"," B_\\beta(s,t)&=s^\\beta+s|t-t_0|^{p_0} .\\label{scale}"," \\Delta:=\\beta'-\\beta\\le\\delta/100 ."," n |t-t_0|^{p_0}\\le Q/A,\\qquad A\\theta^\\delta\\longrightarrow 0 ."]
["All assertions of Proposition~\\ref{array} hold for~$G$ since the subtracted terms are additive, the kinetic correction transforms by exactly these terms, and stationarity is joint in space and time. This is just a coordinate change. No invariance in law under this transformation is used. We will show that~$G_{0,1}(0,0)$ cannot be deterministic.","\\begin{lemma}\\label{idle}","Now if~$G_{0,t}(0,z)<-\\varepsilon$ has positive probability for some fixed~$t,z$ and~$\\varepsilon>0$, concatenate~$k$ such events in successive independent intervals with successive displacements~$z$. For a large fixed~$B>0$ take~$k=\\lfloor 2^j/(B+t)\\rfloor$, followed by a return in time~$r=2^j-kt\\ge B k$. By~\\eqref{mean} its expected cost is at most~$a k^2 z^2/r+C r^{1/3}<k\\varepsilon$ on first choosing~$B$ large and then~$j$ large. Independently of the preceding pieces this return costs less than~$k\\varepsilon$ with positive probability. Composition contradicts the dyadic lower bound. This proves nonnegativity simultaneously by continuity.","For~$0<t<1$ there is almost surely a~$y$ with~$G_{0,t}(0,y)=0$, since the unit return costs zero and all terms in its composition are nonnegative. At any fixed~$y\\ne0$, \\eqref{mean} gives positive probability of a strictly positive cost. If the same holds at zero, continuity gives, about each~$y$, a deterministic closed neighborhood on which the cost is bounded below by a positive constant with positive probability. Also, by the logarithmic bound~\\eqref{dyadic} and its extension, for some large~$H$ the cost is at least one everywhere on~$|y|>H$ with positive probability. Take a finite cover of~$[-H,H]$ by the
… [2059 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:56:08</summary>

````text
<current_time_reminder>It is 2026-12-13 01:56:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:56:11*

````text
exec
text(load("lattex").split('\n').slice(180,212).join('\n'))
text(load("outtex").split('\n').slice(478,486).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


\begin{lemma}\label{directions}
Fix~$\alpha,L$ as in Theorem~\ref{increments}. There is~$\eta>0$ such that for every sufficiently large~$l$ the following holds at a vertex~$p$ regular above~$l$ with~$n-p_1\ge 4l$. Let~$\pi$ be any minimizing path in~\eqref{V}. Every vertex~$x$ on~$\pi$ with~$|x-p|\ge l$ satisfies
\begin{equation}\label{dir}
 \angle(x-p,(1,t_0))\le C |x-p|^{-\eta}.
\end{equation}
Also a free geodesic between prescribed points at longitudinal distance~$n$ and slope~$t$ satisfies the analogous estimate from either end for distances~$\ge l$ if both ends pass the free tests above~$l$. At the second end reverse the orientation.
\end{lemma}

\begin{proof}
Put~$r_0=n-p_1$ and let~$y$ be the terminal point of~$\pi$. First~$|y-p|\le C r_0$ by comparison to the horizontal endpoint and by~\eqref{vcoerc} with the free lower tests at all radii~$\ge r_0$. Thus the cost of the unadjusted path is at most~$C r_0$, and so all its vertices are within~$C r_0$ of~$p$ by the same lower tests. Now compare with the rounded endpoint of slope~$t$, using~\eqref{stripshape} on this scale. This gives
\begin{equation*}
 \mu(y-p)-\zeta\cdot(y-p)\le C r_0^{0.85}.
\end{equation*}
By~\eqref{ang} the slope of~$y-p$ is within~$C(r_0^{-0.075}+ n^{-\alpha})$ of~$t_0$. In the free case the endpoint slope is prescribed and the same bounds on positions hold with~$r_0=n$.

Take a vertex at radius~$r\ge l$. If the terminal radius is more than twice the current radius, follow the path to its first vertex at or beyond twice the current radius. Repeat this rule while it applies. Compare finally with the terminal vertex. In each comparison~$x_1,x_2$ in path order, the two radii are comparable, say to~$r'$, and
\begin{equation}\label{almosttri}
 \mu(x_1-p)+\mu(x_2-x_1)-\mu(x_2-p)\le C (r')^{0.85}
\end{equation}
by the local estimates and optimality. For the last comparison comparability uses the bound~$C r_0$ on all radii. If the slope~$s_2$ of~$x_2-p$ is close enough to~$t_0$, use its supporting plane in~\eqref{almosttri}, and~\eqref{ang}, to obtain
\begin{equation*}
 |s_1-t_0|\le |s_2-t_0|+C\big((r')^{-0.075}+|s_2-t_0|^{1+\delta/2}\big),
\end{equation*}
where the first vector also points forward and has a well-defined bounded slope. This can be iterated backwards. For example take~$0<\eta<\min(0.075,\alpha)$. If later errors are at most~$B (r')^{-\eta}$ at their respective radii, summing the errors from the terminal point to a radius~$r$ gives at most
\begin{equation*}
 C(r^{-\alpha}+r^{-0.075})+C B^{1+\delta/2} r^{-\eta(1+\delta/2)}
\end{equation*}
by geometric summation. Fix~$B$ large and then~$l$ large to close the induction, proving the lemma.
\end{proof}

\begin{cor}\label{freeapprox}
\begin{prop}\label{det}
The return cost~$G_{0,1}(0,0)$ has strictly positive variance.
\end{prop}

\begin{proof}
Otherwise Lemmas~\ref{idle} and~\ref{spatial} apply. Fix~$x<y$, $T>0$. Divide the spatial interval into~$m$ equal parts~$[x_{i-1}
… [323 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:56:11</summary>

````text
<current_time_reminder>It is 2026-12-13 01:56:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:56:41*

````text
exec
store("subsec", `function sub(s,begin,end,offset=0){let a=s.indexOf(begin,offset),b=end?s.indexOf(end,a+begin.length):s.length; if(a<0||b<0)throw Error([begin,end]);return s.slice(a,b)}`)
store("pean",`async t=>await eval(load("epfile"))('peano.tex',t)`)
let s=load("lattex"),sub=eval("("+load('subsec')+")")
let z=sub(s,"\\documentclass","\\noindent This draft").replace("Competition and the fluctuation scale on the square lattice","The one-third fluctuation scale at a point of positive curvature").replace("Competition on the square lattice","One-third fluctuations on the square lattice").replace(String.raw`\title{Competition and the fluctuation scale\\on the square lattice}`,String.raw`\newcommand{\SD}{\operatorname{sd}}
\newcommand{\merr}{\mathfrak e}
\newcommand{\wg}{\omega}
\title{The one-third fluctuation scale at a point\\of positive curvature in planar lattice FPP}`)
+String.raw`\noindent This draft proposes a two-sided estimate of order~$n^{2/3}$ for the variance in a direction where the time constant has a quadratic expansion with positive second-order term. We also obtain an upper bound of order~$n^{1/3}$ on the nonrandom error. We impose no power rate on the remainder in the expansion. We assume a strict gap above the least coordinate path cost for the lower bound. We give both arguments here, including the comparison of two competing growth processes and the proof that a deterministic point cost in a limiting family would force the entire family to be deterministic.

`+ sub(s,"\\section{Results}","\\begin{thm}").replace(String.raw`$b_0\in\R$ and~$0<\delta\le1$`,String.raw`$b_0\in\R$`).replace("O(|u|^{2+\\delta})","o(u^2)").replace("for some~$a>0$, $b_0\\in\\R$","for some~$a>0$ and~$b_0\\in\\R$")+
String.raw`\begin{thm}\label{main}
Assume~\eqref{W} and~\eqref{C}. For all integers~$n\ge1$,
\begin{equation}\label{mainpoint}
 \ps{T(0,(n,[nt_0]))-\mu(n,[nt_0])}\le C n^{1/3}.
\end{equation}
Suppose in addition that
\begin{equation}\label{gap}
 \mu(1,t_0)>\Tmin(1+|t_0|).
\end{equation}
Then for every~$L<\infty$ there are~$c_L,C_L>0$ such that for~$n$ sufficiently large and all integers~$y$ with~$|y-nt_0|\le L n^{2/3}$,
\begin{align}
 c_L n^{2/3}&\le\Var T(0,(n,y))\le C_L n^{2/3},\label{two}\\
 0&\le\E T(0,(n,y))-\mu(n,y)\le C_L n^{1/3}.\nonumber
\end{align}
There is a nonnegative function~$\wg(d)\to0$ as~$d\downarrow0$, with~$\wg(0)=0$, such that for all~$t$ sufficiently close to~$t_0$ and all~$u\ge1$,
\begin{align}
 &\PP\big(|T(0,(n,[nt]))-\mu(n,[nt])|
             > C n |t-t_0|^2\wg(|t-t_0|)+u n^{1/3}\big)
 \nonumber\\[-.25em]
 &\hspace{35mm}\le C\exp\big(-c_1\min(u^{3/2},u n^{1/3})\big).
 \label{mtail}
\end{align}
If equality holds in place of~\eqref{gap}, the right side of~\eqref{mainpoint} can instead be taken to be~$C n^{1/5}$.
\end{thm}

For example~\eqref{C} holds at a point of twice differentiability where~$g''(t_0)>0$. The mere strict convexity of the shape does not imply that such a point exists. The upper and lower bounds apply under the local hypothesis (Curv) in~\cite{AB} when~\eqref{gap} holds. We address equality separately in Section~\ref{diag}.

`+sub(s,"Use the strip~","\\section{Preliminaries}")+
String.raw`For the lower bound we separate the two sources. Where the old geodesics meet, the separation can create a cheaper route. A cumulative gain over~$W$ possible separations forces~$Q^2\ge c_1W$ when some rescaled flat cost has a nonconstant limit. The \emph{same} choice of slope windows is useful at the two ends of the argument. We include a slope when its quadratic displacement cost is at most a specified multiple of the observed error. This gives bounds in nearby directions on all shorter scales without multiplying the unknown Taylor remainder by a diverging loss in the scale.

At the natural scale, if even one point cost were deterministic in the limit, a change of coordinates would give nonnegative costs and free waiting. Decomposing in space instead of time would then force every point cost to be deterministic. This rigidity both rules out large gaps between the selected lengths and yields the lower bound at a prescribed endpoint.

`
await eval(load("epfile"))("peano.tex",z,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:56:41</summary>

````text
<current_time_reminder>It is 2026-12-13 01:56:41 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:56:44 UTC

The same slope selection works for the upper bound. It also avoids needing a separate estimate for the largest tilt windows. I’m combining the two arguments in one manuscript so you can check the matching bounds without following references between several drafts.

*Tool call — 2026-12-13 01:57:03*

````text
exec
let s=load("lattex"),sub=eval("("+load('subsec')+")")
let z=sub(s,"\\section{Preliminaries}","\\section{Tracking").replace(String.raw`|t-t_0|^{p_0}`,String.raw`\merr(|t-t_0|)`).replace(String.raw`|t-t_0|^{p_0/2}`,String.raw`\sqrt{\merr(|t-t_0|)}`)
.replace(String.raw`For~$t$ close to~$t_0$`, String.raw`There is a nonnegative nondecreasing function~$\merr(d)=o(d^2)$ as~$d\downarrow0$, with~$\merr(0)=0$, which dominates the absolute Taylor remainder in~\eqref{C} for~$|u|\le d$ and may be taken to satisfy~$\merr(2d)\le8\merr(d)$. To see this, first take the supremum of the absolute remainder divided by~$u^2$ for~$0<|u|\le d$, and denote it by~$\omega_0(d)$, extended as a constant beyond a small fixed scale. Replace it by~$\sup_{s\ge d}(d/s)\omega_0(s)$ and multiply by~$d^2$. We may enlarge this function by a fixed factor. For~$t$ close to~$t_0$`)
.replace(/The angular inequality is~\\cite\[Lemma~2\.2\]\{AB\}\.[^\n]*/, String.raw`For~\eqref{grad}, bound the subgradient by the two secants of~$g$ of length~$\sqrt{\merr(|t-t_0|)}$ at~$t$, using the doubling bound for~$\merr$. If needed add~$d^3$ to~$\merr(d)$ near zero. At~$t=t_0$ use differentiability. For nearby~$s,t$, this and~\eqref{C} give
\begin{equation}\label{sandwich}
 c_1|s-t|^2-C\merr(|t-t_0|)
 \le g(s)-\zeta\cdot(1,s)\le C\big(|s-t|^2+\merr(|t-t_0|)\big).
\end{equation}
Indeed~$\merr(|s-t_0|)\le8(\merr(|t-t_0|)+\merr(|s-t|))$, and the derivative error times~$|s-t|$ is absorbed by~$a|s-t|^2/4+C\merr(|t-t_0|)$. This proves~\eqref{ang} near~$(1,t_0)$. On the rest of the unit circle the support at~$t_0$ has strict gap by~\eqref{C} and convexity, giving the remaining directions by continuity. Testing the vertical directions gives~\eqref{vcoerc}.`)
.replace(String.raw`|s_2-t_0|^{1+\delta/2}`,String.raw`\sqrt{\merr(|s_2-t_0|)}`)
.replace(/This can be iterated backwards\. For example[^]*?proving the lemma\./,String.raw`Take~$0<\eta<\min(0.075,\alpha)$. For~$s_2$ sufficiently close, the sum of the terms involving~$s_2$ is at most~$(1+\epsilon)|s_2-t_0|$, with~$1+\epsilon<2^\eta$. Iterating backwards from the last comparison gives a bound~$C r^{-\eta}$. Indeed all but the last comparison increase the radius by at least a factor two, so the resulting geometric series have ratio at most~$(1+\epsilon)2^{-\eta}$. The final comparison has comparable radii with a fixed factor. The bound closes the induction for all large~$l$, since it keeps every slope in the chosen neighborhood.`)
text(z.split('\n').filter(l=>l.includes("p_0")||l.includes("\\delta")||l.includes("\\merr")||l.includes("\\label{BK}")))
await eval(load("pean"))(z)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

["There is a nonnegative nondecreasing function~$\\merr(d)=o(d^2)$ as~$d\\downarrow0$, with~$\\merr(0)=0$, which dominates the absolute Taylor remainder in~\\eqref{C} for~$|u|\\le d$ and may be taken to satisfy~$\\merr(2d)\\le8\\merr(d)$. To see this, first take the supremum of the absolute remainder divided by~$u^2$ for~$0<|u|\\le d$, and denote it by~$\\omega_0(d)$, extended as a constant beyond a small fixed scale. Replace it by~$\\sup_{s\\ge d}(d/s)\\omega_0(s)$ and multiply by~$d^2$. We may enlarge this function by a fixed factor. For~$t$ close to~$t_0$ and~$\\zeta\\in\\subg(1,t)$ one has"," &\\mu(z)-\\zeta\\cdot z\\ge c_1 |z|\\,\\angle(z,(1,t))^2-C|z|\\,\\merr(|t-t_0|)"," &\\zeta_2=b_0+2a(t-t_0)+O(\\sqrt{\\merr(|t-t_0|)}).\\label{grad}","For~\\eqref{grad}, bound the subgradient by the two secants of~$g$ of length~$\\sqrt{\\merr(|t-t_0|)}$ at~$t$, using the doubling bound for~$\\merr$. If needed add~$d^3$ to~$\\merr(d)$ near zero. At~$t=t_0$ use differentiability. For nearby~$s,t$, this and~\\eqref{C} give"," c_1|s-t|^2-C\\merr(|t-t_0|)"," \\le g(s)-\\zeta\\cdot(1,s)\\le C\\big(|s-t|^2+\\merr(|t-t_0|)\\big).","Indeed~$\\merr(|s-t_0|)\\le8(\\merr(|t-t_0|)+\\merr(|s-t|))$, and the derivative error times~$|s-t|$ is absorbed by~$a|s-t|^2/4+C\\merr(|t-t_0|)$. This proves~\\eqref{ang} near~$(1,t_0)$. On the rest of the unit circle the support at~$t_0$ has strict gap by~\\eqref{C} and convexity, giving the remaining directions by continuity. Testing the vertical directions gives~\\eqref{vcoerc}."," |s_1-t_0|\\le |s_2-t_0|+C\\big((r')^{-0.075}+\\sqrt{\\merr(|s_2-t_0|)}\\big),","\\begin{equation}\\label{BK}"]

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:57:03</summary>

````text
<current_time_reminder>It is 2026-12-13 01:57:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:57:15*

````text
exec
let s=load("outtex"),sub=eval("("+load('subsec')+")")
let z=sub(s,"We use the local tests","\\section{A nonconstant flat").replace("We use the local tests and the erasure lemma of~\\cite[Sections~2, 4 and 6]{up}.", String.raw`\section{Geometry on the two sides of a contact}

We continue with~$n,t,\zeta$ as in Theorem~\ref{increments}, with fixed~$\alpha,L$ and sufficiently large~$n$. Use the tests in Section~2 together with Lemma~\ref{erase}.`)
.replace("\\label{J}","\\label{firstJ}").replaceAll("\\eqref{J}","\\eqref{firstJ}")
.replace("\\label{erase}","\\label{eraserest}").replaceAll("\\eqref{erase}","\\eqref{eraserest}")
.replace(/We also use the curvature bounds[^]*?\\section\{Geometry on the two sides of a contact\}/, "")
.replaceAll("\\eqref{coerc}",String.raw`\eqref{vcoerc} and~\eqref{ang}`)
.replaceAll("\\cite[Lemma~2.1]{up}","Lemma~\\ref{directions}")
.replaceAll("\\cite[Lemma~4.1]{up}","Lemma~\\ref{erase}")
.replaceAll("\\cite[Proposition~3.2]{up}","Proposition~\\ref{shift}")
.replaceAll("\\eqref{ass}", "\\eqref{gap}")
.replace("u^{1+\\delta/2}","\\sqrt{\\merr(u)}")
.replace("since the sums of~$r^{-0.075}$ and~$r^{-\\eta(1+\\delta/2)}$ are of smaller order.", "using~$C\\sqrt{\\merr(u)}\\le\\epsilon u$ with~$1+\\epsilon<2^\\eta$ at every step as in Lemma~\\ref{directions}.")
.replaceAll("\\label{gain}","\\label{gaindown}").replaceAll("\\eqref{gain}", "\\eqref{gaindown}")
text(z.split('\n').filter(l=>l.includes("cite")||l.includes("\\label")||l.includes("p_0")))
await eval(load("pean"))(z)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

[" d(x,y)\\le C(|x-y|+r^{0.6}),\\label{rough}\\\\"," |d(x,y)-\\mu(y-x)|&\\le C r^{0.85}\\qquad(r\\le C_0 n).\\label{shape}"," \\int_\\R \\sum_p\\PP(E_p(h,c))\\,\\diff c&\\le C h^C,\\label{firstJ}\\\\"," &\\le C\\exp(-c_1 l^\\sigma)\\quad(l\\ge h\\ge1).\\label{eraserest}","\\begin{lemma}\\label{cone}","\\begin{lemma}\\label{loss}","\\begin{equation}\\label{small}","\\begin{prop}\\label{separate}","\\begin{equation}\\label{meet}","\\begin{equation}\\label{increase}","\\begin{equation}\\label{band}","\\begin{equation}\\label{strictB}"]

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:57:15</summary>

````text
<current_time_reminder>It is 2026-12-13 01:57:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:57:20*

````text
exec
let s=load("lattex"),sub=eval("("+load('subsec')+")")
text(sub(s,"There is a useful deterministic limit","\\section{Identification").split('\n').filter(l=>l.includes("label")||l.includes("p_0")||l.includes("beta")||l.includes("rem}")))
text(sub(s,"\\section{Identification","\\subsection{Tails").split('\n').filter(l=>l.includes("\\label")||l.includes("asym")||l.includes("record")||l.includes("Theorem")||l.includes("contradict")))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

[" &\\longrightarrow a(y-x)^2,\\label{kin}\\\\"," &\\longrightarrow 2a v(y-x)-a v^2,\\label{tilt}","where~$\\zeta_v$ is any support at~$(1,t+v\\theta)$. This follows by~\\eqref{C}, \\eqref{grad} and~\\eqref{rem}, using~$\\zeta\\cdot(1,t)=g(t)$ and likewise at the other slope. Bounded rounding of the coordinates has vanishing effect. The same statements hold at a fixed positive length ratio~$s/n$, by homogeneity.","\\begin{lemma}\\label{connect}","\\begin{equation}\\label{rect}","\\begin{equation}\\label{connectub}","\\begin{equation}\\label{detex}"," \\le C\\big(|t''-t'|^2+|t'-t_0|^{p_0}\\big).","Along any branch the sum of these excesses is at most~$C_D Q_s$, including the rounding cost~$O(\\log s)$, by~\\eqref{rem}. The maximum random error at level~$j$ has norm at most~$C(j+1)2^{-j\\beta} Q_s$ since there are at most~$4^{j+1}$ steps. Summing proves~\\eqref{connectub}. For~$s>n/2$ with bounded ratio, divide the finitely many early long steps into a bounded number of steps of longitudinal length at most~$n/2$ along their unrounded directions. Only upper bounds are needed. Reversal follows by central reflection or reversing all connections.","\\begin{lemma}\\label{cells}","\\begin{equation}\\label{coerc}","\\begin{equation}\\label{moment}","\\begin{equation}\\label{cellerr}","First suppose~$s\\le n/2$. For the lower bound choose the two supports~$\\zeta_\\pm$ at slopes~$t'\\pm W_s/s$. By~\\eqref{grad}, \\eqref{rem}, their vertical components differ from~$\\zeta'_2$ by~$\\pm(2a+o(1)) W_s/s$. Their loss against~$\\zeta'$ at~$(s,st')$ is at most~$C Q_s$ by~\\eqref{detex}. Thus","\\begin{equation}\\label{linearcost}","\\begin{equation}\\label{onepar}","\\begin{equation}\\label{decay}"," \\exp\\big(C\\lambda_0\\gamma k^{(\\beta-1)/2}(1+\\textstyle\\sum_r|d_r|)\\big).","\\begin{equation}\\label{manypar}","Since~$Q_s/Q_b=k^\\beta$, taking~$k$ large proves~\\eqref{moment}.","\\begin{equation}\\label{norm2}"]
["\\section{Identification of the costs at a record}\\label{limit}","\\begin{equation}\\label{field}","\\begin{lemma}\\label{compact}","\\begin{equation}\\label{tube}","For these endpoint pairs the reduced costs are uniformly bounded in probability in units~$Q$ by~\\eqref{cellerr}, \\eqref{kin} and a bounded number of cell pairs. This also holds for strip costs by Corollary~\\ref{freeapprox}, since~$|t-t_0|$ and~$W/n$ are bounded by negative powers of~$n$ by~\\eqref{asym}.","\\begin{equation}\\label{flimit}","\\begin{lemma}\\label{constant}","Fix~$v$. Theorem~\\ref{increments} applies by~\\eqref{asym}, with fixed~$\\alpha,L$ for large~$n$. For every fixed~$x$ the second moment of the difference from the value at zero in the normalized strip problem is bounded by","Lemma~\\ref{constant} gives~$\\cD(x,y)\\ge 2a v(y-x)-a v^2$ simultaneously for every rational~$v$. Taking the supremum gives~$\\cD(x,y)\\ge a(y-x)^2$. For any rational~$v$, the minimum in~\\eqref{flimit} is attained and is zero. Its integrand 
… [508 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:57:20</summary>

````text
<current_time_reminder>It is 2026-12-13 01:57:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:57:23*

````text
exec
let s=load("lattex"),sub=eval("("+load('subsec')+")")
text(sub(s,"\\begin{lemma}\\label{constant}","\\subsection{Tails"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\begin{lemma}\label{constant}
Almost surely~$f_v$ is identically zero for every rational~$v$.
\end{lemma}

\begin{proof}
Fix~$v$. Theorem~\ref{increments} applies by~\eqref{asym}, with fixed~$\alpha,L$ for large~$n$. For every fixed~$x$ the second moment of the difference from the value at zero in the normalized strip problem is bounded by
\begin{equation*}
 C(1+|x|W)/Q^2\longrightarrow0
\end{equation*}
because~$Q\ge A n^{1/3}$ and~$A\to\infty$. Thus~$f_v$ is spatially constant by continuity.

Its value is deterministic. Indeed for the strip minimum started at zero we can restrict to a tube~\eqref{tube} with probability of disagreement tending to zero as first~$n$ and then~$H$ tend to infinity. This follows by the tightness of free minimizing endpoints and the strip comparison above, or directly for strip endpoints from~\eqref{coerc} and the upper strip competitor, followed by Lemma~\ref{compact}. By stationarity the translated tube gives the same estimate at a second start~$[4HW]$. For fixed~$H$ these two restricted costs are independent for large~$n$. For any bounded continuous test function, the covariance of its values at the two normalized unrestricted costs is thus bounded by a constant times the disagreement probability. At fixed~$H$ this covariance tends to the variance of that function of~$f_v(0)$ since the limiting profile is constant. Letting~$H\to\infty$ proves the assertion. Write this deterministic value as~$d_v$.

We have~$d_v\ge0$. For fixed~$n$ concatenate successive independent strips of width~$n$, starting at the previous endpoint, using measurable choices of optimal endpoints. The boundary convention makes their edge sets disjoint. The expected sum of the adjusted costs in~$k$ strips is~$k\E F_{n,\zeta_v}(0)$ by transverse stationarity, and the sum dominates the free tilted minimum over the last line. This minimum has expectation at least~$-\E Z(kn,t+v\theta,\zeta_v)=o(k)$ as~$k\to\infty$ by~\eqref{initq}. Thus~$\E F_{n,\zeta_v}(0)\ge0$. The normalized costs are uniformly integrable. Their negative parts are controlled by~\eqref{moment}, and their positive parts by the cost to the rounded endpoint of slope~$t+v\theta$, using~\eqref{nearq} and~\eqref{stcompare}. On the exceptional set in~\eqref{stcompare} use a prescribed strip path, whose fourth moment is~$O(n^4)$ by~\eqref{fixedpath}. This proves~$d_v\ge0$.

To prove the reverse inequality apply~\eqref{pressure} with step length~$n$, translation~$[nt]$, width~$\lfloor W\rfloor$, initial cell centered at zero up to rounding, tilt~$\zeta_v$ and parameter~$\lambda/Q$. For fixed~$j$ the normalized cell minimum converges in law to
\begin{equation*}
 Y_j^*=\min_{\substack{|x|\le1/2\\|y-j|\le1/2}}
 \big\{\cD(x,y)-2a v(y-x)+a v^2\big\}.
\end{equation*}
By~\eqref{coerc}--\eqref{moment} at the tilted slope the exponential expectations converge for every fixed~$\lambda>0$, and are bounded by~$C_{\lambda,v}e^{-\gamma\lambda |j|}$ before pas
… [1154 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:57:23</summary>

````text
<current_time_reminder>It is 2026-12-13 01:57:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:57:52*

````text
exec
let s=load("lattex"),sub=eval("("+load('subsec')+")")
let z=sub(s,"\\section{Tracking","We will prove\n\\begin{equation}\\label{targetq}").replace(String.raw`\\
 B_\beta(s,t)&=s^\beta+s|t-t_0|^{p_0} .\label{scale}`,String.raw`\label{scale}`).replace(")\\big)},\\label{scale}",")\\big)}.\\label{scale}")
z+=String.raw`
Here and through the lower bound assume~\eqref{gap}. We first give a conditional argument about scales. Consider a sequence of lengths~$n\to\infty$, slopes~$t$ and supports~$\zeta\in\partial\mu(1,t)$, and numbers~$Q$ with
\begin{gather}
 n^\beta\le Q\le C n^{0.55},\qquad |t-t_0|\le C n^{-\alpha},\qquad
 n\merr(|t-t_0|)=o(Q),\label{asym}\\
 W=\sqrt{nQ},\qquad \theta=W/n,\qquad
 Q_s=(s/n)^\beta Q,\qquad W_s=\sqrt{s Q_s}.\label{stepscales}
\end{gather}
Here~$\alpha>0$ and~$0<\beta\le1/3$ are fixed. Suppose also for every fixed~$M_1<\infty$, for all large~$n$, uniformly for~$|t'-t|\le M_1\theta$, $\zeta'\in\subg(1,t')$ and integers~$1\le s\le n$, that
\begin{align}
 q(s,t',\zeta')&\le C Q_s \label{nearq}
\end{align}
with~$C$ independent of~$M_1$. Under~\eqref{asym} we automatically have
\begin{equation}\label{rem}
 n\merr(|t'-t_0|)=o(Q)
\end{equation}
in this range by the doubling bound and~$n\theta^2=Q$. In particular slopes differing from~$t$ by any fixed multiple of~$W_s/s$ are allowed when~$s/n$ tends to a fixed positive number.

`+sub(s,"There is a useful deterministic limit","All estimates obtained so far").replaceAll("|t'-t_0|^{p_0}","\\merr(|t'-t_0|)")
z+=sub(s,"\\section{Identification","\\begin{lemma}\\label{constant}").replace("Identification of the costs at a record", "Identification of the scale")
z+=String.raw`\begin{lemma}\label{constant}
If~$f_v(0)$ is deterministic for a fixed~$v$, then~$f_v$ is identically zero almost surely. In particular, if
\begin{equation}\label{witness}
 q(n,t,\zeta)\ge c_* Q
\end{equation}
for fixed~$c_*>0$ along the sequence, there is some rational~$v$ for which~$f_v(0)$ is nonconstant.
\end{lemma}

\begin{proof}
Suppose~$f_v(0)$ is deterministic. Then~$f_v$ has that same value~$d_v$ everywhere by spatial stationarity and continuity. Stationarity follows by translating strips vertically by integer amounts and passing to the limiting continuous profiles.

`+sub(s,"We have~$d_v\\ge0$","Intersect the events of probability one for rational")
z+=String.raw`
If all the rational tilts give deterministic values, intersect these probability-one events over rational~$v$. `+sub(s,"Lemma~\\ref{constant} gives~","In particular both quantities inside the maximum").replace("Lemma~\\ref{constant} gives~","This gives~")
z+=String.raw`Both variables in~\eqref{scale} defining~$q(n,t,\zeta)$ now tend to zero in probability in units~$Q$, by~\eqref{kin} and convergence of the free minimum for~$v=0$. Lemma~\ref{cells} gives bounded exponential moments of every fixed order in these units. Thus their maximum tends to zero also in exponential norm, contradicting~\eqref{witness}.
\end{proof}

\begin{prop}\label{forced}
Under~\eqref{asym}--\eqref{nearq} and~\eqref{witness} one has
\[
 0<\liminf Q/n^{1/3}\le\limsup Q/n^{1/3}<\infty.
\]
\end{prop}

\begin{proof}
Pass to a further sequence with a limiting field. Suppose first that~$Q/n^{1/3}\to\infty$. `+sub(s,"Fix~$v$. Theorem~\\ref{increments}","Write this deterministic value").replace("because~$Q\\ge A n^{1/3}$ and~$A\\to\\infty$","because~$W/Q^2=(n^{1/3}/Q)^{3/2}$")
let o=load("outtex")
z+=String.raw`Thus all~$f_v(0)$ are deterministic, contradicting Lemma~\ref{constant}.

`+sub(o,"Suppose instead~$Q/n^{1/3}","\\section{Nontriviality in").replace("last assertion of the lemma","last assertion of Lemma~\\ref{constant}").replace("as in~\\cite[Section~7]{up}", "as in Section~7").replace("by Lemma~\\ref{compact} and stationarity","by~\\eqref{moment}, \\eqref{nearq}, the strip comparison and stationarity")
text(z.split("\n").filter(l=>l.includes("p_0")||l.includes("targetq")||l.includes("label{scale}")||l.includes("\\label{compact}")||l.includes("\\eqref{record}")))
await eval(load("pean"))(z)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

[" q(s,t,\\zeta)&=\\ps{\\max\\big(|T(0,(s,[st]))-\\mu(s,[st])|,\\ Z(s,t,\\zeta)\\big)},\\nonumber\\label{scale}","\\begin{lemma}\\label{compact}"]

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:57:52</summary>

````text
<current_time_reminder>It is 2026-12-13 01:57:52 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:57:57 UTC

The key comparison now goes in both directions. If the proposed fluctuation scale is too large, the spatial increment bound forces the limiting flat costs to be deterministic. If it’s too small, separating two sources that meet gives more variance than that scale allows. I’m checking that the estimates used on shorter lengths have constants independent of the slope window.

*Tool call — 2026-12-13 01:58:32*

````text
exec
await eval(load("pean"))(String.raw`
\section{Selecting lengths and directions}\label{records}

The preceding proposition is useful in both directions because the slope range in~\eqref{nearq} is expressed in the units of the candidate scale itself. Work in a fixed small closed neighborhood~$I_0$ of~$t_0$ as in~\eqref{initq}. For integers~$K\ge1$ put
\begin{equation}\label{star}
 Q_K(s)=
 \sup_{\substack{t\in I_0,\ \zeta\in\partial\mu(1,t)\\
                  s|t-t_0|^2\le K^2q(s,t,\zeta)}}
      q(s,t,\zeta).
\end{equation}
This set includes the central slope. For all slopes and supports in the neighborhood we have
\begin{equation}\label{envelope}
 q(s,t',\zeta')\le\max\{Q_K(s),s|t'-t_0|^2/K^2\}.
\end{equation}

\begin{lemma}\label{diagonal}
Suppose for each large~$K$ in an unbounded sequence there are arbitrarily large~$n$ such that~$Q=Q_K(n)$ satisfies
\begin{equation}\label{record}
 Q\ge n^\beta,\quad Q_K(s)\le C_0(s/n)^\beta Q
 \qquad(1\le s\le n)
\end{equation}
with fixed~$C_0$ and~$0<\beta\le1/3$. For~$n$ sufficiently large depending on~$K$ take~$t,\zeta$ in~\eqref{star} at~$n$ with~$q(n,t,\zeta)\ge Q/2$. Then along any diagonal sequence with these thresholds on~$n$, the hypotheses of Proposition~\ref{forced} hold.
\end{lemma}

\begin{proof}
By~\eqref{initq} the upper inequality for~$Q$ in~\eqref{asym} always holds. We have
\[
 |t-t_0|\le K\sqrt{Q/n}=K\theta\le C K n^{-0.225}\le n^{-1/5}
\]
for large~$n$ at fixed~$K$. By further increasing the threshold on~$n$ take~$\merr(d)\le K^{-3}d^2$ for all~$0\le d\le n^{-1/5}$. Thus~$n\merr(|t-t_0|)\le Q/K$. Whenever~$|t'-t|\le M_1\theta$, with~$K\ge M_1$, we have~$t'\in I_0$ and
\[
 s |t'-t_0|^2/K^2\le 4(s/n)Q .
\]
Equations~\eqref{envelope} and~\eqref{record} give~\eqref{nearq} with~$\max(4,C_0)$ independent of~$M_1$. This proves all assertions.
\end{proof}

\begin{prop}\label{uniform}
We have
\begin{equation}\label{uniformL}
 \sup_{K\ge1}\limsup_{s\to\infty} Q_K(s)/s^{1/3}<\infty .
\end{equation}
Consequently there is a bounded nonnegative function~$\wg(d)$, nondecreasing and tending to zero at zero, with~$\wg(0)=0$, $\wg(2d)\le2\wg(d)$ near zero, such that
\begin{align}
 q(s,t,\zeta)&\le C\big(s^{1/3}+s |t-t_0|^2\wg(|t-t_0|)\big),\label{targetq}\\
 \merr(d)&\le d^2\wg(d).\nonumber
\end{align}
Here~$t\in I_0$ and~$d$ is sufficiently small.
\end{prop}

\begin{proof}
Write~$L_K=\limsup_{s\to\infty}Q_K(s)/s^{1/3}$. If~\eqref{uniformL} fails, take~$K\to\infty$ with~$L_K\to\infty$, allowing infinite values. At each fixed~$K$ with~$L_K=\infty$, take arbitrarily large running maxima of~$Q_K(n)/n^{1/3}$ so this ratio exceeds~$K$. They satisfy~\eqref{record} with~$\beta=1/4$. For finite~$L_K$ take arbitrarily large~$n$ with ratio at least~$L_K/2$. For all sufficiently large~$s$ depending on~$K$, we have~$Q_K(s)\le2 L_K s^{1/3}$, giving~\eqref{record} with~$C_0=4$ and~$\beta=1/4$ in that range. The finitely many smaller~$s$ satisfy the same inequalities once~$n$ is large since~$n^{1/3-1/4}\to\infty$. Lemma~\ref{diagonal} now gives a sequence with~$Q/n^{1/3}\to\infty$ satisfying Proposition~\ref{forced}, a contradiction.

Take~$C$ larger than the left side in~\eqref{uniformL}, enlarged if necessary for the central slope at every integer length by~\eqref{initq}. For each integer~$K$ there is~$s_K$ such that for~$s\ge s_K$,
\begin{equation}\label{fixedK}
 q(s,t,\zeta)\le\max(C s^{1/3},s |t-t_0|^2/K^2)
\end{equation}
by~\eqref{envelope}. For all~$s$ and all slopes in~$I_0$ the same conclusion for~$K=1$ holds after a further fixed increase of~$C$. At~$s<s_K$, if~$|t-t_0|\le s_K^{-1/3}$ the term~$s|t-t_0|^2$ is at most~$s^{1/3}$, so~\eqref{fixedK} holds there too. Hence the coefficient of~$s |t-t_0|^2$ in~\eqref{targetq} can tend to zero with~$|t-t_0|$. Explicitly take increasing~$s_K\to\infty$ and use the smallest applicable~$1/K^2$ for~$d\le s_K^{-1/3}$ and one otherwise. Enlarge it to dominate~$\merr(d)/d^2$, and use the same majorant~$\sup_{s\ge d}(d/s)\wg(s)$ as in Section~2. This gives the stated~$\wg$.
\end{proof}

We will use in particular that~\eqref{asym}--\eqref{nearq} hold with
\begin{equation}\label{natural}
 Q=n^{1/3},\quad W=n^{2/3},\quad \beta=1/3,\quad
 |t-t_0|\le H n^{-1/3}
\end{equation}
for each fixed~$H$, with constants independent of~$H$ for sufficiently large~$n$ depending on~$H$. Indeed~\eqref{fixedK} at all~$s$ for these slopes applies for~$K>H+M_1$ once~$n$ is large. Thus all the cell estimates above apply with the same constants on these windows.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:58:32</summary>

````text
<current_time_reminder>It is 2026-12-13 01:58:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:58:46*

````text
exec
let s=load("lattex"),o=load("outtex"),sub=eval("("+load('subsec')+")")
let z=sub(s,"\\subsection{Tails","\\section{The exceptional").replaceAll("d_0^{p_0}","d_0^2\\wg(d_0)").replaceAll("D^{p_0/2}s^{-p_0/6}","D s^{-1/3}\\sqrt{\\wg(Ds^{-1/3})}").replace("since~$p_0>2$","since~$\\wg$ tends to zero").replace("and the additional term from the slope change is smaller.","and the additional contribution from the slope change is bounded by~$C D^2 s^{-2/3}\\wg(D s^{-1/3})$ by doubling.")
z+=String.raw`\subsection{A lower bound at some lengths}

`+sub(o,"\\begin{lemma}\\label{start}","For~$1/6\\le\\beta").replace("\\cite[Section~2]{up}", "Section~2").replace("\\cite[(2.3)]{up}", "\\eqref{strict}").replace("Use~\\eqref{known} at~$Q=n^{1/3}$, $t=t_0$, $\\rho=1/3$ in Lemma~\\ref{compact}", "Use~\\eqref{natural} at~$t=t_0$ in Lemma~\\ref{compact}")
z+=String.raw`
\begin{prop}\label{lowerrec}
For some fixed integer~$K$ there are unbounded records, meaning integers~$n$ at which~$Q_K(n)n^{-1/8}$ attains the largest value so far. At all such sufficiently large records
\begin{equation}\label{big}
 c_1 n^{1/3}\le Q_K(n)\le C n^{1/3}.
\end{equation}
\end{prop}

\begin{proof}
For each~$K$ these records are unbounded by Lemma~\ref{start}, since the exponential norm dominates the standard deviation up to a constant. The upper bound follows from~\eqref{uniformL}. If the lower bound fails for every~$K$, then for each~$K$ there are arbitrarily large records at which~$Q_K(n)/n^{1/3}\le1/K$. These satisfy~\eqref{record} with~$\beta=1/8$ and~$C_0=1$, including the first inequality for large~$n$ by Lemma~\ref{start}. Taking~$K\to\infty$ in Lemma~\ref{diagonal} contradicts the lower bound in Proposition~\ref{forced}.
\end{proof}
`
await eval(load("pean"))(z)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:58:46</summary>

````text
<current_time_reminder>It is 2026-12-13 01:58:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:59:01*

````text
exec
let s=load("outtex"),sub=eval("("+load('subsec')+")")
let z=sub(s,"\\section{The limiting","\\paragraph{Nontriviality.}").replace("\\item The family cannot be equal almost surely to~$K$ everywhere.\n","")
.replaceAll("\\eqref{known}", "\\eqref{natural}").replaceAll("\\eqref{ass}", "\\eqref{C}")
.replaceAll("The term from~$p_0>2$ is negligible.", "The term from~$\\merr$ is negligible.")
.replaceAll("\\cite[(8.18)]{up}","\\eqref{cellerr}").replaceAll("\\cite[Lemma~9.1]{up}","Lemma~\\ref{compact}")
.replace("Corollary~2.2 of~\\cite{up}, in the form of its estimate (2.13)","Corollary~\\ref{freeapprox}, in the form of~\\eqref{stcompare}")
z+=String.raw`\end{proof}

`+sub(s,"\\section{Rigidity","\\begin{proof}[Proof of Theorem~\\ref{main}]")
.replace("All assertions of Proposition~\\ref{array} hold", "The three properties in Proposition~\\ref{array} hold")
.replace("We will show that~$G_{0,1}(0,0)$ cannot be deterministic.", "We will show that if~$G_{0,1}(0,0)$ is deterministic, the whole limit must equal~$K$.")
.replaceAll("\\cite[Lemma~8.2]{up}","Lemma~\\ref{cells}").replaceAll("\\cite[Lemma~9.1]{up}","Lemma~\\ref{compact}").replaceAll("\\cite[Lemma~2.1]{up}","Lemma~\\ref{directions}")
.replace("This follows from~\\eqref{known}, since~$hn\\,|t'-t_0|^{p_0}=o((hn)^{1/3})$ for each fixed~$h$.","This follows from~\\eqref{natural} at length~$hn$ for each fixed~$h$.")
.replace("The return cost~$G_{0,1}(0,0)$ has strictly positive variance.","If the return cost~$G_{0,1}(0,0)$ is deterministic, then almost surely~$D_{u,v}(x,y)=K_{v-u}(x,y)$ for all~$u<v$ and~$x,y$.")
.replace("Otherwise Lemmas", "Under this hypothesis Lemmas")
.replace("This contradicts Proposition~\\ref{array}.","")
text(z.split("\n").filter(l=>l.includes("cite")||l.includes("p_0")||l.includes("known}")||l.includes("contradicts Proposition")))
await eval(load("pean"))(z)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

[]

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:59:01</summary>

````text
<current_time_reminder>It is 2026-12-13 01:59:01 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 01:59:06 UTC

The shorter-length estimates are now uniform. The proof lets the slope window grow after taking the large-distance limit, which avoids assuming a power rate for the Taylor remainder. I’m checking the last step that transfers a lower bound from some nearby slope to the prescribed endpoint.

*Tool call — 2026-12-13 01:59:29*

````text
exec
let s=load("lattex"),sub=eval("("+load('subsec')+")")
await eval(load("pean"))(String.raw`
\section{Excluding deterministic limits}

Fix~$K$ and the records of Proposition~\ref{lowerrec}. The letter~$K$ here denotes the window parameter in~\eqref{star}, and~$K_r$ always denotes the deterministic quadratic cost in~\eqref{Duv}.

\begin{lemma}\label{nodet}
Suppose~$n\to\infty$ is a sequence along which the limiting family of Proposition~\ref{array} is obtained. If there are records~$m$ on this sequence with~$m/n\to r\in(0,\infty)$, then the limiting family cannot be almost surely equal to the deterministic quadratic costs.
\end{lemma}

\begin{proof}
At length~$m$ take~$t_m,\zeta_m$ realizing at least half the supremum in~\eqref{star}. By~\eqref{big} and the constraint in~\eqref{star}, $|t_m-t_0|\le C_K m^{-1/3}$. Pass to a subsequence so that~$(t_m-t_0)n^{1/3}$ converges to a finite number~$b$. By the moving-time assertion in the proof of Proposition~\ref{array}, the normalized reduced cost field at this duration converges to~$D_{0,r}$. The change to~$\zeta_m$ subtracts the linear function~$2ab(y-x)-a r b^2$ in the limit by~\eqref{tilt} at the central slope. The free flat minimum with the new tilt converges as well, by~\eqref{coerc}--\eqref{moment} at reference length~$m$. If the whole family equaled the deterministic quadratic costs, both errors in~\eqref{scale} defining~$q(m,t_m,\zeta_m)$ would tend to zero in probability in units~$m^{1/3}$. Indeed the limiting tilted minimum is zero by completing the square, and the deterministic point correction is precisely the shape correction by~\eqref{C}. Both errors have bounded exponential moments of every fixed order in these units by Lemma~\ref{cells} and~\eqref{natural}. Thus~$q(m,t_m,\zeta_m)=o(m^{1/3})$, contradicting~\eqref{big}.
\end{proof}

\begin{prop}\label{gaps}
The ratios of consecutive records in Proposition~\ref{lowerrec} are bounded.
\end{prop}

\begin{proof}
Otherwise take consecutive records~$l<m$ with~$l/m\to0$, and put~$n=\lfloor m/2\rfloor$. By the absence of records between them,
\[
 q(n,t_0,\zeta)\le Q_K(n)\le (n/l)^{1/8} Q_K(l)
      \le C(n/l)^{1/8}l^{1/3}=o(n^{1/3})
\]
for the central support~$\zeta$. Thus on a subsequence from Proposition~\ref{array}, $D_{0,1}(0,0)=0$ almost surely, since the rounding contribution to the difference between the norm and its linear support is bounded. Use Proposition~\ref{det} with velocity zero. It gives the deterministic quadratic family, contradicting Lemma~\ref{nodet} with~$m/n\to2$.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{main} under~\eqref{gap}]
The upper bounds follow from~\eqref{mtail} and~$\E T\ge\mu$. If the lower bound in~\eqref{two} failed there would be a sequence with~$(y-nt_0)n^{-2/3}\to b$ finite and~$n^{-2/3}\Var T(0,(n,y))\to0$. By Proposition~\ref{array}, after extracting, the normalized cost with the plane subtracted converges to~$D_{0,1}(0,b)$. This variable must be deterministic, by tightness and convergence of the variances to zero. Then~$G_{0,1}(0,0)=D_{0,1}(0,b)-ab^2$ is deterministic as well, so Proposition~\ref{det} gives the deterministic quadratic family. Take the last record~$m$ at or before~$n$. By Proposition~\ref{gaps} a further subsequence satisfies~$m/n\to r\in(0,1]$. This contradicts Lemma~\ref{nodet}.
\end{proof}

`+s.slice(s.indexOf("\\section{The exceptional")))
await eval(load("epedit"))("peano.tex",s=>s.replace(",\\nonumber\\label{scale}",".\\label{scale}").replace("\\label{small}\n \\int_\\R \\E L_R", "\\label{smallrisk}\n \\int_\\R \\E L_R").replaceAll("\\eqref{small}","\\eqref{smallrisk}"))
await eval(load("compileEP"))("peano")
await eval(load("ep"))("python3 checks/inspect_growth.py peano.tex | head -8")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.8 seconds
Output:



Pages:           36
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
414:LaTeX Warning: Label `two' multiply defined.
618:Overfull \hbox (36.81792pt too wide) in paragraph at lines 1160--1161
640:LaTeX Warning: There were multiply-defined labels.

peano.tex ab9748e6763bf0d097f7d1650ff8d7bbfa0995257e472e95ecc0b7d6e6ffc213
inventory 125543 1204
missing [] multiple [('two', 2)]
cites Counter({'AB': 6, 'ADH': 2, 'RSZZ': 1, 'two': 1, 'AB,ABI': 1, 'vBK,Mar': 1, 'AD': 1, 'BK': 1, 'DCTT': 1, 'Mar,ADH': 1})
markers ['draft', 'Proposed', 'draft', 'gap', 'gap', 'gap', 'gap', 'gap', 'draft', 'gap', 'gap', 'gap', 'proposed', 'proposed', 'proposed', 'proposed', 'proposed', 'proposed', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'open', 'open', 'open', 'open', 'open', 'gap', 'draft', 'draft']
63-76 \section{Results} 
77-108 \begin{thm}\label{main} W C gap mainpoint diag
109-115 \begin{thm}\label{increments} W C gap

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:59:31</summary>

````text
<current_time_reminder>It is 2026-12-13 01:59:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:59:35*

````text
exec
await eval(load('ep'))("grep -nE '\\{two\\}|\\\\label\\{small|p_0|\\[Section|\\[Lemma|\\[Proposition|\\\\delta|~\\$A\\\\to|Section~[0-9]|\\{ass\\}|\\{record\\}|\\{known\\}' peano.tex | cut -c1-245; sed -n '617,638p' checks/build/peano.log")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

73:This follows from the assumption (Curv) in~\cite[Lemma~2.1]{AB}. The existence of such curvature is a separate problem.
88: c_L n^{2/3}&\le\Var T(0,(n,y))\le C_L n^{2/3},\label{two}\\
117:The profile of spatial covariances in the work of Rassoul-Agha, Shen, Zhang and Zheng~\cite{RSZZ} suggested studying the difference on the left of~\eqref{inc} as the separation increases by one. We use the integrated minimum of the two costs
139:Here are the classical inputs under~\eqref{W}, in the form recalled in~\cite[Section~2]{AB}. Uniformly in~$x,y$ with~$r=|x-y|\ge1$,
147:For some~$c_1>0$, the probability of a self-avoiding path from a given vertex with~$k\ge l$ edges of total cost at most~$c_1 k$ is at most~$C e^{-c_1 l}$, by Kesten's bound as in~\cite[Section~2]{AB}. In particular bounded passage-time balls
240:\begin{equation}\label{two}
335:\section{A small change of the weights}\label{small}
521:We continue with~$n,t,\zeta$ as in Theorem~\ref{increments}, with fixed~$\alpha,L$ and sufficiently large~$n$. Use the tests in Section~2 together with Lemma~\ref{erase}. A vertex is regular above~$l$ if it passes the tests at all dyadic rad
568:\begin{equation}\label{smallrisk}
662:on a fixed small closed neighborhood of~$t_0$. Here and below we take this neighborhood small enough for~\eqref{vcoerc}--\eqref{grad}. To see~\eqref{initq}, for~$|z|\le C s$ use~\eqref{basic}, the support inequality and the elementary bound~
853:for large~$n$, uniformly in~$r$. Indeed choose a slightly smaller continuity point of probability strictly greater than~$p^2$, and use the modulus in probability of the flat fields at zero. If the two chosen geodesics on~\eqref{meetingprob} 
876:\begin{equation}\label{record}
892:Equations~\eqref{envelope} and~\eqref{record} give~\eqref{nearq} with~$\max(4,C_0)$ independent of~$M_1$. This proves all assertions.
909:Write~$L_K=\limsup_{s\to\infty}Q_K(s)/s^{1/3}$. If~\eqref{uniformL} fails, take~$K\to\infty$ with~$L_K\to\infty$, allowing infinite values. At each fixed~$K$ with~$L_K=\infty$, take arbitrarily large running maxima of~$Q_K(n)/n^{1/3}$ so thi
915:by~\eqref{envelope}. For all~$s$ and all slopes in~$I_0$ the same conclusion for~$K=1$ holds after a further fixed increase of~$C$. At~$s<s_K$, if~$|t-t_0|\le s_K^{-1/3}$ the term~$s|t-t_0|^2$ is at most~$s^{1/3}$, so~\eqref{fixedK} holds th
954:We give the usual covariance argument with the tube width supplied by the upper bound. Let~$T_n$ denote the indicated cost, and fix a self-avoiding geodesic~$\pi$. Take~$v>\Tmin$ of positive upper tail as in~Section~2, so that increasing eve
973:For each~$K$ these records are unbounded by Lemma~\ref{start}, since the exponential norm dominates the standard deviation up to a constant. The upper bound follows from~\eqref{uniformL}. If the lower bound fails for every~$K$, then for each
1160:The upper bounds follow from~\eqref{mtail} and~$\E T\ge\mu$. If the lower bound in~\eqref{two} failed there wo
… [1373 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:59:35</summary>

````text
<current_time_reminder>It is 2026-12-13 01:59:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:59:45*

````text
exec
await eval(load("epedit"))("peano.tex",s=>s.replace(String.raw`\begin{equation}\label{two}`,String.raw`\begin{equation}\label{starts}`)
.replace(String.raw`If the lower bound in~\eqref{two} failed there would be a sequence with~$(y-nt_0)n^{-2/3}\to b$ finite and~$n^{-2/3}\Var T(0,(n,y))\to0$.`,String.raw`Failure of the lower bound in~\eqref{two} would give a sequence satisfying
\[
  (y-nt_0)n^{-2/3}\to b\in\R,\qquad n^{-2/3}\Var T(0,(n,y))\to0 .
\]`)
.replace(String.raw`$s_K\to\infty$`,"$s_K\\to\\infty$")
.replace("there are records~$m$ on this sequence","there are associated record lengths~$m=m(n)$")
)
await eval(load("compileEP"))("peano")
await eval(load("epfreeze"))("peano",1)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.1 seconds
Output:


Pages:           36
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

peano-v1.tex ecd2a6fbe9705870bd732231fc749f1fd9cd88f6b7c03f38f3a18a16fd9616c3
inventory 125561 1207
missing [] multiple []
cites Counter({'AB': 6, 'ADH': 2, 'RSZZ': 1, 'two': 1, 'AB,ABI': 1, 'vBK,Mar': 1, 'AD': 1, 'BK': 1, 'DCTT': 1, 'Mar,ADH': 1})
markers ['draft', 'Proposed', 'draft', 'gap', 'gap', 'gap', 'gap', 'gap', 'draft', 'gap', 'gap', 'gap', 'proposed', 'proposed', 'proposed', 'proposed', 'proposed', 'proposed', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'open', 'open', 'open', 'open', 'open', 'gap', 'draft', 'draft']
63-76 \section{Results} 

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:59:47</summary>

````text
<current_time_reminder>It is 2026-12-13 01:59:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 01:59:51*

````text
exec
await eval(load("ep"))("cat checks/peano-v1.inventory | tail -52 | cut -c1-142; sed -n '68,75p;651,658p;896,907p' peano.tex; grep -n 'p_\\|rho\\|\\\\beta' peano.tex | tail -15 | cut -c1-125")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

266-278 \begin{lemma}\label{planar} V planbd
279-301 \begin{prop}\label{shift} shiftbd crude
302-305 \section{Erasing exceptional events} 
306-334 \begin{lemma}\label{erase} erasebox ctimes fixedpath event erasest erase
335-336 \section{A small change of the weights}\label{small} 
337-340 \subsection{The exploration and its likelihood ratio} shift
341-360 \begin{lemma}\label{likelihood} lik
361-368 \begin{lemma}\label{nouse} 
369-387 \subsection{Where to make the change} directions stripshape
388-409 \begin{lemma}\label{drop} directions testtube stripshape strict gain
410-418 \subsection{Counting at an absolute cost level} 
419-441 \begin{prop}\label{last} gain kept nouse label crude
442-443 \section{Proof of the spatial estimate} 
444-454 \begin{prop}\label{poly} increments params bad
455-469 \paragraph{Near the terminal face.} vcoerc planar ctimes
470-481 \paragraph{Regular centers away from the terminal face.} last label planar ctimes lik likelihood erase
482-495 \paragraph{Iteration.} crudeJ jrec Jpoly increments shiftbd bad erase W inc
496-518 \section{An exponential estimate using disjoint paths}\label{bk} main gap BK basic
519-536 \section{Geometry on the two sides of a contact} increments erase rough eraserest firstJ
537-561 \begin{lemma}\label{cone} rough vcoerc ang shape directions
562-565 \section{Moving the lower source down} shift
566-585 \begin{lemma}\label{loss} cone eraserest erase firstJ smallrisk
586-593 \subsection{The gain at a change of type} 
594-650 \begin{prop}\label{separate} meet vcoerc ang eraserest loss cone gap rough shape strictB band shift increase
651-690 \section{Tracking a family of slopes}\label{scales} vcoerc grad initq basic gap asym C rem
691-694 \subsection{Connection bounds} 
695-719 \begin{lemma}\label{connect} nearq rect fixedpath C grad rem connectub
720-768 \begin{lemma}\label{cells} connect nearq grad rem detex linearcost coerc decay onepar BK moment cellerr fixedpath
769-775 \section{Identification of the scale}\label{limit} 
776-806 \begin{lemma}\label{compact} cellerr kin freeapprox asym connect coerc moment tube field tilt
807-832 \begin{lemma}\label{constant} initq moment nearq stcompare fixedpath pressure coerc flimit scale kin cells witness
833-859 \begin{prop}\label{forced} asym nearq witness increments tube coerc compact constant meetingprob separate increase moment
860-873 \section{Selecting lengths and directions}\label{records} nearq initq
874-894 \begin{lemma}\label{diagonal} star forced initq asym envelope record nearq
895-924 \begin{prop}\label{uniform} uniformL record diagonal forced initq envelope fixedK targetq asym nearq
925-943 \subsection{Tails on the natural scale} mtail targetq connect detex linearcost grad decay BK post cells fixedpath mainpoint gap
944-945 \subsection{A lower bound at some lengths} 
946-964 \begin{lemma}\label{start} natural compact strict covedge
965-975 \begin{prop}\label{lowerrec} start uniformL record diagonal
… [4025 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 01:59:51</summary>

````text
<current_time_reminder>It is 2026-12-13 01:59:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:00:08*

````text
exec
await eval(load('epfile'))("checks/peano-check.md",String.raw`# Positive Peano curvature, first pass
Own review only, no subagents. v1 inventory. No open flaw found in first pass. Combined manuscript built as peano.tex from lattice v2 and outward v2, replacing power remainder by little o, new Section 12 record argument; check dependency order and variable renamings fully in later self-review. Changes:
* Conditions W, C quadratic Peano with a>0, gap except critical upper. Remainder majorant e doubles with factor 8, e=o(d²). Secants length sqrt(e) at t yield support derivative error O(sqrt(e)), angular excess via g'' expansion at t0. Backwards induction angle error multiplies 1+ε with 1+ε<2^η for dyadic steps needed for both local cone lemmas, so no power remainder. 
* Sections 10–11 conditional comparison assumes n^β≤Q≤Cn^.55, D≤Cn^−α, n e(D)=o(Q), q(s,t',ζ')≤C(s/n)^β Q for s≤n, |t'−t|≤Mθ every fixed M same C as in lattice. Tilt expansion uses ζ_v tested at (1,t+vθ) before expanding, so no D×o(D) loss. Lemma 11.2 nonconstant flat when q≥Q/2 pressure. Proposition 11.3 forces Q≈n^1/3 via old lattice upper contact and outward lower meeting for nonconstant flat limit. 
* Q_K(s) sup q with sD²≤K² q. Single selection Lemma 12.1 gives q(s,t',ζ')≤max(Q_K(s),sD'²/K²) at all slopes, then uniform C Q_s as K→∞ diagonal and D≤Kθ; allow n large enough for n e(D)≤Q/K and D≤n^-1/5. Arbitrarily large limsup Q_K(s)/s^1/3 (even infinite) contradicted by near limsup or running maxima with β=1/4 absorbing finite initial scales for each K. Then E s^1/3+o(sD²) and uniform C in every fixed M s^{-1/3} window as n→∞. Tails via e≤ω d² and step variable. β=1/8 lower records for each K unbounded by seed sd≥n^1/6. Some K all sufficiently large record Q_K(n)≥c_Kn^1/3 else diagonal contradiction. Gaps excluded via n=m/2 central q=o(n^1/3) with next record m; rigidity forces K everywhere even at duration2 contradicts q_K(m) and uniform all parameter exp moments. Main theorem lower limit at arbitrary n via last record. 
* Compile clean, no missing/duplicate refs. Need later readthrough. 
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:00:08</summary>

````text
<current_time_reminder>It is 2026-12-13 02:00:08 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:00:12 UTC

The [combined 36-page proof](/home/scott/FPP-exponents/endpoint/peano.pdf) now builds cleanly. It proposes \(\operatorname{Var} T\asymp n^{2/3}\) throughout an \(O(n^{2/3})\) transverse window under a positive quadratic expansion with an \(o(v^2)\) remainder and the strict gap above the minimum possible path cost. I’ll continue testing the argument and working on directions without that expansion.

<details><summary>Reasoning summary — 2026-12-13 02:00:31</summary>

**Testing curvature-dependent prefactors**

**Checking curvature preservation**

</details>

*Tool call — 2026-12-13 02:00:36*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`Idea consider finite strip mean m_n(t)=E d(0,(n,[nt])). Exact Monge + spatial stationarity implies convex in vertical displacement j integer. Want prove m_n''≥c n as distribution in t (discrete second ∆²_j≥c/n), perhaps preserved under min-plus composition of independent slabs via stationary flow lifting. Moment of cost Monge measure via expected number of disjoint geodesics with different endpoints (cross slack) of order 1/n. Deterministic Hopf-Lax sees curvature harmonic under chain. Need derive quantitative lower for composition via random shear of layers.
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:00:36</summary>

````text
<current_time_reminder>It is 2026-12-13 02:00:36 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:00:58</summary>

**Formulating the Monge map**

</details>

<details><summary>Reasoning summary — 2026-12-13 02:01:02</summary>

**Using same tilt dynamics**

</details>

<details><summary>Reasoning summary — 2026-12-13 02:01:16</summary>

**Exploring susceptibility alignment**

**Bounding path-deviation rewards**

</details>

*Tool call — 2026-12-13 02:01:21*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`Dual h(p) = sup E[b_x] stationary curl-free gradients b dominated by τ with E b_y=p. To prove desired semiconvexity, construct shift of stationary p-potential B by δ(y−t_px) uncalibrated. Saturated edges define coalescing tree, so may shift constant along subtree streams, corrector horizontal loss δ² target. Alternative h shift via maximizing δ times displacement−slack along B calibration, need entropy drift control. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:01:21</summary>

````text
<current_time_reminder>It is 2026-12-13 02:01:21 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:01:42</summary>

**Examining convexity-based matching**

**Deriving exponent scaling estimates**

</details>

*Tool call — 2026-12-13 02:01:45*

````text
exec
text((await tools.exec_command({cmd:"pwd; du -sh /home/scott/FPP-exponents/endpoint/checks; git -C /home/scott/FPP-variance status --short"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

/home/scott
15M	/home/scott/FPP-exponents/endpoint/checks

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:01:46</summary>

````text
<current_time_reminder>It is 2026-12-13 02:01:46 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:01:49 UTC

I’m testing what happens if the shape is flatter than quadratic at some scales. The current proof then predicts a wider transverse window. To see whether that’s a real obstruction, I’ll try to express the fluctuation estimate directly in terms of finite-scale second differences, without assuming a power law for the shape.

<details><summary>Reasoning summary — 2026-12-13 02:02:05</summary>

**Developing general q–R bound**

**Extending support bound B**

</details>

<details><summary>Reasoning summary — 2026-12-13 02:02:19</summary>

**Defining scaled threshold R_A**

**Defining R_A,x threshold**

</details>

<details><summary>Reasoning summary — 2026-12-13 02:02:31</summary>

**Checking tail-bound regimes**

**Checking far-regime summation**

</details>

<details><summary>Reasoning summary — 2026-12-13 02:02:42</summary>

**Checking the radius scaling**

**Bounding the radius envelope**

</details>

*Tool call — 2026-12-13 02:03:21*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`2026-12-13 02:05 BREAKTHROUGH general width upper at arbitrary strict convex direction. For (U) + strictly convex shape (hence by ABG automatically for ν{m}<1/2) no differentiability needed; all t, all n. Let f_t(u)=.5(g(t+u)+g(t−u))−g(t)≥0. For A≥1, real s>0 solve R=R_A(s,t)>0 by f_t(R²/(A²s))=R/s, i.e. R²=A² w_s(R). monotone, R≥c A², ≤C(A²+A√s) on compact t. B_A(s,t)=sup_{1≤m≤s}(s/m)^ρ R_A(m,t) with 0<ρ<1/2. Target P(|T−μ|>B_{C x}(n,t))≤e^-x, all x≥1. ⇒ error ≤C x² B_1, sd ≤C B_1, beyond fixed scales can amplify. At power f≥c u^p gives B_1≤C n^{(p-1)/(2p-1)} if ρ≤exponent, incl both sides of 1/3. 
Proof adapt support.tex (new broad theorem scales.tex). Properties for r≥1: R_A(rs,t)≤√r R_A(s,t), at increased A'=r^α A with α<.5, R_A'(rs,t)≤r^{.5+α} R_A(s,t) by candidate satisfies f_t(r'²/(...) ) ≥ r'/rs. R_A monotone s and A. R_{bA}/R_A∈[b,b²] for b≥1. B applies s^ρ growth lower. Slope t' shift d, f_{t'}(v)≥c f_t(v/2) if v≥5d (convex monotonicity both sides through t,t', symmetric lower like support.tex). Then R_A(s,t')≤C(R_A(s,t)+A√(s d)), B analog since ρ≤.5. B_A'(s,t) ≤C r^γ B_A(n,t) when s=rn≥n, A'=r^α A, α=.5−.75ρ, γ=max(.5+α, 2α+ρ)=1−ρ/2<1: for m in [r,s] scale down to m/r. For m≤r use bound C(A'²+A'√m) times (s/m)^ρ ≤C r^γ B_A(n) via B≥c A²n^ρ. 
Record a(n) minimal A≥1 giving tail threshold B_{Ax}(n,t) for all |t|≤2 integral targets all x≥1. a(n)≤ C n^{1/4−ρ/2}√log via coarse, select regular records n with A=a(n)→∞, a(s)≤A max(1,(s/n)^α) α=.5−.75ρ. t may tend edge |t|=2, choose over directions normalized by symmetry |t|≤1 and allow slopes ≤2 by swapping coords with constant via comparing R in two charts or take taper ambient n penalty |t| near boundary. Witness failure at t,x with Q=B_{A x}(n,t), P>|cQ|>e^−x via ratio b². Q≥c(Ax)² n^ρ implies x=o(n), Q=o(n) by basic. Uniform strict convexity gives u→0, limiting p exposes ray, |p|<μ_v. w=nu where f_t(u)=Q/n obeys w≤Q²/(Ax)², w=o(n). 
Pair estimate: shortened or lengthened s=rn positive integer, t'=t+u y/r, |t'|≤2. D=|t'−t|. B_{a(s)v}(s,t') ≤ C Q max(v/x,(v/x)²) [P(r)+max(1,r^α)√|y|], P(r)=r^ρ (r≤1), r^γ (r≥1), via A x√(sD) ≤ A x√(w|y|)≤Q√|y|. Thus connector errors ≤C a^ρ B(v/x), rounding O(1/s) costs C A x ≤ C Q s^ρ/n^ρ. Large x→∞ excluded via k-space/time cutoff as in support with B(v/x)=max(z,z²): exponents ≥k^{ρ/2} by inverted linear-small or sqrt-large, caps M^γ. x bounded use support §§5-8 exactly incl vertical asym penalties when Q/w bounded below. For far |wy|>c n use deterministic support gap ≥c(n+|wy|) since limiting strictly convex, no need n(Q/w)^2 growth. Aggregate tail ∼sqrt(1+|Y-X|)(v/x)^2 gives summable exp(−c(1+|Y-X|)^{1/4}). 
Boundary directions resolved via unimodular swap at record. Select a(n) for slopes |t|≤2. Any failure near edge swap axes and choose new n'=n|t|∈[n,2n], t'=sgn t/|t| or reciprocal with reflection, Q≈B_{A x}(n',t'), a(s)≤C A max(1,(s/n')^α). Need prove comparable f_{1/t}(v)≈f_t(C v) on bounded slope away zero by homogeneity: subtract common support, scale (v near 0) positive sides mapped to opposite; then R swap comparable, B same. Or simply for neighboring slopes up to 3, use swap to invoke a(s') with comparable s', pair estimate via same comparability. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:03:21</summary>

````text
<current_time_reminder>It is 2026-12-13 02:03:21 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:03:30 UTC

I have a candidate upper bound for every direction of a strictly convex shape. It uses the actual second differences at finite scales. It recovers \(n^{1/3}\) when those differences are at least quadratic and gives an explicit weaker estimate where they’re smaller. I’ll check the scale selection and the change of coordinates at steep slopes.

<details><summary>Reasoning summary — 2026-12-13 02:03:48</summary>

**Exploring BKS record bounds**

**Analyzing R_A tail bootstrap**

</details>

<details><summary>Reasoning summary — 2026-12-13 02:03:54</summary>

**Refining upper-tail bounds**

</details>

*Tool call — 2026-12-13 02:03:59*

````text
exec
await eval(load('epfile'))('checks/shape.md',String.raw`Simplify choose α=1/4−ρ/4 >1/4−ρ/2 from crude a(n). Then for s≥n, B_A(s)≤√r B_A(n) by split m≤n or m≥n. Use A'=r^α A ⇒ B_A'(s)≤ r^{2α+1/2} B_A(n) via intensity ratio; γ=1−ρ/2. For t near ±2 just use pair estimate up to slope 3 by swapping axes and reflection with B_A(s,t')≈B_A(s',1/t'), s'∼s and a(s')≤C Amax(1,r^α), no swapping record. Limiting strict convexity plus exposed ensures vertical Gap p in original vertical all t. ν{m}<1/2 exp moment sufficient via ABG.
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:03:59</summary>

````text
<current_time_reminder>It is 2026-12-13 02:03:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:04:05*

````text
exec
store("suptex",await eval(load("readEP"))('support.tex'))
store("scalen",`async t=>await eval(load("epfile"))('scales.tex',t)`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:04:05</summary>

````text
<current_time_reminder>It is 2026-12-13 02:04:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:04:36*

````text
exec
let s=load("suptex")
let t=s.slice(0,s.indexOf("\\noindent This draft"))
.replaceAll("Planar passage times at directions with a quadratic second difference","A shape-dependent bound for planar lattice passage times")
.replace("Quadratic second differences and lattice passage times","A shape-dependent bound on the square lattice")
.replace(String.raw`The fluctuation scale at directions with\\a quadratic lower bound on second differences`,String.raw`A shape-dependent fluctuation bound\\for planar lattice first-passage percolation`)
t+=String.raw`\noindent This draft proposes an upper bound in all directions at once for planar lattice passage times. The scale in the bound is defined directly from the time constant by inverting symmetric second differences. Strict convexity suffices for the argument. In particular no power lower bound on the second differences is imposed. The result gives a power improvement on the diffusive scale wherever the second differences admit a power lower bound, and the one-third power in particular at a quadratic lower bound. We use the comparison of ordered starting offers proved in the companion note~\cite{cor}.

\section{Results}

The unoriented nearest-neighbor edges of~$\Z^2$ have independent weights with common law~$\nu$ on~$[0,\infty)$. Put~$\Tmin=\inf\operatorname{supp}\nu$ and assume
\begin{equation}\tag{U}\label{W}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\Tmin=0,\\
  \nu(\{\Tmin\})<\vec p_c &\text{if }\Tmin>0 .
 \end{cases}
\end{equation}
The thresholds are those for ordinary and oriented bond percolation on~$\Z^2$. Write~$T(x,y)$ for the minimum path cost, $\mu$ for the time constant norm and~$g(t)=\mu(1,t)$. Assume that
\begin{equation}\tag{S}\label{S}
 \text{the unit ball of }\mu\text{ is strictly convex.}
\end{equation}
In particular the hypotheses hold for \emph{every law with an exponential moment and~$\nu(\{\Tmin\})<1/2$}, by Theorem D of the preprint~\cite{ABG} and the two percolation thresholds. We use~$C,c_1,c_2,\ldots$ for positive constants that may change between uses, and the maximum norm for distances between lattice points.

For real~$s\ge1$ and~$t\in\R$ define
\begin{equation}\label{f}
 d_t(u)=\tfrac12(g(t+u)+g(t-u)-2g(t)),\qquad
 s\,d_t\big(R(s,t)^2/s\big)=R(s,t),\qquad R(s,t)>0.
\end{equation}
This equation has a unique positive solution. Thus at transverse displacement~$R^2$ the symmetric difference in cost of the two ends of a chord of longitudinal length~$s$ is~$R$ in the convention of~\eqref{f}. To account for smaller scales set, for any fixed~$0<\rho<1/2$,
\begin{equation}\label{base}
 B(s,t)=\sup_{1\le m\le s}(s/m)^\rho R(m,t).
\end{equation}

\begin{thm}\label{main}
Assume~\eqref{W} and~\eqref{S}. For all~$n\ge1$ and~$nt\in\Z$ with~$|t|\le2$, and~$x\ge1$,
\begin{equation}\label{goal}
 \PP\left(\left|T(0,(n,nt))-n g(t)\right|> C x^2 B(n,t)\right)\le e^{-x}.
\end{equation}
Here~$n$ is integral. In particular, uniformly in these directions,
\[
 \operatorname{sd}T(0,(n,nt))+\E T(0,(n,nt))-n g(t)\le C B(n,t),
 \qquad B(n,t)=o(\sqrt n).
\]
Constants can depend on the law and~$\rho$.
\end{thm}

\begin{cor}\label{powers}
Suppose for some~$|t_0|\le1$, $p>1$ and~$c_0>0$ that
\begin{equation}\label{power}
 d_{t_0}(u)\ge c_0 u^p \quad\text{for all sufficiently small }u>0 .
\end{equation}
With~$\chi=(p-1)/(2p-1)$, under the same law and shape hypotheses, for all~$n,t$ as in Theorem~\ref{main},
\begin{equation}\label{pp}
 \operatorname{sd}T(0,(n,nt))+\E T(0,(n,nt))-n g(t)
 \le C\big(n^\chi+\sqrt{n|t-t_0|}\big) .
\end{equation}
In particular this gives the bound~$C_H n^\chi$ throughout~$|nt-nt_0|\le H n^{2\chi}$. The case~$p=2$ gives~$\chi=1/3$ and~$2\chi=2/3$.
\end{cor}

There is also a version of~\eqref{pp} in terms of just one second difference at each~$n$. Indeed the proof below gives~$R(m,t)\le\min(R(n,t),C\sqrt m)$ for~$1\le m\le n$, $|t|\le2$. Thus
\begin{equation}\label{single}
 B(n,t)\le C n^\rho R(n,t)^{1-2\rho}
\end{equation}
by interpolation, with no regularity assumption on the dependence of~$R$ on length.
`
await eval(load("epfile"))('scales.tex',t,'>')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:04:36</summary>

````text
<current_time_reminder>It is 2026-12-13 02:04:36 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:04:40 UTC

The scale calculation gives a useful formula. If the symmetric second difference is bounded below by \(c|v|^p\), the candidate fluctuation exponent is \((p-1)/(2p-1)\). It gives \(1/3\) at \(p=2\). I’m checking the more general estimate, which uses the measured second differences themselves and doesn’t require any fixed power.

*Tool call — 2026-12-13 02:05:19*

````text
exec
await eval(load("scalen"))(String.raw`
\paragraph{Strategy.}
In~\cite{sup} we used the endpoint comparison of~\cite{cor} with a power bound on the second differences, building on the problem in~\cite{AB}. We need that comparison at a transverse scale~$w$ much smaller than the square of a candidate fluctuation scale~$Q$. We choose~$w$ by the rule~$n d_t(w/n)=Q$. If~$Q$ is much larger than~$R(n,t)$ then~$w\ll Q^2$ by convexity. There is a difficulty when comparing to a slightly different slope at a shorter length. The new shape might be much flatter. We vary the equation defining~$R$ itself as we increase the candidate scale. The resulting family is stable under exactly the changes of slope required by the proof.

We give the argument in full except for the contact comparison. In a hypothetical sequence of failures of~\eqref{goal}, divide costs by~$Q$ after subtracting a linear function and use~$w$ as the unit of transverse position. Penalize the start and end heights and consider the minimum as a function of the two penalty centers. We show that its limiting value is deterministic and convex in the difference of the centers. Indeed, translating one of two competing families of paths costs little enough in expectation that the sum of the two penalty derivatives vanishes at a minimizing pair in the limit. The limit therefore depends only on the relative position of the centers. Restricting to independent, far apart transverse windows gives determinism. A planar crossing argument gives convexity. Finally we use long paths to bound the limiting value at equal centers, then join back to prescribed endpoints.

\section{Comparisons of scales}

For~$A\ge1$ and real~$s\ge1$ define the scales with an additional parameter by
\begin{equation}\label{qA}
 s\,d_t\big(R_A(s,t)^2/(A^2 s)\big)=R_A(s,t)>0,\qquad
 B_A(s,t)=\sup_{1\le m\le s}(s/m)^\rho R_A(m,t).
\end{equation}
Thus~$R_1=R$ and~$B_1=B$. All estimates in this section are uniform on~$|t|,|t'|\le 4$.

\begin{lemma}\label{scalelem}
The scales are well defined and satisfy
\begin{align}
 c_1 A^2\le R_A(s,t)&\le C(A^2+A\sqrt s),\label{roughR}\\
 R_A(s,t)\le R_A(r s,t)&\le\sqrt r\,R_A(s,t) &&(r\ge1),\label{timeR}\\
 r^\rho B_A(s,t)\le B_A(r s,t)&\le\sqrt r\,B_A(s,t) &&(r\ge1),\label{timeB}\\
 b B_A(s,t)\le B_{b A}(s,t)&\le b^2 B_A(s,t) &&(b\ge1),\label{amplitude}\\
 B_A(s,t')&\le C\big(B_A(s,t)+A\sqrt{s|t'-t|}\big).\label{shiftR}
\end{align}
In particular~$B(s,t)=o(\sqrt s)$ uniformly.
\end{lemma}

\begin{proof}
The even function~$d_t$ is convex, zero at zero, and positive elsewhere. It satisfies~$d_t(u)\le C u$ for~$u>0$ and~$d_t(u)\ge c_1u$ for~$u$ sufficiently large. Therefore the left side in the equation for~$R_A$, divided by the candidate value of~$R_A$, increases strictly and continuously from zero to infinity. The two linear bounds give~\eqref{roughR}. To prove~\eqref{timeR}, test the candidates~$R_A(s,t)$ and~$\sqrt r R_A(s,t)$ at length~$rs$, using~$d_t(u/r)\le d_t(u)/r$ for the first. Separating~$m\le s$ and~$s\le m\le rs$ in the supremum gives~\eqref{timeB}. Testing~$bR_A(s,t)$ and~$b^2 R_A(s,t)$ at parameter~$bA$ proves the analog of~\eqref{amplitude} for~$R_A$, which gives~\eqref{amplitude}.

For~$D=|t'-t|$, $u\ge5D$, one has
\begin{equation}\label{shiftf}
 d_{t'}(u)\ge\tfrac23 d_t(u-D).
\end{equation}
Subtract any supporting line to~$g$ at~$t$ to leave a nonnegative function~$g_*$. The larger of~$g_*(t'\pm u)$ is at least~$6g_*(t')$ by convexity on the ray from~$t$ through~$t'$ (automatic for~$D=0$). Their sum is at least~$2d_t(u-D)$ by monotonicity on either side of~$t$. Subtracting~$2g_*(t')$ gives~\eqref{shiftf}. Test~$C_0(R_A(s,t)+A\sqrt{s D})$ in~\eqref{qA} at~$t'$. The argument of~$d_{t'}$ is at least~$5D$ and at least~$C_0^2 R_A(s,t)^2/(A^2s)$. Since~$d_t$ grows at least linearly under dilation,~\eqref{shiftf} shows that the left side in~\eqref{qA} is at least the candidate when~$C_0$ is large. More explicitly, writing the candidate as~$k R_A(s,t)$ with~$k\ge C_0$, the left side is at least~$(8/15)k^2 R_A(s,t)$. This proves the shift estimate for~$R_A$. Take the supremum using~$\rho<1/2$ for~\eqref{shiftR}.

For each fixed~$\epsilon>0$, $d_t(\epsilon)$ has a positive minimum on the compact set of slopes by~\eqref{S}. Hence~$R(s,t)^2/s\to0$ uniformly by~\eqref{qA} and~\eqref{roughR}. Use~\eqref{single} to finish.
\end{proof}

\begin{proof}[Deduction of Corollary~\ref{powers} from Theorem~\ref{main}]
Take~$0<\rho\le\chi$. Substitution in~\eqref{f} using~\eqref{power} gives~$R(s,t_0)\le C s^\chi$, hence~$B(s,t_0)\le C s^\chi$. Apply~\eqref{shiftR} and integrate~\eqref{goal}.
\end{proof}

\begin{lemma}\label{swap}
For~$1\le|t|\le4$, the two scales~$B_A(s,t)$ and~$B_A(s,1/|t|)$ are comparable.
\end{lemma}

\begin{proof}
Reflect to take~$t>0$. By symmetry and homogeneity~$g(t)=t g(1/t)$. On~$1/4\le t\le4$, let~$L$ support~$g$ at~$t$. Then~$vL(1/v)$ for~$v>0$ extends linearly to a supporting line at~$1/t$. Thus, subtracting these lines, at~$v=1/t\pm u$ the nonnegative remainder equals~$v$ times the remainder at~$1/v$ in the original coordinates. For~$0<u\le1/8$ the two latter points are on opposite sides of~$t$, each at distance at least~$c_1 u$. Monotonicity of the remainders gives~$d_{1/t}(u)\ge c_2 d_t(c_1 u)$. The same form of inequality holds at larger~$u$ by the uniform upper linear bound and the uniform positive lower bound on~$d_{1/t}(u)/u$ there from strict convexity. Interchange~$t,1/t$ for the reverse bound. Testing fixed multiples of~$R_A(s,t)$ and~$R_A(s,1/t)$ now proves comparability by the same calculation as for~\eqref{shiftR}. This passes to the suprema.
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

<details><summary>Context added by the Codex harness — 2026-12-13 02:05:19</summary>

````text
<current_time_reminder>It is 2026-12-13 02:05:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:05:40*

````text
exec
let s=load("suptex"),sub=eval("("+load('subsec')+")")
await eval(load("scalen"))(sub(s,"\\section{Scales for","For~$s\\ge1$ and~$z\\ge1$")+String.raw`
At integral~$s$ let~$a(s)$ be the infimum of~$a\ge1$ for which, for every~$|t|\le2$ with~$st\in\Z$ and every~$x\ge1$,
\begin{equation}\label{trial}
 \PP\big(|T(0,(s,st))-s g(t)|>B_{a x}(s,t)\big)\le e^{-x}.
\end{equation}
This infimum is admissible by continuity in the parameter from~\eqref{amplitude} and continuity from below of probabilities. By~\eqref{basic} and~$B_{a x}(s,t)\ge c_1 s^\rho(a x)^2$ from the length one term, $a(s)\le C s^{1/4-\rho/2}\sqrt{\log(2+s)}$. We will show that~$a(s)$ is bounded, which implies~\eqref{goal} by~\eqref{amplitude}.

Suppose it is unbounded, and put
\[
 \alpha=\tfrac14-\tfrac{\rho}4,\qquad
 \gamma=\tfrac12+2\alpha=1-\tfrac{\rho}2<1.
\]
There are arbitrarily large records~$n$ with~$A=a(n)\to\infty$ such that
\begin{equation}\label{reg}
 a(s)\le A\max(1,(s/n)^\alpha)\qquad(s\ge1).
\end{equation}
Indeed, starting from any running maximum, maximize~$a(s)/s^\alpha$ at or beyond it, using decay at infinity. At such~$n$ take~$t,x$ witnessing failure with~$A/2$. Write
\[
 z=A x,\qquad Q=B_z(n,t).
\]
Since~$B_{z/2}(n,t)\ge Q/4$, for~$c_0=1/4$ this gives
\begin{equation}\label{fail}
 \PP(|T(0,(n,nt))-ng(t)|>c_0 Q)>e^{-x}.
\end{equation}
Take a subsequence so that~$t\to t_*$ with~$|t_*|\le2$. All limits below are through the record sequence.

\subsection{The symmetric transverse width}

Let~$u>0$ be the solution of
\begin{equation}\label{sym}
 d_t(u)=Q/n,\qquad w=nu,\qquad p=\frac{g(t+u)-g(t-u)}{2u}.
\end{equation}
We have
\begin{align}
 &x=o(n),\qquad Q=o(n),\qquad w=o(n),\nonumber\\
 &c_1 z^2 n^\rho\le Q,\qquad c_1 Q\le w\le Q^2/z^2,\qquad
 |p|+Q/w\le\mu(e_2).\label{width}
\end{align}
Indeed, by~\eqref{basic} and~\eqref{fail},
\[
 Q\le C\big(\sqrt n\log(2+n)+\sqrt{nx}+x\big).
\]
Together with~$Q\ge c_1 z^2 n^\rho$ this gives~$x=o(n)$ and~$Q=o(n)$. Strict convexity and~\eqref{sym} give~$u\to0$. The one-sided secants at~$t$ are~$p\pm Q/w$ and each has absolute value at most~$\mu(e_2)$. Finally~$Q\ge R_z(n,t)$, so monotonicity of the defining ratio for~\eqref{qA} gives~$n d_t(Q^2/(z^2 n))\ge Q$. This proves the claimed upper bound for~$w$.

`+sub(s,"In coordinates~$(r,y)$","For~$v>0$ define~$B(v)"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:05:40</summary>

````text
<current_time_reminder>It is 2026-12-13 02:05:40 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:05:43 UTC

The scale selection survives changes of slope and swapping the coordinate axes. The main point is that moving the slope by \(d\) can enlarge the candidate scale by at most a constant times \(\sqrt{nd}\), up to a fixed factor on the original scale. I’m now checking the probability estimates for paths that move well outside the central window.

*Tool call — 2026-12-13 02:06:01*

````text
exec
let s=load("suptex"),sub=eval("("+load('subsec')+")")
let z=String.raw`
Set~$B_*(v)=\max(v,v^2)$ for~$v>0$ and~$P_0(r)=r^\rho$ when~$0<r\le1$, $P_0(r)=r^\gamma$ when~$r>1$. For a fixed pair with displacement~$(r,y)$, $s=nr\ge1$ and absolute physical slope at most three, the error from~$\mu$ in units of~$Q$ is at most
\begin{equation}\label{pair}
 C B_*(v/x)P(r,y),\qquad
 P(r,y)=P_0(r)+\max(1,r^\alpha)\sqrt{|y|}
\end{equation}
except on an event of probability~$\le e^{-v}$, for~$v\ge1$. Indeed the physical slope is~$t'=t+u y/r$. By~\eqref{trial}, \eqref{reg}, before dividing by~$Q$, the threshold can be taken to be
\[
 C B_*(v/x)\,B_{z\max(1,r^\alpha)}(s,t').
\]
Here we used~\eqref{amplitude} in both directions. If~$2<|t'|\le3$ first swap the two coordinate axes and reflect, using~\eqref{trial} at length~$s|t'|$, then use Lemma~\ref{swap} and~\eqref{timeB}, \eqref{amplitude}. Now apply~\eqref{shiftR}. The first term with slope~$t$ is at most~$P_0(r)Q$ by~\eqref{timeB} and~\eqref{amplitude}. The second term uses
\[
 z\sqrt{s|t'-t|}=z\sqrt{w|y|}\le Q\sqrt{|y|}
\]
by~\eqref{width}. This proves~\eqref{pair}. In particular~$P(r,y)\le C r^\rho$ for~$0<r\le1$ and~$|y|\le C r$. Also~$P(r,y)\le C M^\gamma$ for~$1\le r\le C M$, $|y|\le C M$, $M\ge1$.

`
z+=sub(s,"Here are two useful consequences.","\\section{Large values")
.replaceAll("B(","B_*(")
.replaceAll("^{1/3}", "^\\rho")
.replaceAll("below two, since~$t\\to t_0$","below three, since~$|t|\\le2$")
.replaceAll("[-2,2]","[-3,3]")
.replace(/Indeed one may use the second term of~\\eqref\{Q\}[^]*?factor~\$B\$\./, String.raw`Indeed the additional term~$C/\sqrt w$ in~$P$ is at most~$C n^{-\rho/2}$ by~\eqref{width}, which alone is insufficient at the last scales. Use instead~\eqref{shiftR} before the last relaxation in~\eqref{pair}. For the additional slope~$O((na2^{-j})^{-1})$ the cost in units of~$Q$ is at most~$C z/Q\le C n^{-\rho}$ before the factor~$B_*$.`)
.replaceAll("C(j+1)B_*","C(j+1)^2 B_*")
.replace("n^\\rho A v", "c_1 n^\\rho A^2 v")
text(z.split("\n").filter(l=>l.includes("eqref{Q}")||/t_0|7\/10|8\/15/.test(l)))
await eval(load("scalen"))(z)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

[]

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:06:01</summary>

````text
<current_time_reminder>It is 2026-12-13 02:06:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:06:14*

````text
exec
let s=load("suptex"),sub=eval("("+load('subsec')+")")
let z=sub(s,"\\section{Large values","\\section{Choosing the strip")
.replaceAll("B(v/x)","B_*(v/x)")
.replaceAll("k^{-1/3}","k^{-\\rho}")
.replaceAll("k^{1/3}","k^\\rho")
.replaceAll("k^{1/21}","k^{\\rho/2}")
.replaceAll("^{17/24}","^\\gamma")
.replace(String.raw`(k^\rho u_i)^{10/7},k^\rho u_i`,String.raw`k^\rho u_i,(k^\rho u_i)^{1/2}`)
.replace(/If at least~\$d\/4\$ comes[^]*?joint bound\./,String.raw`If at least~$d/4$ comes from~$k^\rho u_i\le1$, sum the linear terms. Otherwise use~$\sum_i\sqrt{u_i}\ge\sqrt{\sum_i u_i}$ on the other terms. Both give a total exponent at least~$c(C_0,d)k^{\rho/2} x$ before adjusting for the fixed power in the joint bound.`)
.replace("when~$nD\\gg \\sqrt{nQ}$, a single piece could use almost the entire transverse displacement relative to~$t_0$.", "the term~$\\sqrt{|y|}$ in~\\eqref{pair} could be large even for short time steps.")
.replaceAll("in this case has transverse displacement","in this case has transverse displacement")
text(z.split("\n").filter(l=>l.includes("10/7")||l.includes("t_0")||l.includes("\\rho u_i")||l.includes("\\gamma")||l.includes("B(")))
await eval(load("scalen"))(z)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

[" c_1 x\\min\\{(k^\\rhou_i)^{10/7},k^\\rhou_i\\}.","It is legitimate to take the corresponding~$v\\ge1$ since~$x\\to\\infty$ at fixed~$k$. If at least~$d/4$ comes from~$k^\\rho u_i\\le1$, sum the linear terms. Otherwise use~$\\sum_i\\sqrt{u_i}\\ge\\sqrt{\\sum_i u_i}$ on the other terms. Both give a total exponent at least~$c(C_0,d)k^{\\rho/2} x$ before adjusting for the fixed power in the joint bound."," -(r'+3)-C (M+3)^\\gamma."]

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:06:14</summary>

````text
<current_time_reminder>It is 2026-12-13 02:06:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:06:32*

````text
exec
let s=load("suptex"),sub=eval("("+load('subsec')+")")
let z=String.raw`
\section{Choosing the two penalties}\label{penalties}

We now have~$x$ bounded along the records. Pass to a subsequence so that~$p$ and~$Q/w$ converge. In physical coordinates the linear function subtracted from the costs is given by the vector
\[
 \zeta=(g(t)-tp,p).
\]
Its limit supports~$\mu$ in direction~$(1,t_*)$, since~$p$ is a secant between slopes tending to~$t_*$. Thus by~\eqref{S}, for~$m_v=\mu(e_2)$ one has
\begin{equation}\label{vstrict}
 |p|\le m_v-\kappa_0
\end{equation}
for fixed~$\kappa_0>0$ on this subsequence, for all large~$n$. Indeed there is a uniform positive gap above the limiting support on every compact set of unit directions excluding~$(1,t_*)/|(1,t_*)|$.

\subsection{Endpoint costs}

Consider a strip~$0\le x_1\le N$ with~$N/n\to h\in(0,\infty)$. Omit edges along both faces and denote the strip passage time by~$d$. For integer heights~$i,j$ write
\[
 X=i/w,\qquad Y=(j-t N)/w,\qquad
 K_N(X,Y)=
 \frac{d((0,i),(N,j))-\zeta\cdot(N,j-i)}{Q}.
\]
`
z+=sub(s,"The free kernel has","\\section{A stronger")
.replaceAll("\\rho","\\xi")
.replaceAll("w'","w").replaceAll("p'","p")
.replace("then~$w=w$, $p=p$. For","then for")
.replaceAll("\\Gamma N/\\Lambda","tN")
.replaceAll("\\Gamma kN/\\Lambda","t kN")
.replaceAll("(n\\Lambda)","n")
.replaceAll("n\\Lambda","n")
.replaceAll("\\eqref{adapt}","\\eqref{coords}")
.replaceAll("B(v_0/x)","B_*(v_0/x)")
.replaceAll("by~\\eqref{relation}", "in these coordinates")
.replaceAll("By~\\eqref{relation}","By~\\eqref{coords}")
.replaceAll("by~\\eqref{size} and~\\eqref{width}","by~\\eqref{width}")
.replaceAll("^{3/5}", "^{1/2}")
.replaceAll("^{2/5}","^{1/4}")
.replaceAll("^{17/24}","^\\gamma")
.replaceAll("\\tau^{1/3}","\\tau^\\rho")
.replaceAll("including its diagonal-coordinate version when needed.","using the given strip orientation.")
.replaceAll("the original coordinates","the scaled coordinates")
.replaceAll("the first hitting","the first hitting")
.replaceAll("the same scaled coordinates","the same scaled coordinates")
.replaceAll("\\eqref{relation}","\\eqref{coords}")
store("screst",z)
text(z.split("\n").filter(l=>l.includes("eqref{far}")||l.includes("w=o")||l.includes("Q/w)^2")||l.includes("3/5")||l.includes("1/3")||l.includes("v_0")||l.includes("Lambda")||l.includes("Gamma")))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["On the range~$|w(Y-X)|\\le c_3 n$ for fixed small~$c_3>0$, apply~\\eqref{extend} with~$a=1$ in the scaled coordinates. Group~$X,Y$ by their integer parts~$d_1,d_2$. Each unit interval on a face is covered by a bounded number of original cells of small fixed side in these coordinates. The time difference of the cell centers differs from~$N/n$ by at most~$C c_3$ plus the cell error. Thus the extended time is between one and~$C_h$, and the physical slope after extension is strictly between~$-2,2$ for small~$c_3$. The shape term is at least~$|X-Y|-C_h$. The coefficient of~$B_*(v_0/x)$ for tail parameter~$v_0$ is at most~$C_h(1+|d_1-d_2|^{1/2})$. The tails of errors exceeding a fixed fraction of~$1+|d_1|+|d_2|$ are summable over~$d_1,d_2$, since~$B_*(v_0/x)\\le v_0$ for~$v_0\\ge1$. Increasing an additive allowance thus makes the total failure probability tend to zero uniformly in large~$n$.","For~$|w(Y-X)|>c_3 n$ use~\\eqref{far}. Since~$w=o(n)$, the reduced shape at~$(N/n,Y-X)$ is at least~$|Y-X|/2$ for all large~$n$. Put~$s=n+w|Y-X|$. The physical displacement has length at most~$C_h s$. A violation of~\\eqref{global2} with~$Z'_N=0$ and small~$c_2$ requires a lower deviation from the norm at least"," C\\exp\\big(-c_5 (Q/w)^2(n+w|X|+w|Y|)\\big).","For path localization fix bounded windows for~$X,Y$ and an upper bound on the reduced path cost. Cut the path at any point with coordinates~$(r,Z)$ in~\\eqref{coords}, $0\\le r\\le N/n$. Both pieces are bounded below by the free costs to that point. On~$|w Z|\\le c_3 n$ cover the possible cuts by cells of a fixed small side in the scaled coordinates and apply~\\eqref{extend} with~$a=1$ to the two pieces. In each unit transverse band the number of cells is bounded by a constant depending on~$h$ in these coordinates. As above, for each piece the shape term is at least~$|Z|-C$ and the coefficient of~$B_*(v_0/x)$ is at most~$C(1+|Z|^{1/2})$. These estimates include cuts next to either face. The failure probabilities of a lower bound~$|Z|/2$ are summable over large bands. For~$|w Z|>c_3 n$ use~\\eqref{far} for each displacement as before, with~$s=n+w|Z|$, to obtain failure probabilities of order~$C\\exp(-c_4 (Q/w)^2 s)$ for the lower bound~$|Z|/2$. Again~\\eqref{width} allows us to sum over all vertices and the polynomially many possible endpoints. This proves path localization. The proof also covers cuts of free paths at any points lying between the two longitudinal faces, for the same cost and endpoint bounds."," C\\theta\\tau+C\\tau^\\rhoB_*(v_0/x)","outside probability~$C e^{-v_0}$. Take~$v_0$ large in terms of~$\\epsilon_0$ and~$\\tau$ sufficiently small before fixing~$M,\\lambda$ as above. The linear subtractions telescope. Thus","Now suppose~$Q/w\\to d_*>0$. Use the full strip with~$N=n$ and the penalties~\\eqref{asympen}. At fixed~$\\lambda,\\delta$, every subsequential limit of~$U_n(0,0)$ is at most~$2\\lambda_\\infty$ by~\\eqref{value}. For minimizing~$
… [324 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:06:32</summary>

````text
<current_time_reminder>It is 2026-12-13 02:06:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:06:48*

````text
exec
let s=load("screst").replaceAll("\\rhoB_*","\\rho B_*").replaceAll("Q\\ge n^{1/3}", "Q\\ge c_1 n^\\rho").replaceAll("strictly between~$-2,2$","strictly between~$-3,3$").replaceAll("B_*(v_0/x)\\le v_0$","B_*(v_0/x)\\le v_0^2$")
.replace(/For~\$\|w\(Y-X\)\|>c_3 n\$ use~\\eqref\{far\}[^]*?This also gives an integrable random allowance/,String.raw`For~$|w(Y-X)|>c_3 n$ put~$s=n+w|Y-X|$. By the strict gap off the limiting ray the deterministic excess over~$\zeta$ is at least~$c_4s$, and the physical length is at most~$C_hs$. Since~$Q/w\le C$, a violation of~\eqref{global2} with~$Z'_N=0$ and small~$c_2$ requires a lower deviation from the norm at least
\[
 c_5(s+Q|X|+Q|Y|).
\]
The probabilities from~\eqref{basic} sum to zero in the limit by the exponential decay in this displayed quantity. Indeed the number of pairs with~$w(|X|+|Y|)\le s'$ grows at most quadratically in~$1+s'$, and~$w/Q\le C n$. This also gives an integrable random allowance`)
.replace(/For~\$\|w Z\|>c_3 n\$ use~\\eqref\{far\}[^]*?This proves path localization\./,String.raw`For~$|w Z|>c_3 n$ each displacement stays at a fixed angle from the limiting ray. For~$s=n+w|Z|$, the deterministic excess in physical units is at least~$c_4 s$. A shortfall below~$c_5|Z|$ in reduced units has probability~$C\exp(-c_6 s)$ or less by~\eqref{basic}, for~$c_5$ sufficiently small since~$Q/w\le C$. We may sum over all lattice vertices and the polynomially many possible endpoints. This proves path localization.`)
let b=load("suptex").slice(load("suptex").indexOf("\\begin{thebibliography}")).replace(String.raw`\bibitem{pen} \emph{Endpoint penalties and fluctuations in planar lattice first-passage percolation}`,String.raw`\bibitem{sup} \emph{The fluctuation scale at directions with a quadratic lower bound on second differences}`)
await eval(load("scalen"))(s+b)
await eval(load("epedit"))("scales.tex",s=>s.replace(String.raw`(k^\rhou_i)^{10/7},k^\rhou_i`,String.raw`k^\rho u_i,(k^\rho u_i)^{1/2}`))
await eval(load("compileEP"))("scales")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.7 seconds
Output:



Pages:           17
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:06:51</summary>

````text
<current_time_reminder>It is 2026-12-13 02:06:51 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:06:55 UTC

The [shape-dependent estimate](/home/scott/FPP-exponents/endpoint/scales.pdf) now builds. It applies to every direction for laws covered by the strict-convexity result, including continuous laws with an exponential moment. It still allows the bound to be larger than \(n^{1/3}\) in flatter directions. I’m checking whether that dependence can be sharpened.

*Tool call — 2026-12-13 02:06:58*

````text
exec
await eval(load('ep'))("grep -nE '\\\\rho[^ (} ,$\\+\\.=,\\^]|\\\\eta|\\\\xi|1/3|\\\\eqref\\{(Q|size|far|relation|adapt)\\}|\\\\Gamma|\\\\Lambda|\\$W\\$|\\$D\\$|\\-2,2|p_0|r\\+|H\\(' scales.tex | cut -c1-270 | tail -38; sed -n '220,255p' scales.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

575: C\theta\tau+C\tau^{1/3}B(v_0/x)
583:Now suppose~$Q/w\to d_*>0$. Use the full strip with~$N=n$ and the penalties~\eqref{asympen}. At fixed~$\lambda,\delta$, every subsequential limit of~$U_n(0,0)$ is at most~$2\lambda_\infty$ by~\eqref{value}. For minimizing~$X,Y$ connect the original endpoints by free
598: C n |t-t_0|^2+u n^{1/3}\right)\nonumber\\[-.25em]
599: &\hspace{35mm}\le C\exp\left(-c_1\min(u^{3/2},u n^{1/3})\right).
605:Use a length~$s\ge s_0$ with~$s\le n$, such that~$D=|t-t_0|\le s^{-1/3}$. Take~$s$ real. Use the coordinates, secant and reduced shape of~\eqref{sym}--\eqref{coerc} with~$s$ in place of~$n$ and~$Q_s=s^{1/3}$ in place of~$Q$, writing~$w_s$ for the width. Then~$c_1 s^
607: \PP\big(|T(0,(n,nt))-ng(t)|>C_0 k s^{1/3}\big)
611:The upper bound follows by cutting the prescribed chord into~$\lfloor k\rfloor$ equal lengths up to rounding. By~\eqref{goal}, the free errors from~$\mu$ in units of~$s^{1/3}$ have uniformly bounded exponential norm. So do the errors with the paths restricted to bal
622:Here are the details. For cell centers with time displacement below~$-1/20$, nonnegativity suffices since~$R w_s=o(s)$ at fixed~$R$. Otherwise extend by~$1/20$ on either side as in~\eqref{extend}. The two short connectors have uniformly bounded upper errors in expon
632:Finally take~$s$ such that~$C_0 n s^{-2/3}=C nD^2+u n^{1/3}$, clamping at~$n$ for small deviations. The requirement~$D\le s^{-1/3}$ holds if~$C\ge C_0$, and the estimate is trivial after a constant adjustment when~$u$ is bounded. If the proposed~$s$ is below~$s_0$, 
665:This equation has a unique positive solution. Thus at transverse displacement~$R^2$ the symmetric difference in cost of the two ends of a chord of longitudinal length~$s$ is~$R$ in the convention of~\eqref{f}. To account for smaller scales set, for any fixed~$0<\rho
693:In particular this gives the bound~$C_H n^\chi$ throughout~$|nt-nt_0|\le H n^{2\chi}$. The case~$p=2$ gives~$\chi=1/3$ and~$2\chi=2/3$.
736:Subtract any supporting line to~$g$ at~$t$ to leave a nonnegative function~$g_*$. The larger of~$g_*(t'\pm u)$ is at least~$6g_*(t')$ by convexity on the ray from~$t$ through~$t'$ (automatic for~$D=0$). Their sum is at least~$2d_t(u-D)$ by monotonicity on either sid
777:This infimum is admissible by continuity in the parameter from~\eqref{amplitude} and continuity from below of probabilities. By~\eqref{basic} and~$B_{a x}(s,t)\ge c_1 s^\rho(a x)^2$ from the length one term, $a(s)\le C s^{1/4-\rho/2}\sqrt{\log(2+s)}$. We will show t
818: (nr,tnr+w y).
867:Subdivide the square dyadically in both variables. At depth~$j$ assign to each subsquare its center moved back by~$a 2^{-j}$ in time, so the root is the anchor. Round to lattice sites. Follow the nested chain for each point until~$na2^{-j}$ is between a large fixed 
872:We give details about the lower estimates obtained by extension since they will be used on paths with no predetermined direction. Let tw
… [5100 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:06:58</summary>

````text
<current_time_reminder>It is 2026-12-13 02:06:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:07:02*

````text
exec
await eval(load('ep'))("grep -nE '^\\\\(end\\{document|documentclass|begin\\{document|section|title)|^\\\\noindent This draft|^For~\\$v>0|^Set~\\$B_\\*' scales.tex; sed -n '636,654p' scales.tex; wc -c scales.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

1:\documentclass[11pt,letterpaper]{article}
59:\title{A shape-dependent fluctuation bound\\for planar lattice first-passage percolation}
62:\begin{document}
68:\section{Results}
144:\section{Scales for a contradiction}\label{records}
241:\section{Uniform estimates on small cells}\label{cells}
243:For~$v>0$ define~$B(v)=\max(v^{7/10},v)$. By~\eqref{trial}, \eqref{reg}, \eqref{size} and~\eqref{width}, for a fixed pair with displacement~$(r,y)$, $nr\ge1$ and absolute physical slope at most two, the error from~$\mu$ in units of~$Q$ is at most
275:\section{Large values of the tail parameter}\label{large}
330:\section{Choosing the strip direction and the two penalties}\label{penalties}
424:\section{Localization of penalized paths}\label{loc}
463:\section{Balance of the endpoint derivatives}
545:\section{Identifying the central cost}
592:\section{A stronger tail at the central scale}
642:\end{document}\noindent This draft proposes an upper bound in all directions at once for planar lattice passage times. The scale in the bound is defined directly from the time constant by inverting symmetric second differences. Strict convexity suffices for the argument. In particular no power lower bound on the second differences is imposed. The result gives a power improvement on the diffusive scale wherever the second differences admit a power lower bound, and the one-third power in particular at a quadratic lower bound. We use the comparison of ordered starting offers proved in the companion note~\cite{cor}.
644:\section{Results}
708:\section{Comparisons of scales}
753:\section{Scales for a contradiction}\label{records}
837:\section{Uniform estimates on small cells}\label{cells}
841:Set~$B_*(v)=\max(v,v^2)$ for~$v>0$ and~$P_0(r)=r^\rho$ when~$0<r\le1$, $P_0(r)=r^\gamma$ when~$r>1$. For a fixed pair with displacement~$(r,y)$, $s=nr\ge1$ and absolute physical slope at most three, the error from~$\mu$ in units of~$Q$ is at most
880:\section{Large values of the tail parameter}\label{large}
937:\section{Choosing the two penalties}\label{penalties}
1002:\section{Localization of penalized paths}\label{loc}
1037:\section{Balance of the endpoint derivatives}
1119:\section{Identifying the central cost}
1173:\end{document}
\raggedright
\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/CurvatureVariance.pdf}{version at \texttt{95ee324}}.
\bibitem{ABG} S.~Armstrong and A.~Bou-Rabee, \emph{Geodesics and the limit shape in planar first-passage percolation}, \href{https://github.com/nitromannitol/FPP-Geodesics/blob/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd/papers/simplified/Combined/paper.pdf}{version at \texttt{9e730be}}.
\bibitem{cor} \emph{Contacts without curvature in planar lattice first-passage percolation}, companion research draft.
\bibitem{pen} \emph{Endpoint pen
… [1338 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:07:02</summary>

````text
<current_time_reminder>It is 2026-12-13 02:07:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:07:07*

````text
exec
await eval(load("epedit"))("scales.tex",s=>s.slice(0,s.indexOf("\\noindent We propose"))+s.slice(s.indexOf("\\noindent This draft")))
await eval(load("compileEP"))("scales")
await eval(load("ep"))("grep -nE '^\\\\(section|end\\{document|title|noindent)' scales.tex | cut -c1-100; pdftotext -layout scales.pdf - | head -15")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.9 seconds
Output:


276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
602:LaTeX Warning: Reference `f' on page 1 undefined on input line 89.
605:LaTeX Warning: Reference `S' on page 1 undefined on input line 95.
611:LaTeX Warning: Reference `pp' on page 2 undefined on input line 120.
614:LaTeX Warning: Citation `sup' on page 2 undefined on input line 128.
618:LaTeX Warning: Reference `roughR' on page 3 undefined on input line 154.
621:LaTeX Warning: Reference `timeR' on page 3 undefined on input line 154.
624:LaTeX Warning: Reference `timeB' on page 3 undefined on input line 154.
627:LaTeX Warning: Reference `amplitude' on page 3 undefined on input line 154.
630:LaTeX Warning: Reference `amplitude' on page 3 undefined on input line 154.
633:LaTeX Warning: Reference `shiftf' on page 3 undefined on input line 160.
636:LaTeX Warning: Reference `qA' on page 3 undefined on input line 160.
639:LaTeX Warning: Reference `shiftf' on page 3 undefined on input line 160.
642:LaTeX Warning: Reference `qA' on page 3 undefined on input line 160.
645:LaTeX Warning: Reference `shiftR' on page 3 undefined on input line 160.
648:LaTeX Warning: Reference `S' on page 3 undefined on input line 162.
651:LaTeX Warning: Reference `qA' on page 3 undefined on input line 162.
654:LaTeX Warning: Reference `roughR' on page 3 undefined on input line 162.
657:LaTeX Warning: Reference `single' on page 3 undefined on input line 162.
660:LaTeX Warning: Reference `powers' on page 3 undefined on input line 165.
663:LaTeX Warning: Reference `f' on page 3 undefined on input line 166.
666:LaTeX Warning: Reference `power' on page 3 undefined on input line 166.
669:LaTeX Warning: Reference `shiftR' on page 3 undefined on input line 166.
672:LaTeX Warning: Reference `shiftR' on page 3 undefined on input line 174.
676:LaTeX Warning: Reference `amplitude' on page 4 undefined on input line 201.
679:LaTeX Warning: Reference `amplitude' on page 4 undefined on input line 201.
683:LaTeX Warning: Reference `qA' on page 5 undefined on input line 238.
686:LaTeX Warning: Reference `amplitude' on page 5 undefined on input line 274.
689:LaTeX Warning: Reference `swap' on page 5 undefined on input line 274.
692:LaTeX Warning: Reference `timeB' on page 5 undefined on input line 274.
695:LaTeX Warning: Reference `amplitude' on page 5 undefined on input line 274.
698:LaTeX Warning: Reference `shiftR' on page 5 undefined on input line 274.
701:LaTeX Warning: Reference `timeB' on page 5 undefined on input line 274.
704:LaTeX Warning: Reference `amplitude' on page 5 undefined on input line 274.
707:! Undefined control sequence.
708:l.291 ...erm also gives a bound~$C (a2^{-j})^\rhoB
719:!  ==> Fatal error occurred, no output PDF file produced!

59:\title{A shape-dependent fluctuation bound\\for planar lattice first-passage percolation}
66:\noindent This draft proposes an upper bound in all directions at once for planar lattice passage
68:\section{Re
… [1333 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:07:07</summary>

````text
<current_time_reminder>It is 2026-12-13 02:07:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:07:11*

````text
exec
await eval(load("epedit"))("scales.tex",s=>s.replaceAll("\\rhoB_", "\\rho B_"))
await eval(load("compileEP"))("scales")
await eval(load('ep'))("grep -nE '^!|^l\\.|\\\\(rho|gamma|xi)[a-zA-Z]+' checks/build/scales.log scales.tex | cut -c1-160| head -12; pdftotext -layout scales.pdf - | head -10")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.0 seconds
Output:


Pages:           16
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

                     A shape-dependent fluctuation bound
                   for planar lattice first-passage percolation
                          Research draft      • Proposed proof for checking

This draft proposes an upper bound in all directions at once for planar lattice passage times.
The scale in the bound is defined directly from the time constant by inverting symmetric second
differences. Strict convexity suffices for the argument. In particular no power lower bound
on the second differences is imposed. The result gives a power improvement on the diffusive
scale wherever the second differences admit a power lower bound, and the one-third power in
particular at a quadratic lower bound. We use the comparison of ordered starting offers proved

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:07:13</summary>

````text
<current_time_reminder>It is 2026-12-13 02:07:13 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:07:17 UTC

I caught a build error in the first version of that link. The PDF had the new title but still contained the preceding draft’s text. I’ve replaced it with the [correct 16-page version](/home/scott/FPP-exponents/endpoint/scales.pdf) and checked the extracted text.

*Tool call — 2026-12-13 02:07:19*

````text
exec
await eval(load("ep"))("sed -n '286,306p;315,330p;366,402p;544,553p;583,597p' scales.tex; for p in *.tex; do n=$(grep -c '\\\\end{document}' \"$p\"); if [ \"$n\" -ne 1 ]; then echo \"$p $n\"; fi; done")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\end{equation}
except on an event of probability~$\le C e^{-v}$, for~$v\ge1$ and all sufficiently large~$n$. The same holds for connections to a later anchor and with~$p_*$ in place of~$p$. The constants are independent of~$a,\theta$.
\end{lemma}

\begin{proof}
Subdivide the square dyadically in both variables. At depth~$j$ assign to each subsquare its center moved back by~$a 2^{-j}$ in time, so the root is the anchor. Round to lattice sites. Follow the nested chain for each point until~$na2^{-j}$ is between a large fixed constant and twice that constant. The displacements before rounding have time comparable to~$a2^{-j}$ and transverse component of absolute value~$\le C\theta a 2^{-j}$ at a parent of depth~$j$. In particular~\eqref{coerc} gives reduced shape cost at most~$C\theta a2^{-j}$. Rounding adds~$O(1/Q)$ per piece by Lipschitz continuity of~$\mu$ and boundedness of the coefficients. Take the stopping constant large enough for the physical slopes after rounding to have absolute value below three, since~$|t|\le2$ and~$u\to0$. In~\eqref{pair} the extra transverse displacement from rounding is~$O(1/w)$. This term also gives a bound~$C (a2^{-j})^\rho B_*(v/x)$. Indeed the additional term~$C/\sqrt w$ in~$P$ is at most~$C n^{-\rho/2}$ by~\eqref{width}, which alone is insufficient at the last scales. Use instead~\eqref{shiftR} before the last relaxation in~\eqref{pair}. For the additional slope~$O((na2^{-j})^{-1})$ the cost in units of~$Q$ is at most~$C z/Q\le C n^{-\rho}$ before the factor~$B_*$.

Use~\eqref{pair} with~$v+C_1(j+1)$ for the~$O(4^{j+1})$ pairs at this depth. The bound sums to~$C a^\rho B_*(v/x)$ since~$B_*((v+C_1(j+1))/x)\le C(j+1)^2 B_*(v/x)$. The last bounded physical distances can be connected by prescribed paths for cost~$C(v+\log(2+n))$ simultaneously outside probability~$C e^{-v}$, by~\eqref{W}. This and the rounding errors divided by~$Q$ are absorbed for all large~$n$, since~$Q B_*(v/x)\ge c_1 n^\rho A^2 v$. Summing the deterministic errors proves~\eqref{connector}. Time reversal with negation of the transverse displacement proves the other orientation.
\end{proof}

We give details about the lower estimates obtained by extension since they will be used on paths with no predetermined direction. Let two cells have centers differing by~$(r,y)$ and sides at most~$\theta a$. Extend to a fixed anchor at time~$a$ earlier than the first center on its line of slope~$t$ and one at time~$a$ later than the second on its line of slope~$t$. If~$r+2a\ge c_1 a$ and the extended slope stays within~$[-3,3]$ after rounding, then uniformly for pairs in the two cells the reduced free costs are bounded below by
\begin{equation}\label{extend}
 (r+2a) f\big(y/(r+2a)\big)-C\theta a
       - C B_*(v/x)\big(a^\rho+P(r+2a,y)\big)-O(1/Q)
\end{equation}
except on an event of probability~$\le C e^{-v}$. Here~$P$ is the factor in parentheses in~\eqref{pair}. Indeed, subtract the two upper connectors of Lemm
… [6675 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:07:19</summary>

````text
<current_time_reminder>It is 2026-12-13 02:07:19 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:07:32</summary>

**Deriving width-based variance bounds**

</details>

*Tool call — 2026-12-13 02:07:41*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`2026-12-13 02:07 IMPORTANT immediate consequence quantitative C^{1,1/2−ε} smoothness via covariance lower! Given scales.tex build v1 var upper B², physical width w(s)=s d_t^{-1}(B/s)≤ B² (actually ≤B R by convexity). Uniform confinement to width Cw via §7 path localization using same pair estimate at x=1 n arbitrary, strict gap, scales fixed Q=B, w→∞, s=o(n). For middle subpath from n/4 to3n/4 strict heavy by vBK (U) uniform all slopes. Then covariance independent edges ⇒ sd≥c√(n/w), so B^4≥n. Since B≤C n^ρ R^{1−2ρ} get R≥c n^{(1/4−ρ)/(1−2ρ)} arbitrary ρ small. Invert n=u/d_t(u)^2, R=u/d_t(u), so d_t(u)≤C_ε u^{3/2−ε} uniformly, g∈C^{1,1/2−ε}. Also when s varies continuously at least fixed slope q(s,t) rounding. This is a new important quantitative regularity on all directions for ν{m}<1/2. Need verify geometry and derivations carefully. Want endpoint 1/2 via bootstrap B≈R, then stronger using lower bound f shape entropy.
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:07:41</summary>

````text
<current_time_reminder>It is 2026-12-13 02:07:41 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:07:52</summary>

**Refining regular scale stopping**

</details>

*Tool call — 2026-12-13 02:07:52*

````text
exec
await eval(load('epfreeze'))("scales",1)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

scales-v1.tex b60d02207d4073585490c34170340cc4fa2def5e255dcfb4993b99869949ce82
inventory 52337 597
missing [] multiple []
cites Counter({'cor': 6, 'ABG': 1, 'sup': 1, 'AB': 1, 'AB,cor': 1})
markers ['draft', 'Proposed', 'draft', 'gap', 'gap', 'draft', 'draft']
68-93 \section{Results} f

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:07:52</summary>

````text
<current_time_reminder>It is 2026-12-13 02:07:52 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:08:11</summary>

**Testing unconditional outward lower**

**Testing barrier slope bounds**

</details>

#### Astra — 2026-12-13 02:08:20 UTC

The shape-dependent bound has a further consequence. Comparing it with a variance lower bound from the edges in the geodesic’s tube appears to force the derivative of the shape to be Hölder continuous with every exponent below \(1/2\). This would control how sharp the shape can be. I’m checking the uniformity in direction needed for that conclusion.

<details><summary>Reasoning summary — 2026-12-13 02:08:32</summary>

**Checking inversion exponents**

</details>

*Tool call — 2026-12-13 02:09:05*

````text
exec
let s=String.raw`
\section{An implication for the regularity of the shape}\label{regshape}

We record an implication of the estimates in the other direction. The upper bound and the localization used to prove it limit how sharply the shape can bend.

\begin{thm}\label{regular}
Under~\eqref{W} and~\eqref{S}, for every~$0<\epsilon<1/2$ there is a constant~$C_\epsilon$ such that
\begin{equation}\label{smoothness}
 d_t(u)\le C_\epsilon u^{3/2-\epsilon}
 \qquad(|t|\le2,\ 0<u\le1).
\end{equation}
In particular the norm restricted to the Euclidean unit circle is of class~$C^{1,1/2-\epsilon}$. For every~$0<\rho<1/3$, all sufficiently large integers~$n$ and all~$|t|\le2$, one has
\begin{equation}\label{forces}
 R(n,t)B(n,t)^3\ge c_1 n
\end{equation}
with~$B$ formed at exponent~$\rho$.
\end{thm}

\begin{proof}
Fix~$\rho$ as in the theorem. Let the endpoints be zero and~$(n,[nt])$ with any nearest integer rounding, allowing~$t$ to be real. Take
\[
 Q=B(n,t),\qquad n d_t(w/n)=Q,\qquad R=R(n,t).
\]
Since~$Q\ge R$, convexity and~\eqref{f} give
\begin{equation}\label{wbound}
 c_1 Q\le w\le R Q\le Q^2,\qquad Q\ge c_1 n^\rho .
\end{equation}
Indeed, dilate the argument~$R^2/n$ by~$Q/R$. By Theorem~\ref{main} and a bounded connection for the rounding, the standard deviation is at most~$C Q$. More directly, the proof of~\eqref{pair} applies with~$x=1$ here, since~$a(s)$ has now been bounded by a fixed constant for all~$s$. Use~\eqref{amplitude}, \eqref{timeB}, \eqref{shiftR} and~\eqref{wbound} in place of the record bounds. Rounding the terminal ordinate contributes~$O(1/w)$ to~$y$ at~$r=1$ in~\eqref{pair}.

With probability at least~$3/4$, every minimizing path from zero to the indicated endpoint has every vertex between the cuts at~$0$ and~$n$ in
\begin{equation}\label{tube}
 \{(l,j):0\le l\le n,\ |j-tl|\le C_0 w\}
\end{equation}
for a fixed large~$C_0$, uniformly for all sufficiently large~$n$. Here are details about uniformity. On any sequence extract so that~$t$ and~$p$ from~\eqref{sym} converge. By~\eqref{wbound} and Lemma~\ref{scalelem}, $w=o(n)$ and~$Q\to\infty$. The bounds~\eqref{connector} and~\eqref{extend} follow as before with~$x=1$, including the rounding estimate at short scales by~$Q\ge c_1 n^\rho$. The deterministic bounds~\eqref{coerc} still hold. Thus the last part of the proof of Lemma~\ref{tight} for free paths applies, since the total reduced cost is bounded in probability by~\eqref{pair}. It uses only these estimates, and the strict gap off the limiting ray. If no uniform choice of~$C_0$ were possible we could choose a sequence with required radii in units of~$w$ tending to infinity, contradicting this argument on a subsequence.

Use the strict comparison of~\cite[Section~2]{cor}. For some~$v_*>\Tmin$, increasing every weight at least~$v_*$ by one gives a new distance~$T^+$ and norm~$\mu^+$ with~$\mu^+(b)-\mu(b)\ge c_1$ on~$|b|=1$. Both distances satisfy~\eqref{basic}. Fix a measurably chosen self-avoiding geodesic~$\pi$ for the original cost~$T_n=T(0,(n,[nt]))$. Take its portion from the last visit to column~$\lfloor n/4\rfloor$ before its first visit to~$\lfloor3n/4\rfloor$, to that latter visit. Call its endpoints~$u_1,u_2$. With probability at least~$1/2$ this portion lies in~\eqref{tube} and contains at least~$c_2n$ edges of weight at least~$v_*$. Indeed the number of these edges is at least~$T^+(u_1,u_2)-T(u_1,u_2)$ by testing the same subpath. By~\eqref{basic}, with probability tending to one the difference is at least~$c_2n$ for every possible pair of these endpoints in~\eqref{tube}, by a union bound.

For each edge~$e$ one has
\[
 \Cov(T_n,\one_{\{\tau_e\ge v_*\}})
 \ge c_3 \PP(e\in\pi,\ \tau_e\ge v_*).
\]
Indeed condition on all other weights and use the two-sample covariance identity in this coordinate. The products of differences are nonnegative. On the event on the right, if the second weight is at most~$(\Tmin+v_*)/2$, the passage time decreases by at least~$(v_*-\Tmin)/2$ by testing~$\pi$. This proves the bound. Sum over the at most~$C n w$ edges in~\eqref{tube}. By Cauchy--Schwarz and independence of their indicators,
\[
 c_4 n\le C \sqrt{n w}\operatorname{sd}T_n\le C\sqrt{n w}\,Q .
\]
Thus~$n\le C w Q^2\le C R Q^3$ as claimed.

By~\eqref{single},~\eqref{forces} implies
\[
 R(n,t)\ge c_5 n^\beta,\qquad \beta=\frac{1-3\rho}{4-6\rho}.
\]
This passes to real lengths by~\eqref{timeR}. For small~$u>0$ take~$s=u/d_t(u)^2$, tending to infinity uniformly by the Lipschitz bound on~$g$. By~\eqref{f}, $R(s,t)=u/d_t(u)$, so
\[
 d_t(u)\le C u^{(1-\beta)/(1-2\beta)}= C u^{3/2-3\rho/2}.
\]
Take~$\rho=2\epsilon/3$ and enlarge the constant for all~$u\le1$ to get~\eqref{smoothness}.

Finally the difference of the right and left secants of length~$u$ at~$t$ is~$2d_t(u)/u$, so~$g$ is differentiable. At~$t$ and~$t+u$ the common secant lies between the two derivatives. The difference between each derivative and that secant is bounded by the difference of the right and left secants at its point. This gives the claimed H\"older bound in the slope charts, which cover the unit circle after lattice symmetries.
\end{proof}
`
store("smproof",s)
await eval(load("epedit"))("scales.tex",z=>z.replace('\\begin{thebibliography}',s+"\n\\begin{thebibliography}").replace(String.raw`It suffices first`,"It suffices first")
.replace("Here~$P$ is the factor in parentheses in~\\eqref{pair}.","Use the function~$P$ from~\\eqref{pair}.")
.replace("The result gives a power improvement",String.raw`We also deduce that the shape has a H\"older continuous derivative of every order below~$1/2$. The fluctuation bound gives a power improvement`)
.replace("There is also a version of~\\eqref{pp} in terms",String.raw`Theorem~\ref{regular} below shows how to use this estimate in reverse, deriving regularity of the shape. There is also a version of~\eqref{pp} in terms`))
await eval(load("compileEP"))("scales")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.8 seconds
Output:


Pages:           17
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:09:06</summary>

````text
<current_time_reminder>It is 2026-12-13 02:09:06 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:09:11 UTC

The regularity argument is now in [Theorem B of the shape-dependent draft](/home/scott/FPP-exponents/endpoint/scales.pdf). It gives a proposed \(C^{1,1/2-\varepsilon}\) bound in every direction under the stated assumptions. This is an upper bound on bending. The missing ingredient for the universal \(1/3\) estimate is a lower bound on bending.

*Tool call — 2026-12-13 02:09:13*

````text
exec
await eval(load('epfreeze'))('scales',2)
await eval(load('ep'))("grep -nE '\\\\(eqref\\{(Q|size|far|relation|adapt)|Gamma|Lambda)|[;:]\\s' scales.tex | cut -c1-160 | head -15; pdftotext -layout scales.pdf - | grep -E '^Theorem|^Corollary|^Lemma' | head -18")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:

scales-v2.tex 4aeaedfef0701b2e6cb54973d3b620043e5ed397cfc672c48e0f0c01b2afb55c
inventory 57628 658
missing [] multiple []
cites Counter({'cor': 7, 'ABG': 1, 'sup': 1, 'AB': 1, 'AB,cor': 1})
markers ['draft', 'Proposed', 'draft', 'gap', 'gap', 'gap', 'draft', 'draft']
68-93 \section{Results} f

Theorem A. Assume (U) and (S). For all n ≥ 1 and nt ∈ Z with |t| ≤ 2, and x ≥ 1,
Corollary 1.1. Suppose for some |t0 | ≤ 1, p > 1 and c0 > 0 that
Lemma 2.1. The scales are well defined and satisfy
Lemma 2.2. For 1 ≤ |t| ≤ 4, the two scales BA (s, t) and BA (s, 1/|t|) are comparable.
Lemma 4.1. Take a square of side θa centered at (r0 , y0 ) and an anchor at (r0 −a, y0 ), where θ >
Lemma 7.1. The minima in (6.2) are attained and integrable for large n. The functions UN are
Theorem B. Under (U) and (S), for every 0 < ϵ < 1/2 there is a constant Cϵ such that

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:09:13</summary>

````text
<current_time_reminder>It is 2026-12-13 02:09:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:09:30*

````text
exec
await eval(load("epfile"))('checks/scales-check.md',String.raw`# Arbitrary second differences, first check
Own review only, no subagents. v2 inventory, all stated v2 results hypotheses useful (U), strict convexity (S), hence unconditional for laws with exponential moment and mass at minimum <1/2 by ABG Theorem D (pinned). 
* Only dependency outside standard estimates and external shape input is corridors.tex §9. sup paper explanatory only. Scales B_A(s,t)=sup_{1≤m≤s}(s/m)^ρR_A(m,t), d_t(R_A²/A²s)=R_A/s. 0<ρ<1/2 fixed. Increase A→b A updates R by [b,b²], and s→r s by [1,√r]. Thus growth B in s between r^ρ and √r; B=o(√s) by compact strict positivity, and interpolation B≤C s^ρ R^{1−2ρ}. Slope shift v≥5D via symmetric remainders after subtracting support (one endpoint ≥6g*(t')), d_{t'}(v)≥2/3 d_t(v−D), yields B_A(s,t')≤C(B_A(s,t)+A√sD) with D inside root. Reciprocity chart maps supporting line at t to line at 1/t, two remainder locations comparable near 1/t, compact lower away gives constants. 
* q=a(s) minimal tail threshold B_{a x}, scales include s^ρ(a x)². a≤Cs^{.25−.5ρ}√log, records regularity α=.25−.25ρ, γ=.5+2α=1−.5ρ. At record failure Q≥c(Ax)²n^ρ yields x=o(n), Q=o(n), w≤Q²/(Ax)². Pair formula via A x√(sD)≤Q√|y| and temporal envelope growth, all physical slopes≤3 via reciprocal chart reducing slope >2. Connector rounding: last scales ≤ C n^{-ρ} due direct slope penalty A x/Q. Tails B_*(v/x)=max(z,z²); large x inverse min(z,√z) gives k^{ρ/2} cost rate, γ<1 for remainders. Localization strict convexity off-axis gives uniform margin through subsequence p. Other endpoint arguments same as support v1. 
* Theorem B: use established estimates for real t and rounded endpoint. n arbitrary large, Q=B(n,t), w≤Q R. Uniform high probability tube all vertices within longitudinal range from free lower estimate in localization. Redraw covariance test heavy threshold v_*, positive density along selected middle subpath via free strict comparison. n≤C wQ². n≤C R B³ ⇒ R≥c n^{(1−3ρ)/(4−6ρ)}, invert via s=u/d_t(u)^2 to get d_t(u)≤C u^{3/2−3ρ/2}. Every ρ<1/3 allowed. 
* One interim PDF included older body after title due unmatched sub string, immediately corrected before v1. v2 clean, pdftotext showed theorem labels A/B. Need later exhaustive self-audit.
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:09:30</summary>

````text
<current_time_reminder>It is 2026-12-13 02:09:30 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:09:43</summary>

**Exploring convex-dual FPP**

</details>

*Tool call — 2026-12-13 02:09:43*

````text
exec
await eval(load('ep'))("sed -n '3790,3840p' checks/references/geodesics.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

   Fix a supporting form h of the deterministic norm ball at a flat face. It agrees with µ on the
cone of the face. We compare local paths tracking two rational directions in this cone. At scale n,
we subtract the linear form (1 − 1/(2n2 ))h to measure a path’s excess. Replacing h by this form
costs O(1/n) per macroscopic unit, also on the long comparison path. The lower deviation estimate
for ordinary distances makes the supremum in (3.1) integrable. Stationarity then gives an exact
mean identity at every translated cut (Lemma 3.1).
   To price a wall cut, condition the excess ahead of the cut on the road’s inputs near it (Section 4).
For two transverse roads, a rectangle compares their forward costs. Since the two input strips meet
only at the near crossing, both conditional expectations are local. These prices are functions of the
physical weights in the wall’s own tracking strip and of private randomness. Thus lowering an edge
in the middle of a crossing preserves all its endpoint rewards.
   One local construction, Proposition 2.3, gives the initial periods and the long comparison path.
Minimize capped costs over words of bounded length, and replace each remaining original traversal
above the cap by a short raw route or an arc of an enclosing square. The sum of the replacement
costs above the cap has mean tending to zero, and counting the original traversals bounds the
resulting length on every realization.
   Section 8 extracts many crossings from a long comparison path. At fixed microscopic scale n,
choose the length of a comparison path toward an extreme endpoint from the convergence of the
ordinary means. A short subpath with a large metric deficit marks a local cell. The expected
number of distinct marked cells encountered is controlled per unit of path length. Summing the
cut potentials over the retained pieces leaves only their boundary occurrences, whose multiplicities
are bounded by the ordering below.
   Most of the comparison path’s displacement follows that endpoint. In each cone coordinate,
count the upward motion that first reaches a level between the endpoints. The total downward
motion bounds the number of discarded good pieces. The same identity on integer wall indices
gives successive crossings in distinct columns along a slowly varying row. Local potentials give the
costs of the attachments.
   In each square the passage time between opposite exterior vertices compares with every interior
path by extending its endpoint roads to the boundary (Section 7). On the squares selected for their
negative conditional mean excess, take those box geodesics and join their corners along the grid.
The mean cost of the joined path bounds the losses from selecting pieces.
   On long rectangles, the largest two observations cost at most twice the maximum. Three distinct
large observations have probability bounded by a third power. Hence the same count of rare sites
controls the discarded value
… [1327 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:09:43</summary>

````text
<current_time_reminder>It is 2026-12-13 02:09:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:09:57</summary>

**Selecting near-flat interval**

</details>

*Tool call — 2026-12-13 02:10:05*

````text
exec
await eval(load('epfile'))("checks/shape.md",String.raw`NEXT GOAL quantitative strict convexity by uniform doubling d_t(2u)≤C d_t(u). If fails along u→0,t variable, choose u interval d_t(u) negligible, d_t(2u) much larger. Choose intermediate δ, n=u/δ² ≫1, Q=u/δ, w=nu=Q². Then for fixed h>0 rescaled shape h n d_t(u v/h)/Q tends to 0 for |v|≤h and ∞ for |v|≥2h. R(hn,t)≈√h Q, width≈h w at every fixed ratio (ballistic in scaled coordinates). Scales.tex supplies O(√h Q) error if envelopes comparable. Independence of time slabs and BKR, pressure -> nonconstant iid metric costs? Such directed cone metric with fluctuations √time, travel all velocities in cone at zero shape impossible by repeated competing path choices between two speeds (strict convex argument). Also Brownian saturation via outward lower. Need proof via exhaustion over all h, prove contradiction to flattening. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:10:05</summary>

````text
<current_time_reminder>It is 2026-12-13 02:10:05 UTC.</current_time_reminder>
````

</details>

---

### Scott — 2026-12-13 02:10:07 UTC

Keep going! Every time you have a new major version of a paper/PDF, hash it and time stamp it in the bitcoin blockchain. Your shape regularity (C^{1,1/2-eps}) is epic -- keep going, try to remove as many shape assumptions from the lattice fluctuation result as you can. You are doing excellent

<details><summary>Context added by the Codex harness — 2026-12-13 02:10:07</summary>

````text
<current_time_reminder>It is 2026-12-13 02:10:07 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:10:13 UTC

I’ll hash the current major PDFs and submit blinded commitments through OpenTimestamps, then keep checking for Bitcoin confirmations while I work on the shape assumptions. I’ll distinguish pending calendar receipts from timestamps verified against a mined block.

*Tool call — 2026-12-13 02:10:14*

````text
exec
text(ALL_TOOLS.filter(x=>/bitcoin|opentimestamps|timestamping/.test(x.name)))
await eval(load('ep'))("command -v ots; command -v bitcoin-cli; python3 -m pip show opentimestamps-client opentimestamps; find /home/scott/FPP-exponents /home/scott/FPP-variance -iname '*.ots' -o -iname '*stamp*'; cat checks/scope.md | head -35; git -C /home/scott/FPP-variance status --short")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:

[]
WARNING: Package(s) not found: opentimestamps, opentimestamps-client
# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:10:15</summary>

````text
<current_time_reminder>It is 2026-12-13 02:10:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:10:20*

````text
exec
let r=await tools.web__run({open:[{ref_id:'https://opentimestamps.org/'},{ref_id:"https://github.com/opentimestamps/opentimestamps-client"},{ref_id:"https://pypi.org/project/opentimestamps-client/"}],response_length:"long"});store('otssources',r);text(String(r).split(/\n/).filter(l=>/verif|stamp |upgrade|block|calendar|version|install|privacy|nonce|Released/i.test(l)).slice(0,39).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

L0: 【0†Stamp and Verify】 【1†How it works】 【2†Members】 【3†Code repositories】 【4†Mailing lists†lists.opentimestamps.org】
L4: ## OpenTimestamps aims to be a standard format for blockchain timestamping.
L6: 【0†Stamp & Verify Use the in-browser stamper and verifier】 【1†How it works Details on OpenTimestamps】 【2†Members Companies using OpenTimestamps】 【3†Code repositories OpenTimestamps repositories】 【4†Mailing lists OpenTimestamps announcements†lists.opentimestamps.org】
L7: ## Stamp & Verify
L11: an .ots proof file to verify [Input]
L14: The hash is calculated on your browser preserving your privacy. 【5†How browser hashing protects privacy†github.com】.
L21: ## Timestamp of
L38: A timestamp proves that some data existed prior to some point in time. OpenTimestamps defines a set of operations for creating provable timestamps and later independently verifying them. At the time of writing timestamping on the Bitcoin blockchain is supported, the format is flexible enough to support a variety of methods. 【6†Read the OpenTimestamps announcement.†petertodd.org】
L39: Anyone could realize a timestamp with the permissionless blockchain by paying the transaction fees, for your convenience we offer 【7†calendar servers】 that perform this operation for you. These servers are free to use and they don't require any registration or api key.
L44:     $ pip3 install opentimestamps-client
L45:     $ ots stamp my-file
L49:     $ npm install -g opentimestamps
L50:     $ ots-cli.js stamp my-file
L59:     $ mvn install
L60:     $ java -jar target/OtsCli.jar stamp my-file
L65: ### Calendars
L67: The following are the, free to use, default calendars used by OpenTimestamps. They rely on donations to reduce maintainers efforts, they accept bitcoin and some accept lightning network payments. Check 【11†calendar uptime†uptime.opentimestamps.net】.
L71: 【12†Alice†alice.btc.calendar.opentimestamps.org】 【13†Bob†bob.btc.calendar.opentimestamps.org】 【14†Finney†finney.calendar.eternitywall.com】 【15†Catallaxy†ots.btc.catallaxy.com】
L76: 【17†Block Notary†www.blocknotary.com】
L142: 【51†Client Client tool to perform stamping of files through a calendar server and to verify OpenTimestamps proof opentimestamps-client†github.com】 【52†Server Calendar Server receiving timestamp request from clients opentimestamps-server†github.com】 【53†Python Common library python-opentimestamps†github.com】 【54†Javascript Common library & Client tool javascript-opentimestamps†github.com】 【55†Java Common library & Client tool java-opentimestamps†github.com】 【56†Rust Rust library rust-opentimestamps†github.com】
L193: Command-line tool to create and validate timestamp proofs with the OpenTimestamps protocol, using the Bitcoin blockchain as a timestamp notary. Additionally this package provides timestamping of PGP signed Git commits, and verification of timestamps for both Git commits as a whole, and individual files within a Git repository.
L198: While OpenTimestamps can 
… [1524 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:10:21</summary>

````text
<current_time_reminder>It is 2026-12-13 02:10:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:10:25*

````text
exec
await eval(load('ep'))(`python3 -m venv /home/scott/FPP-exponents/endpoint/checks/ots-env && checks/ots-env/bin/python -m pip --disable-pip-version-check install opentimestamps-client > checks/ots-install.log 2>&1; tail -12 checks/ots-install.log; command -v uv; ls -1 ../*.pdf`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 4.4 seconds
Output:

Using cached opentimestamps-0.5.0-py3-none-any.whl (51 kB)
Using cached python_bitcoinlib-0.12.2-py3-none-any.whl (106 kB)
Using cached gitpython-3.2.1-py3-none-any.whl (231 kB)
Using cached gitdb-4.0.12-py3-none-any.whl (62 kB)
Using cached smmap-5.0.3-py3-none-any.whl (24 kB)
Downloading platformdirs-4.14.10-py3-none-any.whl (94 kB)
Downloading pycryptodomex-3.24.2-cp37-abi3-manylinux2014_x86_64.manylinux_2_17_x86_64.whl (2.3 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 2.3/2.3 MB 42.9 MB/s  0:00:00
Using cached PySocks-1.7.1-py3-none-any.whl (16 kB)
Installing collected packages: python-bitcoinlib, smmap, PySocks, pycryptodomex, platformdirs, opentimestamps, gitdb, GitPython, opentimestamps-client

Successfully installed GitPython-3.2.1 PySocks-1.7.1 gitdb-4.0.12 opentimestamps-0.5.0 opentimestamps-client-0.8.0 platformdirs-4.14.10 pycryptodomex-3.24.2 python-bitcoinlib-0.12.2 smmap-5.0.3
/home/scott/.local/bin/uv
../collision.pdf
../fluctuations.pdf
../separation.pdf
../variation.pdf

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:10:29</summary>

````text
<current_time_reminder>It is 2026-12-13 02:10:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:10:34*

````text
exec
await eval(load('ep'))(`checks/ots-env/bin/ots stamp --help | head -65; checks/ots-env/bin/ots --help | head -64; date -u; ls checks/*v*.sha256 | tail -25; ls /home/scott/FPP-exponents/endpoint/*.pdf | wc -l; du -h *.tex| sort -rh|head -12`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:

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
usage: ots [-h] [--version] [-q] [-v] [-l URL] [--no-default-whitelist]
           [--cache CACHE_PATH | --no-cache] [--btc-testnet | --btc-regtest |
           --no-bitcoin] [-w] [--socks5-proxy SOCKS5_PROXY]
           [--bitcoin-node BITCOIN_NODE]
           {stamp,s,upgrade,u,verify,v,info,i,prune,p,git-extract} ...

OpenTimestamps client.

options:
  -h, --help            show this help message and exit
  --version             show program's version number and exit
  -q, --quiet           Be more quiet.
  -v, --verbose         Be more verbose. Both -v and -q may be used multiple
                        times.
  -l, --whitelist URL   Add a calendar to the whitelist.
  --no-default-whitelist
                        Do not load the default remote calendar whitelist;
                        contact only calendars that have been manually added
                        with --whitelist
  --cache CACHE_PATH    Location of the timestamp cache. Default:
                        /home/scott/.cache/ots
  --no-cache            Disable the timestamp cache
  --btc-testnet         Use Bitcoin testnet rather than mainnet
  --btc-regtest         Use Bitcoin regtest rather than mainnet
  --no-bitcoin          Disable Bitcoin entirely
  -w, --wait            When creating, upgrading, or verifying timestamps,
                        wait until a complete timestamp committed in the
                        Bitcoin blockchain is available instead of returning
                        immediately.
  --socks5-proxy SOCKS5_PROXY
                        Route all traffic through a socks5 proxy, including
                        DNS queries. The default port is 1080. Format:
                        domain[:port] (e.g. localhost:9050)
  --bitcoin-node BITCOIN_NODE
                        Bitcoin node URL to connect to (defaults to local
                        configuration)

Subcommands:
  All operations are done through subcommands:

  {stamp,s,upgrade,u,verify,v,info,i,prune,p,git-extract}
    stamp (s)           Timestamp files
    upgrade (u)         Upgrade remote calendar timestamps to be locally
                        verifiable
    verify (v)          Verify a timestamp
    info (i)            Show information on a timestamp
    prune (p)           Prune timestamp
    git-extract         Extract timestamp for a singl
… [913 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:10:35</summary>

````text
<current_time_reminder>It is 2026-12-13 02:10:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:10:50*

````text
exec
store("stampEP",`async(label,selection="*.pdf *.tex ../*.pdf ../*.tex",first=false)=> {if (!/^[a-z0-9-]+$/.test(label))throw Error("label");let r=await tools.exec_command({cmd:\`set -eu
d=timestamps/$(date -u +%Y%m%dT%H%M%SZ)-\${label}
mkdir -p timestamps; mkdir "$d"
cp -p \${selection} "$d"/
\${first ? 'mkdir "$d"/prior; cp -p checks/*-v*.sha256 checks/*-v*.tex "$d"/prior/; cp -p checks/frozen-v1 "$d"/prior/' : ''}
echo "$d"
(cd "$d" && { sha256sum *.pdf *.tex \${first ? 'prior/*': ''} > SHA256SUMS; sha256sum --check SHA256SUMS | tail -3; sha256sum SHA256SUMS; })
(cd "$d" && ../../checks/ots-env/bin/ots --no-cache stamp --timeout 15 SHA256SUMS *.pdf *.tex > submission.txt 2>&1 || cat submission.txt; cat submission.txt | tail -12; ls *.ots | wc -l; if test -f SHA256SUMS.ots; then ../../checks/ots-env/bin/ots --no-cache info SHA256SUMS.ots | tail -14; fi)
\`, workdir:"/home/scott/FPP-exponents/endpoint",yield_time_ms:1000});text(r);return r;}`)
await eval(load("ep"))("ls -lad checks/frozen-v1; ls ../*.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

-rw-r-----+ 1 scott scott 587 Dec 12 17:26 checks/frozen-v1
../collision.tex
../fluctuations.tex
../separation.tex
../variation.tex

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:10:50</summary>

````text
<current_time_reminder>It is 2026-12-13 02:10:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:10:53*

````text
exec
let r=await eval(load('stampEP'))("current",undefined,true)
store("otsbase",r.output.split("\n")[0])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"8cf174","wall_time_seconds":1.001180994,"session_id":33061,"original_token_count":48,"output":"timestamps/20261213T021053Z-current\nprior/shears-v1.tex: OK\nprior/support-v1.sha256: OK\nprior/support-v1.tex: OK\na978e943c3edc713b28570140be8c22b77ae2cdbbcfd0f330600c6d4f9da9a5e  SHA256SUMS\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:10:54</summary>

````text
<current_time_reminder>It is 2026-12-13 02:10:54 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:10:54</summary>

````text
<command_sessions>running 33061</command_sessions>
````

</details>

*Tool call — 2026-12-13 02:10:57*

````text
exec
text(await tools.write_stdin({session_id:33061,chars:'',yield_time_ms:1000,max_output_tokens:600}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.9 seconds
Output:

{"chunk_id":"fa68af","wall_time_seconds":0.83544325,"exit_code":0,"original_token_count":185,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n49\n -> append f59d90a6149f6534\n    sha256\n    append 4af7afb352e9f88e4a3903a7f340d064\n    sha256\n    prepend f3e5e7e616f6ec7ad6c8814ac19ed4ec1594a43ce0e1727665b124170a5d51ed\n    sha256\n    append b7a210b3b253fed520b7ebb9929d903b984f4572912e208ca792b5f3069202f1\n    sha256\n    append cf9f99bbdca9a761accfec95ad95a87ff627e1983022fb1bf8d1162c5c597fe6\n    sha256\n    prepend 6b1dfeaf\n    append 3efc501cb024e920\n    verify PendingAttestation('https://alice.btc.calendar.opentimestamps.org')\n\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:10:58</summary>

````text
<current_time_reminder>It is 2026-12-13 02:10:58 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:10:58</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 02:11:04*

````text
exec
await eval(load("ep"))(`cd ${load("otsbase")}; ../../checks/ots-env/bin/ots --no-cache info scales.pdf.ots |grep -E 'hash|Attestation|proof'; sha256sum scales.{tex,pdf} peano.{tex,pdf}; du -sh .; cat submission.txt; ls ../..|grep timestamps`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

File sha256 hash: 9e84be2967f6b045894f350db2ac3ff20fe7124b905569a3a5252231f67d940b
    verify PendingAttestation('https://btc.calendar.catallaxy.com')
    verify PendingAttestation('https://bob.btc.calendar.opentimestamps.org')
    verify PendingAttestation('https://finney.calendar.eternitywall.com')
    verify PendingAttestation('https://alice.btc.calendar.opentimestamps.org')
4aeaedfef0701b2e6cb54973d3b620043e5ed397cfc672c48e0f0c01b2afb55c  scales.tex
9e84be2967f6b045894f350db2ac3ff20fe7124b905569a3a5252231f67d940b  scales.pdf
ecd2a6fbe9705870bd732231fc749f1fd9cd88f6b7c03f38f3a18a16fd9616c3  peano.tex
081064efe473b7acd7857daf47eb2ee9cb923fd0e5baebeb9e160f0b48ea555b  peano.pdf
12M	.
Submitting to remote calendar https://a.pool.opentimestamps.org
Submitting to remote calendar https://b.pool.opentimestamps.org
Submitting to remote calendar https://a.pool.eternitywall.com
Submitting to remote calendar https://ots.btc.catallaxy.com
timestamps

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:11:04</summary>

````text
<current_time_reminder>It is 2026-12-13 02:11:04 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:11:08 UTC

All four OpenTimestamps calendars returned pending receipts for the [first archive](/home/scott/FPP-exponents/endpoint/timestamps/20261213T021053Z-current). It contains 24 PDFs, their 24 TeX sources and a [SHA-256 manifest](/home/scott/FPP-exponents/endpoint/timestamps/20261213T021053Z-current/SHA256SUMS). I’ll verify the Bitcoin block commitments as they become available.

*Tool call — 2026-12-13 02:11:13*

````text
exec
await eval(load('ep'))(`p=checks/ots-env/lib/python*/site-packages; grep -nE '^def (upgrade|stamp|create|make|verify)|\\.merge\\(|make_merkle|remote_calendar' $p/otsclient/cmds.py; grep -nE '^class (Timestamp|Detached)|def (make_merkle|merge|all_attestations|verify_against_blockheader|deserialize|serialize)' $p/opentimestamps/core/{timestamp,notary}.py|cut -c72-; sha256sum -c ${load("otsbase")}/prior/scales-v2.sha256`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

42:def remote_calendar(calendar_uri):
48:def create_timestamp(timestamp, calendar_urls, args):
93:        timestamp.merge(block_timestamp)
115:                    timestamp.merge(result)
142:    remote = remote_calendar(calendar_url)
147:def stamp_command(args):
182:    merkle_tip = make_merkle_tree(merkle_roots)
257:def upgrade_timestamp(timestamp, args):
294:        sub_stamp.merge(cached_stamp)
329:                        calendar = remote_calendar(calendar_url)
353:                            args.cache.merge(upgraded_stamp)
354:                            sub_stamp.merge(upgraded_stamp)
373:def upgrade_command(args):
422:def verify_timestamp(timestamp, args):
480:def verify_command(args):
548:def verify_all_attestations(timestamp, attestations_to_verify, args):
849:    append_commit_stamp.merge(tuple(commit_stamp.ops.values())[0])
mp.py:51:class Timestamp:
mp.py:84:    def merge(self, other):
mp.py:101:    def serialize(self, ctx):
mp.py:131:    def deserialize(cls, ctx, initial_msg, _recursion_limit=256):
mp.py:188:    def all_attestations(self):
mp.py:270:class DetachedTimestampFile:
mp.py:319:    def serialize(self, ctx):
mp.py:331:    def deserialize(cls, ctx):
mp.py:382:def make_merkle_tree(timestamps, binop=cat_sha256):
py:35:    def serialize(self, ctx):
py:77:    def deserialize(cls, ctx):
py:227:    def deserialize(cls, ctx):
py:289:    def verify_against_blockheader(self, digest, block_header):
py:309:    def deserialize(cls, ctx):
py:340:    def verify_against_blockheader(self, digest, block_header):
py:356:    def deserialize(cls, ctx):
scales.tex: OK
scales.pdf: OK

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:11:13</summary>

````text
<current_time_reminder>It is 2026-12-13 02:11:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:11:17*

````text
exec
await eval(load('ep'))(`p=checks/ots-env/lib/python*/site-packages; sed -n '145,193p;374,422p' $p/otsclient/cmds.py; sed -n '282,310p' $p/opentimestamps/core/notary.py; sed -n '274,342p' $p/opentimestamps/core/timestamp.py`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



def stamp_command(args):
    # Create initial commitment ops for all files
    file_timestamps = []
    merkle_roots = []
    if not args.files:
        args.files = [sys.stdin.buffer]

    for fd in args.files:
        try:
            file_timestamp = DetachedTimestampFile.from_fd(OpSHA256(), fd)
        except OSError as exp:
            # Most IO errors such as a missing file or bad permissions are
            # caught by argparse; we'll only get to this point if we can open
            # the file, yet there's still an IO error reading the contents of
            # it, which is a tricky thing to test.
            #
            # A neat trick is to try to timestamp a /proc/<pid>/mem file that
            # you have permissions for. On Linux at least, actually reading the
            # contents of these files is still not allowed, as you need the
            # correct magic sysctls or something, which gives us a nice OSError
            # to test with.
            logging.error("Could not read %r: %s" % (fd.name, exp))
            sys.exit(1)

        # Add nonce
        #
        # Remember that the files - and their timestamps - might get separated
        # later, so if we didn't use a nonce for every file, the timestamp
        # would leak information on the digests of adjacent files.
        nonce_appended_stamp = file_timestamp.timestamp.ops.add(OpAppend(os.urandom(16)))
        merkle_root = nonce_appended_stamp.ops.add(OpSHA256())

        merkle_roots.append(merkle_root)
        file_timestamps.append(file_timestamp)

    merkle_tip = make_merkle_tree(merkle_roots)

    if not args.calendar_urls:
        # Neither calendar nor wallet specified; add defaults
        args.calendar_urls.append('https://a.pool.opentimestamps.org')
        args.calendar_urls.append('https://b.pool.opentimestamps.org')
        args.calendar_urls.append('https://a.pool.eternitywall.com')
        args.calendar_urls.append('https://ots.btc.catallaxy.com')

    create_timestamp(merkle_tip, args.calendar_urls, args)

    if args.wait:
    for old_stamp_fd in args.files:
        logging.debug("Upgrading %s" % old_stamp_fd.name)

        ctx = StreamDeserializationContext(old_stamp_fd)
        try:
            detached_timestamp = DetachedTimestampFile.deserialize(ctx)
            old_stamp_fd.close()

        # IOError's are already handled by argparse
        except BadMagicError:
            logging.error("Error! %r is not a timestamp file" % old_stamp_fd.name)
            sys.exit(1)
        except DeserializationError as exp:
            logging.error("Invalid timestamp file %r: %s" % (old_stamp_fd.name, exp))
            sys.exit(1)

        changed = upgrade_timestamp(detached_timestamp.timestamp, args)

        if changed and not args.dry_run:
            backup_name = old_stamp_fd.name + '.bak'
            logging.debug("Got new timestamp data; renaming existing timestamp to %r" % backup_name)

           
… [4343 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:11:17</summary>

````text
<current_time_reminder>It is 2026-12-13 02:11:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:11:27*

````text
exec
let rs=await tools.web__run({open:[{ref_id:'https://github.com/Blockstream/esplora/blob/master/API.md'},{ref_id:'https://mempool.space/docs/api/rest'}],response_length:"short"});store('explorers',rs);text(String(rs).split(/\n/).filter(l=>/block-height|block\/:hash\/header|REST API|\:hash\/header|Esplora/.test(l)).map(t=>t.slice(0,200)).slice(0,9))
await eval(load('ep'))("for u in https://blockstream.info/api https://mempool.space/api; do echo \"$u\"; curl -fsS --max-time 5 \"$u/blocks/tip/height\"; echo; done; date -u -d @$(printf %d 0x6b1dfeaf)")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.4 seconds
Output:

["L168: # Esplora HTTP API","L183: You can also 【63†self-host the Esplora API server】, which provides better privacy and security.","L300: ### `GET /block/:hash/header`","L335: ### `GET /block-height/:height`"]
https://blockstream.info/api
979902
https://mempool.space/api
979902
Sun Dec 13 02:10:55 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:11:29</summary>

````text
<current_time_reminder>It is 2026-12-13 02:11:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:11:33*

````text
exec
await eval(load("ep"))(`p=checks/ots-env/lib/python*/site-packages; sed -n '256,330p' $p/otsclient/cmds.py; grep -nE 'def CheckProofOfWork|class CBlockHeader|def GetHash' $p/bitcoin/core/__init__.py; ls -d timestamps/*`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


def upgrade_timestamp(timestamp, args):
    """Attempt to upgrade an incomplete timestamp to make it verifiable

    Returns True if the timestamp has changed, False otherwise.

    Note that this means if the timestamp that is already complete, False will
    be returned as nothing has changed.
    """

    def directly_verified(stamp):
        if stamp.attestations:
            yield stamp
        else:
            for result_stamp in stamp.ops.values():
                yield from directly_verified(result_stamp)
        yield from ()

    def get_attestations(stamp):
        return set(attest for msg, attest in stamp.all_attestations())


    changed = False

    # First, check the cache for upgrades to this timestamp. Since the cache is
    # local, we do this very agressively, checking every single sub-timestamp
    # against the cache.
    def walk_stamp(stamp):
        yield stamp
        for sub_stamp in stamp.ops.values():
            yield from walk_stamp(sub_stamp)

    existing_attestations = get_attestations(timestamp)
    for sub_stamp in walk_stamp(timestamp):
        try:
            cached_stamp = args.cache[sub_stamp.msg]
        except KeyError:
            continue
        sub_stamp.merge(cached_stamp)

    new_attestations_from_cache = get_attestations(timestamp).difference(existing_attestations)
    if len(new_attestations_from_cache):
        changed = True
        logging.info("Got %d attestation(s) from cache" % len(new_attestations_from_cache))
        existing_attestations.update(new_attestations_from_cache)
        for new_att in new_attestations_from_cache:
            logging.debug("    %r" % new_att)

    while not is_timestamp_complete(timestamp, args):
        # Check remote calendars for upgrades.
        #
        # This time we only check PendingAttestations - we can't be as
        # agressive.
        found_new_attestations = False
        for sub_stamp in directly_verified(timestamp):
            for attestation in sub_stamp.attestations:
                if attestation.__class__ == PendingAttestation:
                    calendar_urls = args.calendar_urls
                    if calendar_urls:
                        # FIXME: this message is incorrectly displayed, disabling for now.
                        #
                        # logging.debug("Attestation URI %s overridden by user-specified remote calendar(s)" % attestation.uri)
                        pass
                    else:
                        if attestation.uri in args.whitelist:
                            calendar_urls = [attestation.uri]
                        else:
                            logging.warning("Ignoring attestation from calendar %s: Calendar not in whitelist" % attestation.uri)
                            continue

                    commitment = sub_stamp.msg
                    for calendar_url in calendar_urls:
                        logging.debug("Checking calendar %s
… [262 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:11:33</summary>

````text
<current_time_reminder>It is 2026-12-13 02:11:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:11:57*

````text
exec
await eval(load('epfile'))('checks/verify_receipts.py',String.raw`"""Verify the named archive once. Requires the OpenTimestamps Python libraries."""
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

man=directory/'SHA256SUMS'
inputs=[man]
for row in man.read_text().splitlines():
    digest,name=row.split('  ',1)
    p=directory/name
    assert sha(p)==digest, name
    if p.parent == directory and p.suffix in ('.tex','.pdf'): inputs.append(p)

suppliers=['https://blockstream.info/api','https://mempool.space/api']
headers={}
def block(h):
    if h not in headers:
        hashes=[fetch(site+'/block-height/'+str(h)) for site in suppliers]
        assert len(set(hashes))==1 and len(hashes[0])==64, hashes
        values=[fetch(site+'/block/'+hashes[0]+'/header') for site in suppliers]
        assert len(set(values))==1 and len(values[0])==160, values
        data=bytes.fromhex(values[0])
        hdr=CBlockHeader.deserialize(data)
        assert b2lx(hdr.GetHash())==hashes[0]
        CheckProofOfWork(hdr.GetHash(),hdr.nBits)
        headers[h]=(hdr,{'height':h,'block_hash':hashes[0], 'block_time_utc':utc(hdr.nTime),
                       'merkle_root':b2lx(hdr.hashMerkleRoot), 'header_hex':values[0]})
    return headers[h][0]

nanchored=0
allanchors=[]
calendars=collections.Counter()
for p in inputs:
    proof=directory/(p.name+'.ots')
    with proof.open('rb') as fb:
        ts=DetachedTimestampFile.deserialize(StreamDeserializationContext(fb))
    assert ts.file_hash_op==OpSHA256() and ts.file_digest.hex()==sha(p),p.name
    anchors=[]
    for msg,att in ts.timestamp.all_attestations():
        if isinstance(att,PendingAttestation):
            calendars[att.uri]+=1
        if isinstance(att,BitcoinBlockHeaderAttestation):
            att.verify_against_blockheader(msg,block(att.height))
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
`,">")
await eval(load('ep'))(`checks/ots-env/bin/python checks/verify_receipts.py ${load("otsbase")}`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:


{
 "checked_at_utc": "2026-12-13T02:11:57+00:00",
 "manifest_sha256": "a978e943c3edc713b28570140be8c22b77ae2cdbbcfd0f330600c6d4f9da9a5e",
 "file_count": 49,
 "bitcoin_proof_count": 0,
 "pending_attestations": {
  "https://btc.calendar.catallaxy.com": 49,
  "https://bob.btc.calendar.opentimestamps.org": 49,
  "https://finney.calendar.eternitywall.com": 49,
  "https://alice.btc.calendar.opentimestamps.org": 49
 },
 "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:11:57</summary>

````text
<current_time_reminder>It is 2026-12-13 02:11:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:12:13*

````text
exec
store("otscheck",`async(d=load("otsbase"),upgrade=true)=>{let r=await tools.exec_command({cmd:\`set -eu; cd /home/scott/FPP-exponents/endpoint; d=\${d}
\${upgrade?\`if [ ! -f "$d/verified.json" ]; then
 (cd "$d"; if [ ! -d pending-original ];then mkdir pending-original; cp -p *.ots pending-original/; fi
 if test -f SHA256SUMS.ots.bak; then mkdir -p backup; for f in *.ots.bak; do mv "$f" "backup/$f.$(date -u +%s)";done;fi
 ../../checks/ots-env/bin/ots --cache ../../checks/ots-cache upgrade SHA256SUMS.ots *.pdf.ots *.tex.ots > upgrade.txt 2>&1 || true; head -10 upgrade.txt)
fi\`:""}
checks/ots-env/bin/python checks/verify_receipts.py "$d"\`,yield_time_ms:1000});text(r)}`)
store("otsarchive",`async(label,selection)=>{let r=await eval(load("stampEP"))(label,selection);while(r.session_id){r=await tools.write_stdin({session_id:r.session_id,chars:'',yield_time_ms:15000,max_output_tokens:300});text(r)}if(r.exit_code===0)await eval(load("ep"))("d=$(ls -dt timestamps/*-"+label+" | head -1); checks/ots-env/bin/python checks/verify_receipts.py \\"$d\\"");}`)
await eval(load('epfile'))("checks/stamps.md",String.raw`2026-12-13 02:10 Scott requested every new major version be hashed and timestamped in Bitcoin. All 24 current PDFs and corresponding TeX (20 endpoint plus 4 parent) copied under endpoint/timestamps/20261213T021053Z-current per file .ots + SHA256SUMS.ots for all including all frozen SHA files and sources; pending through all 4 calendars as of 02:12, see pending.json. Verified timestamps via official https://opentimestamps.org/ and https://github.com/opentimestamps/opentimestamps-client; installed isolated checks/ots-env, no wallet, no local node. Checks via local library reading OTS, hashing files, when available verify remote block height and exact headers against both https://blockstream.info/api and https://mempool.space/api, locally check hash, proof-of-work and OTS Merkle branch. Not full-node consensus. API reference https://github.com/Blockstream/esplora/blob/master/API.md. V8 helper await eval(load("otsarchive"))("shortlabel","file.tex file.pdf [more]") manually after every new major draft built and checked & epfreeze. Takes ~2s. await eval(load("otscheck"))(d=load("otsbase"),upgrade=true) e.g. after 15-30 min as useful, if session_id poll write_stdin. Runs ots --cache upgrade then checks/verify_receipts.py. Preserve all originals and manifest even on upgrades. Once complete batch, compare with receipts, give user verified.json link and direct Bitcoin block with timestamp. Need recheck any pending before final. Local archive only no publishing.
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:12:13</summary>

````text
<current_time_reminder>It is 2026-12-13 02:12:13 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:12:17 UTC

I checked all 49 receipts against the archived files and manifest. They match, and all four calendars still list them as pending. I’m returning to the geometry now, starting with what would happen if the second difference jumped by an arbitrarily large factor when the angle doubled.

*Tool call — 2026-12-13 02:12:26*

````text
exec
await eval(load('epfile'))("checks/shape.md",String.raw`Current 02:12. New steering timestamp Bitcoin (see checks/stamps.md). First batch 02:10:53 pending, check after 02:30 or whenever next major version. MAIN frontier try prove uniform doubling d_t(2u)≤C d_t(u) via ballistic contradiction scaled above, remove shape assumptions as much as possible. Main new files this context corridors.tex/pdf v2, support.tex/pdf v1, peano.tex/pdf v1 (combined self-contained W,C Peano+gap matching), scales.tex/pdf v2 (new upper all directions via B_ρ + quantitative C1,.5−ε). All checks/{base}-check.md. User already informed of these breakthroughs. 
Other important insight: once uniform C1,.5−ε, dual norm has polynomial angular modulus lower (for support slopes), so cone lemma for t arbitrary via successive support drift |p_v−p_w|≤C (excess)^δ/(1+δ) when neighboring lengths comparable. Strict convexity ⇒ angular o(1) from support small, not necessarily quantitative; good enough outward local geometry at fixed large S. Erasure issue J only subexp from corridors, but now C1 power ⇒ local thin improvement tube in union of rays with nearly same support, no direction confinement unless doubling. Need use newly advanced fast-crossing technique or less expensive erasure to get outward lower for all t. Goal quantitative sharp lower d_t(u)≳u². 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:12:26</summary>

````text
<current_time_reminder>It is 2026-12-13 02:12:26 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:12:44</summary>

**Developing doubling contradiction**

**Bounding jump growth**

</details>

<details><summary>Reasoning summary — 2026-12-13 02:12:58</summary>

**Selecting record-breaking scales**

**Choosing intermediate time scales**

</details>

<details><summary>Reasoning summary — 2026-12-13 02:13:10</summary>

**Developing normalized lower bounds**

</details>

*Tool call — 2026-12-13 02:13:15*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`If full doubling hard, to prove polynomial strict lower d_t(u)≥c u^P: if false take r=log(1/u), f(r)=−log(d_t(u)/u)=log R nondecreasing with f/r unbounded. n=e^{r+2f(r)}. B good if (1−2ρ) f(r)−ρr near running maximum. Since f/r→∞ somewhere, there are dyadic index steps with huge increments ABOVE all past envelope: choose point in middle of such increment, u,δ such that d_t(2u)≫δ≫d_t(u), n=u/δ², Q=u/δ and B(hn,t)≈√h Q for every fixed h>0. Can take f/r→∞ there so Q=n^{.5−o(1)}, u=n^−o(1). Need actual fluctuation records nondegenerate. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:15:09</summary>

````text
<current_time_reminder>It is 2026-12-13 02:15:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:15:11*

````text
exec
text([load("ep"),load("epfile"),load("otsarchive"),load("otscheck")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}","async(p,t,mode=\">>\")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'\n${t}\nENDX`)","async(label,selection)=>{let r=await eval(load(\"stampEP\"))(label,selection);while(r.session_id){r=await tools.write_stdin({session_id:r.session_id,chars:'',yield_time_ms:15000,max_output_tokens:300});text(r)}if(r.exit_code===0)await eval(load(\"ep\"))(\"d=$(ls -dt timestamps/*-\"+label+\" | head -1); checks/ots-env/bin/python checks/verify_receipts.py \\\"$d\\\"\");}","async(d=load(\"otsbase\"),upgrade=true)=>{let r=await tools.exec_command({cmd:`set -eu; cd /home/scott/FPP-exponents/endpoint; d=${d}\n${upgrade?`if [ ! -f \"$d/verified.json\" ]; then\n (cd \"$d\"; if [ ! -d pending-original ];then mkdir pending-original; cp -p *.ots pending-original/; fi\n if test -f SHA256SUMS.ots.bak; then mkdir -p backup; for f in *.ots.bak; do mv \"$f\" \"backup/$f.$(date -u +%s)\";done;fi\n ../../checks/ots-env/bin/ots --cache ../../checks/ots-cache upgrade SHA256SUMS.ots *.pdf.ots *.tex.ots > upgrade.txt 2>&1 || true; head -10 upgrade.txt)\nfi`:\"\"}\nchecks/ots-env/bin/python checks/verify_receipts.py \"$d\"`,yield_time_ms:1000});text(r)}"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:15:11</summary>

````text
<current_time_reminder>It is 2026-12-13 02:15:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:15:13*

````text
exec
await eval(load("ep"))("cat checks/shape.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 01:49. Target all directions uniform susceptibility of dual h(p)=inf_t g(t)−pt, −h''≤C (shape quadratic lower). Key insight: in planar FPP Busemann gradients B^p, finite-thickness analog from stationary propagation, use determinant identity for stationary cocycles/compensated compactness.
 E det(grad(B^q−B^p),grad(B^r−B^q)) = det(ζ_q−ζ_p,ζ_r−ζ_q) = (q−p)(r−q)(t_{q,r}−t_{p,q}), ζ_p=(h(p),p), t=−h'.
Equivalent expected weighted incidence of 3 independent competition paths/tilts at one plaquette via monotone order. Need O(Δ³) for q−p=r−q=Δ to prove upper scale. First moments O(Δ) (nonnegative increment along transverse in strip/half-plane). Independent two gives O(Δ²), need 3-arm Vandermonde repulsion. Explore via BK/BKR, gluing and FKG or synchronous coupling of stationary gradients. Alternative finite strips Burgers evolution shock coalescence. 

Finite strips [0,N] adjacent ordered starts 0,1,2, terminal tilt p<q<r. Define F^p(i)=min_j d(i,j)−p j, spatial slopes D^p_i=F^p(i)−F^p(i+1), increasing in p by Monge, E D^p_i=p. A_i=D^q_i−D^p_i, B_i=D^r_i−D^q_i ≥0 mean Δ. E A_0 B_1 = ∫P(first wins at p, second at q, third at r for starts 0,1,2 with lags α,β on adjacent pairs) dαdβ. Thus three disjoint geodesic arms to terminal, two competition interfaces survive. Determinant estimate may be equivalent to E A_0 B_1 ≤C Δ³. Need three-arm repulsion. One approach condition middle geodesic form wall, disjoint events in independent sectors, all three arms force pair tests AB,BC,AC. Dynamic directed FPP d_i(t) spatial profiles update by local truncation, discrepancy masses a,b evolve as prioritized conservation shifts. Flux difference equals same-cell crossings, need O(Δ³) local co-occurrence.

Correlations C_AB(r)=E A_0 B_r. Block length R~Δ^{-2} gives ∑_{r≤R} C(r)≤C by variance and mean, average O(Δ²). Conservation of two discrepancy fields means skew product E A(0) J^B(r)−J^A(0) B(r) = Δ²(v_B−v_A) for all r. Summing C gives only O(1) velocity. Need extra Δ via local repulsion/variation. H(i,j,k)= E(∑A_i..j)(∑B_j..k) weighted triple competition area. Compare via changing gaps using spatial shift coupling acting on middle labels or outer labels. Goal H(0,1,2) ≤ C Δ³: natural growth H(0,R,2R) ~ R²Δ² by R=Δ^-2, so amplification H(R)≳R^{5/2} (not R³!) needed for flux alias. 

NEW COLLISION ROUTE to bypass curvature. Need universal upper Var≤ C n /√w at effective width w by conditional collisions across cuts + spatial increment variance or tube saturation Var≤Cw. At n^{1/3} ≪Q, choose width r≪Q² large, show conditional overlap ≤C/√r per time. Past profile F(y) + independent future copies G(y),H(y) ⇒ minima Y1,Y2. Given F, two copies. For stationary BROWN spatial increments F,G,H, simultaneous minimizers within unit have probability w × w^{-3/4} × w^{-3/4} via planar correlated Brownian survival cone angle 2π/3 on both sides. Need universal 3-profile combinatorics, contact shift, determinant or stationarity
… [9388 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:15:13</summary>

````text
<current_time_reminder>It is 2026-12-13 02:15:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:15:18*

````text
exec
await eval(load("ep"))("cat scales.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 14407)
Total output lines: 658

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.09in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[hypertexnames=false,colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={A shape-dependent bound for planar lattice passage times}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small A shape-dependent bound on the square lattice}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\Cov}{\operatorname{Cov}}
\newcommand{\Var}{\operatorname{Var}}
\newcommand{\one}{\mathbf 1}
\newcommand{\norm}[1]{\left\lVert #1\right\rVert}
\newcommand{\ps}[1]{\norm{#1}_{\psi_1}}
\newcommand{\diff}{\mathop{}\!{\rm d}}
\newcommand{\eps}{\varepsilon}
\newcommand{\cB}{\mathcal B}
\newcommand{\cD}{\mathcal D}
\newcommand{\cI}{\mathcal I}
\newcommand{\cS}{\mathcal S}
\newcommand{\sd}{\operatorname{sd}}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{cor}[prop]{Corollary}
\numberwithin{equation}{section}
\newcommand{\cR}{\mathcal R}
\newcommand{\cX}{\mathcal X}
\newcommand{\cK}{\mathcal K}
\newcommand{\Sd}{\Sigma_n}
\newcommand{\dd}{\mathfrak d}
\newcommand{\subg}{\partial\mu}
\newcommand{\Tmin}{\tau_*}
\newcommand{\diam}{\operatorname{diam}}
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
\title{A shape-dependent fluctuation bound\\for planar lattice first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This draft proposes an upper bound in all directions at once for planar lattice passage times. The scale in the bound is defined directly from the time constant by inverting symmetric second differences. Strict convexity suffices for the argument. In particular no power lower bound on the second differences is imposed. We also deduce that the shape has a H\"older continuous derivative of every order below~$1/2$. The fluctuation bound gives a power improvement on the diffusive scale wherever the second differences admit a power lower bound, and the one-third pow
… [37152 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:15:18</summary>

````text
<current_time_reminder>It is 2026-12-13 02:15:18 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:15:25 UTC

I found a way to narrow the flat-direction problem. If the shape has no lower bound by any finite power, there are scales where a whole interval of slopes costs essentially the same, yet doubling the interval makes the cost jump. I’m checking whether independent route choices at those scales force a contradiction.

<details><summary>Reasoning summary — 2026-12-13 02:15:38</summary>

**Examining independent path costs**

</details>

*Tool call — 2026-12-13 02:15:39*

````text
exec
await eval(load("ep"))("cat checks/outward-check.md; sed -n '55,335p' outward.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Outward draft own review v1, 2026-12-13

No independent review or external distribution. First review of the proposed proof, small clarity edits for v2. Relies on lattice.tex exclusively (plus BK/FKG, Efron-Stein).

* Geometry at any near-optimal point p: comparison with horizontal strip route and coercivity controls physical radius of endpoints and whole curve even near terminal. Comparison with rounded tilted terminal gives all segments with an endpoint near p angular control at radius n. On longer side of route propagate to all radii by dyadic triangles as in lattice.tex; on shorter side use triangle with comparable known slope and exposed differentiable direction. Uniform as lower test radius→∞. O(1) neighbor w near p acceptable. 
* Planarity of rays: two left sources ordered i<j; A path from lower to right boundary disjoint from B prefix ⇒ vertical ray down from endpoint of B must intersect A. Rectangle boundary endpoints alternate, extend to exterior if needed. Similar above. Correct for walks; ray at face still valid. 
* Outward shift R: Dijkstra labels every strict winner edge exactly on path. Loss only at conflict with opposite shifted edge; opposite prefix forces point of P at same x ±1 at least R−1 away. Cannot occur if regular above √R. Integrated L_R ≤stretched exp even allowing O(R) possible slack via erasing up to R² in presence of union of failures, then use weighted H dyadic bounds. Works for chosen alternative P_* with at most two uses per vertex, total adjusted cost ≤U+2. 
* Switch at c∈(Δ+1,Δ+2) occurs if P,Q meet and B source initially strict. Q changes from B to A because A−B nonincreasing there. Prefix to successor w on A plus remaining Q strictly A, cost ≤U+2. Contact at predecessor p with allowance O(2+edge weight). Large weights/failed regularity have vanishing integrated probability via erasure as S→∞, before R choice. Near p, overlong backward returns from either side excluded by cones, p far from initial face since r→∞. B band above the two paths remains strict B by cost ordering and ray topology. Translated band down R lies inside A, all inner edges have fresh destinations since neither old translated preimage nor destination claims these locations in coupling. Outer vertical connectors copied or fresh; prescribed path controls and conditional open path near τ_* give fixed success probability p_S. Shape gap μ>m∥·∥1 beats costs. Choose R large after S. 
* Flat nondegenerate somewhere via tilted pressure and Legendre as in lattice.tex, same step arguments valid if q near slopes known up to n/2 with exponent ρ. BK full geodesics gives positive meeting probability from continuity and nonconstant law. Sum outward gain ⇒ Q²≥cW. 
* Seed lower: edge covariance summed over strict high-edge count in middle tube by strict comparison ⇒ sd ≥n^1/6. Bootstrap angular aperture by increasing β, records use ρ just below previous β. Record property on s≤n/2 contains all needed t' since 
… [33195 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:15:39</summary>

````text
<current_time_reminder>It is 2026-12-13 02:15:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:15:49*

````text
exec
await eval(load("ep"))("cat checks/overlap.md | head -80; cat checks/corridors-check.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13. Work towards sharp AB aggregate squared collision at natural n^2/3 bins.
Target compare Doob variance to aggregate entrance/exit probability K^2/3, using new growth and separating. Fixed K, n sufficiently large. Prefer direct prelimit and ignore o_{n;K}(1) errors.
V = sum E conditional square of visit to cell j within step i given F_i. Control rough cells by charging to V. For bad visit j and first dyadic good S steps from i (path inside D S^2/3 of j and cost >= S n-D S^1/3 and unit roughness <= D S^C), resample all those steps in enlarged cylinder of radius C_D S^2/3. With p_D probability get cheap connection all inner endpoints (first+last thirds regular, middle cheap trials from S). New path must visit cylinder. Old existence of bad choice is rare event E local to enlarged cylinder. Thus a=conditional prob given F_i of that bad choice <= p_D^-1 Pr(E | first step inside cylinder) b(F_i exterior) where b prob of visit to enlarged cylinder within S conditional only F_i outside. Multiply for independent replacement marks also. Sum E a^2 <= p_D^-2 Pr(E) S^C V. Prove Pr(E)<=S^-A via independent Z_h on dyadic annuli [0,1],[1,2],... up to S^5/6 and weighted dyadic errors B_h. For S good use anchor at S^5/6 and midpoints to control positions from cell j at 1 through S^1/3 if B_h bounded (a high fraction with failure S^-A for large threshold). Use tube for unit path and X_0. Restriction test failures up to S^5/6 cost exp(-S^c) by gap. If no good, terminal anchor via backwards dyadic position bounds near K, losing polynomial in K-i+1 and summable, with moments. 
V<=C min(Pin,Pout)+.1V+O(1) from good displacement. Var<=CV+O(1) conditional Efron-Stein resample step spatial cell, positive expense bounded by old error plus fresh connector toll (add as mark in E). Upper via test for Doob increment of i+1 against sum_j a_ij (G_j/p-1), a_ij=Pr(X_i in j|F_i), G_j local rare cheap route through middle third of next step, gain H>>M² with entrance in j on all good steps (same for any affected path) joining endpoints via unchanged first/last third connectors. Loss deterministic bounded by roughness^C independent H, paid by Cauchy and V erasure. Squared test norm <=C_H sum E a_ij² by bounded overlap. Alternative upper via future-only weighted CS.
# Contacts without curvature, first pass
Own review only, no subagents. v1 inventory. No open flaw found in first pass.
* Hypotheses useful law with exp moment. vBK strict comparison applied in direction where old strictly more variable (subcritical oriented mass, both new and old laws useful). Both laws pass Kesten and moment bounds. Any old geodesic cost comparison to T+ gives heavy density. Norm angular restrictions nowhere used. (U) excludes deterministic positive law. 
* Compressed covers: orthogonality L2 of both coordinate velocities, Cauchy with summable 2^{-k/2} ensures weight 2^{-3k/2} before summing descendants. e_H ≤C0; ceil radius +3 allows both roundin
… [2203 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:15:49</summary>

````text
<current_time_reminder>It is 2026-12-13 02:15:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:15:58*

````text
exec
await eval(load("ep"))("cat checks/lower-ideas.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Goal matching lower via moving lower source outward by large fixed R. For strict A winner path P, any B reached before touching P stays in upper component of strip cut by P. Destination conflict at P−R e2 requires a B witness there, i.e. upper component below P by R. Then P must have another point same x lower by R (vertical ray). On good scale R or larger such overhangs excluded by shape/cone along P at each point. Local probability exp(−c R^η), weighted at contacts via erasure J(CR) polynomial. Similarly B winner and isotropic. Thus outward shift has almost no expense. Need strict improvement in gaps from new unused field near first merging event. 

KEY strict gain: if two old optimizer routes merge (or near) then along B route Q at c=W+δ (A wins, δ fixed positive), strict B ends at some first switch w to strict A; exists if Q reaches P or within d≤δ/2. Difference H=A−B nonincreasing along Q. Through w use minimizing A prefix, then Q suffix, all strict A, near U+δ. Adjacent strict B point p. Can translate this alternate A-only route down by R. Want force cheap detour in fresh gap near p saving >δ. For fixed L large independent of R, old regular tests all scales L and larger near p hold except exp small weighted by J(poly(L)). Need strict B rectangle at offset ABOVE A-route near p, earlier in time along B prefix; A receives full translate at R, B remains in place. Translated B rectangle *unused* if all target old locations R below are strict A (overhang-free by good regularity). Thus iid fresh cheap patch length L sufficient. 

Ensure merger early (before n−L depth) via BK on prefixes *in truncated strips* when F_i,F_j low but nondegenerate. If geodesics avoid each other to first hit n−L, self-avoiding prefixes disjoint and give disjoint occurrences F_{n−L}≤threshold+o(Q) by uniform remaining tilt lower (for ζ2≠0, tail endpoints poly n and union; for isotropic no tilt). Prob of truncated low ≤P(F_n≤threshold+o(Q))+o(1) by independent continuation from selected endpoint. At small separations r≤εW, F_i≈F_j on Q scale by equicontinuity, p(low)−p(low)^2>0 ⇒ positive chance of early meeting. BK for Borel AB noise use BKR with path-distance neighborhoods, giving near approach not exact; B enters strict A if c=W+δ and near within cost ≤δ/2. Thus switch occurs by early meeting. Need p far from sources: if i,j separated r≥R and |W|≤c r, arrival at B source before A. For r~εW≫Q true. Cone around p via regular tests at p for all scales L and larger; for B prefix at radii up to n−p1 use tail and triangle; at larger radii need initial/terminal location control or early meeting at depth ρn. 

Backward cone at p: for x on Q earlier, r=|x−p|≥L, n−p1≥4r use y forward tail at radius r, cone by flat minimization. Triangle d(x,p)+d(p,y)≤d(x,y)+δ implies x→p close by applying angular inequality to s of y−x (need know direction; convexity at y−p alone via approximate supporting plane of x→y typical). If n−p1≤4r use V(x)
… [16869 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:15:58</summary>

````text
<current_time_reminder>It is 2026-12-13 02:15:58 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:16:15</summary>

**Comparing crossed endpoint offers**

</details>

*Tool call — 2026-12-13 02:16:15*

````text
exec
await eval(load("ep"))("cat checks/shape.md | tail -10")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


2026-12-13 02:07 IMPORTANT immediate consequence quantitative C^{1,1/2−ε} smoothness via covariance lower! Given scales.tex build v1 var upper B², physical width w(s)=s d_t^{-1}(B/s)≤ B² (actually ≤B R by convexity). Uniform confinement to width Cw via §7 path localization using same pair estimate at x=1 n arbitrary, strict gap, scales fixed Q=B, w→∞, s=o(n). For middle subpath from n/4 to3n/4 strict heavy by vBK (U) uniform all slopes. Then covariance independent edges ⇒ sd≥c√(n/w), so B^4≥n. Since B≤C n^ρ R^{1−2ρ} get R≥c n^{(1/4−ρ)/(1−2ρ)} arbitrary ρ small. Invert n=u/d_t(u)^2, R=u/d_t(u), so d_t(u)≤C_ε u^{3/2−ε} uniformly, g∈C^{1,1/2−ε}. Also when s varies continuously at least fixed slope q(s,t) rounding. This is a new important quantitative regularity on all directions for ν{m}<1/2. Need verify geometry and derivations carefully. Want endpoint 1/2 via bootstrap B≈R, then stronger using lower bound f shape entropy.

NEXT GOAL quantitative strict convexity by uniform doubling d_t(2u)≤C d_t(u). If fails along u→0,t variable, choose u interval d_t(u) negligible, d_t(2u) much larger. Choose intermediate δ, n=u/δ² ≫1, Q=u/δ, w=nu=Q². Then for fixed h>0 rescaled shape h n d_t(u v/h)/Q tends to 0 for |v|≤h and ∞ for |v|≥2h. R(hn,t)≈√h Q, width≈h w at every fixed ratio (ballistic in scaled coordinates). Scales.tex supplies O(√h Q) error if envelopes comparable. Independence of time slabs and BKR, pressure -> nonconstant iid metric costs? Such directed cone metric with fluctuations √time, travel all velocities in cone at zero shape impossible by repeated competing path choices between two speeds (strict convex argument). Also Brownian saturation via outward lower. Need proof via exhaustion over all h, prove contradiction to flattening. 

Current 02:12. New steering timestamp Bitcoin (see checks/stamps.md). First batch 02:10:53 pending, check after 02:30 or whenever next major version. MAIN frontier try prove uniform doubling d_t(2u)≤C d_t(u) via ballistic contradiction scaled above, remove shape assumptions as much as possible. Main new files this context corridors.tex/pdf v2, support.tex/pdf v1, peano.tex/pdf v1 (combined self-contained W,C Peano+gap matching), scales.tex/pdf v2 (new upper all directions via B_ρ + quantitative C1,.5−ε). All checks/{base}-check.md. User already informed of these breakthroughs. 
Other important insight: once uniform C1,.5−ε, dual norm has polynomial angular modulus lower (for support slopes), so cone lemma for t arbitrary via successive support drift |p_v−p_w|≤C (excess)^δ/(1+δ) when neighboring lengths comparable. Strict convexity ⇒ angular o(1) from support small, not necessarily quantitative; good enough outward local geometry at fixed large S. Erasure issue J only subexp from corridors, but now C1 power ⇒ local thin improvement tube in union of rays with nearly same support, no direction confinement unless doubling. Need use newly advanced fast-crossing technique o
… [641 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:16:15</summary>

````text
<current_time_reminder>It is 2026-12-13 02:16:15 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:16:28</summary>

**Testing disjoint-path anti-concentration**

</details>

*Tool call — 2026-12-13 02:16:28*

````text
exec
text(load("otsbase"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

timestamps/20261213T021053Z-current
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:16:28</summary>

````text
<current_time_reminder>It is 2026-12-13 02:16:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:16:47</summary>

**Testing truncated lag bound**

**Checking fixed-window localization**

</details>

#### Astra — 2026-12-13 02:16:51 UTC

There’s a promising way to force the meeting that the lower bound needs. I can give both routes the same narrow range of destinations. Moving one route then incurs a terminal cost. Averaging over the destination and using planarity may cancel that cost even when the shape is very flat.

*Tool call — 2026-12-13 02:17:10*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`
02:16 BREAKTHROUGH flat interval impossible via averaging terminal + outward gain. Suppose at some sequence n→∞, t, w→∞, Q=√w, for central slope t and all offsets |j|≤w the strip costs reduced by a linear functional have errors o(Q) including expectation and shape uniformly. Choose starts i<j, r=j−i∈[.1w,.2w], terminal penalty λ|Y−a|−pY with λ tiny fixed independent of n, same for both, center a near tn. Denote F_i(a) min adjusted; always |F_i(a+b)-F_i(a)|≤λ|b|. Monge: Z_i=F_i(a−R)−F_i(a) increasing i, differences D=F_i−F_j increasing a. Expected F functions convex in displacement, flat via L^1 small, imply E[Z_{i+R}−Z_j] absolute o(R/Q) for all starts. In bounded terminal window, mean *Monge* weight T(i,y)-T(j,y) change o(1), so can reroute B via same terminal as A with ≤1 slack w.h.p., enough for Δ+c switch and gain. Endpoints in bounded window w.h.p. for fixed λ via cone tests at deterministic reference center (or finite cutoff chosen random). Apply outward lower Dijkstra coupling, new field shifts both start & terminal of A by −R, competition between F_{i−R}(a−R) and F_j(a) with lag c. Marginal expectation first unchanged. Thus for all such r,a with high meeting probability, integrated C_{i−R,j}(a−R,a)−C_{ij}(a,a)≥b_*>0 independent λ. Split into change of i and terminal change. Change of i telescopes in r at step R, o(Q²)/w=o(1). Second .5 E Z_{i−R}²≤.5 λ²R² tiny plus E[(F_{i−R}(a)−F_j(a))Z_{i−R}]. Average a over window length w, integrate by parts since D monotone and Z increment of F_{i−R}, bound by E sup|F_{i−R}|·(sup D−inf D + boundary D) R/w=o(1)! Need sup via flat uniform q or summation by parts + L². No need derivative control except bounded terminal Monge for meeting. Main issue erasure J for no quantitative lower; need improve. Need use flat interval Q case arising from no polynomial d lower with both ends steep so costs o(Q) via alternating near-endpoint velocities with B=o(Q). 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:17:10</summary>

````text
<current_time_reminder>It is 2026-12-13 02:17:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:17:15*

````text
exec
await eval(load("ep"))("cat corridors.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 12911)
Total output lines: 581

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.09in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[hypertexnames=false,colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Contacts in planar lattice first-passage percolation}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Contacts without curvature on the square lattice}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\Cov}{\operatorname{Cov}}
\newcommand{\Var}{\operatorname{Var}}
\newcommand{\one}{\mathbf 1}
\newcommand{\norm}[1]{\left\lVert #1\right\rVert}
\newcommand{\ps}[1]{\norm{#1}_{\psi_1}}
\newcommand{\diff}{\mathop{}\!{\rm d}}
\newcommand{\eps}{\varepsilon}
\newcommand{\cB}{\mathcal B}
\newcommand{\cD}{\mathcal D}
\newcommand{\cI}{\mathcal I}
\newcommand{\cS}{\mathcal S}
\newcommand{\sd}{\operatorname{sd}}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{cor}[prop]{Corollary}
\numberwithin{equation}{section}
\newcommand{\cR}{\mathcal R}
\newcommand{\cX}{\mathcal X}
\newcommand{\cK}{\mathcal K}
\newcommand{\Sd}{\Sigma_n}
\newcommand{\dd}{\mathfrak d}
\newcommand{\subg}{\partial\mu}
\newcommand{\Tmin}{\tau_*}
\newcommand{\diam}{\operatorname{diam}}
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
\newcommand{\mt}{\mu_{\rm v}}
\newcommand{\bx}{\mathsf B}
\newcommand{\mI}{\mathcal I}
\newcommand{\mT}{\mathcal T}
\newcommand{\mP}{\mathcal P}
\newcommand{\mV}{\mathcal V}
\newcommand{\mE}{\mathcal E}
\newcommand{\mH}{\mathcal H}
\newcommand{\mL}{\mathcal L}
\newcommand{\cA}{\mathcal A}
\newcommand{\cG}{\mathcal G}
\newcommand{\mJ}{\mathfrak J}
\newcommand{\mQ}{\mathcal Q}
\newcommand{\mB}{\mathcal B}
\newcommand{\db}{d_\infty}
\newcommand{\mb}{\mathfrak b}
\title{Contacts without curvature\\in planar lattice first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This draft proposes a contact bound for the competition of two ordered populations in a strip. The only geometric 
… [37151 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:17:15</summary>

````text
<current_time_reminder>It is 2026-12-13 02:17:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:17:34*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`
Endpoint pinning: for T_i(y)=strip cost, fix p supporting t, q=p−λ/2. For min_x d(x,a)+q(x−a)=Z_q(a) from any x, optimizer x_+>i w.h.p. for |i|+|a−nt|=o(n) since g strictly convex differentiable. For y>a, by Monge T_i(y)-T_i(a)≥T_{x_+}(y)−T_{x_+}(a)≥Z_q(y)−Z_q(a)+q(y−a). Z_q spatial L² increments ≤C|y−a| by corridors and reversal. Maximal over H by dyadic chaining ≤C√H log H (L²). Thus for all y>a+L the penalty λ|y−a| beats reduced T difference except probability O((log L)^2/(λ² L)). Analog y<a. Hence endpoint tight for fixed λ. Expected Monge over terminal distances fixed L is o(1) from convexity and o(n) errors uniform (only differentiability). Force switched route. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:17:34</summary>

````text
<current_time_reminder>It is 2026-12-13 02:17:34 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:17:49</summary>

**Constructing geodesic corner tests**

</details>

*Tool call — 2026-12-13 02:17:49*

````text
exec
await eval(load("ep"))("sed -n '135,385p' lattice.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


Suppose~\eqref{gap} holds. Choose~$v>\Tmin$ with~$\nu([v,\infty))>0$. This is possible since~\eqref{C} excludes a constant law. Put~$\tau_e^+=\tau_e+\one_{\{\tau_e\ge v\}}$. Use~$T^+,\mu^+$ for this law. There is a neighborhood of~$t_0$ and~$b_1>0$ such that
\begin{equation}\label{strict}
 \mu^+(1,t)-\mu(1,t)\ge b_1
\end{equation}
in this neighborhood. This is the strict comparison of van den Berg and Kesten and of Marchand~\cite{vBK,Mar}. Indeed the original law is strictly more variable in the increasing concave order. When~$\Tmin>0$ and the atom there is at least the critical oriented bond probability, divide both laws by~$\Tmin$. They have the same atom at one, and~\eqref{gap} puts the direction strictly outside the percolation cone, so the version in~\cite[Theorem~4.2 and Lemma~9]{AD} applies. In the other cases the original strict comparison for useful laws applies, by~\eqref{W}. Continuity gives the neighborhood. In particular every geodesic from~$x$ to~$y$ contains at least~$T^+(x,y)-T(x,y)$ edges with~$\tau_e\ge v$, by testing this same path in the increased weights. Estimate~\eqref{basic} applies to~$T^+$ as well.

\subsection{Curvature}
For~$t$ close to~$t_0$ and~$\zeta\in\subg(1,t)$ one has
\begin{align}
 &|\zeta|\le C,\qquad |\zeta_2|\le\mu(e_2)-c_1,\label{vcoerc}\\
 &\mu(z)-\zeta\cdot z\ge c_1 |z|\,\angle(z,(1,t))^2-C|z|\,|t-t_0|^{p_0}
 \qquad(z\ne0).\label{ang}\\
 &\zeta_2=b_0+2a(t-t_0)+O(|t-t_0|^{p_0/2}).\label{grad}
\end{align}
The angular inequality is~\cite[Lemma~2.2]{AB}. It follows by bounding the second difference at~$t,t+u/2,t+u$ from below by~$a u^2/2-C(|t-t_0|^{p_0}+|u|^{p_0})$, then using convexity to extend the bound away from the ray. In particular testing~$\pm e_2$ gives~\eqref{vcoerc}. For~\eqref{grad}, bound the subgradient by the two secants of~$g$ of length~$|t-t_0|^{p_0/2}$ at~$t$, using~\eqref{C}. At~$t=t_0$ use differentiability.

We give a useful convention for random minima. The tilted cost
\begin{equation}\label{V}
 V(x)=\min_{z\in\Z}\big\{d(x,(n,z))-\zeta\cdot(n,z)\big\}
\end{equation}
is finite and attained almost surely, by~\eqref{vcoerc} and the shape theorem, or just by~\eqref{basic} and a union bound. The same holds for free costs. For any fixed starting point~$s_i$ the following crude bounds will suffice. With an error random variable~$Y_i\ge1$ having tail~$\PP(Y_i>u)\le C\exp(-c_1 u^{c_2})$ uniformly in~$n,i,\zeta$ as in~\eqref{vcoerc},
\begin{equation}\label{crude}
 |F(i)|\le C n+Y_i,\qquad
 \max_{\pi}\max_{x\in\pi}|x-s_i|\le C(n+h+Y_i)\quad(h\ge1).
\end{equation}
Here~$\pi$ ranges over routes within~$h$ of~$F(i)$, including the terminal linear term as in~\eqref{stripflat}. Indeed compare with~$(n,i)$ using~\eqref{fixedpath}. For~$|z-i|$ larger than a sufficiently large multiple of~$n$, the free cost to~$(n,z)$ minus~$\zeta\cdot(n,z-i)$ is at least~$c_1|z-i|$, except beyond a random threshold as above, by~\eqref{basic} and~\eqref{vcoerc}. This bounds 
… [21825 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:17:49</summary>

````text
<current_time_reminder>It is 2026-12-13 02:17:49 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:18:06</summary>

**Developing contact erasure**

</details>

*Tool call — 2026-12-13 02:18:07*

````text
exec
await eval(load("ep"))("cat checks/newangle.md | head -40")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 after overlap. AIM lattice under sole quadratic lower supporting inequality μ(z)−ζ·z≥c|z| angle(z,t0)^2, (W), gap. This would give unconditional n^1/3 at supporting disk contacts for many lattice laws incl iid exponential.
KEY NEW IDENTITY. Use spatial competition Dijkstra shift for inf over starts a, targets b of G(a)+d((0,a),(n,b))+F(b). Move all type A starts by ±1, same for their associated endpoints along winning path, type B unchanged. Need groups ordered on left: set G=min(G1,G2+c) with strictly increasing G1−G2, offers of each group at every vertex, F common. Compare with same min in new field: new true min ≤ old plus move derivative of G_l+F on winner of type A plus integrated contact expense O(1). Start/terminal energy O(Q) smooth varying on w scale, average c over Q times small δ. Hence E[1_typeA (G' + F')]≈0 error O(w/Q²) in normalized derivative for shifts ±. Can implement selection test h(X)=G'(X) by smooth penalty split (G1−G2 linear with small slope times x, integrate c cuts) or same test via interpolation. Also trivial total translation identity. Mirror using terminal sources get same for F'(Y). Thus E(G'(X)+F'(Y))²=0 at limit w≪Q²! Sharp deterministic balance of momenta at every optimizer with smooth external profiles. At every center shifting both penalties derivative zero a.s., variational costs invariant under translations → deterministic by tube decoupling. Avoid measurability of derivatives by integrating variational envelopes. Need precise test via adjustable separation perturbation preserving ties.
J extension to smooth f,g profiles: ordered origin intervals in strip can join by external left lines. A,B origins where G1−G2 increasing threshold deterministic. Infinite offers G(x)=ζ2 x+Q g(x/w) and F(y)=−ζ2 y+Q f((y−t0n)/w), g,f linearly growing; to use Dijkstra exhaust finite interval origins first. Need physical slope |G',F'|≤μ(e2)−δ, and outside core window n^{1−α} deviations from central linear tilt penalize (can be convex), so any near-optimal path through regular p has global direction t0+O(n^−α') from combined cheap route and shape + lower support; dyadic angular propagation near each p via both-side route straightening as outward.tex, not terminal slope. For initial erasure if one strict prefix starts inside erasure region and cannot stop early, p near initial face. vcoerc + regular above 2R forces all start points of witness prefixes within C R of p. Thus deterministic G1−G2 threshold i(c) within C R. After fresh fill, at i(c)±C' R minimize incoming offers from corresponding side; opposite type impossible via vertical lower and gap to Lipschitz constant. Can guarantee vertical lower outside old region via old regularity and fresh bypass. Thus two strict witnesses near p. Domains finite allow threshold too close boundary by counting centers near domain ends directly (c-band). Terminal count by vcoerc as in lattice, no cost if f,g nonlinear. Coarse J(h) poly 
… [25960 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:18:07</summary>

````text
<current_time_reminder>It is 2026-12-13 02:18:07 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:18:18</summary>

**Exploring directional calibration**

</details>

*Tool call — 2026-12-13 02:18:18*

````text
exec
text(await tools.clock__curr_time({}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 02:18:18 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:18:18</summary>

````text
<current_time_reminder>It is 2026-12-13 02:18:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:18:32*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`
Idea bootstrap finite logarithmic doubling. If choose outward shift R=(log n)^C then overhang cost negligible by union bound all vertices, gain 1/R tolerated in summing => rules out flat windows with o(√w/log^C n) errors. Leads to d_t(u)≥exp(−C log^a u) or at least ≥u^{C log log 1/u}, hence angular propagation polynomial in log n giving J≤exp(polylog h) via small tilt, closing constant R. Terminal λ=(log n)^−C, L=(log n)^C, Monge via C1 Hölder controls. Need produce switch gain constant or e^−(log n)^α with J only subexp. S cannot (log n)^C due to cheap patch. Use *good scale in log^α n* via erasure only coarse exp and direction-independent short surgery inside fresh gap by planarity and shape.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:18:32</summary>

````text
<current_time_reminder>It is 2026-12-13 02:18:32 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:18:54</summary>

**Checking terminal tilt bounds**

**Excluding initial-face overhangs**

</details>

*Tool call — 2026-12-13 02:19:07*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`
KEY FIX for gain at S fixed (02:18). J subexp erasure gives ordinary *linear tolerance* η for all radii C≥S, cost exp(−c(η) S) uniform. At switch p of near-optimal P_*,Q, triangle strict convexity (uniform) ⇒ on annulus S to 5S both prefixes & suffix follow ± some common vector v, arbitrary even backward, if far from terminal (≥10S). Need strict B rectangle on LEFT side of directed Q (orthogonal to v) at radius between S and 2S before switch, via *local topology*: Q simple from upper start to terminal, nearby prefix approx v, leaves A source in right component, B side left; any A optimal prefix there must cross Q before its strict B end or too late ⇒ impossible. Simple B route crossing small normal line odd from right to left, use Jordan, full prefix near, suffix too late by local shape. Can detour P_* along v shifted εS orthogonal via patch strict B. At terminal depth ≤10S use near-linear tilt λ small and competitor from any x within ~S to its own terminal => oriented prefix close to t by strict convexity, patch chosen vertical as old proof. Initial depth >10S w.h.p. via macroscopic first meeting requires r~w≫log n and no large overhang. Destinations R below all old positions near p are in A by *global* directional control above R=(log n)^C. No need direction smaller than R for overhang. Thus gain c fixed independent n and λ. Leads to polylog doubling bootstrap.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:19:07</summary>

````text
<current_time_reminder>It is 2026-12-13 02:19:07 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:19:10 UTC

The terminal cost now cancels in the averaged estimate. I also found a way to make the local saving without knowing the path’s global direction at small scales. The first pass may lose powers of \(\log n\). If it works, it gives enough curvature to repeat the argument and remove that loss.

<details><summary>Reasoning summary — 2026-12-13 02:19:21</summary>

**Simplifying the erasure issue**

</details>

*Tool call — 2026-12-13 02:19:21*

````text
exec
await eval(load("ep"))("cat checks/stamps.md; cat checks/verify_receipts.py")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:10 Scott requested every new major version be hashed and timestamped in Bitcoin. All 24 current PDFs and corresponding TeX (20 endpoint plus 4 parent) copied under endpoint/timestamps/20261213T021053Z-current per file .ots + SHA256SUMS.ots for all including all frozen SHA files and sources; pending through all 4 calendars as of 02:12, see pending.json. Verified timestamps via official https://opentimestamps.org/ and https://github.com/opentimestamps/opentimestamps-client; installed isolated checks/ots-env, no wallet, no local node. Checks via local library reading OTS, hashing files, when available verify remote block height and exact headers against both https://blockstream.info/api and https://mempool.space/api, locally check hash, proof-of-work and OTS Merkle branch. Not full-node consensus. API reference https://github.com/Blockstream/esplora/blob/master/API.md. V8 helper await eval(load("otsarchive"))("shortlabel","file.tex file.pdf [more]") manually after every new major draft built and checked & epfreeze. Takes ~2s. await eval(load("otscheck"))(d=load("otsbase"),upgrade=true) e.g. after 15-30 min as useful, if session_id poll write_stdin. Runs ots --cache upgrade then checks/verify_receipts.py. Preserve all originals and manifest even on upgrades. Once complete batch, compare with receipts, give user verified.json link and direct Bitcoin block with timestamp. Need recheck any pending before final. Local archive only no publishing.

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

man=directory/'SHA256SUMS'
inputs=[man]
for row in man.read_text().splitlines():
    digest,name=row.split('  ',1)
    p=directory/name
    assert sha(p)==digest, name
    if p.parent == directory and p.suffix in ('.tex','.pdf'): inputs.append(p)

suppliers=['https://blockstream.info/api','https://mempool.space/api']
headers={}
def block(h):
    if h not in headers:
        hashes=[fetch(site+'/block-height/'+str(h)) for site in suppliers]
        assert len(set(hashes))==1 and len(hashes[0])==64, hashes
        values=[fetch(site+'/block/'+hashes[0]+'/header'
… [2256 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:19:21</summary>

````text
<current_time_reminder>It is 2026-12-13 02:19:21 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:19:32</summary>

**Defining global slope measure**

</details>

*Tool call — 2026-12-13 02:19:33*

````text
exec
await eval(load("ep"))("tail -12 checks/shape.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


02:16 BREAKTHROUGH flat interval impossible via averaging terminal + outward gain. Suppose at some sequence n→∞, t, w→∞, Q=√w, for central slope t and all offsets |j|≤w the strip costs reduced by a linear functional have errors o(Q) including expectation and shape uniformly. Choose starts i<j, r=j−i∈[.1w,.2w], terminal penalty λ|Y−a|−pY with λ tiny fixed independent of n, same for both, center a near tn. Denote F_i(a) min adjusted; always |F_i(a+b)-F_i(a)|≤λ|b|. Monge: Z_i=F_i(a−R)−F_i(a) increasing i, differences D=F_i−F_j increasing a. Expected F functions convex in displacement, flat via L^1 small, imply E[Z_{i+R}−Z_j] absolute o(R/Q) for all starts. In bounded terminal window, mean *Monge* weight T(i,y)-T(j,y) change o(1), so can reroute B via same terminal as A with ≤1 slack w.h.p., enough for Δ+c switch and gain. Endpoints in bounded window w.h.p. for fixed λ via cone tests at deterministic reference center (or finite cutoff chosen random). Apply outward lower Dijkstra coupling, new field shifts both start & terminal of A by −R, competition between F_{i−R}(a−R) and F_j(a) with lag c. Marginal expectation first unchanged. Thus for all such r,a with high meeting probability, integrated C_{i−R,j}(a−R,a)−C_{ij}(a,a)≥b_*>0 independent λ. Split into change of i and terminal change. Change of i telescopes in r at step R, o(Q²)/w=o(1). Second .5 E Z_{i−R}²≤.5 λ²R² tiny plus E[(F_{i−R}(a)−F_j(a))Z_{i−R}]. Average a over window length w, integrate by parts since D monotone and Z increment of F_{i−R}, bound by E sup|F_{i−R}|·(sup D−inf D + boundary D) R/w=o(1)! Need sup via flat uniform q or summation by parts + L². No need derivative control except bounded terminal Monge for meeting. Main issue erasure J for no quantitative lower; need improve. Need use flat interval Q case arising from no polynomial d lower with both ends steep so costs o(Q) via alternating near-endpoint velocities with B=o(Q). 


Endpoint pinning: for T_i(y)=strip cost, fix p supporting t, q=p−λ/2. For min_x d(x,a)+q(x−a)=Z_q(a) from any x, optimizer x_+>i w.h.p. for |i|+|a−nt|=o(n) since g strictly convex differentiable. For y>a, by Monge T_i(y)-T_i(a)≥T_{x_+}(y)−T_{x_+}(a)≥Z_q(y)−Z_q(a)+q(y−a). Z_q spatial L² increments ≤C|y−a| by corridors and reversal. Maximal over H by dyadic chaining ≤C√H log H (L²). Thus for all y>a+L the penalty λ|y−a| beats reduced T difference except probability O((log L)^2/(λ² L)). Analog y<a. Hence endpoint tight for fixed λ. Expected Monge over terminal distances fixed L is o(1) from convexity and o(n) errors uniform (only differentiability). Force switched route. 


Idea bootstrap finite logarithmic doubling. If choose outward shift R=(log n)^C then overhang cost negligible by union bound all vertices, gain 1/R tolerated in summing => rules out flat windows with o(√w/log^C n) errors. Leads to d_t(u)≥exp(−C log^a u) or at least ≥u^{C log log 1/u}, hence angular propagation polynomial in log n giving J≤ex
… [1750 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:19:33</summary>

````text
<current_time_reminder>It is 2026-12-13 02:19:33 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:19:49</summary>

**Reducing threshold overhead**

</details>

*Tool call — 2026-12-13 02:19:49*

````text
exec
await eval(load("ep"))("cat checks/shape.md | head -10")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 01:49. Target all directions uniform susceptibility of dual h(p)=inf_t g(t)−pt, −h''≤C (shape quadratic lower). Key insight: in planar FPP Busemann gradients B^p, finite-thickness analog from stationary propagation, use determinant identity for stationary cocycles/compensated compactness.
 E det(grad(B^q−B^p),grad(B^r−B^q)) = det(ζ_q−ζ_p,ζ_r−ζ_q) = (q−p)(r−q)(t_{q,r}−t_{p,q}), ζ_p=(h(p),p), t=−h'.
Equivalent expected weighted incidence of 3 independent competition paths/tilts at one plaquette via monotone order. Need O(Δ³) for q−p=r−q=Δ to prove upper scale. First moments O(Δ) (nonnegative increment along transverse in strip/half-plane). Independent two gives O(Δ²), need 3-arm Vandermonde repulsion. Explore via BK/BKR, gluing and FKG or synchronous coupling of stationary gradients. Alternative finite strips Burgers evolution shock coalescence. 

Finite strips [0,N] adjacent ordered starts 0,1,2, terminal tilt p<q<r. Define F^p(i)=min_j d(i,j)−p j, spatial slopes D^p_i=F^p(i)−F^p(i+1), increasing in p by Monge, E D^p_i=p. A_i=D^q_i−D^p_i, B_i=D^r_i−D^q_i ≥0 mean Δ. E A_0 B_1 = ∫P(first wins at p, second at q, third at r for starts 0,1,2 with lags α,β on adjacent pairs) dαdβ. Thus three disjoint geodesic arms to terminal, two competition interfaces survive. Determinant estimate may be equivalent to E A_0 B_1 ≤C Δ³. Need three-arm repulsion. One approach condition middle geodesic form wall, disjoint events in independent sectors, all three arms force pair tests AB,BC,AC. Dynamic directed FPP d_i(t) spatial profiles update by local truncation, discrepancy masses a,b evolve as prioritized conservation shifts. Flux difference equals same-cell crossings, need O(Δ³) local co-occurrence.

Correlations C_AB(r)=E A_0 B_r. Block length R~Δ^{-2} gives ∑_{r≤R} C(r)≤C by variance and mean, average O(Δ²). Conservation of two discrepancy fields means skew product E A(0) J^B(r)−J^A(0) B(r) = Δ²(v_B−v_A) for all r. Summing C gives only O(1) velocity. Need extra Δ via local repulsion/variation. H(i,j,k)= E(∑A_i..j)(∑B_j..k) weighted triple competition area. Compare via changing gaps using spatial shift coupling acting on middle labels or outer labels. Goal H(0,1,2) ≤ C Δ³: natural growth H(0,R,2R) ~ R²Δ² by R=Δ^-2, so amplification H(R)≳R^{5/2} (not R³!) needed for flux alias. 

NEW COLLISION ROUTE to bypass curvature. Need universal upper Var≤ C n /√w at effective width w by conditional collisions across cuts + spatial increment variance or tube saturation Var≤Cw. At n^{1/3} ≪Q, choose width r≪Q² large, show conditional overlap ≤C/√r per time. Past profile F(y) + independent future copies G(y),H(y) ⇒ minima Y1,Y2. Given F, two copies. For stationary BROWN spatial increments F,G,H, simultaneous minimizers within unit have probability w × w^{-3/4} × w^{-3/4} via planar correlated Brownian survival cone angle 2π/3 on both sides. Need universal 3-profile combinatorics, contact shift, determinant or stationarity
… [134 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:19:50</summary>

````text
<current_time_reminder>It is 2026-12-13 02:19:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:20:00*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:20:00 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:20:00</summary>

````text
<current_time_reminder>It is 2026-12-13 02:20:00 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:20:12</summary>

**Testing staged-log widths**

</details>

*Tool call — 2026-12-13 02:20:12*

````text
exec
text([load("epedit"),load("compileEP"),load("epfreeze")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}","async(name)=>await eval(load(\"ep\"))(\"mkdir -p checks/build && latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=checks/build \"+name+\".tex > checks/build/\"+name+\".compile 2>&1 && cp checks/build/\"+name+\".pdf ./ && pdfinfo \"+name+\".pdf | grep Pages; grep -niE '^!|overfull|underfull|warning|^l\\\\.' checks/build/\"+name+\".log | head -40\")","async (n,v)=>await eval(load(\"ep\"))(\"cp \"+n+\".tex checks/\"+n+\"-v\"+v+\".tex; sha256sum \"+n+\".{tex,pdf} > checks/\"+n+\"-v\"+v+\".sha256; python3 checks/inspect_growth.py checks/\"+n+\"-v\"+v+\".tex > checks/\"+n+\"-v\"+v+\".inventory; head -6 checks/\"+n+\"-v\"+v+\".inventory\")"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:20:12</summary>

````text
<current_time_reminder>It is 2026-12-13 02:20:12 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:20:26</summary>

**Checking the J(h) bootstrap**

</details>

*Tool call — 2026-12-13 02:20:31*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`
KEY current log bootstrap fix: corridors already proves J(h)≤exp(C h/(log h)^a) for some small a>0, replace b(h)=(log h)^−a, L=exp(b^−P), aP<1, L=h^o(1), b(e^{bh})≤h^−a/2 absorbs L^C. For erasure at dyadic r near log n use tests accuracy (log r)^−a' small, failure exponent r/(log r)^{a/2}, angular *dual* accumulation per scale (log r)^−a'' summable over (loglog n)^b steps for b<a''. Hence outward shift R=(log n) exp(−c(loglog n)^b), suppress overhang. Boundary shape rate L_k=jump log derivative between min variation on lengths s,2s. Can force L_k≲ log n exp(−c(loglog n)^b) if averaged error ∼√(w/L_k) (Q/L_k^.5) up to log L factors via V=1/L endpoint thickness. Leads f(k):=−log min mass at s=e^−k ≤exp((C log k)^{1/b}). Need improve J further. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:20:31</summary>

````text
<current_time_reminder>It is 2026-12-13 02:20:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:20:48</summary>

**Deriving normalized width bounds**

</details>

*Tool call — 2026-12-13 02:20:55*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`
KEY full bootstrap: f(k) ≤exp((C log k)^{1/b}) with k=log 1/u ⇒ when shape excess ≤s^−c, u≤exp(−exp(c(loglog s)^b)) ≤(log s)^−M any M. Thus EVERY geodesic in ball size N=s^5 w.h.p. has local deviation from chord of length s at most s/(log s)^M (all s-radius subpaths via triangle near optimality). Use compression Proposition of corridors directly at single s (integer knots at radius s, path length CN, entropy C(N/s) log s), area ≤C Ns/(log s)^M. Tilt α=(log s)^{M/2}/s lowers length N=s^5 by αN≫√N log, density exp(C N/s). Thus I_v(α c)≤α/(log s)^K for any K. Repeat corridors with b=(log h)^−K, L=h^ε for ε tiny, finite tubes and 1-vs-2 checks valid, b(e^{bh}) ≈h^{-K} absorbs L^C. Gives J(h)≤e^{C h/(log h)^K} all K, summable angular errors ⇒ outward shift constant via erasure, hence doubling global flattest f(k)≤C k, power lower, universal improvement. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:20:55</summary>

````text
<current_time_reminder>It is 2026-12-13 02:20:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:21:03*

````text
exec
await eval(load("ep"))("sed -n '286,342p' corridors.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\item With probability at most~$e^{-1.7b h}$ there are two edge-disjoint paths, each between some~$u,w\in\cR(z,h)$ and of cost at most~$\mu(w-u)-S+M h$. The endpoints of the two paths may differ, and the paths may leave the tube.
\end{enumerate}
\end{prop}

\begin{proof}
Choose~$d_0=b/(100(M+C_2))$ with~$C_2$ a sufficiently large absolute constant depending on the norm. By~\eqref{quadrate},~\eqref{smallrate} and continuity there exists~$a\in(0,\exp(-d_0^{-A}))$ with
\[
 I_v(a)=b h/\ell,\qquad v=z/\ell.
\]
Indeed take~$P>A+1$, so the rate at the far endpoint exceeds the target. Then~$S=a\ell\ge b h/d_0$ by~\eqref{smallrate}, while~$a=o(1)$ as~$b\to0$. Lemma~\ref{finitelower} with~$\delta=b/(100 L)$ implies the first assertion for sufficiently large~$C_1$.

For the second, order the endpoints~$u,w$ by their nearest points along the chord. With~$q=w-u$,
\[
 \mu(q)+\mu(z-q)\le\mu(z)+C_2 h
\]
by homogeneity and the triangle inequality. If~$p_{u,w}$ is the probability of the indicated cheap path between them, then
\[
 p_{u,w}\le\exp\!\left(-\ell I_v\big((S-(M+C_2)h)/\ell\big)\right)
           \le e^{-0.98b h}.
\]
For the first inequality concatenate~$k$ translates of the event (with endpoints ordered as above) with an ordinary connection of displacement~$k(z-q)$ and cost at most~$k\mu(z-q)+k\epsilon$. The latter probability tends to one as~$k\to\infty$. Use positive association, then continuity as~$\epsilon\downarrow0$. The second inequality follows by~\eqref{smallrate}. Now use disjoint occurrence and a union bound over the at most~$C\ell^8$ choices of endpoints. Under~\eqref{lengths} this gives the claimed bound.
\end{proof}

\section{Regular squares and fresh fillings}\label{reg}

Define a coarse test at any~$p$ and large dyadic radius~$r$. Require for~$u,w\in B(p,r)\cap\Sigma_N$ that
\begin{equation}\label{coarse}
 d(u,w)\ge\mu(w-u)-\epsilon_* r,\qquad d(u,w)\le C r .
\end{equation}
Here~$\epsilon_*>0$ is fixed sufficiently small depending only on the norm and~$\kappa$. We can use a certificate depending only on edges internal to~$B(p,C_*r)$ with failure probability at most~$C e^{-c_1 r}$. For the upper bound use prescribed paths of at most~$4r+2$ edges, through an interior column if needed. For the lower bound apply~\eqref{ordinary} to all pairs, testing on paths inside the enlarged square. Also exclude paths from the smaller square to the boundary of the enlarged one costing less than~$C' r$ with~$C'$ larger than all the norm values divided by~$r$. This uses Kesten's bound with large~$C_*$ and removing loops. Call~$p$ regular above~$r$ if the certificates hold at all dyadic radii at least~$r$. In particular the lower test loses at most~$2\epsilon_* s$ at arbitrary radii~$s\ge r$.

Now use~\eqref{lengths} and~$N\ge10\ell$. For~$x$ in the strip let
\[
 B_x=B(x,K\ell)\cap\Sigma_N
\]
where the large integer~$K$ is fixed below. The edges internal to this set are the ones that can be replaced. We use two
… [2902 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:21:03</summary>

````text
<current_time_reminder>It is 2026-12-13 02:21:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:21:19</summary>

**Bounding T via endpoints**

</details>

*Tool call — 2026-12-13 02:21:24*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`
Flat window step: fixed t_−,t_+ with g costs close to affine (<Q√δ/n), B(s,t_±)≤C√δ Q for s≤2n (near boundaries R(s)≤C√(s δ w/n) by steep gradient within δw/n beyond). Via concatenating extreme slopes, interior strip costs have L¹ ≤C√δ Q from point upper and nonnegative mean (lower via μ), lower L² not immediately. Can integrate outward coupling only c∈[−H,H] with H=C√δ Q to get C_H(D) convex quadratic truncated linear beyond H, E C_H(D) small O(δQ²), derivative bounded H monotone. Averaging terminal shift by parts D monotone then requires E sup over a |F_i(a)| ≲H times log factors; lower tails potentially via adverse selection. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:21:24</summary>

````text
<current_time_reminder>It is 2026-12-13 02:21:24 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:21:37</summary>

**Building dyadic connector tree**

</details>

*Tool call — 2026-12-13 02:21:45*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`
KEY upper via dyadic binary branching! From fixed start to every endpoint y∈[t_- n,t_+ n], follow slope t± at each dyadic length n/2,n/4,... according to binary expansion, floor rounding. B(s,t_±)≤H(s/n)^ρ via B(n,t±)≤H, tails x², union over 2^k nodes gives summable C H error (all strip via uniform strip-free comparison). Reverse gives simultaneous cheap connector from any y to central fixed endpoint at 2n. Hence E inf T(i,y)≥μ(central)−CH−μ(2nd interval) via extending minimizer to fixed target and using nonnegative mean! Thus E sup |T(i,y)|≤CH after centering. Soft penalty excursions outside cone negligible via shape attempts if w≥n^.75, or simultaneous high-prob directional estimates from cone at terminal itself using λ≥polylog^−1, compare alternative exits to force location within w (polynomial n). 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:21:45</summary>

````text
<current_time_reminder>It is 2026-12-13 02:21:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:21:55*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`
Soft penalty uniform exterior bound simpler: B(n,t)≤C√w by shift from t±. For |Y−tn|=d≥c w, μ≥linear, T≥μ−C log² n(√w+√d) w.h.p. via scales shift; if d≫n use basic. λ≫log^−C, w≥n^c by Hölder, implies penalty dominates. Moment errors via prescribed and coarse.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:21:55</summary>

````text
<current_time_reminder>It is 2026-12-13 02:21:55 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:22:12</summary>

**Defining inverse-slope width**

</details>

*Tool call — 2026-12-13 02:22:12*

````text
exec
await eval(load("ep"))("tail -7 checks/shape.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



KEY upper via dyadic binary branching! From fixed start to every endpoint y∈[t_- n,t_+ n], follow slope t± at each dyadic length n/2,n/4,... according to binary expansion, floor rounding. B(s,t_±)≤H(s/n)^ρ via B(n,t±)≤H, tails x², union over 2^k nodes gives summable C H error (all strip via uniform strip-free comparison). Reverse gives simultaneous cheap connector from any y to central fixed endpoint at 2n. Hence E inf T(i,y)≥μ(central)−CH−μ(2nd interval) via extending minimizer to fixed target and using nonnegative mean! Thus E sup |T(i,y)|≤CH after centering. Soft penalty excursions outside cone negligible via shape attempts if w≥n^.75, or simultaneous high-prob directional estimates from cone at terminal itself using λ≥polylog^−1, compare alternative exits to force location within w (polynomial n). 


Soft penalty uniform exterior bound simpler: B(n,t)≤C√w by shift from t±. For |Y−tn|=d≥c w, μ≥linear, T≥μ−C log² n(√w+√d) w.h.p. via scales shift; if d≫n use basic. λ≫log^−C, w≥n^c by Hölder, implies penalty dominates. Moment errors via prescribed and coarse.


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:22:12</summary>

````text
<current_time_reminder>It is 2026-12-13 02:22:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:22:37*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`
KEY SIMPLE DUAL RECURSION. Fix q=g'(s0) with |s0|≤1, let U(l)=g'^{-1}(q+e^−l)−g'^{-1}(q−e^−l)=u, t_± these extremes ∈[−1.5,1.5]. V(l)=sup_{l0≤j≤l} e^{−(l−j)}U(j). Want U(l) ≤(1−ε/R(l)) V(l−L(l)) for L=C log l initial, R(l)=l exp(−c(log l)^b); L,R large fixed final. If failure, width increment at l−L ≤O(ε/R(l))u=ηu. For any v≥2ηu, d_{t±}(v)/v≥c e^{−l+L} by g' jump in outward direction. For v≥2U(j),j≤l−L, ≥c e^−j. At m≤n if v=R(m,t±)²/m≤2ηu then R≤√(2ηum). Else dyadic j≤l−L with v≤2U(j−1) and R≤Ce^j (or fixed large v bound), hence (n/m)^ρ R ≤C(n U(j−1))^ρ e^{j(1−2ρ)}. But U(j−1)≤C e^{l−L−j}u via V. Take ρ=1/10. Thus B(n,t±)≤C(√(η n u)+(nu)^ρ e^{(l−L)(1−2ρ)}). Choose n≈e^{2l−L}/u so Q=√(nu)=exp(l−L/2), n u e^−l/Q=e^−L/2, B/Q≤C(√η+e^−.4L), w=nu≥n^c via U(l)≥c e^−4l by Hölder. p=g'(midpoint t). Everything uniform incl constants. Contradiction if η small times 1/R. Thus recurrence for U,V. Iterate L=C log l to obtain U≤exp(−exp(c(log l)^b)) sufficient J upgrade; final fixed R,L implies U≤e^−αl ⇒ uniform shape power lower, inverse derivative Hölder.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:22:37</summary>

````text
<current_time_reminder>It is 2026-12-13 02:22:37 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:22:42 UTC

I now have a candidate proof of a uniform power improvement over \(n^{1/2}\) in every lattice direction under strict convexity and the weight assumptions. The key is to measure the width of the slopes whose supporting lines have nearly the same derivative. The argument forces that width to shrink at a power rate. I’ll write out the proof and check the two steps that feed into each other.

*Tool call — 2026-12-13 02:22:46*

````text
exec
await eval(load("ep"))("cat checks/inspect_growth.py | head -60; cat checks/scales-check.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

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
    if re.match(r"\\(?:section|subsection|paragraph|begin\{(?:lemma|cor|prop|thm)\})",l): starts.append((i,l))
for j,(i,l) in enumerate(starts):
    e=starts[j+1][0] if j+1<len(starts) else len(s.splitlines())+1
    z='\n'.join(s.splitlines()[i-1:e-1])
    print(f'{i}-{e-1}',l[:120], ' '.join(dict.fromkeys(re.findall(r"\\(?:eqref|ref)\{(.*?)\}",z))))

# Arbitrary second differences, first check
Own review only, no subagents. v2 inventory, all stated v2 results hypotheses useful (U), strict convexity (S), hence unconditional for laws with exponential moment and mass at minimum <1/2 by ABG Theorem D (pinned). 
* Only dependency outside standard estimates and external shape input is corridors.tex §9. sup paper explanatory only. Scales B_A(s,t)=sup_{1≤m≤s}(s/m)^ρR_A(m,t), d_t(R_A²/A²s)=R_A/s. 0<ρ<1/2 fixed. Increase A→b A updates R by [b,b²], and s→r s by [1,√r]. Thus growth B in s between r^ρ and √r; B=o(√s) by compact strict positivity, and interpolation B≤C s^ρ R^{1−2ρ}. Slope shift v≥5D via symmetric remainders after subtracting support (one endpoint ≥6g*(t')), d_{t'}(v)≥2/3 d_t(v−D), yields B_A(s,t')≤C(B_A(s,t)+A√sD) with D inside root. Reciprocity chart maps supporting line at t to line at 1/t, two remainder locations comparable near 1/t, compact lower away gives constants. 
* q=a(s) minimal tail threshold B_{a x}, scales include s^ρ(a x)². a≤Cs^{.25−.5ρ}√log, records regularity α=.25−.25ρ, γ=.5+2α=1−.5ρ. At record failure Q≥c(Ax)²n^ρ yields x=o(n), Q=o(n), w≤Q²/(Ax)². Pair formula via A x√(sD)≤Q√|y| and temporal envelope growth, all physical slopes≤3 via reciprocal chart reducing slope >2. Connector rounding: last scales ≤ C n^{-ρ} due direct slope penalty A x/Q. Tails B_*(v/x)=max(z,z²); large x inverse min(z,√z) gives k^{ρ/2} cost rate, γ<1 for remainders. Localization strict convexity off-axis gives uniform margin through subsequence p. Other endpoint arguments same as support v1. 
* Theorem B: use established estimates for real t and rounded endpoint. n arbitrary large, Q=B(n,t), w≤Q R. Uniform high probability tube all vertices within longitudinal range from free lower estimate in localization. Redraw covariance test heavy threshold v_*, positive density along selected middle subpath via free strict comparison. n≤C wQ². n≤C R B³ ⇒ R≥c n^{(1−3ρ
… [278 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:22:46</summary>

````text
<current_time_reminder>It is 2026-12-13 02:22:46 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:23:02</summary>

**Refining the regularity proof**

**Defining local loss H**

</details>

<details><summary>Reasoning summary — 2026-12-13 02:23:21</summary>

**Bounding distances before tests**

**Deriving the coarse bound**

</details>

<details><summary>Reasoning summary — 2026-12-13 02:23:37</summary>

**Patching the planar proof**

**Formalizing local orientation**

**Checking Q’s signed crossings**

</details>

<details><summary>Reasoning summary — 2026-12-13 02:23:57</summary>

**Checking local line crossings**

**Checking crossing orientations**

**Bounding route displacement**

</details>

<details><summary>Reasoning summary — 2026-12-13 02:24:01</summary>

**Patching upstream inside strip**

</details>

*Tool call — 2026-12-13 02:24:02*

````text
exec
await eval(load("ep"))("cat checks/stamps.md | head -1; cat checks/corridors-v2.inventory | head -25")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:10 Scott requested every new major version be hashed and timestamped in Bitcoin. All 24 current PDFs and corresponding TeX (20 endpoint plus 4 parent) copied under endpoint/timestamps/20261213T021053Z-current per file .ots + SHA256SUMS.ots for all including all frozen SHA files and sources; pending through all 4 calendars as of 02:12, see pending.json. Verified timestamps via official https://opentimestamps.org/ and https://github.com/opentimestamps/opentimestamps-client; installed isolated checks/ots-env, no wallet, no local node. Checks via local library reading OTS, hashing files, when available verify remote block height and exact headers against both https://blockstream.info/api and https://mempool.space/api, locally check hash, proof-of-work and OTS Merkle branch. Not full-node consensus. API reference https://github.com/Blockstream/esplora/blob/master/API.md. V8 helper await eval(load("otsarchive"))("shortlabel","file.tex file.pdf [more]") manually after every new major draft built and checked & epfreeze. Takes ~2s. await eval(load("otscheck"))(d=load("otsbase"),upgrade=true) e.g. after 15-30 min as useful, if session_id poll write_stdin. Runs ots --cache upgrade then checks/verify_receipts.py. Preserve all originals and manifest even on upgrades. Once complete batch, compare with receipts, give user verified.json link and direct Bitcoin block with timestamp. Need recheck any pending before final. Local archive only no publishing.
corridors-v2.tex b0de40bc7cb2474c488d145f85dd5ba3901310df62df84b8ec7b38e8e138f89b
inventory 51642 581
missing [] multiple []
cites Counter({'lat': 7, 'pen': 2, 'lat,pen': 1, 'AB': 1, 'ADH': 1, 'vBK,Mar': 1, 'BK': 1})
markers ['draft', 'Proposed', 'draft', 'draft', 'gap', 'gap', 'gap', 'draft', 'draft']
84-117 \section{Setup} 
118-127 \begin{thm}\label{main} use lip
128-132 \paragraph{Strategy.} 
133-157 \section{Elementary inputs} use ordinary
158-170 \section{Small savings per unit length}\label{fastsec} gap ordinary
171-180 \begin{prop}\label{rates} 
181-231 \begin{lemma}\label{covers} rates ordinary strict covers smallrate
232-239 \section{One fast crossing and two disjoint crossings}\label{crossings} 
240-272 \begin{lemma}\label{finitelower} 
273-308 \begin{prop}\label{onevstwo} quadrate smallrate finitelower lengths
309-333 \section{Regular squares and fresh fillings}\label{reg} ordinary lengths coarse rare
334-345 \begin{lemma}\label{find} rare avoid
346-357 \section{Planarity and replacement of exceptional regions}\label{erase} ordinary band
358-374 \begin{lemma}\label{top} lip planarity
375-404 \begin{lemma}\label{eraselemma} band coarse erasebd
405-413 \section{Making a given contact one of the last}\label{activate} lengths find onevstwo
414-458 \begin{lemma}\label{activation} old onevstwo rare coarse gained threshold middle
459-521 \section{Counting and iteration} apriori activation gained threshold marked top band old marktotal coarse main o
… [201 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:24:02</summary>

````text
<current_time_reminder>It is 2026-12-13 02:24:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:24:04*

````text
exec
await eval(load("otscheck"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"f15d80","wall_time_seconds":1.001190977,"session_id":80185,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:24:05</summary>

````text
<current_time_reminder>It is 2026-12-13 02:24:05 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:24:05</summary>

````text
<command_sessions>running 80185</command_sessions>
````

</details>

*Tool call — 2026-12-13 02:24:10*

````text
exec
text(await tools.write_stdin({session_id:80185,chars:"",yield_time_ms:1000}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"54532a","wall_time_seconds":0.000018535,"exit_code":0,"original_token_count":250,"output":"Calendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction c11da8291d19aedd1ce93b78fdbaab357ff04f67e1eda7eb08e73a75280d8ad0; waiting for 6 confirmations\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T02:24:06+00:00\",\n \"manifest_sha256\": \"a978e943c3edc713b28570140be8c22b77ae2cdbbcfd0f330600c6d4f9da9a5e\",\n \"file_count\": 49,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://btc.calendar.catallaxy.com\": 49,\n  \"https://bob.btc.calendar.opentimestamps.org\": 49,\n  \"https://finney.calendar.eternitywall.com\": 49,\n  \"https://alice.btc.calendar.opentimestamps.org\": 49\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:24:10</summary>

````text
<current_time_reminder>It is 2026-12-13 02:24:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:24:10</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

#### Astra — 2026-12-13 02:24:14 UTC

One OpenTimestamps calendar has reported [the Bitcoin transaction for the first batch](https://mempool.space/tx/c11da8291d19aedd1ce93b78fdbaab357ff04f67e1eda7eb08e73a75280d8ad0). It’s waiting for six confirmations. I’ll check the receipts against the block header once the calendar releases the proofs.

*Tool call — 2026-12-13 02:24:50*

````text
exec
let s=await eval(load("readEP"))("scales.tex")
s=s.slice(0,s.indexOf("\\title")).replace("A shape-dependent bound for planar lattice passage times","Power bounds for both sides of the planar shape").replace("A shape-dependent bound on the square lattice","Power bounds for the planar shape")
s+=String.raw`\newcommand{\mv}{m_{\rm v}}
\newcommand{\cts}{\mathsf C}
\newcommand{\dualw}{\mathcal W}
\newcommand{\pen}{\mathcal P}
\newcommand{\logp}{\log_+}
\newcommand{\mx}[1]{|#1|_\infty}
\title{A power bound on the flatness of the shape\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent We propose a quantitative improvement of strict convexity. For useful weights with an exponential moment, if the shape is strictly convex, its dual has a H\"older continuous derivative of some positive order. In combination with the companion draft on fluctuations and second differences this gives a power improvement on the square root scale in \emph{every} direction. An input to the argument is the H\"older regularity of the primal norm from that draft. By the strict convexity theorem of Armstrong and Bou-Rabee, the results would apply without shape assumptions for laws with an exponential moment and mass less than one half at the minimum. The exponent in the fluctuation estimate is not identified with the predicted one-third power.

\section{Results and outline}

On the unoriented edges of the square lattice take independent nonnegative weights with common law~$\nu$. Write~$\Tmin$ for the infimum of its support, $T$ for passage time and~$\mu$ for the time constant. We assume
\begin{equation}\tag{U}\label{U}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\Tmin=0,\\
  \nu(\{\Tmin\})<\vec p_c &\text{if }\Tmin>0,
 \end{cases}
\end{equation}
where the thresholds are for ordinary and oriented bond percolation. The geometric hypothesis is
\begin{equation}\tag{S}\label{S}
 \text{the unit ball of }\mu\text{ is strictly convex}.
\end{equation}
Let~$g(t)=\mu(1,t)$, $\mv=\mu(e_2)$ and $\mu^*(z)=\sup_{\mu(v)\le1} z\cdot v$. We use Theorem~D of~\cite{ABG} as an external input \emph{only} for the specialization to~$\nu(\{\Tmin\})<1/2$.

\begin{thm}\label{shape}
Under~\eqref{U} and~\eqref{S}, for some~$2\le P<\infty$, $c_1>0$, one has
\begin{equation}\label{ineq}
 g(t+v)-g(t)-g'(t)v\ \ge\ c_1 |v|^P
 \qquad(|t|\le1,\ |v|\le1).
\end{equation}
In particular both~$\mu$ and~$\mu^*$ are of class~$C^{1,\alpha}$ on the unit circle for some~$\alpha>0$.
\end{thm}

\begin{thm}\label{fluc}
Under the same hypotheses there are constants~$C<\infty$, $\xi>0$ such that for every~$z\in\Z^2\setminus\{0\}$ and all~$x\ge1$,
\begin{equation}\label{tail}
 \PP\big(|T(0,z)-\mu(z)|>C x^2 |z|^{1/2-\xi}\big)\le e^{-x}.
\end{equation}
One can take~$\xi=1/(4P-2)$ with~$P$ as in Theorem~\ref{shape}. Both the standard deviation and the nonrandom error are bounded by~$C|z|^{1/2-\xi}$.
\end{thm}

Throughout, constants may depend on the law. Lengths~$|z|$ are Euclidean unless marked with a subscript. For angles we use unit vectors on the Euclidean circle.

\paragraph{Inputs.}
We build on the problems and framework in~\cite{AB}. The two principal dependencies for this draft are the contact comparison in~\cite{cor} and the shape-dependent upper bound in~\cite{sc}. In particular we use~\cite[Theorem~B]{sc}, that~$\mu$ is~$C^{1,\beta}$ on the unit circle for every~$\beta<1/2$. We use only~$\beta=1/4$. Below we recall the estimates from those drafts and specify the changes needed. The separation of sources at a change of type is developed from~\cite{out}. We give that argument here, including its modifications.

\paragraph{Idea of the proof.}
Consider a small interval of slopes with midpoint~$t$ and length~$u$. Fix a longitudinal length~$n$. The corresponding interval of heights has length~$w=nu$. Suppose the shape costs at both ends, relative to the tangent at~$t$, are small compared with~$\sqrt w$. If the shape starts bending rapidly just beyond each end, the two end directions also have small random errors by~\cite{sc}. A binary tree of connections, using only those two directions, then keeps the errors small on the entire interval, including in an expected supremum norm. The lower estimate for this step comes by continuing from the most favorable endpoint to a common target.

We derive an obstruction to such small errors by separating competing sources. Two sources with separation a small fraction of~$w$ are offered the same terminal cost which weakly pins them to a common height. A planar ordering inequality and differentiability show that one can send both routes to the very same terminal vertex with small extra cost, even though the sources are far apart. Moving one source out by a distance~$m$ then gives a gain of order one in an integral of competitive minima. This movement also shifts its terminal cost. A summation by parts in the pinning height makes the resulting error small. After summing in the source separation, we show that the cost error, taken together with the deviation of the shape costs from a tangent, must be at least of order~$\sqrt{w/m}$.

The key scale issue is how large~$m$ has to be. We first make do with a little less than~$\log n$. Even this gives a restriction on how slowly the width of an interval of slopes can shrink as we decrease the allowed variation of the derivative. This restriction improves the price of producing fast paths in~\cite{cor}, which improves the contact estimate and allows the use of constant~$m$. A second application gives the power law. In particular a power estimate for the flatness is never needed as an initial hypothesis.
`
await eval(load("epfile"))('power.tex',s,">")
store("pwn",`async t=>await eval(load("epfile"))("power.tex",t)`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:24:50</summary>

````text
<current_time_reminder>It is 2026-12-13 02:24:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:25:34*

````text
exec
await eval(load("pwn"))(String.raw`
\section{Passage-time estimates}

\subsection{The upper bound in terms of second differences}
Set~$\rho=1/10$. For~$s\ge1$ put
\begin{equation}\label{B}
 \begin{split}
 d_t(v)&=\tfrac12(g(t+v)+g(t-v))-g(t),\\
 s\,d_t(R(s,t)^2/s)&=R(s,t)>0,\qquad
 B(s,t)=\sup_{1\le r\le s}(s/r)^\rho R(r,t).
 \end{split}
\end{equation}
By~\cite[Theorem~A and Section~2]{sc}, uniformly on~$|t|,|t'|\le2$,
\begin{align}
 \PP\big(|T(0,(n,nt))-ng(t)|>C x^2 B(n,t)\big)&\le e^{-x}\qquad(x\ge1),\label{upper}\\
 B(s,t')&\le C(B(s,t)+\sqrt{s|t'-t|}),\label{Bshift}\\
 (s/r)^\rho B(r,t)\le B(s,t)&\le\sqrt{s/r}\, B(r,t)\qquad(1\le r\le s).
 \label{Bcomp}
\end{align}
In~\eqref{upper} both coordinates are integral. In particular~$c_1 s^\rho\le B(s,t)\le C\sqrt{s}$.

For~$r=|z|\ge1$ we will also use
\begin{align}
 0\le \E T(0,z)-\mu(z)&\le C\sqrt r\log(2+r),\nonumber\\
 \PP\big(|T(0,z)-\E T(0,z)|>C(\sqrt{r x}+x)\big)&\le e^{-x}\qquad(x\ge1).
 \label{basic}
\end{align}
We use the usual exponential estimate for the existence, from any specified vertex, of a self-avoiding path of at least~$l$ edges and cost at most~$c_1 l$, and the exponential upper bound for sums on prescribed paths. See~\cite[Section~2]{cor} for these estimates and for the following consequence of strict comparison of time constants. For some~$v_*>\Tmin$, increasing each weight at least~$v_*$ by one increases~$\mu$ by at least~$c_1$ on the unit circle. Each geodesic contains at least the difference of the two passage times in edges of weight at least~$v_*$. Also
\begin{equation}\label{gap}
 \mu(e)-\Tmin |e|_1\ge c_1\qquad (|e|=1).
\end{equation}

\subsection{Contact estimate}
In the strip~$\Sigma_n=[0,n]\times\R$ omit the vertical edges on both faces and denote the resulting distance by~$d$. Take two sources~$s_i=(0,i),s_j=(0,j)$ with~$i<j$, and terminal vertices~$z_y=(n,y)$, $y\in\Z$. For fixed starting costs~$b_i,b_j$ and lag~$c$ put
\[
 A(x)=b_i+d(s_i,x),\qquad
 B_0(x)=b_j+c+d(s_j,x),\qquad D(x)=\min(A(x),B_0(x)).
\]
Write~$A,B_0$ also for the strict types of vertices where the corresponding offer is smaller. For almost every lag, almost surely every vertex and the terminal winner have strict types. A minimizing prefix to a vertex from its strict source consists entirely of vertices of that type. For a terminal cost~$f$ with~$\Lip f\le\mv-\kappa$, for some fixed~$\kappa>0$, set
\[
 V(x)=\min_y\big(d(x,z_y)+f(y)\big),\qquad U=\min_x(D(x)+V(x)).
\]
These minima are attained almost surely by~\eqref{basic}. For~$h\ge1$ let~$E_x(h,c)$ be the event that
\[
 D(x)+V(x)\le U+h,\qquad
 \text{both strict types are within passage time }h\text{ of }x .
\]
We will distinguish two versions of the estimate on
\[
 J(h)=\int_\R\sum_x \PP(E_x(h,c))\,\diff c .
\]
For~$a>0$ denote the following assertion by~$\cts_a$,
\begin{equation}\tag{$\cts_a$}\label{CA}
 J(h)\le C\exp\!\left(\frac{C h}{(\log(2+h))^a}\right)
 \quad\text{uniformly in the strip and the offers}.
\end{equation}
The constant can depend on~$a,\kappa$.

\begin{lemma}\label{firstC}
There is~$a\in(0,1)$ for which~$\cts_a$ holds.
\end{lemma}

\begin{proof}
We detail a parameter change in~\cite[Sections~4--8]{cor}. Use the same~$P_0$ as the exponent in the choice~$L=\exp(b^{-P_0})$ there, and take~$aP_0<1/2$. Choose
\[
 b=(\log h)^{-a},\qquad L=\exp(b^{-P_0}),\qquad
 e^{b h}\le R_0<2e^{b h}\quad(R_0\ \text{dyadic}).
\]
Here~$R_0$ is the search radius for a suitable square. The conditions~$h\ge L^{C_1}$, $R_0/(Lh)\to\infty$ hold for every fixed required~$C_1$ since~$L=h^{o(1)}$. Thus the same proof up to the final iteration yields
\begin{align}
 J(h)\ \le\ {}& e^{C_1 b h}
  +C\exp(-c_1 R_0/L^{C_2})\big(R_0^3+J(CR_0)\big)
  +C\sum_{r\ge R_0\ {\rm dyadic}}e^{-c_1 r}\big(r^3+J(Cr)\big).
 \label{iterC}
\end{align}
In fact the estimate for one fast crossing against two disjoint crossings uses the small-savings rate up to~$\exp(-C b^{-A_0})$ and~$P_0>A_0+1$, unchanged here. All polynomial factors in~$Lh$ are absorbed by the same exponentials. With the new parameters
\[
 (\log(CR_0))^{-a} L^{C_2}=h^{-a+o(1)}\to0 .
\]
Consequently the last two terms of~\eqref{iterC}, with~$J(t)$ replaced by~$\exp(C_3 t/(\log t)^a)$, are bounded by~$1$ for large~$h$, for any fixed~$C_3>C_1+1$. As in~\cite[Section~8]{cor}, the supremum of the ratio of~$J$ to this majorant above a large fixed cutoff is finite for fixed strip and offers by the polynomial preliminary estimate there. Equation~\eqref{iterC} bounds the supremum by one plus half itself. Monotonicity below the cutoff proves~$\cts_a$.
\end{proof}

We recall two other consequences of~\cite{cor}. Write
\[
 Z_q(y)=\min_{k\in\Z}\{d(s_k,z_y)+q(k-y)\}\quad (|q|\le\mv-\kappa).
\]
By the linear terminal-cost comparison in~\cite[Section~9]{cor} in the reversed strip,
\begin{equation}\label{stat}
 \E(Z_q(y)-Z_q(y'))^2\le C |y-y'| .
\end{equation}
Also take the coarse tests of~\cite[Section~5]{cor} centered at~$x$ on dyadic scales~$r$. These give a uniform~$Cr$ upper bound on distances in the strip ball and a lower bound by the norm minus~$\epsilon_*r$, for fixed sufficiently small~$\epsilon_*>0$. For any local event~$\mathcal E_x$ determined within~$C_*r$ of~$x$, independent of the lag in its definition and of probability at most~$\epsilon$, the erasure estimate of~\cite[Section~6]{cor} gives
\begin{align}
 &\int_\R\sum_x\PP\big(E_x(h,c),\ \mathcal E_x,\ 
  x\text{ passes the coarse tests at all dyadic scales }\ge2r\big)\,\diff c
  \nonumber\\[-.3em]
 &\hspace{45mm}\le C\epsilon\big(r^3+J(Cr)\big)\qquad(1\le h\le r).
 \label{erase}
\end{align}
Here the fixed size constant in the erasure can be increased. This comparison uses stopping of both strict prefixes before they reach the changed square, and counts possible centers close to either source directly.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:25:34</summary>

````text
<current_time_reminder>It is 2026-12-13 02:25:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:26:15*

````text
exec
await eval(load("pwn"))(String.raw`
\section{Direction control at a contact}\label{geometry}

\subsection{Local estimates}
For large dyadic~$r$, a vertex~$x$, and~$r^{-1/10}\le\delta\le\delta_0$ with~$\delta_0$ a sufficiently small fixed constant, we may require the following tests within distance~$r$ of~$x$.
\begin{enumerate}
\item All free distances between these vertices differ from the norm by at most~$C\delta r$. In particular this gives the lower bound in the strip.
\item In the strip, all pairs~$u,v$ in the ball have prescribed connections of length in edges~$\le C(|v-u|+1)$ and cost at most~$C(|v-u|+\delta r)$. These can use monotone coordinate steps except for bounded adjustments at the faces. If~$n\ge10\delta r$, then~$|d(u,v)-\mu(v-u)|\le C\delta r$.
\end{enumerate}
Use maximum norm balls for the tests, allowing Euclidean balls inside them. Include the coarse tests for~\eqref{erase}. The failure event is determined inside the square of radius~$C_*r$, and its probability is at most
\begin{equation}\label{failprob}
 C\exp(-c_1\delta^4 r).
\end{equation}
Indeed, for free costs use~\eqref{basic}, testing in the enlarged square and excluding low-cost paths to its boundary by the length bound. The free bounds may be imposed on a square of twice the radius. To get the strip comparison move the endpoints inward by at most~$2\delta r+2$ to have distance at least~$\delta r$ from both faces. Cut the chord into at most~$C/\delta$ steps of length at most~$c_2\delta r$ and round the vertices. Use the same free estimates on these steps with errors~$\delta^2 r$. Their geodesics stay off the faces by the length bound for~$c_2$ small and then~$\delta_0$ small. The failure probability has the form~\eqref{failprob} even after the polynomial union bounds. Add the prescribed short connections and the~$O(1/\delta)$ norm rounding cost. The tests certify the assertions simultaneously, including the free upper bounds in the plane if off-strip edges are needed.

Suppose~$\cts_a$ holds. Put~$b=a/10$ and use
\[
 \delta_r=(\log r)^{-b}
\]
in the tests, starting at sufficiently large radii. Call a vertex regular from~$l$ if it passes the tests at every dyadic radius~$r\ge l$. For large~$l$ and every fixed~$C_0$,
\begin{equation}\label{bad}
 \int_\R\sum_x\PP(E_x(C_0 l,c),\ x\text{ is not regular from }l)\,\diff c
 \le C\exp\!\left(-\frac{c_1 l}{(\log l)^{4b}}\right).
\end{equation}
To see this, choose a dyadic~$l_1$ between~$(1+C_0)l$ and~$2(1+C_0)l$. For failures at or above~$l_1$ use~\eqref{erase} at the largest failing radius, almost surely finite at every vertex. For the other failures erase their union at~$l_1$. Since~$4b<a$, \eqref{failprob} absorbs the majorant in~$\cts_a$. The same argument for a local sum of weights~$H_x$ on at most~$C_0 l$ edges inside distance~$C_0 l$, with a bounded constant added, gives for~$C_1$ sufficiently large
\begin{equation}\label{bigH}
 \int_\R\sum_x\E[H_x\one_{\{H_x>C_1 l\}}\one_{E_x(H_x,c)}]\,\diff c
 \le C\exp\!\left(-\frac{c_1 l}{(\log l)^{4b}}\right).
\end{equation}
Indeed for~$h/2<H_x\le h$ with~$h$ dyadic use allowance~$h$ and~\eqref{bad} from~$h$ onward, and otherwise~\eqref{erase} at~$h$ with event~$H_x>h/2$ of probability at most~$Ce^{-c_1 h}$. We use~$H_x\ge1$ throughout.

\subsection{Propagation of supporting vectors}
Write~$\zeta(e)=\nabla\mu(e)$ for~$e\ne0$. For unit vectors~$e,e'$,
\begin{equation}\label{dual}
 |\zeta(e)-\zeta(e')|
 \le C\big(\mu(e)-\zeta(e')\cdot e\big)^{1/5}.
\end{equation}
Indeed put~$d_0=\mu(e)-\zeta(e')\cdot e$. The nonnegative function~$\mu-\zeta(e')\cdot(\,\cdot\,)$ is~$C^{1,1/4}$ on the annulus~$1/2\le |x|\le2$, with uniform bounds. Test at~$e$ moved a distance~$s\le1/2$ in the direction opposite to its gradient. This gives a gradient bound~$d_0/s+C s^{1/4}$. Optimize or use boundedness for large~$d_0$. By strict convexity, the map~$e\mapsto\zeta(e)$ on the circle has a uniformly continuous inverse on its image.

Consider a path for which each subpath is within~$3$ of the distance of its endpoints, and let~$x$ be a vertex on it. If two displacements from~$x$ on the same side in path order have lengths between~$r$ and~$3r$, orient both in path order, and denote them by~$v_1,v_2$, with the subpath of~$v_1$ contained in that of~$v_2$. With local estimates of accuracy~$C\delta r$ at a comparable radius covering these vertices, in the relevant metric,
\[
 \mu(v_1)+\mu(v_2-v_1)-\mu(v_2)\le C\delta r+3 .
\]
Subtract the supporting linear form at~$v_2$. By~\eqref{dual}, the two supporting vectors differ by at most~$C\delta^{1/5}$. For a pair of displacements on opposite sides, both of length comparable to~$r$, use instead the triangle for their sum, giving the same conclusion. If this sum is zero then the small triangle error itself is impossible for sufficiently small~$\delta$.

In particular the strip and free costs between any prescribed pair on the two faces at slope of absolute value at most two satisfy
\begin{equation}\label{strip}
 0\le d(s_i,z_y)-T(s_i,z_y)\le C(\log n)^C
\end{equation}
except with probability smaller than any inverse power of~$n$, uniformly in those pairs. To check this, at each endpoint impose the free tests above all radii~$(\log n)^D$ with~$\delta=r^{-1/10}$, $D$ sufficiently large. With the same high probability the whole geodesic lies within~$C n$ of both endpoints by the length and prescribed path bounds. For each displacement from an endpoint of length~$r$ between this cutoff and~$n/3$ follow the path to the first point at twice that distance, up to rounding, and repeat until the distance is at least~$n/3$. For lengths of order~$n$ compare to the full chord by its triangle with the two portions of the path, using~\eqref{dual}. The errors at smaller scales sum to~$O(r^{-1/50})$. Thus all those displacements are close in direction to the full chord, uniformly as~$n\to\infty$. This holds from both ends with the appropriate orientation. Outside the endpoint balls the path lies in the open strip. Its last e
… [346 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:26:15</summary>

````text
<current_time_reminder>It is 2026-12-13 02:26:15 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:26:19 UTC

I checked a point where the argument could have become circular. The first contact estimate needs only a change of parameters in the existing proof. That weaker estimate is enough to start the curvature argument. The stronger estimate comes later, after the first restriction on flatness.

*Tool call — 2026-12-13 02:26:58*

````text
exec
await eval(load("pwn"))(String.raw`
\subsection{Two choices of the movement distance}

We work along sequences~$n\to\infty$ with
\begin{equation}\label{regime}
 |t|\le3/2,\qquad p=g'(t),\qquad n^{c_0}\le w=o(n)
\end{equation}
for a fixed~$c_0>0$. By compactness and strict convexity, choose~$\kappa>0$ with~$|p|\le\mv-4\kappa$ throughout. For a terminal center~$y_0\in\Z$ and source index~$k$, let
\begin{equation}\label{F}
 F_k(y_0)=\min_{y\in\Z}
 \big\{d(s_k,z_y)-ng(t)-p(y-k-nt)+\lambda|y-y_0|\big\}.
\end{equation}
Take~$|k|\le w$, $|y_0-nt|\le w$, with
\begin{equation}\label{lambda}
 (\log n)^{-4}\le\lambda\le\lambda_0\le \kappa ,
\end{equation}
where~$\lambda_0$ will be sufficiently small depending only on the law. This is a terminal cost allowed in~\eqref{CA}. In the notation of the contact problem take~$b_k=pk$ and~$f(y)=-ng(t)-p(y-nt)+\lambda|y-y_0|$.

We need to know that at a typical contact a nearly minimizing route does not visit the same column at two heights far apart. We do this for the following choices of a positive integer~$m$.
\begin{description}
\item[First choice.] For the exponent~$a$ of Lemma~\ref{firstC}, put~$\sigma=b/20$, $l_n=\log n$, and take
\begin{equation}\label{firstm}
 m=\left\lceil l_n\exp(-(\log l_n)^\sigma)\right\rceil .
\end{equation}
\item[Second choice.] Under~$\cts_{200}$ take~$m$ a sufficiently large constant, independent of~$n$.
\end{description}

\begin{lemma}\label{orient}
Use either choice, taking regularity for its given~$a$. In the first case impose also an event~$\mathcal G_n$ whose complement has probability smaller than any inverse power of~$n$. In the second case let~$\mathcal G_n$ be the whole space. The following holds on~$\mathcal G_n$ for every route of adjusted cost within~$3$ of~$F_k(y_0)$ and every vertex~$x$ on the route regular from~$m/100$. Every displacement between~$x$ and another vertex on that route at distance at least~$m/4$, in route order, has positive first component at least one third of the length. The assertion holds for all large~$n$, after taking~$m$ sufficiently large in the second case.
\end{lemma}

\begin{proof}
In the first case, include in~$\mathcal G_n$ the assertion that all indicated routes stay in~$[-C n,C n]^2$ for a large fixed~$C$. This has the stated high probability by~\eqref{basic}, the bound~$|p|\le\mv-4\kappa$, and a prescribed horizontal competitor. More generally, for use on the exceptional event, with a nonnegative random variable~$Y$ satisfying~$\PP(Y>u)\le C e^{-c_1 u}$, the absolute values of the adjusted minima and the maximum distance of any vertex on a route within~$h$ of its source minimum are at most~$C(n+h+Y)$. Indeed uniformly over these starts, the prescribed competitors cost~$O(n+Y)$, and for~$|y|>C(n+Y)$ the free lower bound gives adjusted cost at least~$c_1 |y|$ to~$z_y$. Once the endpoint is bounded, the same free lower estimate from the start to any visited vertex proves the assertion. Polynomial counts at distance~$u+n$ are absorbed by the exponential estimates. Include also in~$\mathcal G_n$ the local tests at all vertices of this box for dyadic~$r\ge r_0=l_n(\log l_n)^{10}$ with~$\delta=(l_n/r)^{1/10}$. By~\eqref{failprob}, the cost in probability of this requirement is smaller than every inverse power of~$n$.

In the second case the same deterministic bound~$C n$ on the distances to~$x$ of the start~$s_k$ and terminal vertex~$z_y$ follows from regularity there. For detail, put~$s=n+|s_k-x|+|z_y-x|$. At a dyadic radius between~$4s$ and~$8s$ the lower estimates on the two portions of the path give a lower bound on adjusted cost of
\[
  (\mv-|p|)(|k-x_2|+|y-x_2|)-C n-o(s).
\]
Here~$o(s)$ is uniform as~$n\to\infty$. The prescribed horizontal competitor has adjusted cost at most~$C n+o(s)$ by the local prescribed path test. This gives~$s\le Cn$. The unadjusted cost is now at most~$C n$, so every vertex is within~$C n$ of~$x$ by the local lower bound at the scale of that displacement.

For either choice compare now with the strip path to height nearest to~$k+nt$ by the shape tests at radius comparable to~$n$ at~$x$. The adjusted cost is at most~$o(n)+C\lambda(w+1)=o(n)$. On a decomposition at~$x$ and another vertex, the three norm costs minus the supporting form
\[
 \ell(v)=(g(t)-pt)v_1+p v_2
\]
are nonnegative with sum~$o(n)$ by the lower tests. Thus all displacements from or to~$x$ of length at least~$n/3$ have direction close to~$(1,t)/|(1,t)|$.

One side of the route from~$x$ reaches at least distance~$n/2$. For a vertex on this side at a smaller radius~$r\ge m/4$ use the successive comparisons of supporting vectors above, choosing vertices in path order away from~$x$ at doubled radii until a radius at least~$n/3$ is reached. If the next doubling is unavailable use a vertex at distance at least~$n/2$ on the same side. More precisely, if a vertex at doubled distance occurs earlier in the traversal away from~$x$ use that vertex, reversing which subpath is contained in the other. The estimates use the supporting vector of the containing displacement regardless of this order. Radii of order~$n$ were already handled. Test balls may be taken at dyadic radii between~$4r$ and~$8r$, so the condition on strip width holds for large~$m$ and~$n$. A displacement on the opposite side at such a scale is compared with one of the same length up to rounding on the long side.

The errors in supporting vectors for the second choice are at most a constant times
\[
 \sum_{j\ge \log_2(m/100)} j^{-b/5}=o(1)\qquad(m\to\infty)
\]
since~$b=20$. For the first choice, above~$r_0$ the sum is~$O((l_n/r_0)^{1/50})$. Between~$m/100$ and a fixed multiple of~$r_0$ it is at most
\[
 C\big((\log l_n)^\sigma+\log\log l_n+1\big)(\log l_n)^{-b/5}=o(1).
\]
The uniform continuity following~\eqref{dual} proves the assertion since the first component of the unit direction of~$(1,t)$ exceeds~$1/2$.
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

<details><summary>Context added by the Codex harness — 2026-12-13 02:26:58</summary>

````text
<current_time_reminder>It is 2026-12-13 02:26:58 UTC.</current_time_reminder>
````

</details>


---

[index](README.md) · [previous](part-003.md) · [next](part-005.md)
