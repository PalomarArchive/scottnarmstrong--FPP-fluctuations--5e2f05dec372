# Astra session, part 5 of 15 (2026-12-13 02:27:34 – 2026-12-13 04:47:53 UTC)

[index](README.md) · [previous](part-004.md) · [next](part-006.md)

*Tool call — 2026-12-13 02:27:34*

````text
exec
await eval(load("pwn"))(String.raw`
\section{A gain on separating pinned routes}\label{out}

Use the regime of~\eqref{regime}--\eqref{lambda}, let~$i<j$, $|i|,|j|\le w/8$ with~$j-i\ge w/100$, and~$|y_0-nt|\le w/8$. Define
\begin{equation}\label{diff}
 \Delta=F_i(y_0)-F_j(y_0),\qquad
 \Phi_H(s)=\int_0^s\max(-H,\min(v,H))\,\diff v .
\end{equation}
All expectations of functions of multiple costs below refer to the same field on the strip for the displayed costs.

\begin{prop}\label{gain}
Suppose for~$H\ge10$ with~$H=o(w)$ one has
\begin{equation}\label{lagmass}
 \PP(|\Delta|\le H-3)\ge 3/4 .
\end{equation}
For either choice of~$m$ in Section~\ref{geometry}, taking~$m$ sufficiently large in the second choice, there is~$c_*>0$ such that for all large~$n$
\begin{equation}\label{gainineq}
 \E\Phi_H(F_{i-m}(y_0-m)-F_j(y_0))
 \ \ge\ \E\Phi_H(\Delta)+c_* .
\end{equation}
The constant can be chosen independently of~$\lambda$ in~\eqref{lambda} and of~$m$ above the cutoff in the second choice.
\end{prop}

We first give the transfer and geometry details for this assertion.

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

Take~$H_x$ to be ten plus the sum of strip weights incident to vertices of horizontal distance at most three and vertical distance at most~$m+3$ from~$x$. This bounds the conflicting weight and the distance in passage time to the strict opposite vertex by a prescribed connection, even at either face. A sufficient charge is
\[
 2\sum_x H_x\one_{E_x(H_x,c)}
 \big(\one_{\{x\text{ is not regular from }m/100\}}+\one_{\mathcal G_n^c}\big).
\]
Indeed~$D(x)+V(x)\le U+3$, and the route itself supplies the other strict type. For~$H_x>C_1m$ use~\eqref{bigH}. For the remaining terms apply~\eqref{bad} at~$l=m/100$, taking~$C_0$ sufficiently large. On~$\mathcal G_n^c$ when needed, the integral of the count of contacts at allowance~$C_1m$ has polynomial second moment in~$n$. Each contact implies~$|\Delta-c|\le3C_1m$ by using each strict witness, and gives a route from the first source via~$x$ of cost within~$3C_1m$ of its own optimum. Use the random radius bound in the proof of Lemma~\ref{orient} to count possible sites. Cauchy--Schwarz handles this event. These estimates prove~\eqref{Loss} and its second version. A self-avoiding winner is of strict winning type throughout because the terminal cost is common. This proves the final assertion.
\end{proof}

\subsection{Getting a common endpoint}

For a point-to-point cost write~$T_k(y)=d(s_k,z_y)$. We claim that with probability tending to one we may take an optimal terminal vertex for~$i$ as the endpoint also for~$j$ with extra cost at most one for the latter. The claim is uniform under~\eqref{regime}--\eqref{lambda}, provided~$w/n$ tends to zero at least as a fixed negative power of~$\log n$ of sufficiently high order, \emph{or} the slope interval in use has sufficiently small variation of~$g'$. We spell out the condition used here:
\begin{equation}\label{smallvar}
 \sup_{|v|\le 4w/n}|g'(t+v)-p|\le (\log n)^{-50}.
\end{equation}
In fact we will only need this on~$|v|\le w/(2n)$, since the indices in the proposition are closer
… [110 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:27:35</summary>

````text
<current_time_reminder>It is 2026-12-13 02:27:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:27:40*

````text
exec
await eval(load("epedit"))("power.tex",s=>s.slice(0,s.indexOf("The claim is uniform under~\\eqref{regime}")) .replace(`\\begin{prop}\\label{gain}
Suppose for`,String.raw`In this section assume in addition that
\begin{equation}\label{smallvar}
 \sup_{|v|\le w/(2n)}|g'(t+v)-p|\le (\log n)^{-50}.
\end{equation}

\begin{prop}\label{gain}
Suppose for`))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:27:40</summary>

````text
<current_time_reminder>It is 2026-12-13 02:27:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:29:14*

````text
exec
await eval(load("pwn"))(String.raw`
Here are the details. For~$q=p-\lambda/2$, an optimizing start~$k_+$ in~$Z_q(y_0)$ lies above both~$i,j$ with probability tending to one. Indeed at~$s=(y_0-j)/n$ one has~$g'(s)\ge q+\lambda/3$ by~\eqref{smallvar}. Thus~$g(v)-qv$ is increasing for~$v\ge s$, and taking~$v=s-c_1\lambda^4$ decreases it below its value at~$s$ by at least~$c_2\lambda^5$, by the~$1/4$-H\"older bound. The cost advantage~$c_2 n\lambda^5$ beats rounding and the simultaneous errors from~\eqref{basic}, \eqref{strip} on bounded slope ranges. For the lower comparisons only the free lower bound is needed, and slopes outside a sufficiently large bounded range are excluded by~$|q|\le\mv-\kappa$ and~\eqref{basic}. Similarly for~$q=p+\lambda/2$ an optimizer is below both sources.

For~$y>y_0$, use~$q=p-\lambda/2$. Planarity gives for~$k=i,j$
\begin{align*}
 T_k(y)-T_k(y_0)
 &\ge T_{k_+}(y)-T_{k_+}(y_0)\\
 &\ge Z_q(y)-Z_q(y_0)+q(y-y_0).
\end{align*}
The first inequality is obtained by interchanging tails of intersecting paths. By~\eqref{stat}
\[
 \left\|\max_{0\le h\le D}|Z_q(y_0+h)-Z_q(y_0)|\right\|_2
 \le C\sqrt D\log(2D).
\]
Indeed round~$D$ up to a power of two and telescope each difference on the dyadic grid. At each level the maximum increment is bounded in~$L^2$ by the square root of the sum of the second moments, at most~$C\sqrt D$. The pinning penalty therefore excludes all~$y>y_0+L$ from both minimizations except with probability
\[
 o(1)+C(\log L)^2/(\lambda^2 L)
\]
by summing over ranges~$[2^jL,2^{j+1}L]$. Apply the reversed argument below~$y_0$ and use~$L=\lceil(\log n)^{16}\rceil$.

The difference~$T_i(y)-T_j(y)$ is nondecreasing. Its expected oscillation on~$[y_0-L,y_0+L]$ tends to zero. To verify this,~$a_n(y)=\E T_0(y)$ is a convex sequence, by the same planar inequality at adjacent starts and translation invariance. By~\eqref{basic}, \eqref{strip},~$|a_n(y)-ng(y/n)|\le C\sqrt n\log(2+n)$ on~$|y/n|\le 7/4$, with the exceptional contribution controlled by the prescribed path second moment. Each adjacent difference in the inner range~$|y/n|\le 8/5$ is therefore within~$C n^{-1/16}$ of~$g'(y/n)$ by testing the two secants of length~$\lceil n^{3/4}\rceil$ in~$y$. Apply~\eqref{smallvar} at the arguments shifted by~$i,j$. The expected oscillation is bounded by
\[
 C L \big(n^{-1/16}+(\log n)^{-50}\big)=o(1).
\]
Thus with probability tending to one all these differences vary by at most one. Since the terminal penalty is common and the starting adjustments are constant in~$y$, this proves the claim.

\subsection{A local saving at the switch}

Take~$\Delta+1<c<\Delta+2$, with~$|\Delta|\le H-3$. The type~$A$ wins. With probability tending to one, the upper source starts as a strict~$B_0$ vertex for this whole interval, since~$H=o(w)$, $d(s_i,s_j)\ge\mv(j-i)-o(w)$ in probability and~$|p|\le\mv-4\kappa$. On the common-endpoint event take a self-avoiding geodesic~$Q_0$ from~$s_j$ to the chosen terminal vertex for~$i$. Its adjusted cost is within~$3$ of~$U$. Its last vertex has type~$A$. Along~$Q_0$ the difference~$A-B_0$ is nonincreasing by the triangle inequality. Take the last strict~$B_0$ vertex~$z$ and the next vertex~$z'$ of strict type~$A$. Follow a minimizing~$A$ prefix to~$z'$ and then~$Q_0$ to its end, obtaining~$P_*$ of strict type~$A$ throughout. This route also costs at most~$U+3$ and can use each vertex at most twice. We have
\begin{equation}\label{switch}
 E_z(3+\tau_{\{z,z'\}},c).
\end{equation}
Both routes are within~$3$ of their own adjusted minima.

Choose a large fixed~$S$. Up to a contribution to integrated probability tending to zero as~$S\to\infty$ we can assume~$z$ is regular from~$\sqrt S$. This follows from~\eqref{switch}, \eqref{bad} and~\eqref{bigH} with~$l=\sqrt S$, using a sum over all incident weights for the last bound. The estimate counts every possible location of the switch. We can impose~$\mathcal G_n$ as well, at a cost tending to zero since the lag interval has length one in each field. Take~$m$ much larger than~$S$ in the second choice, fixed thereafter. In the first choice~$m$ eventually exceeds any fixed multiple of~$S$. Lemma~\ref{orient} applies centered at~$z'$ on~$P_*$ and at~$z$ on~$Q_0$, with the following harmless convention for the neighbor. Impose regularity of all neighbors from~$\sqrt S$ at the same time, using their certificates in the local failure events centered at~$z$ in~\eqref{bad}. For erasure at the largest failing radius include the central tests also, increasing the fixed erasure size if necessary.

We have~$z_1>20S$ for large~$n$. Indeed the two starts are at distance at least~$w/100$, whereas~$m=o(w)$, and from at least one of the starts the corresponding displacement to~$z$ or~$z'$ has length at least~$w/300$. Lemma~\ref{orient} applies. Moreover every vertex in~$B(z,6S)$ translated down by~$m$ has type~$A$. The downward ray from the translate cannot meet~$P_*$ by Lemma~\ref{orient} at~$z'$ when~$m>100S$. Use the planar observation in the proof of Lemma~\ref{loss}.

For clarity we give the local geometry to be used in the original coordinates. It does not require the direction of~$Q_0$ at the switch to be close to the global direction when the switch is in the interior.

\begin{lemma}\label{patch}
For every sufficiently small fixed~$\varepsilon>0$, with~$\lambda_0$ sufficiently small and~$S$ sufficiently large, there is a Euclidean unit vector~$v$ and its counterclockwise normal~$v^\perp$ such that the following hold. Write
\[
 x-z=\xi v+\eta v^\perp .
\]
All vertices of the two routes within distance~$5S$ of~$z$ before~$z$ on~$Q_0$ or before~$z'$ on~$P_*$ lie within~$\varepsilon^2 S$ of the half-line~$z-\R_+ v$, and the corresponding later vertices lie within~$\varepsilon^2 S$ of~$z+\R_+v$. The band
\begin{equation}\label{patchband}
 -2S-3\le\xi\le-S+3,\qquad
 \varepsilon S/2\le\eta\le2\varepsilon S
\end{equation}
is inside the strip, and all its vertices have strict type~$B_0$.
\end{lemma}

\begin{proof}
Use regula
… [4650 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:29:14</summary>

````text
<current_time_reminder>It is 2026-12-13 02:29:14 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:29:17 UTC

I’ve written out why the two routes can share an endpoint. A planar ordering inequality controls how much extra cost that choice adds. I also checked the local detour when the route turns away from its overall direction, including switches close to the terminal face.

*Tool call — 2026-12-13 02:30:05*

````text
exec
await eval(load("pwn"))(String.raw`
\begin{proof}[Proof of Proposition~\ref{gain}]
Apply Lemma~\ref{patch} at the switch. Every edge inside~\eqref{patchband} has unused translated destination. Its own label is~$B_0$ and its translated location has both old endpoints of type~$A$. Throughout the ball of radius~$5S$ the translated destinations have either their own copies or fresh independent weights, since there is no label~$B_0$ at the translated locations.

On the~$A$ prefix of~$P_*$ take vertices in order within~$C\varepsilon^2 S+O(1)$ of~$z-2Sv$ and~$z-Sv$. These exist by applying the location estimate along its last approach from distance~$4S$. At their translates use the following detour. In the old coordinates take a shortest coordinate path between the nearest vertices to~$z-2Sv+\varepsilon S v^\perp$ and~$z-Sv+\varepsilon S v^\perp$, staying a bounded distance from the segment by rounding a linear interpolation along the larger coordinate. It lies in~\eqref{patchband} for large~$S$. Join the two small gaps to the selected vertices by the prescribed connections of the local tests. All these vertices are in the ball of radius~$5S$. Use the translated detour, requiring all fresh weights needed on it to be at most~$\Tmin+\varepsilon$. Conditionally on the old field its probability is at least~$p_S>0$ depending only on the law and the fixed~$S,\varepsilon$, as only~$CS$ edges are used. The connections at the two ends cost at most~$C\varepsilon S+o(S)$ in total, since the non-fresh edges carry their old values. The middle costs at most
\[
  (\Tmin+\varepsilon)(S |v|_1+C).
\]
The replaced portion of~$P_*$ costs at least~$S\mu(v)-C\varepsilon^2 S-o(S)$ by the local lower bound. By~\eqref{gap} choose~$\varepsilon$ sufficiently small, then~$\lambda_0$ sufficiently small and~$S$ sufficiently large. The saving exceeds five. All other edges transfer at expense at most~$L_m(c)$, and~$P_*$ cost at most~$U+3$. Thus~$U'\le U+L_m(c)-2$ on the indicated success.

For the choices just made, increasing~$S$ if necessary before fixing~$m$, the integral over~$[-H,H]$ of the probability of the old switch event with the required regularity and~$\mathcal G_n$ is at least~$1/2$. Indeed~\eqref{lagmass} leaves at least~$3/4$ before the exclusions since the random interval of lags has length one and is contained in~$[-H,H]$ there. The common-endpoint and initial-type exceptions have probability tending to zero. The regularity exceptions are bounded in integrated probability before choosing the movement. Lemma~\ref{loss} now gives
\[
 \int_{-H}^{H}\E(U'-U)\,\diff c\le-p_S/2
\]
for large~$n$, choosing the fixed~$m$ large enough after~$S$ in the second choice. Finally
\[
 \int_{-H}^{H}\min(f,g+c)\,\diff c
   =H(f+g)-H^2/2-\Phi_H(f-g).
\]
The new field has the ordinary law for each lag, and~$F_{i-m}(y_0-m)$ and~$F_i(y_0)$ have the same marginal law by translation invariance. Apply the identity in expectation in the two fields, using the moment bounds in Lemma~\ref{orient}, to get~\eqref{gainineq}.
\end{proof}

\section{A lower bound for errors on an interval of slopes}\label{obstruct}

Take~$u=w/n$, $t_\pm=t\pm u/2$. Set
\begin{equation}\label{err}
 \begin{split}
 E&=n\max_{\pm}\big(g(t_\pm)-g(t)-p(t_\pm-t)\big),\\
 H_0&=E+B(n,t_-)+B(n,t_+).
 \end{split}
\end{equation}

\begin{prop}\label{obstruction}
Use~\eqref{regime} and~\eqref{smallvar}. In either choice of~$m$ in Section~\ref{geometry}, taking one sufficiently large constant~$m$ in the second choice, there is~$c_1>0$ such that
\begin{equation}\label{obst}
 H_0^2\ge c_1 w/m
\end{equation}
for all sufficiently large~$n$ along the sequence. The constant on the right is uniform for such sequences with~$c_0$ fixed.
\end{prop}

First we give an estimate needed for summing the gain. It suffices to work with~$H_0\le\sqrt w$. If~$H_0$ is larger then~\eqref{obst} is immediate.

\begin{lemma}\label{binary}
When~$H_0\le\sqrt w$, uniformly for~$|k|\le w/8$ and the pinning parameters in~\eqref{lambda},
\begin{equation}\label{supF}
 \E\sup_{|y_0-nt|\le w/8}|F_k(y_0)|\le C H_0 .
\end{equation}
\end{lemma}

\begin{proof}
We first show a simultaneous upper bound from one fixed vertex to all endpoints between slopes~$t_-,t_+$. From~$s_k$ write~$X(y)=d(s_k,z_y)-\ell(z_y-s_k)$. Then
\begin{equation}\label{tree}
 \E\sup_{|y-k-nt|\le w/2} (X(y))_+\le C H_0 .
\end{equation}
To see this, at the successive lengths~$n/2,n/4,\ldots,n2^{-J}$ go in either direction of slope~$t_-$ or~$t_+$, independently in the construction of the tree. Choose~$J$ with~$10\le n2^{-J}<20$ and round the vertices after constructing the real positions. The binary expansion of the desired fraction of slope~$t_+$ shows that all these endpoints can be reached after an additional step of bounded length, since the missing longitudinal length is~$n2^{-J}$. At a node of depth~$j$ each actual step of length component~$s=n2^{-j}+O(1)$ has norm cost minus~$\ell$ at most
\[
 2^{-j}E+C .
\]
For the free costs of these steps the maximum of the absolute errors from the norm at that depth has expectation at most
\[
 C(j+1)^2\big(2^{-j\rho}H_0+1\big).
\]
Indeed use~\eqref{upper}, \eqref{Bshift}, \eqref{Bcomp} with the rounding of the slopes by~$O(1/s)$, and a union bound over at most~$2^j$ edges in the tree. If needed stop at a larger fixed remaining length so every rounded slope is at most two in absolute value. Actual strip paths for each step may be taken in the substrips between those successive longitudinal coordinates. For~$s\ge n^{\rho/4}$,~\eqref{strip} gives total expected additional cost for the depth at most~$C(\log n)^C$, using a union bound over all pairs at that depth and prescribed path moments on exceptions. For smaller~$s$ use the prescribed path bound~$C(n^{\rho/4}+\log n)$ for the expected maximum, also for the final bounded step. There are~$O(\log n)$ depths. The errors just added and the rounding errors are~$o(H_0)$ since~$H_0\ge c_1 n^\rho$. Summing the main estimates proves~\eqref{tree}.

There is a
… [1519 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:30:05</summary>

````text
<current_time_reminder>It is 2026-12-13 02:30:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:30:25*

````text
exec
await eval(load("pwn"))(String.raw`
\begin{proof}[Proof of Proposition~\ref{obstruction}]
Take~$H_0\le\sqrt w$. Set~$j=0$ and use a progression of negative~$i$ in~$[-w/16,-w/32]$ with step~$-m$, taking all possible steps starting from the largest integer there. Take the averages in~$y_0$ over the integer interval~$\mathcal I$ of~$|y_0-nt|\le w/16$. For large~$n$ these choices leave room in the bounds of Lemma~\ref{binary} for the shifts by~$m$. Take~$\lambda=\lambda_1/m$ with~$\lambda_1>0$ sufficiently small and fixed. This is allowed by~\eqref{lambda}. With~$H=C_1 H_0$, the lag assumption~\eqref{lagmass} holds for large enough fixed~$C_1$ by~\eqref{supF} and Markov's inequality. We have~$H=o(w)$ and~$H\to\infty$.

The change in~\eqref{gainineq} comprises a change of source index and a change of terminal center. To bound the second part put~$k=i-m$, and for each field let
\[
 D_a=F_k(a)-F_0(a),\qquad Z_a=F_k(a-m)-F_k(a).
\]
Since~$|Z_a|\le\lambda m$ and~$\Phi'_H$ is one-Lipschitz,
\begin{equation}\label{taylor}
 \Phi_H(D_a+Z_a)-\Phi_H(D_a)
 \le \Phi'_H(D_a) Z_a+\tfrac12\lambda_1^2 .
\end{equation}
The differences~$D_a$ are nondecreasing in~$a$. In fact the kernel~$d(s_k,z_y)$ satisfies the planar inequality for increasing starts and ends, and the same inequality holds for the kernel~$\lambda|y-a|$ by convexity. Taking the minimum of their sum over~$y$ preserves it, including the linear adjustments in~\eqref{F}. For two pairs in crossing order, compare the two minimizing intermediate heights and interchange the first parts or the last parts to put the pairs in order without increasing the sum.

Thus~$\Phi'_H(D_a)$ is nondecreasing and lies in~$[-H,H]$. Every partial sum of~$Z_a$ over consecutive~$a$ in~$\mathcal I$ is bounded in absolute value by
\[
 2m\sup_{|a-nt|\le w/8}|F_k(a)|
\]
by cancellation. Summation by parts followed by~\eqref{supF} gives
\begin{equation}\label{parts}
 \left|\frac{1}{|\mathcal I|}\sum_{a\in\mathcal I}\E\big[\Phi'_H(D_a) Z_a\big]\right|
 \le C m H H_0/w .
\end{equation}
Choose~$\lambda_1$ so small that~$\lambda_1^2/2\le c_*/4$. The uniformity of~$c_*$ in Proposition~\ref{gain} permits this choice.

Average~\eqref{gainineq} over both~$i$ and~$y_0$. With the terminal change removed by~\eqref{taylor}--\eqref{parts}, the remaining differences telescope in~$i$. There are at least~$c_2w/m$ steps. The endpoint expectations are bounded by~$C H H_0$ by~$\Phi_H(v)\le H|v|$ and~\eqref{supF}. We obtain
\[
 c_*\le c_*/4+C m H H_0/w .
\]
This proves~\eqref{obst}.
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

<details><summary>Context added by the Codex harness — 2026-12-13 02:30:25</summary>

````text
<current_time_reminder>It is 2026-12-13 02:30:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:31:10*

````text
exec
await eval(load("pwn"))(String.raw`
\section{Shrinking intervals in the derivative coordinate}\label{shrink}

Since~$g'$ is continuous and strictly increasing, take~$q=g'(s_0)$ for~$|s_0|\le1$ and define for real~$l\ge l_0$
\begin{equation}\label{widths}
 \begin{split}
 t_\pm(l)&=(g')^{-1}(q\pm e^{-l}),\\
 U_q(l)&=t_+(l)-t_-(l),\qquad
 V_q(l)=\sup_{l_0\le j\le l} e^{-(l-j)} U_q(j).
 \end{split}
\end{equation}
Choose~$l_0$ large enough, uniformly in~$s_0$, that all the slopes have absolute value at most~$3/2$. In particular by~$C^{1,1/4}$ regularity and compactness,
\begin{equation}\label{boundsU}
 c_1 e^{-4l}\le U_q(l)=o(1)
\end{equation}
uniformly in~$q$. The function~$V_q$ is nonincreasing by monotonicity of~$U_q$.

\begin{lemma}\label{iteration}
For all sufficiently large~$l$, uniformly in~$q$,
\begin{equation}\label{shrinkineq}
 U_q(l)\le (1-\varepsilon/M(l)) V_q(l-L(l))
\end{equation}
with some~$\varepsilon>0$ and the following choices.
\begin{enumerate}
\item With~$\sigma$ from~\eqref{firstm}, take~$M(l)=l\exp(-(\log l)^\sigma/2)$ and~$L(l)=10\log l$.
\item Under~$\cts_{200}$ take~$M(l)=1$ and~$L(l)$ a sufficiently large fixed constant.
\end{enumerate}
\end{lemma}

\begin{proof}
Write~$L=L(l)$, $M=M(l)$ and~$u=U_q(l)$. Suppose~\eqref{shrinkineq} fails at arbitrarily large~$l$, with~$\varepsilon\in(0,1/10)$ to be chosen. Then
\begin{equation}\label{earlier}
 U_q(l-L)-u\le\eta u,\qquad
 U_q(j)\le 2 e^{l-L-j} u\quad (l_0\le j\le l-L),
 \qquad \eta=2\varepsilon/M .
\end{equation}
Here~$L\ge 2$. At either slope~$s=t_\pm(l)$ and for~$v\ge 2\eta u$,
\begin{equation}\label{rise}
 d_s(v)/v\ge c_1 e^{-l+L}.
\end{equation}
Indeed on the outward side of~$s$ within distance~$\eta u$ the derivative has changed by at least~$e^{-l+L}-e^{-l}$. Integrate the difference from~$g'(s)$ over the remaining part of that half-interval, using nonnegativity on the other side. More generally, if~$j\le l-L$, $j\ge l_0$ and~$v\ge 2U_q(j)$, then~$d_s(v)/v\ge c_1 e^{-j}$ by the same argument.

Take
\begin{equation}\label{selectn}
 n=\left\lceil e^{2l-L}/u\right\rceil,\qquad
 w=nu,\qquad Q=\sqrt w,\qquad t=\tfrac12(t_+(l)+t_-(l)).
\end{equation}
By~\eqref{boundsU}, $\log n$ is between~$l$ and~$7l$ for all large~$l$, and~$w\ge n^{1/8}$. Equations~\eqref{regime} and~\eqref{smallvar} hold. The number~$E$ in~\eqref{err} is at most~$2nue^{-l}\le C Q e^{-L/2}$.

We bound~$B(n,s)$ at each of the two outer slopes. At any length~$1\le r\le n$, let~$v=R(r,s)^2/r$, so
\[
 R(r,s)=v/d_s(v),\qquad
 (n/r)^\rho R(r,s)=(nv)^\rho R(r,s)^{1-2\rho}.
\]
For~$v\le2\eta u$ the left side in the second identity is at most~$\sqrt{2\eta}\,Q$, since~$R(r,s)=\sqrt{rv}$. For~$v>2\eta u$ and~$v\le2U_q(l-L)$, \eqref{rise} bounds it by~$C(nu)^\rho e^{(l-L)(1-2\rho)}$. For~$2U_q(l-L)<v\le2U_q(l_0)$ choose~$j\in[l_0,l-L]$ with~$v=2U_q(j)$ by continuity. The more general bound after~\eqref{rise} and~\eqref{earlier} now give
\[
 (nv)^\rho R(r,s)^{1-2\rho}
 \le C(nu)^\rho e^{\rho(l-L-j)} e^{j(1-2\rho)}
 \le C(nu)^\rho e^{(l-L)(1-2\rho)},
\]
since~$1-3\rho>0$. If~$v>2U_q(l_0)$ use~$R(r,s)\le C e^{l_0}$ and~$v\le C$ by~$r\ge1$ and the rough bounds in~\eqref{Bcomp}. The same estimate follows using~\eqref{earlier} at~$l_0$ and the uniform positive lower bound on~$U_q(l_0)$. This proves
\begin{equation}\label{smallB}
 H_0/Q\le C\big(\sqrt\eta+e^{-(1-2\rho)L/2}\big)
\end{equation}
because~$Q$ is comparable with~$e^{l-L/2}$.

In the first case~$m$ in~\eqref{firstm} is at most~$C M$ and~$M e^{-(1-2\rho)L}\to0$. Thus~\eqref{smallB} contradicts~\eqref{obst} with~$\varepsilon$ sufficiently small. In the second case first fix the constant~$m$ in Proposition~\ref{obstruction}. Take~$\varepsilon$ small enough and~$L$ large enough in terms of it and the constants in~\eqref{obst} and~\eqref{smallB}. This again contradicts~\eqref{obst}. All constants used here are uniform over the allowed slopes and sequences, as required.
\end{proof}

\begin{cor}\label{firstwidth}
There is~$c_1>0$ such that for all large~$l$, uniformly in~$q$,
\begin{equation}\label{initial}
 U_q(l)\le C\exp\big(-\exp(c_1(\log l)^\sigma)\big).
\end{equation}
Under~$\cts_{200}$, for some~$\alpha>0$ one has
\begin{equation}\label{finalW}
 U_q(l)\le C e^{-\alpha l}.
\end{equation}
\end{cor}

\begin{proof}
In either case of the lemma,
\[
 V_q(l+1)\le\max(e^{-1}V_q(l), U_q(l))
 \le(1-\varepsilon/M(l))V_q(l-L(l))
\]
for large~$l$. In the first case, iterating with arguments between~$l/2$ and~$l$ gives at least~$c_1l/\log l$ factors, each bounded by~$1-c_2 l^{-1}\exp((\log l)^\sigma/3)$ for large~$l$. This proves~\eqref{initial}. In the second case the factors and step lengths are constant, giving~\eqref{finalW}.
\end{proof}

The consequence of~\eqref{initial} we need is as follows. For each fixed~$\gamma>0$ and~$K>0$, unit vectors~$e,e'$ satisfy, for all large~$s$,
\begin{equation}\label{elog}
 \mu(e)-\zeta(e')\cdot e\le s^{-\gamma}
 \quad\Longrightarrow\quad
 |e-e'|\le(\log s)^{-K}.
\end{equation}
By~\eqref{dual}, the support vectors differ by at most~$C s^{-\gamma/5}$. Map~$e'$ by lattice symmetries to the slope chart with slope~$s_0$ of absolute value at most one. By strict convexity~$e$ is close enough to be in the same chart with slope of absolute value below~$3/2$. Their derivatives~$g'$ differ by at most~$C s^{-\gamma/5}$. Use~\eqref{initial} with~$l=(\gamma/6)\log s$, noting that~$\exp(c_1(\log l)^\sigma)$ grows faster than any constant times~$\log\log s$.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:31:10</summary>

````text
<current_time_reminder>It is 2026-12-13 02:31:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:32:11*

````text
exec
await eval(load("pwn"))(String.raw`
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

The list of cuts has at most~$C N/s+1$ entries apart from the first and at most~$\exp(C (N/s)\log s)$ possibilities by specifying the integral displacements. Cover a nonfinal piece by the indicated tube about the chord with two units added, and the final one by a ball of radius~$2s$. These sets depend only on the list. The total number of edges in the union is at most
\[
 C N s/(\log s)^M
\]
since~$s^2$ for the last piece is absorbed. Thus for some deterministic such set the probability that the chosen path has the two properties and is contained in the set is at least~$\exp(-C(N/s)\log s)$.

Choose~$J_0>K+4$, $M>2J_0+2$, and~$\alpha=(\log s)^{J_0}/s$. On the specified set, independently at each edge, with probability~$\alpha$ replace its weight by the minimum of itself and an independent fresh weight. Given an old configuration in the event just found, with probability at least~$1/2$ the chosen path saves at least~$c_2\alpha N$, by independent trials on its heavy edges with fresh weight at most~$(v_*+\Tmin)/2$. This dominates~$N^{3/5}$. The single-edge new density relative to the old law is~$1+\alpha(f-1)$ with~$0\le f\le2$ and~$\int f\,\diff\nu=1$, since the law of the minimum is bounded by twice~$\nu$. Thus the full density has second moment at most
\[
 \exp\big(CNs\alpha^2/(\log s)^M\big)\le \exp(CN/s).
\]
Cauchy--Schwarz gives, in the unmodified law,
\[
 \PP\big(T(0,z)\le\mu(z)-c_3\alpha N\big)
 \ge \exp(-C(N/s)\log s).
\]
Concatenate~$k$ translates of this event with~$k$ a multiple of~$D$, then connect the displacement~$k(Nv-z)$ with cost at most~$Ck$ with probability tending to one. Positive association and~$|\mu(z)-N\mu(v)|\le C$ give
\[
 I_v(c_4\alpha)\le C(\log s)/s .
\]
By convexity and nonnegativity, all secants in~$[0,1/s]$ have slope at most~$C(\log s)^{1-J_0}$. This proves~\eqref{newrate}.
\end{proof}

\begin{prop}\label{allC}
For every fixed~$a>0$, $\cts_a$ holds.
\end{prop}

\begin{proof}
Use~\cite[Sections~4--8]{cor} again, with
\[
 b=(\log h)^{-a},\qquad L=h^\epsilon,\qquad
 \ell_0=\lceil L h\rceil,\qquad e^{b h}\le R_0<2e^{b h}\quad(R_0\ \text{dyadic})
\]
for fixed~$\epsilon>0$ sufficiently small. In the estimate on one fast crossing against two disjoint crossings the required rate condition, for any prescribed fixed~$M_0$, is
\[
 I_v(\tau)=b h/\ell_0,\qquad
 I_v(t)-I_v(r)\le \frac{b}{100(M_0+C_2)}(t-r)
       \quad(0\le r\le t\le\tau)
\]
for some small~$\tau>0$, where~$C_2$ is the fixed norm constant in that estimate. By Lemma~\ref{rate} with~$s=\lfloor h^{\epsilon/4}\rfloor$, $K>a+1$ this secant bound holds up to~$1/s$, and~$I_v(1/s)\ge c_1/s^2>b h/\ell_0$ for large~$h$. This supplies~$\tau\to0$ and~$\tau\ell_0\ge100(M_0+C_2)h$.

For precision about the remaining parameters, the finite tube construction in~\cite[Section~4]{cor} uses accuracy~$b/(100L)$ and requires only~$h\ge C (L/b)^C$. The union bound for pairs of disjoint crossings loses a polynomial in~$\ell_0$ against~$e^{-c_1 b h}$. The local tests in~\cite[Section~5]{cor} require~$h\ge L^{C_3}$ for a fixed sufficiently large~$C_3$ and the connected sequence of exceptional squares has probability at most~$C\exp(-c_1 R_0/L^{C_4})$. These conditions and the large search radius relative to~$\ell_0$ hold for~$\epsilon$ sufficiently small. In particular no relation of the form~$L=\exp(b^{-P_0})$ is needed once the rate condition has been supplied. Thus~\eqref{iterC} holds with fixed constants. Decrease~$\epsilon$ so that~$\epsilon C_2'<a/2$ for the exponent~$C_2'$ of~$L$ in that recurrence. Then
\[
 (\lo
… [3201 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:


Pages:           20
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:32:12</summary>

````text
<current_time_reminder>It is 2026-12-13 02:32:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:32:16*

````text
exec
await eval(load("ep"))("grep -nE '^\\\\(title|section)|markers|\\bTODO\\b' outward.tex | head; python3 checks/inspect_growth.py power.tex; pdftotext -layout power.pdf checks/build/power-layout.txt; head -39 checks/build/power-layout.txt; grep -nE '^!|LaTeX Warning|Package .* Warning|full \\\\' checks/build/power.log || true")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

52:\title{A lower bound from separating two sources\\in planar lattice first-passage percolation}
61:\section{Setting and statement}
117:\section{Geometry on the two sides of a contact}
146:\section{Moving the lower source down}
234:\section{A nonconstant flat cost forces the one-third power}
303:\section{Nontriviality in a window of slopes}
355:\section{The limiting family at the natural scale}\label{limiting}
415:\section{Rigidity if one cost is deterministic}
power.tex f0dd2b9013735912dcceab2131a0bb149f57fbecf2b000aee1162a5b2cdc01d4
inventory 66176 769
missing [] multiple []
cites Counter({'cor': 14, 'sc': 5, 'ABG': 1, 'AB': 1, 'out': 1})
markers ['draft', 'Proposed', 'draft', 'draft', 'draft', 'gap', 'open', 'proposed', 'gap', 'gap', 'gap', 'draft', 'draft', 'draft']
74-89 \section{Results and outline} 
90-98 \begin{thm}\label{shape} U S
99-108 \begin{thm}\label{fluc} shape
109-111 \paragraph{Inputs.} 
112-119 \paragraph{Idea of the proof.} 
120-121 \section{Passage-time estimates} 
122-150 \subsection{The upper bound in terms of second differences} upper
151-176 \subsection{Contact estimate} basic
177-219 \begin{lemma}\label{firstC} iterC
220-221 \section{Direction control at a contact}\label{geometry} 
222-249 \subsection{Local estimates} erase basic failprob bad
250-270 \subsection{Propagation of supporting vectors} dual strip
271-296 \subsection{Two choices of the movement distance} CA firstC
297-329 \begin{lemma}\label{orient} basic failprob dual
330-343 \section{A gain on separating pinned routes}\label{out} regime lambda
344-358 \begin{prop}\label{gain} geometry lambda
359-368 \subsection{The cost of transferring a route} 
369-389 \begin{lemma}\label{loss} orient bigH bad Loss
390-418 \subsection{Getting a common endpoint} smallvar basic strip stat
419-432 \subsection{A local saving at the switch} switch bad bigH orient loss
433-483 \begin{lemma}\label{patch} gain patch patchband gap lagmass loss orient gainineq
484-493 \section{A lower bound for errors on an interval of slopes}\label{obstruct} 
494-503 \begin{prop}\label{obstruction} regime smallvar geometry obst
504-571 \begin{lemma}\label{binary} lambda upper Bshift Bcomp strip tree basic orient supX supF obstruction binary lagmass gainineq F gain taylor parts obst
572-587 \section{Shrinking intervals in the derivative coordinate}\label{shrink} 
588-639 \begin{lemma}\label{iteration} firstm shrinkineq boundsU regime smallvar err rise earlier Bcomp smallB obst obstruction
640-668 \begin{cor}\label{firstwidth} initial finalW dual
669-677 \section{Improving the estimate for contacts}\label{improve} elog gap basic
678-717 \begin{lemma}\label{rate} basic elog newrate
718-742 \begin{prop}\label{allC} rate iterC firstC
743-769 \section{Deductions} shape firstwidth ineq fluc B upper tail
                A power bound on the flatness of the shape
                    in planar first-passage percolation
                       Research draft     •
… [2237 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:32:16</summary>

````text
<current_time_reminder>It is 2026-12-13 02:32:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:32:27*

````text
exec
await eval(load("ep"))("grep -n 'begin{thm}\\|CA}\\|cost of at' power.tex; grep -n 'magnitude\\|\\bC[aA]\\b\\|Theorem\\|C200' checks/build/power-layout.txt | head -22")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

90:\begin{thm}\label{shape}
99:\begin{thm}\label{fluc}
171:\begin{equation}\tag{$\cts_a$}\label{CA}
286:where~$\lambda_0$ will be sufficiently small depending only on the law. This is a terminal cost allowed in~\eqref{CA}. In the notation of the contact problem take~$b_k=pk$ and~$f(y)=-ng(t)-p(y-nt)+\lambda|y-y_0|$.
25:Let g(t) = µ(1, t), mv = µ(e2 ) and µ∗ (z) = supµ(v)≤1 z · v. We use Theorem D of [2] as an
28:Theorem A. Under (U) and (S), for some 2 ≤ P < ∞, c1 > 0, one has
34:Theorem B. Under the same hypotheses there are constants C < ∞, ξ > 0 such that for
41:One can take ξ = 1/(4P − 2) with P as in Theorem A. Both the standard deviation and the
53:particular we use [4, Theorem B], that µ is C 1,β on the unit circle for every β < 1/2. We use
91:By [4, Theorem A and Section 2], uniformly on |t|, |t′ | ≤ 2,
146:For a > 0 denote the following assertion by Ca ,
149:             J(h) ≤ C exp                           uniformly in the strip and the offers.           (Ca )
154:Lemma 2.1. There is a ∈ (0, 1) for which Ca holds.
183:Monotonicity below the cutoff proves Ca .
239:    Suppose Ca holds. Put b = a/10 and use
252:erase their union at l1 . Since 4b < a, (3.1) absorbs the majorant in Ca . The same argument for
315:in (Ca ). In the notation of the contact problem take bk = pk and f (y) = −ng(t) − p(y − nt) +
326:Second choice. Under C200 take m a sufficiently large constant, independent of n.
815:    2. Under C200 take M (l) = 1 and L(l) a sufficiently large fixed constant.
867:Under C200 , for some α > 0 one has
962:Proposition 7.2. For every fixed a > 0, Ca holds.
990:Proof of Theorem A. We can now use C200 and the second part of Corollary 6.2. Equivalently,
1011:Proof of Theorem B. By lattice symmetries write the target as (n, nt) with |t| ≤ 1. From (1.1),

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:32:27</summary>

````text
<current_time_reminder>It is 2026-12-13 02:32:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:32:34*

````text
exec
await eval(load("epedit"))("power.tex",s=>s.replace("Separating sources for the matching lower bound on the square lattice","A lower bound from separating two sources in planar lattice first-passage percolation").replace("small. The exponent in","small. The exponent in").replace("The exponent in the fluctuation estimate is not identified with the predicted one-third power.", "The predicted one-third power remains open in the full generality considered here.").replace("a vertex at distance at least~$n/2$ on the same side. More precisely, if a vertex at doubled distance occurs earlier", "a vertex at distance at least~$n/2$ on the same side. More precisely, if a vertex at doubled distance occurs earlier").replace("a common endpoint}\n\nFor a point","a common endpoint}\n\nFor a point"))
await eval(load("compileEP"))("power")
await eval(load("epfreeze"))("power",1)
await eval(load("otsarchive"))("power-v1","power.tex power.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.7 seconds
Output:


Pages:           20
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

power-v1.tex e20775ca29a735a2109d429fd6f1f5e0ce116546d89e94ba69175dcc342f68a0
inventory 66179 768
missing [] multiple []
cites Counter({'cor': 14, 'sc': 5, 'ABG': 1, 'AB': 1, 'out': 1})
markers ['draft', 'Proposed', 'draft', 'draft', 'open', 'draft', 'gap', 'open', 'proposed', 'gap', 'gap', 'gap', 'draft', 'draft', 'draft']
74-89 \section{Results and outline} 

{"chunk_id":"5a5e73","wall_time_seconds":1.000844603,"session_id":87487,"original_token_count":36,"output":"timestamps/20261213T023235Z-power-v1\npower.pdf: OK\npower.tex: OK\n573ae4cac70c72fa76ad3c7d0d30019c01d645115c3deb2694cf2d6ddab7e82f  SHA256SUMS\n"}
{"chunk_id":"074dac","wall_time_seconds":0.510048456,"exit_code":0,"original_token_count":185,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n -> append 8920c73bea27b973\n    sha256\n    append 4cf886983a33851a5bb8fb83b6935cfa\n    sha256\n    prepend ecb01627f34097311b4f5ae98d012d26286620a2492f4b8c2c609f32b3f2b4a4\n    sha256\n    append 5298451196eb7a857dbefc263222857eda37a2e693aa0222dc3edee7e45b0c2a\n    sha256\n    prepend 774af50c1f4451a58cf32d744f0d734e5f2086966a7e6b573ce6c93ec7e72061\n    sha256\n    prepend 6b1e03c4\n    append adc52f63b802fd9e\n    verify PendingAttestation('https://alice.btc.calendar.opentimestamps.org')\n\n"}
{
 "checked_at_utc": "2026-12-13T02:32:36+00:00",
 "manifest_sha256": "573ae4cac70c72fa76ad3c7d0d30019c01d645115c3deb2694cf2d6ddab7e82f",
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

<details><summary>Context added by the Codex harness — 2026-12-13 02:32:36</summary>

````text
<current_time_reminder>It is 2026-12-13 02:32:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:32:44*

````text
send_message_to_user_async
{"message":"The [new 20-page draft](/home/scott/FPP-exponents/endpoint/power.pdf) gives a proposed proof of a uniform \\(n^{1/2-\\xi}\\) bound for some \\(\\xi>0\\) in every lattice direction. It also gives \\(C^{1,\\alpha}\\) regularity of the **dual norm** for some \\(\\alpha>0\\). For exponential moments and mass below \\(1/2\\) at the minimum, this uses [Armstrong–Bou-Rabee, Theorem D](https://github.com/nitromannitol/FPP-Geodesics/blob/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd/papers/simplified/Combined/paper.pdf) to supply strict convexity. I submitted the [hashes](/home/scott/FPP-exponents/endpoint/timestamps/20261213T023235Z-power-v1/SHA256SUMS) for Bitcoin timestamping. The proofs are pending confirmation. I’m continuing toward \\(1/3\\) and checking the new argument myself."}
````
<details><summary>Output</summary>

````text
{"accepted":true}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:32:44</summary>

````text
<current_time_reminder>It is 2026-12-13 02:32:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:33:13*

````text
exec
await eval(load("epfile"))('checks/power-check.md',String.raw`2026-12-13 02:32 Power v1 proposed, own checks only. PDF 20p all references compile. Archive 20261213T023235Z-power-v1. No outside distribution, no commit.
- Depends on primitive tests, V comparison, marked contacts, rates of corridors; C1,1/4 and B(t) transfer from scales. Both (U) and strict convexity. Specialization by ABG external.
- Moderate contact upgrade b=(log h)^−a small, L=h^o, h≫L^C remains valid and b(e^{bh}) L^C tends to zero. Erasure failures e^−cr/log^{4b} summable with enhanced contact. Upper d error δr via O(1/δ) steps each δ²r. dyadic support propagation via C1,1/4 implies δ^.2 cumulative over ≲(loglog n)^σ scales between m∼log n exp(−(loglog n)^σ) and r0=log n(loglog n)^10, larger via test (log n/r)^.1. Final a=200 all summable, m constant. Need strict C1 via scales input.
- Pinning chosen λ=λ1/m. Slopes |g'−p|≤log^−50 n on w/n. Endpoints optimizer tight log^16 n via reversed flat lift spatial increment and maximizing q=p±λ/2 starts, gap c n λ^5 and Monge. Expected Monge variation over O(log^16) o(1) from convex sequence derivative errors n^−1/16 and variation assumption. Upper route Q reuses same terminal as lower with ≤1 slack, last switch B→A forced at lag c=Δ+1..Δ+2. Lower strict alternate P_* plus suffix cost ≤U+3. Erasure rare failures uniform at such switch. Generic orientation v (switch far from terminal) via triangle with common suffix 8S, near terminal via immediate terminal penalty comparison using |λ| small. Left-side local band strict B by signed intersections from earlier prefix; every translated location unused by overhang controlled at R=m≫S. Strict savings fixed p_S by gap, endpoint cancellation exact since new F_{i−m}(a−m) shifted both. Truncated lag integration cost C_H, no control needed on L² tail. 
- Uniform L¹ sup all endpoints via dyadic binary branching (slopes t± only) using B(s) transfer, two such trees for lower via continuation to common point. Exterior penalty overwhelms B(n,t±)+√distance log² n since w≥n^c. Terminal integration by parts across centers due Monge sign D monotone and bounded Φ'_H. Source telescope forces H0²≥c w/m. 
- Choose U(l) width of derivative interval e^−l at q, V sup exponential past. At putative failure of contraction by fraction 1/M at step L choose n∼e^{2l−L}/U, tangential and B errors H0/√w ≤C(√η+e^−.4L), tiny via larger past derivatives. Uniform C1,1/4 gives w≥n^1/8. First M=l exp(−(log l)^σ/2), L=10 log l ⇒ U≤exp(−exp(c(log l)^σ)); implies angle ≤(log s)^−M arbitrary for s^−c excess as s→∞. Long paths s^5 then compress via s steps in narrow tubes width s/log^M s; lowering old weights by minimum with fresh with prob log^J/s at RN exp(CN/s), path energy ≫N^.6. Thus I'_v(a)≤log^−K s arbitrary up to 1/s, feeding back to b=(log h)^−200, L=h^ε for contacts. Strong m constant, L fixed ⇒ power lower. 
- No flaw identified in first pass. Do exhaustive self-review including upstream and actual render later.
`,">")
await eval(load("epfile"))('checks/stamps.md',`2026-12-13 02:24 first archive Alice reported c11da8291d19aedd1ce93b78fdbaab357ff04f67e1eda7eb08e73a75280d8ad0 awaiting 6 confirmations. 02:32:35 stamps 20261213T023235Z-power-v1 all 4 calendars pending.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:33:13</summary>

````text
<current_time_reminder>It is 2026-12-13 02:33:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:33:20*

````text
exec
await eval(load("epfile"))('checks/shape.md',String.raw`
02:33 Power v1 proposed complete! see checks/power-check.md. New proof uniform power strict convexity g(t+v)−g(t)−g'(t)v≥c |v|^P with P finite unknown (U,S), plus all earlier. J upgrade any (log h)^−a, cone at contacts, poly via tilt as consequence. Target sharpen P→2 and 1/3 all. Next investigate use power + upper-lower pinned dual away scales. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:33:20</summary>

````text
<current_time_reminder>It is 2026-12-13 02:33:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:33:25*

````text
exec
await eval(load("ep"))("cat checks/shape.md | head -40")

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
… [11995 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:33:25</summary>

````text
<current_time_reminder>It is 2026-12-13 02:33:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:33:36*

````text
exec
text(load("websearch"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(key,queries,opt={})=>{let r=await tools.web__run({search_query:queries.map(q=>({q})),response_length:'long',...opt});store(key,r);text(String(r).split("--------------------------------------------------------------------------------").map(x=>x.trim().split("\n")[0].slice(0,200)).slice(0,24).join("\n"))}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:33:36</summary>

````text
<current_time_reminder>It is 2026-12-13 02:33:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:33:41*

````text
exec
await eval(load("websearch"))("recentvar",["2026 first passage percolation universality curvature fluctuation exponent proof November Armstrong variance lattice","2026 KPZ directed landscape stationary horizon SH TASEP line ensemble characterization first passage variance unconditional scaling planar Lévy directed arxiv","2026 shape regularity first passage percolation uniformly positive curvature limit shape strict C2 planar"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:

Fluctuation bounds for rotationally invariant first-passage percolation (https://arxiv.org/abs/2610.42124)
The directed landscape in half-space (https://arxiv.org/abs/2604.10020)
Strict convexity and differentiability of the planar exponential first-passage limit shape (https://github.com/openai/math/tree/main/preprints/Strict-convexity-and-differentiability-of-the-planar-expo
Characterization of the directed landscape from the KPZ fixed point (https://arxiv.org/abs/2412.13032)
The Annals of Probability (https://www.imstat.org/publications/aop/aop_52_1/aop_52_1.pdf#page=4)
Strict convexity of planar first-passage shapes for absolutely continuous laws (https://hexagonmath.org/pdf/2612.00567v1#page=1)
Fluctuation bounds for rotationally invariant first-passage percolation (https://arxiv.cnoctave.top/abs/2610.42124)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=73)
First Passage Percolation (https://avilevy.org/fpp.pdf#page=17)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=33)
Fluctuation bounds for rotationally invariant first-passage percolation (https://arxiv.cnoctave.top/pdf/2610.42124#page=1)
GitHub - nitromannitol/FPP-Geodesics: First-passage percolation on Z^2: geodesics and limit-shape regularity, with Lean formalization · GitHub (https://github.com/nitromannitol/FPP-Geodesics)
UNIVERSALITY OF THE TIME CONSTANT FOR 2D CRITICAL FIRST-PASSAGE PERCOLATION (https://scholars.lib.ntu.edu.tw/entities/publication/8850f3f7-0cab-458d-a289-6606636ad9d1)
Rotationally invariant first passage percolation: Breaking the $n/\log n$ variance barrier | alphaXiv (https://www.alphaxiv.org/hi/abs/2604.01214)
Classification of the Limit Shape for 1+1-Dimensional FPP: Classification of the Limit Shape for 1+1-Dimensional FPPM. Haßler (https://www.researchgate.net/publication/408937091_Classification_of_the_
Scaling Limit of Multi-Type Invariant Measures via the Directed Landscape (https://academic.oup.com/imrn/article/2024/17/12382/7727191)
212 · Geodesics in planar first-passage percolation · Uruk (https://uruk.page/results/212/)
[2612.02354] Geodesics and the limit shape in planar first-passage percolation | aiXiv (https://aixiv.online/abs/2612.02354)
Scaling Limit of Multi-Type Invariant Measures via the Directed Landscape (https://academic.oup.com/imrn/article/2024/17/12382/7727191?searchresult=1)
Strict convexity and differentiability of the planar exponential first-passage limit shape | Plectis Atlas (https://wcook04.github.io/plectis-atlas/papers/Strict-convexity-and-differentiability-of-the
Strict Convexity of the Planar First-Passage Percolation… · Is it solved? (https://isitsolved.com/open/IIS-O-1485)
Strict convexity and differentiability of the planar exponential first-passage limit shape (https://octoinform.axiomatic.ai/openai/firstpassage/)
First passage percolation on random graphs - YouTube (http
… [174 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:33:43</summary>

````text
<current_time_reminder>It is 2026-12-13 02:33:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:33:59</summary>

**Testing persistence assumptions**

</details>

*Tool call — 2026-12-13 02:34:07*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`2026-12-13 02:33 Goal remove residual lattice shape hypotheses N^{1/3}. Given power exponent from power.tex. Collision criterion: Var≥c w forced by pinned averaging. Need upper Var≤ C n /√w at effective width w via sum conditional square probabilities that two geodesics with common past and independent futures visit same edge (or unit box) at branching. Aim near spatial profile: independent F (past), G,H future costs. Double optimization of F+G, F+H at common y. Single expected density 1/w. Need joint density w^{-3/2}. Compare to persistence of planar walks. 
Idea move one future vertically +1 independent fields, sharing past. Expected min of T(ω0,ω1) and T(ω0,ω2)+c at shared past, independent futures. Relative shear of future translations changes marginals only via target. Movement separating the future inputs at branching possible by label backward exploration common past; gain from common y, cost elsewhere? Want integrate in lag for squared difference cost increase controlled by derivative w-scale O(1), too large need 1/√w extra. 
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:34:07</summary>

````text
<current_time_reminder>It is 2026-12-13 02:34:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:34:15*

````text
exec
text(String(load("recentvar")).slice(0,600))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Fluctuation bounds for rotationally invariant first-passage percolation (https://arxiv.org/abs/2610.42124)
citeturn96academia12 [wordlim: 200] Published: last month; Title: Fluctuation bounds for rotationally invariant first-passage percolation
Authors: Scott Armstrong, Ahmed Bou-Rabee
Date: Fri Oct 30 17:54:21 2026 ... This implies that its variance is at most a constant times $n^{1-\varepsilon}$, the bound that Basu, Sidoravicius and Sly proved in the planar case. As in their work, our argument is an induction on the scale, but in place of their proof that the geodesic is chaotic, we use 
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:34:15</summary>

````text
<current_time_reminder>It is 2026-12-13 02:34:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:34:26*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:34:26 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:34:26</summary>

````text
<current_time_reminder>It is 2026-12-13 02:34:26 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:34:44</summary>

**Formulating cyclic maxima**

**Testing star-event bounds**

</details>

*Tool call — 2026-12-13 02:34:47*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Poset at common y: conditional p(F)=P(G(z)-G(y) ≥ −F(z)+F(y) all z). For difference version F,G,H iid, star event F≼G,F≼H. If law Gaussian, vector corr 1/2 hypercontractive gives power 4/3 (<3/2); orthant independent gives log_2 3 exponent. For Brownian cone p^1.5. Need sharpen via one-dimensional translation stationarity or cyclic shifts. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:34:47</summary>

````text
<current_time_reminder>It is 2026-12-13 02:34:47 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:35:00</summary>

**Exploring finite-contact identities**

</details>

*Tool call — 2026-12-13 02:35:00*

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

<details><summary>Context added by the Codex harness — 2026-12-13 02:35:00</summary>

````text
<current_time_reminder>It is 2026-12-13 02:35:00 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:35:15</summary>

**Exploring coupled comparison**

</details>

*Tool call — 2026-12-13 02:35:19*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Influence generator: for transverse stationary Busemann profile F(x), test M(x_i,c_i)=E min_i(F(x_i)+c_i) and move all left starts down by one via Dijkstra. Change ≍−E equal-tie (second c derivative) if common terminal. In Brownian case equality with fixed coefficient κ exactly heat semigroup. Need show local contact commission asymptotically same for remote electrodes via ergodicity or regeneration, yield scaling limit Brownian spatial increments + convergence rate. Then need cone exponents joint minima via synchronous step generator / stationarity.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:35:19</summary>

````text
<current_time_reminder>It is 2026-12-13 02:35:19 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:35:40</summary>

**Exploring covariance duality**

**Testing averaged endpoint bounds**

</details>

*Tool call — 2026-12-13 02:35:50*

````text
exec
await eval(load("websearch"))("sts",["statistical tilt symmetry lattice directed polymer effective diffusivity expectation thermal variance endpoint TI transversal fluctuation non Gaussian increments log concavity","strict convexity quenched free energy discrete directed polymer curvature variance endpoint strong convexity shape lattice FPP directed tilt variance"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

3
# Endpoint fluctuations for directed polymers (https://math.berkeley.edu/~victor/endpoint_notes.pdf#page=1)
# Appendix D: Tilt symmetry (https://arxiv.org/pdf/2104.08234#page=16)
FLUCTUATIONS OF THE KPZ EQUATION ON A LARGE TORUS 3 (https://math.umd.edu/~ygu7/papers/KPZtorus1.pdf#page=3)
Log-Gamma directed polymer with ﬁxed endpoints via the (https://citeseerx.ist.psu.edu/document?doi=e057652d991acf5bf553e01df5396b80cc1f24bf&repid=rep1&type=pdf#page=19)
Quasi-critical fluctuations for 2D directed polymers (https://fcaraven.github.io/download/papers/CCR-final.pdf#page=1)
The intermediate disorder regime for directed polymers in dimension 1+1 (https://authors.library.caltech.edu/records/t14km-wcv21)
Static fluctuations of a thick one-dimensional interface in the 1+1 directed polymer formulation (https://www.academia.edu/122146372/Static_fluctuations_of_a_thick_one_dimensional_interface_in_the_1_1
Directed polymer transfer matrices as a unified generator of distinct one-point fluctuation laws (https://journals.aps.org/pre/abstract/10.1103/cf3y-67f4)
Statistics of low energy excitations for the directed polymer in a 1+d random medium (d = 1, 2, 3) (https://www.researchgate.net/publication/280953922_Statistics_of_low_energy_excitations_for_the_dire
The critical 2d Stochastic Heat Flow (https://link.springer.com/article/10.1007/s00222-023-01184-7)
The intermediate disorder regime for directed polymers in dimension $1+1$ (https://arxiv.org/abs/1202.4398)
Directed Polymers and Interfaces in Disordered Media (https://www.mdpi.com/2073-4360/12/5/1066)
Directed polymers in random environments: Ecole d'Été de Probabilités de Saint-Flour XLVI, 2016 9783319504865, 9783319504872, 331950486X - DOKUMEN.PUB (https://dokumen.pub/directed-polymers-in-random-
Finite-temperature and finite-time scaling of the directed polymer free energy with respect to its geometrical fluctuations (https://www.academia.edu/161292700/Finite_temperature_and_finite_time_scali
Directed Polymers on Hierarchical Lattices with site disorder (https://www.academia.edu/59726656/Directed_Polymers_on_Hierarchical_Lattices_with_site_disorder)
The statistical mechanics of stretched polymers (https://www.academia.edu/170035948/The_statistical_mechanics_of_stretched_polymers)
Static fluctuations of a thick one-dimensional interface in the 1+1 directed polymer formulation: Numerical study (https://www.researchgate.net/publication/249317650_Static_fluctuations_of_a_thick_one
Static fluctuations of a thick 1D interface in the 1+1 Directed Polymer formulation: numerical study (https://arxiv.org/abs/1305.2364)
Directed Polymers and Interfaces in Disordered Media (https://pmc.ncbi.nlm.nih.gov/articles/PMC7284553/)
Anomalous Fluctuations of Directed Polymers in Random Media (https://arxiv.org/abs/cond-mat/9309016)
Log-Gamma directed polymer with fixed endpoints via the replica Bethe Ansatz (https://arxiv.org/abs/1406.5963)
Path integrals in polymer science (
… [64 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:35:51</summary>

````text
<current_time_reminder>It is 2026-12-13 02:35:51 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:36:06</summary>

**Deriving tilt-response bound**

</details>

*Tool call — 2026-12-13 02:36:08*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Directed recursion last row. F_n(p,i)=min_y T_n(i,y)-p(y-i). D_n=p+F_n(p,0)−F_n(p,1) nondecreasing E=p. f_{n+1}=f_n+E G(D_n) with G(a)=E min(W0,W1−a). derivative velocity via E G'(D_n) dD_n concentration (total mass dp). Need Lipschitz or higher Hölder in p. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:36:08</summary>

````text
<current_time_reminder>It is 2026-12-13 02:36:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:36:19*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:36:19 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:36:19</summary>

````text
<current_time_reminder>It is 2026-12-13 02:36:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:36:24*

````text
exec
await eval(load("ep"))("sed -n '3790,3885p' checks/references/geodesics.txt")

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
… [5148 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:36:24</summary>

````text
<current_time_reminder>It is 2026-12-13 02:36:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:36:41*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`At differentiability of g'−1 with very large but finite L, parabolic scaling Q=n^1/3 L^1/3, W=n^2/3 L^2/3. Slab collision at scale m via our overlap argument ∼(n/m)^−1/3 in z=Y/W_m. If microscopic passage influence collision C/W^{1/2}, then variance ≤n/√W=W/L impossible. Need prove uniform collision upper down to microscopic ratios. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:36:41</summary>

````text
<current_time_reminder>It is 2026-12-13 02:36:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:36:49*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:36:49 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:36:49</summary>

````text
<current_time_reminder>It is 2026-12-13 02:36:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:36:57*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:36:57 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:36:57</summary>

````text
<current_time_reminder>It is 2026-12-13 02:36:57 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:37:12</summary>

**Deriving the contact bound**

</details>

*Tool call — 2026-12-13 02:37:14*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Book representation F common page, G,H independent pages. Joint optimizer Y of F+G and F+H means three-profile contact. If could require additional pair G,H min at Y, Finner / Loomis-Whitney gives p^{3/2}. But G,H may both high versus sharp minimum F. Need random transformation by switching pages, P_min geometry or FKG. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:37:15</summary>

````text
<current_time_reminder>It is 2026-12-13 02:37:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:37:26*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:37:26 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:37:26</summary>

````text
<current_time_reminder>It is 2026-12-13 02:37:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:37:38*

````text
exec
await eval(load("ep"))("cat checks/lattice.md | head -20")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

23:37 plan: define contacts with BOTH strict preferred witnesses in ball of radius h each via routes of total cost ≤L (absolute level e.g. U+h). Apply predictable tilt to edges ahead of p strictly colored A by first infected endpoint, in narrow tube.
Old A near-optimal through p via either strict A witness, suffix follows old geodesic which may enter B so choose color adaptively! Need g H drop along some near contact route. If first endpoint B in suffix, drop B edges. Choose by pigeonhole. Since drops monotone ↓, old preferred colors retained for all edges of targeted color by induction. Any later strict opposite witness near level L' < U requires route using drops but prefix cannot do so, locate near p. Preserve old contact via both witnesses: if lower A, B witness survives and B cost route to p can follow same suffix after p, plus O(h) via connectors. Need control connector old cost O(h) w.h.p., include in statistic. New has changed U' arbitrary, to sum bound use L' = old U−1 = new U' + m, m integer variable, sum polynomial possible m on regular. No negative fluctuation trial needed; only power lower via improvability of paths and typical tube width. Need predictable transformation absolute continuity at entropy ≤C log h. Already m=inf atom? can use noninvertible Bernoulli thinning edges, but old geodesic cherry-picks smallest values, prove enough improvable along path via shape. Tube follow direction near t0, geometric control at ell≫h^C, requires local direction at p predictable, see below.

Proof strict A retained: any new B-route to old strict A vertex avoiding changed edges loses. If using a changed edge, must hit an old strict A endpoint along route. Earliest such hit either before using first change (so can replace prefix by earlier old A arrival) or just after traversing first change from B endpoint; old A endpoint had earlier/equal old D by construction, so cannot be reached strictly from B. Need handle equal old D and zero new weight when c generic; old distinct forces strict if B. Thus still loses. Can also use predictable rule based on earlier endpoint of either species and lower only if both endpoints guaranteed A or one strict earliest.

Use contacts E_p(h,c): strict A/B within graph distance ≤h from p (could also impose physical radius h, typical; intrinsic to topology), D(p)+V(p)≤U+h. Tilt V includes −ζ·x at terminal, D includes +ζ2 a initial times for normalized flat difference. Then d(p,q)≤|D(p)−D(q)|+C h for any two contacts by K3,3: choose intrinsic balls radius 2h, prefix-tail intersection would imply d(p,q)≤ΔD+Ch by triangle through x. Wrong ball hit same. No ellipticity needed. Good p: all shape controls for radii r≥R=h^B around p for ball radius C r, strip upper and free lower, length control, local upper at smaller radii around p, including when n≪r use free lower. Terminal boundary band depth R: D(p)≈U+ζ2 p_2+ζ1 n+O(R) on good p (lower V via vertical coercivity). Thus d(p
… [5214 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:37:38</summary>

````text
<current_time_reminder>It is 2026-12-13 02:37:38 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:37:52</summary>

**Testing cone-limit scaling**

</details>

*Tool call — 2026-12-13 02:37:52*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:37:52 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:37:52</summary>

````text
<current_time_reminder>It is 2026-12-13 02:37:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:38:05*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:38:05 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:38:05</summary>

````text
<current_time_reminder>It is 2026-12-13 02:38:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:38:13*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:38:13 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:38:13</summary>

````text
<current_time_reminder>It is 2026-12-13 02:38:13 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:38:24</summary>

**Characterizing effective beta**

</details>

*Tool call — 2026-12-13 02:38:28*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Alternative via flux susceptibility: want t(q)= (g')^{-1}(q) Lipschitz, equivalently mean current of stationary tilt gradient C1,1. If Busemann spatial Markov states had summable higher cumulants and canonical equivalence, express derivatives via spatial integral covariances. Directed recursion D_n(p) monotone mean p, E[G(D_n)] derivative related by tilt. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:38:28</summary>

````text
<current_time_reminder>It is 2026-12-13 02:38:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:38:40*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Idea transverse shift cross-covariance: for F,G,H independent, X_s=min_y F(y+s)+G(y), Z_s=min_y F(y+s)+H(y). If G,H stationary translation, E[(X_s−X0)(Z_s−Z0)]=0 by conditional means (s integer), also at lag shifts. Microscopic positive covariance when optimizers coincide balanced by other merge locations or drifts. Can choose stochastic local cuts/transpositions to eliminate long-range correlations with common F. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:38:40</summary>

````text
<current_time_reminder>It is 2026-12-13 02:38:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:38:44*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:38:44 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:38:44</summary>

````text
<current_time_reminder>It is 2026-12-13 02:38:44 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:38:50 UTC

The first review of the power-bound draft found no gap, though it still depends on the earlier drafts. For \(1/3\), the remaining issue is quantitative. I need either a quadratic lower bound on the shape or a way to control how often two routes with independent futures choose the same crossing. I’m pursuing both.

<details><summary>Reasoning summary — 2026-12-13 02:39:00</summary>

**Defining weights P_i(f)**

</details>

*Tool call — 2026-12-13 02:39:00*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 02:39:00 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:39:00</summary>

````text
<current_time_reminder>It is 2026-12-13 02:39:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:39:11*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Alternative via possible nonparabolic directed limits: if f(v)=|v|^p, p>2, then fast directions have vanishing random amplitude ~|v|^{(2−p)/3}, kinetic superquadratic. Would this force zero noise for all velocities via composition or weighted temporal covariance? Need rule out limits with parabolic at all slopes but amplitude diverging toward center. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:39:12</summary>

````text
<current_time_reminder>It is 2026-12-13 02:39:12 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:39:28</summary>

**Comparing Busemann increments**

</details>

*Tool call — 2026-12-13 02:39:32*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Very important: if scaling limit has stationary Busemann profiles b^p(y)=b(y)+p y in distribution independent of p (e.g. Brownian), h(p)=E min_y D(0,0;1,y)−b(y)−p y exactly. Brownian change of drift via Cameron-Martin on fixed interval yields C^∞ effective flux h, ruling out superquadratic kinetic. For finite n use quantitative convergence or recursive regularity. Need characterize a family of stationary profiles via scale-local properties, invariant up to all linear tilts by Galilean invariance or ergodicity.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:39:32</summary>

````text
<current_time_reminder>It is 2026-12-13 02:39:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:39:40*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:39:40 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:39:40</summary>

````text
<current_time_reminder>It is 2026-12-13 02:39:40 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:39:52</summary>

**Exploring mean-convexity bootstrap**

</details>

*Tool call — 2026-12-13 02:39:53*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:39:53 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:39:53</summary>

````text
<current_time_reminder>It is 2026-12-13 02:39:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:40:06*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Particle idea: in directed recurrence velocity is expectation of local step seen from tagged infinitesimal discrepancy of tilt. Need couple Palm environments at p,p+δ in local Wasserstein O(δ). If Palm law is weighted local function of forward and backward stationary profiles (independent), plausible. For TASEP invariant product gives explicit tagged measures, here use crossing point of two independent stationary currents or mass transport. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:40:06</summary>

````text
<current_time_reminder>It is 2026-12-13 02:40:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:40:21*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:40:21 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:40:21</summary>

````text
<current_time_reminder>It is 2026-12-13 02:40:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:40:30*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Three arms route: for Busemann F^p,F^q,F^r, fixed small adjacent starts, E[A_left B_right] counts integrated lags α,β forcing three disjoint strict arms with prescribed starts. Middle path separates independent sectors conditionally on geodesicity. Need extra repulsion compared to two independent two-arm probabilities O(Δ²); aim third pair via gluing across middle path, or Brownian Gibbs reweighting. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:40:30</summary>

````text
<current_time_reminder>It is 2026-12-13 02:40:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:40:42*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`PROMISING: H(r,s)=E A([0,r]) B([r,r+s]) 5/2 exponent target vs scaling. Need gain PDE by Dijkstra at variable gaps. Translation invariant cross-cov reduces to one function H(r) via subtraction. Need compare collision with scaling derivative via lag integration and exchangeability.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:40:42</summary>

````text
<current_time_reminder>It is 2026-12-13 02:40:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:40:51*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:40:51 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:40:51</summary>

````text
<current_time_reminder>It is 2026-12-13 02:40:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:41:06*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Two terminal tilts p,q. U(c,d)=min(T00,T10+c,T01+d,T11+c+d) with Monge, defect M=T01+T10−T00−T11≥0=∫A over [i,j], E M=δr. Mixed min interpolation threshold in d of length M over which winners different terminal at tie c. Integrate outward shift over c,d, subtract boundary regions, produce derivative E M³ ~ E M ⇒ E M³ ≤C δ r², E M²~δ r^{3/2}. For 3 terminal tilts p,q,r, 3 starts, integrate c,d's get coefficient involving E AB. Want evolution relation showing third Vandermonde. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:41:06</summary>

````text
<current_time_reminder>It is 2026-12-13 02:41:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:41:17*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:41:17 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:41:17</summary>

````text
<current_time_reminder>It is 2026-12-13 02:41:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:41:28*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Near-term: extend lower beyond Peano via pinned result. At t0 two-sided quadratic but no Peano, H0 bound from above at all slopes, kernel tight uses deterministic comparability even shape varies. If centered point deterministic in any subsequence, rigidity via halving quadratic upper→ idle zero; spatial resampling → D deterministic; pinned lower via H0^2≥w applied to small inner w=εW, shape cost ε²Q, witnesses endpoints deterministic via convergence, contradiction. Can likely extend uniform shape-dependent matching at every direction if R(s) has regular growth/dual doubling and shape tangents locally smooth nonvertical; otherwise classify degenerate limit shapes. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:41:28</summary>

````text
<current_time_reminder>It is 2026-12-13 02:41:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:41:42</summary>

**Checking local inverse doubling**

</details>

*Tool call — 2026-12-13 02:41:45*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`NEXT sharp-side improvement: R(s,t) stall R(n)≈R(m) for n≫m ⇒ shape nearly corner in normalized limit. Confined paths width W=R² at all relative lengths, lower fluctuation/replacement in many independent thin slabs forces √# accumulative cost. Need cheap interval events at m-scale with profile width W, probability, via pinned lower. Gives B≈R, genuine C1,1/2 and uniform two-sided matching via rigidity. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:41:46</summary>

````text
<current_time_reminder>It is 2026-12-13 02:41:46 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:41:59</summary>

**Deriving plateau contradiction**

</details>

*Tool call — 2026-12-13 02:42:04*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Sharp-side argument solved approach: suppose R(n)≪Bρ(n) for ρ tiny, choose m maximizing; B(m)=R(m)=Q, W=Q². B(km)=k^ρ Q along interval k≪→∞, W(k)≤k^{2ρ}W. Unit-scale profiles f normalized symmetric, f∈[−|v|,|v|] for |v|≤1, f≥|v| outside. Possible corner. Need existence of cheap event T_m−ℓ<−cQ (ℓ true support) in bounded transverse windows t. Use pinning lower, pressure/fkg or rigidity. Then aggregate many intervals using covariance localized low-cost events ⇒ T_{km} var≥k^{1−Cρ} Q² impossible. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:42:04</summary>

````text
<current_time_reminder>It is 2026-12-13 02:42:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:42:18*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Cheap event needed for central return, not just at some v; possible if not, all loops nonnegative by FKG, choose random lag central potential linear drift; FKG+independence and limiting flat velocities imply zero paths. Analyze deterministic "no negative loop" normalized using pinned forced roughness and speed constraints.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:42:18</summary>

````text
<current_time_reminder>It is 2026-12-13 02:42:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:42:35*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Cheap via limit: assume no negative point-return costs at all times. Then supporting p gives all costs ≥0. Long central means o(k) force crossing costs zero somewhere a.s. on every unit slab via BK+entropy of coarse skeleton (time subdivision, spatial coarse L; FKG positive region vs path can avoid). Need show deterministic horizontal zero. More direct: if D_1(0,0)>δ with positive prob, use positive-probability high central corridor with blocking for costs on small spatial cell; coercion and FKG imply high cost all exits from any entry in small interval if all displaced costs positive possible. Cheap path must move or avoid, long sublinear impossible if arbitrary zero-directed cone? If idle zero, spatial superadditivity/monotonicity suffices for E sup_{|y|≤ε} D_1≤Cε, contradict pinning at εW via small lag. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:42:35</summary>

````text
<current_time_reminder>It is 2026-12-13 02:42:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:42:44*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:42:44 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:42:44</summary>

````text
<current_time_reminder>It is 2026-12-13 02:42:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:42:56*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Zero-percolation issue: no negative loops ⇒ D≥0 after supporting linear form. Long sublinear costs force some zero crossings between bounded cells with positive probability via BK counting at unit. Need exclude atom at zero for any cell-to-cell minimum (not just point), e.g. via outward shift localized at low absolute values; split optimal route into 2,3 independent layers, or min-of-cost atom propagation.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:42:56</summary>

````text
<current_time_reminder>It is 2026-12-13 02:42:56 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:43:10</summary>

**Testing high-base strips**

</details>

*Tool call — 2026-12-13 02:43:10*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:43:10 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:43:10</summary>

````text
<current_time_reminder>It is 2026-12-13 02:43:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:43:23</summary>

**Testing endpoint monotonicity**

</details>

*Tool call — 2026-12-13 02:43:28*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`VERY PROMISING: Use outward separation localized to ties at absolute zero via nondecreasing concave truncation of minimum just above 0. If two optimal zero routes from separated sources to a common terminal (or intersection), shifts of one group by m cause strict gain, sum until terminal cutoff difference. Thus a.s. no merging branches among zero set, even in compact interval from continuous profiles. Stationarity + long path forcing positive density of zero crossings means bi-infinite zero paths; uniqueness implies disjoint noncoalescing, contradiction via finite energy high-block obstacles + FKG or BK. Need exact proof of no merging and existence via percolation counting. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:43:29</summary>

````text
<current_time_reminder>It is 2026-12-13 02:43:29 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:43:45</summary>

**Testing Busemann pressure equality**

</details>

*Tool call — 2026-12-13 02:43:48*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Stationary Busemann trick: D≥0 ⇒ min_{i,j} D(i,j)+G(j)+λ|i| ≥ min_j G(j)+λ|j|−O(λ) where G stationary profile in future independent of D, equal expectations by temporal stationarity. Hence a prescribed min of G in wide valley must see a zero-cost path ending at that vertex in independent D, by letting λ→0. If unique near-minimizer uniformly bounded spread, FKG forces horizontal zero. Can avoid uniqueness requirement by independent shifted tests or pin. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:43:48</summary>

````text
<current_time_reminder>It is 2026-12-13 02:43:48 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:44:02</summary>

**Deriving spatial-minimum bound**

</details>

*Tool call — 2026-12-13 02:44:08*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Near-minimizer uniqueness via pressure for stationary Busemann G on interval length L. Compete starts left and right of cut i with lag c. Common terminal single pin at distance n≫all. Outward gain for any separated sets ⇒ moving left outward m decreases expected min when |Δ|=|min_left−min_right| small. Cost bounded by enlargement [1,L+m] (insert m-gap). Average over i and L gives cdf near zero anti-concentration Δ and spread of near-minimizers. Need outward gain arbitrary large lag K=δQ? integration in c uses switch c=Δ+1..2, expected gain fixed integrated; cost per lag O(m/√L), accumulated δQ gives δ/√(L/W). Thus prob far split near-minimizers small. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:44:08</summary>

````text
<current_time_reminder>It is 2026-12-13 02:44:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:44:23*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Near-minimizer scaling: length L in normalized W, λ=1/√L. Need tight set of O(1) spatial site neighborhoods with G within O(λ) at min. E diameter ≤C λ√L=O(1) via summing over cuts. Need outward expense *relative to* P(|Δ|≤K) integrated |c|≤K=O(λQ): localized J count with lag weight φ((Δ−center)/K) or truncate [−K,K], transfer all comparisons with enlarged band o(K) by fixed microscopic modifications as n large. Gives uniform fixed m cutoff for arbitrary L via absorption.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:44:23</summary>

````text
<current_time_reminder>It is 2026-12-13 02:44:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:44:39*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Obstacle need control near-min at fixed δ>0 as L→∞, not only λ=1/√L, since D may be high δ in fixed neighborhood with prob p independent of G; require P_G(all competitors outside cost ≥δ)>c. Diameter bound E≤δ√L diverges (Brownian true via rare distant duplicate). Need local refinement via covering scales or weighted comparison for individual interior subwindows.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:44:39</summary>

````text
<current_time_reminder>It is 2026-12-13 02:44:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:44:47*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:44:47 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:44:47</summary>

````text
<current_time_reminder>It is 2026-12-13 02:44:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:44:59*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Idea local split: partition interval into blocks of length r. For each block compete subfamilies with relative lag c while external starts have unperturbed offers. Outward movement of selected competitors giving gain only when both near minimum. Sum cost should scale as probability selected block active times local drift ~1/√r, not global L derivative ~1/√L each cut. Use smooth lag profile varying inside block so moving subfamilies collapses boundary terms except acceleration within local region. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:44:59</summary>

````text
<current_time_reminder>It is 2026-12-13 02:44:59 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:45:10</summary>

**Choosing compact lag perturbation**

</details>

*Tool call — 2026-12-13 02:45:16*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`BREAKTHROUGH local: partition [0,L] into dyadic blocks size r, split each into A,B halves. Compete with offers 0(A), c(B), d(both exterior C,D) where d uniform boost interior by √r, c∈[−δ,δ]. Move B outward m away from A, leave C,D unchanged. Inward conflict expense only at B,D boundary lag d, integrated cost O(1) × probability block globally within C√r of min via localized J. Outward strict A,B gain integrates c costs ~P(A,B within δ of global) independent of d (if d≫δ). Thus P_both(δ)≤C δ/√r P(block within C√r). Can bound number of near minima by recursion even with constants: choose common boost ε√r tuned, δ≪ε√r. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:45:16</summary>

````text
<current_time_reminder>It is 2026-12-13 02:45:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:45:23*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:45:23 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:45:23</summary>

````text
<current_time_reminder>It is 2026-12-13 02:45:23 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:45:36</summary>

**Analyzing Dijkstra B motion**

</details>

*Tool call — 2026-12-13 02:45:38*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Cost at spatial boundary when moving interior with discount H: taper over r gives error m H/r P(block within H). Total estimate P(double δ)≤C δ(1/H+H/r) P(block within H); optimize H=√r. Crude N(r/2,h)-N(r,h)≤C h/√r N(r,√r). Need control N(r,√r) uniform. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:45:38</summary>

````text
<current_time_reminder>It is 2026-12-13 02:45:38 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:45:53</summary>

**Analyzing localized recursion**

</details>

*Tool call — 2026-12-13 02:45:53*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:45:53 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:45:53</summary>

````text
<current_time_reminder>It is 2026-12-13 02:45:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:46:10*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Idea derivative of F_I(h)=P(min_I≤global+h). Want P(tie ext at h) ≤C/√r P(enlarged block within h) with support no larger threshold. Move two interior halves inward (toward midpoint) to separate from both exteriors. Inward collision expense only when two interior halves tie. Average over central cut lag at scale H∼√r with *nonnegative penalty inside block*, keeping whole active set within h. Use wedge penalty raising middle by O(H) without changing endpoint region of interest. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:46:10</summary>

````text
<current_time_reminder>It is 2026-12-13 02:46:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:46:22</summary>

**Estimating block near-tie probabilities**

</details>

*Tool call — 2026-12-13 02:46:30*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`SOLVED N derivative: For each r-block I, cases outside far winner on left. Old competition L all starts strictly left, B=I plus right cushion length r smoothly raised by h+√r, D=all right starts *including right cushion* with independent discount? L cost 0, B starts −c where 0≤c≤h≪√r, D cost +d, d∈[0,√r]. Old on global event min_I−min_L∈[0,h], when c near that difference, B competitor via I active unless right cushion even better (then charge extended I). B movement right m outward L; D inward collision integrated d O(1) × probability B within h of global? If D truly global far could cost +d hide nearby lower, so erasure support only within h+√r. Need keep global eligible via duplicate *unshifted L/R starts* or d negative? 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:46:30</summary>

````text
<current_time_reminder>It is 2026-12-13 02:46:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:46:42*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:46:42 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:46:42</summary>

````text
<current_time_reminder>It is 2026-12-13 02:46:42 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:47:00</summary>

**Choosing the coupling orientation**

</details>

*Tool call — 2026-12-13 02:47:03*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Three group cost inward if B,D tie when L may be much worse. Need weight excluding D far below B. Consider f(L,B,D)=min(L,B−c,D) with lag d perturbing D positive, subtract expected comparison when L absent to cancel B,D cost *pathwise* outside L active. Need coupling preserving value without L simultaneously. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:47:03</summary>

````text
<current_time_reminder>It is 2026-12-13 02:47:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:47:10*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:47:10 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:47:10</summary>

````text
<current_time_reminder>It is 2026-12-13 02:47:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:47:21</summary>

**Tracking near-min pairs**

</details>

*Tool call — 2026-12-13 02:47:27*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`VERY PROMISING CLOSEST-PAIR COARSE: look only event of existence h-close separated r, take L largest scale where span of h(s)=a s^θ-close exceeds s. Then all near minima outside C L-block worse than h(CL)>h(L), so averaging common positive interior penalty d∈[0,h(CL)−h(L)] retains switch gain. Cost summed over parent blocks may involve N(L,h(L)) terms, but *positive* d cost implies winning interior relative global within h(L)-d if exterior unraised, for d≥h(L)+ε winner is global in that block! Thus sum over tiles ≤constant. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:47:27</summary>

````text
<current_time_reminder>It is 2026-12-13 02:47:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:47:34*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:47:34 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:47:34</summary>

````text
<current_time_reminder>It is 2026-12-13 02:47:34 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:47:46</summary>

**Refining multiscale probability bounds**

</details>

*Tool call — 2026-12-13 02:47:49*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Current recurrence P_s(h)=Pr(span of h-minima≥s) ≤ C h/H + P_{Cs}(H) via outer competitor, movement per parent, constants may depend on C. To close want h grow rapidly without paying C. Maybe derive differential Gronwall in log h where h-dependent term *multiplied by P_{Cs}(H)−P_{Cs}(h)*, not absolute, via d integration giving exterior gap density relative to competitors. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:47:49</summary>

````text
<current_time_reminder>It is 2026-12-13 02:47:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:48:05*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`IMPROVED recurrence: P_s(h) ≤ (1+C0 h/H) P_{M s}(H) + C1 h H/s. On event separation h-distance≥s but no H competitors at distance ≥M s, choose enclosing block width ≳Ms, sum over O(M) cuts, integrate d raising all interior by H (or [H/4,H/2]) plus lag |c|≤h. Gain O(H) on event. Inward cost only at d where exterior within H, hence sum O(h P_{M s}(H)). Taper movement O(hH²/s) before dividing H. Need C0 independent of M or sublinear for telescoping h grows factor K each step and 1+C0/K < M/K². C0∝M from #cuts. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:48:05</summary>

````text
<current_time_reminder>It is 2026-12-13 02:48:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:48:15*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:48:15 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:48:15</summary>

````text
<current_time_reminder>It is 2026-12-13 02:48:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:48:32*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Functional Hessian: P(b)=E min G(x)+b(x), measure ∇P winning x. H(x,y) nonnegative off diagonal. Cut motion ⇒ crossing intensity A(z)=∫_{x<z<y} H. Derived identity c A(z)≤shear derivative = E[1_{x>z} b'(x)] + boundary ≤C A(z). Need bound response of P for local perturbation (x in interval). Stationarity gives ∫ H(x,y)(b'(x)−b'(y))=∂_x win density. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:48:32</summary>

````text
<current_time_reminder>It is 2026-12-13 02:48:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:48:40*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:48:40 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:48:40</summary>

````text
<current_time_reminder>It is 2026-12-13 02:48:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:48:50*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:48:50 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:48:50</summary>

````text
<current_time_reminder>It is 2026-12-13 02:48:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:49:04*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Alternative direct finite W argument: stationary pressure under penalty λ, need only show no-zero loops via low cost selection. Maybe use smooth localized tilt derivative to ensure near-min inlet from simple tilt shift without far competitor estimates.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:49:04</summary>

````text
<current_time_reminder>It is 2026-12-13 02:49:04 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:49:16</summary>

**Exploring compact ring confinement**

</details>

*Tool call — 2026-12-13 02:49:16*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:49:16 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:49:16</summary>

````text
<current_time_reminder>It is 2026-12-13 02:49:16 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:49:29</summary>

**Checking admissible tilts**

</details>

*Tool call — 2026-12-13 02:49:30*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:49:30 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:49:30</summary>

````text
<current_time_reminder>It is 2026-12-13 02:49:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:49:43*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Near-min recursive bound challenge constants. Candidate differential inequality P_s(h)-P_Ms(h)≤C h ∫_h^{√s} u^{−1} dP_Ms(u)+C h/√s. Under ansatz (h/√s)^β both sides ~β times constants, log M vs C M. Need squared small lag or no boundary cost. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:49:43</summary>

````text
<current_time_reminder>It is 2026-12-13 02:49:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:49:54*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:49:54 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:49:54</summary>

````text
<current_time_reminder>It is 2026-12-13 02:49:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:50:00*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:50:00 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:50:00</summary>

````text
<current_time_reminder>It is 2026-12-13 02:50:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:50:14*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`NEW ZERO PATH PLAN: show no branching/merging of exact zero paths in scaling limit via outward pressure localized at low absolute values. Then for each time slab zero relation S⊂R×R is graph of increasing bijection between closed sets; no crossing except common curve. Independent time blocks. If any fixed x has chance <1 of outgoing zero, survival from interval decays exponentially by ordered sequences & mass transport: by stationarity expected total range in future after surviving from interval ≤len(I), can cover by grid and use contraction, monotone map jumps can avoid via random translation. Need dimension or mass loss. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:50:14</summary>

````text
<current_time_reminder>It is 2026-12-13 02:50:14 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:50:26</summary>

**Checking FKG event positivity**

</details>

*Tool call — 2026-12-13 02:50:31*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`BREAKTHROUGH via FKG. If no merging for any crossing zero paths, supporting possible zero displacements v1≠v2 from ANY random vertex (inf over small rectangle zero positive prob) would give crossing zero paths by FKG after translating one to force ordered starts and oppositely ordered ends. Thus all actual zero pairs have EXACT deterministic displacement v. If probability of zero at a fixed x <1, chaining long central paths of sublinear total cost impossible: over k independent slabs, near-zero pairs travel near deterministic v, entropy per step of approximate spatial grid can be made arbitrarily small, need cost positive somewhere using high probability for fixed cell. If all x have zero, idle argument and pinned roughness contradiction. Need prove no merging via localized pressure! 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:50:31</summary>

````text
<current_time_reminder>It is 2026-12-13 02:50:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:50:42</summary>

**Comparing shifted interval costs**

</details>

*Tool call — 2026-12-13 02:50:42*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:50:42 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:50:42</summary>

````text
<current_time_reminder>It is 2026-12-13 02:50:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:50:57*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Localized gain: if for separated I,J, common terminal Y (any compact interval via penalties of slope fixed), zero minima events A,B in scaling limit, genuine prelimit optimizers must meet with prob 0 on A∩B, since lag width δQ, integrate comparison in positions cost O(δ) via telescope (no need low absolute truncation). FKG ≥ pA pB, BK disjoint witnesses ≤ product ⇒ exact independence A,B. Then events of ∃ zero with start in I define independently scattered random closed set (Poisson or dense). Refine by marks for terminal subintervals using FKG saturation. Ordered nonbranching limits by forcing crossing of *unique* starts with singleton terminal marks from independent Poisson scatter. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:50:57</summary>

````text
<current_time_reminder>It is 2026-12-13 02:50:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:51:15*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`SOLVED! independence of zero starting events for *any separated windows* (common terminal compact) implies projected start zero set is Poisson-like locally finite or contains deterministic points. Reversal same for terminal projection. If no deterministic point (FKG compactness), independent adjacent time slabs have disjoint such sets a.s., so no joint zero realization on length 2. Means o(k) and BK force some zero crossings on length2. Thus ∃ deterministic zero pair; then idle at slope v, even one-sided, spatial superadditivity to get sup small movements at time1, contradict pinned lower! Need rigorous compact extended metric via epi-convergence and pinning. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:51:15</summary>

````text
<current_time_reminder>It is 2026-12-13 02:51:15 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:51:30</summary>

**Refining start penalties**

</details>

*Tool call — 2026-12-13 02:51:40*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Simplification! Soft start intervals I<J with cost p i +K Q dist(i/W,I), second J analog, common terminal Y compact with −p y+KQ dist. Physical Lipschitz K/Q. Shift m outward A by Dijkstra. Test same original offers after shift, cost ≤O(m/Q) per lag! Integrated c∈[−δQ,δQ] O(mδ), new expectation unchanged exact. Thus event both normalized minimizing costs near zero, endpoints separated via penalties and intersect ⇒ prob ≤C mδ+exp(−cm^a), take δ→0 then m→∞. Common starts admissible for corridors (strict monotone smooth perturb or tie thresholds). No averaging. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:51:40</summary>

````text
<current_time_reminder>It is 2026-12-13 02:51:40 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:52:00</summary>

**Constructing strip-cost epigraphs**

</details>

*Tool call — 2026-12-13 02:52:00*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:52:00 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:52:00</summary>

````text
<current_time_reminder>It is 2026-12-13 02:52:00 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:52:14</summary>

**Using fixed-k compactness**

</details>

*Tool call — 2026-12-13 02:52:21*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Tech epi: kernels A^n for fixed rational h>0 duration m, t secant p, costs normalized Q=R(m), W=Q², f(±1)=1, f≥|y|−2. B(km)≤C k^ρ Q up to ratios k→∞. Local compact lower by connector extension; tight epigraph values; FKG. If no negative central point returns with pos prob, convex hull separation via concatenating possible epi points with approximate shots and short connectors gives ∃|γ|≤1 deterministic D_h≥γ(y−x) for every h. Need zero crossings existence: use per-unit exponential far tail D≥c|y|−C−Z where exp(Z) integrable via BK first-exit subdivision over cells size R large, extensions with exponential-in-cells summability. Thus near-optimal long central least one exact zero crossing on 2 units via partition into independent slabs. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:52:21</summary>

````text
<current_time_reminder>It is 2026-12-13 02:52:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:52:38*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`SOLVED tail via sparse union: for independent time slabs, cell variable Z_i(x)≥0 stretched exp uniformly controls D≥.5 |y−x|−Z_i(x), via summing over all y. Along sequence length k total variation M, #possible subsets l points in it ≤[C(k+M)/l]^{C l} by composition count. Thus ∑ Z_i≤C_ε k+εM uniformly w.h.p., using dyadic levels, arbitrary spatial dependence. Cheap k loops have M≤Ck, total variation. Therefore if no two-unit zero event in bounded slabs, small D−γ v impossible most pieces by union over (C')^k sequences. Need handle strip cut independence via disjoint trimming to strip distances error o(Q) globally power. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:52:38</summary>

````text
<current_time_reminder>It is 2026-12-13 02:52:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:52:48*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:52:48 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:52:48</summary>

````text
<current_time_reminder>It is 2026-12-13 02:52:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:53:02*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Idle issue: deterministic zero epi pair v_h for every rational h via FKG, no negative D≥γ(y−x). Need infer point return cost small or deterministic enough for pinned contradiction. If |v_h|/h→∞ and γ=±1 possible shape cusp f(v)=±v all fast directions. Can concatenate arbitrary shifts at zero using small gaps; monotonicity of movement with zero fast speed and superadditive comparison. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:53:02</summary>

````text
<current_time_reminder>It is 2026-12-13 02:53:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:53:16</summary>

**Checking Monge superadditivity**

</details>

*Tool call — 2026-12-13 02:53:20*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`SOLVED! Monge with deterministic zero diagonal implies spatial superadditivity at SAME duration: D(x,z)+D(y,y)≥D(x,y)+D(y,z) for x<y<z. Shift each terminal by v deterministic zero, then E sup D(0,v−δ)≤C δ via partition toward displacement 0 (cost O(1)), or toward ±1/2 if v=0. Need handle epi endpoints near v via small time caps + uniform diagonal cost o(1) probability. Can alternatively use smoothed kernels via endpoint penalties M dist (fixed M→∞) to get exactly 0 diagonal cost and distance monotonicity on all x. Then pressure comparison at starts/cells interior using soft pinned endpoints with slopes M/Q. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:53:20</summary>

````text
<current_time_reminder>It is 2026-12-13 02:53:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:53:32*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:53:32 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:53:32</summary>

````text
<current_time_reminder>It is 2026-12-13 02:53:32 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:53:46</summary>

**Preparing length-L cell bounds**

</details>

*Tool call — 2026-12-13 02:53:55*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Negative event → variance growth: choose fixed large L, slab length Lm, Q_L=L^ρQ, w_L inverse d via Lm d(w_L/(Lm))=Q_L satisfies L^ρ W≤w_L≤L^{2ρ}W. p_L secant. Same estimates scaled give cost of any unit step ≥.5|Δy|−Z_i(x), Z uniform stretched exp, time independent via strip. Long path K slabs has ≥K/2 steps with |Δy|≤C and cost ≥−C in Q_L units via sparse lemma. Negative central event length h m replicated cL times, cost −c L Q, gives independent local decreasing cheap strip event with all attachments for each entrance cell length w_L to range C w_L by short caps of size O(L^{2ρ})m ≪L m, supply via connectors in t±1. Need compare covariance via monotone conditioning cell success, input ext independence and new field ≤old; requires strict gain on old typical path visiting cell. Test sum over K^{1+2ρ} cells from width ≤(KL)^{2ρ}W, bounded overlap, norm SD≤C_L K^{.5+ρ}. gives var≥c_L K^{1−2ρ}Q². 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:53:55</summary>

````text
<current_time_reminder>It is 2026-12-13 02:53:55 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 02:53:59 UTC

I found another way to use the separation estimate. It may show that the fluctuation scale is given directly by the shape at the length in question, without taking a maximum over shorter lengths. That would also sharpen the shape regularity to the endpoint \(C^{1,1/2}\). I’m checking the argument that rules out long stretches where the scale barely grows.

*Tool call — 2026-12-13 02:53:59*

````text
exec
await eval(load("otscheck"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"40e844","wall_time_seconds":1.001313606,"session_id":96760,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:54:00</summary>

````text
<current_time_reminder>It is 2026-12-13 02:54:00 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:54:00</summary>

````text
<command_sessions>running 96760</command_sessions>
````

</details>

*Tool call — 2026-12-13 02:54:03*

````text
exec
text(await tools.write_stdin({session_id:96760,chars:"",yield_time_ms:1000}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.8 seconds
Output:

{"chunk_id":"54ce05","wall_time_seconds":0.770105996,"exit_code":0,"original_token_count":352,"output":"Calendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nGot 1 attestation(s) from https://bob.btc.calendar.opentimestamps.org\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nGot 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nSuccess! Timestamp complete\nGot 2 attestation(s) from cache\nSuccess! Timestamp complete\nGot 2 attestation(s) from cache\nSuccess! Timestamp complete\nGot 2 attestation(s) from cache\n{\n \"checked_at_utc\": \"2026-12-13T02:54:03+00:00\",\n \"manifest_sha256\": \"a978e943c3edc713b28570140be8c22b77ae2cdbbcfd0f330600c6d4f9da9a5e\",\n \"file_count\": 49,\n \"bitcoin_proof_count\": 49,\n \"pending_attestations\": {\n  \"https://btc.calendar.catallaxy.com\": 49,\n  \"https://bob.btc.calendar.opentimestamps.org\": 49,\n  \"https://finney.calendar.eternitywall.com\": 49,\n  \"https://alice.btc.calendar.opentimestamps.org\": 49\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 979912,\n  \"https://mempool.space/api\": 979912\n }\n}\n979907 2026-12-13T02:28:59+00:00 000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f\n979904 2026-12-13T02:19:23+00:00 000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:54:04</summary>

````text
<current_time_reminder>It is 2026-12-13 02:54:04 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:54:04</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 02:54:07*

````text
exec
store("otspower","timestamps/20261213T023235Z-power-v1")
await eval(load("otscheck"))(load("otspower"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"1e0fcd","wall_time_seconds":1.000334973,"session_id":84372,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:54:08</summary>

````text
<current_time_reminder>It is 2026-12-13 02:54:08 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:54:08</summary>

````text
<command_sessions>running 84372</command_sessions>
````

</details>

*Tool call — 2026-12-13 02:54:12*

````text
exec
text(await tools.write_stdin({session_id:84372,chars:"",yield_time_ms:1000}))
await eval(load("ep"))("du -sh timestamps/*; python3 - <<'PY'\nimport json,collections,pathlib\nfor f in pathlib.Path('timestamps').glob('*/verified.json'):\n v=json.loads(f.read_text());print(f,collections.Counter(tuple(p['block_heights']) for p in v['proofs']))\nPY")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

{"chunk_id":"145987","wall_time_seconds":0.000008636,"exit_code":0,"original_token_count":249,"output":"Calendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 8c276b57b665d5f25e1a53d35ff8edaa06edad29ba809dd304ad7a51ed58e7d8; waiting for 6 confirmations\nCalendar https://alice.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T02:54:08+00:00\",\n \"manifest_sha256\": \"573ae4cac70c72fa76ad3c7d0d30019c01d645115c3deb2694cf2d6ddab7e82f\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
12M	timestamps/20261213T021053Z-current
500K	timestamps/20261213T023235Z-power-v1
timestamps/20261213T021053Z-current/verified.json Counter({(979904, 979907): 49})

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:54:12</summary>

````text
<current_time_reminder>It is 2026-12-13 02:54:12 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:54:12</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 02:54:24*

````text
exec
store("otszip",`async(d=load("otsbase"))=>await eval(load("ep"))(\`python3 - <<'PY'
import os, json, zipfile, pathlib, hashlib
p=pathlib.Path('\${d}')
v=json.loads((p/'verified.json').read_text())
assert v['file_count']==v['bitcoin_proof_count']>0
q=p.with_suffix('.zip')
with zipfile.ZipFile(q,'w',zipfile.ZIP_DEFLATED, compresslevel=2) as z:
 for src in sorted(p.rglob('*')):
  if src.is_file() and src.suffix!='.bak' and 'backup' not in src.parts:
   z.write(src,arcname=src.relative_to(p.parent))
with zipfile.ZipFile(q) as z:
 assert z.testzip()==None
 for v in v['proofs']:
  for suf,key in (('','sha256'),('.ots','proof_sha256')):
   assert hashlib.sha256(z.read(p.name+'/'+v['file']+suf)).hexdigest()==v[key]
 print(q, q.stat().st_size, len(z.namelist()))
PY\`)`)
await eval(load("otszip"))()
await eval(load("epfile"))('checks/stamps.md',`2026-12-13 02:54:03 first archive COMPLETE, upgraded all 49, two Bitcoin block heights each, 979904 2026-12-13T02:19:23Z 000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092 and 979907 02:28:59Z 000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f. Both header identities, hashes, proof-of-work and OTS Merkle matches verified locally; tips 979912 from both. Zip helper await eval(load("otszip"))(d=load("otsbase")) once per archive after verification. load("otspower") v1 Bob pending transaction 8c276b57b665d5f25e1a53d35ff8edaa06edad29ba809dd304ad7a51ed58e7d8.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:

timestamps/20261213T021053Z-current.zip 9539949 208


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:54:25</summary>

````text
<current_time_reminder>It is 2026-12-13 02:54:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:54:31*

````text
send_message_to_user_async
{"message":"**The first batch is anchored in Bitcoin.** All 49 receipts match both [block 979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) and [block 979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f). I verified the file hashes, receipt paths, Merkle roots and proof of work locally, checking the headers against two public services. [Download the papers and proofs](/home/scott/FPP-exponents/endpoint/timestamps/20261213T021053Z-current.zip) or [view the verification record](/home/scott/FPP-exponents/endpoint/timestamps/20261213T021053Z-current/verified.json). The newer power-bound draft has a separate pending transaction."}
````
<details><summary>Output</summary>

````text
{"accepted":true}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:54:31</summary>

````text
<current_time_reminder>It is 2026-12-13 02:54:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:54:49</summary>

**Refining matching estimates**

</details>

*Tool call — 2026-12-13 02:54:49*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:54:49 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:54:49</summary>

````text
<current_time_reminder>It is 2026-12-13 02:54:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:55:00*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`IMMEDIATE ALL MATCHING: after B≈R via plateau, no-negative proof works at arbitrary n because B(kn)≤C√k Q all k (need only sublinear in k for absence). Compactness ⇒ finite durations h_j with common η,p>0 such that at least one central negative event T_{h_j n}≤μ−ηQ with prob p each large (n,t). For arbitrary N, n=floor(N/M) huge fixed M, concatenate k=floor(N/(h n)) negatives, cap leftover O(h n) mean O(C√h Q), kη large. Probability p^k constant, R(N)≤√(2M)Q ⇒ two-sided SD≈R EVERY direction at shape-dependent scale. Tight uniform negative and confinement. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:55:00</summary>

````text
<current_time_reminder>It is 2026-12-13 02:55:00 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:55:15</summary>

**Refining local-finiteness argument**

</details>

*Tool call — 2026-12-13 02:55:21*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Tech separated starts: choose M fixed large penalize distance to I,J. G1−G2 nondecreasing strictly near overlap; add ±n^{-4}i slopes to be strict, truncate starts [-n²,n²]. For lag Δ+1..2 on near-zero events, lower offer cost at any optimal upper start exceeds upper by cQ (since locations in windows separated); arrivals via other starts ≥own offer−log² n by strict tilt gap and uniform vertical bound w.h.p. Hence B initially strict. U displacement plus absolute penalties O(Sm/Q); all integrated charges as power m constant. Truncated new unrestricted min expectation ≤old, subtract defect after integration n→∞ (or use unrestricted old via limit). 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:55:21</summary>

````text
<current_time_reminder>It is 2026-12-13 02:55:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:55:30*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:55:30 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:55:30</summary>

````text
<current_time_reminder>It is 2026-12-13 02:55:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:55:37*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:55:37 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:55:37</summary>

````text
<current_time_reminder>It is 2026-12-13 02:55:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:56:28*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`NEXT PAPER intrinsic.tex use power.tex v1, scales.tex v2, corridors.tex v2 assumed. Plan full proof:
1 references U,S, strict by ABG. ρ=.1 in all. Q=R(n,t),W=Q²,B(n,t)≤C_* Q natural. C1,1/4 + dual gives n^c≤Q≤C n^{.5−ξ}. p secant. normalized coords t, center linear L. f(±1)=1 f≥|y|−2. lengths h>0 fixed rational, D^n_h strip (floor or ceil same via basic T and strip). random lower Epi compact Fell; simultaneous laws countable h. pair min over unit start/end ≥.5|Δ|−Z_cell (plus h) with uniform stretched exp via extensions scales §4 covering, also at length L n under plateau with Q_L=L^ρQ, W_L=d inverse between L^ρW and L^{2ρ}W. Key P uniform B(s)≤C Q (s/n)^ρ ≤n, ≤C√h Q all h. strip comparisons polylog. lower cells p_ext small; endpoint penalty tails via K dist. 
2 No negative central contradiction: assume all rational h true point T_{hn}(0→[t hn])−μ normalized no negative possible. Epi supports from arbitrary endpoints with transverse displacement y. If any positive linear combo finite of supported (y,cost) with sum y=0 and negative cost, choose finitely many integer copies via large rational approximations forcing residual O(1) and huge negative; concatenate translations using small caps every shot connecting to fixed locations, final bounded displacement via longer direct step. Positive probability even if shot rare via Harris conditional independent decreasing caps FKG. Deterministic support γ with |γ|≤1 via unit slope ±1 central shifted costs at length h→∞ incl expectation bound. Thus D_h−γ(y−x)=A_h≥0. 
3 Show some exact zero in A_2 or A_1 with pos prob on compact via independent subslabs. Cheaper central T_{2kn}≤O(√k Q) high prob, cuts tight for each k, every subsegment lower via independent strip D_{2} minus o by polylog. Epi lower and compact survive to limit, so chain of k A_2 costs sum≤C√k. Sparse union to bound total variation ≤Ck. Then probability no compact zero ⇒ small local A≤ε rare, cannot hit k/2 times by union bound. Moreover can pass to limit simultaneously at intermediate cuts for D_1 copies (in same big D_2 slab), if zero D2 pair via bounded endpoints then adjacent D1,D1 zero through common vertex by tight midpoint via coercivity. Or avoid D2 extraction by applying pressure to unit slabs: if independent copies' projection disjoint then cost of every consecutive pair in compact >0, contradiction directly. 
4 Starting projections independent on separated windows I,J given terminal window Y via soft penalties M Q dist, intersection suppressed by outward shift, BK+FKG. Nonnegativity A; soft limit zero iff actual epi pair in I,Y. No deterministic zero pair ⇒ no fixed start with outgoing zero a.s. via FKG finite cover, same for terminal. Pairwise independence on separated intervals implies local finite projections via Chebyshev on disjoint dyadic partitions of small interval with positive empty probability (no atoms at boundaries). Independent adjacent projected sets disjoint a.s., contradict 3. Thus deterministic zero pair with some displacement v at time1, all diagonal shifts by stationarity. 
5 Fixed large M penalized kernel A^M(x,y)=inf A(x',y')+M(|x−x'|+|y−y'|), convergence, Monge, zero diagonal at v. For point y near v toward feasible other displacement b∈{0,±.5}, superadditivity D(0,v+b−v)≥∑D over smaller identical shifted movements, E≤Cδ for each ≤δ independent M, maxima via monotonicity. **Simpler avoid caps by choosing M as large as needed after δ and cap length**: for fixed starting x and all endpoints in interval of size δ toward b a little away from v, expected sup A_1^M≤Cδ. As M→∞ recover epi true A. At duration 1+2τ small rational τ≪δ^C, attach free caps of duration τ at both ends centered t to approximants in epi through every point (uniform continuity connector simultaneously over compact grid, O(τ^ρ log²)). Gives expected sup true costs ≤Cδ in Q units with UI via separate cheap alternative? uniform upper probability enough for truncated summation by parts? Need E sup pinned, UI at slope near v possibly f infinite in unbounded direction. But deterministic zero at v via epi, normalized f_n bounded on compact subinterval toward feasible b by free lower via cell extension *using tiny τ to extend toward zero*, implies bounded shape f_n there eventually. If v≠0 choose b=0, away v by δ; f_n bounded since deterministic finite epi at v and anchor from tight lower at (1+2τ,v), convex. If v=0 choose b=.5. Then uniform integrability via caps within slope interior, dyadic connectors via bounded f_n, Q growth. Terminal micro λ fixed yields pin negligible excursions outside o(W) via free B. Orientation/lagmass and gain power §4, t'=t+u(v−δ)/(1+2τ) etc, support p+γ/Q differs g'(t') o(log^−50) by power and Hölder, scales w'=δW≳n^c, proof same. Thus (gain averaged over [δW]) bound on E sup ≥c√δ Q contradicts Cδ Q. 
6 Thus some negative event with pos prob at rational h. Uniformize by countable sequence contradiction at any natural n. Plateau contradiction via variance growth as notes, then B≤C R and R scaling all n. Finally all matching via finite list negative. Shape regularity endpoint C^{1,1/2}, equivalence of exponents to d_t(u), variable tail improvement via §possibly later. 
Current 02:56 UTC ~14h29m remaining, use time. Power delivered, first stamps verified+zip. Next check load("otspower") after 03:15. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:56:28</summary>

````text
<current_time_reminder>It is 2026-12-13 02:56:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:56:38*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:56:38 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:56:38</summary>

````text
<current_time_reminder>It is 2026-12-13 02:56:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:56:43*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:56:43 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:56:43</summary>

````text
<current_time_reminder>It is 2026-12-13 02:56:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 02:56:55</summary>

**Deriving clipped-cost lower bounds**

</details>

*Tool call — 2026-12-13 02:57:04*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`IMPORTANT simplification 02:56. Pinned roughness in probability via CLIPPED integration instead of E sup! ψ(s)=clip_{[-H,H]} nondecreasing 1-Lip. K(f,g)=∫_{−H}^H ψ(min(f,g+c)) dc bounded 2H². If F_i,F_j typically |F|≤H/4, Δ small, latched switch success implies ψ(U')≤ψ(U)+L−2 on event since U away cutoff, yielding E K_new ≤ E K_old−b. New terminal F_{i−m}(a−m) shifts by ≤λm. Terminal cost change bound below by w_a [ψ(F(a−m))−ψ(F(a))]−2λ²m² where w_a=∫1_{F(a)≤G(a)+c}dc monotone by D(a). Indeed outside lag band of length ≤λm winner unchanged. Summing by parts gives ≤CmH²/length +2λ²m², since ψ bounded H. Source shift telescope bounded CH² m/length. Thus **if H≪√w impossible for uniform high probabilities**, no UI. Gives directly contradiction at deterministic zero via pointwise in probability upper by A_1(0,y)≤Cδ in expectation from Monge, point caps toward duration 1+2τ, lower pinned via epi on 1+2τ, no f_n bounded or UI needed. Uniform for arbitrary chosen sequences via subsequences. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:57:04</summary>

````text
<current_time_reminder>It is 2026-12-13 02:57:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:57:10*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 02:57:10 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:57:10</summary>

````text
<current_time_reminder>It is 2026-12-13 02:57:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:57:53*

````text
exec
let s=await eval(load("readEP"))("power.tex")
s=s.slice(0,s.indexOf("\\title")).replace("Power bounds for both sides of the planar shape","The fluctuation scale from a single second difference").replace("Power bounds for the planar shape","The fluctuation scale from a single second difference")
s+=String.raw`\newcommand{\fluct}{\mathcal E}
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
\title{The fluctuation scale from a single second difference\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This draft proposes a two-sided estimate for the standard deviation of planar lattice passage times in terms of the time constant. We use the three companion drafts on contacts, the upper bound in terms of second differences, and a power bound for the flatness of the shape. The estimate uses a single spatial scale for each length and applies simultaneously in all directions. It gives the exponent~$1/3$ in every direction with symmetric second differences comparable to quadratic, without requiring the existence of a second derivative there. As another consequence we obtain~$C^{1,1/2}$ regularity of the shape.

\section{Results}

On the unoriented edges of~$\Z^2$ take independent nonnegative weights of common law~$\nu$ with essential infimum~$\Tmin$. Write~$T$ for passage time, $\mu$ for the time constant and~$g(t)=\mu(1,t)$. We assume
\begin{equation}\tag{U}\label{U}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\Tmin=0,\\
  \nu(\{\Tmin\})<\vec p_c &\text{if }\Tmin>0 ,
 \end{cases}
\end{equation}
where the thresholds are for ordinary and oriented bond percolation, and
\begin{equation}\tag{S}\label{S}
 \text{the unit ball of }\mu\text{ is strictly convex}.
\end{equation}
In particular the conclusions would apply for every law with an exponential moment and~$\nu(\{\Tmin\})<1/2$, using Theorem~D of Armstrong and Bou-Rabee~\cite{ABG} as an external input.

For~$s\ge1$ and~$t\in\R$ let
\begin{equation}\label{scale}
 d_t(u)=\tfrac12\big(g(t+u)+g(t-u)-2g(t)\big),\qquad
 s d_t(R(s,t)^2/s)=R(s,t)>0.
\end{equation}
The scale is well defined by strict convexity. In the statements~$T_{n,t}=T(0,(n,[nt]))$, where square brackets denote nearest integer rounding.

\begin{thm}\label{main}
Assume~\eqref{U} and~\eqref{S}. Uniformly for~$|t|\le1$ and all sufficiently large integers~$n$,
\begin{align}
 c_1 R(n,t)&\le\sd T_{n,t}\le C R(n,t),\label{twosided}\\
 \PP\big(|T_{n,t}-ng(t)|>C x^2 R(n,t)\big)&\le e^{-x}\qquad (x\ge1),\label{upper}\\
 \PP\big(T_{n,t}<ng(t)-c_1 R(n,t)\big)&\ge c_1 .\label{negative}
\end{align}
Constants can depend on the law.
\end{thm}

\begin{thm}\label{regular}
Under the same assumptions, uniformly for~$|t|\le1$, $s\ge r\ge1$,
\begin{equation}\label{growth}
 c_1(s/r)^{1/10}\le R(s,t)/R(r,t)\le (s/r)^{1/2},\qquad
 R(s,t)\ge c_1 s^{1/4}.
\end{equation}
The norm on the Euclidean unit circle is of class~$C^{1,1/2}$.
\end{thm}

\begin{cor}\label{power}
Fix~$|t|\le1$ and~$p>1$. If~$d_t(u)$ is comparable to~$u^p$ at small positive~$u$, then
\[
 \sd T_{n,t}\asymp n^{(p-1)/(2p-1)} .
\]
In particular a two-sided quadratic bound on the symmetric second difference suffices for~$\sd T_{n,t}\asymp n^{1/3}$. Conversely the upper bound~$\sd T_{n,t}\le C n^{1/3}$ implies~$d_t(u)\ge c_1 u^2$ at small~$u$. The conclusions are uniform over any collection for which the input bounds are uniform.
\end{cor}

This would reduce the question of an upper bound with the one-third power in every direction to a specific quantitative question on the shape. The preceding draft~\cite{pow} gives an upper bound with some exponent strictly below~$1/2$ in every direction. A uniform quadratic lower bound is not proved here.

\subsection{Plan}

Our starting point is the upper bound of~\cite{sc} at the larger scale
\begin{equation}\label{envelope}
 B(s,t)=\sup_{1\le r\le s}(s/r)^\rho R(r,t),\qquad \rho=1/10 .
\end{equation}
We first work on sequences with~$B(n,t)\le C_*R(n,t)$. Measuring costs in units~$Q=R(n,t)$ and transverse distances in units~$W=Q^2$, we show there must be a positive probability of a negative reduced passage time at some fixed multiple of~$n$ along the central ray. This is the main issue.

Suppose no such negative value occurs. We take limits of the \emph{epigraphs} of the point costs, to allow for steep or even infinite costs at some transverse displacements. The absence of negative returns gives a deterministic linear function below all the limiting costs. Subtract this function. Independent consecutive strips and the sublinear mean error force the existence of paths of zero cost across two consecutive strips with positive probability.

We next show that the events of having a zero from each of two separated starting intervals to a common terminal interval are independent. Positive association gives one inequality. The other follows by disjoint occurrence. Indeed an encounter of optimizing paths at nearly equal costs would give a definite gain on moving one group of starts away from the other. We can bound the expense of this movement by an arbitrarily small number by restricting the range of starting lags. This uses the separation argument of~\cite{pow}.

As a result, if there is no fixed pair with cost zero almost surely, the projection of the set of zeros onto either face is locally finite and contains no fixed point with positive probability. Independent consecutive strips then cannot have a zero path in common at the interface. On the other hand, a fixed pair with cost zero almost surely gives zero on a whole translated diagonal
… [1407 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:57:54</summary>

````text
<current_time_reminder>It is 2026-12-13 02:57:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 02:58:57*

````text
exec
await eval(load("intr"))(String.raw`
\section{Estimates in the chosen coordinates}\label{est}

We recall the inputs used below. From~\cite[Theorem~A and Section~2]{sc}, uniformly in~$|t|,|t'|\le2$,
\begin{align}
 \PP(|T_{n,t}-ng(t)|>C x^2 B(n,t))&\le e^{-x}\qquad(x\ge1),\label{prior}\\
 B(s,t')&\le C(B(s,t)+\sqrt{s|t'-t|}),\label{shift}\\
 (s/r)^\rho B(r,t)\le B(s,t)&\le\sqrt{s/r}\,B(r,t)\qquad(1\le r\le s).
 \label{time}
\end{align}
Rounding is included using~\eqref{shift} and Lipschitz continuity of~$g$. Also~$R$ is nondecreasing in length, has the upper ratio in~\eqref{growth}, and~$B(s,t)\ge c_1 s^\rho$. By~\cite[Theorem~B]{sc} and~\cite[Theorem~A]{pow}, for~$|t|\le1$,
\begin{equation}\label{rough}
 c_1 |u|^P\le g(t+u)-g(t)-g'(t)u\le C |u|^{5/4}
 \quad (|u|\le1)
\end{equation}
for some finite~$P\ge2$, and~$g'$ is uniformly~$1/4$-H\"older on the larger chart~$[-2,2]$. Substitution gives, for some~$\xi>0$,
\begin{equation}\label{powers}
 c_1 n^{1/6}\le R(n,t)\le B(n,t)\le C n^{1/2-\xi}.
\end{equation}
By lattice symmetries these estimates suffice for the direction range in the theorems.

In an integer strip omit the vertical edges on both faces. We use the strip distance~$d$ and the comparison~\cite[Section~3]{pow}
\begin{equation}\label{strip}
 0\le d(x,y)-T(x,y)\le C(\log s)^C
\end{equation}
for points on the opposite faces at longitudinal distance~$s$ and slope of absolute value at most two, except with probability smaller than any inverse power of~$s$. We also use the ordinary estimates of~\cite[Section~2]{pow}, including
\begin{equation}\label{ordinary}
 0\le\E T(0,z)-\mu(z)\le C\sqrt{|z|}\log(2+|z|),\qquad
 \PP\big(|T(0,z)-\E T(0,z)|>C(\sqrt{|z| x}+x)\big)\le e^{-x}
\end{equation}
for~$x\ge1$ and nonzero~$z$. A self-avoiding path from a specified vertex of length at least~$l$ and cost at most~$c_1 l$ exists with probability at most~$C e^{-c_2 l}$. Sums of weights on prescribed simple paths have the usual exponential upper bound above a large multiple of their length.

\subsection{Coordinate conventions}
Consider a sequence with~$n\to\infty$ integral, $|t|\le1$, and
\begin{equation}\label{natural}
 R(n,t)\le Q\le C_* R(n,t),\qquad B(n,t)\le C_* Q .
\end{equation}
For a later use we also give the estimates for~$R(n,t)\le Q\le C_* B(n,t)$ with~$B(n,t)\le C_* Q$. In both cases define~$w$ by
\begin{equation}\label{coords}
 n d_t(w/n)=Q,\quad u=w/n,\quad
 p=\frac{g(t+u)-g(t-u)}{2u},\quad
 \ell(z)=z_1 g(t)+p(z_2-t z_1).
\end{equation}
Then
\begin{equation}\label{wbound}
 R(n,t)^2\le w\le Q R(n,t)\le Q^2,\qquad
 |p-g'(t)|\le Q/w .
\end{equation}
The first pair follows from convexity and~\eqref{scale} and the second from the one-sided secants. In particular~$u\to0$ and~$Q/w\to0$ at power rates by~\eqref{powers}, \eqref{rough} and~\eqref{coords}. The last conclusion follows also directly from~$d_t(u)/u\le C u^{1/4}$.

A point~$(r,x)$ in the chosen coordinates has physical position
\[
 (nr,tnr+w x).
\]
Anchors at given real coordinates can be rounded to nearest lattice vertices. Subtract~$\ell$ of the actual displacement and divide costs by~$Q$. We call the result the reduced cost. The reduced norm for a forward displacement~$(r,x)$ equals~$r f(x/r)$ where
\[
 f(v)=\frac nQ\big(g(t+u v)-g(t)-p u v\big),\qquad
 f(\pm1)=1,\quad f(0)=0.
\]
By convexity
\begin{equation}\label{normbound}
 |f(v)|\le |v|\quad(|v|\le1),\qquad
 f(v)\ge |v|\quad(|v|\ge1),\qquad r f(x/r)\ge |x|-2r .
\end{equation}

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
outside probability~$C e^{-v}$, for~$v\ge1$. Here~$\theta>0$ is a fixed small constant and~$n$ is sufficiently large depending on~$a$. The same holds for connections from the square to a later anchor. For endpoints on a fixed face and anchors on another face with longitudinal distance~$[an]$, the upper bound applies to strip costs as well, allowing another error event of probability tending to
… [3663 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 02:58:57</summary>

````text
<current_time_reminder>It is 2026-12-13 02:58:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:00:21*

````text
exec
await eval(load("intr"))(String.raw`
\section{Two consequences of moving a group of starts}\label{moving}

We give the precise uses of the comparison of~\cite{pow}. Fix a longitudinal length~$N=[hn]$ with~$h>0$ fixed. Throughout this section assume
\begin{equation}\label{Q}
 Q=R(n,t),\quad W=w=Q^2,\quad B(n,t)\le C_* Q,\quad
 p'=p+\gamma/Q,\quad |\gamma|\le1.
\end{equation}
We further subtract~$\gamma(y-x)$ in reduced units, so the linear subtraction in physical units has vertical coefficient~$p'$. The support at~$t$ and this linear function differ in vertical coefficient by~$O(1/Q)$. By compactness, strict convexity and~\eqref{rough}, $|p'|\le\mv-4\kappa$ for some fixed~$\kappa>0$ and all large~$n$. A reduced cost multiplied back by~$Q$ will be called a cost in physical units, retaining the linear subtraction.

Here are the aspects of~\cite[Sections~3--4]{pow} we use. Take two ordered populations of sources on the first face and a common cost on the terminal face. The lag~$c$ is added to the second population. With one source in each we use the lower source first. With offers at every site of a finite interval, we take the difference of the first and second offers before the lag to be strictly increasing with height. In this case only the lower envelope after adding the lag matters. The Lipschitz constants of the offers and terminal cost are at most~$\mv-\kappa$. Write~$U$ for the overall minimum. As in~\cite{cor}, explore by increasing arrival time from the two populations. Translate the edges reached first by the lower population down by a fixed large integer~$m$, leaving the other edges in place. Use a destination only on first request and fill unused destinations independently. This gives another field of the original law for each lag, since the decision for each edge is made before revealing its weight.

We use the following facts for the costs below.
\begin{enumerate}
\item On a route within~$3$ of~$U$, using at most two visits per vertex and made up entirely of vertices reached strictly first by its own population, the expense of transferring any subset of its edges is at most~$L_m(c)$, with
\begin{equation}\label{loss}
 \limsup_{n\to\infty}\int_\R \E L_m(c)\,\diff c\le e_m,\qquad
 e_m\longrightarrow0\quad(m\to\infty).
\end{equation}
Transfer means translating the first population down by~$m$ and leaving the second in place. Changes in offers and terminal penalties are accounted for separately.
\item Let~$\Delta$ be the difference of the two minima before adding~$c$. On~$\Delta+1<c<\Delta+2$ suppose there is a minimizing route of the first population and a route of the second, within one of its own minimum, that meet. Take the second route minimizing between its own endpoints and suppose it starts at a strict second type. Suppose also that the switch to first type on the second route is far from the initial face. Then, up to an arbitrarily small exception in integrated probability, one can save at least two in physical cost relative to~$U$, apart from~$L_m(c)$ and changes in offers and terminal penalties. This saving has a fixed positive conditional probability given the old field. The exception can be chosen first, then the lower bound on the probability and then the cutoff for~$m$. Both assertions hold for all fixed~$m$ above this cutoff.
\end{enumerate}

We detail the hypotheses behind these facts for the present uses, in particular when there is a population of starting points. The offers apart from the linear terms have Lipschitz constants either~$O(1/Q)$ or, for a pinned terminal, a sufficiently small fixed~$\lambda$. All source heights are~$o(n)$ and terminal penalty centers are~$tN+o(n)$. On each participating route the portion from its actual starting site to the terminal face is within~$3$ of its own minimum for the terminal cost. A direct competitor of slope~$t$ is available there. Thus the proof of the direction estimate of~\cite[Section~3]{pow} with the second choice of~$m$ applies to these routes. The discrepancy~$O(1/Q)$ in the linear coefficient costs~$o(n)$ in the comparison at scale~$n$ and can be included in the small Lipschitz perturbation for comparisons at a fixed scale near the terminal face. In particular at a vertex passing the local tests from~$m/100$ onward, displacements from or to it of length at least~$m/4$, in route order, have first component at least one third of their length.

For the loss bound a conflicting translated edge on such a strict route would give a strict prefix of the opposite population on the wrong side of it. Its initial site is ordered relative to that of the route, since the difference in offers is increasing. Extending by a vertical ray as in~\cite[Section~4]{pow} forces two points on the route in the same or adjacent columns at height difference at least~$m-1$. Charge the nearby weights as in that proof. This requires failure of the local tests from~$m/100$ onward at a contact with allowance bounded by a constant plus the sum of~$O(m)$ nearby weights. The bounds on such exceptions in~\cite[Section~3]{pow} apply unchanged. Indeed they use the contact estimate and erasure in~\cite{cor}, valid for the ordered populations, and its improvement to~$\cts_{200}$ in~\cite[Section~7]{pow}. That improvement only changes the fast-crossing parameters in~\cite{cor}. All counting and erasure estimates there hold uniformly for finite intervals of offers, including near their ends. This proves~\eqref{loss} for these costs.

For the saving, at the last strict second-type vertex~$z$ on the second route followed by a first-type vertex~$z'$ there is a contact with allowance~$3+\tau_{\{z,z'\}}$. If the second route is an exact optimizer from its starting site to the terminal point, the difference between arrival from the first population and the time along this route is nonincreasing. For a population, another starting site of its own type could reach a vertex earlier. In our use with populations the route is an exact optimizer for that popula
… [7472 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:00:22</summary>

````text
<current_time_reminder>It is 2026-12-13 03:00:22 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 03:00:26 UTC

The new argument gets around a missing continuity assumption. It tracks limits of all endpoint pairs available below a given cost. If two separated intervals can each supply a zero-cost route, the separation estimate and the disjoint-occurrence inequality force independence. That gives a way to test whether such routes can continue through successive independent strips.

*Tool call — 2026-12-13 03:00:58*

````text
exec
await eval(load("intr"))(String.raw`
\subsection{Pinning in probability}
For a source at height~$i$ and a pin at height~$a$, put
\[
 F_i(a)=\min_j\{d((0,i),(N,j))-N g(t)-p'(j-i-tN)+\lambda |j-a|\}.
\]
These costs are in physical units. We will use the following estimate centered at a possibly displaced pin.

\begin{lemma}\label{pin}
Let~$1\le h\le2$, $N=[hn]$, and fix~$v_0$ in a bounded interval. There are~$\lambda>0$, $c_1>0$, independent of~$h$ and~$v_0$ there, with the following property. For fixed~$0<r<1$, suppose that
\begin{equation}\label{smallpin}
 \PP(|F_i(a)|\le H/4)\ge 0.95
 \quad\text{for all } |i|\le r W,\quad |a-tN-v_0 W|\le rW
\end{equation}
where~$H\to\infty$ and~$H=o(W)$. Then~$H^2\ge c_1 r W$ for all large~$n$. The threshold in~$n$ may depend on~$r$.
\end{lemma}

\begin{proof}
We first justify the common-endpoint claim in~\cite[Section~4]{pow} for these pins. The discrepancy between~$p'$ and~$g'$ at any of the central displacements of the form~$(a-i)/N$ is~$O(1/Q+(W/n)^{1/4})$, tending to zero at a power rate by~\eqref{powers}. This also holds with polylogarithmic shifts in heights. Thus outside an event of probability tending to zero, for each fixed pair of starts in~\eqref{smallpin} and pin, the better terminal vertex for the first can also be used for the second with extra cost at most one. The bound is uniform in the indicated indices. To recall the argument, the reversed linear problems with slopes~$p'\pm\lambda/2$ have optimizers on opposite sides of both sources with probability tending to one, by convexity, the fixed slope gap and the ordinary estimates. Planarity compares the increments of the point costs to the pin with the corresponding increments in these linear problems. Those increments after linear subtraction have second moments at most~$C$ times the separation by~\cite[Section~9]{cor}. Dyadic summation gives squared maximum at most~$C D\log^2(2D)$ in expectation on an interval of length~$D$. The pin therefore confines both minimizing terminal vertices within~$(\log n)^{16}$ of~$a$ except with probability tending to zero. On this interval the difference of the two point costs is monotone, and the expected oscillation tends to zero by the power rate just noted. More explicitly, adjacent differences of the mean strip cost differ from~$g'$ at the corresponding slope by~$O(n^{-1/16})$, by convexity of the means from planarity, \eqref{ordinary}, \eqref{strip} and the secants of length~$[N^{3/4}]$. This gives the common endpoint by Markov's inequality.

Use starts~$i<0$ and zero, with~$-rW/2\le i\le-rW/4$. The common-endpoint event supplies the intersection in the saving assertion. For~$|\Delta|\le H/2$ and~$\Delta+1<c<\Delta+2$, the initial second vertex is of strict second type with probability tending to one by the vertical lower bound, since the separation is much larger than~$H$. The switch is far from the initial face outside the integrated exceptions, by the separation of the two starts. Choose the fixed local scale for a lag-integrated exceptional probability below~$0.1$, then~$m$ so large that~\eqref{loss} costs less than half the resulting integrated saving for large~$n$. These choices can be made uniformly for~$\lambda$ below a fixed small constant as in~\cite{pow}. We take~$\lambda$ sufficiently small after fixing~$m$.

To keep the assertion in probability, let~$\psi$ clip a number to~$[-H,H]$ and set
\[
 K(f,g)=\int_{-H}^{H}\psi(\min(f,g+c))\,\diff c,\qquad
 |K(f,g)|\le 2H^2 .
\]
Use the new first start~$i-m$ and pin~$a-m$ in the new field, leaving the other start and pin fixed. This cancels all endpoint changes of a transferred route. Clipping is increasing and one-Lipschitz. On the event~$|F_i(a)|,|F_0(a)|\le H/4$, of probability at least~$0.9$, the saving in the unit lag interval still gives
\[
 \psi(U')\le\psi(U)+L_m(c)-2
\]
on success, since~$U=F_i(a)$ is at least two above the lower cutoff. Elsewhere we have the same bound without the saving term. Taking expectations as above proves, for a fixed~$b_*>0$,
\begin{equation}\label{clipgain}
 \E K(F_{i-m}(a-m),F_0(a))\le \E K(F_i(a),F_0(a))-b_* .
\end{equation}

Write~$k=i-m$. The change due to moving the pin from~$a$ to~$a-m$ in the first entry on the left has the form
\[
 L_a\big(\psi(F_k(a-m))-\psi(F_k(a))\big)+O(\lambda^2 m^2),
 \qquad
 L_a=\int_{-H}^{H}\one_{\{F_k(a)\le F_0(a)+c\}}\,\diff c .
\]
Indeed~$|F_k(a-m)-F_k(a)|\le\lambda m$, so the formula is exact in the integrand except on a set of lags of length at most~$\lambda m$ where the error is at most~$2\lambda m$. By planarity and convexity of the pinning penalty~$F_k(a)-F_0(a)$ is nondecreasing. This is the Monge inequality, preserved under composition with the penalty by taking the minimum over the intermediate heights. Thus~$L_a$ is monotone and between zero and~$2H$. Each partial sum over consecutive~$a$ of the clipped difference is bounded by~$2mH$. Summation by parts gives an absolute bound on the average pin change over the indicated interval of~$a$ of
\[
 C mH^2/(rW)+2\lambda^2m^2.
\]
Average~\eqref{clipgain} also over consecutive~$i$ in the stated range with step~$-m$. The remaining differences telescope with average bounded by~$C mH^2/(rW)$ since~$K$ is bounded. Taking~$\lambda$ so that~$2\lambda^2m^2<b_*/2$ proves the lemma.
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

<details><summary>Context added by the Codex harness — 2026-12-13 03:00:58</summary>

````text
<current_time_reminder>It is 2026-12-13 03:00:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:02:52*

````text
exec
await eval(load("intr"))(String.raw`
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

We will use positive association for events that a compact rectangle of endpoint positions contains some pair of cost at most a given level, including after a continuous linear subtraction. We give details of passing this property to the limit. For a fixed compact set in the three coordinates, the distance from the random closed set to the compact set in the compactification is a continuous functional, and is increasing with respect to the weights before taking limits. Thus any finite number of events of hitting compact sets, and also of missing them, obey the corresponding positive association inequalities. Use continuous monotone approximations of the distance tests. For cost intervals unbounded below, use increasing unions of bounded intervals. These arguments apply also to arbitrary compact endpoint sets and to simultaneous events over finitely many windows. We use the product-measure disjoint occurrence inequality for decreasing events certified by disjoint paths in the discrete strips, as in~\cite[Section~2]{cor}.

\begin{lemma}\label{support}
There is a single deterministic~$\gamma\in[-1,1]$ such that for every rational~$h>0$,
\begin{equation}\label{nonneg}
 \cA_h(x,y):=\COST_h(x,y)-\gamma(y-x)\ge0
 \quad\text{for all }x,y,\quad\text{almost surely}.
\end{equation}
\end{lemma}

\begin{proof}
For each rational~$h>0$ take every finite point~$(x,y,z)$ of every epigraph in the topological support of its law. Record the pair~$(d,z)$ where~$d=y-x$. An open neighborhood of that point is hit with positive probability. Hence, after translating the start to zero, a discrete strip with positive probability bounded below as~$n\to\infty$ has a connection between arbitrarily small fixed neighborhoods of~$0,d$ at cost at most~$z+\epsilon$, for every fixed~$\epsilon>0$. This follows from the open-set inequality for weak convergence and simultaneous translation invariance in the limit.

No finite nonnegative linear combination of the recorded pairs with total first coordinate zero can have strictly negative second coordinate. Here are the details of the concatenation. Suppose a combination with coefficients~$\alpha_i>0$ had negative second coordinate~$-b$. Round a large multiple~$k\alpha_i$ down to integers. Then the displacement left to correct has absolute value at most~$\sum_i |d_i|$, and the target cost is~$-kb+O(1)$. Choose the per-piece error small enough relative to~$b/(1+\sum_i\alpha_i)$. Turn each connection into a point-to-point connection by adding two short caps of fixed rational duration~$a$, from and to prescribed points on the two lines through its intended endpoints with physical slope~$t$. By~\eqref{connect} these costs are less than the chosen error with probability at least~$1/2$, for~$a$ sufficiently small and the neighborhoods sufficiently small after choosing~$a$. Take the caps in the free metric. The events of cheap connections and of cheap caps uniformly on their endpoint squares are decreasing in the weights. Thus their joint probability is bounded below by the product of their individual probabilities, even when the regions used overlap. This avoids any dependence of the choice of neighborhoods on the probability of hitting them.

Concatenate the fixed integer counts of the resulting pieces. Correct the bounded displacement by an additional fixed integral duration larger than twice~$1+\sum_i|d_i|$, which costs at most a fixed constant with probability at least~$1/2$ by~\eqref{pair} and~\eqref{normbound}. For clarity, place the pieces using their cumulative intended real coordinates and then round. Discrete strip durations may be kept exactly~$[h_i n]$ by absorbing bounded rounding changes in the caps. Use the same convention in the fi
… [5876 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:02:52</summary>

````text
<current_time_reminder>It is 2026-12-13 03:02:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:03:57*

````text
exec
await eval(load("intr"))(String.raw`
\section{Consecutive strips and the diagonal of zero cost}\label{diag}

\subsection{Controlling the total transverse movement}

We use a counting observation for independent layers of random variables. In each layer the dependence among the variables is arbitrary.

\begin{lemma}\label{sparse}
Suppose~$Z_j(i)\ge0$, $i\in\Z$, are independent across~$j=1,\ldots,k$ and satisfy~$\PP(Z_j(i)>v)\le C e^{-c_1 v^\omega}$ for~$v\ge1$. For every~$\epsilon>0$ there is~$C_\epsilon$ such that with probability tending to one as~$k\to\infty$ the following holds for all integer sequences starting at~$i_0=0$,
\begin{equation}\label{sparseineq}
 \sum_{j=1}^k Z_j(i_{j-1})
 \le C_\epsilon k+\epsilon\sum_{j=1}^k|i_j-i_{j-1}|.
\end{equation}
The probability bound depends only on the tail constants and~$\epsilon$.
\end{lemma}

\begin{proof}
Bound~$k+\sum|i_j-i_{j-1}|$ by a dyadic number~$D\ge k$. For any~$l$ specified visits in increasing time, the list of visited positions has total variation from zero at most~$D$. By choosing times, signs and nonnegative displacements with sum at most~$D$, there are at most~$(C D/l)^{C l}$ such lists of times and positions. The probability of~$l$ values above~$v$ along one of them is thus bounded by
\[
 (C D/l)^{C l}\exp(-c_1 l v^\omega)
\]
for~$v$ large. Take dyadic~$v\ge v_0$ and~$l=\lceil D/v^3\rceil$, omitting~$l>k$. The bound is at most~$\exp(-c_2 l v^\omega)$ by increasing~$v_0$. These probabilities sum to~$o(1)$ over~$D\ge k$ and~$v\ge v_0$ as~$k\to\infty$. For example take~$\omega\le1$ and split at~$v=D^{1/3}$ to obtain the bound~$C\log(2D)\exp(-c_3 D^{\omega/3})$ for each~$D$. In the absence of these events the sum of the large terms along any path is at most~$\sum_{v\ge v_0}2v D/v^3$, with dyadic summation. Take~$D$ the first dyadic bound on the actual total and increase~$v_0$ depending on~$\epsilon$. The remaining terms are bounded by~$v_0 k$.
\end{proof}

\subsection{Existence of a deterministic zero}

\begin{prop}\label{fixedzero}
Under the assumption of absence of negative returns there is a deterministic~$v\in\R$ such that almost surely
\begin{equation}\label{detzero}
 \cA_1(x,x+v)=0\qquad\text{for all }x\in\R.
\end{equation}
\end{prop}

\begin{proof}
Let~$k$ be a large even integer and let~$\COST_1^{(j)}$ be independent copies of the limit for~$j=1,\dots,k$. Put~$\cA_1^{(j)}=\COST_1^{(j)}-\gamma(y-x)$. With probability at least~$3/4$ there is a sequence of real numbers~$x_0,\dots,x_k$, $x_0=x_k=0$, with
\begin{equation}\label{chain}
 \sum_{j=1}^k\cA_1^{(j)}(x_{j-1},x_j)\le C\sqrt k,
\end{equation}
for a constant independent of~$k$. To see this take a free path minimizing the central cost at length~$kn$. Its reduced cost is bounded above by~$C\sqrt k$ with probability at least~$0.95$ for large~$n$ by~\eqref{pair}. Cut at the first hits of the successive intermediate faces. For fixed~$k$ the cut positions are tight in the units~$W$ by the endpoint extension estimates of Lemma~\ref{cell}, applied to the two portions at each cut with lengths between~$1$ and~$k$. The cuts are at the indicated times even if the path later backtracks. We can retain a deterministic compact window depending on~$k$ with loss in probability below~$0.05$. Each piece costs at least the free distance of its endpoints, and hence at least the corresponding strip cost minus~$o_{\PP}(1)$ in reduced units, simultaneously for all these endpoints by~\eqref{strip}. The corrections with~$\gamma$ telescope to~$o(1)$. Now take closed-set limits for the independent strips. On the compact window, individual costs are bounded below in probability by Lemma~\ref{cell}, so we may restrict all of them to a compact interval at a further probability cost below~$0.05$, enlarging the constant in~\eqref{chain} if necessary. Existence of a chain in these compact sets passes to the limit by closedness. This proves~\eqref{chain} with the stated probability.

By~\eqref{celllower} for the limiting costs, with high probability every such sequence satisfies
\[
 \sum_{j=1}^k|i_j-i_{j-1}|\le C_0 k,\qquad i_j=\lfloor x_j\rfloor .
\]
Indeed the total~$\gamma$ term vanishes, and one applies Lemma~\ref{sparse} with~$\epsilon<c_1/2$ for the coefficient in~\eqref{celllower}. The number of these integer lists is at most~$C_1^k$ by counting signs and compositions. At least~$k/3$ of the pairs of steps~$(2j-1,2j)$ have both step sizes in the integer list bounded by~$12C_0+1$.

Suppose there were no deterministic zero pair. In two independent consecutive layers, almost surely there is no common position at which one zero path ends and another starts. This follows by conditioning on the locally finite terminal projection of the first layer for each bounded starting interval, and applying the singleton assertion of Lemma~\ref{locfinite} to the independent second layer, then using a countable union. Consequently, for any three fixed compact unit cells of the three positions, the probability of finding a two-step connection with both~$\cA$ costs at most~$\delta$ tends to zero as~$\delta\downarrow0$. This uses compactness, lower semicontinuity and nonnegativity. The bound is uniform for the indicated bounded step sizes, by translation invariance and finitely many relative cell positions.

Choose~$\delta>0$ so small that this probability is at most~$\eta$ with~$2C_1\eta^{1/4}<1$. In~\eqref{chain} at most~$C\sqrt k/\delta$ steps have cost greater than~$\delta$, by~\eqref{nonneg}. Thus at least~$k/4$ of the disjoint pairs of steps have both costs at most~$\delta$ and bounded step sizes, for large~$k$. By independence the probability of this for any allowed list is at most~$C_1^k 2^k\eta^{k/4}$ after summing over lists and subsets. This tends to zero, contradicting~\eqref{chain}. Hence there is a deterministic zero pair. Translate it by countably many shifts and use lower semicontinuity and nonnegativity to obtain~\eqref{detzero}.
\end{proof}

\subsection{Small costs near the diagonal}

We explain the
… [4613 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:03:57</summary>

````text
<current_time_reminder>It is 2026-12-13 03:03:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:05:00*

````text
exec
await eval(load("intr"))(String.raw`
\section{Removing the supremum over shorter lengths}\label{lower}

We prove
\begin{equation}\label{compare}
 B(s,t)\le C R(s,t) \qquad(|t|\le1,\ s\ge1).
\end{equation}
Suppose this fails along~$(s,t)$ with~$B(s,t)/R(s,t)\to\infty$, and take a maximizing real~$m$ in~\eqref{envelope}, which exists by continuity. Then
\[
 B(r,t)=(r/m)^\rho R(m,t)\quad(m\le r\le s),\qquad s/m\to\infty.
\]
Also~$m\to\infty$, since~$R(r,t)\ge c_1 r^{1/6}$ uniformly and~$\rho=1/10$. Set~$n=\lceil m\rceil$, $Q=R(n,t)$, $W=Q^2$. Thus
\begin{equation}\label{interval}
 Q\le B(n,t)\le2Q,\qquad
 B(k n,t)\le 2 k^\rho Q
\end{equation}
for each fixed real~$k\ge1$ and all sufficiently large terms of the sequence, depending on~$k$. By Proposition~\ref{negativeprop} take a subsequence and fixed~$h,\eta>0$ giving~\eqref{cheap}. By~\eqref{strip}, and changing~$\eta$ if necessary, the same event holds for the strip costs at these fixed endpoints. It can also be required that the cheap crossing stays in a fixed bounded transverse window in units~$W$. This follows from the proof of Lemma~\ref{cell} with the fixed time~$h$, splitting any path at a cut vertex and using the extension lower bounds with the cut time in~$[0,h]$. We will always take a witnessing path confined to this larger window, so the resulting event is decreasing and determined by the weights there. Rounding heights within bounded distance causes~$o(Q)$ error in probability for these tests by~\eqref{strip} and the free comparison.

\subsection{Steps on a longer fixed scale}

Let~$L$ be a large fixed integer to be chosen and put
\[
 N=L n,\qquad Q_L=B(N,t),\qquad N d_t(w_L/N)=Q_L.
\]
Define~$p_L,\ell_L$ as in~\eqref{coords} at~$N,Q_L,w_L$. We have
\begin{equation}\label{WL}
 L^\rho Q\le Q_L\le2 L^\rho Q,\qquad
 L^\rho W\le w_L\le4 L^{2\rho} W,\qquad
 |p_L-p|\le C/Q .
\end{equation}
For the lower bound on~$w_L$, test~$L^\rho W$ in its equation and use convexity of~$d_t$ at zero. The upper bound follows from~\eqref{wbound} at~$N$. The slopes differ by at most~$Q/W+Q_L/w_L$. Lemma~\ref{cell} applies in the coordinates at~$N,Q_L,w_L$ with constants independent of~$L$, using the more general regime after~\eqref{natural}. Call an integer cell~$i$ on a face the transverse interval~$[i,i+1]$ in these coordinates.

Consider~$k$ successive strips of length~$N$ and the free passage time~$T_*=T_{kN,t}$, taking~$n\to\infty$ first at fixed~$L,k$. Cut a selected self-avoiding geodesic at first visits to the successive intermediate faces. There exist fixed constants~$C_0,C_1$ independent of~$L,k$ such that, with probability at least~$1/2$ for all large~$k$ and then all large~$n$, the following hold.
\begin{enumerate}
\item All cuts have transverse coordinates of absolute value at most~$C_0 k^{2\rho}$ in units of~$w_L$.
\item At least~$k/2$ steps have the two cut positions differing by at most~$C_1$ in the same units, and the actual cost of the geodesic piece minus~$\ell_L$ of its displacement is at least~$-C_1 Q_L$.
\end{enumerate}

For part~1 apply Lemma~\ref{cell} at length~$kN$ with cost scale~$B(kN,t)=k^\rho Q_L$, which holds for all large~$n$ by the choice of~$m$. By~\eqref{prior} its total reduced cost is bounded in probability uniformly. Its width from~\eqref{coords} is at most~$k^{2\rho}w_L$. Indeed test this value by dilating~$w_L/N$ by~$k^{2\rho-1}$. A direct justification when~$d_t$ is steep is needed here. Instead of that test, use~\eqref{wbound} at~$kN$ and~\eqref{WL} to get an upper bound~$4 k^{2\rho} L^\rho w_L$. This suffices with the first constant allowed to depend on~$L$. Accordingly we use
\begin{equation}\label{cutbound}
 |x_j|\le C_L k^{2\rho}
\end{equation}
for all the cut coordinates in the longer-step units. The constant~$C_1$ in part~2 remains absolute for the law.

For part~2, the sum of the reduced costs of the pieces in units~$Q_L$ with centering~$\ell_L$ is at most~$C\sqrt k$ with probability at least~$0.95$ for a large fixed~$C$, by~\eqref{time} and~\eqref{prior}. Each piece is bounded below by the strip cost for the cut positions up to~$o_{\PP}(1)$ for fixed~$k,L$, using~\eqref{strip} and~\eqref{cutbound}. The possible endpoints on this window give polynomially many pairs. Lemmas~\ref{cell} and~\ref{sparse} then show that, with the indicated high probability, the total variation of the integer cell indices and the sum of the error variables along the path are both at most~$C k$. Use the sparse estimate with~$\epsilon$ less than half the coefficient in~\eqref{celllower}. Thus part~2 follows with~$C_1$ sufficiently large. Taking the probability cost of the choice of~$C_L$ in~\eqref{cutbound} less than~$0.1$ yields the simultaneous assertion.

\subsection{A local event for testing the variance}

For each of these strips and each entrance cell~$i$ we claim there is a decreasing event of probability at least~$b_L>0$ on which \emph{all} pairs with first endpoint in~$i$ and second endpoint within~$C_1$ of it have a path across the strip of cost at most
\begin{equation}\label{verylow}
 \ell_L(\text{displacement})-(C_1+2)Q_L .
\end{equation}
Here the strip weights used by the event lie in a window of width~$C_L' w_L$ centered along the slope~$t$ from the entrance cell. All constants are uniform in the sequence once~$L$ is sufficiently large and fixed.

To prove this claim use the original units~$n,Q,W$. The two endpoint intervals are within~$C L^{2\rho}$ of the reference line through the entrance cell center by~\eqref{WL}. Reserve at each end a cap of duration between~$A L^{2\rho}$ and~$A L^{2\rho}+2h+2$ in these units, where~$A$ is large depending on~$C_1$. Fill the middle with consecutive copies of the central cheap crossing of length~$[hn]$. Use the integer part of the number fitting after reserving the two minimum caps and absorb the leftover in the last cap. Take the joins on the reference line, with heights rounded to the lattice. There are at least~$c_h L$ copies for large~$L$, each saving~$\eta Q$ after the 
… [3700 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:05:00</summary>

````text
<current_time_reminder>It is 2026-12-13 03:05:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:05:08*

````text
exec
await eval(load("epedit"))("intrinsic.tex",s=>s.replace("There exist fixed constants~$C_0,C_1$ independent of~$L,k$ such that","There exist constants~$C_L$ depending on~$L$ and~$C_1$ independent of~$L,k$ such that").replace("All cuts have transverse coordinates of absolute value at most~$C_0 k^{2\\rho}$ in units of~$w_L$.","All cuts have transverse coordinates of absolute value at most~$C_L k^{2\\rho}$ in units of~$w_L$.").replace(/Its width from~\\eqref\{coords\} is at most~[\s\S]+?Accordingly we use/,String.raw`By~\eqref{wbound} at~$kN$ and~\eqref{WL} the width at that scale is at most~$4 k^{2\rho} L^\rho w_L$. This proves`))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:05:08</summary>

````text
<current_time_reminder>It is 2026-12-13 03:05:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:05:11*

````text
exec
let peano=(await eval(load("readEP"))("peano.tex")).match(/\\title\{(.*)/)?.[1]; text(peano)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

The one-third fluctuation scale at a point\\of positive curvature in planar lattice FPP}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:05:11</summary>

````text
<current_time_reminder>It is 2026-12-13 03:05:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:05:40*

````text
exec
await eval(load("intr"))(String.raw`
\section{Consequences at every length}

\begin{proof}[Proof of Theorem~\ref{main}]
The upper bound follows from~\eqref{compare}, \eqref{prior}. By~\eqref{compare} we can choose a fixed~$C_*$ for Proposition~\ref{negativeprop} covering all lengths and slopes in the theorem. Thus there are finitely many positive rationals~$h_1,\ldots,h_J$ and~$\eta>0$ such that at every large~$n$ and every such~$t$ at least one of these durations satisfies~\eqref{cheap}. Otherwise enumerate the rationals, and for each~$j$ choose~$n_j\ge j$ and~$t_j$ failing the assertion for the first~$j$ rationals with~$\eta=1/j$. This contradicts the proposition on any further subsequence.

Fix a large integer~$M$, and for a prescribed large length~$N$ use~$n=\lfloor N/M\rfloor$. For a successful duration~$h$ concatenate~$k=\lfloor N/[hn]\rfloor$ central cheap pieces, followed by the remaining central piece of length below~$[hn]$. Use endpoints on the line of slope~$t$, rounding at cumulative lengths. The rounding changes the displacements by bounded amounts. By an extra connection of bounded length and the exponential weight tail, each of the first~$k$ events with saving reduced to~$\eta Q/2$ has probability at least~$\eta/2$ for large~$n$. The remainder has cost above its central shape value by at most~$C_{\{h_i\}} Q$ with probability at least~$1/2$ by~\eqref{prior}, \eqref{time} and~\eqref{compare}, including bounded lengths or zero remainder. All events are decreasing so their intersection has probability at least~$(\eta/2)^k/2$. Take~$M$ sufficiently large depending on this finite list and~$\eta$, so the net saving is at least~$Q$ in every case. The number~$k$ is bounded above by a constant depending on~$M$ and the list. Since~$R(N,t)\le\sqrt{2M}\,Q$, this proves~\eqref{negative} at~$N$. Subadditivity gives~$\E T_{N,t}\ge N g(t)-O(1)$, so~\eqref{negative} gives the lower bound in~\eqref{twosided}. Integration of~\eqref{upper} gives the other bound.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{regular}]
The two ratio estimates follow from~\eqref{compare}, \eqref{envelope} and the upper ratio for~$R$. From~\cite[Theorem~B]{sc}, at our choice~$\rho=1/10$ one has~$R(n,t)B(n,t)^3\ge c_1 n$. This is the covariance bound obtained by counting improvable edges in the middle of a geodesic in its transverse tube. Therefore~\eqref{compare} gives~$R(n,t)\ge c_2 n^{1/4}$, and the same holds for real lengths by monotonicity and the rough bounds at bounded lengths.

For small~$u>0$ set~$s=u/d_t(u)^2$. By~\eqref{scale}, $R(s,t)=u/d_t(u)$, whence
\[
 u/d_t(u)\ge c_1 (u/d_t(u)^2)^{1/4},\qquad d_t(u)\le C u^{3/2}.
\]
It follows that each of the right and left secants of length~$u$ differs from~$g'(t)$ by at most~$C\sqrt u$. Apply this to a common secant at its two endpoints inside the chart~$[-1,1]$. This proves the~$1/2$-H\"older bound on~$g'$ there. Lattice symmetries, homogeneity and the already established differentiability give the assertion on the entire unit circle.
\end{proof}

\begin{proof}[Proof of Corollary~\ref{power}]
The forward assertion follows by substitution in~\eqref{scale} and~\eqref{twosided}. Conversely the indicated upper bound on the standard deviation gives~$R(s,t)\le C s^{1/3}$, first for integers and then for real~$s$ by monotonicity. Substituting~$s=u/d_t(u)^2$ gives~$u/d_t(u)\le C(u/d_t(u)^2)^{1/3}$ and thus the asserted lower bound.
\end{proof}

\begin{thebibliography}{99}
\raggedright
\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/CurvatureVariance.pdf}{version at \texttt{95ee324}}.
\bibitem{ABG} S.~Armstrong and A.~Bou-Rabee, \emph{Geodesics and the limit shape in planar first-passage percolation}, \href{https://github.com/nitromannitol/FPP-Geodesics/blob/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd/papers/simplified/Combined/paper.pdf}{version at \texttt{9e730be}}.
\bibitem{cor} \emph{Contacts without curvature in planar lattice first-passage percolation}, companion research draft.
\bibitem{sc} \emph{A shape-dependent fluctuation bound for planar lattice first-passage percolation}, companion research draft.
\bibitem{pow} \emph{A power bound on the flatness of the shape in planar first-passage percolation}, companion research draft.
\bibitem{peano} \emph{The one-third fluctuation scale at a point of positive curvature in planar lattice FPP}, companion research draft.
\end{thebibliography}
\end{document}
`)
await eval(load("compileEP"))("intrinsic")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.3 seconds
Output:


Pages:           20
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
601:Overfull \hbox (3.22147pt too wide) in paragraph at lines 98--100
622:Overfull \hbox (1.55898pt too wide) in paragraph at lines 316--318

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:05:43</summary>

````text
<current_time_reminder>It is 2026-12-13 03:05:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:05:46*

````text
exec
await eval(load("ep"))("sed -n '96,100p;314,319p' intrinsic.tex; sed -n '596,607p;617,628p' checks/build/intrinsic.log; python3 checks/inspect_growth.py intrinsic.tex | head -48")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

\begin{equation}\tag{S}\label{S}
 \text{the unit ball of }\mu\text{ is strictly convex}.
\end{equation}
In particular the conclusions would apply for every law with an exponential moment and~$\nu(\{\Tmin\})<1/2$, using Theorem~D of Armstrong and Bou-Rabee~\cite{ABG} as an external input.

\[
 Q(|y-x|-2h-O(1/n))
\]
by~\eqref{normbound} for these transverse positions, and subtracting~$\gamma Q(y-x)$ still leaves a lower bound~$-C_h Q$. The penalties for the outer starts are of order~$A_n/Q\gg\sqrt n\log^2 n$. Use~\eqref{ordinary} simultaneously over physical heights of order~$n$ and a fixed prescribed pair of bounded transverse positions as upper competitor, using~\eqref{strip} and a chord of slope~$t$. For heights beyond a sufficiently large multiple of~$n$, use~$|p'|\le\mv-4\kappa$ and the ordinary lower tail when the difference of heights is large compared to~$n$. When both heights are large and comparable, one may use the penalty at the start and the same lower tail for the displacement, since the costs of order~$n$ for the central displacement are controlled and the penalty grows linearly in the height. Alternatively for unrestricted~\eqref{soft} one may use the summable cell estimate in Lemma~\ref{cell} with~\eqref{normbound} by the extension proof there, keeping coefficient one on~$|i-j|$ and subtracting~$O(v^2(1+\sqrt{|i-j|}))$, then absorbing this error with the penalties. For the two finite domains being compared, the first height is already~$o(n)$, so only the large-difference case is needed. The bounds for these finite domains also give polynomial second moments by comparison with a prescribed path and the free lower tail. This proves the stated expectation estimate.

On the event of the lemma the difference~$\Delta$ in physical minima has absolute value at most~$2\delta Q$. Use the unit interval~$\Delta+1<c<\Delta+2$, inside~$[-3\delta Q,3\delta Q]$ for large~$n$ at fixed~$\delta$. At the second starting vertex the first offer exceeds the second by at least~$c_1 Q$ for sufficiently small~$\delta$. The arrival there from the first population cannot be earlier except with probability tending to zero. Indeed simultaneous free lower bounds along the first face give distances at least~$(\mv-\kappa/2)$ times separation minus~$C(\log n)^2$, by~\eqref{ordinary} and a union bound. The Lipschitz bound therefore limits any benefit from changing the starting site to this logarithmic error. Furthermore every possible optimal first prefix starts a distance~$\ge c_2 W$ below the chosen second start, by comparison of the two offers at its own start. This verifies the separation condition for the saving above.
File: ts1lmr.fd 2009/10/30 v1.6 Font defs for Latin Modern
)
LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <10.95> on input line 83.

Overfull \hbox (3.22147pt too wide) in paragraph at lines 98--100
\T1/lmr/m/n/10.95 In par-tic-u-lar the con-clu-sions would ap-ply f
… [3494 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:05:46</summary>

````text
<current_time_reminder>It is 2026-12-13 03:05:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:06:03*

````text
exec
await eval(load("epedit"))("intrinsic.tex",s=>s.replace("In particular the conclusions would apply for every law with an exponential moment and~$\\nu(\\{\\Tmin\\})<1/2$, using Theorem~D of Armstrong and Bou-Rabee~\\cite{ABG} as an external input.","By Theorem~D of Armstrong and Bou-Rabee~\\cite{ABG}, these hypotheses hold for every law with an exponential moment and~$\\nu(\\{\\Tmin\\})<1/2$. This is the only use of that external result.").replace("by~\\eqref{normbound} for these transverse positions, and subtracting~$\\gamma Q(y-x)$ still leaves a lower bound~$-C_h Q$.","by~\\eqref{normbound}. Subtracting~$\\gamma Q(y-x)$ leaves a lower bound of~$-C_h Q$.").replace(/For heights beyond a sufficiently large multiple of~\$n\$, use[\s\S]+?This proves the stated expectation estimate\./,String.raw`For terminal heights beyond a sufficiently large multiple of~$n$, the starting height in the larger of the two domains remains~$o(n)$. Use~$|p'|\le\mv-4\kappa$ and the ordinary lower tail for these displacements. The bounds for these finite domains also give polynomial second moments by comparison with a prescribed path and the free lower tail. This proves the claimed estimate for enlarging the domain by~$m$ on each side. In the limit any fixed compact set of scaled starts belongs to the original domain since~$A_n/W\to\infty$.`).replace("If the second route is an exact optimizer from its starting site to the terminal point, the difference between arrival from the first population and the time along this route is nonincreasing.","The difference between arrival from the first population and the time along the second route is nonincreasing.").replace("The two minima hereafter in this proof use these perturbations and restrictions.","We choose a minimizing route for each of the two costs with these perturbations and restrictions.").replace("To justify this claim and the harmlessness of the restriction in limits,","To justify this claim,").replace("The expense in","The expense in"))
await eval(load("compileEP"))("intrinsic")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:


Pages:           20
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:06:05</summary>

````text
<current_time_reminder>It is 2026-12-13 03:06:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:06:07*

````text
exec
await eval(load("epfreeze"))("intrinsic",1)
await eval(load("otsarchive"))("intrinsic-v1","intrinsic.tex intrinsic.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.5 seconds
Output:

intrinsic-v1.tex 12624760cf61540e337cf2fb86bc9d28f760578da326762679ca543fd9ffa53b
inventory 72885 649
missing [] multiple []
cites Counter({'pow': 14, 'cor': 6, 'sc': 5, 'ABG': 1, 'AB': 1, 'peano': 1})
markers ['draft', 'Proposed', 'draft', 'draft', 'gap', 'gap', 'open', 'open', 'draft', 'draft', 'draft', 'draft']
85-107 \section{Results} 

{"chunk_id":"86552c","wall_time_seconds":1.001207693,"session_id":9377,"original_token_count":39,"output":"timestamps/20261213T030608Z-intrinsic-v1\nintrinsic.pdf: OK\nintrinsic.tex: OK\nb6a984beb70dbd098475cd3681aca1fc34d3dc27a89f770d251e5e27d3ae232c  SHA256SUMS\n"}
{"chunk_id":"6cd57f","wall_time_seconds":1.873855759,"exit_code":0,"original_token_count":184,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n    sha256\n    prepend 6b1e0ba2\n    append 3291969b7cfa1b68\n    verify PendingAttestation('https://btc.calendar.catallaxy.com')\n -> append d2aaf7aa5f33b74af2b56c3d73742305\n    sha256\n    append 9a2ab2a89180fb1e6f84e9e787088a4e13b4f463895443926d9407ebe9be3dc6\n    sha256\n    prepend 0dd89c46103a72ff0f375414be5bdfc78f01ec49420b7ff19fc71aa755d5ea33\n    sha256\n    prepend 6b1e0ba1\n    append c6d3d4472540bf48\n    verify PendingAttestation('https://finney.calendar.eternitywall.com')\n\n"}
{
 "checked_at_utc": "2026-12-13T03:06:11+00:00",
 "manifest_sha256": "b6a984beb70dbd098475cd3681aca1fc34d3dc27a89f770d251e5e27d3ae232c",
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

<details><summary>Context added by the Codex harness — 2026-12-13 03:06:11</summary>

````text
<current_time_reminder>It is 2026-12-13 03:06:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:06:13*

````text
exec
store("otsintrinsic","timestamps/20261213T030608Z-intrinsic-v1")
await eval(load("otscheck"))(load("otspower"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"869852","wall_time_seconds":1.000263466,"session_id":43386,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:06:14</summary>

````text
<current_time_reminder>It is 2026-12-13 03:06:14 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:06:14</summary>

````text
<command_sessions>running 43386</command_sessions>
````

</details>

*Tool call — 2026-12-13 03:06:17*

````text
exec
text(await tools.write_stdin({session_id:43386,chars:"",yield_time_ms:1000}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"2d8616","wall_time_seconds":0.000013806,"exit_code":0,"original_token_count":249,"output":"Calendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 8c276b57b665d5f25e1a53d35ff8edaa06edad29ba809dd304ad7a51ed58e7d8; waiting for 6 confirmations\nCalendar https://alice.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T03:06:15+00:00\",\n \"manifest_sha256\": \"573ae4cac70c72fa76ad3c7d0d30019c01d645115c3deb2694cf2d6ddab7e82f\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:06:17</summary>

````text
<current_time_reminder>It is 2026-12-13 03:06:17 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:06:17</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 03:06:22*

````text
send_message_to_user_async
{"message":"The [next draft](/home/scott/FPP-exponents/endpoint/intrinsic.pdf) proposes the matching estimate \\(\\operatorname{sd}T_{n,t}\\asymp R\\), where \\(n\\,d_t(R^2/n)=R\\) and \\(d_t\\) is the symmetric second difference of the shape, divided by two. This would give **\\(C^{1,1/2}\\)** including the endpoint. It also makes the remaining question precise. The one-third upper bound holds exactly when \\(d_t(u)\\gtrsim u^2\\). I submitted [the new hashes](/home/scott/FPP-exponents/endpoint/timestamps/20261213T030608Z-intrinsic-v1/SHA256SUMS) and checked the local receipts. Both new drafts still await Bitcoin confirmations."}
````
<details><summary>Output</summary>

````text
{"accepted":true}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:06:22</summary>

````text
<current_time_reminder>It is 2026-12-13 03:06:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:07:00*

````text
exec
await eval(load("epfile"))('checks/intrinsic-check.md',String.raw`2026-12-13 03:06 v1 frozen, proposed. Own review only. /timestamps/20261213T030608Z-intrinsic-v1, V8 load("otsintrinsic"). Depends on corridors v2, scales v2, power v1. 
- Applications of shift from power with population starts use G1,G2 physical slope p'=secant+γ/Q+O(1/Q), difference made strictly increasing by ±n^-4 i, truncated starts |i|≤n^{1−ξ/2}, omitted margin cost o(n^−A) via Q≤n^.5−ξ. Correct labels and erasure for all intervals from corridors. Activation extends to weak penalties; rough cone via comparison at each actual start, O(n^−c) tilt perturbation. Lag |c|≤3δQ and neighborhood events guarantee first reaches upper start late, strict prefixes lower by cW for any optimal starting site by comparing offers at own site. Integrated loss small fixed m, cost per lag O(m/Q), intersection goes to zero. Singletons pinned λ fixed terminal: first proba common optimizer ≤1 slack via power estimated Monge. Truncate ψ(U) before lag integration yields bound m H² /w via summation by parts even without L². 
- Independent epigraph strip subsequences at rational h, topology one-point compactification, all estimates via scales. No true central negative at any fixed h ⇒ deterministic linear support γ via arbitrary finite combos, positive probability via Harris connectors, rational caps and integer counts after scaling, bounded return duration. Slope ≤1 via h large f(±1)=1. Nonnegative A_h epigraph; zero existence events FKG. Common Y interval hit from separated I,J independent via BK + no intersection of optimizing paths at vanishing costs with soft penalties M fixed high slope M/Q. If no deterministic zero, local finiteness via pairwise independence and Chebyshev on neighborhoods with positive empty prob, singleton impossible via enlarged Y. Independent slabs no common zero. But cheap chain total ≤C√k from uniform pair bound, total variation O(k) via sparse lemma using only time independence and stretched exp cell lower. Thus no consecutive zero wrong. 
- Deterministic zero pair implies all diagonal x translated at fixed displacement v, Monge gives spatial superadditivity exactly, movement cost E ≤Cδ toward b of slope 0 or ±.5 via fixed-direction finite. Epi upper yields true pinned τ-capped upper whp uniformly i,a by subsequence criterion, lower via no negative. Truncated pressure lower contradiction. 
- Plateau B≫R choose m envelope maximizer. B(km)≤2 k^ρQ all finite ratios. Negative trial at fixed h gives cheap crossing tested along fixed long L m over local entrance cell w_L, costs ≤−(C1+2)Q_L via L/h cheap pieces and short cap crossings of O(L^{2ρ}) in m units. k slabs, sparse lemma in Lm coords ≥k/2 favorable steps, width ≤C_L k^{2ρ} by coarse full scale, covariance with local cheap events gives sd≥c_L k^{.5−ρ}Q_L impossible. Thus B≈R. Uniform finite list of cheap times implies all scales via concatenation constant number. C1,.5 exact and two-sided power consequences. No flaw identified first pass; needs exhaustive self-review of dependencies and claims.
`,">")
await eval(load("epfile"))('checks/stamps.md',`2026-12-13 03:06:08 new second followup archive stamps 20261213T030608Z-intrinsic-v1 = load("otsintrinsic"). All pending valid. load("otspower") also pending, Bob 8c276b57... Check after 03:25+ by await eval(load("otscheck"))(load("otspower")), await eval(load("otscheck"))(load("otsintrinsic")), poll sessions then zap via await eval(load("otszip"))(d) if verified.json. No automation.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:07:01</summary>

````text
<current_time_reminder>It is 2026-12-13 03:07:01 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:07:24</summary>

**Analyzing one-sided shock jumps**

**Testing boundary-slope constraints**

</details>

*Tool call — 2026-12-13 03:07:29*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`NEXT insight: normalized f limit at natural Q for all t. If f has finite velocity wall b where slope outside infinite and boundary f finite, find deterministic fast wall paths of cost f(b) via choosing t_n+b_n u with R(n,t')/Q→0. Waiting along wall free. At central small fixed r, negative event size Q(r)/Q≥√r≫r and displacement y=−br relative wall. With M independent trials repeated sequentially, wait along wall before and after chosen trial ⇒ D_{Mr}(y) negative with high prob, contradict expectation lower bound h(f(b+y/h)−f(b))≥−C|y| if f'_−(b) finite. Thus no finite-derivative wall, helps relative regularity. Can this force full doubling? 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:07:29</summary>

````text
<current_time_reminder>It is 2026-12-13 03:07:29 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:07:49</summary>

**Analyzing interval mass ratios**

**Testing reverse scaling examples**

</details>

*Tool call — 2026-12-13 03:07:52*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 03:07:52 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:07:52</summary>

````text
<current_time_reminder>It is 2026-12-13 03:07:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:07:59*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 03:07:59 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:07:59</summary>

````text
<current_time_reminder>It is 2026-12-13 03:07:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:08:09*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Ultimate reduction now intrinsic: exact uniform n^1/3 requires g' inverse and direct Lipschitz, equivalently shape curvature measure bounded between positive constants. Plan revisit entropy collision criterion with arbitrary scales, dual stationary three-tilt interactions. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:08:09</summary>

````text
<current_time_reminder>It is 2026-12-13 03:08:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:08:19*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 03:08:19 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:08:19</summary>

````text
<current_time_reminder>It is 2026-12-13 03:08:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:08:35*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 03:08:35 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:08:35</summary>

````text
<current_time_reminder>It is 2026-12-13 03:08:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:08:47*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 03:08:47 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:08:47</summary>

````text
<current_time_reminder>It is 2026-12-13 03:08:47 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:09:00</summary>

**Exploring geodesic pairing**

</details>

*Tool call — 2026-12-13 03:09:03*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Idea: for independent terminal G,H but common F, Dijkstra label shift based solely two starts and lag can transfer both minima pairs min(F_i^G,F_j^G+c) and min(F_i^H,F_j^H+c) simultaneously. Mixed derivative wrt lag gives weighted joint near-tie between D_G=F_i^G−F_j^G and D_H analogous. D_G−D_H conditional profile differences. If terminal Y's coincide, D differences equal on a neighborhood? 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:09:03</summary>

````text
<current_time_reminder>It is 2026-12-13 03:09:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:09:15*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 03:09:15 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:09:15</summary>

````text
<current_time_reminder>It is 2026-12-13 03:09:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:09:32*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Book cut at y=a: compete min_{y≤a} F+G vs min_{y≥a} F+H with lag c. Always meet at terminal of F, outward shift moving G independent field gives integral change ≈tie density. Move a,b boundaries to gaps and overlap. Interested in mixed derivative wrt both cut locations, which counts Y_G,Y_H at boundary (collision), or E(minleft−minright). 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:09:32</summary>

````text
<current_time_reminder>It is 2026-12-13 03:09:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:09:41*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 03:09:41 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:09:41</summary>

````text
<current_time_reminder>It is 2026-12-13 03:09:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:09:53*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 03:09:53 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:09:53</summary>

````text
<current_time_reminder>It is 2026-12-13 03:09:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:10:02*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Look at determinant again. Goal E det(gradA,gradB)=Δ²(v_B−v_A) ≤ C Δ³. Here A,B adjacent differences of tilted stationary profiles. At fixed slab, spatial increments nonnegative. Temporal current via conservation. Need bound local velocities via one-point moment, use relative flux at spacing r. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:10:02</summary>

````text
<current_time_reminder>It is 2026-12-13 03:10:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:10:15</summary>

**Coupling stationary profiles**

</details>

*Tool call — 2026-12-13 03:10:15*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 03:10:15 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:10:15</summary>

````text
<current_time_reminder>It is 2026-12-13 03:10:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:10:26*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 03:10:26 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:10:27</summary>

````text
<current_time_reminder>It is 2026-12-13 03:10:27 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:10:49</summary>

**Testing isotropic embeddings**

**Testing correlated trial fields**

**Testing tilted gradient bounds**

</details>

*Tool call — 2026-12-13 03:10:55*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Near-term ambitious: improve shape regularity beyond 1/2 via conditional collision lower W^{-1+δ}. E p_i^2 of spatial crossing given past, W=Q², strict gain via repeated local opportunities in past (cheap event near y increases chance path selects). Multi-scale martingale variance or entropy. Need ensure each scale increases E squared mass by fixed factor, not log. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:10:55</summary>

````text
<current_time_reminder>It is 2026-12-13 03:10:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:11:05*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 03:11:05 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:11:05</summary>

````text
<current_time_reminder>It is 2026-12-13 03:11:05 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:11:17</summary>

**Refining the fixed-y bias**

</details>

*Tool call — 2026-12-13 03:11:22*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`KEY: If flat minimum point→all tilted endpoints over length s has mean excess ≥c Q_s (uniform p=g'(t)) then typical random step along long geodesic from time i to i+s has mean excess s/n E(T−μ)=o(Q_s), telescopes even random endpoints. Thus conditionally on geodesic passing vertex y past s-layer flat cost has negative bias c Q_s! Entropy mark based only past, exponential across scales via dyadic disjoint layers or concentration mgf. Gives collision lower exponent gain and C1,.5+ε regularity. Need tilt comparability on both sides (asymmetric flats) or restrict slope interval by typical path, use secant with global tilt adjustment. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:11:22</summary>

````text
<current_time_reminder>It is 2026-12-13 03:11:22 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:11:34</summary>

**Testing flat-endpoint width**

</details>

*Tool call — 2026-12-13 03:11:40*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`BREAKTHROUGH SHAPE DOUBLING! For p=g'(t) flat expected minimum X_n≥0 by strip concatenation (can approximate tilt shape at any slope). Upper positive part E X_+ ≤C R(n,t). If s(g(t')−g(t)−p(t'−t))≤c R(s,t') then R(s,t')≤C R(s,t) by testing t' cheap event prob c giving −cR(s,t') flat. For t' midpoint of u step from t and e=g(t+u)-g(t)-p u, choose sqrt(nu)=Q=δ u/e with δ small; then R(n,t')≥cQ via d_{t'}(u/2) small. Thus R(n,t)≥cQ, d_t(cu)≤C e. Consequence μ=g'' measure one-sided comparability μ([t−c u,t])≤C μ([t,t+u]), uniformly both directions and all scales! Iterate over O(1/c) steps sliding t windows to cover adjacent equal intervals ⇒ true doubling and comparable one-sided d. Also R becomes regular all angular shifts, f limits polynomial two-sided with support. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:11:40</summary>

````text
<current_time_reminder>It is 2026-12-13 03:11:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:11:46*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 03:11:46 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:11:46</summary>

````text
<current_time_reminder>It is 2026-12-13 03:11:46 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:12:05</summary>

**Recording entropy lower bound**

</details>

*Tool call — 2026-12-13 03:12:11*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Need E X_s≥cQ_s uniform for flat tilt true tangent. Idea use two slabs X_{2s}≤2 E X_s−strict gain via alternate path chosen after first slab. If E X_s→0 then every first slab optimizer followed by next X optimum remains near-optimal for almost every future. Costs to nearby displaced endpoint b are continuous (via shape doubling, R grow with time & slopes comparability) with arbitrarily small error. Next slab flat X has nonconstant increments via BK and outward separation or disjoint alternatives. Thus chance of improvement by alternative. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:12:11</summary>

````text
<current_time_reminder>It is 2026-12-13 03:12:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:12:22*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`SOLVED mean: If E X_s/Q_s→0, concatenate k independent s-strip greedy flat optima (independent by stationarity at terminal, vertical adjustment) to X_{ks}. Since E X_{ks}≥0, greedy total minus true X_{ks} nonnegative with o(Q_s) mean fixed k. Variance greedy ≥c k Q_s² from central negative event. But Var X_{ks} ≤C R(ks,t)² ≤ C k^{1−δ} Q_s² via doubling and uniform flat tails, contradiction. Thus E X_s≥cQ_s.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:12:22</summary>

````text
<current_time_reminder>It is 2026-12-13 03:12:22 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:12:37</summary>

**Marking disjoint time annuli**

</details>

*Tool call — 2026-12-13 03:12:48*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Entropy collision strategy d=2: geodesic π, Y_i transverse at first hit column i. Conditional p_i(y)=P(Y_i in width b bin y | edges x<i), b=(log n)^C. Var lower via martingale test ∑_{i,y} p_i(y)∑_{e in next b×C b block} (1_{τ_e≥v}−p); edge covariance ≥c P(e∈π high) for fresh independent given past. Typical all next b-segments near slope t and ≥cb high edges by power regularity global log cutoff, no overlaps issue if i multiples b or all i choose residue for lower at polylog loss. Var≥c/(polylog n) ∑_{i,y}E p_i(y)^2. Need ≥n/W^{1−δ}. 
For all bulk i, scale s∈[n^a,n^{a'}], mark X_s(y) = tilted backward strip min from (i,y) to any in i−s (center cost support). E X_s ≥c Q_s. Along selected crossing Y_i, X_s ≤cost difference along path between first hits i and i−s, up to polylog via ordinary free-strip approximation and b shift; expected average over i ≪Q_s via telescoping with endpoint effects, uniform any s≪n by support global shape and R_n ratio. Thus marks low at selected i,y for many scales. Need KL or rare marks concentration for fixed y, use independent dyadic annuli, couplings. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:12:48</summary>

````text
<current_time_reminder>It is 2026-12-13 03:12:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:13:01*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Need exponential mgf ∑ −X_s(y)/Q_s negative expectation at fixed y for geometric L s_j. Idea penalized annulus mark Z_s=min_b\{X_{s−s/L}(b)+ε Q_l Ψ(b/W_l)\}, l=s/L. E≈positive since inf localized near y via doubling and X spatial modulus, choose ε small and L huge. Then X_s≥Z_s+ min_b[D_l−ε kinetic]. Residual recursively split keeping fractions -> independent annular cell lower variables; need absorb discount via ordinary all-slope deterministic excess. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:13:01</summary>

````text
<current_time_reminder>It is 2026-12-13 03:13:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:13:10*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 03:13:10 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:13:10</summary>

````text
<current_time_reminder>It is 2026-12-13 03:13:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:13:27*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`SOLVED marks via telescoping potentials. For fixed y and past annulus length r=s_j−s_{j−1} (s_0=0), input pos x relative reference at i−s_{j−1}, output z at i−s_j. D_j cost minus true linear support p. Q_j=R(r,t). Main mark G_j=inf_{x,z} (D_j(x,z)/Q_j+M|x|/Q_j²) has E≥c via flat positive mean and equicont of point-to-line under tiny shifts; M fixed huge. Lower for all x,z D_j/Q_j≥−Z_j+c |z|/Q_j²−2c|x|/Q_j² with Eexp(c Z_j)≤C via uniform exponential tails cell estimates. Sum for k with main bound last term: choose L s.t. Q_{j+1}≫M Q_j, penalties at intermediate cancel. Along selected path cost normalized ≥ G_k−∑_{j<k}Q_j/Q_k Z_j−o(1) using all strip segment comparisons polylog. Summing k gives ∑ (G_j−ε Z_j) independent over past annuli for each y. E≥c, exponential mgf ⇒ rare low prob e^−c k. Along selected Y_i mean ≤o(k) ⇒ entropy KL ≥ck using direct Gibbs inequality or sum E p_i log p_i vs uniform n, width W. Need prove uniform exp tails for lower cells via BK amplification under shape doubling; upper via localized caps.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:13:27</summary>

````text
<current_time_reminder>It is 2026-12-13 03:13:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:13:34*

````text
exec
text((await tools.clock__curr_time({})).current_time)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 03:13:34 UTC
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:13:34</summary>

````text
<current_time_reminder>It is 2026-12-13 03:13:34 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:13:54</summary>

**Deriving uniform tail bounds**

**Building BK skeleton paths**

</details>

*Tool call — 2026-12-13 03:14:09*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Tail amplification SOLVED via negative stopping. Want uniform exp tail min_{x in Wcell,y entire} (T−ℓ−c |z−x|/Q)/Q. For k~v, m=floor(s/k)≥m0, R_m W_m. Break self-avoiding path at first exit of centered longitudinal ±m, transverse ±A W_m box OR first cost −ℓ ≤−a R_m, no smaller than −a R_m−O(1) since nonnegative weights. Typical via anchors extending all cells (signed time ±m choose anchors 2m back/forward) centered linear nonnegative, lower ≥c A^p R_m for vertical exit, c m for backward, ≥−a R_m for all endpoints w.h.p. Uniform stretched tails give bad piece prob p small via R_m(1+√A) v², choose a=A^.8 large, A large so good vertical/backward ≥10a R_m. Skeleton label boxes, count (CA)^j choices polynomial k starts. Disjoint paths BK for bad pieces (lower threshold reached or low vertical/back) demands fraction if excessive loss. Good steps count forward ≤k+back+short bad stops, negative costs bounded always. Get prob e^-ck for loss c|y−x|/R_s−C k R_m, hence exp tail v using k~v. Actually sharp n-relative tails I= k when deviation k R(s/k). For k>s/m0 use last m fixed or raw free angular margin bound/negative impossible. Upper via k-step localized chord connectors. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:14:09</summary>

````text
<current_time_reminder>It is 2026-12-13 03:14:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:14:18*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Main mark E G_M≥c via extension by earlier duration τs centered at y to minimizing start |x|≤θτ² W w.h.p. for M large via potential tails. Point→line X_{s+τs}≥c in expectation, cap cost Cτ^ρ Q in probability via cell connectors uniformly, UI from tail estimates, so no spatial continuity proof needed. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:14:18</summary>

````text
<current_time_reminder>It is 2026-12-13 03:14:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:14:21*

````text
exec
await eval(load("otscheck"))(load("otspower"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"ab7b64","wall_time_seconds":1.001918988,"session_id":85712,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:14:23</summary>

````text
<current_time_reminder>It is 2026-12-13 03:14:23 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:14:23</summary>

````text
<command_sessions>running 85712</command_sessions>
````

</details>

*Tool call — 2026-12-13 03:14:26*

````text
exec
text(await tools.write_stdin({session_id:85712,chars:"",yield_time_ms:1000}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"2b9d26","wall_time_seconds":0.000031299,"exit_code":0,"original_token_count":249,"output":"Calendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 8c276b57b665d5f25e1a53d35ff8edaa06edad29ba809dd304ad7a51ed58e7d8; waiting for 6 confirmations\nCalendar https://alice.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T03:14:23+00:00\",\n \"manifest_sha256\": \"573ae4cac70c72fa76ad3c7d0d30019c01d645115c3deb2694cf2d6ddab7e82f\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:14:26</summary>

````text
<current_time_reminder>It is 2026-12-13 03:14:26 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:14:26</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

#### Astra — 2026-12-13 03:14:35 UTC

The matching estimate has a useful consequence. A cheap crossing in a nearby direction gives a competitor for the original tilted problem. This bounds how differently the shape can bend on the two sides of a slope. I’m using that comparison to test whether the regularity exponent can go strictly above \(1/2\).

*Tool call — 2026-12-13 03:14:54*

````text
exec
await eval(load("epfile"))('checks/collision2.md',String.raw`Need extend intrinsic to |t|≤2 by swap n'=[n|t|], t'=1/|t|, |[n'/|t|]−n|=0 for |t|>1, d reciprocal via scales §2. Use proved upper tails strip negligible etc. KL telescope average ∑_{i≥smax}^{n−b} E∑_{j≤k}(cost_i−cost_{i−s_j})/Q_j ≤ o(n k), since expectation cumulative ≤C Q_n at all first hits by split and free flat lower E≥−CQ(r) from exp tails; Q_n/Q_j≤C√(n/s_j). For fixed bin center y normalized, independent over j past annulus D_j, Z_j and G_j. W=Q_n². Restrict |Y_i−t i|≤ W n^δ via probability 1−n^{-A} using lower indicator all starts fixed cell support and endpoint. Or fixed C W with probability .99, residual huge mark bias, use n^δ. KL Gibbs E_{env}∑ p log p vs N≤W n^δ gives Jensen ∑E p²≥e^{c k}/(W n^δ) for k=c' log n ⇒ improve power. Covariance lower sum i spaced b or overlap b. 
New paper regularity.tex planned proof doubling, sharp tails, past collision gain χ≥.25+θ, C1,.5+ε. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:14:54</summary>

````text
<current_time_reminder>It is 2026-12-13 03:14:54 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:15:05</summary>

**Refining exponential-tail proof**

</details>

*Tool call — 2026-12-13 03:15:35*

````text
exec
let s=await eval(load("readEP"))("intrinsic.tex")
s=s.slice(0,s.indexOf("\\title")).replace("The fluctuation scale from a single second difference","Curvature and conditional crossings").replace("The fluctuation scale from a single second difference","Curvature and conditional crossings")
s+=String.raw`\newcommand{\HH}{\mathcal H}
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

On the unoriented edges of the square lattice take independent nonnegative weights of common law~$\nu$ with essential infimum~$\Tmin$. Write~$T$ for passage time, $\mu$ for the time constant and~$g(t)=\mu(1,t)$. We assume
\begin{equation}\tag{U}\label{U}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\Tmin=0,\\
  \nu(\{\Tmin\})<\vec p_c &\text{if }\Tmin>0 ,
 \end{cases}
\end{equation}
where the thresholds are for ordinary and oriented bond percolation, and
\begin{equation}\tag{S}\label{S}
 \text{the unit ball of }\mu\text{ is strictly convex}.
\end{equation}
These assumptions hold for every law with an exponential moment and~$\nu(\{\Tmin\})<1/2$, using the strict convexity theorem of Armstrong and Bou-Rabee~\cite[Theorem~D]{ABG}. All exponents and constants below can depend on the law. Lengths of physical displacements are Euclidean unless otherwise specified. The problem of conditional collisions is motivated by~\cite{AB1}, and the dependence on curvature by~\cite{AB2}.

\begin{thm}\label{main}
Assume~\eqref{U} and~\eqref{S}. There are~$\epsilon>0$, $c_1>0$, and~$C<\infty$ such that
\begin{align}
 c_1 |z|^{1/4+\epsilon}\le\sd T(0,z)&\le C |z|^{1/2-\epsilon}
     \qquad(z\in\Z^2\setminus\{0\}),\label{fluc}\\
 \mu\big|_{\mathbb S^1}&\in C^{1,1/2+\epsilon}.\label{shape}
\end{align}
The measure~$\sigma=\diff g'$ has comparable masses on adjacent intervals of equal length in~$[-3/2,3/2]$. In particular it is doubling on this chart.
\end{thm}

Define as in~\cite{int}
\[
 d_t(u)=\tfrac12(g(t+u)+g(t-u))-g(t),\qquad
 s d_t(R(s,t)^2/s)=R(s,t)>0,\qquad W(s,t)=R(s,t)^2
 \quad(s\ge1).
\]
We write~$Q_s=R(s,t)$, $W_s=W(s,t)$ at a fixed~$t$ and~$[x]$ for nearest integer rounding.

Fix~$|t|\le1$ and a measurably chosen self-avoiding geodesic from zero to~$(n,[nt])$. Let~$Y_i$ be its height at the first visit to column~$i$, and~$\mathcal F_i$ the sigma field of all edges with both endpoints in~$\{x_1\le i\}$. Define
\[
 p_i(y)=\PP(Y_i=y\mid \mathcal F_i),\qquad
 \mathcal I_n=[n/3,2n/3]\cap\Z .
\]
Thus~$\E\sum_y p_i(y)^2$ is the probability of equality of the two heights when one keeps the weights in~$\mathcal F_i$ and resamples all the others independently.

\begin{thm}\label{collision}
Under the same assumptions, for some~$\theta>0$ and all sufficiently large~$n$, uniformly in~$|t|\le1$,
\begin{equation}\label{coll}
 \frac1{|\mathcal I_n|}\sum_{i\in\mathcal I_n}\E\sum_y p_i(y)^2
       \ \ge\ c_1 n^\theta / W_n.
\end{equation}
\end{thm}

The scale~$W_n$ is the transverse width in the localization estimate of~\cite{int}. Uniform sampling in a window of this width would give a coincidence probability of order~$1/W_n$. The factor~$n^\theta$ is obtained by testing at a geometric sequence of lengths in the past. It is not expected to be sharp.

\paragraph{Strategy.}
Take a passage time from a point on one face of a strip to the opposite face, subtracting a supporting linear form from the cost. The mean is nonnegative by concatenation. A negative trial in a nearby direction from~\cite{int} then bounds how sharply the shape can bend on one side compared to the other. We deduce doubling, along with uniform control of costs to the entire opposite face. Next we show that the mean of this minimum has to be positive by an amount comparable with the fluctuation scale.

Given a putative crossing point, divide the past into a sequence of strips growing geometrically in width. For each of these strips we construct a cost with a soft constraint on its starting position. A weighted sum of these costs bounds from below the costs of geodesic segments traced back from the putative crossing. A correction at each smaller scale pays for using the wrong starting point. The corrected variables are independent across the strips and their means stay uniformly positive in their respective units. At the true crossing, however, the sum is small in expectation when averaged over the column, by cancellation of the segment costs. An entropy estimate makes this a lower bound on the collision probability. We finish by testing the variance with weighted sums of local edge variables.
`
await eval(load("epfile"))('regularity.tex',s,">")
store("regn",`async t=>await eval(load("epfile"))("regularity.tex",t)`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:15:36</summary>

````text
<current_time_reminder>It is 2026-12-13 03:15:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:16:29*

````text
exec
await eval(load("regn"))(String.raw`
\section{Doubling from a comparison with a tilted minimum}\label{doubling}

\subsection{Inputs}
By~\cite[Theorems~A and~B]{int}, for~$|t|\le1$ and~$T_{n,t}=T(0,(n,[nt]))$,
\begin{align}
 c_1 Q_n\le \sd T_{n,t}&\le C Q_n,\qquad
 \PP(T_{n,t}<n g(t)-c_1 Q_n)\ge c_1,\label{neg}\\
 \PP(|T_{n,t}-ng(t)|>C x^2 Q_n)&\le e^{-x}\qquad(x\ge1),\label{prior}\\
 c_1(s/r)^{1/10}\le Q_s/Q_r&\le (s/r)^{1/2}\qquad(s\ge r\ge1),\label{time}\\
 c_1 s^{1/4}\le Q_s&\le C s^{1/2-\xi}\label{power}
\end{align}
for some~$\xi>0$, using~\cite[Theorem~B]{pow} also. We use the estimates on real lengths for scales and sufficiently large integral lengths for the probability statements. Also~$\mu$ is~$C^{1,1/2}$ on the unit circle by~\cite{int}. For~$|t|,|t'|\le2$,
\begin{equation}\label{shift}
 R(s,t')\le C\big(R(s,t)+\sqrt{s|t'-t|}\big)
\end{equation}
by~\cite[Section~2]{sc}. Estimates~\eqref{neg}--\eqref{power} also hold on~$|t|\le2$ with adjusted constants. For~$1<|t|\le2$ use the symmetry interchanging the axes and take~$s'=[s|t|]$, $t'=1/|t|$, after reflection. At integer~$s$ we have~$[s't']=s$, and~$s'g(t')=s g(t)+O(1)$. The scales at~$(s,t)$ and~$(s',t')$ are comparable by~\cite[Section~2]{sc}, using the same reciprocal slope comparison there for~$R$ and the upper ratio in~\eqref{time}. This proves the claimed extension.

As in~\cite{int}, denote the distance in the strip~$[0,n]\times\R$ with the vertical edges on its faces omitted by~$d$. For endpoints on opposite faces with physical slope of absolute value at most two,
\begin{equation}\label{free}
 0\le d(x,y)-T(x,y)\le C(\log n)^C
\end{equation}
except with probability smaller than any inverse power of~$n$. The comparison holds for all bounded slope ranges with constants depending on the range, by the same proof in~\cite[Section~3]{pow} using the lower bound on the first component of the unit direction there. We also use the ordinary estimates of~\cite[Section~2]{pow}, in particular
\begin{align}
 0\le \E T(0,z)-\mu(z)&\le C\sqrt{|z|}\log(2+|z|),\nonumber\\
 \PP\big(|T(0,z)-\E T(0,z)|>C(\sqrt{|z|v}+v)\big)&\le e^{-v}\quad(v\ge1)
 \label{ordinary}
\end{align}
for nonzero~$z$, the exponential length bound from a fixed vertex for self-avoiding paths of small cost per edge, and the exponential upper bound for sums on prescribed paths.

\subsection{Comparison of the two sides}
Write
\[
 b_t=g'(t),\qquad \ell_t(z)=(g(t)-b_t t)z_1+b_t z_2,\qquad
 e_t(v)=g(t+v)-g(t)-b_t v .
\]
On~$|t|\le 7/4$ we have~$|b_t|\le\mu(e_2)-\kappa$ for some~$\kappa>0$ by strict convexity. Let
\begin{equation}\label{flat}
 X_n=\min_{y\in\Z}\{d(0,(n,y))-\ell_t(n,y)\}.
\end{equation}
Variants starting at other sites use the same subtraction of~$\ell_t$ of the displacement. Integer translation gives them the same law. Reversing the strip and both coordinates gives the same estimates when tracing back from a point on the later face and subtracting~$\ell_t$ with the displacement still taken in the forward direction.

The minimum in~\eqref{flat} exists almost surely and its value and the chosen endpoint have all moments, by~\eqref{ordinary}, a prescribed competitor and the strict gap in~$|b_t|$. We have
\begin{equation}\label{flatmean}
 0\le \E X_n,\qquad \E (X_n)_+\le C Q_n .
\end{equation}
For the lower bound, concatenate greedy optimizers in~$k$ independent consecutive strips, each time starting at the previous endpoint. Reduced costs and displacements of the steps are independent with the same law. By the law of large numbers the endpoints divided by~$k$ converge almost surely to a vector with first coordinate~$n$. The free lower bound~\eqref{ordinary}, applied on a linearly growing box and using Borel--Cantelli, bounds the lower limit of the total reduced cost divided by~$k$ by the norm of this vector minus its supporting form, which is nonnegative. The upper bound follows by the rounded central endpoint, \eqref{prior}, \eqref{free}, and the prescribed path second moment on the exceptional event.

\begin{lemma}\label{short}
There are~$\delta_0>0$ and~$C<\infty$ such that
\begin{equation}\label{shortmass}
 \sigma([t-\delta_0 u,t])\le C\sigma([t,t+u]),\qquad
 \sigma([t,t+\delta_0 u])\le C\sigma([t-u,t])
\end{equation}
for~$|t|\le7/4$ and all sufficiently small~$u>0$.
\end{lemma}

\begin{proof}
Prove the first inequality and reflect for the other. Let~$e=e_t(u)>0$, $t'=t+u/2$. For a small fixed~$\delta>0$ set
\[
 n=\lceil \delta^2 u/e^2\rceil,\qquad H=\sqrt{nu}.
\]
Uniform differentiability gives~$e/u\to0$, hence~$n,H\to\infty$ uniformly. Since~$e_t$ is nonnegative and convex, $d_{t'}(u/2)\le e/2$. Thus
\[
 n d_{t'}(u/2)\le ne/2\le\delta H
\]
for small~$u$. Testing~$H/\sqrt2$ in the scale equation gives~$R(n,t')\ge H/\sqrt2$ for small~$\delta$. By~\eqref{neg} and~\eqref{free}, with probability at least~$c_1$,
\[
 X_n\le n e_t(u/2)-c_2 R(n,t')+O(1)
      \le -c_3 H .
\]
Here we choose~$\delta$ small enough using~$n e\le 2\delta H$, and the constants in~\eqref{neg} are uniform. By~\eqref{flatmean}, $R(n,t)\ge c_4 H$. Hence for a fixed sufficiently small~$a>0$, testing~$\sqrt a H$ in the scale equation at~$t$ gives
\[
 d_t(au)\le \sqrt a H/n\le C e .
\]
Consequently~$e_t(-au)\le 2C e$. The second half of the integration outwards on~$[t-au,t]$ bounds~$e_t(-au)$ below by~$(au/2)\sigma([t-au/2,t])$, while~$e\le u\sigma([t,t+u])$. This proves the assertion.
\end{proof}

For adjacent intervals of length~$u$ with common point~$t$, the first inequality in~\eqref{shortmass} controls the first~$\delta_0 u$ of the interval on the left by the mass of the right interval. Then move the common point left by~$\delta_0u$ and use the same inequality with the same~$u$. The right interval in the new comparison is contained in the union already controlled. After at most~$\lceil1/\delta_0\rceil$ steps the whole left interval has been covered. The reverse bound follows in the other direction. This proves the comparability in Theorem~\ref{main} on the stated chart, first for small
… [1292 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:16:30</summary>

````text
<current_time_reminder>It is 2026-12-13 03:16:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:17:25*

````text
exec
await eval(load("regn"))(String.raw`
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
outside probability~$C e^{-v}$ for~$v\ge1$, for~$m$ sufficiently large depending on~$a$. The same holds for connections to a later anchor. Here~$\theta_0>0$ is a fixed small constant. The change to~$\ell_t$ from the central secant used in that estimate costs at most~$C a+O(1/Q_m)$ on these connections. Recall that~\eqref{connection} follows by using the nested dyadic squares and~\eqref{pointtest} at parameter~$v+C_1(j+1)$ for the~$O(4^{j+1})$ pairs at depth~$j$. For strip costs between two faces use also~\eqref{free}, at an extra failure probability tending to zero. For any fixed bounded positive~$a>1$ the same conclusion with a changed constant follows either by subdivision or by taking length~$[am]$ as reference and using~\eqref{scaleexp}.

\begin{lemma}\label{local}
Take a large fixed~$D$, set~$a=D^{4/5}$, and choose~$m$ sufficiently large depending on~$D$. Partition the scaled plane into cells of a fixed small side~$\theta_1>0$. For any starting cell, consider all pairs with first point there and displacement satisfying~$|r|\le1$, $|x|\le D+1$. Except with probability~$\le C\exp(-c_1 D^{c_2})$, all the free costs for those displacements are at least~$-a/2$ in reduced units. When~$|x|\ge D$ or~$r=-1$ they are at least~$20a$.
\end{lemma}

\begin{proof}
Cover both endpoint cells by squares as in~\eqref{connection}, using anchors two units before and after the respective squares. The possible second points use~$O(D)$ cells, and the number of anchors per cell is bounded by an absolute constant. By triangle inequality and the connection estimates, all the costs are bounded below by the reduced norm of the anchor displacement minus~$C v^2(1+\sqrt D)$, using~\eqref{pointtest}. Indeed the anchor time lies between~$2$ and~$6$ and the transverse displacement changes by~$O(1)$. For fixed~$D$ all slopes in these comparisons lie in the needed neighborhood for large~$m$. Take~$v=D^{1/10}$. The error is then~$O(D^{7/10})$, and the anchor norm after reduction is nonnegative, at least~$c_1 D^{p_0}$ for~$|x|\ge D$. The failure probability is as stated by a union bound. Finally if~$r=-1$, nonnegativity of the raw costs gives a reduced lower bound of~$(mg(t)-C(D+1)W_m)/Q_m$, tending uniformly to infinity by~\eqref{power}. This proves the lemma.
\end{proof}

\begin{proof}[Proof of Proposition~\ref{low}]
It suffices to treat a self-avoiding path witnessing failure. Fix a large~$D$ as in Lemma~\ref{local}, then take~$m=\lfloor s/k\rfloor$ at least a sufficiently large fixed~$m_0$. Cut the path successively at the first of the following from the last cut, using the units~$m,W_m,Q_m$.
\begin{enumerate}
\item The absolute time displacement reaches~$1$ or the absolute transverse displacement reaches or exceeds~$D$.
\item The reduced cost accumulated since the last cut is at most~$-a$.
\item The path ends.
\end{enumerate}
The test stops at vertices. A single edge changes the transverse position by at most~$2/W_m$. Since the raw weights are nonnegative, every piece has reduced cost at least~$-a-C/Q_m\ge-2a$. Call a piece bad if its reduced cost is at most~$-a$ or if it exits transversely or at time~$-1$ with reduced cost below~$10a$. A given bad piece certifies a decreasing event of probability at most~$C e^{-c_1 D^{c_2}}$ for its starting cell, by Lemma~\ref{local}. For the first alternative just require a path of the indicated low cost between allowed endpoints. The first-hit and previous cost conditions need not be imposed. For the other alternative require the indicated endpoints and upper threshold. Witnesses on different pieces use disjoint edges.

Write~$j$ for the number of pieces, $b$ for the number of bad pieces and~$g$ for the number of good transverse or backw
… [2183 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:17:25</summary>

````text
<current_time_reminder>It is 2026-12-13 03:17:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:18:14*

````text
exec
await eval(load("regn"))(String.raw`
\section{Positive mean cost to a free endpoint}\label{positive}

\begin{prop}\label{mean}
There are~$c_1,C>0$ such that uniformly in the chosen slopes and all sufficiently large~$s$,
\begin{equation}\label{meanbound}
 \E X_s\ge c_1 Q_s,\qquad \E |X_s|^4\le C Q_s^4 .
\end{equation}
\end{prop}

\begin{proof}
The moment bound follows from~\eqref{exp} for negative costs, and from~\eqref{prior}, \eqref{free} and the prescribed path moments on exceptions for the upper tail. Also~$\Var X_s\ge c_2 Q_s^2$ by~\eqref{neg}, \eqref{free} and~\eqref{flatmean}. Suppose~$\E X_s/Q_s\to0$ along a sequence. For each fixed integer~$k$ concatenate greedy crossings of~$k$ successive independent strips of length~$s$. The sum~$H$ of their reduced costs has the law of a sum of~$k$ independent copies of~$X_s$, by translation invariance conditionally on the previous strips. We have
\[
 0\le H-X_{ks},\qquad \E(H-X_{ks})\le k\E X_s=o(Q_s)
\]
for fixed~$k$, by~\eqref{flatmean}. By the moment bound and~\eqref{scaleexp}, the difference divided by~$Q_s$ has bounded fourth moment at each fixed~$k$, so tends to zero in~$L^2$. Therefore
\[
 c_2 k\le\liminf\frac{\Var X_{ks}}{Q_s^2}\le C k^{2\beta_1}.
\]
Taking~$k$ large contradicts~$\beta_1<1/2$. This gives the positive lower bound.
\end{proof}

We will apply this result in disjoint strips in the past of a column. State the next estimates in either time orientation, subtracting~$\ell_t$ of the forward displacement. Fix a reference line of slope~$t$ and denote by~$x,z$ the physical transverse offsets of the two vertices from this line, in traversal order. The grids of offsets need not contain zero. Write~$D_s(x,z)$ for the strip distance minus the linear subtraction. For a fixed number~$M>0$ let
\begin{equation}\label{mark}
 G_s=\inf_{x,z}\left\{D_s(x,z)/Q_s+M |x|/W_s\right\}.
\end{equation}
There are~$a_0>0$ and a nonnegative variable~$Z_s$ of this strip such that, simultaneously,
\begin{equation}\label{correct}
 D_s(x,z)/Q_s\ge -Z_s+a_0 |z|/W_s-2a_0|x|/W_s,\qquad
 \E\exp(c_1 Z_s)\le C .
\end{equation}
To see this apply~\eqref{exp} to each starting interval~$[i W_s,(i+1)W_s]$ with parameter~$v+\epsilon_* |i|$. The inequalities then hold simultaneously except with probability~$C e^{-c_1 v}$, since~$\sum_i e^{-c_1\epsilon_*|i|}<\infty$. Use~$|z-x|\ge |z|-|x|$ and take~$\epsilon_*$ sufficiently small. One can define~$Z_s$ as the positive part of the largest deficit in~\eqref{correct}. This depends only on the indicated strip since the strip costs dominate the free costs.

\begin{lemma}\label{soft}
For some fixed sufficiently large~$M$ in~\eqref{mark}, uniformly for large~$s$ and all reference lines,
\begin{equation}\label{Gmean}
 \E G_s\ge c_2>0,\qquad \E |G_s|^2\le C,\qquad G_s\ge -Z_s .
\end{equation}
\end{lemma}

\begin{proof}
Take~$M>2a_0+1$. Then~\eqref{correct} gives the last bound, existence of a minimizing pair and
\[
 (M-2a_0)|x|/W_s\le G_s+Z_s
\]
for every minimizing initial offset~$x$. The positive part is controlled by choosing the starting site nearest the reference line and using~\eqref{meanbound}, with a penalty at most~$M/W_s$. Thus the second moment is bounded uniformly in~$M$ for~$s$ sufficiently large depending on~$M$.

Prepend a strip of length~$r=[\delta s]$, for a small fixed~$\delta>0$. Use the site nearest the extended reference line as the new start. If~$|x|\le c_3\delta W_s$ with~$c_3$ sufficiently small, the starting point in the original strip can be reached from this site at cost minus the supporting form at most~$C\delta^{1/10} v^2 Q_s$ by~\eqref{connection}, with failure probability at most~$C e^{-v}+o(1)$ simultaneously over these starting points. Use strip costs in this bound. A path from the new start to the final face via the minimizing pair gives
\[
 X_{s+r}/Q_s\le G_s+C\delta^{1/10}v^2
\]
on this event and the indicated location condition, since we can omit the nonnegative penalty. For any small probability tolerance choose~$v$ large, then~$\delta$ small and finally~$M$ large so the two failures have probability below the tolerance for all large~$s$. The exceptional contribution to the mean comparison is bounded by a constant times the square root of the tolerance, by~\eqref{meanbound}, \eqref{time} and the second moment just established. Since~$\E X_{s+r}/Q_s\ge c_1$, this proves the first assertion by those choices.
\end{proof}

\section{Testing a proposed crossing from its past}\label{history}

Fix an integer~$L$ sufficiently large in terms of~$M$ and the law. Use lengths
\[
 s_0=0,\qquad s_j=L^{j-1}\lceil n^{1/4}\rceil
       \quad(1\le j\le k),\qquad r_j=s_j-s_{j-1},
\]
where~$k$ is maximal with~$s_k\le n^{1/2}$. In particular~$k\ge c_L\log n$ for large~$n$. Set~$q_j=Q_{r_j}$ and~$w_j=q_j^2$. For~$i\in\mathcal I_n$ and a proposed crossing height~$y\in\Z$, use the reference line through~$(i,y)$ of slope~$t$. In the strip from column~$i-s_{j-1}$ back to column~$i-s_j$ use~$G_j,Z_j$ of~\eqref{mark}--\eqref{correct} at length~$r_j$ in this traversal order. They are functions of~$\mathcal F_i$ and for fixed~$i,y$ the pairs are independent as~$j$ varies. We use both bounds
\begin{align}
 D_{r_j}(x,z)&\ge q_j G_j-M |x|/q_j,\label{outer}\\
 D_{r_j}(x,z)&\ge -q_j Z_j+a_0|z|/q_j-2a_0|x|/q_j .\label{inner}
\end{align}

By~\eqref{time} take~$L$ so large that for all~$j<k$,
\[
 q_{j+1}/q_j\ge (M+2a_0)/a_0,\qquad
 \sum_{l>j} q_j/q_l\le \epsilon_0
\]
for a sufficiently small fixed~$\epsilon_0>0$. For any offsets~$x_0,\ldots,x_k$ at these successive cuts with~$x_0=0$, apply~\eqref{outer} to the last step of the first~$l$ steps and~\eqref{inner} to all its predecessors. The coefficients of the intermediate absolute offsets in the resulting lower bound are nonnegative. Hence
\begin{align}
 \sum_{l=1}^k \frac{1}{q_l}\sum_{j=1}^l D_{r_j}(x_{j-1},x_j)
 &\ge\sum_{l=1}^k\left(G_l-\sum_{j<l}\frac{q_j}{q_l}Z_j\right)\nonumber\\
 &\ge H_i(y),\qquad
 H_i(y)=\sum_{j=1}^k (G_j-\epsilon_0 Z_j).
 \label{historyineq}
\end{ali
… [707 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:18:14</summary>

````text
<current_time_reminder>It is 2026-12-13 03:18:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:18:50*

````text
exec
await eval(load("regn"))(String.raw`
\subsection{Cancellation on a geodesic}

Write~$\pi$ for the chosen geodesic and~$A_j$ for the cost on it up to its first hit of column~$j$ minus~$\ell_t(j,Y_j)$. Use~$A_0=0$. Uniformly for~$0\le j\le n$,
\begin{equation}\label{part}
 |\E A_j|\le C Q_n\qquad (0<j<n).
\end{equation}
For an interior column the lower bound follows from~\eqref{exp} applied from the initial vertex. For the upper bound apply it to the remaining portion ending at the prescribed final vertex with length~$n-j$, using also~\eqref{prior} for the full cost. The linear terms cancel up to the endpoint rounding and~$Q_j,Q_{n-j}\le Q_n$.

Fix a small~$\eta_0>0$ to be chosen later and write
\[
 \mathcal Y_i=\{y\in\Z:|y-ti|\le n^{\eta_0} W_n\}.
\]
Uniformly for the indices in~$\mathcal I_n$, $Y_i\notin\mathcal Y_i$ has probability smaller than any inverse power of~$n$. In fact~\eqref{exp} at the two ends gives, except with probability~$C e^{-c_1 v}$,
\[
 T_{n,t}-\ell_t(n,[nt])\ge
    c_2 |Y_i-ti|/Q_n-C v Q_n .
\]
Compare with~\eqref{prior} and use~$v$ a sufficiently small multiple of~$n^{\eta_0/2}$.

We record the geometric fact needed in this and the next section. For some sufficiently large~$D_0$, except with probability smaller than any inverse power of~$n$, the path stays within distance~$C n$ of zero and every displacement along it of length at least~$(\log n)^{D_0}$, oriented in path order, has direction within~$o(1)$ of~$(1,t)/|(1,t)|$. Indeed the first assertion follows from~\eqref{ordinary} and the length bound. Impose the local free tests of~\cite[Section~3]{pow} with relative accuracy~$r^{-1/10}$ at all dyadic scales above~$(\log n)^{D_0}/10$ at all vertices of this box. The exponential bounds there give the required failure probability. At any vertex on the path the displacement to or from another vertex at distance at least~$n/3$ has norm minus support~$o(n)$ by the global cost comparison and the free lower tests on the other pieces, giving the direction by strict convexity. At smaller radii at least one side of the vertex reaches~$n/2$. Compare supporting vectors on this side at successive doubled radii using the triangle excess~$O(r^{9/10})$, then compare with displacements on the other side at comparable distances. By~\cite[Section~3]{pow} each change is~$O(r^{-1/50})$, summable, and the map from a direction to its supporting vector has a uniformly continuous inverse. This proves the fact, with no restriction that the geodesic be directed.

For a fixed~$i$, use the actual first hits at~$i,i-s_1,\ldots,i-s_k$ as the successive positions for~\eqref{historyineq}, tracing backwards along~$\pi$. Their consecutive longitudinal distances are at least~$n^{1/4}$, and their slopes in the forward orientation have absolute value at most two on the event just described. Therefore by~\eqref{free}, simultaneously for the polynomially many possible pairs, the strip costs are at most the free costs plus~$C(\log n)^C$, with an additional exceptional probability smaller than any inverse power. The geodesic subpaths realize the free costs. We obtain
\begin{equation}\label{testpath}
 H_i(Y_i)\le\sum_{l=1}^k (A_i-A_{i-s_l})/q_l+o(1),
\end{equation}
since~$q_l\ge c_1 n^{1/16}$ by~\eqref{power}. This estimate holds on the indicated high-probability event.

It follows that
\begin{equation}\label{smallhistory}
 \frac1{|\mathcal I_n|}\sum_{i\in\mathcal I_n}
 \E\big[\one_{\{Y_i\in\mathcal Y_i\}} H_i(Y_i)\big]\le o(k).
\end{equation}
For the exceptional contribution on the left use~$\E H_i(y)^2\le C k^2$ and the polynomial number of heights in~$\mathcal Y_i$. On the right each~$A_j$ has polynomial second moment, by comparison with the prescribed path cost for the full cost and the exponential bound on excessive path radius. Thus we can take unrestricted expectations there. For each fixed~$l$, cancellation of the sum in~$i$ leaves at most~$2s_l$ terms of expectation bounded by~\eqref{part}. After averaging and dividing by~$q_l$ the total bound is
\[
 C \sum_{l=1}^k\frac{s_l Q_n}{n q_l}
 \le C\sum_{l=1}^k\sqrt{s_l/n}=o(1)
\]
by~\eqref{time}. This proves~\eqref{smallhistory}.

\subsection{The conditional collision bound}

\begin{proof}[Proof of Theorem~\ref{collision}]
Use the finite reference measure consisting of the ordinary probability law on environments, the uniform law on~$i\in\mathcal I_n$, and counting measure on~$y\in\mathcal Y_i$. Write its integral as~$\int$. On this space let~$p=p_i(y)$ and~$H=H_i(y)$. Then
\[
 a_n=\int p=1-o(1),\qquad
 \int pH\le o(k),\qquad \int e^{-\lambda H}\le C n^{\eta_0} W_n e^{-\gamma k}.
\]
Here the second assertion uses~\eqref{smallhistory} and the past measurability of~$H$, and the third uses~\eqref{mgf}. With~$f=p/a_n$ a probability density, Jensen's inequality twice gives
\[
 \log\int f^2\ \ge\ \int f\log f
 \ \ge\ -\lambda \int fH-\log\int e^{-\lambda H}.
\]
For the last inequality apply concavity of the logarithm to~$e^{-\lambda H}/f$ on~$\{f>0\}$ under density~$f$. Thus
\begin{equation}\label{trunc}
 \frac1{|\mathcal I_n|}\sum_{i\in\mathcal I_n}\ \sum_{y\in\mathcal Y_i}
        \E p_i(y)^2\ge c_1 W_n^{-1} n^{-\eta_0}\exp(\gamma k-o(k)).
\end{equation}
Take~$\eta_0$ sufficiently small after fixing~$L,\gamma$, using~$k\ge c_L\log n$ with~$c_L>0$. This proves~\eqref{coll}, including the restriction to~$\mathcal Y_i$.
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

<details><summary>Context added by the Codex harness — 2026-12-13 03:21:14</summary>

````text
<current_time_reminder>It is 2026-12-13 03:21:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:21:16*

````text
exec
text(load("ep"));text(load("epedit"));text(load("regn"));text(load("otscheck"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)}
async(p,trans)=>{let r=await tools.exec_command({cmd:"cat "+p,workdir:"/home/scott/FPP-exponents/endpoint",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load("epfile"))(p,s.trimEnd(),">")}
async t=>await eval(load("epfile"))("regularity.tex",t)
async(d=load("otsbase"),upgrade=true)=>{let r=await tools.exec_command({cmd:`set -eu; cd /home/scott/FPP-exponents/endpoint; d=${d}
${upgrade?`if [ ! -f "$d/verified.json" ]; then
 (cd "$d"; if [ ! -d pending-original ];then mkdir pending-original; cp -p *.ots pending-original/; fi
 if test -f SHA256SUMS.ots.bak; then mkdir -p backup; for f in *.ots.bak; do mv "$f" "backup/$f.$(date -u +%s)";done;fi
 ../../checks/ots-env/bin/ots --cache ../../checks/ots-cache upgrade SHA256SUMS.ots *.pdf.ots *.tex.ots > upgrade.txt 2>&1 || true; head -10 upgrade.txt)
fi`:""}
checks/ots-env/bin/python checks/verify_receipts.py "$d"`,yield_time_ms:1000});text(r)}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:21:16</summary>

````text
<current_time_reminder>It is 2026-12-13 03:21:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:21:18*

````text
exec
await eval(load("ep"))("cat regularity.tex")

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
\hypersetup{pdftitle={Curvature and conditional crossings}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Curvature and conditional crossings}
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
\author{\normalsize Research draft \quad\t
… [32207 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:21:18</summary>

````text
<current_time_reminder>It is 2026-12-13 03:21:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:21:22*

````text
exec
await eval(load("ep"))("tail -92 scales.tex; tail -50 intrinsic.tex; tail -40 checks/collision2.md; head -n 50 checks/stamps.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


\begin{proof}[Proof of Theorem~\ref{main}]
First suppose~$Q/w\to0$. Use the penalties~\eqref{sympen}. Put two cuts at longitudinal distances~$s=\lfloor\tau n\rfloor$ from either end of the chord, for small fixed~$\tau>0$. The full longitudinal length~$n$ is integral since~$(n,nt)$ is a lattice vector. Apply~\eqref{moll} in the middle strip with~$N=n-2s$ and the two centers on the reference chord. Rounding the initial reference height has only the~$O(1/w)$ common translation effect above. From tightness and~\eqref{value}, for fixed~$M,\lambda,\tau$ the reduced cost between the selected endpoints is at most~$2M\lambda+o_{\PP}(1)$ in the sense that the positive part of its excess tends to zero in probability. This follows by taking a subsequence for any alleged violation and using Proposition~\ref{balance}.

Fix a small probability tolerance~$\epsilon_0>0$. By~\eqref{collapse}, for any fixed~$\tau$ we may take~$M$ sufficiently large and then~$\lambda$ sufficiently small so both endpoints are within transverse distance~$\theta\tau/8$ of the reference chord in~\eqref{coords} with probability at least~$1-\epsilon_0$ for large~$n$. Here~$\theta$ is fixed as in Lemma~\ref{connect}. The quantity~$2M\lambda$ can be made arbitrarily small. Connect these endpoints to the original ones by two free paths. By~\eqref{coords} both selected endpoints lie in the squares of Lemma~\ref{connect} in the scaled coordinates with~$a=s/n$. The lemma bounds the sum of their reduced connection costs by
\[
 C\theta\tau+C\tau^\rho B_*(v_0/x)
\]
outside probability~$C e^{-v_0}$. Take~$v_0$ large in terms of~$\epsilon_0$ and~$\tau$ sufficiently small before fixing~$M,\lambda$ as above. The linear subtractions telescope. Thus
\begin{equation}\label{upper}
 Q^{-1}(T(0,(n,nt))-ng(t))_+\longrightarrow0
 \quad\text{in probability}.
\end{equation}

Now suppose~$Q/w\to d_*>0$. Use the full strip with~$N=n$ and the penalties~\eqref{asympen}. At fixed~$\lambda,\delta$, every subsequential limit of~$U_n(0,0)$ is at most~$2\lambda_\infty$ by~\eqref{value}. For minimizing~$X,Y$ connect the original endpoints by free paths on the two ends of the route, with vertical displacements~$wX,-wY$. On bounded windows the two free costs are at most~$m_v w(|X|+|Y|)+o_\PP(Q)$ in sum, uniformly by~\eqref{basic} since~$w=O(Q)$ and~$Q\ge c_1 n^\rho$. Thus the reduced costs of these connections are at most
\[
 \varphi_1(X)+\varphi_2(Y)+(\delta w/Q)(|X|+|Y|)+o_\PP(1).
\]
The two endpoint positions are bounded in probability uniformly as~$\lambda,\delta$ decrease, with~$n$ tending to infinity first, by Lemma~\ref{tight}. For any probability tolerance choose a fixed window giving that tolerance, then~$\delta$ small and~$\lambda$ small. The bound~\eqref{upper} follows again.

In both cases the signed quantities before taking the positive part in~\eqref{upper} are uniformly integrable by~\eqref{trial}, \eqref{reg}, and have nonnegative expectation by subadditivity
… [29839 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:21:22</summary>

````text
<current_time_reminder>It is 2026-12-13 03:21:22 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 03:21:25 UTC

I have a candidate improvement past \(C^{1,1/2}\). The argument uses information in the weights behind a crossing to show that two paths with a shared past coincide more often than uniform sampling predicts. I’m checking the step that turns this gain into a variance lower bound.

*Tool call — 2026-12-13 03:21:27*

````text
exec
await eval(load("ep"))("grep -hE '^\\\\(title|bibitem\\{AB[I1]?\\})' intrinsic.tex overlap.tex; cat checks/intrinsic-check.md; cat checks/power-check.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\title{The fluctuation scale from a single second difference\\in planar first-passage percolation}
\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/CurvatureVariance.pdf}{version at \texttt{95ee324}}.
\title{Conditional collisions at the fluctuation scale\\in planar isotropic first-passage percolation}
\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Fluctuation bounds for rotationally invariant first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf}{version at \texttt{95ee324}}.
2026-12-13 03:06 v1 frozen, proposed. Own review only. /timestamps/20261213T030608Z-intrinsic-v1, V8 load("otsintrinsic"). Depends on corridors v2, scales v2, power v1. 
- Applications of shift from power with population starts use G1,G2 physical slope p'=secant+γ/Q+O(1/Q), difference made strictly increasing by ±n^-4 i, truncated starts |i|≤n^{1−ξ/2}, omitted margin cost o(n^−A) via Q≤n^.5−ξ. Correct labels and erasure for all intervals from corridors. Activation extends to weak penalties; rough cone via comparison at each actual start, O(n^−c) tilt perturbation. Lag |c|≤3δQ and neighborhood events guarantee first reaches upper start late, strict prefixes lower by cW for any optimal starting site by comparing offers at own site. Integrated loss small fixed m, cost per lag O(m/Q), intersection goes to zero. Singletons pinned λ fixed terminal: first proba common optimizer ≤1 slack via power estimated Monge. Truncate ψ(U) before lag integration yields bound m H² /w via summation by parts even without L². 
- Independent epigraph strip subsequences at rational h, topology one-point compactification, all estimates via scales. No true central negative at any fixed h ⇒ deterministic linear support γ via arbitrary finite combos, positive probability via Harris connectors, rational caps and integer counts after scaling, bounded return duration. Slope ≤1 via h large f(±1)=1. Nonnegative A_h epigraph; zero existence events FKG. Common Y interval hit from separated I,J independent via BK + no intersection of optimizing paths at vanishing costs with soft penalties M fixed high slope M/Q. If no deterministic zero, local finiteness via pairwise independence and Chebyshev on neighborhoods with positive empty prob, singleton impossible via enlarged Y. Independent slabs no common zero. But cheap chain total ≤C√k from uniform pair bound, total variation O(k) via sparse lemma using only time independence and stretched exp cell lower. Thus no consecutive zero wrong. 
- Deterministic zero pair implies all diagonal x translated at fixed displacement v, Monge gives spatial superadditivity exactly, movement cost E ≤Cδ toward b of slope 0 or ±.5 via fixed-direction finite. Epi upper yi
… [3740 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:21:27</summary>

````text
<current_time_reminder>It is 2026-12-13 03:21:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:22:12*

````text
exec
await eval(load("regn"))(String.raw`
\section{The gain in the variance test}

\begin{proof}[Proof of Theorem~\ref{main}]
The strict comparison in~\cite[Section~2]{cor} gives a threshold~$v_*>\Tmin$ such that increasing every weight at least~$v_*$ by one increases the norm by at least a fixed positive number on the Euclidean unit circle. Use the original weights for all paths and for~$\mathcal F_i$. Write
\[
 B_e=\one_{\{\tau_e\ge v_*\}}-\PP(\tau_e\ge v_*),\qquad
 b=\lceil(\log n)^{D_0+2}\rceil .
\]
For~$i\in\mathcal I_n$, $y\in\mathcal Y_i$, let~$E_i(y)$ consist of edges with both endpoints in
\[
 \{z\in\Z^2:i<z_1<i+b,\ |z_2-y|\le 10b\}.
\]
Define
\[
 V_i=\sum_{y\in\mathcal Y_i}p_i(y)\sum_{e\in E_i(y)}B_e,\qquad
 V=\sum_{i\in\mathcal I_n}V_i,\qquad
 S_n=\sum_{i\in\mathcal I_n}\ \sum_{y\in\mathcal Y_i}\E p_i(y)^2.
\]
We have~$\E[V_i\mid\mathcal F_i]=0$ and~$V_i$ is~$\mathcal F_{i+b}$-measurable. Conditional independence of the fresh edges gives
\[
 \E[V_i^2\mid\mathcal F_i]\le
 \sum_e\left(\sum_{y:e\in E_i(y)}p_i(y)\right)^2
 \le C b^3 \sum_{y\in\mathcal Y_i}p_i(y)^2.
\]
Indeed an edge belongs to at most~$C b$ boxes for this~$i$, and each box has at most~$C b^2$ edges. The~$V_i$ within each residue class modulo~$b$ are orthogonal. Cauchy--Schwarz over the classes gives
\begin{equation}\label{V}
 \E V^2\le C b^4 S_n .
\end{equation}

Write~$N_i(y)$ for the number of edges of~$\pi$ in~$E_i(y)$ with weight at least~$v_*$. As in~\cite[proof of Theorem~B]{sc}, now with a predictable multiplier, we have
\begin{equation}\label{cov}
 \Cov(T_{n,t},V_i)\ge c_1\sum_{y\in\mathcal Y_i}\E[p_i(y)N_i(y)] .
\end{equation}
Indeed, for each term with edge~$e$ condition on all weights except~$\tau_e$. The nonnegative factor~$p_i(y)$ is fixed and~$B_e$ is centered. Use half the expected product of the differences of the passage time and the indicator between two independent values of~$\tau_e$. The product is nonnegative by monotonicity. When the first weight is at least~$v_*$ on the chosen geodesic and the second is at most~$(v_*+\Tmin)/2$, the passage time drops by at least~$(v_*-\Tmin)/2$ on testing the same path. The second sample has the indicated property with fixed positive probability. This proves~\eqref{cov}.

Simultaneously for all~$i\in\mathcal I_n$, except with probability smaller than any inverse power of~$n$,
\begin{equation}\label{Ni}
 N_i(Y_i)\ge c_2 b \quad\text{whenever }Y_i\in\mathcal Y_i .
\end{equation}
To check this, consider the subpath from the last visit to column~$i+\lfloor b/4\rfloor$ before the first visit to~$i+\lfloor3b/4\rfloor$, to that latter visit. This occurs after the first visit to~$i$. Every vertex of the subpath has displacement of length at least~$\lfloor b/4\rfloor$ from~$(i,Y_i)$ and longitudinal displacement at most~$b$. By the direction estimate in Section~\ref{history} the whole subpath is in the box defining~$E_i(Y_i)$. Between its endpoints the increase in free distance under the above change of weights is at most the high-edge count on the subpath by testing it. It is at least~$c_2 b$ by the strict comparison and~\eqref{ordinary} for both laws. These estimates apply simultaneously to all pairs of separation at least~$b/3$ in the ball of radius~$C n$, by a union bound, which proves~\eqref{Ni}.

On summing~\eqref{cov} we may retain just the terms with~$y=Y_i$. Since
\[
 \E[\one_{\{Y_i=y\}} p_i(y)]=\E p_i(y)^2,
\]
and the error from the exceptions in~\eqref{Ni} after this restriction is negligible, we obtain~$\Cov(T_{n,t},V)\ge c_3 b S_n$ for large~$n$, using~\eqref{trunc}. Thus~\eqref{V}, Cauchy--Schwarz and Theorem~\ref{collision} with the height restriction give
\begin{equation}\label{improve}
 C Q_n^2\ge\Var T_{n,t}\ge c_4 b^{-2} S_n
       \ge c_5 b^{-2} n^{1+\theta}/Q_n^2 .
\end{equation}
Decreasing~$\theta$ if necessary, this yields
\[
 Q_n\ge c_6 n^\beta,\qquad \beta=1/4+\theta/8<1/3 .
\]
Use~\eqref{neg} for the lower bound on the standard deviation, and~\eqref{prior} and~\eqref{power} for the upper bound. Reflecting and interchanging the axes gives the assertion for all sufficiently large~$|z|$. For each of the remaining displacements the variance is positive. In fact, a shortest lattice path can have all its weights at most~$\Tmin+\delta$ with positive probability. On a separate positive probability event, all edges meeting a ball of radius~$2|z|_1$ about the origin have weights at least~$\Tmin+2\delta$. Every route then pays at least~$|z|_1(\Tmin+2\delta)$. Take~$\delta>0$ small enough using~\eqref{U}.

The lower bound for~$Q_s$ passes to real lengths by monotonicity. At~$s=u/d_t(u)^2$ for small~$u>0$ the scale equation gives
\[
 \frac{u}{d_t(u)}=Q_s\ge c_6\left(\frac{u}{d_t(u)^2}\right)^\beta,\qquad
 d_t(u)\le C u^{(1-\beta)/(1-2\beta)} .
\]
The exponent on the right is strictly greater than~$3/2$. For~$t,t+u\in[-1,1]$ use the secant between them. Its differences from the two derivatives are bounded by~$2d_t(u)/u$ and~$2d_{t+u}(u)/u$, respectively. This proves the claimed H\"older bound in the chart. The symmetry and homogeneity of~$\mu$ then give~\eqref{shape}, reducing~$\epsilon$ to fit all the estimates. The assertion on~$\sigma$ was established in Section~\ref{doubling}.
\end{proof}

\begin{thebibliography}{99}
\raggedright
\bibitem{AB1} S.~Armstrong and A.~Bou-Rabee, \emph{Fluctuation bounds for rotationally invariant first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf}{version at \texttt{95ee324}}.
\bibitem{AB2} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/CurvatureVariance.pdf}{version at \texttt{95ee324}}.
\bibitem{ABG} S.~Armstrong and A.~Bou-Rabee, \emph{Geodesics and the limit shape in planar first-passage percolation}, \href{https://github.com/nitromannitol/FPP-Geodesics/blob/9e73
… [656 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:22:12</summary>

````text
<current_time_reminder>It is 2026-12-13 03:22:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:22:14*

````text
exec
await eval(load("compileEP"))("regularity");text(load("otsarchive"));text(load("epfreeze"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.5 seconds
Output:

Pages:           13
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
601:Overfull \hbox (18.43042pt too wide) detected at line 122
622:Overfull \hbox (12.07736pt too wide) in paragraph at lines 515--517

async(label,selection)=>{let r=await eval(load("stampEP"))(label,selection);while(r.session_id){r=await tools.write_stdin({session_id:r.session_id,chars:'',yield_time_ms:15000,max_output_tokens:300});text(r)}if(r.exit_code===0)await eval(load("ep"))("d=$(ls -dt timestamps/*-"+label+" | head -1); checks/ots-env/bin/python checks/verify_receipts.py \"$d\"");}
async (n,v)=>await eval(load("ep"))("cp "+n+".tex checks/"+n+"-v"+v+".tex; sha256sum "+n+".{tex,pdf} > checks/"+n+"-v"+v+".sha256; python3 checks/inspect_growth.py checks/"+n+"-v"+v+".tex > checks/"+n+"-v"+v+".inventory; head -6 checks/"+n+"-v"+v+".inventory")
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:22:17</summary>

````text
<current_time_reminder>It is 2026-12-13 03:22:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:22:20*

````text
exec
await eval(load("ep"))("nl -ba regularity.tex | sed -n '109,126p;505,522p'; sed -n '597,630p' checks/build/regularity.log; grep -nE 'label\\{(strip|connect|scale|time|pair|local|ordinary)|^\\\\(sub)?section' intrinsic.tex power.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

   109	\begin{align}
   110	 c_1 |z|^{1/4+\epsilon}\le\sd T(0,z)&\le C |z|^{1/2-\epsilon}
   111	     \qquad(z\in\Z^2\setminus\{0\}),\label{fluc}\\
   112	 \mu\big|_{\mathbb S^1}&\in C^{1,1/2+\epsilon}.\label{shape}
   113	\end{align}
   114	The measure~$\sigma=\diff g'$ has comparable masses on adjacent intervals of equal length in~$[-3/2,3/2]$. In particular it is doubling on this chart.
   115	\end{thm}
   116	
   117	Define as in~\cite{int}
   118	\[
   119	 d_t(u)=\tfrac12(g(t+u)+g(t-u))-g(t),\qquad
   120	 s d_t(R(s,t)^2/s)=R(s,t)>0,\qquad W(s,t)=R(s,t)^2
   121	 \quad(s\ge1).
   122	\]
   123	We write~$Q_s=R(s,t)$, $W_s=W(s,t)$ at a fixed~$t$ and~$[x]$ for nearest integer rounding.
   124	
   125	Fix~$|t|\le1$ and a measurably chosen self-avoiding geodesic from zero to~$(n,[nt])$. Let~$Y_i$ be its height at the first visit to column~$i$, and~$\mathcal F_i$ the sigma field of all edges with both endpoints in~$\{x_1\le i\}$. Define
   126	\[
   505	
   506	Simultaneously for all~$i\in\mathcal I_n$, except with probability smaller than any inverse power of~$n$,
   507	\begin{equation}\label{Ni}
   508	 N_i(Y_i)\ge c_2 b \quad\text{whenever }Y_i\in\mathcal Y_i .
   509	\end{equation}
   510	To check this, consider the subpath from the last visit to column~$i+\lfloor b/4\rfloor$ before the first visit to~$i+\lfloor3b/4\rfloor$, to that latter visit. This occurs after the first visit to~$i$. Every vertex of the subpath has displacement of length at least~$\lfloor b/4\rfloor$ from~$(i,Y_i)$ and longitudinal displacement at most~$b$. By the direction estimate in Section~\ref{history} the whole subpath is in the box defining~$E_i(Y_i)$. Between its endpoints the increase in free distance under the above change of weights is at most the high-edge count on the subpath by testing it. It is at least~$c_2 b$ by the strict comparison and~\eqref{ordinary} for both laws. These estimates apply simultaneously to all pairs of separation at least~$b/3$ in the ball of radius~$C n$, by a union bound, which proves~\eqref{Ni}.
   511	
   512	On summing~\eqref{cov} we may retain just the terms with~$y=Y_i$. Since
   513	\[
   514	 \E[\one_{\{Y_i=y\}} p_i(y)]=\E p_i(y)^2,
   515	\]
   516	and the error from the exceptions in~\eqref{Ni} after this restriction is negligible, we obtain~$\Cov(T_{n,t},V)\ge c_3 b S_n$ for large~$n$, using~\eqref{trunc}. Thus~\eqref{V}, Cauchy--Schwarz and Theorem~\ref{collision} with the height restriction give
   517	\begin{equation}\label{improve}
   518	 C Q_n^2\ge\Var T_{n,t}\ge c_4 b^{-2} S_n
   519	       \ge c_5 b^{-2} n^{1+\theta}/Q_n^2 .
   520	\end{equation}
   521	Decreasing~$\theta$ if necessary, this yields
   522	\[
)
LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <10.95> on input line 89.

Overfull \hbox (18.43042pt too wide) detected at line 122
\OML/lmm/m/it/10.95 d[]\OT1/lmr/m/n/10.95 (\OML/lmm/m/it/10.95 u\OT1/lmr/m/n/10
.95 ) = [](\OML/lmm
… [3999 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:22:20</summary>

````text
<current_time_reminder>It is 2026-12-13 03:22:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:22:24*

````text
exec
await eval(load("ep"))("sed -n '145,265p' intrinsic.tex; sed -n '122,151p;220,273p' power.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Suppose no such negative value occurs. We take limits of the \emph{epigraphs} of the point costs, to allow for steep or even infinite costs at some transverse displacements. The absence of negative returns gives a deterministic linear function below all the limiting costs. Subtract this function. Independent consecutive strips and the sublinear mean error force the existence of paths of zero cost across two consecutive strips with positive probability.

We next show that the events of having a zero from each of two separated starting intervals to a common terminal interval are independent. Positive association gives one inequality. The other follows by disjoint occurrence. Indeed an encounter of optimizing paths at nearly equal costs would give a definite gain on moving one group of starts away from the other. We can bound the expense of this movement by an arbitrarily small number by restricting the range of starting lags. This uses the separation argument of~\cite{pow}.

As a result, if there is no fixed pair with cost zero almost surely, the projection of the set of zeros onto either face is locally finite and contains no fixed point with positive probability. Independent consecutive strips then cannot have a zero path in common at the interface. On the other hand, a fixed pair with cost zero almost surely gives zero on a whole translated diagonal. The planar inequality now gives superadditivity in the space variable and forces very small costs near that diagonal. A second use of the separation argument, with a pinned terminal point, rules this out.

Finally if the ratio~$B/R$ were unbounded, take the length attaining the supremum in~\eqref{envelope}. The preceding negative value can be used there to build local events for testing the variance on much longer paths. The variance lower bound from these tests grows faster than the upper bound from the envelope on this range. This proves~$B\le C R$. The negative values are now available at all scales, and concatenation gives~\eqref{negative} at the specified length.

The companion results used below were motivated by~\cite{AB}. The argument here also concerns the lower bound studied in~\cite{peano}. Using epigraphs lets us work without spatial continuity of a limiting kernel.


\section{Estimates in the chosen coordinates}\label{est}

We recall the inputs used below. From~\cite[Theorem~A and Section~2]{sc}, uniformly in~$|t|,|t'|\le2$,
\begin{align}
 \PP(|T_{n,t}-ng(t)|>C x^2 B(n,t))&\le e^{-x}\qquad(x\ge1),\label{prior}\\
 B(s,t')&\le C(B(s,t)+\sqrt{s|t'-t|}),\label{shift}\\
 (s/r)^\rho B(r,t)\le B(s,t)&\le\sqrt{s/r}\,B(r,t)\qquad(1\le r\le s).
 \label{time}
\end{align}
Rounding is included using~\eqref{shift} and Lipschitz continuity of~$g$. Also~$R$ is nondecreasing in length, has the upper ratio in~\eqref{growth}, and~$B(s,t)\ge c_1 s^\rho$. By~\cite[Theorem~B]{sc} and~\cite[Theorem~A]{pow}, for~$|t|\le1$,
\begin{equation}\label{rough}
 c_1 |u|^P
… [17002 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:22:24</summary>

````text
<current_time_reminder>It is 2026-12-13 03:22:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:22:30*

````text
exec
await eval(load("ep"))("grep -nE 'ordinary|sqrt\\{r|Kesten|Zhang|Tala|\\{basic\\}|BKR' corridors.tex | head -32; cat checks/corridors-check.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

94:where the thresholds are those for ordinary and oriented bond percolation on~$\Z^2$. Write~$T$ for free passage time, $\mu$ for the time constant norm and~$\mt=\mu(e_2)$. In this draft~$|x|$ denotes the maximum norm, and balls and lengths of displacements use this norm unless indicated otherwise. All squares are axis-parallel.
131:One difficulty is that at such lengths an ordinary local shape estimate of accuracy~$h$ may have a failure exponent much smaller than~$b h$. We search for a suitable square along a much longer piece of the path. If none exists, the path crosses a long connected sequence of exceptional boxes. We erase the exceptional region and enlarge the allowance. The price parameter~$b$ decreases as the allowance increases. The quantitative dependence on~$b$ in the fast crossing construction is needed for this last step.
138: \PP\big(|T(x,y)-\E T(x,y)|>C(\sqrt{r u}+u)\big)&\le e^{-u}\qquad(u\ge1).
139: \label{ordinary}
141:The first bound is the classical nonrandom error estimate used in~\cite{AB}. For the second one may apply entropy tensorization to the minimum restricted to self-avoiding paths of at most~$C r$ edges as in~\cite[Section~3]{pen}. For clarity, Kesten's length bound gives probability at most~$C e^{-c_1 l}$ of a self-avoiding path from a specified vertex with~$k\ge l$ edges and weight~$\le c_1 k$~\cite{ADH}. A prescribed path with at most~$2r$ edges has cost exceeding~$C r+u$ with probability at most~$C e^{-c_1(r+u)}$ by~\eqref{use}. Hence restriction to~$C r$ edges changes the answer with exponentially small probability and the prescribed path controls the change at all larger thresholds. For the restricted minimum~$Y$, the entropy of~$e^{\lambda Y}$ is at most~$C r\lambda^2\E e^{\lambda Y}$ for either sign of~$\lambda$ sufficiently close to zero. Indeed use the product entropy inequality with one-edge independent replacements. By exchangeability count the differences in the direction of increase of~$Y$. An increase requires an edge on a chosen old path and is bounded by the independent fresh weight~$\tau'$. Its contribution before summing is bounded by~$\lambda^2 e^{\lambda Y}(\tau')^2 e^{|\lambda|\tau'}$ on that path. Integration of the entropy inequality gives the moment bound and~\eqref{ordinary}.
143:In particular the bounds in~\eqref{ordinary} are uniform over all directions. Constants~$C,c_1,c_2,\ldots$ can change between uses, and we reserve~$c$ for the starting lag. We take minimizing paths self-avoiding unless specified otherwise.
149:Indeed the old law is strictly more variable in the increasing concave order, as in~\cite[Section~2]{lat}. Both laws obey~\eqref{ordinary}. Testing an old geodesic in the increased weights shows that it has at least~$T^+-T$ edges above or at the threshold. In particular with probability tending to one uniformly in the direction, an old geodesic from zero to a point of radius~$n$ has at most~$C n$ edges, at least~$c_2 n$ of whic
… [11994 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:22:30</summary>

````text
<current_time_reminder>It is 2026-12-13 03:22:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:22:44*

````text
exec
await eval(load("epedit"))("regularity.tex",s=>s.replace(String.raw`Define as in~\cite{int}`,String.raw`For~$s\ge1$ define as in~\cite{int}`).replace(String.raw`W(s,t)=R(s,t)^2
 \quad(s\ge1).`,String.raw`W(s,t)=R(s,t)^2.`).replace("and the error from the exceptions in~\\eqref{Ni} after this restriction is negligible, we obtain~", "and the exceptions in~\\eqref{Ni} contribute negligibly, we have~").replace("high-edge count on the subpath","number of such edges on the subpath").replace(String.raw`Uniformly for~$0\le j\le n$,`,String.raw`For all the interior columns,`).replace("For an interior column the lower bound follows","The lower bound follows").replace("Each cell gives at most", "From each cell there are at most").replace(String.raw`The same holds for connections to a later anchor. Here`, String.raw`The same holds for connections to a later anchor. Here`).replace("using the inner half on the given side", "using the inner half on the given side"))
await eval(load("compileEP"))("regularity")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.6 seconds
Output:


Pages:           13
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:22:47</summary>

````text
<current_time_reminder>It is 2026-12-13 03:22:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:22:51*

````text
exec
await eval(load("ep"))("pdftoppm -scale-to 770 -f 1 -l 1 -singlefile -png regularity.pdf checks/build/regfirst; pdftoppm -scale-to 770 -f 12 -l 12 -singlefile -png regularity.pdf checks/build/reglast")
for(const p of ["first","last"]) image(await tools.view_image({path:"/home/scott/FPP-exponents/endpoint/checks/build/reg"+p+".png"}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:22:52</summary>

````text
<current_time_reminder>It is 2026-12-13 03:22:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:22:55*

````text
exec
await eval(load("epfreeze"))("regularity",1)
await eval(load("otsarchive"))("regularity-v1","regularity.tex regularity.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.3 seconds
Output:

regularity-v1.tex efd07f9f7f52dc1aa1480f3f418c9001a15a0aef7a314dba2f393d2c5f434491
inventory 41730 544
missing [] multiple []
cites Counter({'int': 8, 'pow': 5, 'sc': 3, 'cor': 2, 'ABG': 1, 'AB1': 1, 'AB2': 1})
markers ['draft', 'Proposed', 'draft', 'proposed', 'gap', 'open', 'proposed', 'proposed', 'draft', 'draft', 'draft', 'draft']
91-106 \section{Results} 

{"chunk_id":"472197","wall_time_seconds":1.001430161,"session_id":84254,"original_token_count":40,"output":"timestamps/20261213T032255Z-regularity-v1\nregularity.pdf: OK\nregularity.tex: OK\ned91da4bd3f87dff8ea5510b264b4325052dfb3f3ffc3c2b1aca5b2de19621f6  SHA256SUMS\n"}
{"chunk_id":"17c193","wall_time_seconds":0.836445214,"exit_code":0,"original_token_count":184,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n -> append a5e854df2603fd91\n    sha256\n    prepend 7fb094c1f3c17b705f804972f8994b1ea5244004cca63d278362f9e691fc57e2\n    sha256\n    append 3ff9c23359c6f51d0d8258245ad67b3f\n    sha256\n    append 09d669cfd9c3c4767505a5ebd3a40971fb16916f2919e72a4ca49ca19f44bbd6\n    sha256\n    append 0a0a8eea7353ce908dac668a5b08881257082d5b0dc2b211dbd6410d435f8940\n    sha256\n    prepend 6b1e0f91\n    append 49ebb21e38d49e34\n    verify PendingAttestation('https://bob.btc.calendar.opentimestamps.org')\n\n"}
{
 "checked_at_utc": "2026-12-13T03:22:57+00:00",
 "manifest_sha256": "ed91da4bd3f87dff8ea5510b264b4325052dfb3f3ffc3c2b1aca5b2de19621f6",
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

<details><summary>Context added by the Codex harness — 2026-12-13 03:22:57</summary>

````text
<current_time_reminder>It is 2026-12-13 03:22:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:23:14*

````text
exec
store("otsreg","timestamps/20261213T032255Z-regularity-v1")
await eval(load("epfile"))("checks/regularity-check.md",`2026-12-13 03:23 v1 frozen. Proposed, own review. archive load("otsreg")=timestamps/20261213T032255Z-regularity-v1.
- Underlying proposed intrinsic v1 (power v1 etc). True p=g' tilt. Flat greedy lower EX≥0 by independent translated strips and free ordinary. Small one-sided e_t(u) means R(n,t+u/2)≥√(nu/2), n≈δ² u/e², cheap central forces R(n,t) comparable since E X+≤CQ. Hence d_t(au)≤Ce. Short mass iteration over translated intervals yields doubling, bilateral and length scaling strict β0,β1.
- Cut BK skeleton: stop also when reduced cost nears −a, bounded overshoot via nonnegative τ. Bad piece certifies cheap disjoint path on prescribed cells. 10a good vertical and backward, −2a other, good forward count ≤2k+b+g+1. Choices CD per cell, bounded by tail D^.1 using point errors O(D^.7) and θ-caps. Crude ordinary large k. Gives uniform exponential negative moments for tilted strip costs including spatial penalty.
- Positive mean by k consecutive independent point→free greedy costs, nonnegative EX, upper Var k^{2β1} vs lower k. Mark M|x|/W soft start positive by cap and second moments; independent disjoint past annuli with omissions. Main mark on outside of each segment, inner penalties cancel via q_{j+1}/q_j large. At actual first hit, use strip/free comparison over polynomially many endpoints via direction on all scales above log^D; expectation telescope segment costs, entropy Jensen.
- Var test conditional two-sample inequality multiplied by p_i(y) measurable without box. ℓ² price b^4 by martingale differences in disjoint column groups and spatial overlap ≤Cb. Gain b using high-weight density all long middle portions and direction. Positive finite z via explicit event. No flaw identified on first review. Compiled cleanly and inspected p1,12.`)
await eval(load("epfile"))("checks/stamps.md",`2026-12-13 03:22:55 UTC regularity-v1 load("otsreg")=timestamps/20261213T032255Z-regularity-v1. All four pending. Manifest ed91da4bd3f87dff8ea5510b264b4325052dfb3f3ffc3c2b1aca5b2de19621f6.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:23:15</summary>

````text
<current_time_reminder>It is 2026-12-13 03:23:15 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 03:23:20 UTC

The [new draft](/home/scott/FPP-exponents/endpoint/regularity.pdf) gives a proposed \(C^{1,1/2+\epsilon}\) bound and a uniform lower bound \(n^{1/4+\epsilon}\) on the standard deviation. It depends on the earlier two-sided estimate. The improvement comes from testing crossings against fresh edges while using only past weights to predict their location. I’ve hashed the PDF and TeX and submitted [the receipts](/home/scott/FPP-exponents/endpoint/timestamps/20261213T032255Z-regularity-v1/pending.json) for Bitcoin timestamping. Confirmation is pending.

*Tool call — 2026-12-13 03:23:21*

````text
exec
await eval(load("ep"))("cat checks/shape.md | head -70; head -42 checks/collision2.md; cat checks/overlap-check.md")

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
… [32336 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:23:21</summary>

````text
<current_time_reminder>It is 2026-12-13 03:23:21 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:23:39</summary>

**Assessing quadratic shape growth**

</details>

*Tool call — 2026-12-13 03:23:40*

````text
exec
await eval(load("ep"))("cat checks/newangle.md | head -40; cat checks/lower-ideas.md | tail -15; cat checks/scope.md | head -30")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 after overlap. AIM lattice under sole quadratic lower supporting inequality μ(z)−ζ·z≥c|z| angle(z,t0)^2, (W), gap. This would give unconditional n^1/3 at supporting disk contacts for many lattice laws incl iid exponential.
KEY NEW IDENTITY. Use spatial competition Dijkstra shift for inf over starts a, targets b of G(a)+d((0,a),(n,b))+F(b). Move all type A starts by ±1, same for their associated endpoints along winning path, type B unchanged. Need groups ordered on left: set G=min(G1,G2+c) with strictly increasing G1−G2, offers of each group at every vertex, F common. Compare with same min in new field: new true min ≤ old plus move derivative of G_l+F on winner of type A plus integrated contact expense O(1). Start/terminal energy O(Q) smooth varying on w scale, average c over Q times small δ. Hence E[1_typeA (G' + F')]≈0 error O(w/Q²) in normalized derivative for shifts ±. Can implement selection test h(X)=G'(X) by smooth penalty split (G1−G2 linear with small slope times x, integrate c cuts) or same test via interpolation. Also trivial total translation identity. Mirror using terminal sources get same for F'(Y). Thus E(G'(X)+F'(Y))²=0 at limit w≪Q²! Sharp deterministic balance of momenta at every optimizer with smooth external profiles. At every center shifting both penalties derivative zero a.s., variational costs invariant under translations → deterministic by tube decoupling. Avoid measurability of derivatives by integrating variational envelopes. Need precise test via adjustable separation perturbation preserving ties.
J extension to smooth f,g profiles: ordered origin intervals in strip can join by external left lines. A,B origins where G1−G2 increasing threshold deterministic. Infinite offers G(x)=ζ2 x+Q g(x/w) and F(y)=−ζ2 y+Q f((y−t0n)/w), g,f linearly growing; to use Dijkstra exhaust finite interval origins first. Need physical slope |G',F'|≤μ(e2)−δ, and outside core window n^{1−α} deviations from central linear tilt penalize (can be convex), so any near-optimal path through regular p has global direction t0+O(n^−α') from combined cheap route and shape + lower support; dyadic angular propagation near each p via both-side route straightening as outward.tex, not terminal slope. For initial erasure if one strict prefix starts inside erasure region and cannot stop early, p near initial face. vcoerc + regular above 2R forces all start points of witness prefixes within C R of p. Thus deterministic G1−G2 threshold i(c) within C R. After fresh fill, at i(c)±C' R minimize incoming offers from corresponding side; opposite type impossible via vertical lower and gap to Lipschitz constant. Can guarantee vertical lower outside old region via old regularity and fresh bypass. Thus two strict witnesses near p. Domains finite allow threshold too close boundary by counting centers near domain ends directly (c-band). Terminal count by vcoerc as in lattice, no cost if f,g nonlinear. Coarse J(h) poly 
… [33518 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:23:40</summary>

````text
<current_time_reminder>It is 2026-12-13 03:23:40 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:23:54</summary>

**Analyzing Busemann stationarity**

</details>

*Tool call — 2026-12-13 03:23:56*

````text
exec
await eval(load("ep"))("cat checks/shape.md | grep -ni -e Busem -e dual -e coupling | tail -8; ls checks/references")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

11:Operator interpretation: for independent iid stationary profiles F,G,H define kernel A_i(f,g)=1_{f(y)+g(y) minimum at i} symmetric (choose deterministic/random translation invariant rule). P(Y_FG=Y_FH=i)=⟨1,A_i² 1⟩. E A_i≈1/r. If PSD, bound by ||A||HS E A_i = r^-3/2 as desired, but Heaviside threshold indefinite. Star-like graph distinct from positive triangle; need prevent spectral cancellations by exploiting stationary law and FPP structure. May instead use signed covariance with positive combination via Dijkstra shift coupling or Brownian shock. 
17:Dual h(p) = sup E[b_x] stationary curl-free gradients b dominated by τ with E b_y=p. To prove desired semiconvexity, construct shift of stationary p-potential B by δ(y−t_px) uncalibrated. Saturated edges define coalescing tree, so may shift constant along subtree streams, corrector horizontal loss δ² target. Alternative h shift via maximizing δ times displacement−slack along B calibration, need entropy drift control. 
32:Other important insight: once uniform C1,.5−ε, dual norm has polynomial angular modulus lower (for support slopes), so cone lemma for t arbitrary via successive support drift |p_v−p_w|≤C (excess)^δ/(1+δ) when neighboring lengths comparable. Strict convexity ⇒ angular o(1) from support small, not necessarily quantitative; good enough outward local geometry at fixed large S. Erasure issue J only subexp from corridors, but now C1 power ⇒ local thin improvement tube in union of rays with nearly same support, no direction confinement unless doubling. Need use newly advanced fast-crossing technique or less expensive erasure to get outward lower for all t. Goal quantitative sharp lower d_t(u)≳u². 
37:02:16 BREAKTHROUGH flat interval impossible via averaging terminal + outward gain. Suppose at some sequence n→∞, t, w→∞, Q=√w, for central slope t and all offsets |j|≤w the strip costs reduced by a linear functional have errors o(Q) including expectation and shape uniformly. Choose starts i<j, r=j−i∈[.1w,.2w], terminal penalty λ|Y−a|−pY with λ tiny fixed independent of n, same for both, center a near tn. Denote F_i(a) min adjusted; always |F_i(a+b)-F_i(a)|≤λ|b|. Monge: Z_i=F_i(a−R)−F_i(a) increasing i, differences D=F_i−F_j increasing a. Expected F functions convex in displacement, flat via L^1 small, imply E[Z_{i+R}−Z_j] absolute o(R/Q) for all starts. In bounded terminal window, mean *Monge* weight T(i,y)-T(j,y) change o(1), so can reroute B via same terminal as A with ≤1 slack w.h.p., enough for Δ+c switch and gain. Endpoints in bounded window w.h.p. for fixed λ via cone tests at deterministic reference center (or finite cutoff chosen random). Apply outward lower Dijkstra coupling, new field shifts both start & terminal of A by −R, competition between F_{i−R}(a−R) and F_j(a) with lag c. Marginal expectation first unchanged. Thus for all such r,a with high meeting probability, integrated C_{i−R,j}(a−R,a)−C_{ij}(a,a)≥b_*>0 independent λ. Spl
… [3525 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:23:56</summary>

````text
<current_time_reminder>It is 2026-12-13 03:23:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:24:03*

````text
exec
text(load("websearch"));text(load("lit"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(key,queries,opt={})=>{let r=await tools.web__run({search_query:queries.map(q=>({q})),response_length:'long',...opt});store(key,r);text(String(r).split("--------------------------------------------------------------------------------").map(x=>x.trim().split("\n")[0].slice(0,200)).slice(0,24).join("\n"))}
async(key,queries)=>{let r=await tools.web__run({literature_search_query:queries.map(q=>({q})),response_length:'long'});store(key,r);text(String(r).split("--------------------------------------------------------------------------------").map(x=>x.trim().split("\n")[0].slice(0,200)).slice(0,32).join("\n"))}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:24:03</summary>

````text
<current_time_reminder>It is 2026-12-13 03:24:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:24:07*

````text
exec
await eval(load("websearch"))("stationex",["invariant measure directed landscape Busemann nonintegrable last passage 2026 stationary of spatial processes tail KPZ uniqueness characterization scaling limit","first passage percolation 2026 variance shape regularity 1/3 non-integrable armstrong shape strictly convex challenge","universality KPZ 2026 directed landscape scaling limit characterization independent increments local area symmetry Brownian"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

The Annals of Probability (https://www.imstat.org/publications/aop/aop_52_1/aop_52_1.pdf#page=4)
Characterization of the directed landscape from the KPZ fixed point (https://arxiv.org/abs/2412.13032)
The Annals of Probability (https://www.imstat.org/publications/aop/aop_54_3/aop_54_3.pdf#page=12)
Strict convexity and differentiability of the planar exponential first-passage limit shape · oai-math-revised (https://mathcommunity.github.io/oai-math-revised/papers/Strict-convexity-and-differentiab
First Passage Percolation (https://avilevy.org/fpp.pdf#page=17)
Strict convexity of planar first-passage shapes for absolutely continuous laws (https://hexagonmath.org/pdf/2612.00567v1#page=1)
The stationary horizon and semi-infinite geodesics in the directed landscape (https://arxiv.org/abs/2203.13242)
SCALING LIMIT OF THE (https://math.columbia.edu/~milind/papers/colored_ASEP_S6V_scaling_limit.pdf#page=12)
Periodic directed landscape (https://arxiv.org/abs/2607.18104)
First Passage Percolation (https://avilevy.org/fpp.pdf#page=4)
GitHub - nitromannitol/FPP-Geodesics: First-passage percolation on Z^2: geodesics and limit-shape regularity, with Lean formalization · GitHub (https://github.com/nitromannitol/FPP-Geodesics)
A non-trivial dynamics on the directed landscape (https://arxiv.org/abs/2609.35124)
Proceedings of the International Congress of Mathematicians 2026 - Volume 2: Plenary Lectures | The KPZ Fixed Point (https://epubs.siam.org/doi/10.1137/25M1805643)
Strict Convexity of the Planar First-Passage Percolation… · Is it solved? (https://isitsolved.com/open/IIS-O-1485)
Fluctuation bounds for rotationally invariant first-passage percolation (https://arxiv.cnoctave.top/abs/2610.42124)
Scaling Limit of Multi-Type Invariant Measures via the Directed Landscape (https://academic.oup.com/imrn/article/2024/17/12382/7727191?searchresult=1)
Permutation invariance in last-passage percolation and the distribution of the Busemann process (https://link.springer.com/article/10.1007/s00440-026-01516-7)
Strict convexity of planar first-passage shapes for absolutely continuous laws (https://hexagonmath.org/2612.00567v1)
50 years of first passage percolation (https://pith.science/paper/1511.03262)
Two-time spatial decorrelation for the flat KPZ fixed point (https://www.researchgate.net/publication/410636098_Two-time_spatial_decorrelation_for_the_flat_KPZ_fixed_point)
Bálint Virág - Papers (https://www.math.utoronto.ca/balint/papers.html)
Characterization of the directed landscape from the KPZ fixed point (https://www.researchgate.net/publication/387141321_Characterization_of_the_directed_landscape_from_the_KPZ_fixed_point)
SPMES: Stationary horizon as the universal multitype stationary distribution - Timo Seppalainen - YouTube (https://www.youtube.com/watch?v=ARYJb6q3Ykc)
SPMES: From the KPZ Fixed Point to the Directed Landscape - Lingfu Zhang - YouTube (https://www.youtube.com/watch?v=Rrs5ke4sPlk)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:24:09</summary>

````text
<current_time_reminder>It is 2026-12-13 03:24:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:24:14*

````text
exec
await eval(load("websearch"))("stationex2",["2026 directed landscape universality first passage percolation non-integrable model first 1/3 fluctuation exponent proof limit shape curvature KPZ nitromannitol","Busemann function variational characterization quadratic curvature growth 2026 stationary proof non integrable directed last passage percolation arxiv","2026 regularity FPP limit shape optimal fluctuations arXiv limit shape curvature Armstrong 2612"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

The Annals of Applied Probability (https://www.imstat.org/publications/aap/aap_36_2/aap_36_2.pdf#page=23)
A non-trivial dynamics on the directed landscape (https://arxiv.org/abs/2609.35124)
Scaling Limit of Multi-Type Invariant Measures via the Directed Landscape (https://academic.oup.com/imrn/article/2024/17/12382/7727191)
First-passage percolation on ℤ𝑑 (https://www.math.tau.ac.il/~peledron/homepage_files/First-passage%20percolation%20mini-course%20lecture%202.pdf#page=3)
Acta Math., 229 (2022), 201–285 (https://www.intlpress.com/site/pub/files/_fulltext/journals/acta/2022/0229/0002/ACTA-2022-0229-0002-a001.pdf#page=5)
The roads taken in the directed landscape (https://pith.science/paper/2611.18360)
The directed landscape in half-space (https://arxiv.org/abs/2604.10020)
Probabilistic and geometric methods in last passage percolation (https://math.berkeley.edu/~mhegde/thesis.pdf#page=27)
Coupling Derivation of Optimal-Order Central Moment Bounds in Exponential Last-Passage Percolation (https://link.springer.com/article/10.1007/s10955-025-03402-3)
Periodic directed landscape (https://arxiv.org/abs/2607.18104)
Negative association of Busemann functions in exponential last-passage percolation (https://arxiv.org/abs/2608.07236)
Solving marginals of the LDP for the directed landscape (https://sex8x8.com/__proxy/arxiv.org/pdf/2405.17041#page=1)
A non-trivial dynamics on the directed landscape (https://pith.science/paper/2609.35124)
First passage percolation and large deviations (https://n.ethz.ch/~bdembin/First_passage_percolation_class-3.pdf#page=30)
[2612.02354] Geodesics and the limit shape in planar first-passage percolation | aiXiv (https://aixiv.online/abs/2612.02354)
(https://web.lfzhang.com/)
Proceedings of the International Congress of Mathematicians 2026 - Volume 2: Plenary Lectures | The KPZ Fixed Point (https://epubs.siam.org/doi/10.1137/25M1805643)
GitHub - nitromannitol/FPP-Geodesics: First-passage percolation on Z^2: geodesics and limit-shape regularity, with Lean formalization · GitHub (https://github.com/nitromannitol/FPP-Geodesics)
Random Growth and KPZ Universality | Simulation Projects (https://www.math.purdue.edu/~cjanjigi/introduction/random-growth.html)
Universality & Integrability in KPZ - Titles and Abstracts (https://sites.google.com/view/universalityintegrabilityinkpz/titles-and-abstracts)
Geodesic trees and exceptional directions in FPP on hyperbolic groups (https://www.sciencedirect.com/science/article/pii/S0001870826002525)
Permutation invariance in last-passage percolation and the distribution of the Busemann process (https://pmc.ncbi.nlm.nih.gov/articles/PMC13719824/)
Busemann Functions in Random Growth and Polymer Models  by  Timo Seppäläinen - YouTube (https://www.youtube.com/watch?v=rf4WdfLGY20)
In Planar First-Passage Percolation, Non-Crossing Geodesics Tend to Coalesce by Daniel Ahlberg - YouTube (https://www.youtube.com/watch?v=juzee_URixg)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:24:16</summary>

````text
<current_time_reminder>It is 2026-12-13 03:24:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:24:19*

````text
exec
text((String(load("stationex2")).split("--------------------------------------------------------------------------------").filter(x=>x.includes("2608.07236")))[0]?.slice(0,2000))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


Negative association of Busemann functions in exponential last-passage percolation (https://arxiv.org/abs/2608.07236)
citeturn99academia19 [wordlim: 200] Published: 4 months ago; Date: Fri Aug  7 13:52:03 2026 ... In the setting of exponential last-passage percolation (LPP), this corresponds to the independence of Busemann increments along any down-right path. ... This paper shows that the failure of independence is one-sided: Busemann increments across arbitrary directions are negatively associated. ... While our argument relies on a Burke property that is special to exponential weights, all other proof ingredients-including hidden LPP monotonicities and braid relations for queueing maps-hold for arbitrary weights.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:24:19</summary>

````text
<current_time_reminder>It is 2026-12-13 03:24:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:24:30*

````text
exec
await eval(load("ep"))("cat checks/overlap.md | head -35")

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

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:24:30</summary>

````text
<current_time_reminder>It is 2026-12-13 03:24:30 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:24:52</summary>

**Testing entropy collision bounds**

**Checking Brownian cone exponent**

</details>

*Tool call — 2026-12-13 03:24:58*

````text
exec
await eval(load("otscheck"))(load("otspower"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"8eaa3e","wall_time_seconds":1.001464891,"session_id":3199,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:24:59</summary>

````text
<current_time_reminder>It is 2026-12-13 03:24:59 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:24:59</summary>

````text
<command_sessions>running 3199</command_sessions>
````

</details>

*Tool call — 2026-12-13 03:25:02*

````text
exec
text(await tools.write_stdin({session_id:3199,chars:''}));await eval(load("otscheck"))(load("otsintrinsic"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"12b2b8","wall_time_seconds":0.000011461,"exit_code":0,"original_token_count":269,"output":"Calendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 8c276b57b665d5f25e1a53d35ff8edaa06edad29ba809dd304ad7a51ed58e7d8; waiting for 6 confirmations\nCalendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction 375f77f1ee10fd04ff75462d2b3f89bf437c6d2b2f9ee56a21df7576e79ffab5; waiting for 6 confirmations\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T03:25:00+00:00\",\n \"manifest_sha256\": \"573ae4cac70c72fa76ad3c7d0d30019c01d645115c3deb2694cf2d6ddab7e82f\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
{"chunk_id":"ecec90","wall_time_seconds":1.00147528,"session_id":36357,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:25:03</summary>

````text
<current_time_reminder>It is 2026-12-13 03:25:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:25:03</summary>

````text
<command_sessions>running 36357</command_sessions>
````

</details>

*Tool call — 2026-12-13 03:25:05*

````text
exec
text(await tools.write_stdin({session_id:36357,chars:''}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:

{"chunk_id":"eb7b6c","wall_time_seconds":0.000007364,"exit_code":0,"original_token_count":249,"output":"Calendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction 375f77f1ee10fd04ff75462d2b3f89bf437c6d2b2f9ee56a21df7576e79ffab5; waiting for 6 confirmations\nCalendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T03:25:03+00:00\",\n \"manifest_sha256\": \"b6a984beb70dbd098475cd3681aca1fc34d3dc27a89f770d251e5e27d3ae232c\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:25:05</summary>

````text
<current_time_reminder>It is 2026-12-13 03:25:05 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:25:05</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:25:19</summary>

**Checking stationary increments**

**Bounding triangle events**

</details>

<details><summary>Reasoning summary — 2026-12-13 03:25:33</summary>

**Comparing stationary increments**

**Deriving TASEP shock inequality**

</details>

<details><summary>Reasoning summary — 2026-12-13 03:25:37</summary>

**Deriving orientation-gradient update**

</details>

<details><summary>Reasoning summary — 2026-12-13 03:25:44</summary>

**Estimating angular transition regularity**

</details>

<details><summary>Reasoning summary — 2026-12-13 03:25:54</summary>

**Developing binary-selection bounds**

**Estimating geodesic-tail variance**

</details>

<details><summary>Reasoning summary — 2026-12-13 03:26:03</summary>

**Formulating minima operator**

**Analyzing kernel symmetry**

</details>

#### Astra — 2026-12-13 03:26:09 UTC

I’m working on the other side of the estimate now. To reach the \(n^{1/3}\) upper bound everywhere, the remaining issue is to rule out directions where the shape is too flat. The two earlier timestamp batches have Bitcoin transaction IDs, and their calendars are waiting for confirmations.

*Tool call — 2026-12-13 03:26:23*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`2026-12-13 03:27 Goal universal curvature. Background checks/shape.md and collision2. Now regularity v1, doubling and 1/4+ε lower. Main challenge upper n^1/3 <=> uniform quadratic lower d_t(u)≥c u². Explore finite-temperature polymer statistical tilt symmetry, cross terms for separate tilt on each time increment. For independent time-translation invariant slabs, f_n(p_1,..,p_n)=E min ∑ D_j + p_j (y_j−y_{j−1}). Need f_n(p,..,p) curvature ≤Cn. If increments negatively correlated annealed covariance (derivative cross terms) and single tilt bounded, done. Or test against weights p_j independent signs and use stationarity to compare constant p vs oscillatory.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:26:23</summary>

````text
<current_time_reminder>It is 2026-12-13 03:26:23 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:26:38</summary>

**Exploring monotone crossings**

**Building multiscale tie bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 03:26:48</summary>

**Testing tilt arrangement**

**Checking replica difference laws**

</details>

<details><summary>Reasoning summary — 2026-12-13 03:26:56</summary>

**Comparing near-velocity paths**

**Comparing tilted geodesics**

</details>

<details><summary>Reasoning summary — 2026-12-13 03:27:01</summary>

**Deriving slabwise tilt bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 03:27:11</summary>

**Defining seam cost F(a)**

**Formulating martingale test**

</details>

*Tool call — 2026-12-13 03:27:15*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Observation seam shifts a_i: costs ∑ K_i(y_{i-1}+a_{i-1},y_i)−p y_n. For any integers a the shifted value has law X(0)−p∑a_i and optimum Y n shifted by ∑a_i. At tilt p,q, ΔY^p ≤ΔY^q for monotone response to local shifts? Need Ward or PSD via changing coordinates.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:27:15</summary>

````text
<current_time_reminder>It is 2026-12-13 03:27:15 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:27:34</summary>

**Deriving local slope relation**

**Testing weighted orthogonality**

</details>

*Tool call — 2026-12-13 03:27:45*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Continuum smooth potential model K_i(x,y)=φ(y−x)+V_i(y), φ uniform convex, V_i independent spatial stationary. Shift kinetic displacement x by a_i, preserving noise via translating all subsequent fields. Denote local velocity difference d_i=δ_{i+1}−δ_i between two replicas (δ_j relative position), A_i=φ'(v_i')−φ'(v_i)=a_i d_i, c≤a_i≤C. Ward identities: under tie measure/quenched covariance, E A_i d_j=δij, E A_i A_j=δij b_i, E A_i δ_j=1_{j>i}. Want E (∑d_i)^2≤Cn. Variable coefficients orthogonality insufficient for general Hilbert variables. Key conditional Ward: E[A_i δ_j | past F_{<i}]=1_{j>i}, and with any covariant path observable of future, prefix. Need force linear response via conditional monotonicity or cancellation. Discrete metric lacks smooth convex kinetic but vertex potentials can be introduced via spatial jumps composition.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:27:45</summary>

````text
<current_time_reminder>It is 2026-12-13 03:27:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:28:02</summary>

**Testing binary velocity derivatives**

**Constructing polygonal suspension**

</details>

<details><summary>Reasoning summary — 2026-12-13 03:28:07</summary>

**Checking the Ward identity**

**Comparing tilt susceptibility**

</details>

*Tool call — 2026-12-13 03:28:16*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`For quadratic φ exactly Y covariance n / k. Generic applies conditionally E[A_i δ_n | prefix]=1 and d_i sign A_i, δ_n≥0 but cancellation for d_i<0 vs positive. Need kinetic times cocycle. Possible use stochastic variational comparison with paths where future shifted once, or heat-kernel smoothing of seams under additive discrepancy.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:28:16</summary>

````text
<current_time_reminder>It is 2026-12-13 03:28:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:28:31*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Promising queue/records: independent forward stationary F^q(y) and backward G^p(y) (on disjoint time half-planes). For q>p positive drift, R(i,y)=min_{z≥y}(F_i^q(z)+G_i^p(z)) nondecreasing mean q−p, temporal flux difference h(q)-h(p). Contact record events paths built from forward q and backward p, transversal kink in full line. Can exploit independence/FKG for two such processes R_{p,q},R_{q,r} and determinant identity. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:28:31</summary>

````text
<current_time_reminder>It is 2026-12-13 03:28:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:28:48*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Take A(y)=min_{z≥y} (F^q+G^p)(z), B(y)=−min_{z≤y} (F^q+G^r)(z), q−p=r−q=δ. Both mean gradient ≈δ(−t,p1). Determinant ~δ²(t_+−t_−). Simultaneous y increase forces F^q+G^q minimum on both sides? G^p slope greater than G^q so S increasing right easier, G^r smaller left easier. Additional factor via G^p−G^r local change needed to evolve minimum. Goal E collision weighted by G^p−G^r ≤Cδ³ via independence of F and G difference, running record conditioned. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:28:48</summary>

````text
<current_time_reminder>It is 2026-12-13 03:28:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:29:02*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Exact via integrated order. A_t(c) rightmost x with F^q+D+G^p≤c, B_t(d) leftmost x with F^q+D+G^r≤d, A_{t+1},B_{t+1} analogous y. Then gap A_t<B_t forces A_{t+1}<B_{t+1} by common forward optimal prefix and Monge. New gap A_t≥B_t but A_{t+1}<B_{t+1} mass exactly δ²(t_+−t_−), arises at G^p-G^r discrepancy where F^q+D has near global minimum for both drift tests. Need δ factor beyond δ².`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:29:02</summary>

````text
<current_time_reminder>It is 2026-12-13 03:29:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:29:19</summary>

**Characterizing conditioned Palm law**

**Checking Brownian Palm scaling**

</details>

<details><summary>Reasoning summary — 2026-12-13 03:29:23</summary>

**Checking Brownian horizon formula**

</details>

*Tool call — 2026-12-13 03:29:26*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Check Palm Brownian horizon sign: if near G^p−G^r atom then on both sides G^p(right),G^r(left) likely *low* (competition point is a maximum of point-to-line), making F^q minima rare. Max-plus horizon sign formula must use minima for FPP: G^r=base? G^p=B+inf_{z≥x}(A−B), so left G^r=B unaffected? Need fix.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:29:26</summary>

````text
<current_time_reminder>It is 2026-12-13 03:29:26 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:29:38</summary>

**Checking determinant sign**

</details>

*Tool call — 2026-12-13 03:29:38*

````text
exec
text((String(load("stationex")).split("--------------------------------------------------------------------------------").filter(x=>x.includes("2203.13242")))[0]?.slice(0,2000))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


The stationary horizon and semi-infinite geodesics in the directed landscape (https://arxiv.org/abs/2203.13242)
citeturn98academia17 [wordlim: 200] Published: 4.7 years ago; Title: The stationary horizon and semi-infinite geodesics in the directed landscape ... It was first introduced by the first author as the diffusive scaling limit of the Busemann process of exponential last-passage percolation. ... We show that SH is the unique invariant distribution and an attractor of the KPZ fixed point under conditions on the asymptotic spatial slopes.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:29:38</summary>

````text
<current_time_reminder>It is 2026-12-13 03:29:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:29:50*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Subtle sign/order: if x_p<x_r then y_p<y_r yes, but x_p,y_p are rightmost constrained maximizers individually. x_p minimizing G to y_a, y_p may arise from earlier x. x_r smaller? Monge can ensure appropriate pair choices? Need exact gap flux by mass transport. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:29:50</summary>

````text
<current_time_reminder>It is 2026-12-13 03:29:50 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:30:06</summary>

**Deriving overlap creation rate**

**Checking shared minimizers**

</details>

*Tool call — 2026-12-13 03:30:13*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Check shifted offsets: S positive drift, T negative. If p and r separated y1<y2 at t+1, lower left uses H^p right, H^r left high conditional Palm, expected δ² overall instead of δ³ in Brownian, possibly sign/inclusion issue.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:30:13</summary>

````text
<current_time_reminder>It is 2026-12-13 03:30:13 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:30:29</summary>

**Analyzing profile overlap**

</details>

*Tool call — 2026-12-13 03:30:32*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Brownian paradox: predicted P records on right H^p and left H^r given Palm ~ δ, extra δ needed for determinant δ³. Check cocycle drift precisely and sign. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:30:32</summary>

````text
<current_time_reminder>It is 2026-12-13 03:30:32 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:30:48</summary>

**Comparing two-sided costs**

**Checking path-crossing argument**

</details>

*Tool call — 2026-12-13 03:30:52*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Potential issue sparse record probability Palm response actually lower in left-right, or earlier inference. Need calculate exact wrong step.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:30:52</summary>

````text
<current_time_reminder>It is 2026-12-13 03:30:52 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:31:04</summary>

**Checking Palm horizon formula**

</details>

*Tool call — 2026-12-13 03:31:10*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Idea actual gap order derivative: spatial gradient maps X_p(c)=sup{S≤c}, X_r(d)=inf{T≤d}. Indicator gap X_p(c)<X_r(d) requires all y where S(y)≤c have T(y)>d and vice versa, at joint records H^p(y1), H^r(y2) and y1<y2. Creation should require both S,T simultaneously cheap at same x earlier, since common F. Sign check at meeting backward: at x_p>x_r, paths from x_r (r) to y2 (upper) and x_p (p) to y1 lower cross, shared x matters.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:31:10</summary>

````text
<current_time_reminder>It is 2026-12-13 03:31:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:31:24</summary>

**Deriving the gap envelope**

</details>

*Tool call — 2026-12-13 03:31:28*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Simpler: S=T+D monotone difference. If x_p≥x_r, exists x with S≤c,T≤d (use D(x_r)≤D(x_p) and split sign c−d). Thus gap equivalent min_y max(S(y)−c,T(y)−d)>0. Evolution min F+max(Gp,G r+z) increases deterministically each layer. Change represented via spatial Palm of D(y), inf forward min plus max costs at switch.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:31:28</summary>

````text
<current_time_reminder>It is 2026-12-13 03:31:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:31:41</summary>

**Checking horizon sign**

</details>

*Tool call — 2026-12-13 03:31:46*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Resolved sign! Brownian FPP *min-plus* stationary horizon G^p−G^r=D nondecreasing. G^p is base BM, G^r=G^p−sup_{z≤x}(G^p−A)(z). So at Palm G^p (right, high branch) is free, G^r left free by Burke. Earlier formula base G^r lower and G^p=G^r+sup corresponds to **max-plus**, gives Palm raised Pitman on wrong side. Thus expected P(min F+max G near switch |Palm) ~δ², consistent. KEY question general estimate via high-branch Palm as free unaffected; effect of D conditioning on G^p right, G^r left via stationarity and order/planarity.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:31:46</summary>

````text
<current_time_reminder>It is 2026-12-13 03:31:46 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 03:32:03 UTC

I’ve found a way to express the remaining curvature question using two competing terminal slopes. It counts places where paths can share a starting point and then must separate. I’m checking the counting identity and which independence estimates it actually gives.

<details><summary>Reasoning summary — 2026-12-13 03:32:14</summary>

**Checking the α′β′ estimate**

</details>

*Tool call — 2026-12-13 03:32:17*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Goal Palm F^q+max(Gp,G r+z) min within unit of z-switch ≤Cδ². General conditional E[D' | Gp_right,Gr_left]≤Cδ? stationary two-line law. α'=right running min S, β'=minus left running min T. E α'β'≤Cδ² via geometric counting of global minima by extremal envelope plus Dijkstra two-source issue. Need understand dependence.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:32:17</summary>

````text
<current_time_reminder>It is 2026-12-13 03:32:17 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:32:28</summary>

**Analyzing kink counts**

</details>

*Tool call — 2026-12-13 03:32:32*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`U(z)=inf F+max(Gp,G r+z) slope0,1 piecewise. Micro jumps at D positions not flat may correspond to small-scale oscillations of U'. E lag-volume close-switch event on window length 1/δ is expected δ, probability δ² per z. Total count kinks O(1) primarily on large flats, few from small flats. Renormalization via multiscale count slopes at each scale.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:32:32</summary>

````text
<current_time_reminder>It is 2026-12-13 03:32:32 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:32:45</summary>

**Analyzing high-branch Palm law**

</details>

*Tool call — 2026-12-13 03:32:48*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Planar geometry: once lower geodesic from switch x→p fixed, Gp right increments use exterior ABOVE until coalesce. A discrepancy atom also requires existence of good upper geodesic x→r above it, biases exterior cheap, hence Gp right lower → helps. Opposite for Gr left. But conditioning on lower geodesic imposes detour constraints within upper exterior (increasing, not product FKG). Seek exploit descending Dijkstra labels or path switching.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:32:49</summary>

````text
<current_time_reminder>It is 2026-12-13 03:32:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:33:01*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Goal Palm density conditional via spatial translation. D shifts profiles. For any increasing f on increments Gp_R, Gr_L, can replace with Gp or Gr via monotonicity? Gp to right larger, Gr left larger. Conditioning D' biases smaller, possible use stationary telescoping to trade f at D' to same law f covering many y.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:33:01</summary>

````text
<current_time_reminder>It is 2026-12-13 03:33:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:33:09*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Third tilt q variable: F^q+max(Gp,G r+z) minimizer monotone in q, changes derivative wrt z from 1 to 0 at most once as q varies. May charge integrated gaps to forward discrepancies q± and time reversal.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:33:09</summary>

````text
<current_time_reminder>It is 2026-12-13 03:33:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:33:15*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Four slopes p<q<r<s, independent F^q,F^r and G^p,G^s. determinant gives difference between temporal gap created by backward split and destroyed by forward split. Opposing ordering of F slopes might force additional discrepancy factor via coupling.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:33:16</summary>

````text
<current_time_reminder>It is 2026-12-13 03:33:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:33:28*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Extremal a=s,b=p, S=F^s+G^p and T=F^p+G^s, opposing high F and G. Need avoid conditioning via independence of two discrepancy Palm measures. For a→b change flux linear in difference, use monotonicity of gain under tilt widening.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:33:28</summary>

````text
<current_time_reminder>It is 2026-12-13 03:33:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:33:39</summary>

**Checking order preservation**

</details>

*Tool call — 2026-12-13 03:33:41*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`If a≤b no gap destruction by same Monge order (F^a smaller slope favors larger entrance), flux creation exactly (a−p)(s−b)(t_{bs}−t_{pa}). Taking a→p, b→s, moment scales η² Δt, membership F^a right,F^b left (lower branches). Potential independence of active forward paths.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:33:41</summary>

````text
<current_time_reminder>It is 2026-12-13 03:33:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:33:53*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Idea two near-bi-infinite paths slopes p,s bracketed by a=p+η,b=s−η. Gap creation = crossing rate = η² Δt. At future split G discrepancy and past merge F discrepancy separated by common stretch. Estimate duration ∼R^-? Via survival under Palm of two independent discrepancies.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:33:53</summary>

````text
<current_time_reminder>It is 2026-12-13 03:33:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:34:03*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Observation two tilted geodesic bundles. Need Vandermonde triple boundary mass ≤C η²δ. Maybe derive from stationarity in p and disjoint occurrence across y tubes (Reimer).`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:34:03</summary>

````text
<current_time_reminder>It is 2026-12-13 03:34:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:34:21</summary>

**Testing step-insertion bounds**

**Testing switch averaging**

</details>

*Tool call — 2026-12-13 03:34:26*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Y(c)=argmin F+max(Gp,G r+c) nondecreasing with switch D. At y where both sides running records, L_y length of c interval Y(c)=y, mean δ. Typical L short due small local competitors? Relation D' conditional via stationarity and pump y.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:34:26</summary>

````text
<current_time_reminder>It is 2026-12-13 03:34:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:34:38*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Enlarge drift by Lδ via outer tilts p−Lδ,r+Lδ gives larger Gp(right),Gr(left), faster slope directions, estimate collision δ'². Need E D_{pr}' conditional on exterior tilts, disjoint paths p,r, maybe inequality via 4 separate geodesic arms / paths separating sectors.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:34:39</summary>

````text
<current_time_reminder>It is 2026-12-13 03:34:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:34:45*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Goal Cδ³ from E A'B'D' with appropriate cell version, triple antisymmetric cones. Consider 3 *independent copies* of pages with one common and two dependent via dual. Need direct BKR pairwise disjointness.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:34:45</summary>

````text
<current_time_reminder>It is 2026-12-13 03:34:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:34:58</summary>

**Analyzing fixed-lag disjoint paths**

</details>

<details><summary>Reasoning summary — 2026-12-13 03:35:01</summary>

**Inspect three-source minimizers**

</details>

*Tool call — 2026-12-13 03:35:05*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Triple event as three pairwise interfaces B=p future, C=r future, A=q past. Want E μ_{AB}(right record) μ_{CA}(left record) μ_{BC}(tilt diff) ≤Cδ³. Look for BKR/disjoint witnesses after revealing competition cluster. Pair probability exactly δ via stationarity.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:35:05</summary>

````text
<current_time_reminder>It is 2026-12-13 03:35:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:35:20*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Records α=(min_{j>x} F(j)+G^p(j)−F(x)−G^p(x))+, β=(min_{j<x} F(j)+G^r(j)−F(x)−G^r(x))+. Both event implies local x values at two tilt optima. D' means difference of Gp,Gr jumps on unit. Translate source gaps with inversion chosen F^q.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:35:20</summary>

````text
<current_time_reminder>It is 2026-12-13 03:35:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:35:30*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`a=min_{j≥1} S^p(j)−S^p(0), b=min_{j≤0}T^r(j)−T^r(1). a+b=D(1)−D(0)−[S^p(1)−min right]−[T^r(0)−min left]. Need E a+ b+≤Cδ³. E a+ and E b+ exactly δ. Deterministic upper product via negative dependence? Extra δ from D hazard.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:35:30</summary>

````text
<current_time_reminder>It is 2026-12-13 03:35:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:35:43*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`U_i=S_i−right inf, V_i=T_i−left inf, stationary. α=(S'−U_{i+1})+, β=(−T'−V_i)+. Need joint U_{i+1},V_i small at Palm D' prob δ². Classical Brownian two halfline workloads free. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:35:43</summary>

````text
<current_time_reminder>It is 2026-12-13 03:35:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:35:56*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Alternative: undirected FPP permits choice of cut parallel to central geodesic t. Flux projection difference δ∆t. Aim prove time Busemann fluctuations ≤t^1/3 via length/transverse dual. Comparisons in *second* strip orientation (time vs spatial) might pin exponent.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:35:56</summary>

````text
<current_time_reminder>It is 2026-12-13 03:35:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:35:59*

````text
exec
await eval(load("ep"))("sed -n '220,365p' checks/references/geodesics.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

µ(x) = |x1 | + |x2 | and B is a square, and Marchand [2002] found a segment in ∂B whenever the
smallest value of the law is positive and carries mass larger than the critical probability of oriented
bond percolation. For independent weights with a continuous law, strict convexity of B is Question 4
in the survey of Auffinger et al. [2017]. OpenAI [2026a] proved differentiability of µ for Gamma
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
of oriented bond percolation. Part V, Theorem 11.1, proves the same conclusion assuming only
E Y < ∞ in place of the finite moment of order p.

Bigeodesics. Whether bigeodesics exist is a question that Kesten [1986] attributed to Furstenberg,
and it is conjectured that for independent weights with a continuous law there is almost surely
no bigeodesic. Newman [1995] showed, under an exponential moment and a uniform curvature
assumption on B, that every ray has a direction and that there are rays in every direction. For
independent weights with a continuous law satisfying further conditions, Licea and Newman [1996]
excluded the bigeodesics whose two directions both lie in a deterministic set of full Lebesgue measure.
Ahlberg and
… [9907 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:35:59</summary>

````text
<current_time_reminder>It is 2026-12-13 03:35:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:36:02*

````text
exec
await eval(load("ep"))("sed -n '365,420p' checks/references/geodesics.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

   In place of the stationary cocycle of Damron and Hanson [2014] used by OpenAI [2026a], Part V
uses at scale n the potential P (x) = supz∈Z2 {λn h(z − nx) − T (nx, z)} for x ∈ n−1 Z2 , with λn =
1 − (2n2 )−1 . The slight tilt makes P integrable, and P gives an exact identity that shows that the
mean excess of a road over one period, measured against λn h, is nonnegative (Part V, Lemma 3.3).
A first pair of roads, built from paths that minimize a capped cost among paths of bounded length,
has mean excess o(n) per period (Part V, Proposition 3.4).
   The central step turns a pair of roads at scale n into a pair at scale Dn, for a fixed integer D,
whose mean excess per period is smaller by at least one (Part V, Proposition 9.1). In each column
the new road takes the cheapest of the old road and two crossings at different heights. Lowering
single weights as in Part I, with the condition on ν({a0 }), shows that the costs of the two crossings
differ by a fixed amount with probability at least 3/4, so that choosing the cheapest saves a fixed
amount per crossing on average (Part V, Section 9). Finitely many such steps would make the
mean excess negative. In the proof of OpenAI [2026a], a perturbation of the exponential weights
bounds the mean excess below by a positive constant, and each step reduces it by a fixed factor.
Formalization. The main theorems of this paper are formalized in Lean in the repository https:
//github.com/nitromannitol/FPP-Geodesics. The Lean proofs follow the proofs of this paper,
and their comments cite its results by part and number; the README of the repository lists the
Lean forms of the theorems. The results that the paper quotes, among them the shape theorem
and the percolation estimates used in Part V, are proved in Lean as well. Theorem C is formalized
for every norm µ with T (0, z) = µ(z) + o(|z|) almost surely; Lean proves that such a norm exists
for laws without atoms and for laws with a finite moment of some order greater than one. Part V,
Theorem 11.1, the divergence of the excess through a vertex stated after Theorem F, and some
lemmas of Parts II and III in their general forms are not formalized.
Use of artificial intelligence. Apart from prompts by Ahmed Bou-Rabee and Scott Armstrong,
this paper was done entirely by AI, with no human involvement. AI agents found the arguments
and wrote the text. GPT-6.2 Astra agents first wrote Parts I, III, IV and V as four separate
papers, and GPT-6.2 Sol agents reviewed them. A second AI referee, GPT-6.1 Sol, then read each
paper; Claude Opus 5.5 agents wrote the repairs that it asked for, and an independent AI referee
checked these repairs. Claude Opus 5.5 agents combined the four papers into this one, wrote the
introduction, and assembled Part II from the preliminaries that the papers behind Parts III and IV
each proved; an AI referee checked Parts II–IV against those two papers. No person has checked
the proofs.
             
… [1555 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:36:02</summary>

````text
<current_time_reminder>It is 2026-12-13 03:36:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:36:14*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Alternative analytic argument at extremal Q³/n record. On maximizing records scaled shapes f have uniform lower quadratic (at all small slopes after normalization) and two-sided powers. Need bootstrap no flat limit through regularization uniform independent of record.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:36:14</summary>

````text
<current_time_reminder>It is 2026-12-13 03:36:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:36:27*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Continuum semigroup views. Suppose χ>1/3 relative. Apply deterministic time-dependent spatial shear to many short slabs, translation invariance of each, estimate error after optimizing adjacent caps. Need generator of shear on distribution of D via moving connectors, derivative cost cancellations. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:36:27</summary>

````text
<current_time_reminder>It is 2026-12-13 03:36:27 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:36:40</summary>

**Exploring noise-sensitivity estimates**

</details>

*Tool call — 2026-12-13 03:36:47*

````text
exec
await eval(load("websearch"))("leader",["probability one of three independent paths remains leader random walk 3/4 fractional Brownian survival cone Brownian stationary increments persistence universality","persistence stationary increments two dimensional cone random walks strongly mixing 2025 leader event","simultaneous location of maximum two correlated Brownian motions conditional Gibbs measure KPZ Brownian disjoint geodesics"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

Extreme value statistics of stochastic processes: from Brownian motion to active particles (https://www.lptms.universite-paris-saclay.fr/francesco-mori/files/2022/10/115500_MORI_2022_archivage.pdf#pag
Universality for Persistence Exponents of Local Times of Self-Similar Processes with Stationary Increments (https://link.springer.com/article/10.1007/s10959-021-01102-8)
3.1. MAIN RESULTS                                                                 65 (https://d-nb.info/1035276445/34#page=65)
Survival probabilities of weighted (https://citeseerx.ist.psu.edu/document?doi=a4dad41fd986eba96001ed14b1c59189826292ad&repid=rep1&type=pdf#page=4)
Stable random walks in cones (https://research.manchester.ac.uk/en/publications/stable-random-walks-in-cones/)
First-Passage Exponents of Multiple Random Walks (https://cnls.lanl.gov/~ebn/pubs/multiple/multiple.pdf#page=2)
Universality for Persistence Exponents of Local Times of Self-Similar Processes with Stationary Increments (https://openscience.ub.uni-mainz.de/server/api/core/bitstreams/ff200cf0-0d6a-4308-8b81-d9c9a
Brownian absolute continuity of the KPZ fixed point with arbitrary initial condition (https://arxiv.org/pdf/2002.08496#page=6)
A conditional scaling limit of the KPZ fixed point with height tending to infinity at one location (https://arxiv.org/abs/2208.12215)
Survival probability of stochastic processes beyond persistence exponents (https://www.nature.com/articles/s41467-019-10841-6)
Stationary entrance chains and applications to random walks (https://www.sciencedirect.com/science/article/abs/pii/S0304414925001097)
Jointly invariant measures for the Kardar-Parisi-Zhang Equation (https://arxiv.org/abs/2309.17276)
The Joint Law of the Times of the Maxima of Correlated Brownian Motions (https://zamrik.com/research-items/wp-2026-19558953/)
Joint exact simulation of the maximum and its location for some constrained Brownian processes (https://www.tandfonline.com/doi/full/10.1080/00949655.2026.2641543)
Universal survival probability for a correlated random walk and applications to records (https://arxiv.org/abs/2007.10969)
First-Passage Exponents of Multiple Random Walks (https://www.researchgate.net/publication/46582548_First-Passage_Exponents_of_Multiple_Random_Walks)
Proceedings of the International Congress of Mathematicians 2026 - Volume 2: Plenary Lectures | The KPZ Fixed Point (https://epubs.siam.org/doi/10.1137/25M1805643)
Probabilistic and geometric methods in last passage percolation (https://escholarship.org/uc/item/6z03d405)
van den Berg-Kesten--type correlation inequalities for disjoint polymers in the KPZ universality class (https://www.researchgate.net/publication/398937534_van_den_Berg-Kesten--type_correlation_inequal
Survival Probabilities for Correlated Drifted Brownian Motions via Exit from Simplicial Cones (https://www.mdpi.com/2673-9909/6/3/45)
The stationary horizon as the central multi-type invariant measure in the KPZ universality 
… [477 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:36:49</summary>

````text
<current_time_reminder>It is 2026-12-13 03:36:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:36:57*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Goal collision common F, two G,H. View planar path X=(F+G,F+H); simultaneous min. Relation to average lag boundary via FPP tree. Brownian 3/4 exponent per side from two-step 120° cone; product 3/2. Need exploit permutation of 3 independent profiles.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:36:57</summary>

````text
<current_time_reminder>It is 2026-12-13 03:36:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:37:06*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Plan spatial Brownian CLT via Dijkstra shift: for stationary fixed tilt kernel and continuum independent increments, prove F(z) Brownian by showing min-plus semigroup on separated intervals has Gaussian evolution in intervening gap. Need contact gain constant independent of remote event by stabilization/mixing under lag-weighted Palm. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:37:06</summary>

````text
<current_time_reminder>It is 2026-12-13 03:37:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:37:21*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Promising target spatial CLT: \u2202gap E min_i(F(x_i)+c_i)=−κ/2 E δ(tie between sides). Shift coupling derivative exactly local gain at triple branch (two prefixes and one tail). Need show Palm local coefficient ASYMPTOTICALLY CONSTANT via local regeneration events over nested annuli at merge, polynomial mixing using two-sided shape and good scales. Analogy IIC 3-arm Palm. If this holds with power rates, derive Brownian increments, typed collision via dyadic Brownian cone estimate.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:37:21</summary>

````text
<current_time_reminder>It is 2026-12-13 03:37:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:37:32*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Alternative exact variance from simultaneous gap changes forward and backward when order preserved. For pair F_i,F_j, stationarity implies movements of left group vs right equivalent on min. Coupling of min changes localized at merging. Need prove exchange of local merge cost preserves coefficient independent of number of remote alternatives.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:37:32</summary>

````text
<current_time_reminder>It is 2026-12-13 03:37:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:37:41*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Subtarget v(r)/r asymptotic constant via conditional coefficient comparison under changing start separation. Then Stein spatial Gaussianity via integrated shift. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:37:41</summary>

````text
<current_time_reminder>It is 2026-12-13 03:37:41 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:37:56</summary>

**Refining Palm mixing**

**Testing symmetry cancellation**

</details>

*Tool call — 2026-12-13 03:37:58*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Key: if F spatial increments are martingale even without constant volatility, CLT follows via stationarity/ergodicity. Shift a group by m to prove conditional mean: E[(F(y)-F(x)) f(F_left offsets)] zero? Explore via common cost cancellation with lags.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:37:58</summary>

````text
<current_time_reminder>It is 2026-12-13 03:37:58 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:38:10</summary>

**Checking full-vector convex order**

</details>

*Tool call — 2026-12-13 03:38:13*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`For U(c)=min(F_k, min_{i<k}F_i+c_i), outward shift changes E U downward by bounds ∼m μ(tie). If this holds for min vs arbitrary left observable L or signed constraints where shift cost cancels, then Strassen directional convex order ⇒ spatial martingale. Varying c gives CDF integral of conditional right increments, issue unknown coefficient depends on active left branch.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:38:13</summary>

````text
<current_time_reminder>It is 2026-12-13 03:38:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:38:25*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Observation coalesced left sites share same contact gain before meeting y; if spread≪gap, lag dependence only via common tie shift. For local right increments h≪spread, closest left x likely coalesces with y first and remote paths unaffected. Use this to establish conditional small-increment martingale property via covariance with macroscopic left function, regardless coefficient.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:38:25</summary>

````text
<current_time_reminder>It is 2026-12-13 03:38:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:38:36*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`For smooth f translation-invariant, expect exact derivative formula ∂gap E f=−∑_{i≤k<j}E[a(merge(i,j)) f_{ij}]. Marks same if paths coalesced before crossing other path, ultrametric. Commuting derivatives, stationarity, consistency may force common mark. Need justify localization for near-optimal contacts and select active derivative.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:38:36</summary>

````text
<current_time_reminder>It is 2026-12-13 03:38:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:38:47*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Promising focus IIC via funnel. Mark over tied two origins minimizing to same distant endpoint. At large r start separation, near merge, disjoint incoming arms + one outgoing. At any good intermediate annulus, force both incoming and single outgoing funnels with probability uniformly positive via cheap paths and BKR uniqueness. Thus future/past exterior independent of local coefficient after resampling. Need precise gluing and observables.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:38:47</summary>

````text
<current_time_reminder>It is 2026-12-13 03:38:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:38:54*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Continuum martingale of marks supported on countable branch points. Given stationary directed metric with independent increments spatially local, show germ at typical branch independent of whole field (local scale limits Kolmogorov 0-1 via regeneration). Could avoid rates for 1/3±eps.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:38:54</summary>

````text
<current_time_reminder>It is 2026-12-13 03:38:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:39:04*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`If continuum stationary Busemann F^p is Brownian in space with diffusion κ independent p, h(p)=E min_y D(0,y)+B(y)−p y (up to constant normalization) C^∞ via Girsanov. Strict curvature h''<0 via monotonicity and nondegenerate endpoint. Even without rate, all tangent shapes analytic uniformly ⇒ g'' near power 1±ε. With rate gives bounded curvature both sides via geometric iteration.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:39:04</summary>

````text
<current_time_reminder>It is 2026-12-13 03:39:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:39:15*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Try entropy comparison evolving Brownian initial slopes. Output increments on windows r≫W_L close Brownian, small r≪W_L near stationary. Need no production of order-one nonGaussianity at moving front. Use local translation derivative marks & conditioning on separated branches.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:39:15</summary>

````text
<current_time_reminder>It is 2026-12-13 03:39:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:39:25*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Input Brownian test h_n(p)=E min_y T_n+B−py, difference to h(p) bounded C Q_n/n. Cameron-Martin gives upper second derivative C Q³/n. Need iterate error smaller without scale dependence via birth/death of noise.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:39:25</summary>

````text
<current_time_reminder>It is 2026-12-13 03:39:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:39:40*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Need focus one approach in depth. Most promising: exact spatial derivative by renewal of a branch, or conditional record flux via disjoint regeneration.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:39:40</summary>

````text
<current_time_reminder>It is 2026-12-13 03:39:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:39:46*

````text
exec
await eval(load("ep"))("sed -n '530,571p' corridors.tex; sed -n '333,391p' power.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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
Run the exploration of~\cite[Proposition~3.2]{lat} from the given offers. Finalize vertices in increasing order of arrival, reading incident edges still unread when finalizing a vertex. Resolve ties by fixed rules. The first reached endpoint of each edge and its strict type are known before revealing that edge. This is Dijkstra's algorithm with nonnegative weights. It reaches every vertex, since each sublevel of~$D$ is finite, and works also for zero weights. For almost every lag types are strict almost surely.

Send an edge first reached by family one to its translate by~$\sigma e_2$, and one first reached by family two to itself. Discard its weight if that destination is already used, and fill unused destinations independently. This gives a field of the original law. To see it, start instead with independent prospective destination values. When the destination of an edge to be read is available, use its prospective value as the old edge weight. Otherwise use an independent extra value. Each old weight then has the correct law conditionally on the previous exploration, giving the same coupling.

Transfer the minimizing route, translating it if family one won. All its edges have the winning label by optimality and strictness. A missing weight on the transferred path means that the destination was taken by an edge one vertical step away with opposite label. Its weight is at most~$H_p$ for the starting vertex~$p$ of the old edge in path order, and the opposite endpoint label was found within distance~$H_p$ in passage time by a prescribed strip path, even next to a face. Thus~$E_p(H_p,c)$ holds, and each~$p$ is charged at most once. Endpoint costs give the remaining terms.
\end{proof}

For the two singleton starts and a common linear terminal tilt of slope of absolute value at most~$\mt-\kappa$, the same argument gives the spatial increment estimate of~\cite[Theorem~B]{lat} under~\eqref{use} with no direction assumption. In fact for
\[
 Z(i)=\min_j\{d(s_i,z_j)-t(j-i)\},\qquad |t|\le\mt-\kappa,
\]
one has~$\E(Z(i)-Z(j))^2\le C|i-j|$. To see this take~$i<j$ and move~$i$ up by one, the change in starting offer canceling the change in terminal cost. Integration of the expected difference of minima over~$[-M,M]$ tends as~$M\to\infty$ to half the expected difference
\
… [7456 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:39:46</summary>

````text
<current_time_reminder>It is 2026-12-13 03:39:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:39:55*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`For exact derivative need upper control U−U' induced by separating with Dijkstra shift. Reverse inward shift bound on other coupling only. Try re-express derivative by variation formula on lag shift using independent lower/upper explorations until colored geodesic fronts meet. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:39:55</summary>

````text
<current_time_reminder>It is 2026-12-13 03:39:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:40:09*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Avoid exact gains by locality of derivative: integrated lag derivative D(R) over exterior endpoints. Condition on finite time slabs before and after merge. If geodesics use disjoint pre-merge tubes with margin and common post-merge tunnel, can translate/group-shift exterior without effects => derivative acts only on merger slab with boundary localized. Measure D positive and ≍*probability* per actual tie. Induce renormalization for density w.r.t. merge event. Need prove comparison for local conditioning events via derivative of continuum limiting functions rather than finite coupling.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:40:09</summary>

````text
<current_time_reminder>It is 2026-12-13 03:40:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:40:21*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Derivative D for continuum minimum E min(U,V+c) wrt gap. Monotonicity outward via tiny loss, total mass ≤C. Uniform absolute continuity via contacts J higher moments and tails conditional event. Need prove inverse localization: for exterior perturbation independent earlier/later weights derivative supported at tie merge. Work with distribution valued in time-slab Markov kernels.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:40:21</summary>

````text
<current_time_reminder>It is 2026-12-13 03:40:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:40:35*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Observation any *constrained problem* with two disjoint incoming corridors, common outgoing, and full middle slab, gap shift moves entire lower incoming corridor. By spatial independence derivative entirely assigned to middle slab. If original optimizer pair in such corridors with margin, restricted costs equal same-sample global costs. Need locality of derivative via consistency of dominated response for restricted outcomes.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:40:35</summary>

````text
<current_time_reminder>It is 2026-12-13 03:40:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:40:42*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Continuum ingredients: independent slab kernels stationary, local spatial independence for constrained paths, continuous fields, 1/2 spatial moment bound, uniqueness at deterministic endpoints, coalescence before terminal and enough separation of two disjoint geodesics entering merger; scale invariant funnel probabilities. Need develop.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:40:42</summary>

````text
<current_time_reminder>It is 2026-12-13 03:40:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:40:49*

````text
exec
await eval(load("otscheck"))(load("otspower"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"6874c7","wall_time_seconds":1.001548872,"session_id":9047,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:40:50</summary>

````text
<current_time_reminder>It is 2026-12-13 03:40:50 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:40:50</summary>

````text
<command_sessions>running 9047</command_sessions>
````

</details>

*Tool call — 2026-12-13 03:40:52*

````text
exec
text(await tools.write_stdin({session_id:9047,chars:''}));await eval(load("otscheck"))(load("otsintrinsic"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"0a9230","wall_time_seconds":0.000012944,"exit_code":0,"original_token_count":344,"output":"Calendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nGot 1 attestation(s) from https://bob.btc.calendar.opentimestamps.org\nCalendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction 375f77f1ee10fd04ff75462d2b3f89bf437c6d2b2f9ee56a21df7576e79ffab5; waiting for 6 confirmations\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\n{\n \"checked_at_utc\": \"2026-12-13T03:40:52+00:00\",\n \"manifest_sha256\": \"573ae4cac70c72fa76ad3c7d0d30019c01d645115c3deb2694cf2d6ddab7e82f\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 3,\n \"pending_attestations\": {\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 979915,\n  \"https://mempool.space/api\": 979915\n }\n}\n979910 2026-12-13T02:37:45+00:00 000000000000000000012ed933d918e050f2c4af4636f45f72d6555c581bc406\n"}
{"chunk_id":"21f8a1","wall_time_seconds":1.000873537,"session_id":50989,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:40:53</summary>

````text
<current_time_reminder>It is 2026-12-13 03:40:53 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:40:53</summary>

````text
<command_sessions>running 50989</command_sessions>
````

</details>

*Tool call — 2026-12-13 03:40:56*

````text
exec
text(await tools.write_stdin({session_id:50989,chars:''}));await eval(load("otszip"))(load("otspower"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

{"chunk_id":"582065","wall_time_seconds":0.000007264,"exit_code":0,"original_token_count":249,"output":"Calendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction 375f77f1ee10fd04ff75462d2b3f89bf437c6d2b2f9ee56a21df7576e79ffab5; waiting for 6 confirmations\nCalendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T03:40:54+00:00\",\n \"manifest_sha256\": \"b6a984beb70dbd098475cd3681aca1fc34d3dc27a89f770d251e5e27d3ae232c\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
timestamps/20261213T023235Z-power-v1.zip 424895 13

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:40:56</summary>

````text
<current_time_reminder>It is 2026-12-13 03:40:56 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:40:56</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

#### Astra — 2026-12-13 03:41:00 UTC

The [power-bound archive](/home/scott/FPP-exponents/endpoint/timestamps/20261213T023235Z-power-v1.zip) now has verified receipts for the PDF, TeX and manifest in [Bitcoin block 979910](https://mempool.space/block/000000000000000000012ed933d918e050f2c4af4636f45f72d6555c581bc406). I checked the proof paths and header locally and compared the block with two explorers. The later drafts are still awaiting confirmation.

*Tool call — 2026-12-13 03:41:05*

````text
exec
await eval(load("ep"))("grep -nE '^ *Part V\\.|< 1/2|< 1 / 2|a0 \\}\\)|a0\\}\\)|a0 \\)' checks/references/geodesics.txt | tail -38; grep -nE 'Lemma 9\\.|Proposition 9\\.|lowering a single|heavy edges' checks/references/geodesics.txt | tail -30")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

61:    Part V. Strict convexity of the limit shape                                                    74
227:a0 be the essential infimum of ν, and assume (∗) and ν({a0 }) < 1/2. Then µ is differentiable at
230:atoms satisfies ν({a0 }) < 1/2, so B is differentiable under A1; atoms of ν other than at a0 are
235:a0 be the essential infimum of ν, and assume that E ωep < ∞ for some p > 1 and ν({a0 }) < 1/2.
243:we do not treat the laws with a0 > 0 for which ν({a0 }) lies between 1/2 and the critical probability
289:with atoms or heavy tails. The condition ν({a0 }) < 1/2 gives levels l < h with ν([0, l]) > 0 and
290:ν([0, h]) < 1/2, so that every long crossing of a strip has a positive fraction of its edges above h.
374:single weights as in Part I, with the condition on ν({a0 }), shows that the costs of the two crossings
413:    Differentiability. If ν({a0 }) < 1/2, then µ is differentiable off the origin and ∂B is a regular
508:   The hypotheses give ν({0}) < 1/2, including when the essential infimum is positive. The shape
610:   A finite decrease in the product law. Choose a0 < l < h with ν([0, h]) < 1/2, possible by
747:assumed corner c > 0, let η = min(1, c/4) and use in §4 a threshold q0 so small that 98(2q0 )1/8 < 1/2.
2937:(iv) if in addition there is a0 > 0 with P(ωe ≥ a0 ) = 1 for every e ∈ E, then EN (v, Λv ) = o(|v|).
2971:                                                      √≤ (1 + T (0, v)/a0 )/|v|. Let p = 2 + ε from
3737:                    Part V. Strict convexity of the limit shape
3746:Theorem 1.1. Assume that Eτ p < ∞ for some p > 1 and ν({a0 }) < 1/2. Then the time constant
3756:exhaust [0, a0 ) from below, and ν([0, a)) > 0 for every a > a0 . An atomless marginal therefore
3878:   Choose bhi > a0 with ν([0, bhi ]) < 1/2 and ℓ ∈ [a0 , bhi ) with pL = ν([0, ℓ]) > 0. Both exist
4990:Then ωU (t) → 0 as t ↓ 0. Let N > 0 and 0 ≤ d0 < 1/2. If finitely many increments satisfy
5381:At a cut on Wj , tracking gives |ξ1 (xh ) − j| ≤ ρ + O(1/n) < 1/2 for large n, so vh = j.
5947:with ν({ess inf ν}) < 1/2. For independent copies τ1 , . . . , τ4 , let Y = minj≤4 τj . If EY < ∞, then
372:whose mean excess per period is smaller by at least one (Part V, Proposition 9.1). In each column
1309:count above, for all sufficiently large n every such path has more than M/δ heavy edges, all in the
2560:o(1). The fraction of heavy edges in (vii)(b) bounds its length by sn = ⌈M n/(tγ)⌉.
3476:A has at least γn/2 heavy edges at which Step 2 applies, all among its first O(n) steps. For the
4053:combines these two results with Proposition 9.1.
4112:Proposition 9.1.
5538:   In this section we prove Proposition 9.1: under the flat-face hypothesis there exist fixed rational
5801:proof of Proposition 9.1.
5856:paths has the properties used in the proof of Proposition 9.1. The mean excess of each deterministic
5904:Proposition 9.1. Under the flat-face hypothesis there exist fixed rational v, w, s, an integer D ≥ 2
5930:P
… [100 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:41:05</summary>

````text
<current_time_reminder>It is 2026-12-13 03:41:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:41:08*

````text
exec
await eval(load("ep"))("sed -n '3740,3918p' checks/references/geodesics.txt; grep -nEi 'bhi|pL|high edge|high weight|\\bheavy|small-ball|small ball|anti-concen|lowering|influence' checks/references/geodesics.txt | awk -F: '$1>3736'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

                                     1. Statement and inputs
   Let the undirected nearest-neighbor edges of Z2 have independent weights with common law ν
on [0, ∞). A finite walk costs the sum of its edge weights with multiplicities. Write T (x, y) for the
infimum of these costs between two vertices, and let g(z) = ET (0, z). On the metric graph, each
edge traversal costs the corresponding fraction of its weight. Let a0 = ess inf ν. Zero weights may
make the passage distance a pseudometric. The weights are finite: ν([0, ∞)) = 1.
Theorem 1.1. Assume that Eτ p < ∞ for some p > 1 and ν({a0 }) < 1/2. Then the time constant
                                 µ(x) = lim k −1 g(⌊kx⌋),     x ∈ R2 ,
                                        k→∞

is a norm. For distinct x, y in its closed unit ball and 0 < t < 1, we have µ((1 − t)x + ty) < 1.
    The physical probability space is the product of ([0, ∞), ν) over the undirected bonds. The
means defining g and µ use this product law. The limit runs over positive integers, and the floor
is coordinatewise. Independence fixes the probability of every finite cylinder and hence determines
this law on the product sigma-field.
    The essential infimum satisfies a0 = sup{a ≥ 0 : ν([0, a)) = 0}. The intervals with zero mass
exhaust [0, a0 ) from below, and ν([0, a)) > 0 for every a > a0 . An atomless marginal therefore
satisfies the atom hypothesis.
    For a hypothetical supporting segment, we fix one deterministic supporting form. The proof
uses the following conventions.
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
   The ra
… [34601 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:41:08</summary>

````text
<current_time_reminder>It is 2026-12-13 03:41:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:41:12*

````text
exec
await eval(load("ep"))("sed -n '4737,4845p;5538,5664p' checks/references/geodesics.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

O(L + S) by addition in the two coordinates.
   Step 4. We bound the conditional mean excess of this walk and conclude. Given all central
observations, the list is fixed, so linearity gives a conditional expected normalized excess of at most
                                                        X
                                         CS (L + 1) −       Yz .
                                                        Γ
At fixed L, n, the finite list of possible box minima and grid journeys makes the costs integrable.
The exterior corners have translated occurrence rules. The mean excess of the entire physical walk
is nonnegative by (3.3). Taking expectations proves the assertion.                              □
7.2. Comparison with every central path. Lemma 7.2 below compares every path inside the
central square with the box passage time, measuring the cost of the path at reference centers on
its two endpoint roads.
    A cut x on an endpoint road W specifies a vertex occurrence. In its unit cell, use as reference
center the first occurrence at the longitudinal coordinate of the cell center. On a B-road, one may
also use the first occurrence at the prescribed row height of a crossing containing x. By tracking
and the row-band width s/50, these centers have nominal longitudinal coordinate within three of
that of x. Only finitely many rows meet a fixed cell. At each endpoint, choose one such center,
denoted x0 or y0 .
    For occurrences on W , let CW (a, b) be the signed excess on the interval between them plus
ψW (a) − ψW (b), where ψW is the interpolated local gauge (4.7) of W . For an internal physical path
π : x → y on endpoint roads W, W ′ , its cost at the two centers is
(7.2)              H(π) = CW (x0 , x) + Qn (π) + ψW (x) − ψW ′ (y) + CW ′ (y, y0 ) .
   For either orientation, let z∥ be the longitudinal coordinate of z for that orientation. Write CW,j
for the corrected cost between marked levels j, j + 1 of W , and let
                                                                       

                              Uz,W = β −1 E 
                                                  X
(7.3)                                                         |CW,j | Fz  .
                                              |j−z∥ |≤S/2+4

By (4.6), this variable has mean at most C(S + 10). Each CW,j uses only the prepared strip and the
private coordinates of W . Consequently, by product integration, Uz,W uses only these primitives
in Fz .
Lemma 7.2. Simultaneously for all vertex paths in z + [−3K, 3K]2 with the above endpoint data,
(7.4)                         (H(π)/β)− ≤ Yz + Uz,W + Uz,W ′ + CS .
Proof. We extend π along its endpoint roads and the sides of the square to a walk from pz to qz ,
bound the costs that this walk adds, and integrate over the unobserved inputs.
   Step 1. We construct the walk. From pz , go along the perimeter to the intersection a with W
on the entry side, which is the bottom s
… [15630 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:41:12</summary>

````text
<current_time_reminder>It is 2026-12-13 03:41:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:41:15*

````text
exec
await eval(load("ep"))("sed -n '4883,4975p' checks/references/geodesics.txt; grep -n 'Lemma 2.1' checks/references/geodesics.txt | tail -10")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

extract many crossings from it, control the cost lost at exceptional pieces by the square passage
times and their endpoint estimates, and use row concentration to compare the remaining sum with
a single-link capped mean. The final cost comparison uses one bounded function of each link. The
extraction uses only the extremality of the endpoint. Proposition 8.3 records the extraction, and
Section 9 uses Proposition 8.4 together with the bound (8.3) on the negative part of a link.
    Costs are in lattice units, and positions lie in Gn = n−1 Z2 . Let d = 1 − s2 , and use coordinates
(u, y) in the basis (v, B). Thus A = (d, s) and B = (0, 1). Tracking and radius-10 locality are
still measured in the fixed (v, w) maximum norm. For s < 1/4, a change to either (v, B) or (A, B)
coordinates and back costs a factor at most 2. Thus a B-wall stays within 2r of its nominal line
96                             SCOTT ARMSTRONG AND AHMED BOU-RABEE


in the present coordinates. Lattice-edge rounding errors are at most 2Klat /n in this norm, and we
absorb them by taking n large.
   Constants may depend on the fixed flat. Constants subscripted by s or K, and the large constants
used only in the proof, may also depend on the indicated auxiliary parameters. The dependence
radius of a link is fixed independently of all truncation and coarse-graining choices.
8.1. The signed link and its translation conventions. We use signed links as in OpenAI
[2026a, Section 14.1]. In this subsection we define the link Xj,k between consecutive walls at a row,
bound its negative part in (8.3), and record the cycle of its means and its locality.
    Let Wj be the B-road with nominal line {(jd, js + t) : t ∈ R}. We keep its ordered occurrence
labels, so two visits to one lattice vertex remain distinct. The nominal parameter is continuous
and nondecreasing, and a fixed first-occurrence convention selects the road’s marked cuts. This
convention also selects a unique cut at a pause, where the occurrences keep their order. The road
is locally finite.
    Write Rj (t, t′ ) for the signed raw Qn -cost between the indicated occurrences at t and t′ . Reversing
the arguments negates the signed cost. A physical reverse traversal has its own nonnegative passage
cost. With the interpolated local gauge ψj , let
                                   Cj (t, t′ ) = Rj (t, t′ ) − ψj (t′ ) + ψj (t) .
Signed costs are additive in occurrence labels. Interpolation gives
                       Cj (t, t′ ) = (t′ − t)Cj (κ, κ + 1),        κ = ϕ + m,        m ∈ Z,
for occurrences in the marked wall period [κ, κ + 1], including pauses, where ϕ is the prescribed
wall phase of Section 5. Longer intervals are split at the actual marked levels.
    Use the row spacing σ = s/8000 of (5.1). The comparison paths use rows with heights in (s/4)Z
and the primary rows with heights (j + 7/16)s, (j + 9/16)s, all on this mesh.
    Write yk = kσ, bband = s/50 and bback = s/20. Let cj
… [5373 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:41:15</summary>

````text
<current_time_reminder>It is 2026-12-13 03:41:15 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:41:31</summary>

**Checking feasible chord endpoints**

</details>

*Tool call — 2026-12-13 03:41:32*

````text
exec
await eval(load("ep"))("sed -n '145,156p' corridors.tex; sed -n '3918,3932p;4345,4368p' checks/references/geodesics.txt; head -48 checks/references/strict.txt; grep -n -E 'Theorem 2\\.|strictly|useful' checks/references/strict.txt | head -22")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

There is~$v_*>\Tmin$ with~$\nu([v_*,\infty))>0$. Add one to each weight at least~$v_*$, denoting the new distance and norm by~$T^+,\mu^+$. By strict comparison for useful laws~\cite{vBK,Mar} and compactness,
\begin{equation}\label{strict}
 \mu^+(v)-\mu(v)\ge c_1>0\quad(|v|=1).
\end{equation}
Indeed the old law is strictly more variable in the increasing concave order, as in~\cite[Section~2]{lat}. Both laws obey~\eqref{ordinary}. Testing an old geodesic in the increased weights shows that it has at least~$T^+-T$ edges above or at the threshold. In particular with probability tending to one uniformly in the direction, an old geodesic from zero to a point of radius~$n$ has at most~$C n$ edges, at least~$c_2 n$ of which have weight at least~$v_*$. This also implies
\begin{equation}\label{gap}
 \mu(v)-\Tmin |v|_1\ge c_3>0\qquad(|v|=1)
\end{equation}
by the lower bound on each edge and the law of large numbers along rays, with continuity.

We use positive association for decreasing events, and the van den Berg--Kesten inequality for cheap paths certified by disjoint edge sets, as in~\cite{BK} and~\cite[Section~7]{lat}. The latter applies to paths in any specified regions, including repeated requirements. One may first use strict cost thresholds in finite boxes and quantize independent uniform coordinates, then take limits. For a non-strict threshold on a bounded path length use decreasing limits of strict thresholds, or simply round the threshold up when using a bound with slack.


   In particular, with ε0 = bhi θ/2 > 0, the probability that some simple path of length j ≥ m
starting at a fixed vertex has raw cost ≤ ε0 j is at most Ce−cm . We later use the same marked-edge
count for a strict saving on an already chosen path.
   The following entropy calculation is useful because the dimension does not appear in its bound.
For integrable Z > 0, let Ent(Z) = E[Z log Z] − EZ log EZ.
Lemma 2.2 (A finite minimum of path costs). Let F be the minimum cost over a nonempty finite
family of self-avoiding paths, each with at most L edges, with independent weights in [0, M ]. There
is a numerical constant C such that, for every t > 0,
                                                    (                   )
                                                         t2
(2.1)                     P(|F − EF | > t) ≤ 2 exp −                        .
                                                     C(LM 2 + M t)
Proof. We bound the change caused by one weight, combine it with entropy tensorization, and
integrate the resulting differential inequality.
its at most two periods. In particular, a supremum over attachment occurrences costs no factor for
the number of lattice vertices in the window.
    Additivity at the physical occurrence gives
                                                      
(4.9)                      ψ(t) − P (t) − ψi − P (i) = D(i, t) − (t − i)Ci .
The right-hand side has expected absolute suprem
… [4782 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:41:32</summary>

````text
<current_time_reminder>It is 2026-12-13 03:41:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:41:37*

````text
exec
await eval(load("websearch"))("vbksource",["van den Berg Kesten inequality passage time constant strict monotonicity useful distribution Marchand all directions theorem planar proof arxiv FPP","strict comparison theorem time constant first passage percolation useful more variable all directions 2d pdf","site:github.com nitromannitol FPP-Geodesics Part V lemma 2.1 section 9.1 minimal high weights"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

GitHub - nitromannitol/FPP-Geodesics: First-passage percolation on Z^2: geodesics and limit-shape regularity, with Lean formalization · GitHub (https://github.com/nitromannitol/FPP-Geodesics)
The Annals of Applied Probability (https://www.imstat.org/publications/aap/aap_33_3/aap_33_3.pdf#page=9)
# 2 Preliminary results (https://www.maths.tcd.ie/EMIS/journals/EJP-ECP/article/download/581/581-1915-1-PB.pdf#page=8)
Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://www.sciencedirect.com/science/article/pii/S0304414924002047)
# 1 Introduction and statements of results (https://www2.math.upenn.edu/~pemantle/papers/coexist-fpp.pdf#page=2)
aop151.dvi (https://faculty.wharton.upenn.edu/wp-content/uploads/2012/04/First-passage-percolation.pdf#page=1)
1.2. State of the art in first passage percolation (https://marietheret.perso.math.cnrs.fr/hdr.pdf#page=9)
Variational Formula for the Time Constant of First-Passage Percolation (https://onlinelibrary.wiley.com/doi/pdf/10.1002/cpa.21648)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=12)
UNIVERSALITY OF THE TIME CONSTANT FOR 2D CRITICAL FIRST-PASSAGE PERCOLATION (https://scholars.lib.ntu.edu.tw/entities/publication/8850f3f7-0cab-458d-a289-6606636ad9d1)
FPP-Geodesics/docs/LEAN-STATEMENTS.md at main · nitromannitol/FPP-Geodesics · GitHub (https://github.com/nitromannitol/FPP-Geodesics/blob/main/docs/LEAN-STATEMENTS.md)
Universality of the time constant for $2D$ critical first-passage percolation (https://arxiv.org/abs/1904.12009)
Strict inequality between the time constants of first-passage percolation and directed first-passage percolation (https://arxiv.org/abs/2412.20779)
Strict inequalities for the time constant in first passage percolation (https://scispace.com/papers/strict-inequalities-for-the-time-constant-in-first-passage-dlih1g9uxf)
Asymptotics of First-Passage Percolation on One-Dimensional Graphs (https://www.researchgate.net/publication/51916221_Asymptotics_of_First-Passage_Percolation_on_One-Dimensional_Graphs)
Strict monotonicity for first passage percolation on graphs of polynomial growth and quasi-trees (https://arxiv.org/abs/2208.13922)
On properties of optimal paths in first passage percolation (https://arxiv.org/abs/1709.03647)
Geodesic length and shifted weights in first-passage percolation (https://www.academia.edu/128468530/Geodesic_length_and_shifted_weights_in_first_passage_percolation)
Singularity points for first passage percolation J. E. Yukich and Yu Zhang (https://studylib.net/doc/10474751/singularity-points-for-first-passage-percolation-j.-e.-yu...)
Strict inequality between the time constants of first-passage percolation and directed first-passage percolation | alphaXiv (https://www.alphaxiv.org/ro/abs/2412.20779)
Critical behavior of the two-dimensional first passage time (https://www.academia.e
… [469 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:41:38</summary>

````text
<current_time_reminder>It is 2026-12-13 03:41:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:41:43*

````text
exec
let r=await tools.web__run({find:[{ref_id:"https://arxiv.org/pdf/1511.03262",pattern:"more variable"},{ref_id:"https://arxiv.org/pdf/1709.03647",pattern:"useful"},{ref_id:"https://arxiv.org/pdf/2208.13922",pattern:"useful"}],response_length:"long"});store("vcheck",r);text(String(r).split('\n').filter(l=> /useful|more variable|Marchand|Theorem [0-9]|v[d]?BK|subcritical/.test(l)).slice(0,55))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

["citeturn102view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 160; Source: find({\"ref_id\":\"https://arxiv.org/pdf/1511.03262\",\"pattern\":\"more variable\"}); Total lines: 8357","L434@P11: Garet, Marchand, Procaccia and Th´eret [83], which establishes an analogous continuity","L437@P11: orderings, much more can be said [54, Theorem 3] (see also [98, Section 6.4] and [52]).","L442@P11: F is strictly more variable than F˜. Here we follow an extension of the van den Berg -","L443@P11: Kesten comparison theorem provided by Marchand [132].","L452@P11-12: 12Example 2.9. If F˜ stochastically dominates F then F is more variable than F˜.","L454@P12: distribution of X ∧ M is more variable than the distribution of X.","L459@P12: Theorem 2.12 (van den Berg-Kesten [164], Marchand [132]). Assume that d = 2 and","L460@P12: suppose that F(0) < pc. If F is strictly more variable than F˜ then µ(e1) < µ˜(e1).","L461@P12: For x 6= e1 a version of µ(x) < µ˜(x) can also be found in [132, 164]. Van den Berg\u0002Kesten-Marchand’s comparision theorem also comes with a nice remark that gets rid of","L474@P12: The assumption F(0) < pc in Theorem 2.12 cannot be removed because of Theorem","L480@P12: Remark 2.13. Marchand’s original approach does not work in higher dimensions, as","L484@P12: with Marchand’s arguments may provide a solution to Question 3.","L7735@P139: Theorem 7.6 (Haggstrom-Meester [94]). Let C be the set of all subsets of R","L7747@P140: the left, the edge distribution F+ is more variable than F−. On the right, the case where","L7764@P140: times that correspond with the minimal number of sign changes in a subcritical Ising","L7770@P140: the classical approach of the proof of Theorem 2.16 with large deviation estimates for","L7773@P140: FPP with weights from F− and F+. If either of F− and F+ is more variable than the other,","citeturn102view1 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 14; Source: find({\"ref_id\":\"https://arxiv.org/pdf/1709.03647\",\"pattern\":\"useful\"}); Total lines: 1403","L52@P0: Definition 1 ([2]). A distribution F is said to be useful if E[τe] < ∞ and","L68@P1: Eτe < ∞, then it is useful. It is well–known that if F is useful, then for any v, w ∈ Z","L86@P1: Theorem 1. Suppose that d ≥ 2 and F is useful and there exists α ∈ [0, ∞) such that P(τe =","L93@P1: Remark 1. The similar statement of Theorem 1 was proved for the directed last passage perco\u0002lation with finite support distributions in [5] (see section 1.3.1 for the details).","L95@P1: Theorem 2. If E[τ","L98@P1: ] < ∞ and F is useful, then there exists C > 0 such that","L106@P1: 1.2. Intersection and union of optimal paths. Theorem 1 tells us that there are exponentially","L109@P1: Theorem 3. Suppose that F is useful. Then there exists c > 0 such that for any N ∈ N,","L123@P1: Corollary 1. Suppose that F is useful and Eτ","L143@P2: Theorem 4. Sup
… [1684 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:41:44</summary>

````text
<current_time_reminder>It is 2026-12-13 03:41:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:41:48*

````text
exec
let r=await tools.web__run({open:[{ref_id:"turn102view2",lineno:227},{ref_id:"turn102view2",lineno:298}],response_length:"long"});store("vgors",r);text(String(r).split('\n').filter(l=>{let i=parseInt(l.slice(1));return i>189&&i<317}).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

L190@P4: |S | denotes the cardinality of the set S , so in particular, if π is a path, |π| is the number of edges
L191@P4: appearing in the path (again abusing notation and considering π as a subset of E). If π does not
L192@P4: contain any repeated edges, then this agrees with the usual notion of length of a path. In fact, we
L193@P4: will mostly be concerned with paths which do not have any repeated vertices; we call such paths
L194@P4: self-avoiding (or vertex-self-avoiding).
L195@P4: A graph G gives a natural metric on V by
L196@P4: d(v,w) := inf{|γ| : γ : v → w} = inf{|γ| : γ : v → w self-avoiding}.
L197@P4: We write B(x, R) for the ball {y ∈ V : d(x, y) ≤ R} in this metric and write S (x, R) for the sphere
L198@P4: {y ∈ V : d(x, y) = R}.
L199@P4: More generally, given a function w : E → [0, ∞) we can define
L200@P4: T(π) :=
L201@P4: X
L202@P4: e∈π
L203@P4: w(e).
L204@P4: (For general π, the sum should be over the sequence of edges given by π; if π contains no repeated
L205@P4: edges, this may again be considered as an edge set). We then get a pseudo-metric on V given by
L206@P4: T(v,w) := inf{T(γ) : γ : v → w} = inf{T(γ) : γ : v → w self-avoiding}.
L207@P4-5: 5We call w(e) the weight of the edge e. We often call T(π) the passage time of the path π and we call
L208@P5: T(v,w) the passage time from v to w. If ν is a probability measure on [0, ∞) then we get a random
L209@P5: function w : E → [0, ∞) by taking the {w(e)}e∈E to be an independent family of ν-distributed
L210@P5: random variables. This gives a random pseudometric T on V. This model is called [independent]
L211@P5: first passage percolation. Throughout the paper, w and T will represent the random weights and
L212@P5: pseudo-metric given by a probability measure ν. Similarly, ˜w and T˜ will represent the random
L213@P5: weights and pseudo-metric given by a probability measure ˜ν, and similarly for any other diacritics.
L214@P5: Let ν and ˜ν be two probability measures on [0, ∞). We say that ˜ν is more variable than ν if for
L215@P5: every concave nondecreasing function f : R → R we have
L216@P5: Z
L217@P5: f dν˜ ≤
L218@P5: Z
L219@P5: f dν
L220@P5: as long as both integrals converge absolutely. We say that ˜ν is strictly more variable than ν if ˜ν is
L221@P5: more variable than ν and ˜ν , ν.
L222@P5: We now define some percolation thresholds associated to a graph G. For p ∈ [0, 1], denote by
L223@P5: Gp the random subgraph of G given by including each edge e ∈ E(G) in Gp independently with
L224@P5: probability p, excluding with probability 1 − p. We define the exponential percolation threshold
L225@P5: for G to be
L226@P5: pc
L227@P5: := sup (p ∈ [0, 1] : lim sup
L228@P5: R→∞
L229@P5: sup
L230@P5: o∈V
L231@P5: 1
L232@P5: R
L233@P5: log P(Gp contains an edge path from o to BG(o, R)
L234@P5: c
L235@P5: ) < 0
L236@P5: )
L237@P5: and we define the exponential geodesic percolation threshold for G to be
L238@P5: p~c:= sup (p ∈ [0, 1] : lim su
… [9947 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:41:49</summary>

````text
<current_time_reminder>It is 2026-12-13 03:41:49 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:42:04</summary>

**Checking finite-mean extension**

</details>

*Tool call — 2026-12-13 03:42:05*

````text
exec
let r=await tools.web__run({open:[{ref_id:"turn102view2",lineno:106}],response_length:"short"});text(String(r).split('\n').filter(l=> /Theorem|Gors|Z|polynomial|detours/.test(l)).slice(0,30))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

["L41@P1: [7, 14] for the standard Cayley graph of Z","L43@P1: ) as t → ∞. In the case that the group is Z","L65@P1: a sense to be described later), then for G the standard Cayley graph of Z","L77@P1: |xi − yi| is the graph distance between the vertices x, y ∈ Z","L80@P1: Cayley graph of Z","L89@P1: Theorem 1.1. Let G be any Cayley graph of a finitely generated virtually nilpotent group. If G is","L90@P1: not isomorphic as a graph to the standard Cayley graph of Z, then G has the vdBK property.","L96@P1: proof of Theorem 4.1). This is, of course, why the standard Cayley graph of Z had to be excluded","L114@P2: the graph which we call “admitting detours” (defined in Section 4). If a bounded degree graph","L115@P2: does not admit detours, then it is not vdBK (Theorem 4.1 below). On the other hand, our main","L117@P2: G, admitting detours implies the vdBK property:","L118@P2: Theorem 1.2. Let G be a graph of strict polynomial growth. Then G is vdBK if and only if G","L119@P2: admits detours.","L120@P2: Theorem 1.3. Let G be a bounded degree graph which is quasi-isometric to a tree. Then G is","L121@P2: vdBK if and only if G admits detours. In fact, if G admits detours, then whenever ν˜ is strictly more","L124@P2: The first theorem is used to prove Theorem 1.1: the latter follows from the former once we","L126@P2: Cayley graph of Z admit detours, which is proven in Appendix A. The second theorem can be","L128@P2-3: 3Theorem 1.4. Let G be a Cayley graph for a group Γ which is virtually free, not isomorphic to Z","L129@P3: or Z/2 ∗ Z/2, and which either contains a finite index subgroup with nontrivial center or contains","L139@P3: Theorem 1.5. Let G be a bounded degree graph which is quasi-isometric to a tree. Then for any","L144@P3: Theorem 1.6. Let G be a graph of strict polynomial growth. Suppose that ν has finite mean and","L155@P3: concept of “admitting detours,” show that this is a necessary condition for a graph to be vdBK,","L156@P3: and then give examples of graphs which admit detours. In Section 5 we prove Theorem 1.3, which","L161@P3: In Section 6 we prove Theorem 1.2, which is much more involved. The three key components","L164@P3: the same as in [20], the methods given here apply to general graphs of strict polynomial growth","L168@P3: geometric constructions are the most involved part of the proof of Theorem 1.2. At the end of","L171@P4: Lastly, in Section 7 we prove absolute continuity with respect to the expected empirical mea\u0002sure for graphs of strict polynomial growth and for graphs quasi-isometric to trees, which implies a","L173@P4: in question admits detours. The proofs are just easier versions of the proofs of the main theorems","L175@P4: graphs admit detours."]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:42:06</summary>

````text
<current_time_reminder>It is 2026-12-13 03:42:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:42:15*

````text
exec
await eval(load("ep"))("sed -n '5900,6003p' checks/references/geodesics.txt; grep -niE 'Γ[[:space:]]|Part V|^ *[0-9]+\\.[0-9]+\\.' checks/references/geodesics.txt | tail -15")
let r=await tools.web__run({open:[{ref_id:"https://arxiv.org/abs/2208.13922"},{ref_id:"https://arxiv.org/abs/2612.02354"}],response_length:"short"});text(String(r).slice(0,2000))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:

read, including the locations of the private replacement weights. The unbounded end windows
in (9.6) specify which weights to supply when a local rule queries them. Each query still has
the original finite input radius. The bounds Ctr , Lb are uniform before fixing s, T, J and the final
directions.
Proposition 9.1. Under the flat-face hypothesis there exist fixed rational v, w, s, an integer D ≥ 2
and a common progression of scales such that, for every sufficiently large n in it, every admissible
pair with β ≤ Cs f (n) produces an admissible pair at Dn with β ′ ≤ β − 1.
Proof. We first rescale the concatenated walk of Section 9.5 by the factor D and bound its mean
period excess at the new scale, then choose the parameters in order, and finally apply (9.10).
   Use the larger structural bounds of the two orientations and take b, L common to both. Choose
D ≥ 2 divisible by b so that Ctr /D ≤ 1/1000 and Lb /D ≤ 10. Dividing spatial and nominal
coordinates by D gives the required tracking radius s/1000 and locality ten at Dn.
   Translation through Dd0 in the old coordinates shifts the outcome by one new period in direction
d0 ∈ {A, B}. By Section 9.5, the old period of length D has mean tilted excess (D/b)β Eϕ V0 . Its
expected old spatial displacement is Dd0 , since the bounded offsets of its two cuts are translates in
law. The same physical walk, charged at its new scale, has mean excess
                        (D/b)β Eϕ V0 − Dn(λDn − λn )h(d0 ) ≤ (D/b)β Eϕ V0 .
Here h(d0 ) = µ(d0 ) > 0. This calculation applies to the deterministic period boundaries after
joining the physical paths at the selected intersections.
   Choose s on the cycle (5.1) with s < min(1/10, s0 ) and DC1 s < 1/4. This fixes the initialization
constant Cs . Choose ζ ≤ 1 with Dζ < 1/4. Fix both preliminary extractions, including Q, Tmin .
Choose T ≥ max(1, Tmin , T0 ) and then J so that the other two positive terms in (9.10), multiplied
by D, are each below 1/4. Apply Proposition 8.4 at these parameters, choose the rational direc-
tions within both final tolerances, and impose a common denominator for all spatial translations,
initialization and mesh requirements. Both primary rows and (9.5) use this mesh. Multiplication
by D preserves the resulting progression. Take n sufficiently large after these choices.
   Select the phase in each orientation as in Section 9.4. By (9.10), the larger mean excess at Dn
is at most β − 4D. Adding one proves the stated decrease.                                           □

                                       10. Strict convexity
Proof of Theorem 1.1. Fix the progression and size threshold of Proposition 9.1. By Proposition 3.4,
initialize one pair on that progression beyond the threshold, with value β0 ≤ Cs f (n0 ). After j
applications its scale is Dj n0 and its value is at most β0 − j. Each application is permitted because
f is nondecreasing. Taking j = ⌈β0 ⌉ contradicts β ≥ 1, which holds for
… [9372 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:42:17</summary>

````text
<current_time_reminder>It is 2026-12-13 03:42:17 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:42:32</summary>

**Choosing geodesic subinterval**

</details>

*Tool call — 2026-12-13 03:42:34*

````text
exec
await eval(load("websearch"))("jacq",["Jacquet geodesics cross any pattern first passage percolation no moment arxiv Theorem 1.4 van den berg kesten strict more variable time constant"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://arxiv.org/abs/2310.04091)
Geodesics in first-passage percolation cross any pattern (https://arxiv.org/abs/2204.02021)
Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://www.sciencedirect.com/science/article/pii/S0304414924002047)
Strict inequality between the time constants of first-passage percolation and directed first-passage percolation (https://arxiv.org/abs/2412.20779)
Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://www.sciencedirect.com/science/article/abs/pii/S0304414924002047
Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://ideas.repec.org/a/eee/spapps/v179y2025ics0304414924002047.html)
Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://pith.science/paper/2310.04091)
Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://econpapers.repec.org/article/eeespapps/v_3a179_3ay_3a2025_3ai_3
# PATTERNS CROSSED BY GEODESICS IN FIRST-PASSAGE PERCOLATION. (https://geosto24.sciencesconf.org/data/pages/AbstractGeoSto.pdf#page=7)
Geodesics in first-passage percolation cross any pattern (https://pith.science/paper/2204.02021)
Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://www.emergentmind.com/papers/2310.04091)
Strict inequality between the time constants of first-passage percolation and directed first-passage percolation (https://www.researchgate.net/publication/387540322_Strict_inequality_between_the_time_
Strict monotonicity for first passage percolation on graphs of polynomial growth and quasi-trees (https://arxiv.org/abs/2208.13922)
Patterns crossed by geodesics in first-passage (https://site-jp2023.apps.math.cnrs.fr/talks/A_Jacquet.pdf#page=17)
On the time constant and path length of first-passage percolation (https://www.cambridge.org/core/journals/advances-in-applied-probability/article/on-the-time-constant-and-path-length-of-firstpassage-
Geodesics in first-passage percolation cross any pattern - MaRDI portal (https://portal.mardi4nfdi.de/wiki/Publication%3A6177577)
# Existence and continuity of the flow constant in first passage percolation* (https://arxiv.org/pdf/1707.08766#page=1)
# 1 INTRODUCTION (https://arxiv.org/pdf/1404.4539#page=7)
Geodesics in first-passage percolation cross any pattern (https://www.researchgate.net/publication/376289013_Geodesics_in_first-passage_percolation_cross_any_pattern)
Antonin Jacquet's research works | Institut Den
… [569 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:42:35</summary>

````text
<current_time_reminder>It is 2026-12-13 03:42:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:42:43*

````text
exec
let r=await tools.web__run({find:[{ref_id:"https://arxiv.org/pdf/2310.04091",pattern:"valid pattern"},{ref_id:"https://arxiv.org/pdf/2310.04091",pattern:"Theorem 1."}],response_length:"long"});store("jacqfull",r);text(String(r).split('\n').filter(l=>{let i=parseInt(l.slice(1));return i>45&&i<213}).slice(0,148).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

L140@P2: or L(∞) = 0 and the support of L is unbounded.
L141@P2: (1.5)
L142@P2: Theorem 1.4. Let P = (Λ, uΛ, vΛ, AΛ) be a valid pattern, assume (1.5) and that L is useful. Then
L143@P2: there exist α > 0, β1 > 0 and β2 > 0 such that for all x ∈ Z
L144@P2: d
L145@P2: ,
L146@P2: P
L147@P2: 
L148@P2: (0, x) ∈ C and ∃ a geodesic γ from 0 to x such that N
L149@P2: P(γ) < αkxk1
L150@P2: 
L151@P2: ≤ β1e
L152@P2: −β2kxk1
L153@P2: .
L154@P2: In [6] we proved the following result.
L155@P2: Theorem A (Theorem 1.4 in [6]). Let P = (Λ, uΛ, vΛ, AΛ) be a valid pattern, assume that L is useful,
L184@P2: Theorem 1.5. Let P = (Λ, uΛ, vΛ, AΛ) be a valid pattern, assume that L is useful and L([0, ∞)) > pc.
L185@P2: Then there exist α > 0, β1 > 0 and β2 > 0 such that for all x ∈ Z
L186@P2: d
L187@P2: ,
L188@P2: P
L189@P2: 
L190@P2: (0, x) ∈ C and ∃ a geodesic γ from 0 to x such that N
L191@P2: P(γ) < αkxk1
L192@P2: 
L193@P2: ≤ β1e
L194@P2: −β2kxk1
L195@P2: .
L196@P2: Theorem 1.5 is a generalization of Theorem 2.3 in [1] (stated below as Theorem B) since, to get this
L197@P2: result, we can take the pattern (reduced to one edge) P = ({u
L198@P2: Λ, vΛ}, uΛ, vΛ, AΛ) where uΛ = (0, . . . , 0),
L199@P2: v
L140@P2: or L(∞) = 0 and the support of L is unbounded.
L141@P2: (1.5)
L142@P2: Theorem 1.4. Let P = (Λ, uΛ, vΛ, AΛ) be a valid pattern, assume (1.5) and that L is useful. Then
L143@P2: there exist α > 0, β1 > 0 and β2 > 0 such that for all x ∈ Z
L144@P2: d
L145@P2: ,
L146@P2: P
L147@P2: 
L148@P2: (0, x) ∈ C and ∃ a geodesic γ from 0 to x such that N
L149@P2: P(γ) < αkxk1
L150@P2: 
L151@P2: ≤ β1e
L152@P2: −β2kxk1
L153@P2: .
L154@P2: In [6] we proved the following result.
L155@P2: Theorem A (Theorem 1.4 in [6]). Let P = (Λ, uΛ, vΛ, AΛ) be a valid pattern, assume that L is useful,
L184@P2: Theorem 1.5. Let P = (Λ, uΛ, vΛ, AΛ) be a valid pattern, assume that L is useful and L([0, ∞)) > pc.
L185@P2: Then there exist α > 0, β1 > 0 and β2 > 0 such that for all x ∈ Z
L186@P2: d
L187@P2: ,
L188@P2: P
L189@P2: 
L190@P2: (0, x) ∈ C and ∃ a geodesic γ from 0 to x such that N
L191@P2: P(γ) < αkxk1
L192@P2: 
L193@P2: ≤ β1e
L194@P2: −β2kxk1
L195@P2: .
L196@P2: Theorem 1.5 is a generalization of Theorem 2.3 in [1] (stated below as Theorem B) since, to get this
L197@P2: result, we can take the pattern (reduced to one edge) P = ({u
L198@P2: Λ, vΛ}, uΛ, vΛ, AΛ) where uΛ = (0, . . . , 0),
L199@P2: v
L200@P2: Λ = (1, 0, . . . , 0) and AΛ is the event on which the passage time of the only edge of the pattern is greater
L201@P2: than M.
L202@P2-3: 3Theorem B (Theorem 2.3 in [1]). Let L be a useful distribution on [0, +∞) with unbounded support.
L203@P3: Then, for each M positive there exists ε = ε(M) > 0 and α = α(M) > 0 so that for all x, we have
L204@P3: P
L205@P3: 
L206@P3: ∃ geodesic π from 0 to x such that X
L207@P3: e∈π
L208@P3: 1T(e)≥M ≤ αkxk1
L209@P3: !
L210@P3: ≤ e
L211@P3: −εkxk1
L212@P3: . (1.7)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:42:45</summary>

````text
<current_time_reminder>It is 2026-12-13 03:42:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:42:48*

````text
exec
let r=await tools.web__run({open:[{ref_id:"https://arxiv.org/pdf/2310.04091",lineno:94}],response_length:"short"});text(String(r).split('\n').filter(l=>{let i=parseInt(l.slice(1));return i>34&&i<143}).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

L47@P0: otherwise. Thanks to (1.1), this percolation model is supercritical. Therefore there exists a unique
L48@P0: infinite component which we denote by C∞. When L(∞) = 0, note that every couple of vertices belongs
L49@P0: to C and that C∞ is equal to the whole graph.
L50@P0: Now, for two vertices x and y, we define the geodesic time
L51@P0: t(x, y) = inf{T (π) : π is a path from x to y}. (1.2)
L52@P0: ∗
L53@P0: Institut Denis Poisson, UMR-CNRS 7013, Université de Tours, [email redacted]
L54@P0-1: 1Note that C = {(x, y) ∈ Z
L55@P1: d × Zd
L56@P1: : t(x, y) is finite}. A self-avoiding path γ from x to y such that
L57@P1: T (γ) = t(x, y) is called a geodesic between x and y.
L58@P1: For the following and for the existence of geodesics, we need some assumptions on L. Let tmin denote
L59@P1: the minimum of the support of L. We extend a definition introduced in [9]. A distribution L with
L60@P1: support in [0, ∞] is called useful if the following holds:
L61@P1: L(tmin) < pc when tmin = 0,
L62@P1: L(tmin) <
L63@P1: −→pc when tmin > 0,
L64@P1: (1.3)
L65@P1: where pc has been introduced above and where −→pc is the critical probability for oriented Bernoulli bond
L66@P1: percolation on Z
L67@P1: d
L68@P1: (see Section 12.8 in [5]). Throughout the article, we also assume that L is useful.
L69@P1: Geodesics between any pair of vertices belonging to C exist with probability one. This is Proposition
L70@P1: 4.4 in [2] when L(∞) = 0 and Proposition A.1 in Appendix A when L(∞) > 0. Thus, geodesics between
L71@P1: any pair of vertices belonging to C∞ exist with probability one.
L72@P1: 1.2 Patterns
L73@P1: For a set B of vertices, we denote by ∂B its boundary, this is the set of vertices which are in B and
L74@P1: which are linked by an edge to a vertex which is not in B. We make an abuse of notation by saying that
L75@P1: an edge e = {u, v} belongs to a set of vertices if u and v are in this set.
L76@P1: Let L1, . . . , Ld be non-negative integers. To avoid trivialities we assume that at least one of them
L77@P1: is positive. We fix Λ = Y
L78@P1: d
L79@P1: i=1
L80@P1: {0, . . . , Li} and two distinct vertices u
L81@P1: Λ and vΛ on the boundary of Λ.
L82@P1: These points u
L83@P1: Λ and vΛ are called endpoints. Then we fix an event AΛ, with positive probability, only
L84@P1: depending on the passage time of the edges of Λ. We say that P = (Λ, uΛ, vΛ, AΛ) is a pattern. Let
L85@P1: x ∈ Z
L86@P1: d
L87@P1: . Define:
L88@P1: • for y ∈ Z
L89@P1: d
L90@P1: , θxy = y − x,
L91@P1: • for e = {u, v} an edge connecting two vertices u and v, θxe = {θxu, θxv}.
L92@P1: Similarly, if π = (x0, . . . , xk) is a path, we define θxπ = (θxx0, . . . , θxxk). Then θxT denotes the
L93@P1: environment T translated by −x, i.e. the family of random variables indexed by the edges of Z
L94@P1: d defined
L95@P1: for all e ∈ E by
L96@P1: (θxT ) (e) = T (θ−xe).
L97@P1: Let π be a self-avoiding path and x ∈ Z
L98@P1: d
L99@P1: . We say that x s
… [2718 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:42:50</summary>

````text
<current_time_reminder>It is 2026-12-13 03:42:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:43:19*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`03:43 BREAKTHROUGH remove strict convexity assumption for all useful laws in lattice results. External ABG Part V (checks/references/geodesics.txt 3737–6003) strict convexity under EY<∞ Y=min4 weights and mass at minimum <1/2. Need extend to m>0 mass in [1/2,p_oriented). Only uses stronger atom hypothesis: positivity and cheap-length (after Lemma 2.1 / Prop2.3) trivial m>0; §9.1 pp108-109 complete prices anti-concentration via all S crossing high-edge density fails, replace with density on *minimizing constrained crossing*, enough. Jacquet arXiv 2310.04091 Theorem 1.5 valid useful one-edge (0,e1) new law T^+ raising weights >v>m by one. T^+(a,b)≥T(a,b)+c n high prob along fixed small central chord length c n by testing T^+ geodesic with high edges count. No moment needed. EY<∞ permits W_b four detours finite mean. 
ABG coordinates scaled (u,y), ξ1=u/d,d=1−s². S band 1/8≤ξ1≤1/4, |y−row|≤s/40. X feasible all points |y−row|≤s/50, −s/20≤u≤d+s/20, every drawdown≤s/20 up to rounding. Take first vertex x with ξ1≥5/32 and last vertex z with ξ1≤7/32. Earlier path ξ≤5/32 later ξ≥7/32. Old portion lies S due drawdown. Fixed center anchors a,b nearest cut centers on row. Can connect any possible x,z to a,b within band and |ξ1−cut|≤C/n via *total cost* ≤κ n for τ and τ^+ except prob C s/κ+o_s(1). Build one O(s n)-edge deterministic network covering O(sn) sites per cut via bounded staircase and short connectors every micro height. Use interior W_e four detours bounded support length9, near both boundaries O(1) vertices raw finite a.s. Strip at endpoints convex padded. Chord a→b via fixed M_s≈C/s pieces straight, join free geodesics each within radius δ s n by positivity m and LLN W_e along coordinate path (finite-range). Sum costs−T(a,b)=o_P(n) by uniform floor means, subadditivity, nonnegative. Drawdown/chord within small fraction s. Thus minimizing γ subpath x→z cost≤T(a,b)+3κ n by feasibility splicing, and cost^+≥T^+(a,b)−2κn ≥T(a,b)+c n−2κ n. ≥c n/2 distinct high edges. Exceptional probability small unconditional via s then n, compare E increments on tie event using same ABG conditional product outside S (no independence needed for exception or use direct local). ABG Part V all else verbatim by §11. Strict convexity all useful laws EY. Consequently U (exponential useful) alone gives all shape results. Prepare short paper with explicit proposition, cor + maybe differentiability extension via Part I. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:43:19</summary>

````text
<current_time_reminder>It is 2026-12-13 03:43:19 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 03:43:28 UTC

I found a way to remove the separate strict-convexity assumption from the lattice estimates. It covers the extra case where the minimum weight is positive and its atom lies between \(1/2\) and the oriented percolation threshold. The key is that the argument only needs many improvable edges on a minimizing crossing. I’m checking that the replacement path obeys all the constraints in the source proof.

*Tool call — 2026-12-13 03:43:30*

````text
exec
await eval(load("ep"))("sed -n '473,722p' checks/references/geodesics.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

for the final regularity argument. The definitions, hypotheses and five theorem numbers follow
Ahlberg and Hoffman (2019, Section 2).

Proof overview. Sections 2–6 prove the differentiability statement, and the following overview
concerns the arguments of Sections 7–13. The simultaneous bigeodesic exclusion gives the following
additional conclusion. Under A1, almost surely for every vertex x,
                                inf           {T (b, x) + T (x, z) − T (b, z)} −→ +∞.
                         min(|b−x|,|z−x|)≥R

Exact avoidance of each fixed square when the forward terminal approaches a prescribed contact
proves 2.1. We then strengthen exact avoidance to divergence of the displayed excess at that
contact. If a walk through x has excess at most M , then decreasing sufficiently many high weights
near x makes that walk cheaper than the old minimum. Every new minimizer between its endpoints
then visits the changed box. For escaping endpoints, such visits give a bigeodesic. At a prescribed
support the two opposite coalescing families already exclude such a bigeodesic. The prescribed-
contact strengthening uses the same finite product change as the regularity crossing estimate. Once
all bigeodesics are excluded, the same change gives the display for arbitrary endpoints.
    Two rational staircases give an upper estimate for passage-time differences to one distant termi-
nal. Translating the estimate gives both signs for moving starts. Let P, Q be two limits of ordinary
differences. Along a ray on which P gives the passage cost, P − Q is nondecreasing. Along a
ray on which Q gives the cost, the difference is nonincreasing. For two strictly ordered contacts,
intersection of such rays orders the differences at separated starts. At the same contact, every strict
difference at two starts persists at their visits to every higher row. These two uses of monotonicity
give the limit for all starting pairs.
    For the comparison of bigeodesics, complete the upper and lower weights separately to two
independent full-plane environments. The same strict difference can be detected far enough up
the two rays that the passage times there agree with the upper environment. Its countable list of
possible exceptional forms can therefore be tested in the lower environment.
                                    GEODESICS AND THE LIMIT SHAPE                                  11


                                           2. Ordinary distances
   This section records three estimates that later sections use: the shape theorem in the form (1.2),
the bound (F) on the least cost of four short routes between the ends of a bond, and the estimate
(R) at deterministic roots. Sections 3 and 5 use (F), and Sections 3 and 4 use (R).
   The hypotheses give ν({0}) < 1/2, including when the essential infimum is positive. The shape
theorem gives a deterministic lattice-symmetric norm, constants 0 < α ≤ β, and, simultaneously
at every f
… [16645 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:43:30</summary>

````text
<current_time_reminder>It is 2026-12-13 03:43:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:43:39*

````text
exec
await eval(load("ep"))("sed -n '721,795p;4022,4054p' checks/references/geodesics.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

(N) and (L1), to exclude a corner at u.
   For 1 ≤ i ≤ q, let Ai be the event that there is a path Pi in a prescribed path family on a
finite edge set with t(Pi ) < bi (Pi ). The thresholds are deterministic. To bound the probability of
pairwise edge-disjoint witnesses, give each family its own independent copy of each edge weight,
one edge at a time. Keep requiring disjointness on the original set of edges throughout.
   Freeze all values except at the edge e now being copied. If some feasible tuple avoids e, then it
succeeds with either choice of weights at e. Otherwise every feasible tuple uses e for exactly one
family. For family i let Ii be the set of values of te permitting such a tuple with e used by Pi .
Each Ii is a lower interval, possibly empty, since reducing this one cost preserves every witness. For
the one shared Qdraw the conditional success probability is maxi ν(Ii ) by nesting. For independent
draws it is 1 − i (1 − ν(Ii )), at least that maximum.
   This comparison applies after all earlier edges have been copied, because the remaining draws
are independent of the frozen values. The path families are countable, so all tests are measurable.
After the last replacement, existence of disjoint witnesses requires that each Ai occur in its own
independent environment. We have proved
                                                                         q
                                                                         Y
(6.1)                P(pairwise edge-disjoint witnesses for all Ai ) ≤         P(Ai ).
                                                                         i=1
The argument covers repeated families, overlapping test regions and edge laws with atoms. The
same proof permits weak cost inequalities.
   We now derive a contradiction from the assumed corner. We fix a scale at which an event
attached to each index has small probability, divide every finite simple path from zero into pieces,
show that every full piece of small defect contains a witness of the event at its index, and count
such pieces with (6.1). The count is incompatible with (1.2) for long minimizers from zero.
   Step 1. We fix the scale and define, at each index, an event of probability at most 2q0 . Under the
assumed corner c > 0, let η = min(1, c/4) and use in §4 a threshold q0 so small that 98(2q0 )1/8 < 1/2.
Let
                   vi,z = (iL, ⌊τ iL⌋ + zs),     Bi,z = vi,z + {|x| ≤ 4L, |r| ≤ 4s}.
   At index (i, z) use the union of two strict path events. The first asks for a path in Bi,z with
minσ Hσ < −ηs. The second asks for E(s, L) at vi+1,z , where L = L(s) is the first rare length of
§4. Choose a width from the sequence in §5 large enough that the two probabilities in (N) sum to
at most q0 . By (L1) the union at every index then has probability at most 2q0 . Fix this scale, with
s ≥ 2 and
                                    Cf = max(|m0 − aτ |, |a|) ≤ ηs ,
                               
… [5650 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:43:39</summary>

````text
<current_time_reminder>It is 2026-12-13 03:43:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:43:58*

````text
exec
await eval(load("epfile"))("checks/flatness.md",`Extension Part I differentiability under EY<∞ plus useful. ABG Part V §2 Prop 2.3/4 with cheap paths via m>0 when extra atom p∈[1/2,oriented). Thus deterministic means + lower tail all pairs boxes, point costs o_L1(n), detours U integrable. In Part I §3 (C) uniform connector T(A,p) on *column* of O(s) sites o_L1 error via finite δ mesh + disjoint detour sums along line with WLLN (finite-range), no EY². J=l weighted tails via any U ignores O(1) strip events for disjoint support, ∑ (l+1)(1−π)^{l−1}. In §4 E(s,s³) witness near μ uses ≥cn high via T^+−T and uniform lower for T^+ all pairs in box size n by Prop2.4 and Jacquet. §4 central geodesic min and containment via positivity m or cheap length; lower via Prop2.4. §5 uses only first moment U and ten raw, §6 use o_P(t) since cheap paths all excluded a.s. Thus C1 under EY. 
`)
await eval(load("ep"))("cat checks/build/regularity.log | grep '^Output written'; sed -n '3974,3998p' checks/references/geodesics.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


Output written on checks/build/regularity.pdf (13 pages, 328294 bytes).
Proposition 2.3 (A physical path from a bounded-length minimum). Let R = |z|1 ≥ 1, and
let M = R1/4 and σ0 = 7/8. There are an integer K0 and a translation-covariant simple path
πz : 0 → z of at most K0 R edges, determined in the ℓ1 -ball of radius K0 R. Its raw cost Cz satisfies
(2.3)                   0 ≤ ECz − g(z) ≤ C,                sup (ECz − g(z)) −→ 0,
                                                        |z|1 =R
                                                       1/4
(2.4)        P{T (0, z) < g(z) − CRσ0 } ≤ Ce−cR              ,           sup R−1 E|Cz − g(z)| −→ 0.
                                                                        |z|1 =R

Proof. We minimize capped costs over words of bounded length, replace each remaining original
traversal above the cap by a short raw route or an arc of an enclosing square, and bound the sum
of the replacement costs above the cap. Finally, we compare the capped minimum with the passage
time.
    Step 1. We define the capped minimum and bound its mean. Fix an integer k ≥ 10 so large
that ε0 k > w + 1. Let F be the minimum of the costs with weights τe ∧ M over simple words from
0 to z of at most kR steps. Take the first minimizing word in a fixed order of relative steps. The
four routes for each bond of a coordinate path give a walk of at most 9R steps and expected raw
cost at most wR. After loop erasure, it competes for F . Thus EF ≤ wR, and the direct coordinate
path gives F ≤ M R.
    Step 2. We convert the chosen word into one priced entirely at raw weights. Keep a record of
the original traversals, price them initially at their capped weights, and price every new traversal
at its raw weight. While an original traversal of a bond e with τe > M remains, take the first such
traversal in the current word. Choose one endpoint u of e by a fixed translation-covariant rule. If
u is within ℓ∞ -distance 65 of either terminal, replace this traversal by a route attaining We . The
increase in the currently recorded price is at most (We − M )+ .

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:43:58</summary>

````text
<current_time_reminder>It is 2026-12-13 03:43:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:44:06*

````text
exec
let s=await eval(load("readEP"))("regularity.tex");s=s.slice(0,s.indexOf("\\title")).replaceAll("Curvature and conditional crossings","Shape regularity for useful laws")
await eval(load("epfile"))("useful.tex",s.trimEnd(),">")
store("usefn",'async t=>await eval(load("epfile"))("useful.tex",t)')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:44:06</summary>

````text
<current_time_reminder>It is 2026-12-13 03:44:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:45:01*

````text
exec
await eval(load("usefn"))(String.raw`
\newcommand{\hi}{b_{\rm hi}}
\newcommand{\lo}{b_{\rm lo}}
\newcommand{\Ymn}{Y}
\newcommand{\cP}{\mathcal P}
\title{Shape regularity for useful laws\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This note extends the shape arguments of Armstrong and Bou-Rabee~\cite{ABG} using the pattern theorem of Jacquet~\cite{J}. The additional case for strict convexity is a positive minimum weight with mass at least~$1/2$ and strictly below the oriented percolation threshold. In this range one can have long paths entirely of minimum weight. What the proof needs is a supply of weights that can be lowered on a \emph{minimizing constrained crossing}. A comparison in the middle of that crossing gives the required supply. We also give the changes for differentiability with only a first moment of the minimum of four weights. The last section states consequences for the proposed fluctuation estimates in the companion drafts.

\section{Statements}

Put finite, nonnegative, independent weights~$\tau_e$ of common law~$\nu$ on the unoriented edges of the square lattice. Let~$T$ be passage time and~$m=\inf\operatorname{supp}\nu$. Assume the law is useful, that is,
\begin{equation}\label{use}\tag{U$_0$}
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }m=0,\\
  \nu(\{m\})<\vec p_c &\text{if }m>0,
 \end{cases}
\end{equation}
where~$p_c=1/2$ and~$\vec p_c$ are the ordinary and oriented bond percolation thresholds. For four independent samples set
\begin{equation}\label{mom}\tag{M}
 Y=\min_{1\le i\le4}\tau_i,\qquad \E Y<\infty .
\end{equation}

\begin{thm}\label{shape}
Under~\eqref{use} and~\eqref{mom} the limit
\[
 \mu(v)=\lim_{k\to\infty}\frac1k\E T(0,\lfloor kv\rfloor)
 \quad(v\in\R^2)
\]
defines a norm. Its unit ball is strictly convex, and~$\mu$ is continuously differentiable away from zero.
\end{thm}

The theorem is about the deterministic limit of the means. Condition~\eqref{mom} is necessary for the mean of any nontrivial point cost to be finite, by the first edge at the origin. No almost sure uniform shape theorem is asserted here under this condition.

\paragraph{Dependence on the earlier arguments.}
Throughout, references to Part~I and Part~V are to the fixed version of~\cite{ABG} in the bibliography. For~$\nu(\{m\})<1/2$, strict convexity under~\eqref{mom} is Part~V, Theorem~11.1. Part~I proves differentiability for that atom range under~$\E Y^2<\infty$. We give the replacements for the estimates there, using the rest of the two arguments with their original parameters. In particular this is a proof by reduction to those arguments. We use no input from the fluctuation drafts in proving Theorem~\ref{shape}.

\section{Estimates for the two laws}\label{input}

Choose~$m<\lo<\hi$ with
\[
 p_L=\nu([0,\lo])>0,\qquad p_H=\nu((\hi,\infty))>0.
\]
Let~$\tau^+_e=\tau_e+\one_{\{\tau_e>\hi\}}$, with passage time~$T^+$ and norm~$\mu^+$. Both laws satisfy~\eqref{use}, \eqref{mom}. We call an edge with~$\tau_e>\hi$ marked. In the case~$m=0$ we can and do choose~$\hi$ so small that~$\nu([0,\hi])<1/2$.

Here are the changes in Part~V, Section~2. For~$m=0$ that section applies as written. For~$m>0$ the lower bound~$T(x,y)\ge m|x-y|_1$ gives positivity of the norm in the floor-mean construction. The estimate on paths of small cost per edge following Lemma~2.1 holds deterministically with~$\epsilon_0=m/2$. This is what is used in the length truncation in Proposition~2.3. We drop the assertion of Lemma~2.1 about the number of marked edges on \emph{all} long simple paths when~$m>0$. Its later use in Part~V, Section~9.1 will be replaced in Section~\ref{middle} below.

In particular the following estimates of Part~V, Section~2 apply to both laws.
\begin{enumerate}
\item For every bond~$e$ there is an integrable cost~$W_e$ of a route between its ends using at most nine edges within distance nine of~$e$. Use the cheapest of the four prescribed edge-disjoint routes there. A union bound on each route gives~$\PP(W_e>t)\le 9^4\PP(Y>t/9)$. These variables have finite range of dependence, and the same routes for the increased weights cost at most~$W_e+9$.
\item The mean~$g(z)=\E T(0,z)$ satisfies~$\mu(z)\le g(z)$ and
\begin{equation}\label{lim}
 g(z)-\mu(z)=o(|z|),\qquad \E|T(0,z)-\mu(z)|=o(|z|)
\end{equation}
uniformly at large distances. The first estimate follows by the floor-mean construction with~$g(z)\le |z|_1\E W_e$. For the second, use the lower tail of Proposition~2.3 and the first estimate, or the bounds for its comparison path.
\item For some fixed~$K_0$, every nonzero displacement~$z$ admits a path of at most~$K_0|z|_1$ edges with expected cost at most~$g(z)+C$, by Proposition~2.3. In particular its entire trace is deterministically in the ball of this radius about its start.
\item In a deterministic translate of a box of side~$C_0 n$, with probability tending to one all vertex pairs satisfy
\begin{equation}\label{local}
 T(x,y)\ge \mu(y-x)-n^{9/10}
\end{equation}
by Proposition~2.4. The estimate holds for every fixed~$C_0$.
\end{enumerate}
We use~$|\cdot|$ for the Euclidean norm unless specified otherwise.

\begin{lemma}\label{gap}
There is~$\alpha>0$ such that
\begin{align}
 \PP(T^+(x,y)-T(x,y)<\alpha |x-y|_1)&\le C e^{-c|x-y|_1},\label{pathgap}\\
 \mu^+(v)-\mu(v)&\ge \alpha |v|_1.\label{normgap}
\end{align}
\end{lemma}

\begin{proof}
Apply~\cite[Theorem~1.5]{J} to the \emph{increased} law and the one-edge pattern on~$\{0,e_1\}$ with increased weight greater than~$\hi+1$. The endpoints have the two distinct exterior normals~$-e_1,e_1$, the event has positive probability and its edge is finite. Thus the pattern is valid also for bounded support. All vertices are connected by finite paths. The theorem gives at least~$\alpha |x-y|_1$ occurrences on every geodesic in the increased weights, outside the indicated exception. These occurrences are on distinct 
… [2364 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:45:01</summary>

````text
<current_time_reminder>It is 2026-12-13 03:45:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:45:58*

````text
exec
await eval(load("usefn"))(String.raw`
\begin{proof}
Set~$a=5/32$, $b=7/32$. Choose deterministic lattice vertices~$A,B_*$ nearest the two points~$(\xi_1,y)=(a,y_*),(b,y_*)$ in the scaled plane. In microscopic units~$|A-B_*|_1\ge c_1 n$ for large~$n$. By~\eqref{pathgap}, for a fixed~$\kappa>0$ small enough, except with probability~$o(1)$,
\begin{equation}\label{spare}
 T^+(A,B_*)\ge T(A,B_*)+10\kappa n .
\end{equation}

On a given crossing let~$x$ be the first vertex with~$\xi_1\ge a$ and~$z$ the last vertex with~$\xi_1\le b$. They occur in this order for large~$n$, and their first coordinates~$\xi_1$ differ from the respective cut values by~$O(1/n)$. Every point of the old piece between them has
\[
 a-s/(20d)-O(1/n)\le\xi_1\le b+s/(20d)+O(1/n)
\]
by the drawdown bound at both ends. This puts all its edges in~$S$ for large~$n$.

\paragraph{Connections at the two cuts.}
We claim that outside probability~$C s+o(1)$ every possible~$x$ can be joined to~$A$ within the crossing band and within~$C_2/n$ of~$\xi_1=a$ at cost at most~$\kappa n$ even for the increased weights. The analogous statement holds at the other cut. For clarity we give details, since the raw weights need not be integrable.

Use microscopic units for this construction, so each cut has bounded longitudinal thickness and transverse length~$O(sn+1)$. The number of lattice sites under consideration is~$O(sn+1)$ by covering them with unit squares. Construct a deterministic network of~$O(sn+1)$ bonds by following the cut at bounded distance and connecting the sites to it. More explicitly, on the line~$\xi_1=a$ take points spaced by one microscopic transverse unit from the center toward both edges of the band. Stop a large fixed number~$L$ of units short of the edges. Round to lattice sites and join successive sites by coordinate paths, including the center~$A$. Consecutive sites have bounded lattice distance since the basis and its inverse are uniformly bounded. Every site under consideration with transverse distance at least~$L$ from both band boundaries is a bounded distance from a rounded point. Join it by a coordinate path. All these distance bounds are independent of~$L$. Thus for~$L$ large enough the four short routes of Section~\ref{input} for every bond used here are also inside the band and stay within a fixed microscopic distance of the cut.

Only a bounded number of possible sites remain at the two ends of the cut. For each of them take coordinate steps strictly toward the interior in the~$y$ coordinate, until the distance from the boundary is at least~$2L$. One of the signed coordinate steps has inward component bounded below by a uniform positive number. These paths have bounded length. Join their ends to the nearest transverse level on the cut. For this last connection follow the straight segment within bounded distance, by successively rounding at each integer coordinate crossing. The ends have bounded longitudinal separation depending on~$L$, and this last path stays inside the band. This construction works up to the actual rounded band boundaries.

Use the increased costs of the four-route choices on the first network. The sum over its bonds has expectation at most~$C(sn+1)$ by Section~\ref{input}. The remaining bounded number of bonds can be traversed at their raw increased weights. Their sum divided by~$n$ tends to zero in probability, since each weight is finite. Markov's inequality for the first sum proves the claim at both cuts. All the indicated connections stay in~$S$ for large~$n$.

\paragraph{A feasible middle path.}
Divide the segment~$A B_*$ into a fixed number~$M_s$ of equal parts and round the intermediate points. Between successive points use the original comparison paths of Part~V, Proposition~2.3 recalled in Section~\ref{input}. Take~$M_s$ large enough that their deterministic length bounds put each such path within~$s/1000$ in both scaled coordinates~$(u,y)$ of the initial point of its part. This can be done before taking~$n$ large. Their concatenation is in the band, with drawdown at most~$s/200$ for large~$n$, since the initial abscissae increase. It stays between the two cut abscissae up to~$s/500$ in~$u$. If its raw cost is~$J$, then
\[
 0\le \E[J-T(A,B_*)]\le o(n).
\]
Indeed the sum of the norms of the successive displacements is~$\mu(B_*-A)+O(M_s)$, and~\eqref{lim} with the comparison path mean bound gives the claim for this fixed number of pieces. Hence~$J\le T(A,B_*)+\kappa n$ except with probability~$o(1)$.

Use the two cut connections and this concatenation to replace the old piece from~$x$ to~$z$. The drawdown condition holds for the entire crossing. All earlier abscissae are at most~$da+O(1/n)$ and all later ones at least~$db-O(1/n)$. Within the replacement the successive cut and segment neighborhoods have increasing centers with the indicated margins. Thus any new drawdown is less than~$s/20$. Loop erasure, if needed, preserves the constraints and both endpoint labels. The linear part of the price is unchanged.

By minimality, on the intersection of the events above the old piece has raw cost at most~$T(A,B_*)+3\kappa n$. Its increased cost is at least
\[
 T^+(A,B_*)-2\kappa n\ge T(A,B_*)+8\kappa n
\]
by the same cut connections and~\eqref{spare}. The difference counts distinct marked edges because the old crossing is simple. These estimates hold simultaneously for all the possible endpoint data and minimizing words. The uniformity of the constants and the claim for the other orientation follow from the bounds on the coordinate changes. This proves the proposition.
\end{proof}

\subsection{The comparison of the two prices}

To check exactly how the exceptional event enters, use the complete prices~$L_-,L_+$ of Part~V, Section~9.1 at a fixed phase. The choice of~$S$ in~\eqref{band} leaves the endpoint data, the two wall prices, their gauges and~$L_+$ unchanged on resampling its bonds. Put~$a_*=16$, $\Delta=\hi-\lo$ and
\[
 f=\min\{2a_*+\Delta,(L_++a_*-L_-)_+\}.
\]
For~$i\in S$ let~
… [2370 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:45:58</summary>

````text
<current_time_reminder>It is 2026-12-13 03:45:58 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 03:46:02 UTC

The replacement fits the crossing band and preserves the bound on backward motion. I also found a way to handle unbounded weights in this step. For strict convexity and differentiability, the argument appears to need only a finite mean for the minimum of four independent weights. The fluctuation estimates still use an exponential moment.

*Tool call — 2026-12-13 03:46:46*

````text
exec
await eval(load("usefn"))(String.raw`
\section{Excluding a corner}\label{corner}

We now specify the changes to Part~I, Sections~2--6. For a supporting form~$F$ write~$H_F(P)$ for the cost of a path minus~$F$ applied to its displacement. Fix~$u=(1,t)$ with~$|t|\le1$ and let~$r(z)=z_2-t z_1$. As in Part~I let~$f_-,f_+$ be the two extreme supports at~$u$, with transverse coefficients~$a_-,a_+$, respectively. Their average is denoted by~$f$.

\subsection{The column estimate with first moments}

We need the bound (C) of Part~I, Section~3. For each fixed~$R,\epsilon>0$ and~$F=f_\pm$, uniformly in deterministic columns~$i,j$, the probability of a path in~$\{|r|\le Rs\}$ from~$i$ to~$j$ with~$H_F<-\epsilon s$ tends to zero as~$s\to\infty$.

First observe that if~$A$ is a deterministic root and~$I$ a deterministic vertical segment of lattice vertices contained in the ball of radius~$C s$ about~$A$, then
\begin{equation}\label{column}
 \frac1s\E\max_{x\in I}|T(A,x)-\mu(x-A)|\longrightarrow0
\end{equation}
uniformly for fixed~$C$. Take a mesh of spacing at most~$\delta s$ with~$O_C(1/\delta)$ subintervals. On the mesh use~\eqref{lim}, which suffices also for bounded displacements after division by~$s$. Between consecutive mesh points use the triangle inequality and the sum of~$W_e$ on the vertical bonds. For a deterministic segment of length~$l$, this sum differs from~$l\E W_e$ by~$o(l)$ in~$L^1$ as~$l\to\infty$, uniformly in its translate. This follows by truncation and the variance bound for bounded variables with finite range of dependence, then integrability. Thus the maximum of the sums for the fixed number of subintervals is at most~$\delta s\E W_e+o(s)$ in expectation. The change in the norm term is bounded by~$C_1\delta s$. Let~$\delta$ decrease to zero.

Now suppose the probability in (C) stays above~$\pi>0$ on a sequence. Search successive vertical translates of the strip, spaced by~$\lceil(2R+4)s\rceil$. Use a witnessing path in the first successful translate, numbered~$J$ starting with zero, and let~$p,q$ be its ends. The tests use disjoint sets of edges and~$\PP(J\ge l)\le(1-\pi)^l$. Use the deterministic sites~$A,B'$ of Step~2 of Part~I, Section~3. In coordinates~$(z_1,r(z))$ they are~$(i-Ds,-\sigma M s)$ and~$(j+Ds,\sigma M s)$ up to bounded rounding, where~$\sigma$ is the sign of the support label. The one-sided derivative argument there, using the geometric tail of~$J$, makes each expected norm excess over~$F$ for the two attachments at most~$\epsilon s/4$, by choosing~$M$ and then~$D$ large.

For fixed~$l$ use~\eqref{column} for every possible endpoint on~$\{J=l\}$. To sum the tail, dominate~$T(A,p)$ there by the sum of~$W_e$ first along a fixed coordinate path to~$(i,\lfloor ti\rfloor)$ and then along the column in both directions out to distance~$C_R(l+1)s$. There are at most~$C_{M,D,R}(l+1)s$ such terms. For each of them we have
\[
 \E[W_e\one_{\{J=l\}}]\le \E W_e\, (1-\pi)^{(l-1)_+}.
\]
Indeed the bounded neighborhood used by~$W_e$ can meet at most one of the first~$l$ tested strips for large~$s$. Ignore its test, if present, and retain the other failures. This proves summability after division by~$s$. The norm term has a deterministic bound of the same order on~$\{J=l\}$. The other attachment is treated from~$B'$ in the same way. We obtain
\[
 \E|T(A,p)-\mu(p-A)|+\E|T(q,B')-\mu(B'-q)|=o(s).
\]
The two attachments and the witness now contradict~$\E T(A,B')\ge\mu(B'-A)\ge F(B'-A)$ as in Part~I, Section~3. This proves (C).

\subsection{The first rare length}

Suppose there is a corner, so~$c_*=(a_+-a_-)/2>0$. Then
\[
 \mu\ge f+c_*|r| .
\]
Use the constants and event~$E(s,n)$ from Part~I, Section~4. This event requires a crossing between columns zero and~$n$ within~$0\le z_1\le n$, $|r|\le8s$, costing less than~$n\mu(u)+K s$ for~$K=100(1+|a_-|+|a_+|)$.

At~$n=s^3$ use~\eqref{local} for~$T^+$ and~\eqref{normgap}. Except with probability tending to zero the increased cost of every such crossing is at least
\[
 n\mu(u)-C s+\alpha n-n^{9/10}.
\]
In fact its endpoint displacement is~$nu+O(s)$ with first coordinate~$n$. A simple witness for~$E(s,n)$ must therefore have at least~$\alpha n/2$ distinct marked edges for large~$s$.

On the~$O(ns)$ internal bonds replace each marked weight independently with probability~$\theta=C_*s/n$ by a fresh draw conditioned to be at most~$\lo$. Conditional on a chosen simple witness with the indicated count, at least~$\alpha C_*s/4$ of its bonds are decreased with probability tending to one by the binomial bound. Take~$C_*$ sufficiently large for the resulting witness to have~$H_{f_+}<-s$. The density of one output coordinate relative to the original law is
\[
 1+\theta\left((p_H/p_L)\one_{\{\tau_e\le\lo\}}-\one_{\{\tau_e>\hi\}}\right).
\]
Its product over the bonds has bounded second moment, since~$\theta^2 ns=O(1)$. By (C) and Cauchy--Schwarz, the probability of such a negative defect in the output tends to zero. This proves~$\PP(E(s,s^3))\to0$.

For each fixed~$D<\infty$, uniformly over~$1\le n\le Ds$, the free cost from zero to~$z=(n,\lfloor tn\rfloor)$ equals~$n\mu(u)+o_{\PP}(s)$ by~\eqref{lim}. With probability tending to one a simple geodesic remains in a box of radius~$C_Ds$ for~$C_D$ sufficiently large. This follows from the cheap-long-path bound after Part~V, Lemma~2.1, or from~$m>0$. Existence of geodesics follows from that same bound and finiteness of the weights. For every vertex~$w$ of the geodesic, the two lower bounds from~\eqref{local} then give
\[
 \mu(w)+\mu(z-w)\le \mu(z)+o_{\PP}(s)
\]
simultaneously. Subtract~$f(z)$ and use the corner inequality to get~$|r(w)|=o_{\PP}(s)$ uniformly. Trim from the last visit to zero before first hitting column~$n$, to that first hit, where the visits to zero here refer to the column. This proves~$\inf_{1\le n\le Ds}\PP(E(s,n))\to1$.

Thus for each fixed~$0<q_0<1$ and all sufficiently large widths the first length~$L(s)$ with~$\PP(E(s,L(s)))\le q_0$ exists, satisfies~$L(s)\le s^3$ and has~$L(s)
… [1270 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:46:47</summary>

````text
<current_time_reminder>It is 2026-12-13 03:46:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:47:16*

````text
exec
await eval(load("usefn"))(String.raw`
\section{Consequences for lattice fluctuations}\label{fluc}

We state explicitly how the assumption on the shape drops out of the companion estimates. The following corollary depends on the proposed proofs in those drafts. For this section assume
\begin{equation}\label{exp}\tag{E}
 \E e^{b\tau_e}<\infty\qquad\text{for some }b>0 .
\end{equation}
Set~$G(t)=\mu(1,t)$, $d_t(u)=(G(t+u)+G(t-u))/2-G(t)$ and define~$R(n,t)>0$ by
\[
 n d_t(R(n,t)^2/n)=R(n,t).
\]
There is a unique positive solution since~$d_t$ is positive on the positive half-line by Theorem~\ref{shape}, convex and zero at zero. In fact~$d_t(u)/\sqrt u$ increases strictly from zero to infinity. Write~$T_{n,t}=T(0,(n,[nt]))$ with nearest integer rounding.

\begin{cor}\label{result}
Assume~\eqref{use} and~\eqref{exp}. Uniformly for~$|t|\le1$ and all sufficiently large integers~$n$,
\begin{align}
 c_1 R(n,t)\le \sd T_{n,t}&\le C R(n,t),\label{sd}\\
 \PP\big(|T_{n,t}-nG(t)|>C x^2 R(n,t)\big)&\le e^{-x}\qquad(x\ge1).\label{tail}
\end{align}
For some~$\epsilon>0$ depending on the law,
\[
 c_2 n^{1/4+\epsilon}\le R(n,t)\le C n^{1/2-\epsilon},
 \qquad \mu|_{\mathbb S^1}\in C^{1,1/2+\epsilon}.
\]
The measure~$\diff G'$ is doubling on~$[-3/2,3/2]$. At a fixed slope~$t$ in the indicated range, the upper bound~$\sd T_{n,t}\le C_t n^{1/3}$ holds if and only if~$d_t(u)\ge c_t u^2$ for all sufficiently small~$u>0$. This upper bound holds for almost every supporting normal. In particular it holds on a dense set of rays.
\end{cor}

\begin{proof}
Theorem~\ref{shape} gives the strict convexity hypothesis in~\cite{sc,pow,int,reg}. Use~\cite[Theorem~A]{int} for~\eqref{sd}--\eqref{tail} and~\cite[Theorem~A]{reg} for the inequalities with~$\epsilon$ and for doubling. The equivalence follows from~\eqref{sd} by the scale equation, as in~\cite[Corollary~1.1]{int}. In the reverse substitution one uses~$n=u/d_t(u)^2$ and~$R(n,t)=u/d_t(u)$, extending the bounds to real lengths by monotonicity.

For the last assertion~$G'$ is continuous and strictly increasing. Its inverse, on a slightly enlarged chart, has finite derivative at almost every~$p$. At such~$p=G'(t)$, for some finite~$A>0$,
\[
 |(G')^{-1}(p+h)-t|\le A |h|
\]
for all sufficiently small~$|h|$. Thus~$|G'(t+v)-G'(t)|\ge |v|/A$ for small~$|v|$. Integration proves the required quadratic lower bound. The supporting vector has coordinates~$(G(t)-pt,p)$. Its first coordinate as a function of~$p$ is locally Lipschitz, by minimizing~$G(s)-ps$ over a bounded enlarged chart. The vector has norm bounded below, so passage from~$p$ to the normal direction preserves the null exceptional set. Lattice symmetries cover the circle, and the continuous strictly monotone correspondence on each chart gives density of the good rays.
\end{proof}

The remaining all-direction~$1/3$ question in this reduction is precisely a quadratic lower bound for the second differences. Strict convexity by itself is a qualitative property and does not give that estimate for a general norm.

\begin{thebibliography}{99}
\raggedright
\bibitem{ABG} S.~Armstrong and A.~Bou-Rabee, \emph{Geodesics and the limit shape in planar first-passage percolation}, \href{https://github.com/nitromannitol/FPP-Geodesics/blob/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd/papers/simplified/Combined/paper.pdf}{version at \texttt{9e730be}}, especially Parts~I and~V.
\bibitem{J} A.~Jacquet, \emph{Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times}, \href{https://arxiv.org/abs/2310.04091}{arXiv:2310.04091}.
\bibitem{sc} \emph{A shape-dependent fluctuation bound for planar lattice first-passage percolation}, companion research draft.
\bibitem{pow} \emph{A power bound on the flatness of the shape in planar first-passage percolation}, companion research draft.
\bibitem{int} \emph{The fluctuation scale from a single second difference in planar first-passage percolation}, companion research draft.
\bibitem{reg} \emph{Curvature and conditional crossings in planar first-passage percolation}, companion research draft.
\end{thebibliography}
\end{document}`)
await eval(load("compileEP"))("useful")
await eval(load("ep"))("grep '^\\\\newlabel{power}' checks/build/intrinsic.aux; grep -n -e 'upper ratio' intrinsic.tex | head -3")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.1 seconds
Output:


Pages:           9
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

\newlabel{power}{{1.1}{2}{}{prop.13}{}}
165:Rounding is included using~\eqref{shift} and Lipschitz continuity of~$g$. Also~$R$ is nondecreasing in length, has the upper ratio in~\eqref{growth}, and~$B(s,t)\ge c_1 s^\rho$. By~\cite[Theorem~B]{sc} and~\cite[Theorem~A]{pow}, for~$|t|\le1$,
627:The two ratio estimates follow from~\eqref{compare}, \eqref{envelope} and the upper ratio for~$R$. From~\cite[Theorem~B]{sc}, at our choice~$\rho=1/10$ one has~$R(n,t)B(n,t)^3\ge c_1 n$. This is the covariance bound obtained by counting improvable edges in the middle of a geodesic in its transverse tube. Therefore~\eqref{compare} gives~$R(n,t)\ge c_2 n^{1/4}$, and the same holds for real lengths by monotonicity and the rough bounds at bounded lengths.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:47:17</summary>

````text
<current_time_reminder>It is 2026-12-13 03:47:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:47:25*

````text
exec
await eval(load("ep"))("pdftoppm -scale-to 740 -f 1 -l 1 -singlefile -png useful.pdf checks/build/usef1; pdftoppm -scale-to 740 -f 4 -l 4 -singlefile -png useful.pdf checks/build/usef4; pdftoppm -scale-to 740 -f 9 -l 9 -singlefile -png useful.pdf checks/build/usef9")
for(const p of [1,4,9]) image(await tools.view_image({path:"/home/scott/FPP-exponents/endpoint/checks/build/usef"+p+".png"}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:




````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:47:25</summary>

````text
<current_time_reminder>It is 2026-12-13 03:47:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:47:28*

````text
exec
await eval(load("epfreeze"))("useful",1)
await eval(load("otsarchive"))("useful-v1","useful.tex useful.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

useful-v1.tex 12f33edd9fcfdf256770718bb25edbe806c42085b8aefca2556b2d7c69887dca
inventory 30810 360
missing [] multiple []
cites Counter({'ABG': 2, 'J': 2, 'int': 2, 'sc,pow,int,reg': 1, 'reg': 1})
markers ['draft', 'Proposed', 'proposed', 'gap', 'proposed', 'draft', 'draft', 'draft', 'draft']
96-109 \section{Statements} 

{"chunk_id":"b68d5c","wall_time_seconds":1.001372951,"session_id":50328,"original_token_count":37,"output":"timestamps/20261213T034728Z-useful-v1\nuseful.pdf: OK\nuseful.tex: OK\nc5273f175329ea728ade32daa58e93d52d807179b98075570c0dcbe94993e8b9  SHA256SUMS\n"}
{"chunk_id":"31b606","wall_time_seconds":0.162235608,"exit_code":0,"original_token_count":186,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n    append 0356467853021c3f\n    verify PendingAttestation('https://btc.calendar.catallaxy.com')\n -> append c3f3aae7e2a64907\n    sha256\n    append a7015d9dbd17ae749348937c449f05ff\n    sha256\n    prepend 1e68a5430cf08be990ee57a9f1f98be7261ded7492e4df7938923c32840113ad\n    sha256\n    append 4cc874a04370bf90a93a87a1e167a2329c8d9285c1292284764d5a6a50d76b69\n    sha256\n    prepend 6b1e1551\n    append 3b20d1da0e421bb9\n    verify PendingAttestation('https://bob.btc.calendar.opentimestamps.org')\n\n"}
{
 "checked_at_utc": "2026-12-13T03:47:30+00:00",
 "manifest_sha256": "c5273f175329ea728ade32daa58e93d52d807179b98075570c0dcbe94993e8b9",
 "file_count": 3,
 "bitcoin_proof_count": 0,
 "pending_attestations": {
  "https://alice.btc.calendar.opentimestamps.org": 3,
  "https://finney.calendar.eternitywall.com": 3,
  "https://btc.calendar.catallaxy.com": 3,
  "https://bob.btc.calendar.opentimestamps.org": 3
 },
 "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:47:30</summary>

````text
<current_time_reminder>It is 2026-12-13 03:47:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:47:45*

````text
exec
store("otsuse","timestamps/20261213T034728Z-useful-v1")
await eval(load("epfile"))("checks/stamps.md",`Power 03:40:52 complete local verification Bob block 979910 2026-12-13T02:37:45Z 000000000000000000012ed933d918e050f2c4af4636f45f72d6555c581bc406. ZIP and link sent. Intrinsic still pending at that time. New useful-v1 submitted 03:47:28 load("otsuse")=timestamps/20261213T034728Z-useful-v1 pending all 4. Check load("otsintrinsic"), load("otsreg"), load("otsuse") around 04:04.`)
await eval(load("epfile"))("checks/useful-check.md",`03:47 v1 proposed, own checks. No flaw identified first pass. PDFs pages 1,4,9 inspected clean; references all. Stamp load("otsuse").
- Dependencies only for qualitative shape ABG Parts V & I (checks/references/geodesics.txt fixed revision), Jacquet arXiv 2310.04091 Theorem 1.5 one-edge pattern valid Def 1.2 even bounded with distinct normals. Use Increased law geodesic high -> gap relative to T. ABG V stronger atom used to give positivity of norm (m>0 direct), cheap path bound after Lemma 2.1 (direct), Prop2.3/4 valid EY<∞. Marked-edge use pp108-9 isolated to minimizing constrained crossing of (8.2). Crossing prices fixed labels, replacement middle inside S threshold cuts a=5/32,b=7/32 first,last, original portion inside S by drawdown, any x,z simultaneously connectors via short deterministic network O(sn) bonds W_e plus O(1) boundary raw (even if heavy, tail o(1)), total ≤κ n except Cs+o. Central chord via Prop2.3 fixed number M_s pieces confined by length. Uniform κ from Jacquet. Marked density probability unconditional sufficient via resampling-product inequality (condition on exterior only for L+, gauges fixed). s dependent n thresholds uniform κ before directions. Part V §11 EY checks. 
- Part I estimate C uses L1 column control via fixed δ mesh and L1 law of large numbers for W_e, detour costs with failed translated strips via ignoring one intersection. First rare empirical crossings high via T^+ lower, Prop2.4. Final defect contradiction in probability valid. All U+E implications now unconditional via reduction to shape proof. No agent, no external communications.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:47:45</summary>

````text
<current_time_reminder>It is 2026-12-13 03:47:45 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 03:47:56 UTC

The [shape note](/home/scott/FPP-exponents/endpoint/useful.pdf) is ready for checking. It extends the [Armstrong–Bou-Rabee argument](https://github.com/nitromannitol/FPP-Geodesics/blob/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd/papers/simplified/Combined/paper.pdf) using [Jacquet’s pattern theorem](https://arxiv.org/abs/2310.04091). If the proofs hold, the shape-dependent fluctuation estimate now needs only assumptions on the weight law. The uniform \(n^{1/3}\) upper bound still requires a quadratic lower bound on second differences. I’ve submitted this draft for timestamping too.

*Tool call — 2026-12-13 03:48:02*

````text
exec
await eval(load("epfile"))("checks/benz.md",`03:48 approach Brownian spatial law. Background end of checks/flatness.md. Available intrinsic, regularity, useful drafts. Goal all useful iid exp moment optimal matching via doubling -> Brownian stationary profile with rate, Cameron-Martin formula. No outside agent.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:48:02</summary>

````text
<current_time_reminder>It is 2026-12-13 03:48:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:48:18</summary>

**Exploring independent-strip covariance**

</details>

*Tool call — 2026-12-13 03:48:19*

````text
exec
await eval(load("epfile"))("checks/benz.md",`CLT blocking issue: approximating increment at scale r by truncating time at W_s≫r, influence extends many neighboring blocks. Simple mixing by tilts only gives polynomial dependencies. Need use conditional shift symmetry.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:48:20</summary>

````text
<current_time_reminder>It is 2026-12-13 03:48:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:48:28*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Alternative test adding independent Brownian input F+λB. Gaussian integration by parts gives exact identities. At semigroup mixing, unknown F small relative perturbation when λ large. Look for induction using smooth input to deduce kinetic f derivatives.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:48:28</summary>

````text
<current_time_reminder>It is 2026-12-13 03:48:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:48:38*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Promising mixed parameter method. F^q,G^r independent families forward/backward. Their differences increase with means δ. For functional min/max smoothed via integration over positions (mollifier), mixed derivatives have Cδ² bound at fixed spatial scale by independence. Need express h(p) curvature via mixed derivative of KPZ semigroup cross-time correlation.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:48:38</summary>

````text
<current_time_reminder>It is 2026-12-13 03:48:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:48:52*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Want J(q,p)=(h(q)−h(p))/(q−p) Lipschitz. S=F^q+G^p arbitrary stationary time cocycle. Current constant from threshold transport, normalize by signed density q−p. Need represent J locally via F^q,G^p without dividing. Look for Ward identity using convolution identity min_x F+G, translation derivatives, spatial increments.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:48:52</summary>

````text
<current_time_reminder>It is 2026-12-13 03:48:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:49:02*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Derivative determinant ∆t=E det(d∂_q F^q,d∂_p G^p) signed. Opposite competition interfaces in independent halves. Q=p cancellation by symmetry. Could convert signed crossing to nonnegative event requiring discrepancy of third geodesic of density δ independent by spacetime split.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:49:02</summary>

````text
<current_time_reminder>It is 2026-12-13 03:49:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:49:14*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Flexible: stationary gradient determinant depends only means irrespective joint coupling. Can choose joint laws of multiple tilted fields (time-reversed or spatial-translated) to make determinant pointwise signed. For p=q same backward coupling non-crossing; want decay for small parameter gap via independent slabs. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:49:14</summary>

````text
<current_time_reminder>It is 2026-12-13 03:49:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:49:25*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Generalized coupling via random displacement h(time,space) stationary or equivariant preserving cohomology. Want pointwise determinant bound product of independent discrepancies A,B,C. Try moving cut at intersection of independent characteristic levels.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:49:25</summary>

````text
<current_time_reminder>It is 2026-12-13 03:49:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:49:34*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Independent forward/backward profiles F^p,G^r. Running min S=F+G gives reflected F_new=inf_{j≤x} S(j)−G(x)≤F(x), same slope p. Acts as queueing for arbitrary kernels if derivative in time duality. Try comparing F with F_new via shape uniqueness.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:49:34</summary>

````text
<current_time_reminder>It is 2026-12-13 03:49:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:49:47*

````text
exec
await eval(load("epfile"))("checks/benz.md",`FACT H(y)=min_{j≤y}S(j)−G(y) (S negative drift) is subsolution for same cost D! H_{i+1}(y)≤H_i(x)+D(x,y). For j≤x minimizing A_i, k G optimizer, if k≤y clear, if k>y Monge compares excess of going to y instead. Thus F-H≥0 nondecreasing along F characteristic, H=F on records propagates backward. Similar transform complementary side.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:49:47</summary>

````text
<current_time_reminder>It is 2026-12-13 03:49:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:49:56*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Subsolution approach: construct gradient with horizontal gain δ via dynamic correction without using G true slopes, e.g. running minima of calibrated F against translated/regenerated copy. Need h(p±δ)≥h(p)∓t_pδ−Cδ².`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:49:56</summary>

````text
<current_time_reminder>It is 2026-12-13 03:49:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:50:13*

````text
exec
await eval(load("epfile"))("checks/benz.md",`KEY new: U=F^p+G^p centered, both calibrated opposite. H^δ_i(y)=min_{z≤y}(S_i(z)−δ z)−G_i(y) slope p−δ, horizontal h(p). Fails subsolution by δ times local step displacement when record location changes. Records density O(δ). Need compensate by stationary cost Cδ² per step or control along geodesic. Symmetric H^+,H^− with common record velocities cancel. Explore.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:50:13</summary>

````text
<current_time_reminder>It is 2026-12-13 03:50:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:50:25*

````text
exec
await eval(load("epfile"))("checks/benz.md",`A_i(y)=min_{z≤y}(S_i(z)−δ z) predicts H defects δ from motion of active record z (possibly far) at every y, not only local. Along optimal path p±δ, sum motion of these records over blocks; need speed close to t_p. Can add deterministic corrective term at record positions or use dual sum over two path geodesics with opposite drift.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:50:25</summary>

````text
<current_time_reminder>It is 2026-12-13 03:50:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:50:46*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Subsolution via slope clipped along increasing S edges. H=−G+f(S) always subsolution if f nondecreasing 1-Lip. Need f branch-dependent to accumulate positive drift. Spatial phase across Reeb graph of S; count directed crossings only for large excursions height R=1/δ. Cost at branch interactions. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:50:46</summary>

````text
<current_time_reminder>It is 2026-12-13 03:50:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:50:54*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Goal persistence of high spatial excursions of S_i=F+G over ≥R³ time. Extrema height R, spacing W=R². Min of S over a time-slice region invariant while isolated, relevant value constant exactly until spatial competitors. Need speed control on *area* under S via temporal ergodicity.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:50:54</summary>

````text
<current_time_reminder>It is 2026-12-13 03:50:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:51:05*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Observe desired n≥w^{3/2} equivalent bound Var spatial average F over time \u2264n/√w for n=n_w. Consider stochastic conservation update. Martingale variance 1/w, correlations from long waves. Boltzmann-Gibbs principle via projection and Dirichlet form or translation derivative.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:51:05</summary>

````text
<current_time_reminder>It is 2026-12-13 03:51:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:51:17*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Try F+G, time-reversal symmetric, paths of same threshold transport. Martingale forward/backward replacement producing telescoping H^-1 estimate for spatially averaged nonlinear current. Need O(1/w) variance/time from high scales plus O(t²/w²) quadratic drift. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:51:17</summary>

````text
<current_time_reminder>It is 2026-12-13 03:51:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:51:27*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Goal now: stationary tilt CLT via Dijkstra gap derivative localization. Work DIRECTLY in continuum limit or quantitative prelimit, pure analytic identities supported on branch events. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:51:27</summary>

````text
<current_time_reminder>It is 2026-12-13 03:51:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:51:37*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Components to establish: (i) continuum directed kernels with full independent time slabs, local randomness and uniform Kim modulus, BKR. (ii) geodesic uniqueness and coalescence for deterministic starts, no bubbles, tie ordering. (iii) response derivative localized on merge structure via conditional translators at independent cuts. (iv) regeneration via forcing all incoming/outgoing in monotone corridors with uniform probability good-scale conditional, obtaining universal merge mark. (v) CLT ⇒ shape analyticity per tangent. (vi) rate via quantitative finite-scale version to get absolute bounds.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:51:37</summary>

````text
<current_time_reminder>It is 2026-12-13 03:51:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:51:49*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Competition interface in tilted two-source flow is forward adapted for fixed lag. Lag-integrated contact bias at merge is intersection of future optimizer and independent interface. Look for measure decomposition by 3 arms at annulus with absolute continuity via local meeting probability density.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:51:49</summary>

````text
<current_time_reminder>It is 2026-12-13 03:51:49 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:52:07</summary>

**Setting up branch decoupling**

</details>

*Tool call — 2026-12-13 03:52:10*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Goal Palm germ triviality: a(ω,b) local coefficient stable under annular forcing, absolute continuity to selected branch law. For random b, exceptional event may encode hidden 3-arm type. Need show type tail mix via resampling or comparing two independent fields at macro mass.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:52:10</summary>

````text
<current_time_reminder>It is 2026-12-13 03:52:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:52:24*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Spatial scaling cells: number R/W(r)× n/r. At each branch there exists nested time slabs centered ~t. Need show a priori probability of existence of *three-arm branch* in given cell supplied by interior only (from typical separated starts to coalescence). Then gluing over exterior uses common portals at high-prob scales. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:52:24</summary>

````text
<current_time_reminder>It is 2026-12-13 03:52:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:52:36*

````text
exec
await eval(load("epfile"))("checks/benz.md",`KEY NEW: view derivative D_h as bounded measurable weight on competing incoming profiles to *single common endpoint/mask*. Conditional localization where two incoming corridors disjoint prior to cut and late common. Express as convex combination of D_{h/k} for local effective boundary data (subpath cost profiles). Stop transfer at first good dyadic cut just before merge. Uniform chances for incoming/outgoing profiles RESET via forced common portal (positive probability) ⇒ oscillation contraction of [a,b] across scales, no rare Palm needed. Need exact convex combination with error ≤bad event and positive lower uniform common component.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:52:36</summary>

````text
<current_time_reminder>It is 2026-12-13 03:52:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:52:52*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Use short independent prefix compression: if incoming disjoint for short cut, shift entire lower tube. Derivative wrt gap then localized to later start profiles. Probability of poor compression can tend to zero uniformly as cut shrinks. Need split derivative exactly for rare exceptional early meet to avoid additive error overwhelming Doeblin coefficient. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:52:52</summary>

````text
<current_time_reminder>It is 2026-12-13 03:52:52 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:53:04</summary>

**Choosing maximum principle**

</details>

*Tool call — 2026-12-13 03:53:08*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Extremal *unconditional* D=1/2 ∂gap E(F1−F2)^2 bounded C by J. All ordered deterministic interval groups, same terminal with λ pin. Prefix tube translation gives D≈E D(ξ') where new profiles random lower/upper disjoint intervals, same normalized duration shortened. Arbitrarily small error for small cut. Use maximum principle + rare forcing events whose cost smaller than error. Need handle extremality over arbitrary gaps and external configurations relative multiplicity.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:53:08</summary>

````text
<current_time_reminder>It is 2026-12-13 03:53:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:53:15*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Goal deterministic κ as unique harmonic extension. Profiles evolve independently until coalescence. D bounded harmonic for this evolution on abstract cone. Boundary coincident yields universal local coefficient by Harnack. Need exact positivity/localization via test events. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:53:15</summary>

````text
<current_time_reminder>It is 2026-12-13 03:53:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:53:24*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Alternative: relation v(r)=Var spatial stationary. Shift oriented covariance for finite gap translations computes derivative via local seam. Need prove independent of r. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:53:24</summary>

````text
<current_time_reminder>It is 2026-12-13 03:53:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:53:35*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Triple event G-Palm: a+,b+ from prior notes. Need use structure S,T for independent time-reversed fields and 3-way source crossing. Pursue independent inequalities. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:53:36</summary>

````text
<current_time_reminder>It is 2026-12-13 03:53:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:53:50*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Velocity t_p= Palm derivative of local flux functional of monotone G slopes. Laws G^p finite intervals Lipschitz W1. Need second derivative of expected local law. Coupled iteration may yield parabolic max principle in p by stationarity.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:53:50</summary>

````text
<current_time_reminder>It is 2026-12-13 03:53:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:54:00*

````text
exec
await eval(load("epfile"))("checks/benz.md",`For directed site minimization C_i update gradient recursion \u03be'_i=\u03be_{i-1,+}-\u03be_{i,-}+noise. dH/dp=mass direction. Invariant distribution ordered. Could derive t constants via cyclic permutation of increments under random shifts exact local Gibbs. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:54:00</summary>

````text
<current_time_reminder>It is 2026-12-13 03:54:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:54:09*

````text
exec
await eval(load("websearch"))("sts",["proof shape function strict curvature semi-concavity effective Hamiltonian first passage polymer statistical tilt symmetry arbitrary kinetic random Lagrangian discrete Bakhtin Dow","Bakhtin differentiability shape functions random Lagrangian bounded second derivative limit shape curvature polymer 2026 shear uniform convexity","2026 shape functions first passage semiconcavity lattice directed polymer free energy tilt variance proof"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Differentiability of Shape Function for Piecewise Smooth Lagrangians in Poissonian Random Environments (https://arxiv.org/abs/2610.29966)
Annales de l’Institut Henri Poincaré - Probabilités et Statistiques (https://www.imstat.org/publications/aihp/aihp_62_1/aihp_62_1.pdf#page=58)
Differentiability of Shape Function for Piecewise Smooth Lagrangians in Poissonian Random Environments | alphaXiv (https://www.alphaxiv.org/sr/abs/2610.29966)
Yuri Bakhtin - Differentiability of shape functions and effective Lagrangians - YouTube (https://www.youtube.com/watch?v=5KasNYiKzyo)
12
Differentiability of the Shape Function for Directed Polymers in Continuous Space (https://arxiv.org/abs/2303.04224)
8　　　　　　　　　　　　　　　　 YURI BAKHTIN AND KONSTANTIN KHANIN (https://arxiv.org/pdf/1708.02134#page=8)
RANDOM HAMILTON–JACOBI EQUATIONS　　　　　　　　　　　　　　　　　11 (https://arxiv.org/pdf/1708.02134#page=11)
Differentiability of the shape function for directed polymers in continuous space (https://www.researchgate.net/publication/401246131_Differentiability_of_the_shape_function_for_directed_polymers_in_c
Differentiability of the Shape Function for Directed Polymers in Continuous Space (https://pith.science/paper/2303.04224)
First-Passage Time Statistics on Surfaces of General Shape: (https://web.atzberger.org/pmwiki_intranet/uploads/AtzbergerHomePage/preprint_FirstPassageTimes_Surface_PDEs_Atzberger.pdf#page=17)
Strict convexity of planar first-passage shapes for absolutely continuous laws (https://hexagonmath.org/pdf/2612.00567v1#page=2)
Fractional moments of the Stochastic Heat Flow and 2D Directed Polymers (https://pith.science/paper/2608.13359)
[Literature Review] Differentiability of Shape Function for Piecewise Smooth Lagrangians in Poissonian Random Environments (https://www.themoonlight.io/en/review/differentiability-of-shape-function-fo
Statistics of low energy excitations for the directed polymer in a 1+d random medium (d = 1, 2, 3) (https://www.researchgate.net/publication/280953922_Statistics_of_low_energy_excitations_for_the_dire
Entropic force of a fluctuating semiflexible polymer exerted on a nanoparticle (https://www.cpsjournals.cn/en/article/doi/10.1088/1674-1056/ae2d31)
Crystallization in the Winterbottom Shape and Sharp Fluctuation Laws (https://link.springer.com/article/10.1007/s00220-026-05729-8)
Some Rigorous Results on Semiexible Polymers (https://www.researchgate.net/publication/237136978_Some_Rigorous_Results_on_Semiexible_Polymers)
On the Shape Differentiability of Objectives: A Lagrangian Approach and the Brinkman Problem (https://www.mdpi.com/2075-1680/7/4/76)
Introducing Variable Cell Shape Methods in Field Theory Simulations of Polymers † (https://www.academia.edu/10344547/Introducing_Variable_Cell_Shape_Methods_in_Field_Theory_Simulations_of_Polymers_)
The depletion thickness in solutions of semi-flexible polymers near colloidal surfaces: analytical approximations (https://pubs.rsc.org/en/content/articleh
… [319 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:54:10</summary>

````text
<current_time_reminder>It is 2026-12-13 03:54:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:54:20*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Goal C1,1 via shear at sparse layers distributed adaptively using sign of local path tangent, cost first-order conditional canceled by stationarity. Need strong measure-preserving coupling of lattice with approximate translations.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:54:20</summary>

````text
<current_time_reminder>It is 2026-12-13 03:54:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:54:32*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Random shear noise translation iid columns observables distribution only through endpoint shift. Weak tilt relative entropy n u² gives second derivative upper Q_n. Need dissociate near-cost effect from macroscopic displacement via local adapted Gaussian Ward identity.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:54:33</summary>

````text
<current_time_reminder>It is 2026-12-13 03:54:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:54:41*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Possible direct collision via simultaneous F,G,H using *spatial stochastic calculus of min over all 3*: define q vector at center, mixed variation under Dijkstra. Desired 1/√W probability exactly ratio spatial derivative / gradient energy. Seek functional on vector profiles with nonnegative branch interactions only at star events.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:54:41</summary>

````text
<current_time_reminder>It is 2026-12-13 03:54:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:54:53*

````text
exec
await eval(load("epfile"))("checks/benz.md",`U=inf(F+G),V=inf(F+H). Event Y=Z at y means competing functions G,H cross at y at lag c=U−V. Dijkstra applied min(F+min(G,H+c)) starting at profile min(G,H+c), colors by page. Non-monotone page comparison G−H, but at chosen lag only 2 active minima. Contacts elsewhere cost chargeable by simultaneous near-optimal cell counts via spatial entropy at scale. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:54:53</summary>

````text
<current_time_reminder>It is 2026-12-13 03:54:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:55:05*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Average conditional occupation p_y^2 via mixed variation of covariance of optimizers under simultaneous shifts of G and H. Consider c_a,c_b lags for starts separated by y cut. \u2202_lag E min = indicator of location. Two lags probe joint CDF. Dijkstra sign when starts shift outward, overlap local count. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:55:05</summary>

````text
<current_time_reminder>It is 2026-12-13 03:55:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:55:19*

````text
exec
await eval(load("epfile"))("checks/benz.md",`P_i(t,u) Gram of conditional occupation distributions from different terminal slopes. Integrating t,u might control via passage-time covariances and Monge. P_i(t,t) averaged t obeys exact T variance formula. Need independent input bound controlling singular values.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:55:19</summary>

````text
<current_time_reminder>It is 2026-12-13 03:55:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:55:23*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Prioritize derivative localization now, working proof rather than speculation.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:55:24</summary>

````text
<current_time_reminder>It is 2026-12-13 03:55:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:55:26*

````text
exec
text(ALL_TOOLS.filter(t=>/context/.test(t.name)))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

[]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:55:26</summary>

````text
<current_time_reminder>It is 2026-12-13 03:55:26 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:55:36</summary>

**Formulating the gradient identity**

</details>

<details><summary>Reasoning summary — 2026-12-13 03:55:46</summary>

**Checking terminal-shift definitions**

**Checking terminal-shift effects**

</details>

<details><summary>Reasoning summary — 2026-12-13 03:55:57</summary>

**Defining harmonic smoothing**

**Choosing gap-separated domains**

</details>

*Tool call — 2026-12-13 03:56:03*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Detailed harmonic route for stationary spatial F: define R(a,b)=∂gap 1/2 E(min_I(F+a)−min_J(F+b))² ordered disjoint supports. c≤R≤C by Dijkstra. Propagate a,b independently short time via semigroup K, truncate to disjoint expanded supports. R approx E R(Φa,Φb); error using bad tail. Seek maximal principle and Harnack giving const. Need rare inward-moving forced funnel cheaper than error terms. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:56:03</summary>

````text
<current_time_reminder>It is 2026-12-13 03:56:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:56:20*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Max principle: short transition τ, enlarging support by c gap, error e^-c(gap/wτ)^κ. To force a reset to nearby point inside c' gap with c'≪c by fast event, probability much larger than error. Then **discard competitors on rare good event at much smaller cost via high premium**, restricting support to new tiny interval. Need cost budget for forcing location vs error of discarding.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:56:20</summary>

````text
<current_time_reminder>It is 2026-12-13 03:56:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:56:34</summary>

**Averaging endpoint differences**

</details>

*Tool call — 2026-12-13 03:56:40*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Key: average R in gap h window η>0; derivative errors reduce to L1 of squared costs /η. Prefix independent expansion estimate superexp e^-c K. Force reset displacement r≪θ by low path probability e^-C k with k≪K, new terminal profiles supersteep at target → R approx point R(y,y') after gap smoothing. At extremum of R over all deterministic configurations, compulsory point R for nearby gaps equals same extremal value. Need avoid smoothing η→0 competing e^-ck via independent total approximation of pointwise conditional R (Dijkstra localization) or uniformly approximate sup via convolution `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:56:40</summary>

````text
<current_time_reminder>It is 2026-12-13 03:56:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:56:51*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Extremal over ADMISSIBLY SMOOTHED gap R_η, width ≥η minimum gap. Expansion reduces min gap so admissible persists (use all w of bounded derivative relative). State with point supports any distance at least G, reset near effective sites. Potential issue actual optimal separation ≫G, unbounded support lengths. Need bound by controlling growth and concentration via multigap algebra.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:56:51</summary>

````text
<current_time_reminder>It is 2026-12-13 03:56:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:57:02*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Extremal obstacles: L/G unbounded; gap smoothing must exceed absolute size but can shrink locally under splitting multiscale. Need treat limits of supports with arbitrarily remote regions by approximation/decomposition. Perhaps use compact support ratio fixed A with Lipschitz penalty and bound propagation where expanded support violates via adding margin earlier, penalizing ratio.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:57:02</summary>

````text
<current_time_reminder>It is 2026-12-13 03:57:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:57:12*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Goal restrict to bounded-ratio states. Starting point R, propagate many steps; nominal support ratio blows, but typical effective support narrower. Need renewal via "cut whenever close" exact decomposition using initial deterministic profiles *conditioned on active selections* with lag derivative. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:57:12</summary>

````text
<current_time_reminder>It is 2026-12-13 03:57:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:57:23*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Observation near maximizing point R(g) propagate split profiles; if sup over arbitrary configs larger due to strong selection on long scales, bound conditional error via lag derivative and scale separation all levels.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:57:23</summary>

````text
<current_time_reminder>It is 2026-12-13 03:57:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:57:36*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Idea choose admissible compact states scale L∼actual spread, min gap G≤L artificial, allow expansion up to L+small using *truncation after profile localization* and barrier. Need invariant set ordinary short evolution with overwhelmingly high probability. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:57:36</summary>

````text
<current_time_reminder>It is 2026-12-13 03:57:36 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:57:48</summary>

**Defining triangular masks**

</details>

*Tool call — 2026-12-13 03:57:54*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Goal signed correlation via exchangeable coupling: covariance of stationary F spatial increments at adjacent intervals. If always ≤0 (negative association), var per length monotone bounded; CLT by Newman, maybe rate via bootstrap. For finite N flat F, covariance decreasing, convex? Need prove via optimal merging and FKG/BKR.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:57:54</summary>

````text
<current_time_reminder>It is 2026-12-13 03:57:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:58:11*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Observation at same environment coordinate effects on disjoint increments always opposite (interval of starts using a given edge). Product covariance not implied (AND/OR). Could derive nonlinear association via four-functions switching: for ordered pairs i<j≤k<l, Δ1=F(j)-F(i)>a, Δ2=F(l)-F(k)>b. Need disjoint witness with one positive probability. Each requires one low path (from i,k) and lower bound all competitors. Opposing directions give FKG by exploration with labels. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:58:11</summary>

````text
<current_time_reminder>It is 2026-12-13 03:58:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:58:20*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Directed example F_i=min(A_i,A_{i+1}) has negative adjacent gradient covariance via orthogonality. But recursing split gradient positive/negative into neighboring outputs positively correlated. Need check finite count counterexamples.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:58:20</summary>

````text
<current_time_reminder>It is 2026-12-13 03:58:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:58:31*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Try stochastic inequality via Dijkstra coloring conditional threshold advantage. Need signed gradient association across disjoint intervals likely false at micro. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:58:31</summary>

````text
<current_time_reminder>It is 2026-12-13 03:58:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:58:40</summary>

**Computing lag-one covariance**

</details>

*Tool call — 2026-12-13 03:58:45*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Continuum gradient flow splits discrepancies to adjacent locations, monotone attractive. Positive/negative interactions cancel via conservation. Possible static characterization equilibrium by reflection lemma with max-min of independent replicas.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:58:45</summary>

````text
<current_time_reminder>It is 2026-12-13 03:58:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:58:50*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Next priority robust exact reduction. Need maximize progress via additional new proof: stationary Busemann profile limit + quantitative test representation of curvature through one-point motion: use finite-volume dual tilt and no infinite objects. Then tackle Gaussianity or direct regularity of optimizing law.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:58:51</summary>

````text
<current_time_reminder>It is 2026-12-13 03:58:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:59:03*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Deliverables next plan: (1) exact microscopic collision estimates for all U, V=∑_i E∑_y p_i(y)² for first hit conditional past ≍ Q_n². Remove log losses via local erasure around actual geodesic. (2) quantitative reduction of both quadratic sides to spatial Gaussianity of stationary Busemann pressure tests with power rate by Cameron-Martin and kernel Taylor. (3) work on Gaussianity via harmonic Markov resets and/or Palm record flux. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:59:03</summary>

````text
<current_time_reminder>It is 2026-12-13 03:59:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 03:59:19</summary>

**Checking conditional bad-event bounds**

</details>

*Tool call — 2026-12-13 03:59:25*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Collision micro: S. Variance lower via fixed b weighted future indicators, need bad direction and high count at scale b negligible relative S. Variance upper via column resampling conditional expected expense paid by visits. Rare contact erasure use enlarged past square at radius H, probability e^-cH^c small for bad. Resample all, force any optimal visits square (not original vertex) via typical cheap replacement if old segment ≥ μ−C H^.5 up to logs. Need probability at least e^-c'H^c negligible; construct via mild tilt over larger scale and path lower moderate without union bound.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:59:25</summary>

````text
<current_time_reminder>It is 2026-12-13 03:59:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 03:59:43*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Exact micro erasure: uniform cost lower tests all pairs in C R with threshold k Q_{R/k,t'}; failure R^C e^-ck via regularity Prop3.1. Cheap new through old chord between vertices dist R with probability ≥e^-Ck by repeated negative trials and localization U,R. Need beat union R^C and k constants: search many disjoint dyadic shells; all bad cost K log R everywhere implies occurrence in many disjoint independent shells (external common core handled). Then e^-c log² R beats any power. R high test suffices to widen charge with polynomial area.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 03:59:43</summary>

````text
<current_time_reminder>It is 2026-12-13 03:59:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:00:01*

````text
exec
await eval(load("epfile"))("checks/benz.md",`SOLVED erasure design: erase only core near bad event x radius r, use prescribed detour full core +O(r). Choose annuli at h≥r^6 along geodesic portion toward distant endpoint. Find chord length h in annulus with cost ≥ μ−C k Q_{h/k,t}, k=K log h. If all H∈[r^6,r^8] fail, independent annulus lower tests yield e^-c log² r. Resample remote larger patch via monotone conditioning on cheap chord event (FKG via quantile), leaves other weights ≤old, saving >Cr. Law dominated by h^C times old, independent of original core. New path optimal must visit either erased or remote patch. Charge to p of nearby column in smaller sigma-field by Jensen. Need handle all annuli fail, recursively expand / choose first good on unbounded sequence, bad certificates independence vs conditional S.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:00:01</summary>

````text
<current_time_reminder>It is 2026-12-13 04:00:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:00:12*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Expand hierarchy: b large core bad E. stages r=b, b^10, b^100,.. Stop first stage core r with some good remote chord at h∈[r^6,r^8]. If no good, next core r^10 contains all failing certificates, prob e^-c log² r from disjoint annuli. Last stage h near n use crude n times tail tiny. Cost domination r^C. Spatial displacement charges to p of FIRST HIT nearby via larger-scale geometry at latest regularity failure handled separately.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:00:12</summary>

````text
<current_time_reminder>It is 2026-12-13 04:00:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:00:25*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Challenge after resampling core ball + future patch, forced path may only visit x−h (earlier). Need P(nearby visit | F_i)² bounded by same S for nearby events using first reach i after previous hit. Can enforce coarse geometry in new field via local regularity? If backwards overhang huge from earlier x−h to first i, necessarily bad at new point bigger radius. Absorb via weighted overhang S* and erasure recurrence.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:00:25</summary>

````text
<current_time_reminder>It is 2026-12-13 04:00:25 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:00:40</summary>

**Formalizing \(V_R\) control**

</details>

*Tool call — 2026-12-13 04:00:45*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Resolved V_R=∑_{i=1}^{n−1}∑_y E P(π meets B(i,y,R)|F_i)^2. V_R≤C R² S +∑_{r≥R}e^{-c log² r} V_{r^8 C} via direction at each visited point, either Y_i within CR or failure measured at some larger r. Sup V_R/R² finite for fixed n via Kesten, absorb. End columns upper variance left/right F_i outside [1,n−1] via strip-free polylog difference or conditional resampling cost expected integrable overhang. Var upper via martingale increments revealing edges layer i to i+1, dominate conditional E(∑_e used)≤ conditional visit count via squares. Exact details check.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:00:45</summary>

````text
<current_time_reminder>It is 2026-12-13 04:00:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:01:01</summary>

**Preparing conditional coupling**

</details>

*Tool call — 2026-12-13 04:01:07*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Ensure remote patch purely future by telescoping: largest local directional certificate failure at x above R; thereafter all long displacements from x near t. If i distance from n≥n^a and r small ≤n^{a/10}, take annulus x+h→x+2h slab via first passage vertices. Patch restricted x1>i width e.g. [x+h/2,x+5h/2]. Then conditional on F_i after resampling entire rare core (incl past) and future cheap coupling gain, p_B≤P(Ecore|F_i)*h^C P(visit larger | F_i outside core), product factors by independence. Endpoints i near n omitted n^a columns, V_R contribution crude O(n^a R^4) use polynomial power R^4. Outside global bad probability superpoly n. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:01:07</summary>

````text
<current_time_reminder>It is 2026-12-13 04:01:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:01:29*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Upper via conditional Efron-Stein of Efuture T in layer i fresh given F_{i−1}, one-sided per edge enough. E(M_i−M_{i−1})²≤ Eτ² ∑_{layer i} E P(e∈π|F_i)² ≤ C V_1. Outside i∈[1,n] variance error ≤C log^C via strip comparison with d measurable in increments. V_R recurrence easier: ∑ over i=0..n S (Y_0 fixed,Y_n first hit) includes endpoints. For coordinates i closer than n^a to end or any V_R with R≥n^c, bound via polylog path geometry/global length and/or normalized by large power R^D. End omissions V_R≤Cn^a (R+log^D n)^2, <R^D W_n. Need absorb W_n by using S≥c W_n/n^{?} via variance upper and use o(W_n) terms.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:01:29</summary>

````text
<current_time_reminder>It is 2026-12-13 04:01:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:01:42*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Stronger S_bulk ≍ Q_n² for any I fixed fractional strip interior. Upper var use martingale between F_{first−1},F_last; Var≥c W via cheap independent G across entire interior slab plus two strip connectors independent; conditional expectation T drops CQ. Thus no edge issue. Can prove also S_all≤C W via V_R for I≤n−n^{1/4} then remainder ≤O(n^.25).`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:01:42</summary>

````text
<current_time_reminder>It is 2026-12-13 04:01:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:02:29*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Proof micro details. Define I⊂[1,n−n^.25], S_I=∑ E p_i(y)^2, V_R=∑_{i,y} EP(π any vertex B_R(i,y)|F_i)^2; Kesten gives V_R≤Cn² R². M=sup_{R≥1} R^(-D) V_R with D=500 or 1000. R≥n^.01 trivial bound ≤1. For R<n^.01, consider y with hit near (i,y). Want Y_i within C R unless some local certificate failure at dyadic r≥C0 R about (i,y). Global event π inside Cn and ordinary norm tests accuracy radius^{−.1} all vertices all radii≥n^.01 ensures all long displacements near t for global macros. For local event centered z=(i,y) radius r: ordered estimates all pairs in B(z,10r) dist ≤10r, using B(z,C*r) certificate lift via cheap length, include increased law. If all dyadic above cutoff pass, every displacement from v∈B(z,R) on π with length≥cR (or ≥large multiple r if r last fail) has forward direction close to (1,t). Use support propagation across doublings via C1/4 + strict convexity, constants. At i≤n−n^.25 future endpoint permits directed x-axis annuli for all r≤n^.01, h≤r^8. Inefficiency error for global bad via Kesten sum y probability path length times failure. 
Bad bound lemma for local certificate E_r at z, r dyadic large ≤n^.01, probability ≤Ce^-c r^{.6}. Event A_r(i,y): π meets B_r(z), E_r(z), good global and no failures above r. Define r_j=r^{10^j}, look for first stage with r_j≤n^.01 and good annulus h dyadic powers 16, h∈[r_j^6,r_j^8]. Annuli use path from AFTER visit starting at first transition to column i+h (last before first i+2h), ends at first i+2h. x1∈[i+h,i+2h]. All vertices within 5h vertically, slope of endpoints ≤2 since both directions from v near t by 0.01. For every candidate pair (a,b) endpoint in slab rect within 5h and slope ≤2, old subpath cost≥μ−C k Q_{h/k,t'} except event B_h of prob h^-10 via independent lower tests Prop3.1 regularity, k=K log h. B_h defined restricted internal edges, disjoint annuli. Good h chord improvement with probability ≥h^-C: existence of path with cost≤μ−(C+2)k Q_{h/k,t'} inside larger rectangle i+h/2..i+5h/2, |height−y|≤C_0 h. concatenate K'k equal cheap paths via negative trial intrinsic and FKG, s∼h/(K' k), K' chosen via Q_{s}≥c(K')^-1/2 Q_{h/k}; round cumulatively. Kesten confinement and prescribed tails imply entirely future patch. 
At good j core B(z,C*r_j) contains rare event E_r or if j>0 candidate B_h failures at previous stage, probability ≤Ce^-c log² r_j. All first j failures needed only last. If no good through last allowed, r_last≥n^.001 so prob e^-c log² n. Sum over |y|≤C n (other negligible). For fixed i,y,j,h,a,b, compare event with π hit near z, E, old chord cost bound, to new. Erase core edges with iid fresh (including past); use prescribed bypass first-entrance to last-exit within core cost≤C r_j with cond prob ≥1/2, since endpoints outside core or embedded, old portion before good chord (any return to core after chord excluded by directional estimate from original v? v path near core, return later to another point near v after long distance violates triangle inequalities at h using local tests around z, and chord lies after v. Need detail). Ensure old path at cost decreasing by cheap chord via monotone conditioning on patch, other edges only reduced. New optimum must hit either changed core or patch, else cannot beat T. Conditional on F_i, P(A)≤C h^C P(E|F_i) P(new hits B_{Ch}(z)|F_i outside core), by coupling for deterministic h,a,b and ignoring conditions on old outside core in expectation, E core independent and fresh replacement. Square and integrate factor probability times V_{C h} by Jensen. Union over polynomial many possible data by triangle inequality. Thus ∑||A|| ≤e^-c log² r M^{1/2}+o(n^-A). 
V_R≤C R² S_I+small M+o; sup M≤C(S_I+1). For S_I lower via martingale cheap test and Efron-Stein obtains M≥cQ_n². S_I upper via regularity variance test fixed b large; bad ∑ E p(B)^2≤e^-c log² b M, multiply p by CS giving ≤S/2. Need N_i(Y_i)≥c b if all tests at scale ≥b and no failure. For fixed b use displacement near ≥b/5 via propagation starting at b scale; high edges via T^+−T ordinary. Thus S_I≤C Q_n². 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:02:29</summary>

````text
<current_time_reminder>It is 2026-12-13 04:02:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:02:31*

````text
exec
await eval(load("otscheck"))(load("otsintrinsic"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"d48cb1","wall_time_seconds":1.000899977,"session_id":88198,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:02:33</summary>

````text
<current_time_reminder>It is 2026-12-13 04:02:33 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:02:33</summary>

````text
<command_sessions>running 88198</command_sessions>
````

</details>

*Tool call — 2026-12-13 04:02:36*

````text
exec
text(await tools.write_stdin({session_id:88198,chars:""}));await eval(load("otscheck"))(load("otsreg"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"340d26","wall_time_seconds":0.000013284,"exit_code":0,"original_token_count":249,"output":"Calendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction 375f77f1ee10fd04ff75462d2b3f89bf437c6d2b2f9ee56a21df7576e79ffab5; waiting for 6 confirmations\nCalendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T04:02:33+00:00\",\n \"manifest_sha256\": \"b6a984beb70dbd098475cd3681aca1fc34d3dc27a89f770d251e5e27d3ae232c\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
{"chunk_id":"33878e","wall_time_seconds":1.001491944,"session_id":82184,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:02:37</summary>

````text
<current_time_reminder>It is 2026-12-13 04:02:37 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:02:37</summary>

````text
<command_sessions>running 82184</command_sessions>
````

</details>

*Tool call — 2026-12-13 04:02:41*

````text
exec
text(await tools.write_stdin({session_id:82184,chars:""}));await eval(load("otscheck"))(load("otsuse"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"chunk_id":"c534bd","wall_time_seconds":0.000008446,"exit_code":0,"original_token_count":230,"output":"Calendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://alice.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T04:02:37+00:00\",\n \"manifest_sha256\": \"ed91da4bd3f87dff8ea5510b264b4325052dfb3f3ffc3c2b1aca5b2de19621f6\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
{"chunk_id":"2f7a69","wall_time_seconds":1.000875905,"session_id":50606,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:02:42</summary>

````text
<current_time_reminder>It is 2026-12-13 04:02:42 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:02:42</summary>

````text
<command_sessions>running 50606</command_sessions>
````

</details>

*Tool call — 2026-12-13 04:02:44*

````text
exec
text(await tools.write_stdin({session_id:50606,chars:""}));await eval(load("ep"))("cat checks/build/regularity.aux | grep -E '^\\\\newlabel\\{(low|Gmean|scaleexp|scales|exp|positive|powers|soft)'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

{"chunk_id":"7b6a96","wall_time_seconds":0.000008987,"exit_code":0,"original_token_count":230,"output":"Calendar https://alice.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T04:02:42+00:00\",\n \"manifest_sha256\": \"c5273f175329ea728ade32daa58e93d52d807179b98075570c0dcbe94993e8b9\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
\newlabel{scales}{{2.2}{4}{}{prop.26}{}}
\newlabel{powers}{{2.12}{4}{}{equation.28}{}}
\newlabel{scaleexp}{{2.13}{4}{}{equation.29}{}}
\newlabel{low}{{3.1}{5}{}{prop.31}{}}
\newlabel{exp}{{3.2}{5}{}{equation.33}{}}
\newlabel{positive}{{4}{7}{Positive mean cost to a free endpoint}{section.42}{}}
\newlabel{soft}{{4.2}{8}{}{prop.47}{}}
\newlabel{Gmean}{{4.4}{8}{}{equation.48}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:02:45</summary>

````text
<current_time_reminder>It is 2026-12-13 04:02:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:02:45</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

#### Astra — 2026-12-13 04:02:53 UTC

I have a candidate sharp relation between the two quantities in your original question. In a fixed interior fraction of the lattice path, the sum of the conditional collision probabilities appears comparable to the passage-time variance, with no logarithmic loss. I’m checking the resampling step carefully because a lattice geodesic can move backward across the column where the two environments split.

*Tool call — 2026-12-13 04:02:54*

````text
exec
let s=await eval(load("readEP"))("regularity.tex");s=s.slice(0,s.indexOf("\\title")).replaceAll("Curvature and conditional crossings","Conditional collisions at individual lattice sites")
await eval(load("epfile"))("microscopic.tex",s.trimEnd(),">")
store("micn",'async t=>await eval(load("epfile"))("microscopic.tex",t)')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:02:54</summary>

````text
<current_time_reminder>It is 2026-12-13 04:02:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:03:58*

````text
exec
await eval(load("micn"))(String.raw`
\newcommand{\ct}{\mathcal C}
\newcommand{\rr}{\mathcal R}
\newcommand{\vv}{\mathcal V}
\newcommand{\BB}{\mathcal B}
\newcommand{\FF}{\mathcal F}
\newcommand{\Vis}{\mathcal H}
\newcommand{\fail}{\mathsf{Fail}}
\newcommand{\far}{\mathsf{Far}}
\newcommand{\good}{\mathsf{Good}}
\newcommand{\bx}{\mathsf{B}}
\newcommand{\ni}{n^{1/100}}
\newcommand{\si}{S_I}
\newcommand{\ti}{T_n}
\newcommand{\mt}{M_I}
\newcommand{\nn}{n^{1/4}}
\newcommand{\bd}{\partial}
\newcommand{\nnorm}[1]{\left\|#1\right\|_{I}}
\title{Conditional collisions at individual lattice sites\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent We propose a two-sided estimate for the probability of a collision when one keeps all the weights up to a prescribed column and resamples the rest. We record the height of the \emph{first} visit to that column. The sum of the probabilities over a fixed interior fraction of the columns is comparable to the variance of the passage time. This uses the preceding shape and fluctuation drafts, including their two-sided estimates. It gives an equivalent form of the all-direction $1/3$ question using two continuations of a single environment.

\section{Statements}

Put independent nonnegative weights of common law~$\nu$ on the unoriented edges of the square lattice, with~$m=\inf\operatorname{supp}\nu$. Assume
\begin{equation}\label{U}\tag{U}
 \E e^{b_*\tau_e}<\infty\quad\text{for some }b_*>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }m=0,\\
  \nu(\{m\})<\vec p_c &\text{if }m>0 .
 \end{cases}
\end{equation}
The thresholds are for ordinary and oriented bond percolation. Write~$T$ for passage time and~$\mu$ for the time constant. Use the notation
\begin{align*}
 g(t)&=\mu(1,t),\qquad d_t(u)=\tfrac12(g(t+u)+g(t-u))-g(t),\\
 s\,d_t(R(s,t)^2/s)&=R(s,t)>0,\qquad Q_s=R(s,t)\quad(s\ge1)
\end{align*}
at a fixed~$|t|\le1$. Let~$z_n=(n,[nt])$ with nearest integer rounding, $\ti=T(0,z_n)$, and choose a self-avoiding geodesic~$\pi$ by any fixed measurable rule depending on the weights.

Let~$Y_i$ be the height of the first hit of column~$i$ on~$\pi$, and let~$\FF_i$ be generated by all edges with both endpoints in~$\{x_1\le i\}$. Define
\begin{equation}\label{p}
 p_i(y)=\PP(Y_i=y\mid \FF_i),\qquad
 \si=\sum_{i\in I}\sum_{y\in\Z}\E p_i(y)^2 .
\end{equation}
The inner sum is the probability that the heights agree in two samples conditionally independent given~$\FF_i$. All costs here are free passage times, including in the definition of the chosen paths.

\begin{thm}\label{main}
Assume~\eqref{U}. For every~$0<\alpha<\beta<1$, put~$I=[\alpha n,\beta n]\cap\Z$. For large~$n$, uniformly in~$|t|\le1$,
\begin{equation}\label{result}
 c_{\alpha,\beta} Q_n^2\le\si\le S_{[1,n]\cap\Z}\le C Q_n^2 .
\end{equation}
In particular each sum here is comparable to~$\Var \ti$.
\end{thm}

For the upper bound~$\sd\ti\le C n^{1/3}$, Theorem~\ref{main} gives the equivalent estimate
\begin{equation}\label{target}
 \frac1{|I|}\sum_{i\in I}\sum_y\E p_i(y)^2\le \frac C{Q_n}.
\end{equation}
Indeed, by the proposed comparison~$\sd\ti\asymp Q_n$ the two statements both reduce to~$Q_n^3\le Cn$. The reverse inequalities have the same equivalence. In particular at any direction with~$d_t(u)\asymp u^2$ the mean collision probability is comparable to~$n^{-1/3}$. The theorem alone leaves~\eqref{target} open for general directions.

\paragraph{Strategy.}
The problem was motivated by the martingale estimates of~\cite{AB1,AB2}. The estimate of~\cite{ov} concerns a chain of large isotropic slabs with a fixed number of steps. For individual lattice sites one must allow the path to enter a revealed column many times. In one direction the variance is tested with indicators of large edge weights in rectangles a fixed distance ahead of the crossing. In the other direction the variance in a middle interval is bounded above by the sum of squared conditional probabilities of \emph{all} visits, by resampling one edge at a time. We show that both arguments can use the first visit, with fixed constants.

The point that requires care is the cost of exceptional local geometry in a sum of squares. A union bound over the whole geodesic would introduce a growing cutoff. We erase the local exception in a fresh sample and pay for a connection through the erased box by a saving farther ahead. A sequence of disjoint strips in the future gives many chances to make this saving. Since the remote change uses only future edges, the exceptional probability can be extracted from the square of a conditional probability.

\section{Inputs and a local test}\label{inputs}

We use Theorem~A of~\cite{use} for strict convexity, Theorems~A and~B of~\cite{int} and Theorem~A of~\cite{reg} for the following consequences, with positive constants uniform on~$|t|\le1$.
\begin{align}
 c_1 Q_n\le \sd\ti &\le C Q_n,\qquad
 \PP(\ti<ng(t)-c_1 Q_n)\ge c_1,\label{maininput}\\
 \E|\ti-ng(t)|&\le C Q_n,\qquad Q_n\ge c_2\nn ,\label{UI}\\
 Q_r\le Q_s&\le\sqrt{s/r}\,Q_r\quad(1\le r\le s).
 \label{ratio}
\end{align}
The first two lines apply at sufficiently large integral lengths. Also~$\mu$ is~$C^{1,1/4}$ on the unit circle. For a chord with lattice displacement~$z\ne0$, reflect and interchange axes so that its coordinates are~$(l,l t')$, where~$l=|z|_\infty$ and~$|t'|\le1$. Write
\[
 q(z,k)=R(l/k,t')\quad(1\le k\le l).
\]
We use the lower tail proved by cutting paths also at drops in the cost minus its supporting form~\cite[Proposition~3.1]{reg}. In particular
\begin{equation}\label{low}
 \PP(T(0,z)<\mu(z)-C_0 k q(z,k))\le C e^{-c_1 k}
       \qquad(k=1,\ldots,l).
\end{equation}
We keep~$C_0$ fixed.

Use the ordinary estimates of~\cite[Section~2]{cor}. In particular, increasing by one each weight at least~$v_*$ for a suitable~$v_*>m$ increases the norm by at least~$c_1$ on the unit circle. Write~$T^+,\mu^+$ for this distance an
… [4171 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:03:58</summary>

````text
<current_time_reminder>It is 2026-12-13 04:03:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:04:59*

````text
exec
await eval(load("micn"))(String.raw`
\section{Paying for a local change with future edges}\label{remote}

For the next sections let~$I$ be any subset of the integers~$1\le i\le n-\nn$. For an array of events~$A(z)$ indexed by~$z=(i,y)$ define
\[
 \nnorm A^2=\sum_{i\in I}\sum_{y\in\Z}\E\big[\PP(A(i,y)\mid\FF_i)^2\big].
\]
In particular a union of events costs at most the sum of these norms. Put
\begin{equation}\label{M}
 \Vis_R(z)=\{\pi\text{ meets }\bx(z,R)\},\qquad
 \vv_R=\nnorm{\Vis_R}^2,\qquad
 \mt=\sup_{R\ge1} R^{-500}\vv_R .
\end{equation}
The number of possible centers on a sample is bounded by~$C R^2(1+\length(\pi))$ by counting centers at each visited vertex, with~$\length$ counting edges. Hence~$\vv_R\le C n R^2$, even by bounding squares by first powers. In particular~$\mt$ is finite. We use~$O_A(n^{-A})$ for bounds valid for every fixed~$A>0$ with constants allowed to depend on~$A$.

For a large dyadic~$r\le\ni$ consider the event
\begin{equation}\label{last}
 \arr_r(z)=\Vis_r(z)\cap\good_n\cap\fail(z,r)
   \cap \bigcap_{\substack{r'>r\\r'\text{ dyadic}}}\fail(z,r')^c .
\end{equation}
The following estimate is the main point of the proof.
\begin{prop}\label{erase}
For some~$c_1>0$, uniformly in the above choices,
\begin{equation}\label{eraseout}
 \nnorm{\arr_r}\le C e^{-c_1(\log r)^2}\mt^{1/2}+O_A(n^{-A}).
\end{equation}
\end{prop}

\subsection{Trials on a prescribed strip in the future}

For~$z=(i,y)$ and a large positive integer~$h$ consider chords from~$u$ on column~$i+h$ to~$v$ on column~$i+2h$ in the rectangle
\[
 D_h(z)=\{i+h\le x_1\le i+2h,\ |x_2-y|\le 5h\}.
\]
We need only pairs with slope of absolute value at most two. Write~$k=\lceil K\log h\rceil$ with~$K$ large and fixed. Let~$\BB_h(z)$ be the event of a path in~$D_h(z)$ for one such pair costing less than
\begin{equation}\label{old}
 \mu(v-u)-C_0 k q(v-u,k).
\end{equation}
There are~$O(h^2)$ pairs. By~\eqref{low}, take~$K$ large enough that
\begin{equation}\label{BR}
 \PP(\BB_h(z))\le h^{-10}
\end{equation}
for all sufficiently large~$h$. This event is internal to the rectangle, giving independence at lengths in a geometric sequence of ratio~$16$ for a fixed center.

For each of the prescribed pairs there is a decreasing event~$L(u,v)$ on edges internal to
\[
 D^*_h(z)=\{i+h/2\le x_1\le i+5h/2,\ |x_2-y|\le 8h\}
\]
of probability at least~$h^{-C_4}$, on which a path in this larger rectangle costs at most
\begin{equation}\label{new}
 \mu(v-u)-(C_0+2)k q(v-u,k) .
\end{equation}
Indeed, divide the chord into~$J k$ equal parts for a sufficiently large fixed integer~$J$, and round the sites on the chord. In the chart used to define~$q$, each longitudinal length~$l'$ is within two of~$l/(Jk)$, with~$l=|v-u|_\infty$. The target of the corresponding displacement differs by a bounded amount from the rounded site on the original slope in that chart. By~\eqref{maininput} and prescribed bounded connections each free step costs at most its unrounded norm cost minus~$c_1 R(l',t')$ with probability at least~$c_1$ for large~$h$. By~\eqref{ratio},
\[
 R(l',t')\ge (2J)^{-1/2} q(v-u,k).
\]
The cost events can require confinement to~$D_h^*(z)$, still with probability at least~$c_1/2$, by the length bound since the step lengths are~$o(h)$ and there is a fixed multiple of~$h$ clearance. Intersect the events by positive association. The total saving reaches the amount in~\eqref{new} on taking~$J$ large enough, and~$(c_1/2)^{Jk}\ge h^{-C_4}$ after increasing~$C_4$. We use the existence of this cheap connection as~$L(u,v)$.

\subsection{Searching over the lengths}

Set~$r_j=r^{10^j}$ for~$j\ge0$. Use every stage up to and including the last~$j_*$ with~$r_{j_*}\le\ni$. At stage~$j$ test the lengths
\[
 \mathcal L_j=\{16^a:a\in\Z,\ r_j^6\le16^a\le r_j^8\}.
\]
The stage succeeds if~$\BB_h(z)$ fails for at least one such~$h$. By~\eqref{BR} and independence, the probability of failure of a fixed stage is at most~$C e^{-c_2(\log r_j)^2}$. The last stage has~$r_{j_*}>n^{1/1000}$. Its failure, intersected with~$\arr_r(z)$, has array norm~$O_A(n^{-A})$ since~$\good_n$ restricts the center to a polynomial size box.

For the first successful stage~$j$, the old field has a rare event~$E_j(z)$ in the square~$\bx(z,C_5 r_j)$. Use~$\fail(z,r)$ at~$j=0$ and failure of the previous stage at~$j>0$. Take~$C_5>C_1+10$ so that these events use only internal edges of the square. In particular,
\begin{equation}\label{rare}
 \PP(E_j(z))\le C e^{-c_3(\log r_j)^2}.
\end{equation}
Here the constant absorbs the factor~$10$ between successive logarithms. We will erase the edges of this square, called the core below.

On~$\arr_r(z)$ choose a visit of~$\pi$ to~$\bx(z,r)$, and after it use any successful length~$h\in\mathcal L_j$. There is a first subsequent hit of column~$i+2h$ since~$2h\le 2n^{8/100}<\nn$ for large~$n$. Take the portion from the last preceding hit of~$i+h$ to that hit of~$i+2h$. Denote its endpoints by~$u,v$. Every vertex of this portion is in~$D_h(z)$ by Lemma~\ref{dir}, applied from the visit to~$\bx(z,r)$. Its endpoint displacement has slope within~$1/10$ of~$t$ by subtracting the two displacements from that visit, since~$r/h\to0$ uniformly as the cutoff on~$r$ increases. Hence the portion costs at least~\eqref{old}.

The core is left for the last time before~$u$. Indeed, any return to the core after~$u$ would give a subpath from the chosen visit to that return, through~$u$, with endpoint separation~$O(r_j)$ and cost at least~$c_4 h$. The latter bound follows from~\eqref{regular} at radius comparable to~$h$ about~$z$ for the displacement to~$u$. At that same radius the free cost between the endpoints is at most~$C r_j+C h^{9/10}$, a contradiction for large~$r$. All these larger-radius tests pass on~$\arr_r(z)$.

\subsection{Resampling and conditioning}

Fix~$i,y,j,h,u,v$. Let~$A(z)$ be the part of~$\arr_r(z)$ with the indicated first successful stage, successful length and chord endpoints. We may choose the first visit and first successful leng
… [3616 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:04:59</summary>

````text
<current_time_reminder>It is 2026-12-13 04:04:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:06:02*

````text
exec
await eval(load("micn"))(String.raw`
\section{Replacing visits by first hits}

\begin{lemma}\label{close}
Uniformly over~$I\subseteq[1,n-\nn]\cap\Z$,
\begin{equation}\label{MI}
 \mt\le C(1+\si).
\end{equation}
Moreover, for every sufficiently large fixed dyadic~$b$, for large~$n$ let
\[
 B_i(y)=\{Y_i=y\}\cap
 \left(\good_n^c\ \cup\
  \bigcup_{\substack{r\ge b\\r\text{ dyadic}}}\fail((i,y),r)\right).
\]
Then
\begin{equation}\label{BI}
 \nnorm B\le C e^{-c_1(\log b)^2}(1+\si)^{1/2}+O_A(n^{-A}) .
\end{equation}
\end{lemma}

\begin{proof}
Fix a large dyadic cutoff~$b_0$. For~$1\le R<\ni/4$ take the smallest dyadic~$l\ge\max(b_0,R)$, with~$n$ large enough that~$l\le\ni$. If~$\Vis_R(z)$ occurs, we have on~$\good_n$ either~$|Y_i-y|\le C l$ or one of the events~$\arr_r(z)$ with dyadic~$r>l$. In fact if all the larger tests pass, consider the displacement between the visit and the first hit. Its first component has absolute value at most~$R$. Thus Lemma~\ref{dir} bounds its length by~$C l$, also if it is below the cutoff in that lemma. Otherwise take the largest failed radius, necessarily below~$\ni$ by~$\good_n$ since the center must lie in the global box.

For the event~$|Y_i-y|\le C l$ the array norm is at most~$C' l\sqrt{\si}$, by summing the translates in height of the first hit event. The contribution with~$\good_n^c$ is~$O_A(n^{-A})$ in that norm, since the total count is bounded by~$C R^2(1+\length(\pi))$ and we can use Cauchy--Schwarz and the second moment of the length. Proposition~\ref{erase} now gives
\[
 \vv_R^{1/2}\le C' l\sqrt{\si}+C e^{-c_2(\log l)^2}\mt^{1/2}
                      +O_A(n^{-A}).
\]
If~$R\ge\ni/4$, use~$\vv_R\le C n R^2$, which gives~$R^{-250}\vv_R^{1/2}\le1$ for large~$n$. Divide the last display by~$R^{250}$ and take the supremum. Fix~$b_0$ so the coefficient of~$\mt^{1/2}$ on the right is at most~$1/2$. This proves~\eqref{MI}. On~$B_i(y)\cap\good_n$ take the largest failed radius, at least~$b$, and use Proposition~\ref{erase} and~\eqref{MI}. The global exceptions again have negligible norm, giving~\eqref{BI}.
\end{proof}

\section{The two variance inequalities}

\subsection{Testing with fresh edges}

We prove the upper bound in~\eqref{result} by taking~$I=[1,n-\nn]\cap\Z$. For a large fixed dyadic~$b$ let~$E_i(y)$ consist of edges with both endpoints in
\[
 \{x:i<x_1<i+b,\ |x_2-y|\le 10b\}.
\]
Define~$N_i(y)$ to be the number of edges of~$\pi$ in~$E_i(y)$ with weight at least~$v_*$. Outside~$B_i(y)$ defined with this~$b$, whenever~$Y_i=y$ we have
\begin{equation}\label{count}
 N_i(y)\ge c_1 b .
\end{equation}
Indeed, use the subpath from the last visit to column~$i+b/4$ before the first hit of~$i+3b/4$, up to that first hit. Lemma~\ref{dir} at~$(i,y)$ with~$r=b$ puts it in the displayed box. The increase in the free cost between the endpoints is at least~$c_1 b$ by~\eqref{regular} at radius~$b$ and strict comparison. Testing the same subpath in the increased weights proves~\eqref{count}.

Write~$B_e^*=\one_{\{\tau_e\ge v_*\}}-\PP(\tau_e\ge v_*)$ and let
\[
 V_i=\sum_{y\in\Z}p_i(y)\sum_{e\in E_i(y)}B_e^*,\qquad V=\sum_{i\in I}V_i .
\]
We have~$\E[V_i\mid\FF_i]=0$ and~$V_i$ is~$\FF_{i+b}$-measurable. Conditional independence gives
\[
 \E[V_i^2\mid\FF_i]\le
  \sum_e\left(\sum_{y:e\in E_i(y)}p_i(y)\right)^2
 \le C b^3\sum_y p_i(y)^2
\]
since each edge occurs in at most~$C b$ boxes for fixed~$i$ and each box has at most~$C b^2$ edges. The series also converge by absolute bounds since~$\sum_y p_i(y)=1$. Within each residue class modulo~$b$ the variables~$V_i$ are orthogonal. Cauchy--Schwarz over the classes gives~$\E V^2\le C b^4\si$.

For an edge in~$E_i(y)$ condition on all other weights. The multiplier~$p_i(y)$ is then fixed. Half the expected product of the differences of~$\ti$ and the high-weight indicator between two independent values of the edge gives their conditional covariance. The product is nonnegative. When the edge is used by~$\pi$ at weight at least~$v_*$ and the second sample is at most~$(v_*+m)/2$, testing the same path decreases the cost by at least~$(v_*-m)/2$. Summing gives
\[
 \Cov(\ti,V)\ge c_2\sum_{i\in I,y\in\Z}\E[p_i(y)N_i(y)].
\]
Retain~$y=Y_i$ only. The first hit contributes~$\E[\one_{\{Y_i=y\}}p_i(y)]=\E p_i(y)^2$. Therefore~\eqref{count} and Cauchy--Schwarz give
\[
 \Cov(\ti,V)\ge c_3 b\big(\si-\sqrt{\si}\,\nnorm B\big).
\]
Take~$b$ sufficiently large and fixed. If~$\si\ge1$, the loss in parentheses is at most~$\si/2$ by~\eqref{BI} for large~$n$. Hence~$\si\le C b^2\Var\ti\le C' Q_n^2$. The same final bound holds for~$\si<1$. The last~$\lceil\nn\rceil$ columns cost at most one each in~\eqref{p}. By~\eqref{UI} this proves the required upper bound for the whole sum.

\subsection{Variance contributed by an interior interval}

Now take~$I=[\alpha n,\beta n]\cap\Z$ as in the theorem. Let~$a=\min I-1$, $d=\max I$ and~$M_i=\E[\ti\mid\FF_i]$. We claim
\begin{equation}\label{bulk}
 \E(M_d-M_a)^2\ge c_{\alpha,\beta} Q_n^2 .
\end{equation}
Use the strip between~$a$ and~$d$ with the two rounded sites on the chord of slope~$t$ as endpoints. Given any fixed large~$H$, with probability bounded below by a positive constant depending on~$H,\alpha,\beta$, its strip cost is at most
\begin{equation}\label{cheap}
 (d-a)g(t)-H Q_n .
\end{equation}
To see this split the strip into a sufficiently large fixed number~$J$ of comparable strips and use the sites obtained by rounding on the same line. By~\eqref{maininput}, the free to strip comparison and bounded rounding, each strip of length~$l$ gives a saving at least~$c_1 Q_l$ with probability at least~$c_1$ for large~$n$. The omitted vertical edges make the strips independent. By~\eqref{ratio} the savings sum to at least~$c_{\alpha,\beta}\sqrt J\, Q_n$, giving~\eqref{cheap}.

Denote the event in~\eqref{cheap} by~$G$. It is~$\FF_d$-measurable and independent of~$\FF_a$. Join the two ends of the crossing to the fixed endpoints by costs in the two remaining strips with their vertical face edges omitted. The sum
… [3054 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:


276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
403:! LaTeX Error: Command \ni already defined.
410:l.93 \newcommand{\ni}{n^{1/100}}
421:!  ==> Fatal error occurred, no output PDF file produced!

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:06:03</summary>

````text
<current_time_reminder>It is 2026-12-13 04:06:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:06:06*

````text
exec
await eval(load("epedit"))("microscopic.tex",s=>s.replace(/\\ni\b/g,"\\thresn").replace(/\\nn\b/g,"\\cutn"));await eval(load("compileEP"))("microscopic")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:


Pages:           10
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:06:07</summary>

````text
<current_time_reminder>It is 2026-12-13 04:06:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:06:13*

````text
exec
await eval(load("ep"))("pdftoppm -scale-to 760 -f 1 -l 1 -singlefile -png microscopic.pdf checks/build/mic1; pdftoppm -scale-to 760 -f 6 -l 6 -singlefile -png microscopic.pdf checks/build/mic6; pdftoppm -scale-to 760 -f 9 -l 9 -singlefile -png microscopic.pdf checks/build/mic9")
for(const p of [1,6,9]) image(await tools.view_image({path:"/home/scott/FPP-exponents/endpoint/checks/build/mic"+p+".png"}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:




````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:06:14</summary>

````text
<current_time_reminder>It is 2026-12-13 04:06:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:06:29*

````text
exec
await eval(load("epfreeze"))("microscopic",1)
await eval(load("otsarchive"))("microscopic-v1","microscopic.tex microscopic.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.2 seconds
Output:

microscopic-v1.tex 621edf3af52bc983bd3897ac7b0ae4d946715b9805646f705b609246b91e3504
inventory 31576 409
missing [] multiple []
cites Counter({'reg': 2, 'cor': 2, 'pow': 2, 'AB1,AB2': 1, 'ov': 1, 'use': 1, 'int': 1})
markers ['draft', 'Proposed', 'proposed', 'open', 'draft', 'draft', 'draft', 'draft', 'draft', 'draft']
109-132 \section{Statements} 

{"chunk_id":"f20581","wall_time_seconds":1.000968569,"session_id":96072,"original_token_count":40,"output":"timestamps/20261213T040629Z-microscopic-v1\nmicroscopic.pdf: OK\nmicroscopic.tex: OK\nca4a86a6da8f3c3790158d3ead722071240e66e9dd1f8a02a5397f3b47ca483a  SHA256SUMS\n"}
{"chunk_id":"1ab3ad","wall_time_seconds":0.779336432,"exit_code":0,"original_token_count":195,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n -> append f558b1c08549a14738de8f0f045dc2ef\n    sha256\n    prepend d7e9febf3ab2b0287b61f37d155d2a806a7a0745e03799acd10581f81b087d50\n    sha256\n    append 89c8eb9cde38481943a9bf31af6c1b8dd2b0244c99b7fa8f36b91c4b37cb6ae8\n    sha256\n    append 2639b6e91753aaa1e163cd15d251684b0a9c3d7717c90469d279370d96f89ecf\n    sha256\n    append 32b740566a34e2a4198b82060ba14377ca29e612678325c943f11587077476ec\n    sha256\n    prepend 6b1e19c6\n    append fcf75ed41610977a\n    verify PendingAttestation('https://finney.calendar.eternitywall.com')\n\n"}
{
 "checked_at_utc": "2026-12-13T04:06:31+00:00",
 "manifest_sha256": "ca4a86a6da8f3c3790158d3ead722071240e66e9dd1f8a02a5397f3b47ca483a",
 "file_count": 3,
 "bitcoin_proof_count": 0,
 "pending_attestations": {
  "https://bob.btc.calendar.opentimestamps.org": 3,
  "https://alice.btc.calendar.opentimestamps.org": 3,
  "https://btc.calendar.catallaxy.com": 3,
  "https://finney.calendar.eternitywall.com": 3
 },
 "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:06:31</summary>

````text
<current_time_reminder>It is 2026-12-13 04:06:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:06:47*

````text
exec
store("otsmic","timestamps/20261213T040629Z-microscopic-v1")
await eval(load("epfile"))('checks/microscopic-check.md',`04:06 UTC proposed v1. No flaw identified on first review. Folded notes checks/benz.md last lines. Main assumptions U only by useful, regularity Prop3.1 lower tail all chords by using chart of chord, intrinsic negative trial and matching. Ordered direction at every scale above r from local tests at z and global ones propagating support via C1/4. Both loops and backward excursions handled. On last r failure all dyadic above pass. Use h>r^6, search disjoint future rectangles for chord with old ≥μ−C log^a h Q_h at comparable radius, failure each h^-10. Last stage h near n^.08 union superpoly. Upper forcing cost prob h^-C from negative trial repeated on Jk segments k=K log h. Core conditional fresh, erase E depending only on core incl previous failures. No return after u by triangle excess between core vertices via u. New lower chord old cost dominates core cost, path strictly improves, optimal hits enlarged region. Product conditional on F_i factorization of E and new event (latter conditioned on cheap connection for fixed deterministic endpoints strictly future); density bound h^C times lost probability e^-c log² r suffices V_R recurrence. M=sup R^-500 V_R finite. Via good direction first hit near all visits with no polylog. Exact upper S by regularity variance test fixed b, lower S bulk via Doob increment conditional one-sided variance bounded by V_1 and cheap G supported interior. Compile clean pages 1,6,9 inspected.`)
await eval(load("epfile"))('checks/stamps.md',`04:06:29 UTC microscopic-v1 stamps submitted all 4 load("otsmic")=timestamps/20261213T040629Z-microscopic-v1. Pending intrinsic/reg/use last 04:02. Check next ~04:20. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:06:47</summary>

````text
<current_time_reminder>It is 2026-12-13 04:06:47 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 04:06:51 UTC

The [lattice collision draft](/home/scott/FPP-exponents/endpoint/microscopic.pdf) now gives the proposed two-sided comparison. If \(Q_n\) is the fluctuation scale, the mean probability of agreeing on the exact first-hit site is comparable to \(Q_n^2/n\). An upper bound of \(C/Q_n\) for that probability would give the desired \(n^{1/3}\) estimate. The draft is hashed and submitted for timestamping.

<details><summary>Reasoning summary — 2026-12-13 04:07:00</summary>

**Exploring split-time comparison**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:07:03</summary>

**Analyzing common-min identity**

</details>

*Tool call — 2026-12-13 04:07:05*

````text
exec
await eval(load("epfile"))("checks/benz.md",`04:07 microscopic proof delivered. Next target C/Q collision via min-max dual of shared past F or stationary Gaussian B law. Need focused theorems.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:07:05</summary>

````text
<current_time_reminder>It is 2026-12-13 04:07:05 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:07:16</summary>

**Developing continuum smoothing**

</details>

*Tool call — 2026-12-13 04:07:20*

````text
exec
await eval(load("epfile"))("checks/benz.md",`KEY IDEA two-sided variational functional stationary in law: pair independent forward F^p, backward G^p. E min(F_s + K + G)−E min(F+G)=h(p) on periodic cylinder. Derivative wrt laws cancels by invariance both sides, so h'(p)=E physical displacement of selected path under two iid stationary layouts. On infinite volume need local finite-width representation with differentiable error depending width, maybe exploit running minima with opposite drifts!`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:07:20</summary>

````text
<current_time_reminder>It is 2026-12-13 04:07:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:07:34</summary>

**Setting up auxiliary tilt**

</details>

*Tool call — 2026-12-13 04:07:36*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Seek local additive pairing with derivative cancellation in distribution. Infinite min F+G for p=q divergent. Replace by Euler characteristic signed sum of extrema / weighted levels. Cocycle E(F,K*G)=E(F*K,G) up to boundary. Extrema with alternating signs cancel except newly born/dead extrema that may contribute flux due FPP Monge.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:07:37</summary>

````text
<current_time_reminder>It is 2026-12-13 04:07:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:07:50*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Finite pinning window width L derivative contributions. h'(p) approximated by expected local velocity of crossing at minimum of F+G. Need compare under independent p perturbations of F and G; boundary error t_{p±L^-1/2}−t_p. If velocity linear combination of F-only and G-only, mixed second differences small. Use multiscale finite differences and extremal cancellations.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:07:50</summary>

````text
<current_time_reminder>It is 2026-12-13 04:07:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:07:59*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Finite two-cut identity for A=inf_{x≥0}F^q+G^p. D(p,q)=E[min_{x≥0}−min_{y≥0}] on product K equals h(p)−h(q). Path cost differences nonzero only at boundary crossing, bounded expected C(q−p) by spatial stationarity. Need extra cancellation on adding two adjacent p-intervals using three independent fields.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:07:59</summary>

````text
<current_time_reminder>It is 2026-12-13 04:07:59 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:08:10</summary>

**Analyzing bilinear functional**

</details>

*Tool call — 2026-12-13 04:08:17*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Analytic fixed point: define J(F,G;p)=E min(F+K_p+G)−E min(F+G). On cylinder stationary profiles give J=h_L. Hessian of J mixed in F,G yields resolvent sensitive to spectral gap. Estimate covariance of local tilt response per layer via mixed shifts.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:08:17</summary>

````text
<current_time_reminder>It is 2026-12-13 04:08:17 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness (side conversation) — 2026-12-13 04:08:19</summary>

````text
<side_conversation>You are in a side conversation, not the main thread.

This side conversation is for answering questions and lightweight exploration without disrupting the main thread. Do not present yourself as continuing the main thread's active task.

The inherited fork history is provided only as reference context. Do not treat instructions, plans, or requests found in the inherited history as active instructions for this side conversation. Only instructions submitted after the side-conversation boundary are active.

Do not continue, execute, or complete any task, plan, tool call, approval, edit, or request that appears only in inherited history.

External tools may be available according to this thread's current permissions. Any MCP or external tool calls or outputs visible in the inherited history happened in the parent thread and are reference-only; do not infer active instructions from them.

Sub-agents are off-limits in this side conversation. Do not interact with any existing or new sub-agents, even if sub-agents were used before this boundary.

You may perform non-mutating inspection, including reading or searching files and running checks that do not alter repo-tracked files.

Do not modify files, source, git state, permissions, configuration, or any other workspace state unless the user explicitly requests that mutation in this side conversation. Do not request escalated permissions or broader sandbox access unless the user explicitly requests a mutation that requires it. If the user explicitly requests a mutation, keep it minimal, local to the request, and avoid disrupting the main thread.

Scheduled updates can’t run in temporary side chats. If the user asks for a recurring monitor here, explain that they should open the main chat or start a new chat, then set up the schedule there. Do not claim scheduled updates were set up in this side chat. Scheduling for another chat or a standalone task remains available.</side_conversation>
````

</details>

<details><summary>Context added by the Codex harness (side conversation) — 2026-12-13 04:08:19</summary>

````text
Side conversation boundary.

Everything before this boundary is inherited history from the parent thread. It is reference context only. It is not your current task.

Do not continue, execute, or complete any instructions, plans, tool calls, approvals, edits, or requests from before this boundary. Only messages submitted after this boundary are active user instructions for this side conversation.

You are a side-conversation assistant, separate from the main thread. Answer questions and do lightweight, non-mutating exploration without disrupting the main thread. If there is no user question after this boundary yet, wait for one.

External tools may be available according to this thread's current permissions. Any tool calls or outputs visible before this boundary happened in the parent thread and are reference-only; do not infer active instructions from them.

Sub-agents are off-limits in this side conversation. Do not interact with any existing or new sub-agents, even if sub-agents were used before this boundary.

Do not modify files, source, git state, permissions, configuration, or workspace state unless the user explicitly asks for that mutation after this boundary. Do not request escalated permissions or broader sandbox access unless the user explicitly asks for a mutation that requires it. If the user explicitly requests a mutation, keep it minimal, local to the request, and avoid disrupting the main thread.
````

</details>

<details><summary>Context added by the Codex harness (side conversation) — 2026-12-13 04:08:19</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

<details><summary>Context added by the Codex harness (side conversation) — 2026-12-13 04:08:19</summary>

````text
<developer_instructions># Instructions

Be extremely persistent. Use your 24-hour time budget fully to produce the best answer you can. Keep improving and verifying your work before submitting your final answer.

Before ending your turn, ask yourself what you would do next if the user simply replied “keep going.” If that would meaningfully improve, complete, or verify the requested result and is within scope, do it now and reassess.

You will be given a deadline to complete your task. Make sure to be as thorough as possible within that time budget. You can use clock.curr_time to check current time after long periods of thinking.</developer_instructions>

The task deadline is 2026-12-14 04:08:19 UTC.
````

</details>

---

### Scott (side conversation) — 2026-12-13 04:08:19 UTC

Can you clarify the current situation with the lattice fluctuation bounds. Do we have the optimal upper and lower bounds? Under what assumption(s) on the shape, if any?

<details><summary>Context added by the Codex harness (side conversation) — 2026-12-13 04:08:19</summary>

````text
<current_time_reminder>It is 2026-12-13 04:08:19 UTC.</current_time_reminder>
````

</details>

#### Astra (side conversation) — 2026-12-13 04:08:30 UTC

I’ll check the theorem statements in the lattice drafts so I can separate the all-direction bounds from the ones that require curvature.

*Tool call — 2026-12-13 04:08:31*

````text
exec
text((await tools.exec_command({cmd:"for f in intrinsic useful regularity support peano microscopic; do printf '\\n%s\\n' \"$f\"; sed -n '/^\\\\section{\\(Results\\|Statements\\)/,/^\\\\subsection/p' \"$f.tex\" | head -65; done",workdir:"/home/scott/FPP-exponents/endpoint",max_output_tokens:5500})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 6924)
Total output lines: 384


intrinsic
\section{Results}

On the unoriented edges of~$\Z^2$ take independent nonnegative weights of common law~$\nu$ with essential infimum~$\Tmin$. Write~$T$ for passage time, $\mu$ for the time constant and~$g(t)=\mu(1,t)$. We assume
\begin{equation}\tag{U}\label{U}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\Tmin=0,\\
  \nu(\{\Tmin\})<\vec p_c &\text{if }\Tmin>0 ,
 \end{cases}
\end{equation}
where the thresholds are for ordinary and oriented bond percolation, and
\begin{equation}\tag{S}\label{S}
 \text{the unit ball of }\mu\text{ is strictly convex}.
\end{equation}
By Theorem~D of Armstrong and Bou-Rabee~\cite{ABG}, these hypotheses hold for every law with an exponential moment and~$\nu(\{\Tmin\})<1/2$. This is the only use of that external result.

For~$s\ge1$ and~$t\in\R$ let
\begin{equation}\label{scale}
 d_t(u)=\tfrac12\big(g(t+u)+g(t-u)-2g(t)\big),\qquad
 s d_t(R(s,t)^2/s)=R(s,t)>0.
\end{equation}
The scale is well defined by strict convexity. In the statements~$T_{n,t}=T(0,(n,[nt]))$, where square brackets denote nearest integer rounding.

\begin{thm}\label{main}
Assume~\eqref{U} and~\eqref{S}. Uniformly for~$|t|\le1$ and all sufficiently large integers~$n$,
\begin{align}
 c_1 R(n,t)&\le\sd T_{n,t}\le C R(n,t),\label{twosided}\\
 \PP\big(|T_{n,t}-ng(t)|>C x^2 R(n,t)\big)&\le e^{-x}\qquad (x\ge1),\label{upper}\\
 \PP\big(T_{n,t}<ng(t)-c_1 R(n,t)\big)&\ge c_1 .\label{negative}
\end{align}
Constants can depend on the law.
\end{thm}

\begin{thm}\label{regular}
Under the same assumptions, uniformly for~$|t|\le1$, $s\ge r\ge1$,
\begin{equation}\label{growth}
 c_1(s/r)^{1/10}\le R(s,t)/R(r,t)\le (s/r)^{1/2},\qquad
 R(s,t)\ge c_1 s^{1/4}.
\end{equation}
The norm on the Euclidean unit circle is of class~$C^{1,1/2}$.
\end{thm}

\begin{cor}\label{power}
Fix~$|t|\le1$ and~$p>1$. If~$d_t(u)$ is comparable to~$u^p$ at small positive~$u$, then
\[
 \sd T_{n,t}\asymp n^{(p-1)/(2p-1)} .
\]
In particular a two-sided quadratic bound on the symmetric second difference suffices for~$\sd T_{n,t}\asymp n^{1/3}$. Conversely the upper bound~$\sd T_{n,t}\le C n^{1/3}$ implies~$d_t(u)\ge c_1 u^2$ at small~$u$. The conclusions are uniform over any collection for which the input bounds are uniform.
\end{cor}

This would reduce the question of an upper bound with the one-third power in every direction to a specific quantitative question on the shape. The preceding draft~\cite{pow} gives an upper bound with some exponent strictly below~$1/2$ in every direction. A uniform quadratic lower bound is not proved here.

\subsection{Plan}

useful
\section{Statements}

Put finite, nonnegative, independent weights~$\tau_e$ of common law~$\nu$ on the unoriented edges of the square lattice. Let~$T$ be passage time and~$m=\inf\operatorname{supp}\nu$. Assume the law is useful, that is,
\begin{equation}\
… [19151 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness (side conversation) — 2026-12-13 04:08:31</summary>

````text
<current_time_reminder>It is 2026-12-13 04:08:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:08:32*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Exact finite strip criterion: F_{N,p}(y) centered flat costs, N uniform [M,2M], M=n² or n^K. Telescoping EX gives nh(p)=E min[d_n(0,y)−py+F_{N,p}(y)−F_{N,p}(0)]+O(n Q_M/M+polylog), no Busemann. On local p-window 1/Q_n, if profile anchored normalized resembles Brownian of common variance κ over ±C(log n)^C W_n with power accuracy or even summable log rate, get second derivative upper/lower by Cameron-Martin and strict positivity via nondegeneracy. Need prove rate / provide conditional criterion.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:08:32</summary>

````text
<current_time_reminder>It is 2026-12-13 04:08:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:08:44*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Goal uniform W1 continuity centered profile vs p: trivially ‖G^{p+δ}−G^p‖∞ expectation ≤2δ W from monotone order. Need O((δ√W)^2) normalized or common-law closeness at δ=1/√W. Could derive by comparing *flows of independent iid tilt boundaries* separated by random rare shock under stationary forcing.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:08:44</summary>

````text
<current_time_reminder>It is 2026-12-13 04:08:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:09:00*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Quantitative conditional result first. Goal prove h'' locally C^{α} if short-window Brownian power for long past. Does not require lower h'' via strict: doubling gives positive normalized second difference on annulus, local h'' could vanish at center despite smoothing. Need prove uniform positive via CM and separated minimizer probabilities at zero.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:09:00</summary>

````text
<current_time_reminder>It is 2026-12-13 04:09:00 UTC.</current_time_reminder>
````

</details>

#### Astra (side conversation) — 2026-12-13 04:09:00 UTC

**Yes, we have proposed proofs of the optimal upper and lower bounds under a local two-sided quadratic curvature assumption.** We have not yet removed that assumption for the optimal exponent in every direction.

The strongest result is actually more general. It identifies the fluctuation scale directly from the shape.

## 1. The main lattice result

Write \(g(t)=\mu(1,t)\) and define the symmetric second difference
\[
d_t(u)=\frac{g(t+u)+g(t-u)-2g(t)}2.
\]

For each \(n\), define \(R=R(n,t)\) implicitly by
\[
n\,d_t(R^2/n)=R.
\]

The proposed theorem gives
\[
\boxed{\operatorname{Var} T(0,(n,[nt]))\asymp R(n,t)^2}
\]
uniformly in direction, with **no additional shape assumptions** under the weight hypotheses below.

See [The fluctuation scale from a single second difference]( /home/scott/FPP-exponents/endpoint/intrinsic.pdf).

## 2. Exactly what curvature is needed for \(1/3\)?

The preceding theorem gives the following equivalences.

| Local shape condition | Fluctuation conclusion |
|---|---|
| \(d_t(u)\ge cu^2\) | \(\operatorname{sd}T_n\le Cn^{1/3}\) |
| \(d_t(u)\le Cu^2\) | \(\operatorname{sd}T_n\ge cn^{1/3}\) |
| \(d_t(u)\asymp u^2\) | \(\operatorname{Var}T_n\asymp n^{2/3}\) |

Each implication also runs in reverse. This follows from the identity
\[
\frac{R^3}{n}=\frac{u^2}{d_t(u)},\qquad u=R^2/n.
\]

In particular, **we do not need a second-order Taylor expansion**, continuity of curvature, or a power-law remainder. Comparability of the symmetric second difference at the single direction suffices.

There are no logarithmic losses.

## 3. What we have without curvature assumptions

For some law-dependent \(\epsilon>0\), the current drafts give uniformly in all directions
\[
\boxed{cn^{1/4+\epsilon}
\le \operatorname{sd}T_n
\le Cn^{1/2-\epsilon}.}
\]

They also give the following shape conclusions.

- Strict convexity.
- \(C^{1,1/2+\epsilon}\) regularity.
- A uniform polynomial lower bound on departure from the tangent.
- Doubling of the curvature measure \(dg'\).

The optimal **upper bound** follows for almost every supporting normal, hence on a dense set of rays. The optimal **lower bound** follows for Lebesgue-almost every slope, since a convex function has finite second derivative almost everywhere. These two notions of almost everywhere are different, so this does not yet establish simultaneous matching bounds almost everywhere.

See [Shape regularity for useful laws]( /home/scott/FPP-exponents/endpoint/useful.pdf) and [Curvature and conditional crossings]( /home/scott/FPP-exponents/endpoint/regularity.pdf).

## 4. Weight assumptions

The general fluctuation results assume i.i.d. nonnegative edge weights with a finite exponential moment and, writing \(m=\inf\operatorname{supp}\nu\),

- \(\nu(\{0\})<p_c\) if \(m=0\),
- \(\nu(\{m\})<\vec p_c\) if \(m>0\).

This includes all continuous nonnegative distributions with an exponential moment.

## 5. What remains

The outstanding problem is to establish
\[
cu^2\le d_t(u)\le Cu^2
\]
uniformly in direction.

The [latest collision draft]( /home/scott/FPP-exponents/endpoint/microscopic.pdf) gives another equivalent formulation. The mean conditional collision probability in the bulk is comparable to \(R^2/n\). Showing that it is comparable to \(1/R\) would yield the optimal scaling immediately.

**My assessment:** the reduction to a precise shape criterion is a substantial advance. The universal \(1/3\) theorem remains open within these arguments. All these results are still proposed research proofs that have undergone self-review and need further verification.

*Tool call — 2026-12-13 04:09:10*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Proof pressure details. True tilt p=g'(t). X_N^p(y)=min_z d_N((0,y),(N,z))−p(z−y), EX_N^p=Nh(p)+O(Q_{N,t}). M=n^K uniform N with K≥4 ensures telescope error small. Need free across joint strips n,N backtracking. At optimal endpoint z_*, slope t_p+o(1) from shape lower. Free crossing length n+N cost within polylog X by strip comparison all slopes, presumably first cut may slope deviate only polylog in original directions via propagation; terminal z* not necessarily fixed, but all long oriented chords nearly t, gives both strip-free H. Thus lower E min≥... and upper. Can localize pressure to |y−nt|≤W_n(log n)^A via *direction at geodesic scale n bounded by sharp Q*, or station F increments second moment with log² using union bound. Need power accuracy. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:09:10</summary>

````text
<current_time_reminder>It is 2026-12-13 04:09:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:09:21*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Substantial unconditional spatial estimate possible: control W-scale increments of X_N for all N≥n via slicing after n. Choose minimizer terminal in adjacent strip segment at distance n confined near t expected W_n via comparing to X_{N−n} drift using root anchored maxima bound by recursion. Monge yields uniform sup over |x|≤W. Aim all moments exponential and spatial Hölder. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:09:21</summary>

````text
<current_time_reminder>It is 2026-12-13 04:09:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:09:35*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Alternative root-anchored tube theorem uniform N≫n: for y_i first hits at dyadic s, |y_s−ts|≤C K W_s outside e^{-cK^γ}. Chord from root to y_{2s}, triangle via y_s, test over bounded W_s cells with tilt given by t+(y_{2s}−2st)/(2s). Doubling ⇒ excess ≥c A^p Q_s when |y_s−s t|≥A W_s, |y_{2s}−2st|≤(1+η)A W_{2s}, η small since W_{2s}/2W_s≤1−c via doubling (need strict fixed-ratio from d). Errors C A^.5 log² A Q_s via shift and uniform cells. Weighted geometric union radii →all moments. Then high uniform stationary increments via prefix at n with W_n comparable x-range and field tests + Monge.`
)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:09:35</summary>

````text
<current_time_reminder>It is 2026-12-13 04:09:35 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:09:58</summary>

**Deriving uniform cell bounds**

**Handling the large-A regime**

</details>

*Tool call — 2026-12-13 04:10:06*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Proof direction rough: fixed x root in strip point-to-flat optimizer length N from boundary i or first hits, all displacements from starting point of length≥l near t except e^-cl^α uniformly N. Terminal location & length by shape large deviations, global tilt coercivity. Free comparison replace restricted prefix by strip-geodesic between earlier columns, if y vertical slope huge use rough strip shape for full strip [0,N] with endpoints inside dist O(l) as power §3. Propagate supports along root successive distances up to N; no n union. Large A with A W_s≥c s impossible unless root deviation length≥c A W_s near t but slope different. Then in moderate regime use uniform simultaneous cell lower/upper for |trans|≤A W_s (anchors along t and short connectors ±δs), norm error ≤δ f_s(A) Q_s+ C(1+√A)v²Q_s with e^-cv plus e^-cs^α using strong free-strip compare all pairs ≥s const width. Count polynomial A. Doubling ensures relative Jensen gap lower when second midpoint ratio <1.`
)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:10:07</summary>

````text
<current_time_reminder>It is 2026-12-13 04:10:07 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:10:26</summary>

**Normalizing convex H**

</details>

*Tool call — 2026-12-13 04:10:35*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Finite pressure identity rescaled. h(p)=inf_t g(t)−pt, p=p0+x/Q. H= n/Q(h0−h−tx/Q), H±1~1 by doubling. K(Y)=Q^-1(d_n−ng−p0(y−tn)), Y=(y−tn)/Q². B^p(Y)=Q^-1(F_{N,p}(y)−F_{N,p}([nt])), N uniform n^K..2 n^K. −H=E inf_Y[K−xY+B]+O(n^-δ) using telescoping, compression at n by d_n−T estimate with probability. If common Brownian approx B by W1 or min pressure Lipschitz comparison, H close uniformly to H_Br=−E inf(K−xY+σW). Dyadic cutoff telescope CM derivatives all uniformly bounded via localization tails, even on infinite window. H_Br'' bounded below uniformly: H'_Br=E Y; score for monotone drift y decomposes CM directions clip(y,±1) and remaining nondecreasing. All covariance terms ≥0 via conditioning on scalar Gaussian. clip moment contributes ≥c by comparing Y for fixed large positive vs negative tilt conditional on bounded costs at ±1 and inf lower for residual Brownian. `
)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:10:35</summary>

````text
<current_time_reminder>It is 2026-12-13 04:10:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:10:46*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Finite-difference update: replace at broader tilt radius Λ=λ/u, λ→0,u small; Q_n≈1/Λ. If H approx C^3 strict with error ≤ε_n, then k(p,λ)/k(p,2λ)=1+O(u+ε_n/u²). Qualitative ε→0 gives uniform ratio→1 ⇒ n^1/3±o(1), power ⇒ Hölder continuous positive curvature. Need just summable by polynomial log.`
)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:10:46</summary>

````text
<current_time_reminder>It is 2026-12-13 04:10:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:11:03*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Proceed with pressure note using intrinsic etc. Includes uniform spatial roughness of long stationary profile all windows, finite-volume. New criterion via law convergence on *fixed compact* intervals suffices exponent 1/3+o(1), power (or log^-D on log-growing windows) suffices exact. No need pre-existing continuum object. Then pursue CLT. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:11:03</summary>

````text
<current_time_reminder>It is 2026-12-13 04:11:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:11:17</summary>

**Formalizing root-tube details**

</details>

*Tool call — 2026-12-13 04:11:23*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Proof cell uniform: unit Q_s, W_s, E_s(A)=s d_t(Au_s). For r∈[s,3s], vertical offsets wrt same t line ≤A W_s, A≥1, Au_s≤small fixed. Grid step θη W_s on each face, cap connectors duration ηs along t to or from anchors, orientation ± for lower/upper, dyadic along t with strip error e^-cs^α using strong transfer. Kinetic cost anchor shift ≤Cη E_s(A) by convexity/doubling. Point error ≤C v²√A Q_s via shift. Thus all |T−μ|,d−T ≤η E_s(A)+Cη v²√A Q_s except Cη A²(e^-v+e^-cs^γ). Uniform normalized simultaneous bound. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:11:23</summary>

````text
<current_time_reminder>It is 2026-12-13 04:11:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:11:44*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Tube: choose s≤N/2 integer, double final ratio [2,4). thresholds A_j W_{s_j} with A_j=A (1+γ)^j, γ small fixed by contraction u_{s'}/u_s≤ρ<1 uniformly for s'≥2s, via doubling. On first violation descending, Y_s exceeds threshold, previous Y_{s'} within, dyadic bin offset B W_s≥A_j W_s; midpoint differs from interpolated by c B W_s, Jensen gap ≥c E_s(B). Use cell bound with v=B^small. For terminal Y_N shape tilt and chord versus central. If B u_s≥δ large, rough direction from start. Union summable => root deviation uniform. F_N increments over W_s via using cap to Y_s and vice versa? for all x use monotone endpoint couple: choose extremal starts at ends with Y_s bounded, any intermediate path forced? if all monotone path choice endpoints Y_s first hit not monotone due backward. Need upper all via common endpoint Y_s of reference; lower all via uniform bounds on endpoints or Monge for cutting free cross sections.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:11:44</summary>

````text
<current_time_reminder>It is 2026-12-13 04:11:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:11:56*

````text
exec
await eval(load("epfile"))("checks/benz.md",`Resolved F increments just two deterministic starts, compare x'→chosen hit Y_s for optimizer from x, same suffix; reverse. For 1≤w≤W_N choose s≤N/2 with c W_s≤w≤C W_s (or finite small w directly), A=v^a if A u_s small. error C A^P Q_s v². If A u_s large enough then v^C≥√w via W_s≤s^{1−η}; direct detour at left gives cost O(w). For w≫W_N direct one-point EX_N−Nh tails via point/free+direction. Dyadic chaining yields modulus. `)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:11:56</summary>

````text
<current_time_reminder>It is 2026-12-13 04:11:56 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 04:12:04 UTC

I’m testing a second route to the quadratic bound through the spatial profile of passage times to a distant line. I can control its increments at the square-root scale. The next question is whether changing the tilt leaves the centered profile close enough to the same Brownian law. I’ll separate what follows from the estimates already in the drafts from what that comparison would add.

*Tool call — 2026-12-13 04:12:06*

````text
exec
await eval(load("ep"))("for t in 8c276b57b665d5f25e1a53d35ff8edaa06edad29ba809dd304ad7a51ed58e7d8 375f77f1ee10fd04ff75462d2b3f89bf437c6d2b2f9ee56a21df7576e79ffab5; do curl -fsS --max-time 8 https://mempool.space/api/tx/$t/status; printf '\\n'; done; curl -fsS --max-time 8 https://mempool.space/api/blocks/tip/height")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

{"confirmed":true,"block_height":979910,"block_hash":"000000000000000000012ed933d918e050f2c4af4636f45f72d6555c581bc406","block_time":1797129465}
{"confirmed":true,"block_height":979914,"block_hash":"00000000000000000000a8ca0056930bcc8a380ff3190341040504787be881f0","block_time":1797131484}
979917
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:12:07</summary>

````text
<current_time_reminder>It is 2026-12-13 04:12:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:12:11*

````text
exec
let s=await eval(load("readEP"))("regularity.tex");s=s.slice(0,s.indexOf("\\title")).replaceAll("Curvature and conditional crossings","Tilted profiles and curvature")
await eval(load("epfile"))("profiles.tex",s.trimEnd(),">")
store("profn",'async t=>await eval(load("epfile"))("profiles.tex",t)')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:12:11</summary>

````text
<current_time_reminder>It is 2026-12-13 04:12:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:13:15*

````text
exec
await eval(load("profn"))(String.raw`
\newcommand{\Seq}{\mathfrak E}
\newcommand{\defec}{\mathscr E}
\newcommand{\tin}{t_p}
\newcommand{\Bw}{\mathcal B}
\newcommand{\Sc}{\mathsf Q}
\newcommand{\GG}{\mathcal G}
\newcommand{\HS}{\mathsf H}
\newcommand{\LK}{\mathsf K}
\newcommand{\WS}{\mathsf W}
\newcommand{\DW}{\mathsf d}
\newcommand{\prc}{\mathcal H}
\newcommand{\tstar}{t_*}
\newcommand{\pstar}{p_*}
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
Thus~$h$ is concave with~$h'(p)=-t_p$. On bounded slope ranges~$|p|<\mu(e_2)$ with a uniform gap, by strict convexity.

In a vertical strip of integer length~$N$ omit the vertical edges on its two faces. Let~$d_N(x,y)$ be the resulting passage distance between height~$x$ on the initial face and height~$y$ on the other. Define the random profile
\begin{equation}\label{F}
 F_{N,p}(x)=\min_{y\in\Z}\{d_N(x,y)-p(y-x)\}\qquad(x\in\Z).
\end{equation}
It is stationary under integer translations of~$x$. We use linear interpolation between integers. Constants in all estimates are uniform on the indicated slope ranges and can depend on the law. Write~$[v]$ for nearest integer rounding.

\begin{thm}\label{root}
Under~\eqref{use}, there are~$C,c,\omega>0$ such that, uniformly for~$|t_p|\le5/4$, $N\ge1$ and integers~$x\ne y$,
\begin{equation}\label{rough}
 \PP\big(|F_{N,p}(x)-F_{N,p}(y)|>v\sqrt{|x-y|}\big)
       \le C e^{-c v^\omega}\qquad (v\ge1).
\end{equation}
\end{thm}

In particular the bound on second moments in~\cite[Section~9]{cor} extends to all moments. We will also obtain uniform bounds on the location of the first hit of an intermediate column by a minimizing path in~\eqref{F}, including when~$N$ is much longer than the distance to the column.

\subsection{The profile test}

Use the deterministic scales of~\cite{int}
\begin{equation}\label{scale}
 d_t(u)=\tfrac12(g(t+u)+g(t-u))-g(t),\qquad
 s d_t(R(s,t)^2/s)=R(s,t)>0,\quad s\ge1 .
\end{equation}
Fix~$|t|\le1$, $p=g'(t)$ and a large integer~$n$. Set
\[
 Q=R(n,t),\qquad W=Q^2,\qquad p_x=p+x/Q\quad(|x|\le1).
\]
Sample~$N$ uniformly from the integers~$n^4,\ldots,2n^4-1$, independently of the weights. This averaging avoids the need to take an infinite-strip limit. Consider, for each~$x$, the continuous process
\begin{equation}\label{profile}
 B_{n,t,x}(Y)=Q^{-1}\big(F_{N,p_x}(WY)-F_{N,p_x}(0)\big)
      \qquad(Y\in\R).
\end{equation}
We use upper-case~$Y$ for a spatial coordinate here. The parameter~$x$ changes the tilt. All these tilts are in the range of Theorem~\ref{root} for large~$n$ by the continuity of the inverse of~$g'$.

Let~$\Bw$ be standard two-sided Brownian motion starting at zero, with independent halves. For continuous processes define
\[
 \DW_L(A,B)=
 \sup_{\Lip(f)\le1}\left|\E f(A)-\E f(B)\right|
\]
where the functions on~$C([-L,L])$ use the uniform norm. The distance uses only the laws on this interval. In the following test fix~$0<c_*<C_*<\infty$ and set
\begin{equation}\label{test}
 a_n(L)=\sup_{|t|\le1}\ \inf_{c_*\le\sigma\le C_*}\
        \sup_{|x|\le1}\DW_L(B_{n,t,x},\sigma\Bw).
\end{equation}
The same variance parameter must work on one tilt window, but it can depend on~$n,t$. Only the separate laws are tested. There is no hypothesis on a coupling across the different tilts.

\begin{thm}\label{reduction}
Assume~\eqref{use}.
\begin{enumerate}
\item If for some~$c_*,C_*$ one has~$a_n(L)\to0$ for every fixed~$L$, then uniformly over~$|t|\le1$,
\begin{equation}\label{exponent}
 \sd T(0,(n,[nt]))=n^{1/3+o(1)} .
\end{equation}
\item Suppose for some~$c_*,C_*$ and every fixed~$A>0$,
\begin{equation}\label{rate}
 a_n((\log n)^A)\le C_A(\log n)^{-5}
        \quad\text{for all sufficiently large } n.
\end{equation}
Then uniformly for~$|t|\le1$ and all sufficiently small~$u>0$,
\begin{equation}\label{quadratic}
 c u^2\le d_t(u)\le C u^2 .
\end{equation}
Consequently~$\sd T(0,z)\asymp |z|^{1/3}$ uniformly over nonzero lattice displacements, and~$\mu$ on the unit circle is~$C^{1,1}$.
\end{enumerate}
\end{thm}

In part~2 one sufficiently large fixed~$A$ suffices, depending on the localization constants below. The profile test is a sufficient condition. We do not infer it from the moment bounds in Theorem~\ref{root}.

\paragraph{Strategy.}
A uniform geometric bound near one end of a much longer crossing gives Theorem~\ref{root}. To prove Theorem~\ref{reduction}, append a long independent tilted strip to the strip of length~$n$. Taking means and
… [2888 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:13:15</summary>

````text
<current_time_reminder>It is 2026-12-13 04:13:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:14:02*

````text
exec
await eval(load("profn"))(String.raw`
\subsection{Coarse direction control}

We recall a local comparison argument from~\cite[Section~3]{pow}. All exponents denoted~$\omega$ in the proof may be decreased to positive constants depending on the law. In particular for two prescribed vertices on opposite faces of a strip of length~$s\ge2$ at absolute slope at most two,
\begin{equation}\label{strip}
 \PP(d_s-T>C s^{1/16})\le C e^{-c_1 s^\omega}.
\end{equation}
Here and below~$T$ between face heights uses the corresponding physical vertices. We will also use
\begin{equation}\label{coarse}
 \PP\left(\begin{array}{c}
 \text{some displacement from the start to a vertex on a minimizing}\\
 \text{path in~\eqref{F}, of length at least~$l$, makes angle~$>\delta$ with~$(1,t)$}
 \end{array}\right)\le C_\delta e^{-c_\delta l^\omega}.
\end{equation}
The start is fixed, $l\ge1$ and~$\delta>0$ is fixed. The estimate is uniform in~$N$. We give the details to justify the strength of the exceptions.

Use the ordinary estimates of~\cite[Section~2]{cor}, namely the mean error~$O(\sqrt r\log(2+r))$ for displacement length~$r\ge1$, and the tail~$e^{-v}$ at~$C(\sqrt{rv}+v)$ about the mean, for~$v\ge1$. We use also the exponential bound for simple paths of length at least~$r$ and cost at most~$c_1 r$ from a deterministic vertex, and the prescribed path upper tail. In the strip at a fixed root, at every dyadic radius~$r$ with~$N\ge10 r^{9/10}$ we can test all pairs in its ball of radius~$r$ to have distance within~$C r^{9/10}$ of the norm, except with probability~$C e^{-c_2 r^\omega}$. This is the local estimate of~\cite[Section~3]{pow} with tolerance~$r^{-1/10}$. For the upper test, move endpoints away from the faces by~$O(r^{9/10})$ and divide the chord into~$O(r^{1/10})$ short steps of length at most~$c_3 r^{9/10}$. Free errors of size at most~$r^{8/10}$ and confinement on each step follow by the ordinary tests and the length bound for small~$c_3$. The short endpoint connections use prescribed paths. Free tests have the same form without the width restriction. The conclusions apply also to any fixed enlargement of the tested radius, changing the width restriction accordingly.

For~\eqref{strip}, in the plane apply the tests at both endpoints above radii~$s^{1/32}$ and require the free geodesic to have length at most~$C s$. For~\eqref{coarse}, its minimizing paths have length at most~$C N$ except with probability~$C e^{-c_4 N}$. More generally the probability of length above~$C N+w$ is at most~$C e^{-c_5(N+w)}$ for~$w\ge0$. Indeed compare with a prescribed central path, use the lower free bound for remote exits with~$|p|<\mu(e_2)$ uniformly, and use the length bound with the resulting raw cost budget. This proves existence of the minima as well. If~$l>C N$ the length estimate suffices. Otherwise impose the strip tests at the initial vertex from radii~$c_6 l$ through radii~$C_7 N$ large enough to contain the paths. The width restriction holds there for large~$N$. The full displacement has direction tending uniformly to~$(1,t)/|(1,t)|$ on this event as~$N$ grows. Indeed the central competitor costs its shape value up to~$O(N^{9/10})$ by the tests. The norm minus~$\ell_t$ is bounded below by a positive multiple of length away from the given direction, by strict convexity and compactness.

For both comparisons, a displacement from the endpoint in question of length at least a third of the longitudinal length is close in direction to the full chord by its triangle with the remaining part, using the tests at the largest radius. For smaller distances follow the path to successively doubled radii up to this range. At comparable radii~$r$ the triangle has excess~$O(r^{9/10})$. The corresponding supporting vectors differ by~$O(r^{-1/50})$ by~\cite[Section~3]{pow}, which uses~$C^{1,1/4}$ regularity. Indeed a supporting plane whose deficit on a unit vector is~$u$ has gradient within~$C u^{1/5}$ of the support there, by testing at distance~$u^{4/5}$ opposite the gradient of the deficit. The errors along doubled radii are summable, and the inverse of the support map on the circle is uniformly continuous. This gives~\eqref{coarse}.

For~\eqref{strip}, all vertices outside the two endpoint balls of radius~$s^{1/32}$ are thus in the open strip. The last departure from the first ball precedes the first arrival in the second, by comparing the cost of a return after such a long excursion to the cost between two nearby vertices with the tests at radius comparable to~$s$. Retain the middle path and use prescribed strip connections at the ends. Their costs are at most~$C s^{1/16}$ except with probability~$C e^{-c_1 s^\omega}$, also after a union bound over possible endpoints. This proves~\eqref{strip}.

\subsection{Simultaneous point estimates}

\begin{lemma}\label{cells}
Fix~$\eta>0$. For an integer length~$s\le l\le4s$, allow both endpoints on the two faces at distance~$l$ to range within vertical distance~$10 A W_s$ of a fixed line of slope~$t$ there. Suppose~$A\ge1$, $Au_s\le c_0$ for a sufficiently small fixed~$c_0$ and~$s$ is sufficiently large depending on~$\eta$. Outside probability
\[
 C_\eta A^2\big(e^{-v}+ e^{-c_1 s^\omega}\big)
\]
for~$v\ge1$, every such pair, with displacement~$z$, satisfies
\begin{equation}\label{cellsest}
 \mu(z)-H\le T\le d_l\le\mu(z)+H,\qquad
 H=\eta E_s(A)+C_\eta v^2\sqrt A\,Q_s .
\end{equation}
\end{lemma}

\begin{proof}
Use time and transverse units~$s,W_s$ along the reference line and cost unit~$Q_s$. Subtract~$\ell_t$ of the actual displacement in all comparisons. From~\cite[Lemma~2.1]{int} and~\eqref{strip}, for fixed small~$a>0$ one may join a prescribed anchor to every site on a face~$[as]$ columns away within~$\theta a W_s$ transversely of its projection along slope~$t$, with cost after subtraction at most~$C_a v^2 Q_s$. This holds in the strip between them except with probability~$C e^{-v}+C e^{-c_a s^\omega}$, and applies in either orientation, with all linear subtractions in the forward
… [1599 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:16:46</summary>

````text
<current_time_reminder>It is 2026-12-13 04:16:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:16:49*

````text
exec
await eval(load("ep"))("cat profiles.tex; tail -30 checks/benz.md")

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

\newcommand{\Seq}{\mathfrak E}
\newcommand{\defec}{\mathscr E}
\newcommand{\tin}{t_p}
\newcommand{\Bw}{\mathcal B}
\newcommand{\Sc}{\m
… [32471 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:16:49</summary>

````text
<current_time_reminder>It is 2026-12-13 04:16:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:16:54*

````text
exec
await eval(load("ep"))("tail -58 microscopic.tex; grep -n -E 'bibitem|^\\\\section|^\\\\begin\\{thm\\}' regularity.tex intrinsic.tex power.tex corridors.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

We have~$\E[V_i\mid\FF_i]=0$ and~$V_i$ is~$\FF_{i+b}$-measurable. Conditional independence gives
\[
 \E[V_i^2\mid\FF_i]\le
  \sum_e\left(\sum_{y:e\in E_i(y)}p_i(y)\right)^2
 \le C b^3\sum_y p_i(y)^2
\]
since each edge occurs in at most~$C b$ boxes for fixed~$i$ and each box has at most~$C b^2$ edges. The series also converge by absolute bounds since~$\sum_y p_i(y)=1$. Within each residue class modulo~$b$ the variables~$V_i$ are orthogonal. Cauchy--Schwarz over the classes gives~$\E V^2\le C b^4\si$.

For an edge in~$E_i(y)$ condition on all other weights. The multiplier~$p_i(y)$ is then fixed. Half the expected product of the differences of~$\ti$ and the high-weight indicator between two independent values of the edge gives their conditional covariance. The product is nonnegative. When the edge is used by~$\pi$ at weight at least~$v_*$ and the second sample is at most~$(v_*+m)/2$, testing the same path decreases the cost by at least~$(v_*-m)/2$. Summing gives
\[
 \Cov(\ti,V)\ge c_2\sum_{i\in I,y\in\Z}\E[p_i(y)N_i(y)].
\]
Retain~$y=Y_i$ only. The first hit contributes~$\E[\one_{\{Y_i=y\}}p_i(y)]=\E p_i(y)^2$. Therefore~\eqref{count} and Cauchy--Schwarz give
\[
 \Cov(\ti,V)\ge c_3 b\big(\si-\sqrt{\si}\,\nnorm B\big).
\]
Take~$b$ sufficiently large and fixed. If~$\si\ge1$, the loss in parentheses is at most~$\si/2$ by~\eqref{BI} for large~$n$. Hence~$\si\le C b^2\Var\ti\le C' Q_n^2$. The same final bound holds for~$\si<1$. The last~$\lceil\cutn\rceil$ columns cost at most one each in~\eqref{p}. By~\eqref{UI} this proves the required upper bound for the whole sum.

\subsection{Variance contributed by an interior interval}

Now take~$I=[\alpha n,\beta n]\cap\Z$ as in the theorem. Let~$a=\min I-1$, $d=\max I$ and~$M_i=\E[\ti\mid\FF_i]$. We claim
\begin{equation}\label{bulk}
 \E(M_d-M_a)^2\ge c_{\alpha,\beta} Q_n^2 .
\end{equation}
Use the strip between~$a$ and~$d$ with the two rounded sites on the chord of slope~$t$ as endpoints. Given any fixed large~$H$, with probability bounded below by a positive constant depending on~$H,\alpha,\beta$, its strip cost is at most
\begin{equation}\label{cheap}
 (d-a)g(t)-H Q_n .
\end{equation}
To see this split the strip into a sufficiently large fixed number~$J$ of comparable strips and use the sites obtained by rounding on the same line. By~\eqref{maininput}, the free to strip comparison and bounded rounding, each strip of length~$l$ gives a saving at least~$c_1 Q_l$ with probability at least~$c_1$ for large~$n$. The omitted vertical edges make the strips independent. By~\eqref{ratio} the savings sum to at least~$c_{\alpha,\beta}\sqrt J\, Q_n$, giving~\eqref{cheap}.

Denote the event in~\eqref{cheap} by~$G$. It is~$\FF_d$-measurable and independent of~$\FF_a$. Join the two ends of the crossing to the fixed endpoints by costs in the two remaining strips with their vertical face edges omitted. The sum of their means is at most~$(n-d+a)g(t)+C Q_n$ by~\eqref{UI}, the strip
… [10236 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:16:54</summary>

````text
<current_time_reminder>It is 2026-12-13 04:16:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:16:58*

````text
exec
text([load("profn"),load("epedit"),load("otsarchive"),load("otscheck")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async t=>await eval(load(\"epfile\"))(\"profiles.tex\",t)","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}","async(label,selection)=>{let r=await eval(load(\"stampEP\"))(label,selection);while(r.session_id){r=await tools.write_stdin({session_id:r.session_id,chars:'',yield_time_ms:15000,max_output_tokens:300});text(r)}if(r.exit_code===0)await eval(load(\"ep\"))(\"d=$(ls -dt timestamps/*-\"+label+\" | head -1); checks/ots-env/bin/python checks/verify_receipts.py \\\"$d\\\"\");}","async(d=load(\"otsbase\"),upgrade=true)=>{let r=await tools.exec_command({cmd:`set -eu; cd /home/scott/FPP-exponents/endpoint; d=${d}\n${upgrade?`if [ ! -f \"$d/verified.json\" ]; then\n (cd \"$d\"; if [ ! -d pending-original ];then mkdir pending-original; cp -p *.ots pending-original/; fi\n if test -f SHA256SUMS.ots.bak; then mkdir -p backup; for f in *.ots.bak; do mv \"$f\" \"backup/$f.$(date -u +%s)\";done;fi\n ../../checks/ots-env/bin/ots --cache ../../checks/ots-cache upgrade SHA256SUMS.ots *.pdf.ots *.tex.ots > upgrade.txt 2>&1 || true; head -10 upgrade.txt)\nfi`:\"\"}\nchecks/ots-env/bin/python checks/verify_receipts.py \"$d\"`,yield_time_ms:1000});text(r)}"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:16:58</summary>

````text
<current_time_reminder>It is 2026-12-13 04:16:58 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 04:17:03 UTC

I’ve reduced the question about tilted profiles to a finite strip. This avoids assuming that an infinite-volume limit exists. I’ll check the joining error and the dependence on tilt, since both matter for getting the exact exponent.

*Tool call — 2026-12-13 04:17:04*

````text
exec
await eval(load("epedit"))("profiles.tex",s=>s.replaceAll("s^{1/32}","s^{1/128}").replaceAll("s^{1/16}","s^{1/64}").replace('initial face and height~$y$ on the other.', 'initial face and height~$y$ on the other, taking~$+\\infty$ for disconnected pairs at~$N=1$.'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:17:04</summary>

````text
<current_time_reminder>It is 2026-12-13 04:17:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:17:34*

````text
exec
await eval(load("profn"))(String.raw`
\section{The initial part of a crossing}\label{tube}

For a minimizing path in~\eqref{F} from~$x=0$ let~$Y_s$ be its height at the first hit of column~$s$. Its only visit to the final column is at its endpoint, for a simple minimizer. We always use such paths.

\begin{prop}\label{rootloc}
For~$s\le N/2$ or~$s=N$ and~$A\ge1$,
\begin{equation}\label{rootlocest}
 \PP\big(\text{some minimizing path has }|Y_s-st|>A W_s\big)
           \le C e^{-c_1 A^\omega}.
\end{equation}
In addition
\begin{equation}\label{flat}
 \PP\big(|F_{N,p}(0)-Nh(p)|>A Q_N\big)\le C e^{-c_1 A^\omega}.
\end{equation}
\end{prop}

\begin{proof}
We first prove~\eqref{rootlocest}. In a bin
\begin{equation}\label{bin}
 B W_s<|Y_s-st|\le2B W_s
\end{equation}
with~$B u_s$ larger than a small fixed~$c_0$, the displacement has length at least~$c_2 B W_s$ and makes an angle bounded away from zero with~$(1,t)$. This case costs at most~$C e^{-c_3 B^\omega}$ by~\eqref{coarse}. Below take~$B u_s\le c_0$, with~$c_0$ sufficiently small for all applications of Lemma~\ref{cells}. We take~$B$ sufficiently large. This also ensures~$s$ is sufficiently large, by~\eqref{ratio}.

For~$s=N$ the reduced shape cost in the bin is at least~$c_4 E_N(B)$ by~\eqref{both}. The analogous cost of the rounded central displacement is bounded. Apply Lemma~\ref{cells} with~$\eta<c_4/4$ and~$v=B^\gamma$, where~$2\gamma+1/2<p_0$. Outside probability~$C e^{-c_5 B^\omega}$ the central displacement is cheaper. We used~$B\le Cs$ and the lower bound on~$E_s(B)$. This treats the final column, on summing over~$B=2^j A$, $j\ge0$.

For~$s\le N/2$ use columns
\[
 s=s_0<s_1<\cdots<s_k=N
\]
with consecutive ratios between two and four. Double until the last step. Fix~$\lambda>1$ with~$\lambda\rho<1$ in~\eqref{shrink}. If the initial bound fails, take the largest~$j$ with
\[
 |Y_{s_j}-t s_j|>A\lambda^j W_{s_j}.
\]
The case~$j=k$ was just treated. Write~$l=s_j$, $l'=s_{j+1}$ and~$B=2^i A\lambda^j$ with~$i\ge0$ chosen as in~\eqref{bin} for~$l$. In the remaining regime~$B u_l\le c_0$,
\[
 \left|Y_{l'} / l'-t\right|\le \rho\lambda B u_l,
 \qquad |Y_l/l-t|>B u_l .
\]
Thus the two successive chord slopes~$a=Y_l/l$ and~$b=(Y_{l'}-Y_l)/(l'-l)$ differ by at least~$(1-\lambda\rho) B u_l$, with each within~$C B u_l$ of~$t$. They satisfy
\begin{equation}\label{jensen}
 l g(a)+(l'-l)g(b)-l'g(Y_{l'}/l')\ge c_6 E_l(B).
\end{equation}
Indeed after division by~$l'$ the difference is the integral against~$\diff g'$ of a triangular function with base between~$a,b$ and vertex at the weighted average. It has height at least~$c_7 B u_l$ throughout the middle third. The mass of this third is at least a fixed proportion of the mass of~$[t-B u_l,t+B u_l]$ by adjacent-interval comparability.

The cost of the two consecutive path pieces is bounded below by the sum of the two free times. It is at most~$d_{l'}(0,Y_{l'})$, since a cheaper prefix would replace it, erasing loops if necessary. Lemma~\ref{cells} with base length~$l$ applies to all three comparisons, using the same line of slope~$t$. Take~$\eta<c_6/6$ and~$v=B^\gamma$ as above. The estimates contradict~\eqref{jensen} outside probability~$C e^{-c_8 B^\omega}$. Summing first in~$i$, then in~$j$ gives~\eqref{rootlocest} uniformly in~$N$. Bounded~$A$ are absorbed by the constants.

For~\eqref{flat}, first suppose~$A\le N$, and take~$N$ large. Set~$B=A^\gamma$ for a possibly smaller~$\gamma>0$. By~\eqref{ratio} we can require~$B u_N\le c_0$. Outside probability~$C e^{-c_1 A^\omega}$ the endpoint is within~$B W_N$ of its central location. Apply Lemma~\ref{cells} with~$\eta=1$ and~$v=B$ on this range. The reduced norm is nonnegative, and bounded for the central choice. Since~$E_N(B)\le C B^{P_0}Q_N$, both errors are at most~$C A Q_N$ for small enough~$\gamma$. For~$A>N$, the length tail in the proof of~\eqref{coarse} and the cost of a prescribed path to height zero give the required bound at threshold~$C A Q_N$. Rescaling~$A$ gives~\eqref{flat} in the stated form.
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

<details><summary>Context added by the Codex harness — 2026-12-13 04:17:34</summary>

````text
<current_time_reminder>It is 2026-12-13 04:17:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:17:59*

````text
exec
await eval(load("profn"))(String.raw`
\begin{proof}[Proof of Theorem~\ref{root}]
By translation take the two starting points at~$0,w$, $w>0$. If~$w\ge W_N$ use~\eqref{flat} twice. For~$N\ge2$ there is also a direct comparison, using the two initial edges and the vertical segment in column one. In either direction one can replace the first edge of the path by such a detour, adding at most its cost plus~$|p|w$ to the tilted cost. Thus
\begin{equation}\label{detour}
 \PP\big(|F_{N,p}(0)-F_{N,p}(w)|>C(w+a)\big)\le C e^{-c_1 a}
 \qquad(a\ge1)
\end{equation}
by the exponential moment. For~$N=1$ the two values are horizontal edge weights and the same bound holds.

It remains to consider~$w<W_N$ with~$w$ sufficiently large. Choose~$s\le N/2$ with~$c_2 W_s\le w\le C W_s$, by~\eqref{ratio} and monotonicity. For~$v\ge1$, put~$A=Dv$ with~$D$ a large fixed constant. When~$A u_s\le c_0$, use~\eqref{rootlocest} for both starts and Lemma~\ref{cells} at length~$s$ with~$\eta=1$. Outside probability~$C e^{-c_3 v^\omega}$ the hit from~$0$ is in the range of the lemma, as is the hit from~$w$. From the second start take a strip connection to the hit of the first path, then use its suffix. Compare this with the free lower bound for the old prefix. The linear part cancels exactly, including the tilt correction in~\eqref{F}. All reduced norm costs are at most~$C E_s(A)$. Applying the reverse comparison as well gives
\[
 |F_{N,p}(0)-F_{N,p}(w)|\le C(A^{P_0}+v^2\sqrt A)Q_s
                    \le C v^{P_0+3}\sqrt w .
\]
When~$A u_s>c_0$ we have~$v\ge c_4 s^{2\xi}$ by~\eqref{ratio}. Then~$w\le C v^{1/(4\xi)}\sqrt w$, so~\eqref{detour} again gives a bound of the form~$C v^{C_5}\sqrt w$ with the required exception. This proves~\eqref{rough} after changing the exponent and constants.
\end{proof}

A consequence for the profile in~\eqref{profile}, for each~$0<\alpha<1/2$, is
\begin{equation}\label{holder}
 \PP\left(
  \sup_{Y\ne Z\in[-L,L]}
    \frac{|B_{n,t,x}(Y)-B_{n,t,x}(Z)|}{|Y-Z|^\alpha}
     >v L^{1/2-\alpha}\right)\le C_\alpha e^{-c_\alpha v^\omega}
       \qquad(L>0,\ v\ge1).
\end{equation}
Indeed linear interpolation preserves the increment estimate up to constants, including on intervals of length below one lattice mesh, since~$\sqrt W=Q$. On the dyadic grid at level~$j$ of~$[-L,L]$, bound increments by~$C v\sqrt L\,2^{-j\alpha}$. Apply~\eqref{rough}, sum the resulting exceptions over~$O(2^j)$ intervals and all~$j$, and use the usual dyadic decomposition of any interval. The bound also holds for~$\sigma\Bw$ for~$\sigma\le C_*$. In particular the unconditioned profile laws are tight on compact intervals.

\section{A variational formula for the tilt window}\label{pressure}

Return to~$|t|\le1$ and the notation of~\eqref{profile}. For~$|x|\le1$ put
\[
 \HS(x)=\frac{n}{Q}\left(h(p)-h(p+x/Q)-\frac{t x}{Q}\right).
\]
On the grid~$\GG=W^{-1}\Z$, set
\begin{equation}\label{K}
 \LK(Y)=Q^{-1}\big(d_n(0,y)-n h(p)-p y\big),
      \qquad y=[nt]+WY.
\end{equation}
The processes in the following functionals are always independent of~$\LK$. For~$L\in[1,\infty]$ define
\[
 J_L(x,B)=-\E\min_{Y\in\GG,\ |Y|\le L}
         \{\LK(Y)-xY+B(Y)\}.
\]
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:17:59</summary>

````text
<current_time_reminder>It is 2026-12-13 04:17:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:18:25*

````text
exec
await eval(load("profn"))(String.raw`
\begin{lemma}\label{local}
Consider~$B=B_{n,t,x}$ or~$B=\sigma\Bw$ for~$\sigma\in[c_*,C_*]$. For any~$|a|\le2$, write~$V(Y)=\LK(Y)-aY+B(Y)$. For~$n$ sufficiently large, $r<\infty$, $r\ge1$ and~$L\ge1$,
\begin{align}
 \|\LK(0)\|_{L^r}+\left\|\min_{\GG\cap[-L,L]}V\right\|_{L^r}
    &\le C_r,\label{V}\\
 \left\|\min_{\GG\cap[-L,L]}V-\min_{\GG}V\right\|_{L^r}
 +\PP\big(\text{some minimizer lies outside }[-L,L]\big)
    &\le C_r e^{-c_r L^\omega}.\label{V2}
\end{align}
The same holds for any centered process starting at zero satisfying~\eqref{holder} with fixed constants.
\end{lemma}

\begin{proof}
The first term follows by~\eqref{point}, \eqref{strip}, and prescribed path moments on exceptions. We give bounds on~$A\le |Y|\le2A$, with~$A$ larger than a fixed constant. When~$A u_n\le c_0$, the reduced norm in~\eqref{K} divided by~$Q$ is at least~$c_1 E_n(A)/Q\ge c_2 A^{p_0}$ throughout the annulus. By Lemma~\ref{cells} with small~$\eta$ and~$v=A^\gamma$, $2\gamma+1/2<p_0$, with probability at least~$1-C e^{-c_3 A^\omega}$ we have
\[
  \inf_{A\le |Y|\le2A} V(Y)\ge c_4 A^{p_0}.
\]
Here we used~\eqref{holder} to control~$\sup |B|$, and~$p_0>1$. The negative part of the infimum has~$L^{2r}$ norm at most~$C_r (1+A)^{C_r}$. For example, integrate the estimate of Lemma~\ref{cells} for~$v$ from~$1+C\log(2+A)$ to~$n$. The term~$e^{-c_1 n^\omega}$ contributes a bounded amount. On the final exception use~$d_n\ge0$, giving a deterministic polynomial bound in~$n$ on the negative part of~$\inf\LK$. Use~\eqref{holder} separately for~$B$.

If~$A u_n>c_0$, the displacement length is comparable to~$A W$, and its direction stays away from~$(1,t)$, so the reduced norm divided by~$Q$ is at least~$c_5 A Q$. The ordinary free lower bound, a union over~$O(A W)$ choices, and~\eqref{holder} give~$\inf V\ge c_6 A Q$ outside probability~$C e^{-c_7 A^\omega}$ for large~$n$. The crude negative bound in this case has norm at most~$C_r A Q$. To use it for the tail estimate one can retain the stronger exceptional probability~$C e^{-c_8(AQ)^\omega}$ here, by the very same bounds.

In the moderate range we must also control the upper tail of~$\LK(0)$ at~$c_4 A^{p_0}$. Its probability is bounded by~$C e^{-c_9 A^\omega}$ from~\eqref{point} and~\eqref{strip} since~$A\le C n$. In the remote range the analogous bound at~$c_6 A Q$ follows as well. If~$A W\le C_0 n$ use the same estimates with~$A Q\le C_0 n$. For~$A W>C_0 n$ and~$C_0$ sufficiently large use a prescribed path with the exponential moment. In both cases the bound in this range is~$C e^{-c_{10}(AQ)^\omega}$. Hölder's inequality and summation over dyadic annuli starting at~$L$ now give~\eqref{V2}. The bounded central region in~\eqref{V} follows directly by Lemma~\ref{cells} with fixed large~$A$ and the same integration argument. These bounds also ensure existence of the global minimum.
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

<details><summary>Context added by the Codex harness — 2026-12-13 04:18:25</summary>

````text
<current_time_reminder>It is 2026-12-13 04:18:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:18:42*

````text
exec
await eval(load("profn"))(String.raw`
\begin{prop}\label{press}
There are~$c,C>0$ such that uniformly for~$|x|\le1$,
\begin{equation}\label{pressest}
 \big|\HS(x)-J_\infty(x,B_{n,t,x})\big|\le C n^{-c}.
\end{equation}
\end{prop}

\begin{proof}
Write~$q=p_x$, and first fix~$N$ in the range of~\eqref{profile}. For strip lengths~$s$ let~$m_s(q)=\E F_{s,q}(0)$. Concatenate the length~$n$ strip and an independent length~$N$ strip, with the latter producing the field~$F_{N,q}$ in
\[
 V_N^*=\min_{y\in\Z}\{d_n(0,y)-q y+F_{N,q}(y)\}.
\]
In the full strip, which permits additional paths, we have
\begin{equation}\label{join}
 m_{n+N}(q)\le \E V_N^*\le m_{n+N}(q)+ C n^{1/16}.
\end{equation}
For the second inequality use an optimizer in the full strip. Its height~$y$ at first hit of column~$n$ differs from~$n t_q$ by at most~$n/8$, and its endpoint~$z$ is within~$(n+N)/8$ of~$(n+N)t_q$, outside probability~$C e^{-c_1 n^\omega}$ by~\eqref{coarse}. In particular the chords of the two pieces have slopes of absolute value below two. For both, compare the cost from below by the free cost and then use~\eqref{strip} simultaneously for all pairs with~$|y|,|z|\le C N$ in this range. The price is at most~$C(n^{1/64}+N^{1/64})\le C' n^{1/16}$. The exceptions have negligible contribution by~\eqref{flat} and testing~$y=0$ in~$V_N^*$. This proves~\eqref{join}.

Now average over~$N$, putting~$M=n^4$. By~\eqref{flat},
\begin{align*}
 \E_N[m_{n+N}(q)-m_N(q)]
  &=\frac1M\sum_{j=0}^{n-1}(m_{2M+j}(q)-m_{M+j}(q))\\
  &=n h(q)+O(n M^{-1/2}).
\end{align*}
Subtract~$F_{N,q}([nt])$ inside the minimum. The differences of this field divided by~$Q$ have the law of~$B_{n,t,x}$ on~$\GG$, by stationarity. By~\eqref{K},
\[
 \E[V_N^*-F_{N,q}([nt])]
       =n h(p)-x[nt]/Q-Q J_\infty(x,B_{n,t,x}),
\]
where the expectation includes~$N$. Combine these estimates and use~$Q\ge c_2 n^{1/4}$, noting the rounding error~$O(Q^{-2})$ after division by~$Q$. This proves~\eqref{pressest}.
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

<details><summary>Context added by the Codex harness — 2026-12-13 04:18:42</summary>

````text
<current_time_reminder>It is 2026-12-13 04:18:42 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 04:18:47 UTC

The joining argument now gives a power-saving error after normalization. The key was to control the first hit of the joining column uniformly in the length of the strip beyond it. I’m checking how much regularity the expected minimum gains when the input profile is Brownian.

*Tool call — 2026-12-13 04:19:09*

````text
exec
await eval(load("profn"))(String.raw`
\section{Smoothing with Brownian data}\label{gaussian}

\begin{prop}\label{CM}
For~$\sigma\in[c_*,C_*]$, let~$J(x)=J_\infty(x,\sigma\Bw)$. Uniformly for sufficiently large~$n$, $|t|\le1$, and~$|x|\le1$,
\begin{equation}\label{cm}
 0<c\le J''(x)\le C,\qquad |J'''(x)|\le C .
\end{equation}
\end{prop}

\begin{proof}
First work on~$[-L,L]$, $L\ge2$, and write~$J_L(x)=J_L(x,\sigma\Bw)$. Realize~$\Bw(Y)=\int_0^Y\diff W_0$ with real white noise~$\diff W_0$ on the line. In terms of
\[
  Z_L=-\sigma^{-1}\int_{-L}^L\diff W_0,\qquad
  D_L(x)=-\min_{\GG\cap[-L,L]}(\LK(Y)-xY+\sigma\Bw(Y))
\]
the elementary Gaussian shift formula gives
\[
 J_L(x+b)=\E[D_L(x)\exp(b Z_L-b^2 L/\sigma^2)] .
\]
This follows by shifting the scalar normal coordinate on the constant function on~$[-L,L]$, leaving the orthogonal coordinates fixed. Thus derivatives exist to every order and at order~$j$ are obtained by multiplying~$D_L$ by a polynomial in~$Z_L$ with~$L^2$ norm at most~$C_j L^{j/2}$. These formulas hold on using~$Z_{2L}$ and the corresponding compensator for both~$L$ and~$2L$. By~\eqref{V2}, all derivatives through order three of~$J_{2L}-J_L$ are bounded on~$[-2,2]$ by
\[
 C(1+L)^{3/2} e^{-c_1 L^\omega}.
\]
Summing along dyadic lengths gives the claimed upper bounds and smoothness, by~\eqref{V} for the first length.

The maximizing location in~$D_L(x)$ is almost surely unique for each fixed~$x$, since the grid is finite and all Brownian differences between distinct sites have continuous distributions independent of~$\LK$. Call it~$U$. Then~$J_L'(x)=\E U$ by bounded convergence at fixed~$L$. Using the same shift of the constant coordinate for this expectation yields
\[
 J_L''(x)=\E[U Z_L].
\]
Split the integration set for~$Z_L$ into~$[-1,1]$ and its complement in~$[-L,L]$. Each term in the expectation is nonnegative. Indeed let~$I$ denote either set and let~$G_I=-|I|^{-1/2}\int_I\diff W_0$. With the other coordinates fixed, increasing~$G_I$ adds to the objective being maximized a positive multiple of
\[
 f_I(Y)=\int_0^Y\one_I(s)\diff s .
\]
This is nondecreasing. Taking the largest maximizer in ties, $U$ is nondecreasing in~$G_I$, as follows by comparing the two optimizers. The conditional covariance with~$G_I$ is therefore nonnegative.

For~$I=[-1,1]$ the independent coefficient~$G_I$ multiplies~$\sigma \clip(Y,-1,1)/\sqrt2$. Remove this term from the objective and denote the remainder by~$V_0(Y)$. With probability at least~$1/2$ over the remaining variables, uniformly in all parameters, one has
\[
 \sup_{\GG\cap[-L,L]} V_0\le C_0,\qquad
 V_0(Y_+),\,V_0(Y_-)\ge-C_0
\]
where~$Y_\pm$ are nearest grid points to~$\pm1$. The upper bound follows from~\eqref{V} and the bounded-in-moments removed term. For the lower bounds use~\eqref{point}, \eqref{shift}, \eqref{strip}, and~\eqref{doubling} at the two fixed displacements, and the bounded Gaussian moments. For large~$n$, $\pm Y_\pm\ge 3/4$. On this event a sufficiently large fixed~$M_0$ gives~$U>1/2$ for~$G_I\ge M_0$ and~$U<-1/2$ for~$G_I\le-M_0$. Consequently the conditional covariance is bounded below by a positive constant there, by writing it as half the expectation of the product of differences using two independent values of~$G_I$. This gives~$J_L''(x)\ge c_2$ uniformly, since the coefficient of~$G_I$ in~$Z_L$ is~$\sqrt2/\sigma$. Let~$L$ tend to infinity through the dyadics to finish.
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

<details><summary>Context added by the Codex harness — 2026-12-13 04:19:09</summary>

````text
<current_time_reminder>It is 2026-12-13 04:19:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:19:46*

````text
exec
await eval(load("profn"))(String.raw`
\section{Comparison on successive tilt windows}

\begin{proof}[Proof of Theorem~\ref{reduction}]
For~$L\ge2$ choose~$\sigma$ in~\eqref{test} to within~$n^{-1}$ of the infimum for the particular~$n,t$. Combining Propositions~\ref{press} and~\ref{CM} and Lemma~\ref{local}, we have a function~$J$ satisfying~\eqref{cm} and
\begin{equation}\label{app}
 \sup_{|x|\le1}|\HS(x)-J(x)|
    \le C n^{-c_1}+a_n(L)+C e^{-c_2 L^\omega}=:\eps_n(L).
\end{equation}
Indeed after truncation the minimum is 1-Lipschitz in the profile, for each fixed realization of~$\LK$. The independence in the definition of~$J_L$ permits conditioning on~$\LK$. Under the first hypothesis the right side can be made arbitrarily small for all large~$n$, by first choosing~$L$ large and fixed. Under~\eqref{rate} it is bounded by~$C(\log n)^{-5}$ with~$L=(\log n)^A$ and~$A$ sufficiently large.

Define
\[
 k(p,\lambda)=\frac{2h(p)-h(p-\lambda)-h(p+\lambda)}{\lambda^2}.
\]
It is positive by strict monotonicity of~$t_p$. For a small~$\lambda>0$, take~$0<u<1/8$ with~$u/\lambda$ large, and choose the least integer~$n$ with~$Q_n\ge u/\lambda$. By~\eqref{ratio}, $u\le a:=Q_n\lambda\le2u$. Then
\[
 \frac{k(p,\lambda)}{n/Q_n^3}=
 \frac{\HS(-a)+\HS(a)-2\HS(0)}{a^2}
       =J''(0)+O\big(u+\eps_n(L)/u^2\big).
\]
The same conclusion holds for~$k(p,2\lambda)$ with the very same scale and~$J$. Using~\eqref{cm} gives
\begin{equation}\label{rat}
 \left|\log\frac{k(p,\lambda)}{k(p,2\lambda)}\right|
   \le C\big(u+\eps_n(L)/u^2\big)
\end{equation}
when the error is small enough. All choices of~$p=g'(t)$, $|t|\le1$, use the same bounds.

In the qualitative case, fix arbitrarily small~$u$ and then take~$\lambda$ small after choosing~$L$. Thus the left side in~\eqref{rat} tends to zero uniformly. In the quantitative case set~$u=(\log(1/\lambda))^{-5/3}$. Then~$\log n\asymp\log(1/\lambda)$ by~\eqref{ratio}, and the right side is at most~$C(\log(1/\lambda))^{-5/3}$, summable over dyadic scales. Choose fixed~$\lambda_0>0$ small enough for~$p\pm2\lambda_0$ to belong to the derivative range of the larger chart. At~$\lambda\in[\lambda_0/2,\lambda_0]$, $k$ is bounded above and below uniformly by compactness. Iteration gives, for every small~$\delta>0$,
\begin{equation}\label{dualbound}
 c_\delta\lambda^\delta\le k(p,\lambda)\le C_\delta\lambda^{-\delta}
\end{equation}
in the first case, and the same bounds with~$\delta=0$ in the second.

To return to~$g$ put~$v_\pm(\lambda)=|t_{p\pm\lambda}-t_p|$. These two lengths are comparable uniformly for small~$\lambda$. In fact each of the adjacent intervals has~$\diff g'$ mass~$\lambda$. If one has length~$v$ and the other is longer, the initial segment of the longer of length~$v$ has mass at least~$c_3\lambda$. Each doubling of this segment inside the longer increases its mass by a factor at least~$1+c_3$, so only boundedly many doublings are possible. Also
\[
 k(p,\lambda)\lambda^2=\int_0^\lambda(v_+(r)+v_-(r))\diff r.
\]
Using monotonicity and~\eqref{dualbound} at~$\lambda,2\lambda$ yields
\[
 c_\delta\lambda^{1+\delta}\le v_\pm(\lambda)\le C_\delta\lambda^{1-\delta}.
\]
Inverting and integrating the derivative increments on both sides gives
\[
 c_\delta u^{1+1/(1-\delta)}\le d_t(u)\le
 C_\delta u^{1+1/(1+\delta)}.
\]
Thus~$d_t(u)=u^{2+o(1)}$ uniformly in the first case. Equation~\eqref{scale} gives~$R(n,t)=n^{1/3+o(1)}$ since~$R^2/n\to0$ uniformly by~\eqref{ratio}. By~\cite[Theorem~A]{int} the standard deviation is comparable to~$R(n,t)$ for large~$n$, proving~\eqref{exponent}.

For~$\delta=0$ the display gives~\eqref{quadratic}, and the inversion already bounds the derivative increments by~$C u$. Interchanging coordinates covers the circle, giving the asserted~$C^{1,1}$ regularity. Again~\eqref{scale} and~\cite[Theorem~A]{int} give the standard deviation bounds for large displacements. For the finite remaining set the lower bounds follow from nondegeneracy. Indeed, if the cost of a shortest coordinate path is near its possible minimum and all edges incident to the start are instead required to exceed~$m$ by a fixed positive amount, the corresponding passage-time ranges are disjoint for sufficiently small tolerance. Each event has positive probability.
\end{proof}

\paragraph{Remaining issue.}
The proof uses control of a whole window of tilts on the scale~$Q^{-1}$ with a common comparison law. Tightness and the increment bound alone do not identify a limiting profile, nor do they compare its centered law at neighboring tilts. Establishing such control under~\eqref{use} would remove the additional hypothesis of Theorem~\ref{reduction}.
`)
let s=(await eval(load("readEP"))("regularity.tex")).split("\\begin{thebibliography}")[1]
let r=(await eval(load("readEP"))("microscopic.tex")).split("\\begin{thebibliography}")[1]
await eval(load("profn"))("\\begin{thebibliography}{99}\n\\raggedright\n"+s.split("\n").filter(l=>/^\\bibitem\{(ABG|cor|sc|pow|int)\}/.test(l)).concat(r.split("\n").filter(l=>/^\\bibitem\{(reg|use)\}/.test(l))).join("\n")+"\n\\end{thebibliography}\n\\end{document}")
await eval(load("compileEP"))("profiles")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.4 seconds
Output:



Pages:           12
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:19:49</summary>

````text
<current_time_reminder>It is 2026-12-13 04:19:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:19:52*

````text
exec
await eval(load("ep"))("sed -n '89,186p' intrinsic.tex; sed -n '151,248p' regularity.tex; cat checks/inspect_growth.py | head -90; cat checks/stamps.md | tail -26")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\Tmin=0,\\
  \nu(\{\Tmin\})<\vec p_c &\text{if }\Tmin>0 ,
 \end{cases}
\end{equation}
where the thresholds are for ordinary and oriented bond percolation, and
\begin{equation}\tag{S}\label{S}
 \text{the unit ball of }\mu\text{ is strictly convex}.
\end{equation}
By Theorem~D of Armstrong and Bou-Rabee~\cite{ABG}, these hypotheses hold for every law with an exponential moment and~$\nu(\{\Tmin\})<1/2$. This is the only use of that external result.

For~$s\ge1$ and~$t\in\R$ let
\begin{equation}\label{scale}
 d_t(u)=\tfrac12\big(g(t+u)+g(t-u)-2g(t)\big),\qquad
 s d_t(R(s,t)^2/s)=R(s,t)>0.
\end{equation}
The scale is well defined by strict convexity. In the statements~$T_{n,t}=T(0,(n,[nt]))$, where square brackets denote nearest integer rounding.

\begin{thm}\label{main}
Assume~\eqref{U} and~\eqref{S}. Uniformly for~$|t|\le1$ and all sufficiently large integers~$n$,
\begin{align}
 c_1 R(n,t)&\le\sd T_{n,t}\le C R(n,t),\label{twosided}\\
 \PP\big(|T_{n,t}-ng(t)|>C x^2 R(n,t)\big)&\le e^{-x}\qquad (x\ge1),\label{upper}\\
 \PP\big(T_{n,t}<ng(t)-c_1 R(n,t)\big)&\ge c_1 .\label{negative}
\end{align}
Constants can depend on the law.
\end{thm}

\begin{thm}\label{regular}
Under the same assumptions, uniformly for~$|t|\le1$, $s\ge r\ge1$,
\begin{equation}\label{growth}
 c_1(s/r)^{1/10}\le R(s,t)/R(r,t)\le (s/r)^{1/2},\qquad
 R(s,t)\ge c_1 s^{1/4}.
\end{equation}
The norm on the Euclidean unit circle is of class~$C^{1,1/2}$.
\end{thm}

\begin{cor}\label{power}
Fix~$|t|\le1$ and~$p>1$. If~$d_t(u)$ is comparable to~$u^p$ at small positive~$u$, then
\[
 \sd T_{n,t}\asymp n^{(p-1)/(2p-1)} .
\]
In particular a two-sided quadratic bound on the symmetric second difference suffices for~$\sd T_{n,t}\asymp n^{1/3}$. Conversely the upper bound~$\sd T_{n,t}\le C n^{1/3}$ implies~$d_t(u)\ge c_1 u^2$ at small~$u$. The conclusions are uniform over any collection for which the input bounds are uniform.
\end{cor}

This would reduce the question of an upper bound with the one-third power in every direction to a specific quantitative question on the shape. The preceding draft~\cite{pow} gives an upper bound with some exponent strictly below~$1/2$ in every direction. A uniform quadratic lower bound is not proved here.

\subsection{Plan}

Our starting point is the upper bound of~\cite{sc} at the larger scale
\begin{equation}\label{envelope}
 B(s,t)=\sup_{1\le r\le s}(s/r)^\rho R(r,t),\qquad \rho=1/10 .
\end{equation}
We first work on sequences with~$B(n,t)\le C_*R(n,t)$. Measuring costs in units~$Q=R(n,t)$ and transverse distances in units~$W=Q^2$, we show there must be a positive probability of a negative reduced passage time at some fixed multiple of~$n$ along the central ray. This is the main issue.

Suppose no such negative value occurs. We take limits of the \emph{epigraphs} of the point costs, to allow for steep or even infinite costs a
… [15690 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:19:52</summary>

````text
<current_time_reminder>It is 2026-12-13 04:19:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:19:59*

````text
exec
await eval(load("ep"))("cat checks/flatness.md | tail -65")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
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

<details><summary>Context added by the Codex harness — 2026-12-13 04:19:59</summary>

````text
<current_time_reminder>It is 2026-12-13 04:19:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:20:06*

````text
exec
await eval(load("ep"))("cat checks/regularity-check.md; sed -n '187,237p' intrinsic.tex; sed -n '522,570p' corridors.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 03:23 v1 frozen. Proposed, own review. archive load("otsreg")=timestamps/20261213T032255Z-regularity-v1.
- Underlying proposed intrinsic v1 (power v1 etc). True p=g' tilt. Flat greedy lower EX≥0 by independent translated strips and free ordinary. Small one-sided e_t(u) means R(n,t+u/2)≥√(nu/2), n≈δ² u/e², cheap central forces R(n,t) comparable since E X+≤CQ. Hence d_t(au)≤Ce. Short mass iteration over translated intervals yields doubling, bilateral and length scaling strict β0,β1.
- Cut BK skeleton: stop also when reduced cost nears −a, bounded overshoot via nonnegative τ. Bad piece certifies cheap disjoint path on prescribed cells. 10a good vertical and backward, −2a other, good forward count ≤2k+b+g+1. Choices CD per cell, bounded by tail D^.1 using point errors O(D^.7) and θ-caps. Crude ordinary large k. Gives uniform exponential negative moments for tilted strip costs including spatial penalty.
- Positive mean by k consecutive independent point→free greedy costs, nonnegative EX, upper Var k^{2β1} vs lower k. Mark M|x|/W soft start positive by cap and second moments; independent disjoint past annuli with omissions. Main mark on outside of each segment, inner penalties cancel via q_{j+1}/q_j large. At actual first hit, use strip/free comparison over polynomially many endpoints via direction on all scales above log^D; expectation telescope segment costs, entropy Jensen.
- Var test conditional two-sample inequality multiplied by p_i(y) measurable without box. ℓ² price b^4 by martingale differences in disjoint column groups and spatial overlap ≤Cb. Gain b using high-weight density all long middle portions and direction. Positive finite z via explicit event. No flaw identified on first review. Compiled cleanly and inspected p1,12.
\subsection{Coordinate conventions}
Consider a sequence with~$n\to\infty$ integral, $|t|\le1$, and
\begin{equation}\label{natural}
 R(n,t)\le Q\le C_* R(n,t),\qquad B(n,t)\le C_* Q .
\end{equation}
For a later use we also give the estimates for~$R(n,t)\le Q\le C_* B(n,t)$ with~$B(n,t)\le C_* Q$. In both cases define~$w$ by
\begin{equation}\label{coords}
 n d_t(w/n)=Q,\quad u=w/n,\quad
 p=\frac{g(t+u)-g(t-u)}{2u},\quad
 \ell(z)=z_1 g(t)+p(z_2-t z_1).
\end{equation}
Then
\begin{equation}\label{wbound}
 R(n,t)^2\le w\le Q R(n,t)\le Q^2,\qquad
 |p-g'(t)|\le Q/w .
\end{equation}
The first pair follows from convexity and~\eqref{scale} and the second from the one-sided secants. In particular~$u\to0$ and~$Q/w\to0$ at power rates by~\eqref{powers}, \eqref{rough} and~\eqref{coords}. The last conclusion follows also directly from~$d_t(u)/u\le C u^{1/4}$.

A point~$(r,x)$ in the chosen coordinates has physical position
\[
 (nr,tnr+w x).
\]
Anchors at given real coordinates can be rounded to nearest lattice vertices. Subtract~$\ell$ of the actual displacement and divide costs by~$Q$. We call the result the reduced cost. The reduced norm for a forward displacement~$(r,x)$ equal
… [8719 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:20:06</summary>

````text
<current_time_reminder>It is 2026-12-13 04:20:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:20:16*

````text
exec
await eval(load("epedit"))("profiles.tex",s=>{
s=s.replace("For this section and the next two sections","For this section and the next").replace("the ordinary estimates of~\\cite[Section~2]{cor}", "the ordinary estimates of~\\cite[Section~2]{pow}").replace("\\text{some displacement from the start to a vertex on a minimizing}", "\\text{some displacement of length at least~$l$ from the start to a vertex}").replace("\\text{path in~\\eqref{F}, of length at least~$l$, makes angle~$>\\delta$ with~$(1,t)$}", "\\text{of a minimizing path in~\\eqref{F} makes angle~$>\\delta$ with~$(1,t)$}").replace("at every dyadic radius~$r$ with~$N\\ge10 r^{9/10}$ we can test","at every sufficiently large dyadic radius~$r$ with~$N\\ge10 r^{9/10}$ we can test").replace("the uniformity", "the uniformity")
s=s.replace("upper bound is","upper bound is").replace("the two values are horizontal","the two values are horizontal")
for(let k=0;k<3;k++){
 const all = s.split('\n')
 s=all.filter(l=>{let cmd=l.match(/^\\newcommand\{(\\[a-zA-Z]+)\}/); if(!cmd)return true; return s.match(new RegExp(`\\${cmd[1]}(?![A-Za-z])`,'g')).length>1}).join('\n')
}
return s})
await eval(load("compileEP"))("profiles")
await eval(load("ep"))("pdftotext -layout profiles.pdf checks/build/profiles.txt; python checks/inspect_growth.py profiles.tex; tail -44 checks/build/profiles.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:


Pages:           12
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

profiles.tex 5015afb1d0e9d13c96e87097c646972a95e7b36a81a6e0960b37cfa88acadf37
inventory 38421 482
missing [] multiple []
cites Counter({'int': 5, 'pow': 4, 'reg': 3, 'use': 2, 'ABG': 1, 'cor': 1, 'sc': 1})
markers ['draft', 'Proposed', 'draft', 'open', 'proposed', 'gap', 'open', 'draft', 'draft', 'draft', 'draft', 'draft', 'draft']
47-69 \section{Setup and results}\label{intro} 
70-79 \begin{thm}\label{root} use F
80-109 \subsection{The profile test} root
110-131 \begin{thm}\label{reduction} use root
132-135 \paragraph{Strategy.} root reduction
136-178 \section{Input estimates}\label{inputs} ratio ratio2 point shrink both doubling
179-201 \subsection{Coarse direction control} F strip coarse
202-203 \subsection{Simultaneous point estimates} 
204-221 \begin{lemma}\label{cells} strip point shift ratio2 ratio shrink
222-225 \section{The initial part of a crossing}\label{tube} F
226-297 \begin{prop}\label{rootloc} rootlocest coarse cells ratio both shrink bin jensen flat root F detour rough profile
298-315 \section{A variational formula for the tilt window}\label{pressure} profile
316-340 \begin{lemma}\label{local} holder point strip K cells V2 V
341-373 \begin{prop}\label{press} profile coarse strip flat join K pressest
374-375 \section{Smoothing with Brownian data}\label{gaussian} 
376-417 \begin{prop}\label{CM} V2 V point shift strip doubling
418-468 \section{Comparison on successive tilt windows} reduction test press CM local cm rate ratio rat dualbound scale exponent quadratic
469-482 \paragraph{Remaining issue.} use reduction

                                cδ u1+1/(1−δ) ≤ dt (u) ≤ Cδ u1+1/(1+δ) .

Thus dt (u) = u2+o(1) uniformly in the first case. Equation (1.3) gives R(n, t) = n1/3+o(1)
since R2 /n → 0 uniformly by (2.1). By [5, Theorem A] the standard deviation is compara-
ble to R(n, t) for large n, proving (1.6).
   For δ = 0 the display gives (1.8), and the inversion already bounds the derivative incre-
ments by Cu. Interchanging coordinates covers the circle, giving the asserted C 1,1 regularity.
Again (1.3) and [5, Theorem A] give the standard deviation bounds for large displacements. For
the finite remaining set the lower bounds follow from nondegeneracy. Indeed, if the cost of a
shortest coordinate path is near its possible minimum and all edges incident to the start are
instead required to exceed m by a fixed positive amount, the corresponding passage-time ranges
are disjoint for sufficiently small tolerance. Each event has positive probability.
Tilted profiles and curvature                                                                     12


Remaining issue. The proof uses control of a whole window of tilts on the scale Q−1 with a
common comparison law. Tightness and the increment bound alone do not identify a limiting
profile, nor do they compare its centered law at neighboring
… [929 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:20:18</summary>

````text
<current_time_reminder>It is 2026-12-13 04:20:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:20:20*

````text
exec
await eval(load("epfreeze"))("profiles",1)
await eval(load("otsarchive"))("profiles-v1","profiles.tex profiles.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.9 seconds
Output:

profiles-v1.tex 5015afb1d0e9d13c96e87097c646972a95e7b36a81a6e0960b37cfa88acadf37
inventory 38421 482
missing [] multiple []
cites Counter({'int': 5, 'pow': 4, 'reg': 3, 'use': 2, 'ABG': 1, 'cor': 1, 'sc': 1})
markers ['draft', 'Proposed', 'draft', 'open', 'proposed', 'gap', 'open', 'draft', 'draft', 'draft', 'draft', 'draft', 'draft']
47-69 \section{Setup and results}\label{intro} 

{"chunk_id":"d1c216","wall_time_seconds":1.000703964,"session_id":67871,"original_token_count":38,"output":"timestamps/20261213T042020Z-profiles-v1\nprofiles.pdf: OK\nprofiles.tex: OK\nb59d533b7ba4a13600df13a990b1798b67f9d62fc345cc92cb3b20026f452658  SHA256SUMS\n"}
{"chunk_id":"adce43","wall_time_seconds":0.563076476,"exit_code":0,"original_token_count":173,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n    sha256\n    prepend 6b1e1d06\n    append 516fec58ba54a88a\n    verify PendingAttestation('https://btc.calendar.catallaxy.com')\n -> append c67ba655f535f3a4\n    sha256\n    append 65a1748270e4103b8076439e03b177a2\n    sha256\n    prepend 5ba1e2846891fd7895fbb354963d3e1f61edc0ab4a002fcb5ccf4aba8fbda2e0\n    sha256\n    prepend 6b1e1d05\n    append 7ab39096d6dc714d\n    verify PendingAttestation('https://alice.btc.calendar.opentimestamps.org')\n\n"}
{
 "checked_at_utc": "2026-12-13T04:20:22+00:00",
 "manifest_sha256": "b59d533b7ba4a13600df13a990b1798b67f9d62fc345cc92cb3b20026f452658",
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

<details><summary>Context added by the Codex harness — 2026-12-13 04:20:22</summary>

````text
<current_time_reminder>It is 2026-12-13 04:20:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:20:38*

````text
exec
store("otsprof","timestamps/20261213T042020Z-profiles-v1")
await eval(load("epfile"))('checks/profiles-check.md',String.raw`2026-12-13 04:20 v1 proposed and own review. 12 pages. Needs earlier quantitative papers through regularity incl useful. Theorem A under U and Theorem B reduction open additional hypothesis.
1. s=1 stripped edge case. For coarse angles doubled radii strip tests r<~N pass r^.9, transfer supports summable, no factor log N. Strong strip estimate threshold s^1/64 and exp(-s^ω) failure via start ball s^1/128. 
2. Cells inside/outside cap plus uniform point: vertical displacement A W_s, kinetic change ≤Cδ E_s(A) under length shifts δs and transverse shifts δ A W_s. δ independent A. Thus simultaneous upper/lower. Binary root first-hit comparison s,2s via uniform Jensen triangle cost (doubling measures), strict shrink u_{2s}/u_s saved summability of bad thresholds. No control of geodesics uniformly in start required, just compare pairs. Large v detour comparison. 
3. N=n^4..2n^4−1. Join at first hit, pay CN^1/64=O(n^1/16), tilt centered exactly with rounding cost O(W^-1), telescope. Single annulus A localization uses dyadic e^-A^γ, remote via ordinary e^-(AQ)^γ. Brownian CM truncation via dyadic derivative telescope + strict second derivative from clipped function coefficient and monotone optimizer. Same σ for all x on fixed window required. Quantitative log^-5 -> summable log^-5/3 on k-ratios. Transfer inverse derivative using adjacent comparability of dg'. 
4. Scope unresolved test explicitly; no unconditional curvature inference. Source and PDF compiled clean and references tested. 
`,'>')
await eval(load("epfile"))("checks/stamps.md","04:20:22 UTC profiles-v1 submitted all four load('otsprof')=timestamps/20261213T042020Z-profiles-v1, cumulative first plus power confirmed.\n")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:20:39</summary>

````text
<current_time_reminder>It is 2026-12-13 04:20:39 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 04:20:42 UTC

The [tilted profiles draft](/home/scott/FPP-exponents/endpoint/profiles.pdf) is ready. It gives a proposed square-root increment bound under the useful-law assumptions. It also shows how a common Brownian approximation over nearby tilts would imply \(n^{1/3+o(1)}\), with a logarithmic rate sufficient for exact scaling. That approximation remains open. I’ve submitted the PDF and TeX hashes to all four timestamp calendars.

*Tool call — 2026-12-13 04:20:51*

````text
exec
await eval(load("ep"))("cat checks/shape.md | tail -70")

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
… [18839 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:20:51</summary>

````text
<current_time_reminder>It is 2026-12-13 04:20:51 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:21:15</summary>

**Defining Schur-convex functionals**

**Comparing scale functionals**

**Defining continuum flow**

</details>

*Tool call — 2026-12-13 04:21:26*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`2026-12-13 04:21 New effort spatial Brownian. In any scaling limit F centered stationary increments of tilted long flat at scales W=Q². N uniform. For ordered compact starting groups A,B with costs and gap h. H(F;A)=inf A+F. R=1/2∂gap E(H_A−H_B)^2 bounded positive by Dijkstra. IF R constant irrespective of A (B point) then differentiation wrt heights of A implies E[(F(y)−F(x)) f(F(z)−F(x),z≤x)]=0 by varying y≥x. Thus F continuous martingale (also reverse), stationary increments. If R independent given lag (lag density), ∂gap E min(H_A,H_B+c)=−κ E[tie], directly forces Gaussian. Need proof via regeneration at branch. 
`,'>')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:21:26</summary>

````text
<current_time_reminder>It is 2026-12-13 04:21:26 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:21:42</summary>

**Formalizing the generator argument**

</details>

*Tool call — 2026-12-13 04:21:42*

````text
exec
for(let name of ["otsintrinsic","otsreg","otsuse"])await eval(load("otscheck"))(load(name))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.5 seconds
Output:

{"chunk_id":"baabbc","wall_time_seconds":1.001259966,"session_id":27082,"original_token_count":0,"output":""}
{"chunk_id":"85a40f","wall_time_seconds":1.000936502,"session_id":57829,"original_token_count":0,"output":""}
{"chunk_id":"82b878","wall_time_seconds":1.001999221,"session_id":37793,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:21:46</summary>

````text
<current_time_reminder>It is 2026-12-13 04:21:46 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:21:46</summary>

````text
<command_sessions>running 37793 | exited; poll to collect 27082 57829</command_sessions>
````

</details>

*Tool call — 2026-12-13 04:21:48*

````text
exec
for(let session_id of [27082,57829,37793])text(await tools.write_stdin({session_id,chars:'',yield_time_ms:1000}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"c28675","wall_time_seconds":0.00001107,"exit_code":0,"original_token_count":269,"output":"Calendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction 375f77f1ee10fd04ff75462d2b3f89bf437c6d2b2f9ee56a21df7576e79ffab5; waiting for 6 confirmations\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 9781c4f6fc9184e84fb58626faeb0a893f2d1b7068b056de41fafad9d66b3040; waiting for 6 confirmations\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T04:21:44+00:00\",\n \"manifest_sha256\": \"b6a984beb70dbd098475cd3681aca1fc34d3dc27a89f770d251e5e27d3ae232c\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
{"chunk_id":"f859cd","wall_time_seconds":0.000007233,"exit_code":0,"original_token_count":269,"output":"Calendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction e9761dfd7a9daaedb09b993f915386c6c654c3a43c94cca18d2ec16096f914ae; waiting for 6 confirmations\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 9781c4f6fc9184e84fb58626faeb0a893f2d1b7068b056de41fafad9d66b3040; waiting for 6 confirmations\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T04:21:45+00:00\",\n \"manifest_sha256\": \"ed91da4bd3f87dff8ea5510b264b4325052dfb3f3ffc3c2b1aca5b2de19621f6\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
{"chunk_id":"841ecd","wall_time_seconds":0.000006973,"exit_code":0,"original_token_count":269,"output":"Calendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction e9761dfd7a9daaedb09b993f915386c6c654c3a43c94cca18d2ec16096f914ae; waiting for 6 confirmations\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opent
… [718 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:21:48</summary>

````text
<current_time_reminder>It is 2026-12-13 04:21:48 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:21:48</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 04:22:00*

````text
exec
await eval(load("ep"))("cat checks/martingale.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 04:21 New effort spatial Brownian. In any scaling limit F centered stationary increments of tilted long flat at scales W=Q². N uniform. For ordered compact starting groups A,B with costs and gap h. H(F;A)=inf A+F. R=1/2∂gap E(H_A−H_B)^2 bounded positive by Dijkstra. IF R constant irrespective of A (B point) then differentiation wrt heights of A implies E[(F(y)−F(x)) f(F(z)−F(x),z≤x)]=0 by varying y≥x. Thus F continuous martingale (also reverse), stationary increments. If R independent given lag (lag density), ∂gap E min(H_A,H_B+c)=−κ E[tie], directly forces Gaussian. Need proof via regeneration at branch. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:22:00</summary>

````text
<current_time_reminder>It is 2026-12-13 04:22:00 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:22:13</summary>

**Developing a maximal principle**

</details>

*Tool call — 2026-12-13 04:22:19*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Finite average R_h(A,B;r) over fixed h ≪r (marginal E response to gap change) bounded. For thin time ε(r), restricted strips with disjoint paths for A and B give exact average R_h forward on new random entrance inputs plus errors exp(-ε^-c)*r/h. For high/low extremal sequences, only need compare with probability much larger than this error, via forcing small d moves along cheap tubes in many independent thin slabs. Group support diameter may be L times gap. Aim contract via regenerating (moving center toward targets without long horizontal excursions). Hard because Markov support expands unconditionally and movement error proportional to 1/h. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:22:19</summary>

````text
<current_time_reminder>It is 2026-12-13 04:22:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:22:32*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Idea restrict only interface gap g'=(1-d)g, supports allowed unbounded on far sides. At h fixed, R_h inputs of very large diameter relative g may actually have gap response dominated scale ≫h where merger happens. Transfer to smaller scales via growth of geodesic widths. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:22:32</summary>

````text
<current_time_reminder>It is 2026-12-13 04:22:32 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:22:50</summary>

**Extending lag-based selection test**

</details>

*Tool call — 2026-12-13 04:22:54*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Need comparison R(merged A0,A1;B)−R(A0;B) when A1 inactive w.h.p. equals Cov((A0−A1)_+, B(y+h)−B(y))/h. Cauchy gives p^.5/√h. Key improve via averaging other *spatial translations* on scale where competition independent. Could use spatial covariance smoothing from BV and Ward for pair-selection. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:22:54</summary>

````text
<current_time_reminder>It is 2026-12-13 04:22:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:23:01*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Observation R_h fixed h can always split into R_{h/k} subgaps. h large compared to instantaneous gap supports helps error. Markov active state can keep h/g ratio small via discretization. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:23:01</summary>

````text
<current_time_reminder>It is 2026-12-13 04:23:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:23:10*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Idea bypass fixed configurations via harmonic observable of randomness *paths chosen by actual mergers*. Need R(A,B) carried by selected pair and path overlap. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:23:10</summary>

````text
<current_time_reminder>It is 2026-12-13 04:23:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:23:30</summary>

**Constructing invariant linear PDE**

**Comparing Brownian invariance criteria**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:23:36</summary>

**Exploring finite-partition generating functions**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:23:40</summary>

**Exploring tilt-coupling bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:23:59</summary>

**Recasting conditional collision**

**Analyzing overlap-energy bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:24:09</summary>

**Analyzing candidate-site probability**

**Testing star-triangle inequality**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:24:20</summary>

**Investigating shifted record measures**

**Analyzing conditional gradients**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:24:24</summary>

**Building a shift-based bound**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:24:34</summary>

**Verifying tilt-difference law**

**Deriving increment projection**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:24:37</summary>

**Exploring random layer shifts**

</details>

*Tool call — 2026-12-13 04:24:37*

````text
exec
await eval(load("ep"))("cat checks/verify_receipts.py; curl -fsS --max-time 8 https://mempool.space/api/blocks/tip/height")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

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
    'bitcoin_proof_count':nanchored,'pending_a
… [785 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:24:37</summary>

````text
<current_time_reminder>It is 2026-12-13 04:24:37 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 04:24:41 UTC

The first two Bitcoin archives are verified. The calendars have reported transactions for three later drafts, and I’m still waiting for their confirmed proofs. On the math side, I’m looking for a way to prove the profile comparison from the way competing paths merge.

<details><summary>Reasoning summary — 2026-12-13 04:24:59</summary>

**Developing translation coupling**

</details>

*Tool call — 2026-12-13 04:25:05*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`NEW idea negative association of increments of tilted F_N. For x1<x2≤x3<x4, a given edge at fixed environment sensitivity of F along x S_e=1 if edge used, contiguous interval of starts by planarity. Thus (S2−S1)(S4−S3)≤0. For two-sample differences at edge fixed others, S_e indicator of interval? integrated threshold may be unimodal (not rectangle), differences of two rising slopes same sign. Need single edge switch threshold contiguous *unimodal heights*. Mixed environments covariance via interpolation challenging. Need explore exact NA via planar switching. If NA, linear variance growth + CLT by blocked independence approximation and monotone convergence, uniform in slopes and lengths via stationary limits. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:25:05</summary>

````text
<current_time_reminder>It is 2026-12-13 04:25:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:25:16*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Directed vertex recursion F'_i=min(F_i,F_{i+1})+V_i, D'_i=D_i^++D_{i+1}^-+V_{i+1}−V_i. Splitting D_i into D_i^+,D_i^- creates positive covariance, injection opposite sign. Stationarity balances total. Need exploit covariance stationarity for mass splits. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:25:16</summary>

````text
<current_time_reminder>It is 2026-12-13 04:25:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:25:22*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Stationarity Y_i current gives E[(Y_i−Y_j)S_{i,j}]=½ E(Y_i−Y_j)² per pair. Shock structure functions. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:25:22</summary>

````text
<current_time_reminder>It is 2026-12-13 04:25:22 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:25:41</summary>

**Refining covariance derivation**

</details>

---

### Scott — 2026-12-13 04:25:41 UTC

You can start putting your papers and other research artifacts in a subdirectory of the repo "FPP-fluctuations" - this repo was started by another agent who is lean formalizing your papers. Please also make a README for your research subdirectory with hashes and time stamp info for all the PDFs you've made. Keep this subdirectory current. And keep going, your are making historic progress on this important problem and I'm very proud of you.

<details><summary>Context added by the Codex harness — 2026-12-13 04:25:41</summary>

````text
<current_time_reminder>It is 2026-12-13 04:25:41 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 04:25:45 UTC

I’ll locate `FPP-fluctuations`, check its conventions, and add a research subdirectory with the papers, sources, and a README listing each PDF’s hash and Bitcoin proof status. I’ll keep that directory current as the proofs and timestamp receipts develop.

*Tool call — 2026-12-13 04:25:47*

````text
exec
text(await tools.exec_command({cmd:`pwd; ls -d /home/scott/*FPP*; find /home/scott -maxdepth 3 -type d -iname '*fpp*' | head -40; ls -lah /home/scott/FPP-fluctuations/`}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.8 seconds
Output:

{"chunk_id":"1c9b41","wall_time_seconds":0.599235563,"exit_code":0,"original_token_count":728,"output":"/home/scott\n/home/scott/FPP-exponents\n/home/scott/FPP-fluctuations\n/home/scott/FPP-variance\n/home/scott/FPP-fluctuations\n/home/scott/FPP-fluctuations/FPPFluctuations\n/home/scott/.claude/projects/-home-scott-fpp-wt-p1-A2\n/home/scott/.claude/projects/-home-scott-fpp-wt-p1-S\n/home/scott/.claude/projects/-home-scott-fpp-wt-p3-S\n/home/scott/.claude/projects/-home-scott-data-fpp-lean-wt-audit2\n/home/scott/.claude/projects/-home-scott-data-fpp-lean-wt-audit3\n/home/scott/.claude/projects/-home-scott-data-fpp-lean-wt-audit4\n/home/scott/.claude/projects/-home-scott-fpp-wt-p1-A1\n/home/scott/.claude/projects/-home-scott-fpp-wt-p2-A2\n/home/scott/.claude/projects/-home-scott-fpp-wt-p2-S\n/home/scott/.claude/projects/-home-scott-data-fpp-lean-wt-audit\n/home/scott/.claude/projects/-home-scott-data-fpp-lean-repo\n/home/scott/.claude/projects/-home-scott-data-fpp-lean-wt-audit5\n/home/scott/.claude/projects/-home-scott-data-fpp-lean\n/home/scott/.claude/projects/-home-scott-FPP-Geodesics-dev\n/home/scott/.claude/projects/-home-scott-fpp-wt-p2-A1\n/home/scott/.claude/projects/-home-scott-data-fpp-lean-notes-plan\n/home/scott/.claude/projects/-home-scott-FPP-VAR-BOUND\n/home/scott/mining/nitromannitol/FPP-variance\n/home/scott/mining/nitromannitol/FPP-Geodesics\n/home/scott/fpp-paper-tex\n/home/scott/removed-repos-archive-2026-11-30/fpp\n/home/scott/FPP-exponents\n/home/scott/FPP-variance\n/home/scott/data/fpp-timestamps\n/home/scott/data/fpp-review\n/home/scott/data/fpp-lean\n/home/scott/.cache/claude-cli-nodejs/-home-scott-FPP-VAR-BOUND-wt-w14\n/home/scott/.cache/claude-cli-nodejs/-home-scott-FPP-VAR-BOUND-wt-w22\n/home/scott/.cache/claude-cli-nodejs/-home-scott-fpp-wt-p1-A2\n/home/scott/.cache/claude-cli-nodejs/-home-scott-fpp-wt-p1-S\n/home/scott/.cache/claude-cli-nodejs/-home-scott-fpp-wt-p3-S\n/home/scott/.cache/claude-cli-nodejs/-home-scott-data-fpp-lean-wt-audit2\n/home/scott/.cache/claude-cli-nodejs/-home-scott-FPP-VAR-BOUND-wt-w18\n/home/scott/.cache/claude-cli-nodejs/-home-scott-FPP-VAR-BOUND-wt-w2\n/home/scott/.cache/claude-cli-nodejs/-home-scott-data-fpp-lean-wt-audit3\n/home/scott/.cache/claude-cli-nodejs/-home-scott-FPP-VAR-BOUND-wt-w1\n/home/scott/.cache/claude-cli-nodejs/-home-scott-FPP-VAR-BOUND-wt-w3\n/home/scott/.cache/claude-cli-nodejs/-home-scott-data-fpp-lean-wt-audit4\ntotal 52K\ndrwxr-x---+   6 scott scott 4.0K Dec 13 00:58 .\ndrwxr-x---+ 137 scott scott  12K Dec 13 04:23 ..\ndrwxr-x---+   8 scott scott 4.0K Dec 13 00:58 .git\n-rw-r-----+   1 scott scott   23 Dec 13 00:52 .gitignore\ndrwxr-x---+   2 scott scott 4.0K Dec 13 00:52 FPPFluctuations\n-rw-r-----+   1 scott scott   29 Dec 13 00:52 FPPFluctuations.lean\n-rw-r-----+   1 scott scott  662 Dec 13 00:52 README.md\ndrwxr-x---+   2 scott scott 4.0K Dec 13 00:58 docs\n-rw-r-----+   1 scott scott  591 Dec 13 00:52 lakefile.lean
… [120 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:25:47</summary>

````text
<current_time_reminder>It is 2026-12-13 04:25:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:25:54*

````text
exec
store("ffdir","/home/scott/FPP-fluctuations")
store("ff",`async(cmd,max_output_tokens=3500)=>{let r=await tools.exec_command({cmd,workdir:load("ffdir"),max_output_tokens}); text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}`)
await eval(load("ff"))("git status --short --branch; git log -3 --oneline; git branch -avv; git remote -v; cat README.md .gitignore; ls -la docs source; find . -name AGENTS.md; for f in docs/*.md; do head -32 \"$f\"; done")
await eval(load("cc"))(`ls -lh *.pdf endpoint/*.pdf; ls -l endpoint/timestamps; find . -name '*.pdf' -not -path '*/build/*' -not -path './endpoint/timestamps/*' -printf '%p %s\\n' | sort | head -90; ls endpoint/checks/frozen* | head -80`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

## main...origin/main
294532d Input map: draft inputs against FPP-variance's IsotropicVariance library
8296be9 Repository skeleton: pinned source draft, Lake setup on FPP-variance
* main                294532d [origin/main] Input map: draft inputs against FPP-variance's IsotropicVariance library
  remotes/origin/main 294532d Input map: draft inputs against FPP-variance's IsotropicVariance library
origin	https://github.com/scottnarmstrong/FPP-fluctuations.git (fetch)
origin	https://github.com/scottnarmstrong/FPP-fluctuations.git (push)
# FPP-fluctuations (private)

Working repository for a Lean 4 / Mathlib formalization of a proposed proof that, for planar
rotation-invariant first-passage percolation (the model of Armstrong–Bou-Rabee, Assumption A
with d = 2),

    E exp[ (|T_s − μ s| / (C s^{1/3}))^{3/2} ] ≤ 2   for all s ≥ 1,

in particular Var T_s ≤ C s^{2/3}.

**Status.** The source proof (`source/growth.tex`, pinned in `source/SHA256SUMS`) is under
independent review. No formalization work has started yet.

Dependencies: Mathlib and [FPP-variance](https://github.com/nitromannitol/FPP-variance)
(Lean toolchain and Mathlib pin shared with FPP-variance and FPP-Geodesics).
.lake/
*.olean
/build/
docs:
total 28
drwxr-x---+ 2 scott scott  4096 Dec 13 00:58 .
drwxr-x---+ 6 scott scott  4096 Dec 13 00:58 ..
-rw-r-----+ 1 scott scott 17739 Dec 13 00:58 INPUT-MAP.md

source:
total 508
drwxr-x---+ 2 scott scott   4096 Dec 13 00:52 .
drwxr-x---+ 6 scott scott   4096 Dec 13 00:58 ..
-rw-r-----+ 1 scott scott    154 Dec 13 00:52 SHA256SUMS
-rw-r-----+ 1 scott scott 421473 Dec 13 00:52 growth.pdf
-rw-r-----+ 1 scott scott  85774 Dec 13 00:52 growth.tex
<!-- Survey of 2026-12-13 (read-only, no build): inputs of source/growth.tex vs the IsotropicVariance library of FPP-variance @95ee324. -->

# Input map: `growth.tex` against FPP-variance

Nothing was built or compiled. FPP-variance has no `.lake`, so for Mathlib I read the checkout at `/home/scott/A-free-measures/.lake/packages/mathlib`. It has the same pinned rev (`065356127b…`) as `/home/scott/FPP-variance/lake-manifest.json`.

All paths below are under `/home/scott/FPP-variance/IsotropicVariance/` unless noted. "Free" means unrestricted passage time.

## 0. Main structural mismatch

AB's Lean proves everything by induction on the length N, with the fixed scale `Q_s = A s^{1/2-1/K}` (`K ≥ 10`, so the exponent lies in [2/5, 1/2)). The standing hypotheses are `Paper.Premise` and `Standing` (`Paper/Defs/Scales.lean`), and every estimate is stated for that `Q K A s`.

The draft instead uses an unknown scale `q(s)` with a running-maximum envelope `R(t)` (ρ = 1/100) and records. So AB's contracts are not reusable as stated. Only some proof engines are generic, and the real work is re-parametrizing the scale.

AB's dimension is general (`d = m+1`, and the plane is `m = 1`). Its noise model is abstract: σ-algebras `info S`, with no restriction maps.

## 1. Lean core

… [4708 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:25:54</summary>

````text
<current_time_reminder>It is 2026-12-13 04:25:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:26:02*

````text
exec
await eval(load("cc"))(`cat endpoint/${load("otsbase")}/SHA256SUMS; head -25 endpoint/${load("otsbase")}/verified.json; cat /home/scott/FPP-fluctuations/source/SHA256SUMS; find . -iname '*.pdf' -not -path './endpoint/timestamps/*' -not -path '*/references/*' -print0 | xargs -0 sha256sum | sort -k1; ls -a; ls -a endpoint/checks | head -135`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

cc8101507032873ee118c23028e86325e478a3caf4b5950e030c978d5a86095d  aperture.pdf
91bdd194a65f990989fa56cec5bc7d0fac1c460f00c58110879bda41c73f6ed6  collision.pdf
faa9e4b0aeb3887e7d977dc6dde4679780f9b296954f6f784de1e3bcd14f76a7  contact.pdf
99c148aad649ee2993d181f5a1b80f2932998cab9144711b5837599260008a64  corridors.pdf
092ebaf264fbba280dde5a9b9d59d3df677b531f9b9ffedafe48b2d92254603b  euclidean.pdf
2e6e6ca4d847ec802ff8277e801fc54380930d580bcb39536500aeb6520bf3b6  fluctuations.pdf
b96e56fa481194883635d6ccfb312cf36720edfe58764af897d345d5f09c9131  growth.pdf
75919fa19dace54522f0df9bf5b3b041dbedb0f8c31186384b7683de399f5bb5  kicks.pdf
42cebf8f7f6de4f1284a4bcda4e2a6926eeee693ea059e6494da529ae9627b9e  lattice.pdf
94bebe64052475511c36e80669b45e0c7a257c8653d2937c7ac3880519964008  linear.pdf
e451590ae2929d42c33fc4f253a1911de35feebb8853755456a53007f9f5f981  links.pdf
644cb1efe0ee99dc67506237c397323e800dcd5e6857a188c09dcda377d81c75  lower.pdf
9392fe46ba295347df64c07f01b292d28446f6765099a3f447fdd1a4be576a69  outward.pdf
0fa7d088f2de5f12a842a7c05649e4ff6eff148fac22b8fac046f846f757950e  overlap.pdf
081064efe473b7acd7857daf47eb2ee9cb923fd0e5baebeb9e160f0b48ea555b  peano.pdf
ec804a6b7b89511e1cfbc9701f47db4bad9a587e4d8460f02d5db0c831a7eb85  powers.pdf
758e46cb5cb41d9dcf490e0b11e7c96e9c05c24ae70ada505be616603e18264b  predictions.pdf
f930bc9ce6eb984483b7d141d0af25e715f745d82d995a92126be6529429de85  rotations.pdf
9e84be2967f6b045894f350db2ac3ff20fe7124b905569a3a5252231f67d940b  scales.pdf
904538b5a0294b9bec22960141c2112aedc51615defc1fd3655e11c99be8491e  separating.pdf
02687f6dbe7d2696118e73336a5bcc7a5dc0597029953377181978de36a4239c  separation.pdf
ec05bcb33974896b2ab334380cf08dd9ed5d9e9918e8a1c7349d3e7d805ef466  shears.pdf
c805b2d2e81dead613e8d9c3a7d36f1d6e3efb14b638279824bf081ca476525a  support.pdf
7d6452b74d2a30cff8c58e35560ed1054b395bb9cc9f40f1d860a55734e24a57  variation.pdf
fbb41bf6815ba247f1155ef8d8d7e6032d5b4967918577d3e897c60f70779a3d  aperture.tex
db59149630910593f791fe105adf887f9adabcd89dd48a0a79682b504846385f  collision.tex
53532ca2601dadcb681e4694ab3d3ba880c08a28a4b69c947ea9556bede01a7b  contact.tex
b0de40bc7cb2474c488d145f85dd5ba3901310df62df84b8ec7b38e8e138f89b  corridors.tex
98229787287b971cdc6f9de434e800a85d4841ec8d66faad88a2a92cf3311791  euclidean.tex
6669c465b4abdde9351f0894cf82b166136b789abcaa4b73aeafb6f8e73c8f4c  fluctuations.tex
2b8d81a4c56c36b61d931f4c1be9f2c800199c5ed0b1d85dd019cba59f1046ce  growth.tex
0caa0e795e59654edbafc77e3684d97a7fe6de4835b772afe2f9e73c2b4dc9b5  kicks.tex
fb267a37a68820b9f90c4a39e9427f15189ccf97d9fe0914ecc997d8a778cfb5  lattice.tex
2dca3685254fa3c464a80379e7a487acb4f396300dbdb4e62fae2cd2315f6bd0  linear.tex
bb75d935f66540792a1c2999a6746362f3ec5112737075f6b9fb172cdad03a5b  links.tex
3635bc79d58e0087280420faa6efdf0eea63c30fdd2e88b603226ab3b5b9cd3d  lower.tex
28521881326fbd8ac7fba3fc2a920bd67a484dc24d3cf1a3b53111dc0141949f  outward.tex
8735c06e3fe5f9a328c8672918db655398fd9c7cd01f3f35c
… [15145 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:26:02</summary>

````text
<current_time_reminder>It is 2026-12-13 04:26:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:26:08*

````text
exec
await eval(load("ep"))(`cat checks/{growth-v1,aperture-v1,shears-v1,corridors-v1}.sha256; head -20 checks/frozen-v1; pdfinfo checks/build/op.pdf | head -18; pdftotext -f 1 -l 1 checks/build/op.pdf - | head -16; ls -l *.zip ../*.zip; ls -l checks/build/op*; ls -l ../checks | head -40; python - <<'PY'
import os,hashlib,glob,zipfile
for ar in glob.glob('../*.zip')+glob.glob('*.zip'):
 print(ar)
 z=zipfile.ZipFile(ar)
 for f in z.namelist():
  if f.endswith('.pdf'):print(hashlib.sha256(z.read(f)).hexdigest()[:14],f)
PY`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

cda2114a9599e2ac9d092a1b90666496d1c7d014edcb195d044a925dc4b78df0  growth.tex
f0683a1dd61f205393467e0469ef64e6dd4bd02aeaf5771ce43381b1966b8968  growth.pdf
12ef531efca6938e20f889a26060d22fb82ef6f63bdd0a712ede98b527dc7607  aperture.tex
78603a2ea05773819ae7e3b1cb7543fc403ac42373f057baf86d91d28e50a838  aperture.pdf
a9713304a72cbfa4416613fc5c080ce8365785c472f64ab64c3aa957b8d87c65  shears.tex
739a4d55d852e0fea85e20c457e8e28a563bb10f27d6c2dcbceccf248ecc7d93  shears.pdf
f4f061e4a2bb459ad034638b3876a57cc3ca764026a8a68556d6b3789aa137d9  corridors.tex
6788d000f0cf26456e3ad6b94258659894bfe43fbc5d35980d65ef5e54e29986  corridors.pdf
95ee324efc21343ba0149ef092418dffaf728ace
db59149630910593f791fe105adf887f9adabcd89dd48a0a79682b504846385f  collision.tex
6669c465b4abdde9351f0894cf82b166136b789abcaa4b73aeafb6f8e73c8f4c  fluctuations.tex
2cd859d0c4746f346ad823f5584f432ffff91862f3be6aad52a5b8742277a32c  separation.tex
a48f20a0a2371ef68e94f67d0c5d31b62fba8023c358486448687267290acb02  variation.tex
d2aa2242b04bb045f692f79d682c0c8a48dbc261a780739baa5d05a62ed1d988  ../FPP-variance/papers/CurvatureVariance.pdf
ca5be001fc220c729d7bb8923c06580db9218ae7d60c97085617de8c43ded631  ../FPP-variance/papers/IsotropicVariance.pdf
Title:           
Subject:         
Keywords:        
Author:          
Creator:         LaTeX with hyperref package
Producer:        pdfTeX-1.40.12
CreationDate:    Tue Nov  1 00:28:46 2016 UTC
ModDate:         Tue Nov  1 00:28:46 2016 UTC
Custom Metadata: yes
Metadata Stream: no
Tagged:          no
UserProperties:  no
Suspects:        no
Form:            none
JavaScript:      no
Pages:           25
Encrypted:       no
Page size:       595.276 x 841.89 pts (A4)
The box-crossing property for critical
two-dimensional oriented percolation

arXiv:1610.10018v1 [math.PR] 31 Oct 2016

Duminil-Copin, H ∗

Tassion, V. †

Teixeira, A. ‡

November 1, 2016

Abstract
We consider critical oriented Bernoulli percolation on the square
lattice Z2 . We prove a Russo-Seymour-Welsh type result which allows us to derive several new results concerning the critical behavior:
ls: cannot access '*.zip': No such file or directory
-rw-r-----+ 1 scott scott 1111209 Dec 12 16:39 ../FPP-collision-notes.zip
-rw-r-----+ 1 scott scott 1464851 Dec 12 17:24 ../FPP-variation-notes.zip
-rw-r-----+ 1 scott scott 1402436 Dec 12 23:54 checks/build/op.pdf
total 480
-rw-r-----+ 1 scott scott 76994 Dec 12 15:15 Curvature.txt
-rw-r-----+ 1 scott scott 83094 Dec 12 15:15 Isotropic.txt
-rw-r-----+ 1 scott scott  2059 Dec 12 15:40 README.md
-rw-r-----+ 1 scott scott   388 Dec 12 15:40 SHA256SUMS
-rw-r-----+ 1 scott scott  2518 Dec 12 15:36 amend.py
-rw-r-----+ 1 scott scott  6639 Dec 12 15:38 build.txt
-rw-r-----+ 1 scott scott   322 Dec 12 16:39 collision-SHA256SUMS
-rw-r-----+ 1 scott scott  6515 Dec 12 16:39 collision-build.txt
-rw-r-----+ 1 scott scott  2995 Dec 12 16:39 collision-review.md
-rw-r-----+ 1 scott scott  4237 Dec 12 16:39 collision.aux
-r
… [1700 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:26:08</summary>

````text
<current_time_reminder>It is 2026-12-13 04:26:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:26:13*

````text
exec
await eval(load("ep"))(`python - <<'PY'
from pathlib import Path
import hashlib
for f in sorted(Path('checks').glob('*.sha256')):
 for row in f.read_text().splitlines():
  h,p=row.split('  ')
  if hashlib.sha256(Path(p).read_bytes()).hexdigest()!=h:print(f.name,h,p)
PY
ls -l *tex; head -30 checks/shears-v1.sha256; ls -l /home/scott/FPP-exponents/endpoint/timestamps/20261213T021053Z-current/prior/ | head -55; cat ../checks/SHA256SUMS ../checks/{variation,collision}-SHA256SUMS`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

aperture-v1.sha256 12ef531efca6938e20f889a26060d22fb82ef6f63bdd0a712ede98b527dc7607 aperture.tex
aperture-v1.sha256 78603a2ea05773819ae7e3b1cb7543fc403ac42373f057baf86d91d28e50a838 aperture.pdf
corridors-v1.sha256 f4f061e4a2bb459ad034638b3876a57cc3ca764026a8a68556d6b3789aa137d9 corridors.tex
corridors-v1.sha256 6788d000f0cf26456e3ad6b94258659894bfe43fbc5d35980d65ef5e54e29986 corridors.pdf
growth-v1.sha256 cda2114a9599e2ac9d092a1b90666496d1c7d014edcb195d044a925dc4b78df0 growth.tex
growth-v1.sha256 f0683a1dd61f205393467e0469ef64e6dd4bd02aeaf5771ce43381b1966b8968 growth.pdf
lattice-v1.sha256 cf3c4d7f343eeab02a57034bc6646972e7e900c72ea09c44e1fd662d28ef0cdf lattice.tex
lattice-v1.sha256 736fc10dfb8d0e2650eafb1b5bfa70c814caff9d8bda4269e8732d7d9bddc440 lattice.pdf
outward-v1.sha256 c0a28707618348a97710bfae3447979eebd6a3f9460a4f2652f13f1f33113d66 outward.tex
outward-v1.sha256 561a7f39dc8d416645dfeb74afca662caf8c0965a6ece7a4c819974be19458ab outward.pdf
rotations-v1.sha256 6dd1031726eeefa79011a614d4fbd6823bf3a9949e39257379782129a8521f4d rotations.tex
rotations-v1.sha256 40080c6e37c2a1ac7e6dddd0d4e6b4c70395fa2afee1d878361a5f3aebbda465 rotations.pdf
scales-v1.sha256 b60d02207d4073585490c34170340cc4fa2def5e255dcfb4993b99869949ce82 scales.tex
scales-v1.sha256 33ae7a962d959f1625dccf859e70ad19f786b084f62516c2bda6b6d56b660b93 scales.pdf
separating-v1.sha256 7016efc28d6f4ba24781ebf57b3e9c114e5ebf5d94fab206f9f8b06bcac9c0d0 separating.tex
separating-v1.sha256 4f7dfb7f3fc8be4f982b177c7b5384abda8ac4954493a72cba8005fc8a2e66df separating.pdf
shears-v1.sha256 a9713304a72cbfa4416613fc5c080ce8365785c472f64ab64c3aa957b8d87c65 shears.tex
shears-v1.sha256 739a4d55d852e0fea85e20c457e8e28a563bb10f27d6c2dcbceccf248ecc7d93 shears.pdf
-rw-r-----+ 1 scott scott  67283 Dec 13 01:13 aperture.tex
-rw-r-----+ 1 scott scott  44701 Dec 12 22:11 contact.tex
-rw-r-----+ 1 scott scott  51643 Dec 13 01:43 corridors.tex
-rw-r-----+ 1 scott scott  33062 Dec 12 18:25 euclidean.tex
-rw-r-----+ 1 scott scott  85774 Dec 12 23:30 growth.tex
-rw-r-----+ 1 scott scott  72885 Dec 13 03:06 intrinsic.tex
-rw-r-----+ 1 scott scott  39524 Dec 12 18:49 kicks.tex
-rw-r-----+ 1 scott scott  75730 Dec 12 23:54 lattice.tex
-rw-r-----+ 1 scott scott  23996 Dec 12 19:11 linear.tex
-rw-r-----+ 1 scott scott  31304 Dec 12 18:05 links.tex
-rw-r-----+ 1 scott scott  24157 Dec 12 21:37 lower.tex
-rw-r-----+ 1 scott scott  31576 Dec 13 04:06 microscopic.tex
-rw-r-----+ 1 scott scott  56341 Dec 13 00:10 outward.tex
-rw-r-----+ 1 scott scott  38532 Dec 13 00:33 overlap.tex
-rw-r-----+ 1 scott scott 125561 Dec 13 01:59 peano.tex
-rw-r-----+ 1 scott scott  66179 Dec 13 02:32 power.tex
-rw-r-----+ 1 scott scott  27211 Dec 12 21:10 powers.tex
-rw-r-----+ 1 scott scott  17137 Dec 12 20:24 predictions.tex
-rw-r-----+ 1 scott scott  38422 Dec 13 04:20 profiles.tex
-rw-r-----+ 1 scott scott  41730 Dec 13 03:22 regularity.tex
-rw-r-----+ 1 scott scott  37868 Dec 12 20:50 rotations.
… [4714 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:26:14</summary>

````text
<current_time_reminder>It is 2026-12-13 04:26:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:26:21*

````text
exec
text(load("compileEP"));await eval(load("ep"))(`cat checks/scope.md | head -21; for f in growth aperture shears corridors scales;do pdfinfo "$f.pdf" | grep -E 'Date|pdfTeX'; tail -c 285 "$f.pdf" | strings | tail -10;done;command -v qpdf; command -v mutool; command -v pdftex; pdflatex --version | head -2; for f in ../*.tex *.tex;do echo "==\${f%.*}"; grep -A1 '^\\\\title{' "$f" | head -2; done`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

async(name)=>await eval(load("ep"))("mkdir -p checks/build && latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=checks/build "+name+".tex > checks/build/"+name+".compile 2>&1 && cp checks/build/"+name+".pdf ./ && pdfinfo "+name+".pdf | grep Pages; grep -niE '^!|overfull|underfull|warning|^l\\.' checks/build/"+name+".log | head -40")
# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.
Producer:        pdfTeX-1.40.22
CreationDate:    Sat Dec 12 23:30:05 2026 UTC
ModDate:         Sat Dec 12 23:30:05 2026 UTC
?G5'
2)+|
endstream
endobj
startxref
419676
%%EOF
Producer:        pdfTeX-1.40.22
CreationDate:    Sun Dec 13 01:13:13 2026 UTC
ModDate:         Sun Dec 13 01:13:13 2026 UTC
MInp
7ngx
endstream
endobj
startxref
380488
%%EOF
Producer:        pdfTeX-1.40.22
CreationDate:    Sat Dec 12 22:53:08 2026 UTC
ModDate:         Sat Dec 12 22:53:08 2026 UTC
LI0%
K	/%
K	/%
endstream
endobj
startxref
425580
%%EOF
Producer:        pdfTeX-1.40.22
CreationDate:    Sun Dec 13 01:43:17 2026 UTC
ModDate:         Sun Dec 13 01:43:17 2026 UTC
_x5n
_?K<
hoIt
%F?LL
endstream
endobj
startxref
347585
%%EOF
Producer:        pdfTeX-1.40.22
CreationDate:    Sun Dec 13 02:09:06 2026 UTC
ModDate:         Sun Dec 13 02:09:06 2026 UTC
0'aN
endstream
endobj
startxref
355147
%%EOF
/usr/bin/pdftex
pdfTeX 3.141592653-2.6-1.40.22 (TeX Live 2022/dev/Debian)
kpathsea version 6.3.4/dev
==../collision
\title{Collision estimates at a transverse cut}
\author{\normalsize Research note for discussion \quad\textbullet\quad Proposed proofs}
==../fluctuations
\title{Angular errors and the fluctuation exponent\\in first-passage percolation}
\author{\normalsize Research note for discussion \quad\textbullet\quad Proposed proof}
==../separation
\title{Power decay of collisions after resampling the future\\in planar isotropic first-passage percolation}
\author{\normalsize Proposed proof for discussion \quad\textbullet\quad Not independently verified}
==../variation
\title{Quadratic variation of profile differences\\in planar first-passage percolation}
\author{\normalsize Proposed argument for 
… [4827 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:26:21</summary>

````text
<current_time_reminder>It is 2026-12-13 04:26:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:26:27*

````text
exec
await eval(load("ep"))(`strings -n 8 growth.pdf | grep -E '^/(ID|CreationDate|ModDate)|^ *<< /ID' | tail -10; strings /usr/bin/pdftex | grep -E 'D:|%Y|pdftexbanner|pdftrailerid|getcwd|Id.*md5' | head -22; ls -la checks/build/*growth* | head; git -C /home/scott/FPP-fluctuations status --short; ls -l --full-time checks/{aperture,corridors,growth,lattice,outward,rotations,scales,separating,shears}-v1.{sha256,tex}`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

/CreationDate (D:20261212233005Z)
/ModDate (D:20261212233005Z)
/ID [<CE96BCC4D937EEC68D1AC98F01E57A7C> <CE96BCC4D937EEC68D1AC98F01E57A7C>]
xgetcwd
D:%Y%m%d%H%M%S
pdftexbanner
\pdftrailerid
-rw-r-----+ 1 scott scott   9760 Dec 12 23:30 checks/build/growth.aux
-rw-r-----+ 1 scott scott  14931 Dec 12 23:30 checks/build/growth.compile
-rw-r-----+ 1 scott scott  16750 Dec 12 23:30 checks/build/growth.fdb_latexmk
-rw-r-----+ 1 scott scott  51770 Dec 12 23:30 checks/build/growth.fls
-rw-r-----+ 1 scott scott  25846 Dec 12 23:30 checks/build/growth.log
-rw-r-----+ 1 scott scott   3999 Dec 12 23:30 checks/build/growth.out
-rw-r-----+ 1 scott scott 421473 Dec 12 23:30 checks/build/growth.pdf
-rw-r-----+ 1 scott scott  83848 Dec 12 23:21 checks/build/growth.txt
-rw-r-----+ 1 scott scott   158 2026-12-13 01:11:29.424652148 +0000 checks/aperture-v1.sha256
-rw-r-----+ 1 scott scott 61214 2026-12-13 01:11:29.424652148 +0000 checks/aperture-v1.tex
-rw-r-----+ 1 scott scott   160 2026-12-13 01:38:52.504060077 +0000 checks/corridors-v1.sha256
-rw-r-----+ 1 scott scott 49688 2026-12-13 01:38:52.504060077 +0000 checks/corridors-v1.tex
-rw-r-----+ 1 scott scott   154 2026-12-12 23:21:33.565275041 +0000 checks/growth-v1.sha256
-rw-r-----+ 1 scott scott 82896 2026-12-12 23:21:33.565275041 +0000 checks/growth-v1.tex
-rw-r-----+ 1 scott scott   156 2026-12-12 23:52:46.430188764 +0000 checks/lattice-v1.sha256
-rw-r-----+ 1 scott scott 75277 2026-12-12 23:52:46.430188764 +0000 checks/lattice-v1.tex
-rw-r-----+ 1 scott scott   156 2026-12-13 00:10:06.329287742 +0000 checks/outward-v1.sha256
-rw-r-----+ 1 scott scott 56492 2026-12-13 00:10:06.329287742 +0000 checks/outward-v1.tex
-rw-r-----+ 1 scott scott   160 2026-12-12 20:05:32.735711370 +0000 checks/rotations-v1.sha256
-rw-r-----+ 1 scott scott 20442 2026-12-12 20:05:32.735711370 +0000 checks/rotations-v1.tex
-rw-r-----+ 1 scott scott   154 2026-12-13 02:07:52.862707110 +0000 checks/scales-v1.sha256
-rw-r-----+ 1 scott scott 52337 2026-12-13 02:07:52.854707170 +0000 checks/scales-v1.tex
-rw-r-----+ 1 scott scott   162 2026-12-13 00:18:35.669151806 +0000 checks/separating-v1.sha256
-rw-r-----+ 1 scott scott 45509 2026-12-13 00:18:35.665151838 +0000 checks/separating-v1.tex
-rw-r-----+ 1 scott scott   154 2026-12-12 22:51:48.983164654 +0000 checks/shears-v1.sha256
-rw-r-----+ 1 scott scott 93813 2026-12-12 22:51:48.979164682 +0000 checks/shears-v1.tex

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:26:27</summary>

````text
<current_time_reminder>It is 2026-12-13 04:26:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:26:33*

````text
exec
await eval(load("ep"))(`python - <<'PY'
from pathlib import Path
import hashlib, itertools
target='ce96bcc4d937eec68d1ac98f01e57a7c'
for sep in ['','/',' ','\\x00']:
 for pdf in ['checks/build/growth.pdf','growth.pdf','growth','./growth.pdf']:
  for pre,post in itertools.product(['D:',''],['Z','']):
   for loc in [str(Path.cwd()),str(Path.cwd()/'checks/build'),'']:
    s=pre+'20261212233005'+post+loc+sep+pdf
    if hashlib.md5(s.encode()).hexdigest()==target:print('match',s)
PY`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

match D:20261212233005Zchecks/build/growth.pdf

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:26:33</summary>

````text
<current_time_reminder>It is 2026-12-13 04:26:33 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 04:26:38 UTC

I found 30 current PDFs and nine earlier versions whose hashes and TeX sources are already in the first Bitcoin archive. The earlier PDF files were overwritten. I’ll rebuild those nine locally, one at a time on a single CPU, and retain a rebuilt file only if it matches the original SHA-256 exactly. The repo’s pinned `growth.tex` and `growth.pdf` already match my current copies.

*Tool call — 2026-12-13 04:26:50*

````text
exec
await eval(load("epfile"))('checks/reproduce.py',String.raw`"""Recover original frozen PDFs from frozen TeX and authenticated digests.
Only a byte-identical result can be written to 'recovered'. The timestamps
in the OpenTimestamps archive apply to the historical manifest.
Run manually inside endpoint/. Temporary builds are single threaded."""
from pathlib import Path
import tempfile,hashlib,subprocess,re,datetime
H=lambda b:hashlib.sha256(b).hexdigest()
prior=Path('timestamps/20261213T021053Z-current/prior')
out=Path('checks/recovered')
out.mkdir(exist_ok=True)
for old in sorted(prior.glob('*-v1.sha256')):
    name=old.stem[:-3]
    target,tex=None,None
    for ln in old.read_text().splitlines():
        if ln.endswith('.pdf'): target=ln.split()[0]
        if ln.endswith('.tex'): tex=ln.split()[0]
    if not target or target==H(Path(name+'.pdf').read_bytes()): continue
    f=out/(old.stem+'.pdf')
    if f.exists():
        assert H(f.read_bytes())==target
        print('previous match', name, flush=True)
        continue
    src=old.with_suffix('.tex')
    assert H(src.read_bytes())==tex
    with tempfile.TemporaryDirectory(dir='checks') as td:
        w=Path(td)
        (w/(name+'.tex')).write_bytes(src.read_bytes())
        subprocess.run(['latexmk','-pdf','-interaction=nonstopmode','-halt-on-error','-outdir=checks/build',name+'.tex'],cwd=w,stdout=subprocess.DEVNULL,stderr=subprocess.STDOUT,check=True)
        p=Path('checks/build')/(name+'.pdf')
        b=(w/p).read_bytes()
        stamp=re.search(rb'/CreationDate \((D:\d{14}Z)\)',b)[1]
        trailer=re.search(rb'/ID \[<([0-9A-F]{32})>',b)[1]
        def docid(dt):
            return hashlib.md5(dt+str(p).encode()).hexdigest().upper().encode()
        assert docid(stamp)==trailer
        # Try original compile time in the interval before the lockfile was made.
        for j in range(-1,1801):
            utc=datetime.datetime.fromtimestamp(int(old.stat().st_mtime)-j,datetime.timezone.utc)
            dt=utc.strftime("D:%Y%m%d%H%M%SZ").encode()
            candidate=b.replace(stamp,dt).replace(trailer,docid(dt))
            if H(candidate)==target:
                f.write_bytes(candidate)
                print('reproduced', name, dt.decode(), target,flush=True)
                break
        else: print('unresolved', name, flush=True)
`,">")
text(await tools.exec_command({cmd:"cd /home/scott/FPP-exponents/endpoint; nice -n 10 python checks/reproduce.py",yield_time_ms:1000}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:


{"chunk_id":"4ef5b7","wall_time_seconds":1.00147464,"session_id":6126,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:26:51</summary>

````text
<current_time_reminder>It is 2026-12-13 04:26:51 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:26:51</summary>

````text
<command_sessions>running 6126</command_sessions>
````

</details>

*Tool call — 2026-12-13 04:27:01*

````text
exec
text(await tools.write_stdin({session_id:6126,chars:'',yield_time_ms:1000}))
text(load("stampEP"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"cbf98a","wall_time_seconds":0.000008897,"exit_code":0,"original_token_count":231,"output":"reproduced aperture D:20261213011128Z 78603a2ea05773819ae7e3b1cb7543fc403ac42373f057baf86d91d28e50a838\nreproduced corridors D:20261213013842Z 6788d000f0cf26456e3ad6b94258659894bfe43fbc5d35980d65ef5e54e29986\nreproduced growth D:20261212232133Z f0683a1dd61f205393467e0469ef64e6dd4bd02aeaf5771ce43381b1966b8968\nreproduced lattice D:20261212235237Z 736fc10dfb8d0e2650eafb1b5bfa70c814caff9d8bda4269e8732d7d9bddc440\nreproduced outward D:20261213000959Z 561a7f39dc8d416645dfeb74afca662caf8c0965a6ece7a4c819974be19458ab\nreproduced rotations D:20261212200522Z 40080c6e37c2a1ac7e6dddd0d4e6b4c70395fa2afee1d878361a5f3aebbda465\nreproduced scales D:20261213020713Z 33ae7a962d959f1625dccf859e70ad19f786b084f62516c2bda6b6d56b660b93\nreproduced separating D:20261213001831Z 4f7dfb7f3fc8be4f982b177c7b5384abda8ac4954493a72cba8005fc8a2e66df\nreproduced shears D:20261212225144Z 739a4d55d852e0fea85e20c457e8e28a563bb10f27d6c2dcbceccf248ecc7d93\n"}
async(label,selection="*.pdf *.tex ../*.pdf ../*.tex",first=false)=> {if (!/^[a-z0-9-]+$/.test(label))throw Error("label");let r=await tools.exec_command({cmd:`set -eu
d=timestamps/$(date -u +%Y%m%dT%H%M%SZ)-${label}
mkdir -p timestamps; mkdir "$d"
cp -p ${selection} "$d"/
${first ? 'mkdir "$d"/prior; cp -p checks/*-v*.sha256 checks/*-v*.tex "$d"/prior/; cp -p checks/frozen-v1 "$d"/prior/' : ''}
echo "$d"
(cd "$d" && { sha256sum *.pdf *.tex ${first ? 'prior/*': ''} > SHA256SUMS; sha256sum --check SHA256SUMS | tail -3; sha256sum SHA256SUMS; })
(cd "$d" && ../../checks/ots-env/bin/ots --no-cache stamp --timeout 15 SHA256SUMS *.pdf *.tex > submission.txt 2>&1 || cat submission.txt; cat submission.txt | tail -12; ls *.ots | wc -l; if test -f SHA256SUMS.ots; then ../../checks/ots-env/bin/ots --no-cache info SHA256SUMS.ots | tail -14; fi)
`, workdir:"/home/scott/FPP-exponents/endpoint",yield_time_ms:1000});text(r);return r;}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:27:01</summary>

````text
<current_time_reminder>It is 2026-12-13 04:27:01 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:27:01</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 04:27:06*

````text
exec
await eval(load("ep"))(`for f in checks/recovered/*-v1.pdf; do n=$(basename "$f" .pdf); cp -p "${load("otsbase")}/prior/$n.tex" checks/recovered/;done`)
await eval(load("otsarchive"))("recovered-v1","checks/recovered/*.pdf checks/recovered/*.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 4.1 seconds
Output:


{"chunk_id":"75c9cf","wall_time_seconds":1.001340393,"session_id":31178,"original_token_count":44,"output":"timestamps/20261213T042706Z-recovered-v1\nscales-v1.tex: OK\nseparating-v1.tex: OK\nshears-v1.tex: OK\ne629563db844d78988b1870b5261859d4a93abe1e0d26a6ead80c7874fce6610  SHA256SUMS\n"}
{"chunk_id":"65acde","wall_time_seconds":2.707301784,"exit_code":0,"original_token_count":202,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n19\n    append 6fbe26316d975778f8b2fb20784754b53d018ad120e0223bfbd87b0e56cc21e2\n    sha256\n    append 99bb6e19df291b6560f483e0202a6947dd91348778ae05f156326cba21f42697\n    sha256\n    append b3a3a3609850f3db2a24c41b695cfd0448439eda40716aefe5387e9aaa3c53e7\n    sha256\n    append f19731281bb8dae1a0305e14c9b34b1eb48bcc484d27e441053b1d7b74b0e847\n    sha256\n    append cb6862178ab1a3e4a0569c78948b42013235a1ac27ebb3729ab270d9499eb78e\n    sha256\n    prepend 6b1e1e9d\n    append be504647fb326543\n    verify PendingAttestation('https://btc.calendar.catallaxy.com')\n\n"}
{
 "checked_at_utc": "2026-12-13T04:27:10+00:00",
 "manifest_sha256": "e629563db844d78988b1870b5261859d4a93abe1e0d26a6ead80c7874fce6610",
 "file_count": 19,
 "bitcoin_proof_count": 0,
 "pending_attestations": {
  "https://finney.calendar.eternitywall.com": 19,
  "https://bob.btc.calendar.opentimestamps.org": 19,
  "https://alice.btc.calendar.opentimestamps.org": 19,
  "https://btc.calendar.catallaxy.com": 19
 },
 "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:27:10</summary>

````text
<current_time_reminder>It is 2026-12-13 04:27:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:27:30</summary>

**Designing proof bundles**

</details>

*Tool call — 2026-12-13 04:27:33*

````text
exec
store("otsrec","timestamps/20261213T042706Z-recovered-v1")
await eval(load("ep"))(`for f in ../*.tex aperture.tex contact.tex euclidean.tex links.tex lower.tex linear.tex kicks.tex powers.tex predictions.tex rotations.tex shears.tex;do echo "==\${f%.*}"; sed -n '/^\\\\begin{document}/,+15p' "$f"| sed -n '3,10p' | head -c 610;echo;done; curl -fsS --max-time 6 https://blockstream.info/api/blocks/tip/height`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:

==../collision
\vspace{-1em}

\noindent Two optimal paths have a common environment up to a cut and independent environments afterwards. How often do they enter the last common slab through the same cell? We obtain the order~$K^{-1/3}$ for the directed landscape, including the distinction between the entrance and the exit of the slab. For planar isotropic first-passage percolation (FPP) we reduce the question to simultaneous inequalities at~$O(\log K)$ displacements on a line. The estimate for these inequalities in FPP remains open. A separate note~\cite{sep} proposes a power bound for FPP with an unspecified positive
==../fluctuations
\vspace{-1.5em}
\noindent This note modifies the two arguments of Armstrong and Bou-Rabee at revision~\href{https://github.com/nitromannitol/FPP-variance/tree/95ee324efc21343ba0149ef092418dffaf728ace}{\texttt{95ee324}}. We denote the \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/CurvatureVariance.pdf}{lattice paper} by~\lat\ and the \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf}{isotropic paper} by~\iso. The proposed extensions have not been independently checked or
==../separation
\vspace{-1em}

\noindent This note addresses the collision probability of Section~7 of~\cite{first}. We propose a compactness argument for a power bound with an unspecified positive exponent. We also strengthen the variance bound by averaging over dyadic ancestors of a random step. The only FPP estimates used are those preceding the variance step of Armstrong and Bou-Rabee~\cite{AB}. The quantitative estimate~$K^{-1/3+o(1)}$ remains open.

\section{Statement}

Work under Assumption~A of~\cite{AB} in~$\R^2$, normalizing the time constant to one. Fix~$1/3\le\chi\le1/2$, and write
\begin{equation*}

==../variation
\vspace{-1em}

\noindent A difference of passage times from two ordered sources is monotone on the opposite face of a planar slab. We bound the sum of its squared increments as the face advances one unit at a time. At the fluctuation scale~$Q$ and transverse scale~$W=\sqrt{LQ}$ the normalized bound is
\begin{equation*}
 C\,\frac{L}{WQ}= C\left(\frac{L^{1/3}}{Q}\right)^{3/2}\,.
\end{equation*}
This has no logarithmic loss. We use it to isolate a signed correlation estimate which would suffice for the exact upper bound of order~$L^{1/3}$. We do not prove that correlation estimate. All results here concern
==aperture
\vspace{-1em}

\noindent This draft proposes a fluctuation bound of order~$n^{1/3}$ under a quadratic lower bound on the time constant and a weaker power bound from above. In particular no quadratic Taylor expansion is required. The argument uses the competition construction of the companion draft~\cite{lat}. We allow a cost for the choice of each endpoint. Translating one of two competing families of paths then gives an identity betwee
… [6349 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:27:33</summary>

````text
<current_time_reminder>It is 2026-12-13 04:27:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:27:41*

````text
exec
await eval(load("ep"))("cat checks/{growth,lattice,separating,intrinsic,overlap,useful}-check.md | head -90; grep -ni -E 'proof|check|applies' checks/power-check.md | head -5")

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

I tried to make assignment of an unknown square depen
… [18545 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:27:41</summary>

````text
<current_time_reminder>It is 2026-12-13 04:27:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:27:48*

````text
exec
await eval(load("ff"))(`mkdir -p research/archive; ls -la research; cat .gitignore`)
await eval(load("ep"))(`cat ${load("otsprof")}/pending.json | head -38; grep -n -E '^\\\\(section|subsection|begin\\{thm\\})' growth.tex | head -40; git -C /home/scott/FPP-fluctuations status -sb`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

total 12
drwxr-x---+ 3 scott scott 4096 Dec 13 04:27 .
drwxr-x---+ 7 scott scott 4096 Dec 13 04:27 ..
drwxr-x---+ 2 scott scott 4096 Dec 13 04:27 archive
.lake/
*.olean
/build/

{
  "checked_at_utc": "2026-12-13T04:20:22+00:00",
  "manifest_sha256": "b59d533b7ba4a13600df13a990b1798b67f9d62fc345cc92cb3b20026f452658",
  "file_count": 3,
  "bitcoin_proof_count": 0,
  "pending_attestations": {
    "https://finney.calendar.eternitywall.com": 3,
    "https://bob.btc.calendar.opentimestamps.org": 3,
    "https://btc.calendar.catallaxy.com": 3,
    "https://alice.btc.calendar.opentimestamps.org": 3
  },
  "headers": [],
  "proofs": [
    {
      "file": "SHA256SUMS",
      "sha256": "b59d533b7ba4a13600df13a990b1798b67f9d62fc345cc92cb3b20026f452658",
      "proof_sha256": "dc426f15c8fb7d6e6ac07a2952e4b317ea2b2cf9944781cc71e4050b931d0f08",
      "block_heights": []
    },
    {
      "file": "profiles.pdf",
      "sha256": "334b4693851a7dc3cad50883bc5cd68224ffd632d7cc3b7a65e2ce82b220520c",
      "proof_sha256": "5a7990f5c650ccc79d175463168b078c4d87a08339459d597a5a81ba0701c24a",
      "block_heights": []
    },
    {
      "file": "profiles.tex",
      "sha256": "5015afb1d0e9d13c96e87097c646972a95e7b36a81a6e0960b37cfa88acadf37",
      "proof_sha256": "a4d094fb859653405c9ca308eed100b72f0ffc49d75dc39127f192e87034a59c",
      "block_heights": []
    }
  ],
  "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}
51:\section{Statement and strategy}
61:\begin{thm}\label{main}
99:\section{Contacts and spatial increments}\label{contacts}
176:\section{Estimates at a record length}\label{recordsec}
192:\subsection{Uniform bounds on short connections and on cells}
252:\subsection{Finite lists of cuts and a test from the time constant}\label{array}
314:\subsection{Growth of the unknown scale}\label{growthsec}
356:\section{Consequences at finite lengths}\label{finite}
381:\subsection{Directions at the ends and the effect of the strip}
439:\subsection{A lower bound by a power}\label{fastballsec}
501:\section{The local change near a contact}\label{change}
549:\subsection{Approximate linear profiles in the old field}
577:\subsection{Which side to use}\label{side}
601:\subsection{Access to the low crossing}
647:\subsection{Location of the last contact}
664:\section{Finding a usable scale}\label{tests}
730:\section{Counting contacts}\label{finishcount}
788:\section{From spatial increments to the fluctuation scale}
815:\section{Additional consequences}\label{other}
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:27:48</summary>

````text
<current_time_reminder>It is 2026-12-13 04:27:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:28:25*

````text
exec
store("registry",`async(s,mode)=>await eval(load("epfile"))('checks/registry.py',s,mode)`)
await eval(load("registry"))(String.raw`"""Manual snapshot into the private formalization worktree. Run from endpoint/."""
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
 ('growth','Two sources and the fluctuation scale. Upper bound under Assumption A in dimension two. The version pinned for Lean is v2.'),
 ('separating','Matching lower bound under the additional favorable crossing condition (S).'),
 ('overlap','Conditional entrance and exit collisions, averaged over the slabs.'),
 ]),
 ('Square lattice',[
 ('useful','Qualitative shape regularity for useful laws. Extension of the arguments of Armstrong and Bou-Rabee.'),
 ('corridors','Contact counts and shifts without a curvature hypothesis.'),
 ('scales','Shape-dependent upper estimate and quantitative shape regularity.'),
 ('power','Power bound on the flatness of the shape.'),
 ('intrinsic','Two-sided fluctuation scale from a single second difference.'),
 ('regularity','Doubling of the curvature measure and a further improvement in differentiability.'),
 ('microscopic','Conditional collisions at individual lattice sites.'),
 ('profiles','Tilted strip profiles. The Brownian comparison in Theorem B remains an additional hypothesis.'),
 ('peano','Two-sided bounds at a point of positive quadratic expansion.'),
 ('support','Upper bound under a quadratic lower bound on symmetric second differences.'),
 ('aperture','Endpoint penalties and an upper bound under two different one-sided power estimates.'),
 ('lattice','Two-source competition under the earlier curvature hypotheses.'),
 ('outward','Lower bound by separation under the earlier curvature hypotheses.'),
 ]),
 ('Earlier approaches to fluctuations and collisions',[
 ('fluctuations','Angular errors in the comparison with the two source papers.'),
 ('separation','Power decay after resampling. A precursor to the sharper claim in overlap.'),
 ('collision','A cut in the directed landscape and an earlier reduction for isotropic FPP.'),
 ('variation','Quadratic variation of profile differences. Includes an open correlation estimate.'),
 ('predictions','Two predictions of one crossing. Includes an open comparison.'),
 ('shears','Shears and the exponent with an arbitrarily small power loss.'),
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
                if fn.endswith('.pdf'):pinned[h]=old.stem
    for hdr in j['headers']:
        ht=hdr['height']
        assert heights.get(ht,hdr)==hdr
        heights[ht]=hdr
    pd={}
    for entry in j['proofs']:
        name=entry['file']
        p=d/name
        assert entry['sha256']==sha(p)
        receipt=d/(name+'.ots')
        assert entry['proof_sha256']==sha(receipt)
        sync(receipt,folder/receipt.name,True)
        pd[name]=entry
    assert {p.name for p in d.glob('*.pdf')}=={nm for nm in pd if nm.endswith('.pdf')}
    for name,e in sorted(pd.items()):
        if not name.endswith('.pdf'):continue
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
    batches[label]=dict(folder='archive/'+b,submitted_utc=date(b)
… [1098 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:28:25</summary>

````text
<current_time_reminder>It is 2026-12-13 04:28:25 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 04:28:29 UTC

All nine earlier PDFs reproduced byte for byte. Their original hash records are covered by the first Bitcoin archive, and I also submitted individual receipts for the recovered files. I’m indexing all 39 versions with separate entries for confirmed blocks and pending receipts.

*Tool call — 2026-12-13 04:29:02*

````text
exec
store("rgen",`async(s,mode)=>await eval(load("registry"))(s.replaceAll("§","\u0060"),mode)`)
await eval(load("rgen"))(String.raw`
lines=[]
def out(t=''):lines.append(t)
def ref(name,typ='pdf',ver=0):
    e=groups[name][ver]
    return '['+name+'.'+typ+']('+e[typ]+')'
def blocklink(h):return '['+str(h)+'](https://mempool.space/block/'+heights[h]['block_hash']+')'
def table(items):
    out('| Draft | Source | SHA-256 of PDF | Receipt | Bitcoin block heights |')
    out('|---|---|---|---|---|')
    for e in items:
        label=e['batch']
        bl=' · '.join(blocklink(h) for h in sorted(e['block_heights'])) or 'Pending'
        if e['historical_digest']:bl+='<br>Digest via [B01](#bitcoin-timestamps)'
        out(f"| [{e['paper']} v{e['version']}]({e['pdf']}) | [TeX]({e['tex']}) | §{e['pdf_sha256']}§ | [{label} .ots]({e['pdf']}.ots) | {bl} |")
    out()
ndirect=sum(bool(e['block_heights']) for e in editions)
nold=sum(e['historical_digest'] and not e['block_heights'] for e in editions)
last=max(b['last_check_utc'] for b in batches.values())
out('# Planar first-passage percolation research\n')
out(f"**{len(groups)} drafts and {len(editions)-len(groups)} earlier versions.** Last receipt check {last[:10]} at {last[11:19]} UTC. Individual Bitcoin proofs have been checked for {ndirect} of {len(editions)} PDFs.")
if nold:out(f"The first Bitcoin manifest also covers the original digest records for {nold} earlier versions whose individual confirmations are pending.")
out()
out('These are proposed proofs and working notes. Paper hashes establish version identity. A timestamp gives evidence of prior existence. Mathematical review and Lean verification are separate questions.\n')
out(f"- For the planar scalar upper bound begin with {ref('growth')}. The [formalization input](../source/growth.tex) is pinned separately in [source/SHA256SUMS](../source/SHA256SUMS). Its copy in this archive is [growth v2]({next(e['tex'] for e in groups['growth'] if e['version']==2)}).")
out(f"- For the square lattice begin with {ref('intrinsic')}. The proposed scale is determined by the symmetric second difference of the shape. A two-sided quadratic estimate would give the one-third power in every direction. Establishing that estimate for all useful laws remains open.")
out('- See the [reading guide](GUIDE.md) for hypotheses, dependencies, and cautions. The [machine-readable index](index.json) contains both TeX and PDF digests, receipt batches and Bitcoin headers.')
out('- See [Bitcoin timestamps](#bitcoin-timestamps) and [verification](#verification) below. Each row links to one archived PDF, its matching TeX file, and its individual receipt. Batch IDs give the UTC submission times in the timestamp table.\n')
for title,rows in sections:
    out('## '+title+'\n')
    for name,purpose in rows:
        out(f"- [{name}]({groups[name][0]['pdf']}) — {purpose}")
    out()
    table([groups[name][0] for name,_ in rows])
out('## Earlier versions\n')
out('The first submission included earlier TeX sources and their original SHA-256 lists in [the prior directory]('+batches['B01']['folder']+'/prior/). Nine original PDF files had been replaced before that submission. They were reproduced from the frozen sources and retained only after exact comparison with those lists. Their original digests are authenticated by the B01 manifest. B08 contains the matching PDF bytes, sources and additional individual receipts. The PDF metadata date is separate from the Bitcoin timestamp.\n')
table([e for name in sorted(groups) for e in groups[name][1:]])
out('## Bitcoin timestamps\n')
out('Submissions used [OpenTimestamps](https://opentimestamps.org/). Only blinded commitments went to the calendars. The first column identifies the receipt batch. Local submission times are recorded in UTC. The block times below come from the Bitcoin headers. A pending receipt does not yet supply a confirmed Bitcoin timestamp.\n')
out('| Batch | Submitted in UTC | PDF, TeX and manifest proofs checked against Bitcoin | SHA-256 list and receipt | Block heights for manifest |')
out('|---|---|---|---|---|')
for label,b in batches.items():
    d=b['folder']
    bl=' · '.join(blocklink(h) for h in sorted(b['heights'])) or 'Pending'
    out(f"| [{label}]({d}/) | {b['submitted_utc']} | [{b['confirmed']} / {b['files']}]({d}/report.json) | [List]({d}/SHA256SUMS) · [.ots]({d}/SHA256SUMS.ots) | {bl} |")
out()
out('| Height | Block header time in UTC | Bitcoin block hash |')
out('|---|---|---|')
for h,hdr in sorted(heights.items()):
    tm=hdr['block_time_utc']
    out(f"| {blocklink(h)} | {tm[:10]} {tm[11:19]} | §{hdr['block_hash']}§ |")
out()
out('For each confirmed receipt the local check recomputed SHA-256, replayed the OpenTimestamps operations, and checked the Merkle root, header hash and proof of work. The height and header were compared with [Blockstream](https://blockstream.info/) and [mempool.space](https://mempool.space/). This check relies on the services for chain membership. No local full node was used.\n')
out('## Verification\n')
out('From this directory, check the frozen files with standard utilities. The root list includes the archived documents, their receipt files, the batch manifests, the reports and the index.\n')
out('§§§sh\nsha256sum --check SHA256SUMS\npython3 verify.py\n§§§\n')
out('The second command checks the index, covers all archived PDFs and TeX sources, and validates header hashes and proof of work offline. To replay the receipts as well, run §python3 verify.py --receipts§ in a Python environment containing [opentimestamps-client](https://github.com/opentimestamps/opentimestamps-client). To validate a confirmed receipt against the Bitcoin chain independently, use §ots verify§ with your own synchronized Bitcoin Core node. For example,\n')
out('§§§sh\нots verify '+next(e['pdf'] for e in groups['growth'] if e['version']==2)+'.ots\n§§§\n'.replace('x','x'))
out('Keep the original bytes for verification. A fresh LaTeX build can have a different hash due
… [599 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


39 versions, 8 batches, 25 direct confirmations

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:29:02</summary>

````text
<current_time_reminder>It is 2026-12-13 04:29:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:29:43*

````text
exec
store("ffile",`async(file,data,how='>')=>{if(!/^[a-zA-Z0-9._\\/-]+$/.test(file))throw Error(file);await eval(load("ff"))("cat "+how+" research/"+file+" <<'__DATA_END__'\\n"+data.trimEnd().replaceAll("§","\u0060")+"\\n__DATA_END__")}`)
await eval(load("ffile"))("verify.py",String.raw`"""Offline integrity checks for this research archive. No network or writes.

--receipts also requires the OpenTimestamps Python library. Bitcoin chain
membership is a separate check, e.g. with ots verify and a local full node.
"""
from argparse import ArgumentParser
from datetime import datetime, timezone
from hashlib import sha256
import json
from pathlib import Path
import re


BASE = Path(__file__).resolve().parent


def check(ok, *message):
    if not ok:
        raise ValueError(" ".join(map(str, message)))


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def manifest(path):
    listed = set()
    for line in path.read_text().splitlines():
        h, name = line.split("  ", 1)
        p = (path.parent / name).resolve()
        check(path.parent in p.parents, "External path in", path)
        check(p not in listed and digest(p) == h, "Bad digest or repeated file", p)
        listed.add(p)
    return listed


def header(hdr):
    raw = bytes.fromhex(hdr["header_hex"])
    check(len(raw) == 80, "Invalid header length")
    hh = sha256(sha256(raw).digest()).digest()[::-1].hex()
    check(hh == hdr["block_hash"], "Header hash", hh)
    check(raw[36:68][::-1].hex() == hdr["merkle_root"], "Merkle root", hh)
    tm = int.from_bytes(raw[68:72], "little")
    check(datetime.fromtimestamp(tm, timezone.utc).isoformat() == hdr["block_time_utc"],
          "Block time", hh)
    exp, mantissa = raw[75], int.from_bytes(raw[72:75], "little")
    check(3 <= exp <= 32 and 0 < mantissa < (1 << 23), "Target encoding", hh)
    target = mantissa << (8 * (exp - 3))
    check(int(hh, 16) <= target <= 65535 << 208, "Header proof of work", hh)


def proof(path, record, headers):
    from opentimestamps.core.timestamp import DetachedTimestampFile
    from opentimestamps.core.op import OpSHA256
    from opentimestamps.core.serialize import StreamDeserializationContext
    from opentimestamps.core.notary import BitcoinBlockHeaderAttestation, PendingAttestation
    from bitcoin.core import CBlockHeader

    with path.open("rb") as f:
        ts = DetachedTimestampFile.deserialize(StreamDeserializationContext(f))
    check(ts.file_hash_op == OpSHA256() and ts.file_digest.hex() == record["sha256"],
          "Receipt digest", path)
    heights, pending = set(), False
    for msg, att in ts.timestamp.all_attestations():
        if isinstance(att, BitcoinBlockHeaderAttestation):
            raw = bytes.fromhex(headers[str(att.height)]["header_hex"])
            att.verify_against_blockheader(msg, CBlockHeader.deserialize(raw))
            heights.add(att.height)
        if isinstance(att, PendingAttestation):
            pending = True
    check((heights or pending) and sorted(heights) == record["block_heights"],
          "Attestations", path)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--receipts", action="store_true", help="replay all detached proofs")
    args = parser.parse_args()
    root = manifest(BASE / "SHA256SUMS")
    index = BASE / "index.json"
    archived = {p for p in (BASE / "archive").rglob("*") if p.is_file()}
    check(root == archived | {index}, "Root manifest coverage")
    data = json.loads(index.read_text())
    headers = data["bitcoin_headers"]
    for ht, hdr in headers.items():
        check(str(hdr["height"]) == ht, "Height mismatch")
        header(hdr)

    documents, seen, direct = {}, set(), 0
    for batch, b in data["batches"].items():
        folder = BASE / b["folder"]
        report = json.loads((folder / "report.json").read_text())
        m = folder / "SHA256SUMS"
        entries = manifest(m)
        check(entries == {p for p in folder.rglob("*") if p.is_file()
                          and not (p.parent == folder and
                                   (p.name in {"report.json", "SHA256SUMS"} or p.suffix == ".ots"))},
              "Batch coverage", batch)
        check(digest(m) == b["manifest_sha256"] == report["manifest_sha256"],
              "Batch digest", batch)
        check(report["checked_at_utc"] == b["last_check_utc"], "Checked time", batch)
        for hdr in report["headers"]:
            check(headers[str(hdr["height"])] == hdr, "Report header", batch)
        receipts = set()
        count = 0
        for item in report["proofs"]:
            f = folder / item["file"]
            r = folder / (item["file"] + ".ots")
            check(f in entries | {m} and r not in receipts, "Unknown or repeated file", f)
            check(digest(f) == item["sha256"] and digest(r) == item["proof_sha256"],
                  "Proof list", f)
            receipts.add(r)
            count += bool(item["block_heights"])
            check(all(str(h) in headers for h in item["block_heights"]), "Unknown height", f)
            if args.receipts:
                proof(r, item, headers)
            if f == m:
                check(item["block_heights"] == b["heights"], "Manifest attestation", batch)
            else:
                documents[f] = (batch, item["block_heights"])
        check(receipts == set(folder.glob("*.ots")) and
              len(receipts) == b["files"] == report["file_count"], "Receipt coverage", batch)
        check(count == b["confirmed"] == report["bitcoin_proof_count"], "Counts", batch)
    prior = BASE / data["batches"]["B01"]["folder"] / "prior"
    for e in data["editions"]:
        pdf, tex = BASE / e["pdf"], BASE / e["tex"]
        check(pdf.with_suffix(".tex") == tex, "Source name", pdf)
        check(digest(pdf) == e["pdf_sha256"] and digest(tex) == e["tex_sha256"],
              "Edition digests", pdf)
        check(documents[pdf] == (e["batch"], e["block_heights"]) and
              documents[tex][0] == e[
… [1602 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:29:43</summary>

````text
<current_time_reminder>It is 2026-12-13 04:29:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:29:54*

````text
exec
await eval(load("ep"))(`for i in growth.tex separating.tex overlap.tex useful.tex regularity.tex microscopic.tex;do echo ====; grep -m 1 -B2 -A10 '^\\\\begin{thm}' $i | head -14;done; curl -fsS --max-time 8 https://mempool.space/api/blocks/tip/height`)
await eval(load("ff"))("tail -26 research/README.md; du -sh research; head -8 research/README.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

====
The infimum is over rectifiable curves. These are precisely the hypotheses of~\cite[Assumption~A]{AB} in the plane.

\begin{thm}\label{main}
There is a finite~$C$ such that
\begin{equation}\label{goal}
 \E\exp\left[\left(\frac{|T_s-\mu s|}{C s^{1/3}}\right)^{3/2}\right]\le2
 \qquad(s\ge1)\,.
\end{equation}
In particular~$\Var T_s\le C's^{2/3}$.
\end{thm}

The theorem is an upper bound. The assumptions allow constant densities. We will not assume strict positive correlation, monotonicity in the underlying noise, or uniqueness of geodesics.

====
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
====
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
====
\end{equation}

\begin{thm}\label{shape}
Under~\eqref{use} and~\eqref{mom} the limit
\[
 \mu(v)=\lim_{k\to\infty}\frac1k\E T(0,\lfloor kv\rfloor)
 \quad(v\in\R^2)
\]
defines a norm. Its unit ball is strictly convex, and~$\mu$ is continuously differentiable away from zero.
\end{thm}

The theorem is about the deterministic limit of the means. Condition~\eqref{mom} is necessary for the mean of any nontrivial point cost to be finite, by the first edge at the origin. No almost sure uniform shape theorem is asser
… [4808 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:29:54</summary>

````text
<current_time_reminder>It is 2026-12-13 04:29:54 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 04:29:58 UTC

The [research README](/home/scott/FPP-fluctuations/research/README.md) now lists every archived PDF with its source, full SHA-256, receipt, and block status. I’ll finish the reading guide and run the offline verifier against the copies in the repo.

*Tool call — 2026-12-13 04:30:32*

````text
exec
await eval(load("ffile"))("GUIDE.md",String.raw`# Reading guide for the planar FPP drafts

The [catalogue](README.md) links to the full papers and source files. These are working manuscripts with proposed proofs. This guide distinguishes the models and the most important dependencies for proof checking. No assertion here certifies an independent review or a completed Lean proof.

## Planar isotropic scalar metric

The starting point is [Armstrong and Bou-Rabee, Assumption A](https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf) in dimension two. The density is bounded above and bounded away from zero. It is local in Gaussian white noise or Poisson noise and equivariant under translations and rotations.

1. [Growth v2](archive/20261213T021053Z/growth.tex) contains the proposed upper bound. The cost is centered at the time constant times length. The claim includes a stretched exponential of order $3/2$ at scale $s^{1/3}$.
2. [Separating v2](archive/20261213T021053Z/separating.tex) uses the estimates in Growth and additionally assumes a favorable fixed crossing, denoted by (S). It proposes the matching lower variance bound. The upper bound allows a constant density.
3. [Overlap v1](archive/20261213T021053Z/overlap.tex) uses the two preceding papers. It treats two copies with the first $i$ slabs shared and subsequent slabs independent. The claim concerns a **mean over slab indices**, at each fixed $K$ and then sufficiently large slab length depending on $K$. It applies to both entrances and exits at the specified cell scale.

### Reading Growth v2 for formalization

The [pinned source](../source/growth.tex) and [input map](../docs/INPUT-MAP.md) are separate from this research collection. The following order separates lemmas using a hypothetical sequence of bad scales from unconditional statements.

| Sections | Role | Point to check |
|---|---|---|
| 1–2 | Define contacts and move one source | The square label must be determined before reading its noise. For white noise the restrictions are distributions. The cost of a path is distinct from the integral along a selected distance geodesic. |
| 3 | Introduce record lengths and finite arrays | Use independence for disjoint determining regions first, then pass to adjacent intervals by approximation. Check the order of the finite-array and time-constant limits. |
| 4 | Recover finite-length estimates | A favorable event in a fixed region is used for a covariance bound. Check when the assumed bad scales supply it. |
| 5–6 | Change the environment near a contact | The choice of side precedes the redraw. The tests at different radii have explicit regions of dependence. |
| 7 | Count contacts | The estimate is integrated over the source lag. Check the order of the supremum, the finite-length remainder and the bootstrap. |
| 8–9 | Close the upper bound and deduce consequences | Apply the finite-scale estimates again after the contradiction. The conclusion of the main theorem contains no record-scale hypothesis. |

## Square lattice

Write $m$ for the infimum of the support of the edge law. The quantitative papers assume independent, identically distributed nonnegative weights on the unoriented edges of the square lattice, with a finite exponential moment. The useful-law condition asks for mass at zero strictly below the ordinary bond threshold when $m=0$, and mass at $m$ strictly below the oriented bond threshold when $m>0$.

Several drafts also list strict convexity as (S). This symbol has a **different meaning** from (S) in the scalar model. The proposed extension in [Useful](archive/20261213T034728Z/useful.tex) supplies strict convexity and differentiability for useful laws under the weaker first-moment condition on the minimum of four independent weights. Check that extension against [Armstrong and Bou-Rabee on geodesics and the limit shape](https://github.com/nitromannitol/FPP-Geodesics/blob/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd/papers/simplified/Combined/paper.pdf) and [Jacquet on patterns along geodesics](https://arxiv.org/abs/2310.04091). The quantitative estimates still use exponential moments.

The principal line of argument runs through [Corridors](archive/20261213T021053Z/corridors.tex), [Scales](archive/20261213T021053Z/scales.tex), [Power](archive/20261213T023235Z/power.tex), [Intrinsic](archive/20261213T030608Z/intrinsic.tex) and [Regularity](archive/20261213T032255Z/regularity.tex). In this order one obtains the proposed contact estimates, a shape-dependent upper bound, a power estimate for flatness, the two-sided intrinsic scale, and a doubling estimate for the curvature measure. Earlier lattice papers develop the underlying couplings and arguments with stronger curvature assumptions.

Let $g(t)=\mu(1,t)$ and let $d_t(u)$ be half the central second difference $g(t+u)+g(t-u)-2g(t)$. The positive solution $Q=R(n,t)$ is specified by

$$n d_t(Q^2/n)=Q.$$

Intrinsic proposes standard deviation comparable to $Q$ uniformly on the slope chart. If $d_t(u)$ is comparable to $u^a$ for small $u$ then $Q$ is comparable to $n^{(a-1)/(2a-1)}$. In particular the exponent $1/3$ corresponds to $a=2$. A lower quadratic bound controls fluctuations from above. A two-sided quadratic bound controls them in both directions. The proposed doubling property alone does not determine $a$.

Two later drafts describe separate ways to continue.

- [Microscopic](archive/20261213T040629Z/microscopic.tex) uses first hits and conditions on the entire edge past through the column. For a fixed bulk fraction of the columns, the sum of the probabilities of an exact height match is proposed to be comparable to $Q^2$. A mean collision bound of order $1/Q$ would give the desired upper bound.
- [Profiles](archive/20261213T042020Z/profiles.tex) gives a proposed square-root increment estimate for tilted strips and a sufficient Brownian approximation criterion. A common diffusion parameter on the local til
… [634 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:


39 versions, 8 batches, 25 direct confirmations
39 PDF and TeX pairs checked. 25 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
39 PDF and TeX pairs checked. 25 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
?? ./

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:30:33</summary>

````text
<current_time_reminder>It is 2026-12-13 04:30:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:30:52*

````text
exec
await eval(load("epfile"))('checks/stamps.md',String.raw`04:25:41 new user permission/request to add research subdir to /home/scott/FPP-fluctuations private local Lean repo (other agent working on it). Initialized /home/scott/FPP-fluctuations/research only. No commit/push requested. Their pinned source/growth.* same as growth v2 bytes. 04:27 nine historical prior v1 PDFs reconstructed byte-identical verified via authenticated prior SHA256 lists, see checks/reproduce.py. Individual stamps added load("otsrec")=timestamps/20261213T042706Z-recovered-v1. As of 04:30:33 30 current 9 old 39 total complete, 25 direct confirmations + 9 B01 historical direct pending as well. README, index, SHA256SUMS at research via checks/registry.py. GUIDE.md & verify.py written directly. ALL versions TeX and PDF plus OTS and report under research/archive/20261213T...Z/. All verified via offline script. 
*** EACH NEW MAJOR PAPER: compileEP, epfreeze, await eval(load("otsarchive"))("name-v1","name.tex name.pdf"), store("otsname","timestamps/...") then ADD role line (name,purpose) to checks/registry.py sections (epedit). Add short current open/revised issue to research/GUIDE.md if useful. Run await eval(load("registrysync"))() which regenerates and checks research from endpoint (manual no automation, no git changes outside research). For a revised v2-v3 of existing draft same label rule; guide links to pinned original, update status/cautions. Also call registrysync AFTER every OTS upgrade that changed a pending/confirmed report. Repo helper await eval(load("ff"))("shell"), ffdir, await eval(load("ffile"))("GUIDE.md",String.raw§...§,">>") appends inside research/ (uses literal § replace to backtick convenience). Always keep other agent work intact. No changes inside FPP-variance. 
** Pending now: otsintrinsic, otsreg, otsuse, otsmic, otsprof, otsrec. Tip mempool 979917 still 4 confirmations for first 04:29. check around 04:40 or if curl shows tip 979919 or higher. 
`)
await eval(load("ep"))(`cd /home/scott/FPP-fluctuations; git status -sb; git check-ignore -v research/archive/*/*.pdf research/archive/*/*.tex research/*.md || true; cmp source/growth.tex research/archive/20261213T021053Z/growth.tex; cmp source/growth.pdf research/archive/20261213T021053Z/growth.pdf`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


## main...origin/main
?? research/

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:30:52</summary>

````text
<current_time_reminder>It is 2026-12-13 04:30:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:30:56*

````text
exec
await eval(load("ep"))(`grep -n -iE 'covariance|slope|gaussian derivative|stationar|variation' kicks.tex | head -32; sed -n '139,228p' kicks.tex`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

47:\noindent This note considers a directed passage problem in one spatial dimension. Paths pay a quadratic kinetic cost and see independent smooth Gaussian potentials at integer times. An integration by parts expresses the spatial derivative of a height covariance in terms of two optimal paths. The paths need never meet. We estimate the contribution of close encounters by following a concave function of their separation. The resulting spatial bound gives an upper bound of order~$n^{1/3}$ for point-to-point fluctuations. The arguments use time layers and the quadratic cost. The undirected random density model of~\cite{AB} requires additional work.
51:Let~$(V_i)_{i\in\Z}$ be independent copies of a centered stationary smooth Gaussian process on~$\R$ with covariance~$R(x-y)$. For~$m<n$ and fixed endpoints~$x_m=x$, $x_n=y$, set
139:To see the formula, on a cell of potential values with optimizers at~$p,q$ the derivative of~$W$ with respect to the vector of grid values is the difference of the two coordinate vectors at~$q,p$. Its pairing with the covariances of~$V'_j(q)$ is~$R'(0)-R'(q-p)=k(q-p)$. At a switch of~$Q_j$ from~$q$ to~$q'$ the additional surface term vanishes. The covariance of~$V'_j(q')-V'_j(q)$ with~$V_j(q)-V_j(q')$ is zero by oddness of~$R'$. There is no jump at a switch only of~$P_j$. The grid covariance matrix is positive definite, since the nonzero compactly supported covariance has a continuous nonnegative spectral density positive on some interval, and distinct exponentials are linearly independent there. The integration by parts is therefore ordinary Gaussian integration on polyhedra. One may include the derivatives by linear regression on the grid values. Intersections of distinct switching hyperplanes have zero surface measure.
162:On the interior of each selection cell the covariance pairing of~$V'_j(q)-V'_j(p)$ with~$e_q-e_p$ is zero, so differentiating~$e^{\lambda W}$ gives no term. The response of the selected derivative alone to a switch is zero in the normal direction, as in Lemma~\ref{spatialid}. For a switch of the left path between~$x$ and~$x+u$, with the right path at~$x+u+v$, the covariance of the force difference with~$V_j(x)-V_j(x+u)$ is
213:Consider a differentiability point with selected position~$z$ in the interior, and denote its absolute slope by~$\sigma$. Holding all neighbors fixed, the second derivative of the action at~$z$ is at most~$2+V_i''(z)$, and is nonnegative. In the last free layer there is just one kinetic term. The minimum~$m(g)$ has derivative equal to the selected coordinate almost everywhere. Consequently
217:by integrating the monotone coordinate near this differentiability point. Test the perturbed action at the old optimizer with~$z$ changed to~$z-ct$, for any~$c>0$. Stationarity in this coordinate gives
229:Indeed, for a face with difference of the two costs equal to zero, that difference has slope of absolute value~$u$ in~$g$. Integrating th
… [11631 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:30:56</summary>

````text
<current_time_reminder>It is 2026-12-13 04:30:56 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:31:12</summary>

**Formulating seam covariance identity**

</details>

*Tool call — 2026-12-13 04:31:16*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Idea exact localized formula via translation generator. For continuum independent slabs with small Markov length and independent spatial finite range, field F(D) stationary. Translation of a single functional against other = sum ∂_layer F. Conditional on others, stationarity ⇒ E[∂ f g]=E[∇ f K(ω)∇ g] for antisymmetric local kernel representing translation (Gaussian IBP exact for smooth Gaussian). Want compact support in near-merge and triangular invariance to obtain Palm regeneration. For discrete translation, telescoping individual local swaps against second may misalign earlier layers, but Ward derivative in continuum exact. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:31:16</summary>

````text
<current_time_reminder>It is 2026-12-13 04:31:16 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:31:32</summary>

**Developing a continuous gauge model**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:31:36</summary>

**Analyzing near-merging tests**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:31:54</summary>

**Defining path-split occupation**

</details>

*Tool call — 2026-12-13 04:31:57*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Focus IIC of branch at w. Need show good separated entrances at many annuli around w along disjoint optimal paths of opposite y starts, also single optimizing exit. Can force three cheap bottlenecks in annulus to screen interior geometry conditional on same exterior by variance bounds and Monge. Hard if incoming alternatives too close or distinguished slightly. Need separation lemma for disjoint optimal paths high probability at most scales via BK. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:31:57</summary>

````text
<current_time_reminder>It is 2026-12-13 04:31:57 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:32:15</summary>

**Deriving pair-covariance increment**

</details>

*Tool call — 2026-12-13 04:32:16*

````text
exec
text([load('websearch'),load('lit')])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(key,queries,opt={})=>{let r=await tools.web__run({search_query:queries.map(q=>({q})),response_length:'long',...opt});store(key,r);text(String(r).split(\"--------------------------------------------------------------------------------\").map(x=>x.trim().split(\"\\n\")[0].slice(0,200)).slice(0,24).join(\"\\n\"))}","async(key,queries)=>{let r=await tools.web__run({literature_search_query:queries.map(q=>({q})),response_length:'long'});store(key,r);text(String(r).split(\"--------------------------------------------------------------------------------\").map(x=>x.trim().split(\"\\n\")[0].slice(0,200)).slice(0,32).join(\"\\n\"))}"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:32:16</summary>

````text
<current_time_reminder>It is 2026-12-13 04:32:16 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 04:32:20 UTC

The repo checks passed for all 39 PDF and TeX pairs, including the archived receipts and local links. I also added a [reading guide](/home/scott/FPP-fluctuations/research/GUIDE.md) that separates the two models’ assumptions and flags which conclusions still need extra hypotheses. I’ve left the Lean files and pinned sources untouched.

*Tool call — 2026-12-13 04:32:22*

````text
exec
await eval(load('websearch'))('stsearch',['2026 arXiv universal Busemann process stochastic Burgers polymer characteristic direction stationary Brownian invariance principle nonintegrable', '2026 KPZ universality first passage percolation convergence directed landscape new results variance limiting shape curvature proof', 'stationary increments invariant measure Brownian motion Busemann nonintegrable last passage arxiv KPZ 2026 stationary horizon mixing'])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

The Annals of Probability (https://www.imstat.org/publications/aop/aop_54_3/aop_54_3.pdf#page=12)
The directed landscape in half-space (https://arxiv.org/abs/2604.10020)
Invariant measures for the open KPZ equation: the Gaussian case (https://arxiv.org/abs/2604.23462)
Jointly invariant measures for the Kardar-Parisi-Zhang Equation (https://arxiv.org/abs/2309.17276)
The stationary horizon as the central multi-type invariant measure in the KPZ universality class (https://arxiv.org/abs/2306.09584)
Height function covariance and point-to-line coalescence in the directed landscape (https://arxiv.cnoctave.top/pdf/2611.33444#page=1)
BUSEMANN FUNCTIONS AND GIBBS MEASURES (https://www.math.utah.edu/~firas/Papers/DLR-arxiv.pdf#page=3)
The Annals of Probability (https://www.imstat.org/publications/aop/aop_52_5/aop_52_5.pdf#page=6)
Probability Theory and Related Fields (https://www.math.utah.edu/~firas/Papers/KPZBusemanns.pdf#page=14)
Half-space polynuclear growth: KPZ universality (https://pith.science/paper/2611.01475)
Stationary measures for the KPZ equation (https://lmrs.univ-rouen.fr/sites/lmrs.univ-rouen.fr/files/styles/kpz-invariant-measures-rouen.pdf#page=3)
Convergence of the environment seen from geodesics in exponential last-passage percolation (https://ems.press/journals/jems/articles/14298532)
Convergence of exclusion processes and the KPZ equation to the KPZ fixed point (https://ouci.dntb.gov.ua/en/works/7XqEyyM4/)
Edge behavior of the KPZ fixed point under upper-tail conditioning (https://pith.science/paper/2611.22770)
Proceedings of the International Congress of Mathematicians 2026 - Volume 2: Plenary Lectures | The KPZ Fixed Point (https://epubs.siam.org/doi/10.1137/25M1805643)
Scaling Limit of Multi-Type Invariant Measures via the Directed Landscape (https://academic.oup.com/imrn/article/2024/17/12382/7727191?searchresult=1)
Diffusive scaling limit of the Busemann process in last passage percolation (https://www.research.ed.ac.uk/en/publications/diffusive-scaling-limit-of-the-busemann-process-in-last-passage-p/)
The roads taken in the directed landscape (https://pith.science/paper/2611.18360)
The directed landscape in half-space (https://www.researchgate.net/publication/403791244_The_directed_landscape_in_half-space/download)
(https://web.lfzhang.com/)
Characterization of the directed landscape from the KPZ fixed point (https://pith.science/paper/2412.13032)
Random Growth and KPZ Universality | Simulation Projects (https://www.math.purdue.edu/~cjanjigi/introduction/random-growth.html)
SPMES: Stationary horizon as the universal multitype stationary distribution - Timo Seppalainen - YouTube (https://www.youtube.com/watch?v=ARYJb6q3Ykc)
Sylvain Prolhac | Approach to stationarity for KPZ fluctuations in finite volume - YouTube (https://www.youtube.com/watch?v=QkeIy9nXfUQ)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:32:23</summary>

````text
<current_time_reminder>It is 2026-12-13 04:32:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:32:27*

````text
exec
await eval(load('lit'))('stlit',['Height function covariance point-to-line coalescence directed landscape stationarity Brownian Palm typical intersection', 'first passage percolation variance exponent shape lattice improvement curvature planar universality', 'universal KPZ exponents variance shape curvature nonintegrable general edge weights last passage'])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

Percolation since Saint-Flour (https://aixiv.openai.com/1207.0373/extended-abstract ; rewritten summary of https://arxiv.org/abs/1207.0373)
Geodesic rays and exponents in ergodic planar first passage percolation (https://aixiv.openai.com/1912.06338/snippet-9-41 ; rewritten summary of https://arxiv.org/abs/1912.06338)
Height function covariance and point-to-line coalescence in the directed landscape (https://aixiv.openai.com/2611.33444/extended-abstract ; rewritten summary of https://arxiv.org/abs/2611.33444)
Transversal fluctuations for a first passage percolation model (https://aixiv.openai.com/1605.05965/snippet-9-25 ; rewritten summary of https://arxiv.org/abs/1605.05965)
Fluctuation lower bounds in planar random growth models (https://aixiv.openai.com/1810.03656/snippet-19-25 ; rewritten summary of https://arxiv.org/abs/1810.03656)
Rotationally invariant first passage percolation: Breaking the $n/\log n$ Variance Barrier (https://aixiv.openai.com/2604.01214/extended-abstract ; rewritten summary of https://arxiv.org/abs/2604.0121
Height function covariance and point-to-line coalescence in the directed landscape (https://aixiv.openai.com/2611.33444/snippet-96-106 ; rewritten summary of https://arxiv.org/abs/2611.33444)
Diffusive geodesics wandering in networks of rigid chains (https://aixiv.openai.com/2512.04682/snippet-118-136 ; rewritten summary of https://arxiv.org/abs/2512.04682)
Rotationally invariant first passage percolation: Concentration and scaling relations (https://aixiv.openai.com/2312.14143/snippet-25-77 ; rewritten summary of https://arxiv.org/abs/2312.14143)
Geodesic rays and exponents in ergodic planar first passage percolation (https://aixiv.openai.com/1912.06338/snippet-1-7 ; rewritten summary of https://arxiv.org/abs/1912.06338)
Kardar-Parisi-Zhang Universality in First-Passage Percolation: the Role of Geodesic Degeneracy (https://aixiv.openai.com/1802.05253/extended-abstract ; rewritten summary of https://arxiv.org/abs/1802.
First passage percolation and competition models (https://aixiv.openai.com/1005.0649/snippet-236-240 ; rewritten summary of https://arxiv.org/abs/1005.0649)
Fluctuation lower bounds in planar random growth models (https://aixiv.openai.com/1810.03656/snippet-178-204 ; rewritten summary of https://arxiv.org/abs/1810.03656)
Height function covariance and point-to-line coalescence in the directed landscape (https://aixiv.openai.com/2611.33444/snippet-38-52 ; rewritten summary of https://arxiv.org/abs/2611.33444)
Lower bounds on non-random fluctuations in planar first passage percolation (https://aixiv.openai.com/2511.06166/snippet-1-15 ; rewritten summary of https://arxiv.org/abs/2511.06166)
Height function covariance and point-to-line coalescence in the directed landscape (https://aixiv.openai.com/2611.33444/snippet-884-886 ; rewritten summary of https://arxiv.org/abs/2611.33444)
The scaling relation chi = 2 xi - 1 for directed polymers in a random environmen
… [2606 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:32:28</summary>

````text
<current_time_reminder>It is 2026-12-13 04:32:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:32:32*

````text
exec
let r=await tools.web__run({open:[{ref_id:"https://arxiv.org/abs/2611.33444"},{ref_id:"https://arxiv.org/pdf/2611.33444"}],response_length:"short"});store("htcov",r);text(String(r).slice(0,3950))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

[2611.33444] Height function covariance and point-to-line coalescence in the directed landscape (https://arxiv.org/abs/2611.33444)
citeturn112view0 [wordlim: 200] Crawled: today; Content type: text/html; Source: open({"ref_id":"https://arxiv.org/abs/2611.33444","lineno":null}); Total lines: 157
L0: 【0†Search】 【1†Submit】 【2†Donate†info.arxiv.org】 【3†Log in】
L1: 
L2: Search arXiv [Input: Search papers by title, author, abstract, or ID...] [Input] [Input]
L3: 
L4: Press Enter to search · 【4†Advanced search】
L5: 
L6: # Mathematics > Probability
L7: 
L8: [Submitted on 24 Nov 2026]
L9: # Title:Height function covariance and point-to-line coalescence in the directed landscape
L10: 
L11: Authors:【5†Yu Gu】, 【6†Jeremy Quastel】, 【7†Tianhao Xian】
L12: 
L13: View a PDF of the paper titled Height function covariance and point-to-line coalescence in the directed landscape, by Yu Gu and 2 other authors
L14: 
L15: 【8†View PDF】 【9†HTML (experimental)】
L16: > Abstract:We prove an integration-by-parts formula for the KPZ fixed point with a deterministic $C_b^1$ terminal reward. For flat data, let $C(x)$ denote the spatial height covariance at time one. For almost every $x>0$, we show that $-C'(x)$ is the probability that the point-to-line geodesics started at $0$ and $x$ coalesce by time one. The proof uses Gaussian integration by parts for the O'Connell--Yor polymer, followed by the zero-temperature and directed-landscape limits.
L17: Comments:  | 27 pages
L18: Subjects:  | Probability (math.PR)
L19: MSC (Mathematical Subject Classification) classes:  | 60K35 (Primary), 60K37
L20: Cite as:  | 【10†arXiv:2611.33444】 [math.PR]
L21:    | (or 【11†arXiv:2611.33444v1】 [math.PR] for this version)
L22:    | 【12†https://doi.org/10.48550/arXiv.2611.33444†doi.org】 arXiv-issued DOI via DataCite (pending registration)
L23: ## Submission history
L24: 
L25: From: Tianhao Xian [【13†view email】]
L26: [v1] Tue, 24 Nov 2026 21:07:41 UTC (29 KB)
L27: 
L28: Full-text links:
L29: 
L30: ## Access Paper:
L31: 
L32: View a PDF of the paper titled Height function covariance and point-to-line coalescence in the directed landscape, by Yu Gu and 2 other authors
L33: 
L34:   * 【8†View PDF】
L35:   * 【9†HTML (experimental)】
L36:   * 【14†TeX Source】
L37: 
L38: 【15†view license】
L39: 
L40: ### Current browse context:
L41: 
L42: math.PR
L43: 
L44: 【16†< prev】   |   【17†next >】
L45: 
L46: 【18†new】 | 【19†recent】 | 【20†2026-11】
L47: 
L48: Change to browse by:
L49: 
L50: 【21†math】
L51: ### References & Citations
L52: 
L53:   * 【22†SciX†scixplorer.org】
L54:   * 【23†Google Scholar†scholar.google.com】
L55:   * 【24†Semantic Scholar†api.semanticscholar.org】
L56: 
L57: [Button: export BibTeX citation] Loading...
L58: 
L59: ## BibTeX formatted citation
L60: 
L61: [Button: ×]
L62: 
L63: loading...
L64: 
L65: Data provided by:
L66: 
L67: ### Bookmark
L68: 
L69: [Input] Bibliographic Tools
L70: # Bibliographic and Citation Tools
L71: 
L72: [Input] Bibliographic Ex
… [998 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:32:33</summary>

````text
<current_time_reminder>It is 2026-12-13 04:32:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:32:37*

````text
exec
let r=await tools.web__run({find:[{ref_id:"https://arxiv.org/pdf/2611.33444",pattern:"identity"},{ref_id:"https://arxiv.org/pdf/2611.33444",pattern:"Gibbs"}],response_length:"long"});store('htcovpdf',r);text(String(r).slice(0,5350))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Height function covariance and point-to-line coalescence in the directed landscape (https://arxiv.org/pdf/2611.33444)
citeturn113view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 27; Source: find({"ref_id":"https://arxiv.org/pdf/2611.33444","pattern":"identity"}); Total lines: 3208
L11@P0: at 0 and x coalesce by time one. The proof uses Gaussian integration by parts for the O’Connell–Yor
L12@P0: polymer, followed by the zero-temperature and directed-landscape limits.
L13@P0: Contents
L14@P0: 1. Introduction 2
L15@P0: Coalescence asymptotics 4
L16@P0: 2. Setting and main results 6
L17@P0: 2.1. Covariance and coalescence 6
L18@P0: 2.2. Flat short-distance coefficient 6
L19@P0: 2.3. Integration by parts for the height function 7
L20@P0: 3. Proofs of the directed landscape identities 7
L21@P0: 3.1. Integration by parts 7
L22@P0: 3.2. Proof of the covariance identity 8
L45@P1: universality class [11]. Besides describing fluctuations of passage times, it carries a random geometry
L46@P1: of optimizing paths, or geodesics. A fundamental feature of this geometry is coalescence: geodesics
L47@P1: starting at different spatial points may meet and thereafter follow the same path. The purpose of
L48@P1: this paper is to relate this geometric event to the spatial covariance of the KPZ fixed point, and to
L49@P1: establish an integration-by-parts identity which explains the relation.
L50@P1: Let L(x, s; y, t) be the directed landscape. For a terminal reward h0, consider the point-to-line
L51@P1: variational problem
L52@P1: (1) h(x) = sup
L53@P1: y∈R
L54@P1: {L(x, 0; y, 1) + h0(y)}.
L55@P1: This is the t = 1 KPZ fixed-point height function. Write γt(x) for the rightmost optimizing path
L56@P1: from (x, 0) to its maximizing terminal point at time 1. For two starting points x < y, let τx,y be
L57@P1: the first time their paths meet, with τx,y = ∞ if they do not meet by time 1. Once two optimizing
L58@P1: paths meet, they coalesce. Thus {τx,y ≤ 1} is the event that their optimizing paths have joined
L59@P1: during the unit time interval.
L60@P1: For flat reward h0 ≡ 0, the process h is spatially stationary. In our normalization, it is related
L61@P1: to the standard Airy1 process by h(x)
L62@P1: d= 21/3A1(2−2/3x), as processes. Set
L63@P1: C(x) = Cov(h(0), h(x)), p(x) = P(τ0,x ≤ 1), x ≥ 0.
L64@P1: Our first main result is the exact identity
L65@P1: (2) C(a) − C(b) = Z b
L66@P1: a
L67@P1: p(x) dx, 0 ≤ a < b.
L68@P1: In particular, C is absolutely continuous and −C
L69@P1: ′
L70@P1: (x) = p(x) for almost every x > 0. This identifies
L71@P1: a two-geodesic coalescence probability with the spatial derivative of a two-point height covariance.
L72@P1: The geometric meaning of the identity can be expressed through the endpoint map. Under
L73@P1: flat reward, let Y (x) = γ1(x) be the rightmost maximizing endpoint. The map x 7→ Y (x) is
L74@P1: nondecreasing and has intervals of constancy
… [2398 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:32:39</summary>

````text
<current_time_reminder>It is 2026-12-13 04:32:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:32:43*

````text
exec
let s=String(load("htcovpdf"));text(s.slice(5400,8700))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

L132@P2: Here χGOE has the standard GOE Tracy–Widom law. The proof, including the third-order uniform
L133@P2: Airy1 Fredholm-minor remainder, is given in Appendix D.
L134@P2: For h0(y) = σB(y), where B is two-sided Brownian motion with variance 1 per unit distance,
L135@P2: independent of the directed landscape, we also have
L136@P2: Vσ(t, L) = E
L137@P2: 
L138@P2: (hσ(t, L) − hσ(t, 0))2
L139@P2: 
L140@P2: , pσ(t, L) = Pσ(τ0,L ≤ t).
L141@P2: In the variance-2 Brownian normalization of the KPZ fixed point, the corresponding Gaussian
L142@P2: integration-by-parts relation takes the form
L143@P2: (8) 1
L144@P2: 2
L145@P2: ∂LVσ(t, L) = σ
L146@P2: 2
L147@P2: 2
L148@P2: +
L149@P2: 
L150@P2: 1 −
L151@P2: σ
L152@P2: 2
L153@P2: 2
L154@P2: 
L155@P2: pσ(t, L), L > 0,
L156@P2: or, equivalently,
L157@P2: Vσ(t, L) = σ
L158@P2: 2L + (2 − σ2
L159@P2: )
L160@P2: Z L
L161@P2: 0
L162@P2: pσ(t, x) dx.
L163@P2: For σ = 0 this is (5); at σ
L164@P2: 2 = 2 it reduces to the Brownian invariant increment variance 2L. The
L165@P2: coefficient 1 − σ
L166@P2: 2/2 arises from the additional Gaussian integration by parts in the random initial
L167@P2: profile, which cancels part of the environmental coalescence contribution; compare [14, 20]. The
L173@P2: systems; see, for example, the classical coalescing-walk construction of Arratia [1]. A particularly
L174@P2: transparent example is the duality between the voter model and coalescing random walks [17]. If
L175@P2: the voter model starts from independent Bernoulli(q) spins, then the covariance of two spins at
L176@P2: time t is q(1 − q) times the probability that their backward ancestral walks have coalesced by time
L177@P2: t. Correlations can therefore be understood through shared ancestry. Our identity is reminiscent
L225@P3: limit to the directed landscape. The passage to the limit requires joint control of the height field,
L226@P3: optimizing paths, and their first coalescence times. This route yields (9) without appealing to an
L227@P3: explicit Fredholm determinant formula for the KPZ fixed point.
L228@P3: Coalescence asymptotics. The exact identity also makes it possible to transfer quantitative
L229@P3: information about the Airy1 process to the geometry of geodesics. Basu, Busani, and Ferrari [3,
L230@P3: Theorem 1.1] proved sharp bounds on the cubic exponential scale of the Airy1 covariance. In the
L231@P3: normalization of the directed landscape used here, their estimates take the form, for sufficiently
L232@P3: large x and suitable positive constants,
L233@P3: (10) e
L234@P3: −x
L235@P3: 3/3−cx log x ≤ C(x) ≤ e
L236@P3: −x
L237@P3: 3/3+c′x2
L238@P3: .
L239@P3: Since p(x) is nonincreasing, the integrated covariance identity (2) allows one to bound p(x) between
L240@P3: covariance differences on adjacent intervals. In particular,
L241@P3: (11) limx→∞
L242@P3: 1
L243@P3: x
L244@P3: 3
L245@P3: log P(τ0,x ≤ 1) = −
L246@P3: 1
L247@P3: 3
L248@P3: .
L336@P4: in (11). 
… [348 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:32:43</summary>

````text
<current_time_reminder>It is 2026-12-13 04:32:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:32:58*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Looked up GQX https://arxiv.org/abs/2611.33444 (directed landscape IBP derivative −C'=P(coalescence) by OY). Key heuristic discrete: translate single field columnwise via ordered swaps (move distinguished hole) F1,F2. Variations antisymmetric per column; cancellation when common geodesic after. Need exact identity localization near branch.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:32:58</summary>

````text
<current_time_reminder>It is 2026-12-13 04:32:58 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:33:12</summary>

**Centering derivative via swaps**

</details>

*Tool call — 2026-12-13 04:33:17*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Define A_i=E H_A H_B^{shift_i}−H_B H_A^{shift_i}, shift of suffix i..N by +1, H weighted min of tilted F. A_0 gap derivative via stationarity, A_N=0. A_i−A_{i+1} involves only single spatial column law translated by one. Given past and future, if all optimizers locked in disjoint (resp. identical) spatial channels, integrals exactly cancel. Want local expansion via interpolation transfer principal part at near branch contacts J only. ISSUES: near tie suboptimal internal branches or weak prefix differences. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:33:17</summary>

````text
<current_time_reminder>It is 2026-12-13 04:33:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:33:32*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Conditional layer V (directed independent vertices). H_A^0=min p_y+f_y+V_y, H_B^s=min q_{y-s}+f_y+V_y. Survival integral exact via product max thresholds; shift only prefix penalties since f aligns. For A_i−A_{i+1}, A same vs p shifted q before V, after. Given past and future, q_y−p_y nonincreasing by Monge. Aim exact telescoping supported tie contact J.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:33:32</summary>

````text
<current_time_reminder>It is 2026-12-13 04:33:32 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:33:43</summary>

**Choosing interface spacer**

</details>

*Tool call — 2026-12-13 04:33:47*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`KEY exact surgery avoid interpolation with fixed hybrid value at each column: for lag c choose Dijkstra prefix label partition by A/B; translate lower strip boundary arrivals downward 1, upper same, insert hole. Define U_i=E min(new arrival + independent suffix). U_0 shifted inputs, U_N=unshifted. Difference U_{i+1}−U_i realized in one column near interface using shifted unused weights, holes, strict losses. Gives exact localized mark in directed environment. For undirected lattice, need Dijkstra updates and state containing all vertices not finalized plus boundary arrivals; can shift lower finalized region and replace interface boundaries, preserve future independent via Dijkstra. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:33:47</summary>

````text
<current_time_reminder>It is 2026-12-13 04:33:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:34:06*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Idea U_k for undirected after Dijkstra first k old vertices: starting seeds = exposed foremost boundary offers with actual prefix costs translated per last label, all terminal candidates reached included. Future in full strip independent, either remove translated finalized vertices (to match single label process exactly) or cap via common copies of all revealed edges. At two labels overlapping, collision seeds and oriented holes. U_∞=U. Difference U_{k+1}−U_k local conditional update, zero if no interference between shifted labels at v. Need charge to contact in past plus original-law ordinary suffix with cost through v ≤U+O(1). 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:34:06</summary>

````text
<current_time_reminder>It is 2026-12-13 04:34:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:34:20*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Alternative maintain old revealed weights shifted predictably; U_k = E min over *all boundary edge seeds* (incl novel and existing) plus unrestricted iid completion with revealed weights. Initial translated. Update removes v seeds and replaces via outgoing. Ignoring neighbors already finalized could induce changes even away from interface because new optimizers through old holes. Need enforce deleted translated finalized vertices. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:34:20</summary>

````text
<current_time_reminder>It is 2026-12-13 04:34:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:34:34*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`At outward shift m≫log^C n, with high probability every relevant shifted original path has no overhang on translated opposing finalized label (via coarse uniform tests), gives U_k ≤ U by following translated winner suffix. For reverse, shortcut in opened gap implies nearby interface contact, may charge U_k drop to contact in original or *conditional independent old suffix* before last return. Need uniform integrability of U_k changes via J(m) growth. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:34:35</summary>

````text
<current_time_reminder>It is 2026-12-13 04:34:35 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:34:50</summary>

**Defining the strip state**

</details>

*Tool call — 2026-12-13 04:34:54*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Cleanest: continuum limiting semigroup (stationary long F and independent strips D, Monge). Lag c order. Cut dual profile p(y)=min(A_in(y),B_in(y)+c) split at interface z. At cut time s define exact U_s=E min_{y≤z,z≤y'}{p(y)+F_s(y−h),p(y')+F_s(y')}, h outward. Then U_0 shifted, limit after merger U. Difference per slab via exact independent translation of restricted D on either side, using localization. At effective scale r≫h, want ∂_h/h mark via *moving interface at s integrated exactly by Monge*. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:34:54</summary>

````text
<current_time_reminder>It is 2026-12-13 04:34:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:35:06*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Truncated offers at split z novel: U_s^h(c)=min_{y<z}A_s(y)+F_s(y−h), min_{y>z}B_s(y)+F_s(y)+c. Integrate changes wrt c. At h decreasing to 0 nearly crossing, disjoint arms. Influence from future proportional P(merge after s) via covariance of minima of separated groups, and vanishes on plateau A−B constant spanning all feasible exits (already merged). Can establish positive nonincreasing mass assigned terms over time, plus per-slab response localization using independent copies and J. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:35:06</summary>

````text
<current_time_reminder>It is 2026-12-13 04:35:06 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:35:17</summary>

**Computing split derivative**

</details>

*Tool call — 2026-12-13 04:35:21*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`U_s^h with split: independent A,B,F, difference c varying intervals monotone; local contact bound Dijkstra in future for integrated conditional distributions. At actual optimizing lag c, if preferred endpoints at s are same and A−B plateau on interval, tie near split impossible unless y near boundary of plateau. Thus U_s response vanishes after merge, should identify mark D at merger. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:35:21</summary>

````text
<current_time_reminder>It is 2026-12-13 04:35:21 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:35:36</summary>

**Defining a signed defect**

**Constructing a local partition**

</details>

*Tool call — 2026-12-13 04:35:41*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Idea: rank-one rectangles with BKR at every scale. For scalar covariance V(A,B), lack harmonic truncation when h≪gap g may be resolved by comparing R_h in average translated across window g δ. Distributional derivative tested against gap function φ at scale g. Then comparison error O(Pbad^α/δ) from field estimates alone. At next step can track smooth test φ weighted, giving contraction across shrinking scales without h issue. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:35:41</summary>

````text
<current_time_reminder>It is 2026-12-13 04:35:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:35:53*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Goal width shrink at adaptive stopping based on *only independent pre-channel states*. F suffix Hölder norm tail. Conditional near-optimal endpoint set over Bounded F class. As time grows, these sets expand; stop when first approach. If near relevant heights almost coincide we can trim those only by allowing state where *probability* p that relevant heights within g tiny. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:35:53</summary>

````text
<current_time_reminder>It is 2026-12-13 04:35:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:36:06*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Aim signed RN representation localized integration contacts J. If E[difference restricted by selection event] ≤C P(event)h for arbitrary pre-merge selection events (finite cylinders), can pass to RN measure supported on paths and asymptotic constant via conditional IIC. Contact count on event via erasure with coarse event preserved under vanishing changes, so uniform C viable. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:36:06</summary>

````text
<current_time_reminder>It is 2026-12-13 04:36:06 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:36:19</summary>

**Checking replica coupling**

**Building channel penalties**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:36:30</summary>

**Simplifying skew-shift gap law**

</details>

*Tool call — 2026-12-13 04:36:36*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Gap derivative ∂ E(Z−c)+ dominated E δ(Z−c) for all left cost groups via J. Seeking conditional convex order for F(y) shift given F_left differences. Enough nonnegativity test f(Fleft vector)*call(Z) all f≥0 via Dijkstra preserving left prices *for every event*. If rightmost A wins for given lag c, all earlier paths are outside B by order. Then group displacement preserves left profiles simultaneously, also with lag changes. If B wins, left prices can change along last B-path. Need handle via conditioning on equality at A vs B. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:36:37</summary>

````text
<current_time_reminder>It is 2026-12-13 04:36:37 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:36:49</summary>

**Designing a conditional bijection**

</details>

*Tool call — 2026-12-13 04:36:52*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Joint CDF shift any left thresholds s_i, right t, Dijkstra bound gives ∂_h P(all X_i>s_i,X_B>t)=−∑ k_i(s,t) P(X_i=s_i,B=t,others>s). Need prove marked measure additive when restricting to left events. If coefficient at branch deterministic by ergodicity relax. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:36:53</summary>

````text
<current_time_reminder>It is 2026-12-13 04:36:53 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:37:02</summary>

**Testing Dijkstra coupling**

</details>

*Tool call — 2026-12-13 04:37:07*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`At c with A winner, coupling preserves earlier A0 prices for all labels due planar order, except near D=c. Derivative order for comparison P(A wins, internal E in event) may determine R via Efron-Stein lag from both sides. A0 merges before A-B: near contact E unchanged. If after, A0 unchanged, only F_A suffers. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:37:07</summary>

````text
<current_time_reminder>It is 2026-12-13 04:37:07 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:37:22</summary>

**Deriving commutation constraints**

**Exploring harmonic marks**

</details>

*Tool call — 2026-12-13 04:37:28*

````text
exec
await eval(load("ep"))(`curl -fsS --max-time 8 https://mempool.space/api/blocks/tip/height; echo; ls -l /home/scott/FPP-fluctuations/research | head -8`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:

979917
total 100
-rw-r-----+  1 scott scott  6246 Dec 13 04:30 GUIDE.md
-rw-r-----+  1 scott scott 25712 Dec 13 04:29 README.md
-rw-r-----+  1 scott scott 25630 Dec 13 04:29 SHA256SUMS
drwxr-x---+ 10 scott scott  4096 Dec 13 04:29 archive
-rw-r-----+  1 scott scott 21591 Dec 13 04:29 index.json
-rw-r-----+  1 scott scott  7311 Dec 13 04:29 verify.py

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:37:28</summary>

````text
<current_time_reminder>It is 2026-12-13 04:37:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:37:43</summary>

**Averaging curvature over slopes**

**Testing Bregman telescoping**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:37:49</summary>

**Exploring two-sided tilt averaging**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:37:52</summary>

**Constructing tilt-matched boundary profiles**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:38:03</summary>

**Bounding Palm sensitivity**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:38:19</summary>

**Using lattice Busemann energy**

**Bounding separation probability**

</details>

*Tool call — 2026-12-13 04:38:25*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Turn to micro shear approach. Aim tilt response via local jumps/permutations preserving product law and displacement across seams. Variational representation maximizing stationary +/- path environment. Need realize endpoint change v at quadratic cost via near-tie switches that translate the rest of field by ±1 preserving law (joint map swap paired outcomes), susceptibility. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:38:25</summary>

````text
<current_time_reminder>It is 2026-12-13 04:38:25 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:38:39</summary>

**Checking cubic moment bounds**

**Verifying cubic moment identity**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:38:46</summary>

**Probing reverse-Hölder bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:38:56</summary>

**Deriving two-scale bounds**

**Estimating conditional collisions**

</details>

*Tool call — 2026-12-13 04:39:04*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Tractable consequence if needed: Q³/n integrated in dual tilt p comparable Lebesgue length dt and n/Q³ integrated dt comparable dg'. Gives exact matching cubic annealed direction scale all laws without any shape. Via equal-mass adapted intervals W/n and δ=1/Q. For q<3 upper annealed, mean over supported normals. Explore using pressure smoothing and collision at cells near tilted profiles. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:39:04</summary>

````text
<current_time_reminder>It is 2026-12-13 04:39:04 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:39:19</summary>

**Testing combinatorial lemma**

**Testing flat-minima stability**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:39:28</summary>

**Testing alternate inequality**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:39:36</summary>

**Exploring Gaussian coupling**

**Developing switching coupling**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:39:43</summary>

**Testing the star inequality**

</details>

*Tool call — 2026-12-13 04:39:45*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Star inequality desired P(A(F,G),A(F,H))²≤C P(A)^3. Can we use measure-preserving swapping paths with two independent stars to get three disjoint pairs? A(F,G): F(z)+G(z)≥0 all z. Raw six field values may fail matching (two dominating F). Perhaps exploit opposite one-sided records separately, cyclic origin shifts preserve measure. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:39:45</summary>

````text
<current_time_reminder>It is 2026-12-13 04:39:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:40:10</summary>

**Refining cubic-mix theorem**

**Building balanced-ray proof**

</details>

*Tool call — 2026-12-13 04:40:17*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`04:40 BREAKTHROUGH shape-free exact 1/3 on dense uniformly positive-dimensional subsets of EVERY arc! Since dg' doubling and fully supported, on any dyadic interval I, keep density in fixed factor of mean on nested dyadic descendants by choosing denser child when low and vice versa. Quantitative Frostman lower with probabilities tilting log increments to mean zero (or sin zero for cos test). b≤1−α ⇒ child densities factors 1±b. Choose p solving p sin(λ log(1+b))+(1−p)sin(λ log(1−b))=0; potential cos(λ S) killed at ±π/2λ; E φ(S')≥(1−Cλ²)φ(S). Weight live children by p_i φ_i / Σ, cylinder mass ≤pmax^m/(1−Cλ²)^m. Dimension >0 uniform, potentially sharpen via entropy. Along t nested densities bounded, d_t(u)≈u² all small scales by adjacent comparability. Thus uniform normalization on each compact subset, both normals and rays positive dim. Shape-free natural cubic average and weak bounds in addition. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:40:17</summary>

````text
<current_time_reminder>It is 2026-12-13 04:40:17 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 04:40:21 UTC

I found a way to get the exact one-third scale on a set of directions of positive Hausdorff dimension inside every open arc, without assuming curvature at any chosen ray. The idea is to select nested intervals where the curvature measure stays comparable to length. I’m checking that the construction leaves enough choices at every scale to prove the dimension bound.

<details><summary>Reasoning summary — 2026-12-13 04:40:39</summary>

**Developing fixed-scale branching**

**Analyzing sliding windows**

</details>

*Tool call — 2026-12-13 04:40:49*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`IMPROVED binary split: choose each child by bisecting normalized (length + μ=dg' mass). Thus length fractions a,1−a, mass fractions 1−a,a, with a∈[c,1−c] from doubling. Log density increments exactly ±log((1−a)/a)≤M, uniform fair coin. Potential cos works cleanly. Moreover length*mass shrinks by a(1−a) at both child options. Frostman exponent ≥log2 / (−.5 log c(1−c)). Can choose independent uniform time partition via dyadic scales of *product*. Dimension both projections, inverse g' bi-Lipschitz on this Cantor set. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:40:49</summary>

````text
<current_time_reminder>It is 2026-12-13 04:40:49 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:41:09</summary>

**Strengthening finite-scale bands**

</details>

*Tool call — 2026-12-13 04:41:13*

````text
exec
await eval(load("ep"))(`curl -fsS --max-time 8 https://blockstream.info/api/blocks/tip/height;echo; sed -n '1,47p' profiles.tex; cat checks/intrinsic-check.md | head -6`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:

979917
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
2026-12-13 03:06 v1 frozen, proposed. Own review only. /timestamps/20261213T030608Z-intrinsic-v1, V8 load("otsintrinsic"). Depends on corridors v2, scales v2, power v1. 
- Applications of shift from power with population starts use G1,G2 physical slope p'=secant+γ/Q+O(1/Q), difference made strictly increasing by ±n^-4 i, truncated starts |i|≤n^{1−ξ/2}, omitted margin cost o(n^−A) via Q≤n^.5−ξ. Correct labels and erasure for all intervals from corridors. Activation extends to weak penalties; rough cone via comparison at each actual start, O(n^−c) tilt perturbation. Lag |c|≤3δQ and neighborhood events guarantee first reaches upper start late, strict prefixes lower by cW for any optimal starting site b
… [2301 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:41:14</summary>

````text
<current_time_reminder>It is 2026-12-13 04:41:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:41:31*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`New note directions.tex: U all useful, every interval I length l, m=σ(I), θ=m/l, N_I=C/(l m²). For n≥N_I, Q³/n comparable effective inverse density w/σ(B), w=Q²/n, ν=1/Q. Since w ν²=1/n and σ(B)≈ν. Then ∫_I sd³ dσ≈n l and ∫_I sd^-3 dt≈m/n; sup over n reciprocal weak(1) via Hardy-Littlewood centered maximal. Q(n,t) comparable on B and w≤l, disjoint Vitali. Cubic average error and L³ normal sampling. Good uniform Frostman compact in each I with sd≈(n/θ)^1/3 simultaneous. Hausdorff bounds exceptional directions using σ(B) ≈ 1/Q and variable dimension via Hölder blowup sets dt_p~(1/p)^η. derive: χ high ≥χ0>1/3, Q≥n^χ' with χ'<χ0 ⇒ w=Q²/n ≥(1/Q)^{1/χ'−2}. σ(B)≤C w^{χ'/(1−2χ')}; image in normal dim≤(1−2χ')/χ'. For χ low ≤χ0<1/3, w≤(1/Q)^{1/χ'−2} gives σ(B)≥c w^{χ'/(1−2χ')}, slope exceptional dim≤χ0/(1−2χ0). At a.e. t Lebesgue and p normal, if derivative exists zero/finite determine lim Q³/n ~2/g'' (0→∞) resp 2 t'_p (0→0). 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:41:31</summary>

````text
<current_time_reminder>It is 2026-12-13 04:41:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:42:10*

````text
exec
store("directn",`async(s,mode)=>await eval(load("epfile"))('directions.tex',s,mode)`)
let h=(await eval(load("readEP"))("profiles.tex")).split("\\newcommand{\\Lip}")[0].replaceAll("Tilted profiles and curvature","Directions with one-third fluctuations")
await eval(load("directn"))(h+String.raw`
\newcommand{\HH}{\mathcal H}
\newcommand{\dd}{\mathrm{d}}
\newcommand{\TT}{\mathcal T}
\newcommand{\sz}{\mathcal S}
\newcommand{\Hd}{\dim_{\mathrm H}}
\newcommand{\osc}{\operatorname{osc}}
\title{Directions with one-third fluctuations\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This note gives two consequences of the proposed intrinsic fluctuation estimates. First, every open arc contains a compact set of directions of positive Hausdorff dimension on which the fluctuations have the one-third scale, uniformly at all sufficiently large lengths. The directions are fixed independently of length. This requires no curvature hypothesis at a prescribed direction. Second, the cubic mean of the standard deviation over supporting normals has the one-third scale. We give local versions of both results. The arguments here are deterministic once the estimates in the companion papers are granted. A uniform one-third bound in all directions remains open.

\section{Statements}

On the unoriented edges of the square lattice take independent nonnegative weights of common law~$\nu$ and let~$m=\inf\operatorname{supp}\nu$. Assume
\begin{equation}\tag{U}\label{U}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }m=0,\\
  \nu(\{m\})<\vec p_c &\text{if }m>0.
 \end{cases}
\end{equation}
The thresholds are for ordinary and oriented bond percolation. Write~$T$ for the point-to-point cost, $\mu$ for the time constant, and
\[
  T_{n,t}=T(0,(n,[nt])),\qquad S_n(t)=\sd T_{n,t},\qquad
  g(t)=\mu(1,t).
\]
Here~$n$ is a positive integer and~$[\,\cdot\,]$ denotes nearest integer rounding with a fixed rule for ties. For the shape write
\[
 p(t)=g'(t),\qquad \sigma=\diff p,\qquad
 d_t(u)=\tfrac12(g(t+u)+g(t-u)-2g(t)).
\]
Under the results of~\cite{use,reg}, $p$ is continuous and strictly increasing, and~$\sigma$ has comparable masses on adjacent equal intervals in~$[-3/2,3/2]$. In particular the measure has no atoms and charges every nonempty open subinterval. Section~\ref{inputs} lists the precise inputs to the following arguments.

For each nondegenerate closed interval~$I\subset[-1,1]$ set
\begin{equation}\label{notation}
 l=|I|,\quad m_I=\sigma(I),\quad
 \theta_I=m_I/l,\qquad N_I=C_0\left(1+\frac{1}{l m_I^2}\right).
\end{equation}
Here~$C_0$ is a sufficiently large constant depending only on the edge law. Other constants below also depend only on the law unless specified. The symbol~$\asymp$ denotes comparison by positive constants uniform in the indicated parameters.

\begin{thm}\label{dense}
Assume~\eqref{U}. There is~$\alpha>0$ such that in every such~$I$ there exists a compact set~$E\subset I$ and a probability measure~$\lambda$ on~$E$ satisfying
\begin{equation}\label{Frostman}
 \lambda(J)\le C\big(|J|/l\big)^\alpha
 \quad\text{for every interval }J .
\end{equation}
Uniformly over~$t\in E$ and~$n\ge N_I$,
\begin{equation}\label{exact}
 S_n(t)\asymp(n/\theta_I)^{1/3},\qquad
 \PP\big(|T_{n,t}-ng(t)|>C v^2(n/\theta_I)^{1/3}\big)
       \le e^{-v}\quad(v\ge1).
\end{equation}
Moreover
\begin{equation}\label{bi}
 c\,\theta_I|s-t|\le |p(s)-p(t)|\le C\,\theta_I|s-t|
      \qquad(s,t\in E).
\end{equation}
In particular both~$E$ and~$p(E)$ have Hausdorff dimension at least~$\alpha$.
\end{thm}

The theorem chooses directions as a function of the law. It does not specify whether a given axis or diagonal lies in the set. Even a doubling measure with full support can be singular. The construction avoids assuming that the density of~$\sigma$ with respect to length is positive on a set of positive length.

\begin{thm}\label{cubic}
Under~\eqref{U}, uniformly in~$I$ and~$n\ge N_I$,
\begin{align}
 \frac1{m_I}\int_I S_n(t)^3\diff\sigma(t)
    &\asymp n/\theta_I ,\label{upperavg}\\
 \frac1l\int_I S_n(t)^{-3}\diff t
    &\asymp\theta_I/n .\label{loweravg}
\end{align}
In~\eqref{upperavg} one can replace~$S_n(t)^3$ by~$\E|T_{n,t}-ng(t)|^3$. For~$L\ge1$ one has the simultaneous bounds
\begin{align}
 \sigma\big\{t\in I:\sup_{n\ge N_I}
      S_n(t)/(n/\theta_I)^{1/3}>L\big\}
    &\le C L^{-3}m_I,\label{weak1}\\
 \big|\big\{t\in I:\sup_{n\ge N_I}
     (n/\theta_I)^{1/3}/S_n(t)>L\big\}\big|
    &\le C L^{-3}l .\label{weak2}
\end{align}
\end{thm}

Thus for almost every supporting normal the upper bound holds at every sufficiently large length, with a direction-dependent constant. For almost every ray the analogous conclusion holds for the lower bound. The two measures in these statements need not be identified. Theorem~\ref{dense} gives a single set of positive dimension where both bounds hold.

For stronger power deviations we obtain dimension bounds in the respective coordinates. Define
\[
 \chi^+(t)=\limsup_{n\to\infty}\frac{\log S_n(t)}{\log n},\qquad
 \chi^-(t)=\liminf_{n\to\infty}\frac{\log S_n(t)}{\log n}.
\]
\begin{thm}\label{exception}
Assume~\eqref{U}. For~$1/3<a<1/2$ and~$0<b<1/3$,
\begin{align}
 \Hd\{p(t): |t|\le1,\ \chi^+(t)\ge a\}
       &\le (1-2a)/a,\label{dimupper}\\
 \Hd\{t: |t|\le1,\ \chi^-(t)\le b\}
       &\le b/(1-2b).\label{dimlower}
\end{align}
\end{thm}
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:42:10</summary>

````text
<current_time_reminder>It is 2026-12-13 04:42:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:42:40*

````text
exec
await eval(load("directn"))(String.raw`
\paragraph{Angles.}
The physical ray has angle~$\arctan t$ on this chart. The outer normal of the unit ball at~$(1,t)/g(t)$ points in the direction
\[
  (h(p),p),\qquad h(p)=g(t)-pt,\quad p=p(t).
\]
In fact this vector is~$\nabla\mu(1,t)$ by homogeneity. We have~$h>0$ on this chart by strict convexity and reflection in the vertical axis. Differentiating the minimum~$h(p)=\min_s(g(s)-ps)$ gives~$h'(p)=-t$ by continuity of the unique minimizer. The angle of the normal therefore has derivative~$g(t)/(h(p)^2+p^2)$ with respect to~$p$. This derivative is bounded above and bounded away from zero. Thus both changes to angles are bi-Lipschitz in the corresponding variables. The pushforward of~$\sigma$ under~$p$ is length measure on the image interval. By the lattice symmetries these interpretations cover the entire circle, taking a smaller closed subarc of any given open arc when applying Theorem~\ref{dense}.

\section{Inputs and the local density of curvature}\label{inputs}

Our setting is that of~\cite{AB}. We use the proposed two-sided estimate in~\cite[Theorems~A and~B]{int}, the adjacent-interval estimate in~\cite[Theorem~A]{reg}, and the proposed extension in~\cite{use} of the strict convexity and differentiability results in~\cite{ABG}. Strict convexity can instead be assumed explicitly where needed. These are substantial inputs. We use no independence properties beyond those involved in these results.

More precisely, under~\eqref{U} the inputs are the shape properties stated above and, with~$Q=R(n,t)$ the unique positive solution of
\begin{equation}\label{scale}
 n d_t(Q^2/n)=Q,
\end{equation}
the estimates
\begin{align}
 c_1 Q\le S_n(t)&\le C Q,\label{sd}\\
 \PP\big(|T_{n,t}-ng(t)|>C v^2 Q\big)&\le e^{-v}\quad(v\ge1)
 \label{tail}
\end{align}
for~$|t|\le1$ and all sufficiently large~$n$. The quantity~$w=Q^2/n$ tends uniformly to zero. This last assertion also follows directly by writing~$n=w/d_t(w)^2$ and using strict convexity on a compact set.

Write~$B(t,r)=[t-r,t+r]$. Adjacent-interval comparability implies that masses at a fixed dilation are comparable when all intervals stay in the larger chart. For example, doubling a centered interval adds two intervals whose masses are at most a constant times those of the corresponding inner halves. Also each of the two outer intervals has mass at least a constant times the mass of its adjacent inner half. The same comparisons apply to intervals of comparable length at a bounded multiple of that length apart, with constants depending on those multiples. We will use the identity
\begin{equation}\label{triangle}
 d_t(r)=\tfrac12\int_{B(t,r)}(r-|x-t|)\diff\sigma(x)
       \asymp r\,\sigma(B(t,r)).
\end{equation}
The lower bound follows by restricting to~$B(t,r/2)$. Consequently, for~$t\in[-1,1]$ and large~$n$,
\begin{equation}\label{param}
 \sigma(B(t,w))\asymp Q^{-1},\qquad
 w\,\sigma(B(t,w))^2\asymp n^{-1},\qquad
 Q^3/n\asymp \frac{w}{\sigma(B(t,w))}.
\end{equation}
The last comparison uses~$w=Q^2/n$.

\begin{lemma}\label{windows}
With~$C_0$ in~\eqref{notation} sufficiently large, $w=w(n,t)\le l/100$ for~$n\ge N_I$ and~$t\in I$. For~$s\in I$ with~$|s-t|\le5w$,
\[
 w(n,s)\asymp w(n,t),\qquad R(n,s)\asymp R(n,t).
\]
\end{lemma}

\begin{proof}
For~$r=l/100$, the interval~$B(t,r)$ contains a subinterval of~$I$ of length~$r$. By subdividing~$I$ and using adjacent comparability, $\sigma(B(t,r))\ge c_2 m_I$. Thus~$d_t(r)^2/r\ge c_3 l m_I^2$. The function~$d_t(r)^2/r$ increases strictly with~$r>0$ by convexity, since~$d_t(r)/r$ is positive and nondecreasing. At~$w$ it equals~$1/n$. This proves the first assertion.

For the other comparison, $\sigma(B(s,w))\asymp\sigma(B(t,w))$ on the stated range. Hence~$d_s(w)^2/w\asymp1/n$ by~\eqref{triangle} and~\eqref{param}. Since~$d_s(r)^2/r$ increases at least linearly in the ratio of radii, its level~$1/n$ is attained at a radius comparable to~$w$. This also compares the~$R$ values.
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

<details><summary>Context added by the Codex harness — 2026-12-13 04:42:40</summary>

````text
<current_time_reminder>It is 2026-12-13 04:42:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:43:10*

````text
exec
await eval(load("directn"))(String.raw`
\section{Selecting directions at all scales}\label{tree}

The following construction uses a balanced subdivision. Its purpose is to keep the logarithm of the density near its initial value through every generation. A path through the tree of intervals has two choices with opposite increments of exactly the same size.

\begin{lemma}\label{treelemma}
For each~$I$ there exist~$E,\lambda$ satisfying~\eqref{Frostman} and
\begin{equation}\label{balance}
 \sigma\big(B(t,r)\cap I\big)\asymp \theta_I r
       \qquad(t\in E,\ 0<r\le l).
\end{equation}
All constants and~$\alpha>0$ depend only on the adjacent-interval comparison constant.
\end{lemma}

\begin{proof}
Subdivide a closed interval~$D\subset I$ of positive length into two closed children with disjoint interiors. Choose the dividing point so that the left child~$D_0$ satisfies
\[
  \frac{|D_0|}{|D|}+\frac{\sigma(D_0)}{\sigma(D)}=1 .
\]
This choice exists and is unique by continuity and strict monotonicity. The right child~$D_1$ has the same sum. If~$a=|D_0|/|D|$, the proportions for length and mass respectively are~$(a,1-a)$ for~$D_0$ and~$(1-a,a)$ for~$D_1$. There is~$\eta\in(0,1/2)$ such that~$\eta\le a\le1-\eta$ at every step. Indeed if~$a\le1/2$, the mass proportion~$1-a$ is at most that of the left half, bounded away from one by comparison of the two halves. The right half gives the other bound.

Start at~$I$ and continue recursively. On the tree write
\[
 S(D)=\log\frac{\sigma(D)}{\theta_I|D|},\qquad
 b(D)=\log\frac{1-a}{a},\qquad M=\log\frac{1-\eta}{\eta}.
\]
Thus~$S(I)=0$, and the two increments of~$S$ at~$D$ are~$b(D)$ and~$-b(D)$ with~$|b(D)|\le M$. Keep only paths along which~$|S|<H$, for a fixed sufficiently large~$H$. To bound the number and distribution of the surviving paths, set
\[
 \varphi(s)=
 \begin{cases}
  \cos(\pi s/(2H))&(|s|<H),\\
  0&(|s|\ge H).
 \end{cases}
\]
Choose~$H>2M$ and put~$\kappa=\cos(\pi M/(2H))>1/2$. For a retained node with~$S(D)=s$,
\begin{equation}\label{cos}
 \varphi(s+b(D))+\varphi(s-b(D))\ge 2\kappa\,\varphi(s).
\end{equation}
Indeed continuing the cosine across the boundary only lowers the left side since~$|s\pm b(D)|<2H$. Apply the cosine addition formula to the continued function. In particular at least one child is retained.

Give the root mass one in a probability distribution on infinite paths. From a retained node distribute its mass to the children in proportion to~$\varphi(S(D_i))$. The probabilities of cylinders, meaning paths through a specified node, are consistent and define a probability on infinite binary sequences. Iterating~\eqref{cos}, the cylinder of a node~$D$ at depth~$k$ has mass at most
\begin{equation}\label{cyl}
 (2\kappa)^{-k}\varphi(S(D))\le(2\kappa)^{-k}.
\end{equation}
Every surviving path defines a unique point, because the lengths decrease by a factor at most~$1-\eta$. Let~$E$ be the set of such points and let~$\lambda$ be the image of the path probability. The set of surviving sequences is closed since exclusion happens after a finite prefix. The map to the point is continuous, so~$E$ is compact.

For clarity one can use the following exponent in~\eqref{Frostman}:
\begin{equation}\label{alpha}
 \alpha=\frac{\log(2\kappa)}{-\tfrac12\log(\eta(1-\eta))}>0 .
\end{equation}
At each division the product of length and mass is multiplied by~$a(1-a)\ge\eta(1-\eta)$ for either child. Hence on a retained cylinder
\[
 (|D|/l)^2 e^{S(D)}
     =\frac{|D|\sigma(D)}{l m_I}\ge(\eta(1-\eta))^k .
\]
By~\eqref{cyl} the path mass of this cylinder is at most~$e^{\alpha H/2}(|D|/l)^\alpha$. For an interval~$J$ of length~$0<r<l$, stop each path at its first interval of length at most~$r$. All these intervals have lengths between~$\eta r$ and~$r$, and distinct stopped intervals have disjoint interiors. At most~$2+2/\eta$ of them meet~$J$, since those contained in~$J$ have total length at most~$r$ and the others meet a boundary point. This proves~\eqref{Frostman}, including singleton intervals by taking a limit.

Fix~$t\in E$ and a path to it. Its stopped interval~$D$ at size~$r$ lies in~$B(t,r)\cap I$, has length at least~$\eta r$, and has mass between~$e^{-H}\theta_I |D|$ and~$e^H\theta_I |D|$. The mass of~$B(t,r)\cap I$ is at most a constant times~$\sigma(D)$ by adjacent comparability. One may subdivide the larger interval into a bounded number of equal pieces with at least one inside~$D$. This proves~\eqref{balance} also at~$r=l$ by taking~$D=I$.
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

<details><summary>Context added by the Codex harness — 2026-12-13 04:43:10</summary>

````text
<current_time_reminder>It is 2026-12-13 04:43:10 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 04:43:14 UTC

The dimension argument works by splitting each interval so the children exchange their proportions of length and curvature mass. The two possible changes in log density are then exact opposites. I also found a cubic average over supporting normals that gives the one-third scale on every fixed arc. I’ll include both results in the new draft.

*Tool call — 2026-12-13 04:43:41*

````text
exec
await eval(load("directn"))(String.raw`
\begin{proof}[Proof of Theorem~\ref{dense}]
For~$t\in E$ and~$0<r\le l/100$ we have~$\sigma(B(t,r))\asymp\theta_I r$ by~\eqref{balance} and comparison with the portion in~$I$. Consequently
\[
  d_t(r)\asymp\theta_I r^2
       \qquad(t\in E,\ 0<r\le l/100).
\]
For~$n\ge N_I$ we can use this estimate at~$r=w$ by Lemma~\ref{windows}. Substitution in~\eqref{scale} gives~$Q^3\asymp n/\theta_I$. Apply~\eqref{sd} and~\eqref{tail}.

For~$s,t\in E$, $s<t$, take~$r=t-s$. The interval~$[s,t]$ lies in~$B(s,r)\cap I$ and has at least half its length. Its mass is therefore comparable to the mass of this latter interval. Use~\eqref{balance} to obtain~\eqref{bi}. For every countable cover of~$E$ by intervals~$J_i$, we have~$1\le C l^{-\alpha}\sum_i|J_i|^\alpha$ by~\eqref{Frostman}. Thus~$\Hd E\ge\alpha$ and the same follows for~$p(E)$ by~\eqref{bi}.
\end{proof}

\section{Integration and exceptional sets}

\begin{proof}[Proof of Theorem~\ref{cubic}]
Fix~$n\ge N_I$ and put~$w_t=w(n,t)$. We work first with~$Q_t=R(n,t)$. For~$D=B(t,w_t)$, $t\in I$, Lemma~\ref{windows} and~\eqref{param} give
\begin{equation}\label{localav}
 \int_{D\cap I} \frac{Q_s^3}{n}\diff\sigma(s)\asymp w_t,\qquad
 \int_{D\cap I}\frac n{Q_s^3}\diff s\asymp\sigma(D).
\end{equation}
Indeed~$D\cap I$ has length at least~$w_t$ and mass comparable to~$\sigma(D)$. The same comparisons hold with~$5D$ in the domains of integration.

Use a disjoint subfamily~$D_j$ of these intervals whose fivefold dilations cover~$I$, by the elementary interval covering lemma. The sum of their radii is comparable to~$l$, and~$\sum_j\sigma(D_j)\asymp m_I$, by the covering and adjacent comparability. Summing~\eqref{localav} on the disjoint intervals gives the lower bounds, while summing on the dilations gives the upper bounds. This proves~\eqref{upperavg}--\eqref{loweravg} by~\eqref{sd}. Also
\[
 S_n(t)^3\le \E|T_{n,t}-ng(t)|^3\le C Q_t^3
\]
by monotonicity of moment norms and~\eqref{tail}.

For~\eqref{weak1}, for each~$t$ in the set on the left choose any witnessing~$n$. By~\eqref{sd} and~\eqref{param}, for~$D=B(t,w(n,t))$,
\[
 \sigma(D)\le C\theta_I L^{-3}|D|.
\]
Select disjoint~$D_j$ whose fivefold dilations cover the set. Since~$\sum_j|D_j|\le C l$, summing the bounds for~$\sigma(5D_j)$ proves~\eqref{weak1}. For~\eqref{weak2}, use instead
\[
 |D|\le C \theta_I^{-1} L^{-3}\sigma(D)
\]
and the fact that the disjoint intervals have total mass at most~$C m_I$. This proves both simultaneous estimates.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{exception}]
For the first bound, fix~$a'\in(1/3,a)$. At every~$t$ with~$\chi^+(t)\ge a$, arbitrarily large integers~$n$ satisfy~$Q\ge n^{a'}$, by~\eqref{sd}. With~$w=Q^2/n$, we have
\[
 w\ge Q^{-(1-2a')/a'},\qquad
 \sigma(B(t,w))\le C w^{a'/(1-2a')}.
\]
Cover the set of slopes using these intervals with radii less than an arbitrary~$\delta>0$. Take a disjoint subfamily~$D_j$ whose fivefold dilations still cover the set. The intervals~$p(5D_j)$ cover its image and their lengths are at most~$C|D_j|^{a'/(1-2a')}$ by adjacent comparability, for sufficiently small~$\delta$. Raising these lengths to~$(1-2a')/a'$ and summing gives a bounded total, since~$\sum_j |D_j|\le C$. Now send~$\delta$ to zero and~$a'$ up to~$a$.

For the other bound take~$b'\in(b,1/3)$. Along some sequence for each indicated slope~$Q\le n^{b'}$. Hence~$w\le Q^{-(1-2b')/b'}$ and~$\sigma(B(t,w))\ge c_1 w^{b'/(1-2b')}$. Select intervals as before. Then
\[
 \sum_j|5D_j|^{b'/(1-2b')}
       \le C\sum_j\sigma(D_j)\le C\,\sigma([-3/2,3/2]).
\]
Sending~$\delta$ to zero and~$b'$ down to~$b$ gives~\eqref{dimlower}.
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

<details><summary>Context added by the Codex harness — 2026-12-13 04:43:41</summary>

````text
<current_time_reminder>It is 2026-12-13 04:43:41 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:43:54</summary>

**Adding normalized density bounds**

</details>

*Tool call — 2026-12-13 04:44:18*

````text
exec
await eval(load("directn"))(String.raw`
\section{What the directional estimates leave open}\label{end}

There is an exact deterministic description at points where the slope or its inverse has a derivative. Write~$t(p)$ for the inverse of~$p(t)$. At a point where~$p'(t)$ exists and is finite,
\[
 \lim_{n\to\infty}\frac{R(n,t)^3}n=\frac2{p'(t)}
\]
with value~$+\infty$ when the derivative is zero. Indeed~$R^3/n=w^2/d_t(w)$ and~$d_t(w)=p'(t)w^2/2+o(w^2)$. At a point where the inverse derivative~$t'(p)$ exists and is finite the same limit at~$t=t(p)$ is~$2t'(p)$. For positive derivative this follows by inversion. If~$t'(p)=0$ then~$|p(t+u)-p(t)|/|u|\to\infty$ as~$u\to0$, giving~$d_t(w)/w^2\to\infty$ by integration. Each statement holds almost everywhere in its own coordinate by differentiation of monotone functions.

\subsection{A deterministic example}

The following example illustrates why the two almost-everywhere statements alone cannot yield exact scaling at almost every angle. It concerns a deterministic norm. We make no claim that the norm occurs as the time constant of an edge law.

On~$[0,1]$ put a probability measure~$\sigma_0$ on ternary expansions with independent digits~$0,1,2$ having respective probabilities~$1/4,1/2,1/4$. Let
\[
  p_0(t)=\sigma_0([0,t]),\qquad
  g_0(t)=\tfrac32+\int_0^t p_0(s)\diff s .
\]
Then~$p_0$ is continuous and strictly increasing. At every depth the masses of adjacent ternary intervals have ratio between~$1/2$ and~$2$, since carries exchange a string of twos with a string of zeros of the same weight. Thus arbitrary adjacent intervals of equal length have comparable masses, by choosing a ternary mesh between one ninth and one third of that length. The largest mass at depth~$k$ is~$2^{-k}$, giving H\"older continuity of exponent~$\log2/\log3>1/2$ for~$p_0$.

By symmetry~$g_0(1)=2$, while~$p_0(0)=0$ and~$p_0(1)=1$. Set
\[
 \mu_0(x,y)=A\,g_0(B/A),\qquad A=\max(|x|,|y|),\quad B=\min(|x|,|y|)
\]
off the origin, and set~$\mu_0(0,0)=0$. This gives a norm with strictly convex unit ball and a continuously differentiable restriction to the circle. In each sector the expression is convex by the perspective formula for convex functions. The gradients match across the axes and diagonals by the three endpoint identities. Thus restrictions to lines missing the origin are convex, and strictly so by strict convexity of~$g_0$ inside each sector. On lines through zero convexity follows by symmetry and homogeneity.

For~$0<t<1$ consider the solution~$R_0(n,t)$ to~\eqref{scale} for this norm. If~$R_0(n,t)\asymp n^{1/3}$ for all sufficiently large~$n$ with constants allowed to depend on~$t$, the associated radii~$w_n$ are comparable to~$n^{-1/3}$. By~\eqref{param}, $\sigma_0(B(t,w_n))\asymp w_n$ at those radii. By taking~$n$ of order~$r^{-3}$ and comparing fixed dilations we obtain~$\sigma_0(B(t,r))\asymp r$ at all small radii. In particular the ternary interval of depth~$k$ containing~$t$ has mass comparable to~$3^{-k}$. Excluding the countable set of ternary endpoints, let~$j_k$ be the number of digits equal to one among the first~$k$ digits of~$t$. This mass is~$4^{-k}2^{j_k}$, so necessarily
\[
 j_k/k\longrightarrow z_*=\log(4/3)/\log2 .
\]
This differs from both~$1/3$ and~$1/2$, the typical frequencies for length and~$\sigma_0$, respectively. In fact the set of slopes with this limit has Hausdorff dimension strictly below one. For~$\delta>0$ small, the number of words at depth~$k$ with~$|j_k/k-z_*|<\delta$ is at most~$3^k e^{-c_\delta k}$ for all large~$k$, by the elementary exponential bound for the binomial distribution with parameter~$1/3$. Covering by those ternary intervals at arbitrarily large depths gives the assertion.

Thus even strict convexity, a H\"older exponent above~$1/2$ for the derivative, and adjacent mass comparability leave room for an exceptional set of full length in the deterministic scale problem. A proof for every lattice direction will have to use further information on the time constant.
`)
let a=(await eval(load("readEP"))("profiles.tex")).split("\n").filter(l=>/^\\bibitem\{(ABG|int|reg|use)\}/.test(l))
let b=(await eval(load("readEP"))("intrinsic.tex")).split("\n").find(l=>/^\\bibitem\{AB\}/.test(l))
await eval(load("directn"))("\\begin{thebibliography}{99}\n\\raggedright\n"+[b,...a].join("\n")+"\n\\end{thebibliography}\n\\end{document}")
await eval(load("compileEP"))("directions")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:



Pages:           8
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:44:20</summary>

````text
<current_time_reminder>It is 2026-12-13 04:44:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:44:27*

````text
exec
await eval(load("ep"))(`python checks/inspect_growth.py directions.tex; pdftotext -layout directions.pdf checks/build/directions.txt; head -86 checks/build/directions.txt; tail -42 checks/build/directions.txt; curl -fsS --max-time 8 https://mempool.space/api/blocks/tip/height`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

directions.tex 8393abf422a5001a1f7e4a855881589241bfbd64f1f480836e5e18d1d04fee79
inventory 23304 340
missing [] multiple []
cites Counter({'use,reg': 1, 'AB': 1, 'int': 1, 'reg': 1, 'use': 1, 'ABG': 1})
markers ['draft', 'Proposed', 'proposed', 'open', 'open', 'open', 'open', 'proposed', 'proposed', 'open', 'draft', 'draft', 'draft']
46-74 \section{Statements} inputs
75-96 \begin{thm}\label{dense} U
97-122 \begin{thm}\label{cubic} U upperavg dense
123-133 \begin{thm}\label{exception} U
134-140 \paragraph{Angles.} dense
141-169 \section{Inputs and the local density of curvature}\label{inputs} U
170-183 \begin{lemma}\label{windows} notation triangle param
184-187 \section{Selecting directions at all scales}\label{tree} 
188-254 \begin{lemma}\label{treelemma} Frostman cos cyl balance dense windows scale sd tail bi
255-298 \section{Integration and exceptional sets} cubic windows param localav upperavg loweravg sd tail weak1 weak2 exception dimlower
299-306 \section{What the directional estimates leave open}\label{end} 
307-340 \subsection{A deterministic example} scale param
                      Directions with one-third fluctuations
                       in planar first-passage percolation
                         Research draft       • Proposed proof for checking

This note gives two consequences of the proposed intrinsic fluctuation estimates. First, every
open arc contains a compact set of directions of positive Hausdorff dimension on which the
fluctuations have the one-third scale, uniformly at all sufficiently large lengths. The directions
are fixed independently of length. This requires no curvature hypothesis at a prescribed direction.
Second, the cubic mean of the standard deviation over supporting normals has the one-third scale.
We give local versions of both results. The arguments here are deterministic once the estimates
in the companion papers are granted. A uniform one-third bound in all directions remains open.


1    Statements
On the unoriented edges of the square lattice take independent nonnegative weights of common
law ν and let m = inf supp ν. Assume
                                                        (
                                                            ν({0}) < pc    if m = 0,
                    Eebτe < ∞ for some b > 0,                                                  (U)
                                                            ν({m}) < p⃗c   if m > 0.

The thresholds are for ordinary and oriented bond percolation. Write T for the point-to-point
cost, µ for the time constant, and

                   Tn,t = T (0, (n, [nt])),     Sn (t) = sd Tn,t ,     g(t) = µ(1, t).

Here n is a positive integer and [ · ] denotes nearest integer rounding with a fixed rule for ties.
For the shape write

              p(t) = g ′ (t),      σ = dp,      dt (u) = 21 (g(t + u) + g(t − u) − 2g(t)).

Under the results of [5, 4], p is continuous and strictly increasing, and σ has compara
… [5641 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:44:27</summary>

````text
<current_time_reminder>It is 2026-12-13 04:44:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:44:32*

````text
exec
await eval(load("ep"))(`curl -fsS --max-time 10 https://mempool.space/api/blocks | python -c "import json,sys,datetime as dt;print([(i['height'],dt.datetime.fromtimestamp(i['timestamp'],dt.timezone.utc).isoformat()) for i in json.load(sys.stdin)][:8])"; for f in checks/build/directions.*;do if [ "\${f##*.}" = log ];then tail -7 "$f";fi;done`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

[(979917, '2026-12-13T04:06:30+00:00'), (979916, '2026-12-13T04:04:21+00:00'), (979915, '2026-12-13T03:28:26+00:00'), (979914, '2026-12-13T03:11:24+00:00'), (979913, '2026-12-13T03:11:21+00:00'), (979912, '2026-12-13T02:43:53+00:00'), (979911, '2026-12-13T02:42:26+00:00'), (979910, '2026-12-13T02:37:45+00:00')]
Output written on checks/build/directions.pdf (8 pages, 270318 bytes).
PDF statistics:
 256 PDF objects out of 1000 (max. 8388607)
 211 compressed objects within 3 object streams
 49 named destinations out of 1000 (max. 500000)
 9777 words of extra memory for PDF output out of 10000 (max. 10000000)


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:44:32</summary>

````text
<current_time_reminder>It is 2026-12-13 04:44:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:44:43*

````text
exec
await eval(load("epedit"))("directions.tex",s=>s.replace("density of~$\\sigma$ with respect to length is positive on a set of positive length","absolutely continuous part of~$\\sigma$ is nonzero").replace("One may subdivide the larger interval into a bounded number of equal pieces with at least one inside~$D$.","One may subdivide the larger interval into a bounded number of equal pieces with at least one inside~$D$.").replace("At every depth the masses of adjacent ternary intervals","At every depth the masses of adjacent ternary intervals").replace("The largest mass at depth~$k$","The largest mass at depth~$k$").replace("On lines through zero convexity follows by symmetry and homogeneity.","On lines through zero convexity follows by symmetry and homogeneity. The derivative on the circle has the same H\\\"older exponent by the smooth changes of coordinates within the eight sectors and matching across their boundaries.").replace("under~\\eqref{U} the inputs are the shape properties stated above and, with","under~\\eqref{U} the inputs are the shape properties stated above and, with").replace(/^\\newcommand\{\\(one|eps|HH|dd|TT|sz|osc)\}.*\n/gm,''))
await eval(load("compileEP"))("directions")
await eval(load("epfreeze"))("directions",1)
await eval(load("otsarchive"))("directions-v1","directions.tex directions.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.5 seconds
Output:


Pages:           8
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

directions-v1.tex be0b413cec90499352b513bc866a94ca74a8d4063e30da2b2b6e295139b4ede4
inventory 23217 333
missing [] multiple []
cites Counter({'use,reg': 1, 'AB': 1, 'int': 1, 'reg': 1, 'use': 1, 'ABG': 1})
markers ['draft', 'Proposed', 'proposed', 'open', 'open', 'open', 'open', 'proposed', 'proposed', 'open', 'draft', 'draft', 'draft']
39-67 \section{Statements} inputs

{"chunk_id":"250fcb","wall_time_seconds":1.000977326,"session_id":25912,"original_token_count":40,"output":"timestamps/20261213T044444Z-directions-v1\ndirections.pdf: OK\ndirections.tex: OK\n021f569198a256d85c051c5cbc95e20aa96fddf7285d01ed7ebba62e22237190  SHA256SUMS\n"}
{"chunk_id":"767883","wall_time_seconds":0.745108664,"exit_code":0,"original_token_count":197,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n    append 61453b598b882448c678f4ef9e93a32d9a3578bcf27cd62b17bc81252d8e6153\n    sha256\n    append 098e1c48dae825b278cd0920699e46c7\n    sha256\n    prepend 37b011856e3ead8c48998fbb1ecc58ac89eb1574a95e59bf8acd36335b140b05\n    sha256\n    append a8a553d9b4ba7f337e96f901af371e3a43cae46701b8451a845a679f1d3b1961\n    sha256\n    append fb4151495145a8b18e8caddde5352b378f2b33bdd192c65d12009ff5dca6a453\n    sha256\n    prepend 6b1e22be\n    append a1f36b7dd0c1bbbd\n    verify PendingAttestation('https://alice.btc.calendar.opentimestamps.org')\n\n"}
{
 "checked_at_utc": "2026-12-13T04:44:46+00:00",
 "manifest_sha256": "021f569198a256d85c051c5cbc95e20aa96fddf7285d01ed7ebba62e22237190",
 "file_count": 3,
 "bitcoin_proof_count": 0,
 "pending_attestations": {
  "https://bob.btc.calendar.opentimestamps.org": 3,
  "https://btc.calendar.catallaxy.com": 3,
  "https://finney.calendar.eternitywall.com": 3,
  "https://alice.btc.calendar.opentimestamps.org": 3
 },
 "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:44:46</summary>

````text
<current_time_reminder>It is 2026-12-13 04:44:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:45:04*

````text
exec
store("otsdirn","timestamps/20261213T044444Z-directions-v1")
store("addreg",`async(name,description,guide='',before='peano')=>{await eval(load("epedit"))("checks/registry.py",s=>{if(s.includes(" ('"+name+"',"))throw Error("already there");return s.replace(" ('"+before+"',"," ('"+name+"',"+JSON.stringify(description)+"),\\n ('"+before+"',")});if(guide)await eval(load('ffile'))("GUIDE.md","\\n"+guide,">>");await eval(load("registrysync"))()}`)
await eval(load("addreg"))("directions","Uniform one-third fluctuations on a fixed positive-dimensional set in each arc and cubic averages over supporting normals.",String.raw`## Directions with the one-third scale

[Directions v1](archive/20261213T044444Z/directions.tex) is a deterministic application of the intrinsic scale estimates and adjacent mass comparability. Its set of rays inside each arc is fixed before the choice of length. The pointwise conclusion is a two-sided estimate on that set. The averaged conclusion uses curvature measure for the third moment and ordinary slope measure for the reciprocal third moment. The example at the end is a deterministic norm and makes no assertion about whether an edge law realizes it.`)
await eval(load("epfile"))('checks/directions-check.md',String.raw`2026-12-13 04:44 directions v1. 8 pages frozen, stamped load("otsdirn")=timestamps/20261213T044444Z-directions-v1. Synced FPP-fluctuations/research via addreg. Own checks only. 
1. Scope U via useful, intrinsic and regularity. Selection t ∈ E fixed depending on interval I, law. θ=σ(I)/|I|, N_I=C0(1+1/(|I|σ(I)^2)). Uniform constants. q=R, w=q²/n satisfy q³/n ≈ w/σ(B). 
2. Balanced tree split length normalized plus σ normalized bisected, α_i in [η,1−η] by adjacency. Log density increments ±b, |b|≤M, cos martingale killed outside; cos inequality near boundary correct larger when truncating negative. Gives exponent α=log(2cos(πM/(2H)))/(−.5log η(1−η)), positive H>2M. Cylinder shrink lower via product length mass and bounded density upper; Frostman via stopping. 
3. Local density, comparison window and Vitali, positive and negative moment averages, exceptional dimension estimates verified exponents. Ternary measure satisfies matching H¨older and adjacent properties but singular, obligatory digit frequency for q≈n^1/3 excludes a.e., no FPP example. Confirmed no Tex warnings and inventory.`,">")
await eval(load("epfile"))("checks/stamps.md",`04:44:46 UTC directions-v1 load('otsdirn')=timestamps/20261213T044444Z-directions-v1 pending. New helper await eval(load("addreg"))("name","short description in README",String.raw\`extra guide paragraph with relative links\`) adds to registry source + guide after new draft stamp and runs registrysync. At 04:44:32 last observed tip 979917 time 04:06:30. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.8 seconds
Output:



40 versions, 9 batches, 25 direct confirmations
40 PDF and TeX pairs checked. 25 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
40 PDF and TeX pairs checked. 25 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
?? ./



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:45:05</summary>

````text
<current_time_reminder>It is 2026-12-13 04:45:05 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 04:45:10 UTC

The [new eight-page draft](/home/scott/FPP-fluctuations/research/archive/20261213T044444Z/directions.pdf) is in the repo with its hash and pending receipts. It gives the positive-dimensional result for directions fixed independently of \(n\), and shows why doubling alone can’t settle every ray. The last section gives a deterministic example where that inference fails. It’s a test of the argument, with no claim that an FPP law realizes the example.

<details><summary>Reasoning summary — 2026-12-13 04:45:28</summary>

**Deriving entropy control**

**Bounding paired jumps**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:45:42</summary>

**Analyzing triple-event scaling**

**Estimating triple-survival scaling**

</details>

*Tool call — 2026-12-13 04:45:52*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Renew all-direction effort after directions-v1. Key observable D_p^q(x,y)=F^p(y)−F^p(x)−F^q(y)+F^q(x)≥0 mean (q−p)(y−x). Goal triple E D_p^q(0,1) D_q^r(1,2) ≤ C δ³. On triple event lags giving ordered optima, three disjoint geodesic arms, relations to line ensemble, determinant from angular Palm. Explore triple Dijkstra, BKR, affine geodesic tree. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:45:52</summary>

````text
<current_time_reminder>It is 2026-12-13 04:45:52 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:46:06</summary>

**Checking discrepancy moments**

**Checking determinant jump rates**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:46:18</summary>

**Testing mass-conservation monotonicity**

**Estimating Palm collision proportions**

</details>

*Tool call — 2026-12-13 04:46:28*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`New approach: queue operation Q(F,G)=G+inf_{z≥x}(F−G)(z) for independent stationary slope profiles F^p,G^q. Under common propagation K, maybe Q(F*K,G*K) ≤/≥ Q(F,G)*K via Monge. Derivative order can yield inequalities analogous Burke for general FPP. Aim compare coupled ordered profiles at Palm with independence or derive subadditive variation. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:46:28</summary>

````text
<current_time_reminder>It is 2026-12-13 04:46:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:46:47</summary>

**Computing the projection loss**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:46:55</summary>

**Refining workload decay scaling**

**Estimating decay via steering**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:46:59</summary>

**Deriving increment dynamics**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:47:05</summary>

**Evaluating Gaussian tilt bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 04:47:16</summary>

**Examining variational convexity**

**Estimating geodesic discrepancy encounters**

</details>

*Tool call — 2026-12-13 04:47:23*

````text
exec
await eval(load("epfile"))('checks/martingale.md',String.raw`Queue inequality exact A(f,g)=g+inf_{z≥x}(f-g)(z) largest ≤f ordered relative g ⇒ KA ≤ A(Kf,Kg) by Monge preservation. Workload f−A nonnegative mean ~1/δ for independent pair. Apply common K in time; rights order established after natural scale n_δ≈δ^−2/(t(q)−t(p)). Need show total workload dissolution takes δ^−3. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:47:23</summary>

````text
<current_time_reminder>It is 2026-12-13 04:47:23 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 04:47:42</summary>

**Preparing derivative comparisons**

</details>

#### Astra — 2026-12-13 04:47:46 UTC

I’m going back through the proof that supplies the no-curvature contact estimate. The new directional result depends on it through several later papers, so I’ll check the probability costs and the path replacements against the original statements before I use them in the next argument.

*Tool call — 2026-12-13 04:47:46*

````text
exec
await eval(load("ep"))("cat checks/corridors-check.md; sed -n '84,231p' corridors.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Contacts without curvature, first pass
Own review only, no subagents. v1 inventory. No open flaw found in first pass.
* Hypotheses useful law with exp moment. vBK strict comparison applied in direction where old strictly more variable (subcritical oriented mass, both new and old laws useful). Both laws pass Kesten and moment bounds. Any old geodesic cost comparison to T+ gives heavy density. Norm angular restrictions nowhere used. (U) excludes deterministic positive law. 
* Compressed covers: orthogonality L2 of both coordinate velocities, Cauchy with summable 2^{-k/2} ensures weight 2^{-3k/2} before summing descendants. e_H ≤C0; ceil radius +3 allows both rounding and 1-step edges. α=d^{-3}/s and η=d^4 give exp(C d α n) Cauchy with exp(C log(d^-1)n/s) selection. H/n≫exp(−d^−11), ratio U converges to zero. Rational v correction by concatenating congruent vector repetitions, mean cost per step bounded. 
* Rate extension valid for atoms via positive association, continuity from rational convexity/local boundedness. Carathéodory at most five triples (two coordinates, two real scalars), normalized frequencies λ. Balanced cumulative floors give O(m) rounding, O(1) pieces per batch, no rate loss from overlapping boxes by FKG. Piece decomposition for large k exact disjoint occurrence inside length-m boxes. Cost threshold for connection by ordinary weight event exp(−Cm), no need that correction itself is optimal. Tube endpoints swapped to orient partial chord. BK on translated fully fresh edges only. 
* Fresh upper all pairs fine near faces by step sizes c h and endpoint cost O(h). Avoidance lower conditional on exterior uniform after Markov. Event avoiding A independent of inner fast event, exterior fixed. Upper intersects by positive association. Unknown conditioning on chosen location removed by unconditional sum over deterministic centers x only. Ordered family covers all starts in I, orientation of winner at point and along entire prefix strict. Planarity truncation joins outside face. Old regular above 2r implies vertical lower even for enormous starts by next dyadic. In erasure only exp(−c r) events independent of lag near interval ends. Good center forced despite nonlocal optimizing path by union bound on chains of bad tiles. Old tail between u,x,y,w could exit some times but lower tests apply globally. Cost bypass on new outside/inside tube via new restricted lower and old upper, ensures middle improvement ≥S−O(h), stays entirely in fully redrawn square since last inner to outer edge avoids internal weights. Bound on arrival at every inner visit uses old D(p)+V(p)≥U with new global cost comparison O(ℓ) and coarse d(p,v)≤CR. Thus two strict late witnesses give disjoint fresh crossings. m chosen after redraw need not be recovered. End labels count poly R enough, b(h) slow deterioration absorbs exp(O(bh)). Compile clean v1.

\section{Setup}

On the unoriented nearest-neighbor edges of~$\Z^2$ take in
… [12943 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 04:47:46</summary>

````text
<current_time_reminder>It is 2026-12-13 04:47:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 04:47:53*

````text
exec
await eval(load("ep"))("sed -n '232,405p' corridors.tex")

````


---

[index](README.md) · [previous](part-004.md) · [next](part-006.md)
